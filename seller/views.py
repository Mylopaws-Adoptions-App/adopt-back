# Create your views here.
from django.shortcuts import render, redirect
from .forms import SignUpForm, SignInForm
from django.contrib import messages
from django.views.generic import View, FormView
import sys
from django.contrib.auth import login, authenticate, REDIRECT_FIELD_NAME
from django.contrib import messages
from django.utils.decorators import method_decorator
from django.views.decorators.cache import never_cache
from django.views.decorators.csrf import csrf_protect
from django.views.decorators.debug import sensitive_post_parameters
from django.utils.http import url_has_allowed_host_and_scheme as is_safe_url
from django.contrib.auth.models import Permission
from django.urls import reverse
from django.shortcuts import redirect
from django.contrib.auth import authenticate, login
from django.db.models import Q
from django.contrib.auth.forms import AuthenticationForm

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
            (Q(codename__contains='product') | Q(codename__contains='order')) & ~Q(codename__contains='delete')
        )
        # print(permission.query)
        for i in permission:
            user.user_permissions.add(i)

        return redirect('/admin/login/')

def user_login(request):
    form = AuthenticationForm()
    if request.method == 'POST':
        username = request.POST.get('username')
        password = request.POST.get('password')
        user = authenticate(username=username, password=password)
        print(username)
        print(password)
        print(user)
        if user:
            print(user.is_seller)
            print(user.is_staff)
            if user.is_active:
                # Redirecting to the required login according to user status.
                if user.is_superuser or (user.is_staff and user.is_seller):
                    login(request, user)
                    return redirect('/admin/')  # or your url name
                else:
                    login(request, user)
                    return redirect('/admin/login/')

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

        redirect_to = request.POST.get(REDIRECT_FIELD_NAME, request.GET.get(REDIRECT_FIELD_NAME))
        url_is_safe = is_safe_url(redirect_to, allowed_hosts=request.get_host(), require_https=request.is_secure())

        if url_is_safe:
            return redirect(redirect_to)

        return redirect('/admin/marketplace/product/')
