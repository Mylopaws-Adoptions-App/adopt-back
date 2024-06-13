import sys
import re
import string
import random
import datetime

from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import permissions, status
from rest_framework.exceptions import PermissionDenied
from rest_framework.generics import CreateAPIView, ListAPIView, RetrieveAPIView, UpdateAPIView
from rest_framework.authtoken.models import Token
from rest_framework.authentication import TokenAuthentication
from rest_framework.exceptions import ValidationError

from django.db.models import Q
from django.urls import reverse
from django.contrib import messages
from django.views.generic import View, FormView
from django.contrib.auth.models import Permission

from django.utils.decorators import method_decorator
from django.views.decorators.cache import never_cache
from django.views.decorators.csrf import csrf_protect
from django.contrib.auth.forms import AuthenticationForm

from django.shortcuts import render, redirect, get_object_or_404
from django.contrib.auth import authenticate, login, get_user_model
from django.views.decorators.debug import sensitive_post_parameters
from django.contrib.auth import login, authenticate, REDIRECT_FIELD_NAME
from django.utils.http import url_has_allowed_host_and_scheme as is_safe_url

from utils.sendsms import send_sms
from user.models import PhoneVerification
from order.models import order_state_list
from .forms import SignUpForm, SignInForm
from order.serializers import OrderListSerializer
from .serializers import PasswordChangeConfirmSerializer
from user.serializers import UserSerializer, CustomTokenSerializer

from rest_framework import viewsets
from rest_framework.response import Response
from rest_framework.decorators import action
from vehicleTrack.models import Vehicle
from vehicleTrack.serializers import VehicleSerializer
from channels.layers import get_channel_layer
from asgiref.sync import async_to_sync


class GuestOnlyView(View):
    def dispatch(self, request, *args, **kwargs):
        # Redirect to the index page if the user already authenticated
        print(request.user)
        print(request.user.is_authenticated)
        if request.user.is_authenticated:
            return redirect('/admin/')
        # return redirect(settings.LOGIN_REDIRECT_URL)

        return super().dispatch(request, *args, **kwargs)


class SignUpView(GuestOnlyView, FormView):
    template_name = 'seller/sign_up.html'
    form_class = SignUpForm

    def form_valid(self, form):
        request = self.request
        user = form.save(commit=False)
        user.is_seller = True
        user.is_staff = True
        user.save()
        raw_password = form.cleaned_data['password1']

        user = authenticate(username=user.username, password=raw_password)
        # login(request, user)

        messages.success(request, 'You are successfully signed up!')
        permission = Permission.objects.filter(
            (Q(codename__contains='product') | Q(codename__contains='order')) & ~Q(
                codename__contains='delete')
        )
        # print(permission.query)
        for i in permission:
            user.user_permissions.add(i)

        return redirect('/admin/signin/')


def user_login(request):
    form = AuthenticationForm()
    if request.method == 'POST':
        username = request.POST.get('username')
        password = request.POST.get('password')
        user = authenticate(username=username, password=password)
        if user:
            if user.is_superuser or (user.is_staff and user.is_seller and user.is_active):
                login(request, user)
                return redirect('/admin/')  # or your url name
            else:
                login(request, user)
                return redirect('/admin/signin/')

    return render(request, "admin/login.html", {'form': form})


class LogInView(GuestOnlyView, FormView):
    template_name = 'seller/log_in.html'
    form_class = SignInForm

    # @staticmethod
    # def get_form_class(**kwargs):
    #     if settings.DISABLE_USERNAME or settings.LOGIN_VIA_EMAIL:
    #         return SignInViaEmailForm
    #
    #     if settings.LOGIN_VIA_EMAIL_OR_USERNAME:
    #         return SignInViaEmailOrUsernameForm
    #
    #     return SignInViaUsernameForm

    @method_decorator(sensitive_post_parameters('password'))
    @method_decorator(csrf_protect)
    @method_decorator(never_cache)
    def dispatch(self, request, *args, **kwargs):
        # Sets a test cookie to make sure the user has cookies enabled
        request.session.set_test_cookie()

        return super().dispatch(request, *args, **kwargs)

    def form_valid(self, form):
        request = self.request

        # If the test cookie worked, go ahead and delete it since its no longer needed
        if request.session.test_cookie_worked():
            request.session.delete_test_cookie()

        # The default Django's "remember me" lifetime is 2 weeks and can be changed by modifying
        # the SESSION_COOKIE_AGE settings' option.

        if not form.cleaned_data['remember_me']:
            request.session.set_expiry(0)

        login(request, form.user_cache)

        redirect_to = request.POST.get(
            REDIRECT_FIELD_NAME, request.GET.get(REDIRECT_FIELD_NAME))
        url_is_safe = is_safe_url(
            redirect_to, allowed_hosts=request.get_host(), require_https=request.is_secure())

        if url_is_safe:
            return redirect(redirect_to)

        return redirect('/admin/marketplace/product/')


