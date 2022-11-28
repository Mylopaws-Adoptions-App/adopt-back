from django.shortcuts import render
from .models import Pet, PetType
import os
from django.core.files import File
from user.models import Profile
from chat.models import Chatroom
from .serializers import PetListSerializer, PetDetailSerializer, PetTypeSerializer
from rest_framework import generics
from django.forms import ValidationError
from rest_framework import status
from user.serializers import ProfileSerializer
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework import status
from django.contrib.auth import get_user_model
# Create your views here.
User = get_user_model()


class QuestionAPIView(APIView):
    authentication_classes = []
    permission_classes = []

    def get(self, request):
        rescuer_questions = {
            '1':{'question':'What species is it?', 'options':['Dog', 'Cat'], 'type':'MCQ'},
            '2':{'question':'What is the name of your pet', 'type':'input'},
            '3':{'question':'What is the age of the pet', 'type':'number'},
            '4':{'question':'Add 3-4 pictures', 'type':'images'},
            '5':{'question':'Add a video', 'type':'video'},
            '6':{'question':'Is the pet vaccinated?', 'options':['Yes', 'No'], 'type':'Boolean'},
            '7':{'question':'Is the pet dewormed?', 'options':['Yes', 'No'], 'type':'Boolean'},
            '8':{'question':'Pet Description', 'type':'description'},
        }

        adopter_questions = {
            '1':{'question':'What is your Name?', 'type':'input'},
            '2':{'question':'What is your Age?', 'type':'number'},
            '3':{'question':'What is your Email?', 'type':'input'},
            '4':{'question':'Does anyone in home have pet allergies?', 'options':['Yes', 'No'], 'type':'Boolean'},
            '5':{'question':'If you are not home, is pet tied?', 'options':['Yes', 'No'], 'type':'Boolean'},
            '6':{'question':'Commitment ?', 'options':['Yes', 'No'], 'type':'Boolean'},
            '7':{'question':'How can you take care of the pet', 'type':'input'},
            '8':{'question':'Where is dog?', 'options':['tied outside', 'tied indoors', 'loose inside', 'loose outside'],'type':'MCQ'},
            '9':{'question':'Add 1-4 pictures', 'type':'images'},
        }
        job = self.request.query_params.get('job', None)
        if job == 'rescuer':
            return Response(rescuer_questions)
        elif job == 'adopter':
            return Response(adopter_questions)
        return Response({'message': 'Invalid job'}, status=status.HTTP_400_BAD_REQUEST)



class PetTypeAPIView(generics.ListAPIView):
    queryset = PetType.objects.all()
    serializer_class = PetTypeSerializer

class OwnerListAPIView(generics.ListAPIView):
    serializer_class = ProfileSerializer

    def get_queryset(self):
        return Profile.objects.filter(job="Owner")
    
    def get(self, request, *args, **kwargs):

        if request.user.profile.job != "Rescuer":
            return Response("You need to be an rescuer", status=status.HTTP_400_BAD_REQUEST)
        return self.list(request, *args, **kwargs)


class PetListAPIView(generics.ListCreateAPIView):
    # queryset = Pet.objects.all()
    serializer_class = PetListSerializer

    def get_queryset(self):
        queryset = Pet.objects.filter(adopted=False)
        type = self.request.query_params.get('type', None)
        if type is not None:
            queryset = queryset.filter(pet_type__name=type)
        return queryset

    def create(self, request, *args, **kwargs):
        if request.user.profile.job == "Rescuer":
            return Response(PetListSerializer(PetListSerializer(context={'request':request}).create2(request.data)).data)
        # return super().create(request, *args, **kwargs)
        return Response({"error": "You are not allowed to create a pet"}, status=status.HTTP_403_FORBIDDEN)


class PetDetailAPIView(generics.RetrieveAPIView):
    serializer_class = PetDetailSerializer

    def get_object(self):
        if self.kwargs.get('id'):
            activity = Pet.objects.filter(
                id=self.kwargs.get('id'), is_deleted=False, adopted=False)
        else:
            raise ValidationError("Campaign id was not passed in the url")
        if activity.exists():
            return activity[0]
        else:
            raise ValidationError("Campaign does not exist")


class MyPetsRescueAPIView(generics.ListAPIView):
    serializer_class = PetListSerializer

    def get_queryset(self):
        return Pet.objects.filter(rescuer=self.request.user)

