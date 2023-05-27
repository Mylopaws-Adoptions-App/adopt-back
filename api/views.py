from django.shortcuts import render
from .models import Pet, PetType, Report, OwnerSwipe
import os
import json
from datetime import timedelta
from django.utils import timezone
from .permission import IsOwnerOrAdopter
from django.core.files import File
from user.models import Profile
from chat.models import Chatroom
from .serializers import PetListSerializer, PetDetailSerializer, PetTypeSerializer, ReportSerializer
from rest_framework import generics
from django.forms import ValidationError
from utils.mail import send_mail
from rest_framework import status
from user.serializers import ProfileSerializer
from rest_framework.response import Response
from rest_framework.views import APIView
from rest_framework import status
from django.contrib.auth import get_user_model
# Create your views here.
from utils.sendnotif import *
User = get_user_model()


class QuestionAPIView(APIView):
    authentication_classes = []
    permission_classes = []

    def get(self, request):
        rescuer_questions = {
            '1': {'question': 'What is your Name?', 'type': 'input'},
            '2': {'question': 'What is your Age?', 'type': 'number'},
            '3': {'question': 'What is your Email?', 'type': 'input'},
            '4': {'question': 'Add a picture of yourself', 'type': 'images'},
            '5': {'question': 'What species is it?', 'options': ['Dog', 'Cat'], 'type': 'MCQ'},
            '6': {'question': "What is the name of your pet?", 'type':'input'},
            '7': {'question': 'What is the age of the pet in months?', 'type': 'number'},
            '8': {'question': 'Add 3-4 pictures of your pet', 'type': 'images'},
            '9': {'question': 'Does the pawchild have separation anxiety from you?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '10': {'question': 'Is the pet vaccinated?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '11': {'question': 'Is the pet dewormed?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '12': {'question': 'Tell us a bit about the history of the pup/kitten', 'type': 'description'},
            '13': {'question': 'Is the pup/kitten friendly with other animals?', 'type': 'description'},
            '14': {'question': 'What is his/her favourite food?', 'type': 'input'},
            '15': {'question': 'Is the pup/kitten child friendly / stranger friendly?', 'type': 'description'},
            '16': {'question': 'Is the pawchild trained?', 'type': 'input'},
            '17': {'question': 'If the pup/kitten is outdoors, will he/she be independent or dependent on the pet parent?', 'type': 'input'},
            '18': {'question': 'Any other behavioral traits you would like to mention?', 'type': 'description'},
        }

        adopter_questions = {
            '1': {'question': 'What is your Name?', 'type': 'input'},
            '2': {'question': 'What is your Age?', 'type': 'number'},
            '3': {'question': 'What is your Email?', 'type': 'input'},
            '4': {'question': 'Add a picture of yourself', 'type': 'images'},
            '5': {'question': 'Are you a previous pet parent? ', 'type': 'input'},
            '6': {'question': 'What type of accomodation do you live in?', 'options': ['Owned', 'Rented'], 'type': 'MCQ'},
            '7': {'question': 'Is everyone in your family happy with you bringing a pet home?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '8': {'question': 'Will your pet be mostly indoors or outdoors during the day?', 'type': 'description'},
            '9': {'question': "In your absence, will you have an arrangement for someone to take care of your pet?", 'type': 'input'},
            '10': {'question': 'Do you have a rough idea on the expenses incurred to manage a pet?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '11': {'question': 'Do you travel frequently?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '12': {'question': 'Are you okay with a 10-12 year commitment which comes with having a pet in your life?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
        }

        pet_questions = {
            '5': {'question': 'What species is it?', 'options': ['Dog', 'Cat'], 'type': 'MCQ'},
            '6': {'question': "What is the name of your pet?", 'type': 'input'},
            '7': {'question': 'What is the age of the pet in months?', 'type': 'number'},
            '8': {'question': 'Add 3-4 pictures of your pet', 'type': 'images'},
            '9': {'question': 'Does the pawchild have separation anxiety from you?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '10': {'question': 'Is the pet vaccinated?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '11': {'question': 'Is the pet dewormed?', 'options': ['Yes', 'No'], 'type': 'Boolean'},
            '12': {'question': 'Tell us a bit about the history of the pup/kitten', 'type': 'description'},
            '13': {'question': 'Is the pup/kitten friendly with other animals?', 'type': 'description'},
            '14': {'question': 'What is his/her favourite food?', 'type': 'input'},
            '15': {'question': 'Is the pup/kitten child friendly / stranger friendly?', 'type': 'description'},
            '16': {'question': 'Is the pawchild trained?', 'type': 'input'},
            '17': {'question': 'If the pup/kitten is outdoors, will he/she be independent or dependent on the pet parent?', 'type': 'input'},
            '18': {'question': 'Any other behavioral traits you would like to mention?', 'type': 'description'},
        }

        existing_questions = {
            '1': {'question': 'What is your Name?', 'type': 'input'},
            '2': {'question': 'What is your Age?', 'type': 'number'},
            '3': {'question': 'What is your Email?', 'type': 'input'},
            '4': {'question': 'what is your Address?', 'type': 'input'},
            '5': {'question': 'Add 1-4 pictures of yourself', 'type': 'images'},
        }
        job = self.request.query_params.get('job', None)
        if job == 'rescuer':
            return Response(rescuer_questions)
        elif job == 'adopter':
            return Response(adopter_questions)
        elif job == 'pet':
            return Response(pet_questions)
        elif job == 'existing':
            return Response(existing_questions)
        return Response({'message': 'Invalid job'}, status=status.HTTP_400_BAD_REQUEST)


class SuggestionsAPIView(APIView):
    authentication_classes = []
    permission_classes = []

    def get(self, request):
        job = request.data.get("job")
        if job == "Rescuer":
            data = {
                "message": ["Do you want to start coming for a few weekends to meet the pup in similar surroundings? It will help getting the pup familiarised.", 
                "It will help to get a trainer who can help you. Mylopaws Team will be able to help you!",
                "If you want any medical consultation, Mylopaws is partnered with top hospitals across the city and will be able to give you good offers.",
                ]
            }
            return Response(data)
        elif job == "Adopter":
            data = {
                "message": ["Can I start coming for a few weekends to meet the pup in your home? It will help getting the pup familiarised.",
                            "Can we meet at hospitals registered with Mylopaws for an easier adoption process?"
                            "I am a new pet parent. Can I keep talking to you as I start my pet parent journey?"
                           ]
            }
            return Response(data)
        else:
            return Response("Invalid Job")


class PetTypeAPIView(generics.ListAPIView):
    permission_classes = [IsOwnerOrAdopter]
    queryset = PetType.objects.all()
    serializer_class = PetTypeSerializer


class OwnerListAPIView(generics.ListAPIView):
    permission_classes = [IsOwnerOrAdopter]
    serializer_class = ProfileSerializer

    def get_queryset(self):
        return Profile.objects.filter(job="Owner", hide=False)

    def get(self, request, *args, **kwargs):

        if request.user.profile.job != "Rescuer":
            return Response("You need to be an rescuer", status=status.HTTP_400_BAD_REQUEST)
        return self.list(request, *args, **kwargs)


class PetListAPIView(generics.ListCreateAPIView):
    # queryset = Pet.objects.all()
    permission_classes = [IsOwnerOrAdopter]
    serializer_class = PetListSerializer

    def get_queryset(self):
        some_day_last_week = timezone.now().date() - timedelta(days=7)
        monday_of_last_week = some_day_last_week - \
            timedelta(days=(some_day_last_week.isocalendar()[2] - 1))
        monday_of_this_week = monday_of_last_week + timedelta(days=7)
        queryset = Pet.objects.filter(
            adopted=False, rescuer__profile__hide=False, is_deleted=False).exclude(owner_swipes__owner=self.request.user.profile, owner_swipes__created_at__gte=monday_of_this_week)
        return queryset

    def create(self, request, *args, **kwargs):
        if request.user.profile.job == "Rescuer":
            return Response(PetListSerializer(PetListSerializer(context={'request': request}).create2(request.data)).data)
        # return super().create(request, *args, **kwargs)
        return Response({"error": "You are not allowed to create a pet"}, status=status.HTTP_403_FORBIDDEN)


class PetDetailAPIView(generics.RetrieveAPIView):
    serializer_class = PetDetailSerializer
    permission_classes = [IsOwnerOrAdopter]

    def get_object(self):
        if self.kwargs.get('id'):
            activity = Pet.objects.filter(
                id=self.kwargs.get('id'), is_deleted=False, adopted=False, rescuer__profile__hide=False)
        else:
            raise ValidationError("Campaign id was not passed in the url")
        if activity.exists():
            return activity[0]
        else:
            raise ValidationError("Campaign does not exist")


class MyPetsRescueAPIView(generics.ListAPIView):
    serializer_class = PetListSerializer
    permission_classes = [IsOwnerOrAdopter]

    def get_queryset(self):
        return Pet.objects.filter(rescuer=self.request.user)


class MyPetsOwnerAPIView(generics.ListAPIView):
    serializer_class = PetListSerializer
    permission_classes = [IsOwnerOrAdopter]

    def get_queryset(self):
        return Pet.objects.filter(owner=self.request.user)


class PetAddOwnerAPIVIew(APIView):
    permission_classes = [IsOwnerOrAdopter]

    def post(self, request, pk):
        pet = Pet.objects.get(id=pk, rescuer=request.user)
        pet.owner = User.objects.filter(
            id=request.data['owner'], profile__job="Owner").exclude(id=request.user.id).first()
        pet.save()
        if not pet.owner:
            return Response({"error": "User does not exist or is not an owner"}, status=status.HTTP_400_BAD_REQUEST)
        return Response({"message": "Pet adoption underway"}, status=status.HTTP_200_OK)


class PetAdoptOwnerAPIVIew(APIView):
    permission_classes = [IsOwnerOrAdopter]

    def post(self, request, pk):
        pet = Pet.objects.get(id=pk, owner=request.user, adopted=False)
        pet.adopted = True
        pet.save()
        return Response({"message": "Pet adopted successfully"}, status=status.HTTP_200_OK)


class PetRemoveOwnerAPIVIew(APIView):
    permission_classes = [IsOwnerOrAdopter]

    def post(self, request, pk):
        pet = Pet.objects.filter(
            id=pk, owner=request.user, adopted=False).first()
        if not pet:
            return Response({"error": "Pet does not exist or is already adopted"}, status=status.HTTP_400_BAD_REQUEST)
        pet.owner = None
        pet.adopted = False
        pet.save()
        return Response({"message": "Pet adoption cancelled"}, status=status.HTTP_200_OK)


class AddSwipeOwnerAPIView(APIView):
    permission_classes = [IsOwnerOrAdopter]

    def post(self, request, pk):

        user: User = User.objects.get(id=pk, profile__hide=False)
        profile = user.profile
        if profile == request.user.profile:
            return Response({"message": "You cannot swipe yourself"}, status=status.HTTP_400_BAD_REQUEST)
        if request.user.profile.job != "Rescuer":
            return Response({"message": "Only Rescuer can swipe Owners"}, status=status.HTTP_400_BAD_REQUEST)
        if profile.job != "Owner":
            return Response({"message": "You can only swipe Owners"}, status=status.HTTP_400_BAD_REQUEST)
        profile.swipes.others.add(request.user.profile)
        if profile.reg_token:
            sendnotif(profile.reg_token, "You have been swiped!!!", f"You have been swiped by {request.user.profile.name}")
        pets = request.user.rescued_pets.filter(swipes__id=user.profile.id)
        if pets.exists():
            chatroom = Chatroom.objects.filter(users__id=request.user.id).filter(
                users__id=profile.user.id).first()
            if not chatroom:
                chatroom = Chatroom.objects.create()
                chatroom.users.add(request.user, profile.user)
            if profile.reg_token:
                sendnotif(profile.reg_token, "You have been Matched!!!",
                          f"You have been matched with {request.user.profile.name}")
            if request.user.profile.reg_token:
                sendnotif(request.user.profile.reg_token, "You Have a Match!!!",
                          f"You have been matched with {profile.name}")
            return Response({"message": "Person Matched", "chatroom": chatroom.static_id, "pets": PetListSerializer(pets, many=True).data}, status=status.HTTP_200_OK)
        return Response({"message": "Person Swiped"}, status=status.HTTP_200_OK)


class AddSwipePetAPIView(APIView):
    permission_classes = [IsOwnerOrAdopter]

    def post(self, request, pk):
        pet: Pet = Pet.objects.filter(
            id=pk, adopted=False, is_deleted=False, rescuer__profile__hide=False).first()
        if not pet:
            return Response("No such pet exists", status=status.HTTP_404_NOT_FOUND)
        profile = request.user.profile
        if profile.job != "Owner":
            return Response({"message": "You can only swipe Owners not pets"}, status=status.HTTP_400_BAD_REQUEST)
        OwnerSwipe.objects.create(owner=request.user.profile, pet=pet)
        if request.data.get('type') == "Liked":
            pet.swipes.add(profile)
            profile = pet.rescuer.profile
            if profile.reg_token:
                sendnotif(profile.reg_token, "Your Pet has been swiped!!!",
                          f"Your pet has been swiped by {request.user.profile.name}")
            if request.user.profile.swipes.others.filter(id=profile.id).exists():
                chatroom = Chatroom.objects.filter(users__id=request.user.id).filter(
                    users__id=profile.user.id).first()
                pets = pet.rescuer.rescued_pets.filter(
                    swipes__id=request.user.profile.id)
                if not chatroom:
                    chatroom = Chatroom.objects.create()
                    chatroom.users.add(request.user, profile.user)
                if profile.reg_token:
                    sendnotif(profile.reg_token, "You have been Matched!!!",
                              f"{profile.name}, You have been matched with {request.user.profile.name}")
                if request.user.profile.reg_token:
                    sendnotif(request.user.profile.reg_token, "You Have a Match!!!",
                              f"{request.user.profile.name}, You have been matched with {profile.name}")
                return Response({"message": "Pet Matched", "chatroom": chatroom.static_id, "pets": PetListSerializer(pets, many=True).data}, status=status.HTTP_200_OK)
        return Response({"message": "Pet Swiped"}, status=status.HTTP_200_OK)


class LikedPeopleAPIView(APIView):
    permission_classes = [IsOwnerOrAdopter]

    def get(self, request):
        if request.user.profile.job == "Owner":
            profiles = request.user.profile.swipes.others.exclude(
                user__rescued_pets__swipes__id=request.user.profile.id).filter(hide=False)
            pets = Pet.objects.filter(rescuer__profile__in=profiles)
            return Response(PetListSerializer(pets, many=True).data)
        elif request.user.profile.job == "Rescuer":
            profiles = Profile.objects.filter(pet_swipes__rescuer=request.user).exclude(
                swipes__others__id=request.user.profile.id).filter(hide=False)
            return Response(ProfileSerializer(profiles, many=True).data)


class UpdateProfileQuestionAPIView(APIView):

    def patch(self, request):
        id = request.data.get('id')
        answer = request.data.get('answer')
        data = request.user.profile.data
        data = json.loads(data)
        data[id]['answer'] = answer
        data = json.dumps(data)
        request.user.profile.data = data
        request.user.profile.save()
        return Response({"message": "success"}, status=status.HTTP_200_OK)


class UpdatePetQuestionAPIView(APIView):
    permission_classes = [IsOwnerOrAdopter]

    def patch(self, request, pet_id):
        id = request.data.get('id')
        answer = request.data.get('answer')
        pet = Pet.objects.get(id=pet_id, rescuer=request.user,
                              adopted=False, is_deleted=False)
        data = pet.data
        data = json.loads(data)
        data[id]['answer'] = answer
        data = json.dumps(data)
        pet.data = data
        pet.save()
        return Response({"message": "success"}, status=status.HTTP_200_OK)


class SendNotifAPIView(APIView):
    permission_classes = []
    authentication_classes = []

    def post(self, request):
        sendnotif(request.data.get('reg_token'), request.data.get(
            'title'), request.data.get('body'))
        return Response({"message": "success"}, status=status.HTTP_200_OK)


class PetRescuerAdoptAPIView(APIView):
    permission_classes = [IsOwnerOrAdopter]

    def patch(self, request, pk):
        pet: Pet = Pet.objects.filter(id=pk, is_deleted=False).first()
        if not pet:
            return Response("No such pet exists", status=status.HTTP_404_NOT_FOUND)
        pet.adopted = not pet.adopted
        pet.save()
        return Response({"message": "success"}, status=status.HTTP_200_OK)


class ReportUserAPIView(APIView):

    def post(self, request, pk):
        user: User = User.objects.filter(id=pk).first()
        if not user:
            return Response("No such User exists", status=status.HTTP_404_NOT_FOUND)
        if user == request.user:
            return Response("You cannot report yourself", status=status.HTTP_400_BAD_REQUEST)
        if Report.objects.filter(reported_by=request.user, reported=user).exists():
            return Response("You have already reported this user", status=status.HTTP_400_BAD_REQUEST)
        report = Report.objects.create(
            reported_by=request.user, reported=user, reason=request.data.get('reason'))
        message = f"{user.profile.name} has been reported by {request.user.profile.name} for {request.data.get('reason')}"
        send_mail(["customercare@mylopaws.com"], "User Reported", message)
        return Response(ReportSerializer(report).data, status=status.HTTP_201_CREATED)


class DeleteUserAPIView(APIView):

    def delete(self, request):
        request.user.username += "_deleted"
        request.user.is_active = False
        request.user.save()
        request.user.profile.is_deleted = True
        request.user.profile.save()
        return Response({"message": "success"}, status=status.HTTP_200_OK)