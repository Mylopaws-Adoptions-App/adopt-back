from django.shortcuts import render
from .models import Pet, PetType
from .serializers import PetListSerializer, PetDetailSerializer, PetTypeSerializer
from rest_framework import generics
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework import status
from django.contrib.auth import get_user_model
# Create your views here.
User = get_user_model()


class PetTypeAPIView(generics.ListCreateAPIView):
    queryset = PetType.objects.all()
    serializer_class = PetTypeSerializer


class PetListAPIView(generics.ListCreateAPIView):
    # queryset = Pet.objects.all()
    serializer_class = PetListSerializer

    def get_queryset(self):
        queryset = Pet.objects.all()
        type = self.request.query_params.get('type', None)
        if type is not None:
            queryset = queryset.filter(pet_type__name=type)
        return queryset

    def create(self, request, *args, **kwargs):
        if request.user.profile.job == "Rescue":
            return super().create(request, *args, **kwargs)
        # return super().create(request, *args, **kwargs)
        return Response({"error": "You are not allowed to create a pet"}, status=status.HTTP_403_FORBIDDEN)


class PetAddOwnerAPIVIew(APIView):

    def post(self, request, pk):
        pet = Pet.objects.get(id=pk)
        pet.owner = User.objects.get(id=request.data['owner'])
        pet.save()
        return Response({"message": "Pet adopted successfully"}, status=status.HTTP_200_OK)
