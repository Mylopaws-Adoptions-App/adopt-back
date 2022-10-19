from xml.dom import ValidationErr
import json
from rest_framework import serializers
from .models import PetImage, PetType, Pet
import json

class PetTypeSerializer(serializers.ModelSerializer):

    class Meta:
        model = PetType
        fields = ('id', 'name')

class PetListSerializer(serializers.ModelSerializer):
    data = serializers.SerializerMethodField()
    photo = serializers.SerializerMethodField()

    class Meta:
        model = Pet
        fields = ('id', 'name', 'video', 'data', 'rescuer', 'photo')
        read_only_fields = ('id', 'rescuer', 'owner')

    def get_data(self, obj):
        if obj.data:
            return json.loads(obj.data)

    def get_photo(self, instance):
        images = instance.photo.all()
        links = []
        for image in images:
            links.append({"path": image.image.url, "id": image.id})
        return links

    def save(self, validated_data):
        return Pet.objects.create(**validated_data, rescuer=self.context['request'].user)

    def create2(self, data):
        data = data.copy()
        photos = data.getlist('photo')
        data.pop('photo')
        video = data.getlist('video')[0]
        data.pop('video')
        print(data, photos, video)
        data = data.dict()   
        print(data)
        pet = Pet.objects.create(**data, rescuer=self.context['request'].user)
        try:
            extra = data['data']
            extra = json.loads(extra)
            pet.pet_type = PetType.objects.get(name=extra["1"]['answer'])
        except Exception as e:
            print(e)
        pet.video = video
        photolist = []
        if len(photos) > 4 or len(photos) < 3:
            raise ValidationErr('Photos must be 3 to 4')
        for photo in photos:
            photolist.append(PetImage.objects.create(image=photo))
        pet.photo.set(photolist)
        pet.save()
        return pet

class PetDetailSerializer(serializers.ModelSerializer):
    rescuer = serializers.CharField(source='rescuer.username', read_only=True)
    photo = serializers.SerializerMethodField()
    data = serializers.SerializerMethodField()

    class Meta:
        model = Pet
        fields = ('id', 'name', 'rescuer', 'owner', 'photo', 'video', 'data')
        read_only_fields = ('id', 'rescuer', 'owner')

    def get_data(self, obj):
        if obj.data:
            return json.loads(obj.data)

    def save(self, validated_data):
        return Pet.objects.create(**validated_data, rescuer=self.context['request'].user)

    def get_photo(self, instance):
        images = instance.photo.all()
        links = []
        for image in images:
            links.append({"path": image.image.url, "id": image.id})
        return links