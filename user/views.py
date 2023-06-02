from allauth.socialaccount.providers.google.views import GoogleOAuth2Adapter
from allauth.socialaccount.providers.oauth2.client import OAuth2Client
from dj_rest_auth.registration.views import SocialLoginView
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework import generics
import json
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
        try:
            photos = self.request.data.getlist('photo')
        except Exception as e:
            print(e)
            photos = []
        if len(photos) > 4:
            raise Exception('Photos must be less than 4')
        if self.request.data.get('data'):
            self.request.user.profile.data = self.request.data.get('data')
            data = self.request.user.profile.data
            data = json.loads(data)
            self.request.user.profile.name = data["1"]['answer']
            self.request.user.profile.age = int(data["2"]['answer'])
            self.request.user.profile.email = data["3"]['answer']  # don't use this data anwhere without dumps
            if "17" in data:
                self.request.user.profile.bio = data["17"]['answer']  # don't use this data anwhere without dumps
        if len(photos) > 1 and self.request.user.profile.job=="Rescuer":
            raise Exception('Photos must be less than 4')
        for photo in photos:
            photolist.append(UserImage.objects.create(image=photo))
        if self.request.data.get("hide"):
            if self.request.data.get('hide') == "True":
                self.request.user.profile.hide = True
            else:
                self.request.user.profile.hide = False
        self.request.user.profile.save()
        if len(photolist):
            self.request.user.profile.photo.set(photolist)


class UpdateRegToken(APIView):

    def patch(self, request, format=None):
        token = request.data.get('token')
        if token:
            request.user.profile.reg_token = token
            request.user.profile.save()
            return Response({"message": "Token updated"})
        return Response({"message": "Token not updated"})