class CreateSellerView(CreateAPIView):
    model = get_user_model()
    permission_classes = [
        permissions.AllowAny  # Or anon users can't register
    ]
    serializer_class = UserSerializer


class LoginSellerView(APIView):
    authentication_classes = (TokenAuthentication,)
    permission_classes = (permissions.AllowAny,)

    def post(self, request, *args, **kwargs):
        username = self.request.POST.get('username')
        password = self.request.POST.get('password')
        user = authenticate(username=username, password=password)
        if user:
            if user.is_staff and user.is_seller and user.is_active:
                login(request, user)
                token, _ = Token.objects.get_or_create(user=user)
                return Response({'token': token.key}, status=status.HTTP_200_OK)

        return Response({"message": "You have entered an invalid username or password"},
                        status=status.HTTP_400_BAD_REQUEST)


class PasswordResetView(APIView):
    permission_classes = (permissions.AllowAny,)

    def post(self, request):
        username = self.request.POST.get('username')
        UserModel = get_user_model()
        try:
            seller = UserModel.objects.get(
                username=username, is_seller=True, is_staff=True)
        except UserModel.DoesNotExist:
            return Response({'detail': 'Seller with this username does not exist.'}, status=status.HTTP_400_BAD_REQUEST)

        # Generate a password reset token
        otp = ''.join(random.choice(string.digits) for _ in range(6))
        try:
            PhoneVerification.objects.filter(seller=seller).delete()
        except PhoneVerification.DoesNotExist:
            pass

        PhoneVerification.objects.get_or_create(seller=seller, token=otp)
        send_sms(str("+91" + username), 'Your otp is ' + str(otp))

        return Response({'message': 'OTP has been sent to your mobile number.'}, status=status.HTTP_200_OK)


class PasswordResetConfirmView(APIView):
    permission_classes = (permissions.AllowAny,)

    def post(self, request):
        serializer = PasswordChangeConfirmSerializer(data=request.data)
        if serializer.is_valid():
            try:
                phone_obj = PhoneVerification.objects.get(token=serializer.validated_data['otp'],
                                                          seller__is_seller=True)
            except PhoneVerification.DoesNotExist:
                return Response({'message': 'OTP has been expired.'}, status=status.HTTP_200_OK)

            phone_obj.seller.set_password(
                serializer.validated_data['password'])
            phone_obj.seller.save()
            phone_obj.delete()
            return Response({'detail': 'Password updated successfully.'}, status=status.HTTP_200_OK)
        else:
            return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)


class OrderListDetailsAPIView(ListAPIView):
    serializer_class = OrderListSerializer
    model = serializer_class.Meta.model

    def get_queryset(self):
        flag = False
        if self.request.user.is_seller and self.request.user.is_admin_seller:
            result = self.model.objects.all()
            flag = True
        elif self.request.user.is_seller:
            result = self.model.objects.filter(seller=self.request.user, seller__is_seller=True,
                                               seller__is_staff=True).order_by('-ordered_date')
            flag = True

        if flag:
            params = self.request.query_params
            if len(params) > 0:
                kwargs = {}
                order_state_dict = dict(order_state_list)
                if params.get('order_status', None):
                    if params.get("order_status") not in order_state_dict.keys():
                        raise ValidationError(
                            detail="Please choose order status anyone of the given: {}".format(
                                ",".join(order_state_dict.keys())))
                    kwargs["order_status"] = params.get('order_status')

                if params.get("ordered_date", None):
                    date_regx = "^([0]?[1-9]|[1|2][0-9]|[3][0|1])[-]([0]?[1-9]|[1][0-2])[./-]([0-9]{4}|[0-9]{2})$"
                    if not re.search(date_regx, params.get("ordered_date", None)):
                        raise ValidationError(
                            detail="Please choose ordered date in dd-mm-yyyy format.")
                    kwargs["ordered_date__date"] = datetime.datetime.strptime(params.get("ordered_date"),
                                                                              "%d-%m-%Y").strftime("%Y-%m-%d")
                if params.get("brand_name", None):
                    kwargs['order_details__product__brand__name__icontains'] = params.get(
                        "brand_name")

                if params.get("category_name", None):
                    kwargs['order_details__product__category__name__icontains'] = params.get(
                        "category_name")
                result = result.filter(**kwargs)
            return result

        raise PermissionDenied
    """
    def get_queryset(self):
        if self.request.user.is_seller and self.request.user.is_admin_seller:
            result = self.model.objects.all()
            params = self.request.query_params
            if len(params) > 0:
                kwargs = {}
                order_state_dict = dict(order_state_list)
                if params.get('order_status', None):
                    if params.get("order_status") not in order_state_dict.keys():
                        raise ValidationError(
                            detail="Please choose order status anyone of the given: {}".format(",".join(order_state_dict.keys())))
                    kwargs["order_status"] = params.get('order_status')

                if params.get("ordered_date", None):
                    date_regx = "^([0]?[1-9]|[1|2][0-9]|[3][0|1])[-]([0]?[1-9]|[1][0-2])[./-]([0-9]{4}|[0-9]{2})$"
                    if not re.search(date_regx, params.get("ordered_date", None)):
                        raise ValidationError(detail="Please choose ordered date in dd-mm-yyyy format.")
                    kwargs["ordered_date__date"] = datetime.datetime.strptime(params.get("ordered_date"),
                                                                              "%d-%m-%Y").strftime("%Y-%m-%d")
                if params.get("brand_name", None):
                    kwargs['order_details__product__brand__name__icontains'] = params.get("brand_name")

                if params.get("category_name",None):
                    kwargs['order_details__product__category__name__icontains'] = params.get("category_name")
                result = result.filter(**kwargs)
            return result

        elif self.request.user.is_seller:
            return self.model.objects.filter(seller=self.request.user, seller__is_seller=True,
                                             seller__is_staff=True).order_by('-ordered_date')
        raise PermissionDenied
    """