class MyPetsOwnerAPIView(generics.ListAPIView):
    serializer_class = PetListSerializer

    def get_queryset(self):
        return Pet.objects.filter(owner=self.request.user)


class PetAddOwnerAPIVIew(APIView):

    def post(self, request, pk):
        pet = Pet.objects.get(id=pk, rescuer=request.user)
        pet.owner = User.objects.filter(id=request.data['owner'], profile__job="Owner").exclude(id=request.user.id).first()
        pet.save()
        if not pet.owner:
            return Response({"error": "User does not exist or is not an owner"}, status=status.HTTP_400_BAD_REQUEST)
        return Response({"message": "Pet adoption underway"}, status=status.HTTP_200_OK)


class PetAdoptOwnerAPIVIew(APIView):

    def post(self, request, pk):
        pet = Pet.objects.get(id=pk, owner=request.user, adopted=False)
        pet.adopted = True
        pet.save()
        return Response({"message": "Pet adopted successfully"}, status=status.HTTP_200_OK)


class PetRemoveOwnerAPIVIew(APIView):

    def post(self, request, pk):
        pet = Pet.objects.filter(id=pk, owner=request.user, adopted=False).first()
        if not pet:
            return Response({"error": "Pet does not exist or is already adopted"}, status=status.HTTP_400_BAD_REQUEST)
        pet.owner = None
        pet.adopted = False
        pet.save()
        return Response({"message": "Pet adoption cancelled"}, status=status.HTTP_200_OK)


class AddSwipeOwnerAPIView(APIView):

    def post(self, request, pk):

        user:User = User.objects.get(id=pk)
        profile = user.profile
        if profile == request.user.profile:
            return Response({"message": "You cannot swipe yourself"}, status=status.HTTP_400_BAD_REQUEST)
        if request.user.profile.job != "Rescuer":
            return Response({"message": "Only Rescuer can swipe Owners"}, status=status.HTTP_400_BAD_REQUEST)
        print(profile.job, "test", request.user.profile.job)
        if profile.job != "Owner":
            return Response({"message": "You can only swipe Owners"}, status=status.HTTP_400_BAD_REQUEST)
        profile.swipes.others.add(request.user.profile)
        pets = request.user.rescued_pets.filter(swipes__id=user.profile.id)
        if pets.exists():
            chatroom = Chatroom.objects.filter(users__id=request.user.id).filter(users__id=profile.user.id).first()
            if not chatroom:
                chatroom = Chatroom.objects.create()
                chatroom.users.add(request.user, profile.user)
            return Response({"message":"Person Matched", "chatroom":chatroom.static_id, "pets":PetListSerializer(pets, many=True).data}, status=status.HTTP_200_OK)
        return Response({"message":"Person Swiped"}, status=status.HTTP_200_OK)


class AddSwipePetAPIView(APIView):

    def post(self, request, pk):
        pet:Pet = Pet.objects.filter(id=pk, adopted=False, is_deleted=False).first()
        if not pet:
            return Response("No such pet exists", status=status.HTTP_404_NOT_FOUND)
        profile = request.user.profile
        if profile.job != "Owner":
            return Response({"message": "You can only swipe Owners not pets"}, status=status.HTTP_400_BAD_REQUEST)
        pet.swipes.add(profile)
        profile = pet.rescuer.profile
        if request.user.profile.swipes.others.filter(id=profile.id).exists():
            chatroom = Chatroom.objects.filter(users__id=request.user.id).filter(users__id=profile.user.id).first()
            pets = pet.rescuer.rescued_pets.filter(swipes__id=request.user.profile.id)
            if not chatroom:
                chatroom = Chatroom.objects.create()
                chatroom.users.add(request.user, profile.user)
            return Response({"message":"Pet Matched", "chatroom":chatroom.static_id, "pets":PetListSerializer(pets, many=True).data}, status=status.HTTP_200_OK)
        return Response({"message":"Pet Swiped"}, status=status.HTTP_200_OK)


class TestClassAPIView(APIView):
    permission_classes = []
    authentication_classes = []

    def post(self, request):
        print(request.FILES)
        folder = 'c:\\Users\\siddharth\\Desktop\\'
        file_name = 'albert.txt'
        file_path = os.path.join(folder, file_name)
        if not os.path.isdir(folder):
            os.mkdir(folder)
        f = request.FILES['file']
        model_file = File(f)
        model_file.save('path/to/wherever.ext', f.readlines(), True)
        return Response({"message": "success"}, status=status.HTTP_200_OK)
