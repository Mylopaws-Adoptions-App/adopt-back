from allauth.socialaccount.providers.google.views import GoogleOAuth2Adapter
from allauth.socialaccount.providers.oauth2.client import OAuth2Client
from dj_rest_auth.registration.views import SocialLoginView
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import generics
from .models import Profile, UserImage
from .serializers import ProfileSerializer

class GoogleLogin(SocialLoginView):
    adapter_class = GoogleOAuth2Adapter


class UpdateProfileAPIVIew(generics.RetrieveUpdateAPIView):
    serializer_class = ProfileSerializer

    def get_object(self):
        return Profile.objects.get_or_create(user=self.request.user)[0]

    def perform_update(self, serializer):
        serializer.save(user=self.request.user)
        photolist = []
        photos = self.request.data.getlist('photo')   
        if len(photos) > 4 or len(photos) < 1:
            raise Exception('Photos must be 1 to 4')
        self.request.user.profile.data = self.request.data.get('data')
        for photo in photos:
            photolist.append(UserImage.objects.create(image=photo))
        self.request.user.profile.save()
        self.request.user.profile.photo.set(photolist)


class UpdateRegToken(APIView):

    def patch(self, request, format=None):
        token = request.data.get('token')
        if token:
            request.user.profile.reg_token = token
            request.user.profile.save()
            return Response({"message": "Token updated"})
        return Response({"message": "Token not updated"})