class OrderDetailsAPIView(RetrieveAPIView):
    serializer_class = OrderListSerializer
    model = serializer_class.Meta.model
    lookup_field = 'order_id'
    queryset = model.objects.all()

    def get_object(self):
        queryset = self.get_queryset()
        if self.request.user.is_seller and self.request.user.is_admin_seller:
            return get_object_or_404(queryset, order_id=self.kwargs["order_id"], seller__is_seller=True,
                                     seller__is_staff=True)
        elif self.request.user.is_seller:
            return get_object_or_404(queryset, order_id=self.kwargs["order_id"], seller=self.request.user,
                                     seller__is_seller=True, seller__is_staff=True)

        raise PermissionDenied


class OrderUpdateAPIView(UpdateAPIView):
    serializer_class = OrderListSerializer
    model = serializer_class.Meta.model
    queryset = model.objects.all()
    lookup_field = 'order_id'

    def update(self, request, *args, **kwargs):
        if not self.request.user.is_seller:
            raise PermissionDenied

        if "order_status" not in request.data:
            return Response({'order_status': 'This field is required.'}, status=status.HTTP_400_BAD_REQUEST)

        order_status = request.data["order_status"]
        order_state_dict = dict(order_state_list)
        if order_status not in order_state_dict.keys():
            return Response(
                {'order_status': 'Please choose anyone of the given: ' +
                    ", ".join(order_state_dict.keys())},
                status=status.HTTP_400_BAD_REQUEST)

        if self.request.user.is_seller and self.request.user.is_admin_seller:
            instance = get_object_or_404(self.model, order_id=self.kwargs["order_id"], seller__is_seller=True,
                                         seller__is_staff=True)
        else:
            instance = get_object_or_404(self.model, order_id=self.kwargs["order_id"], seller=self.request.user,
                                         seller__is_seller=True, seller__is_staff=True)

        serializer = self.get_serializer(
            instance, data={"order_status": order_status}, partial=True)
        if serializer.is_valid():
            msg = "Order status modify from " + instance.order_status + " to " + order_state_dict[
                order_status].lower() + " successfully"
            serializer.save()
            return Response({"success": msg, "data": serializer.data}, status=status.HTTP_200_OK)
        else:
            return Response({"message": "failed", "details": serializer.errors})


class VehicleViewSet(viewsets.ModelViewSet):
    queryset = Vehicle.objects.all()
    serializer_class = VehicleSerializer

    @action(detail=True, methods=['post'])
    def update_location(self, request, pk=None):
        vehicle = self.get_object()
        latitude = request.data.get('latitude')
        longitude = request.data.get('longitude')

        vehicle.latitude = latitude
        vehicle.longitude = longitude
        vehicle.save()

        # Send the location update to the WebSocket channel
        channel_layer = get_channel_layer()
        async_to_sync(channel_layer.group_send)(
            f'vehicle_{vehicle.id}',
            {
                'type': 'location_update',
                'latitude': latitude,
                'longitude': longitude
            }
        )

        return Response({'status': 'location updated', 'longitude': longitude, 'latitude': latitude})
