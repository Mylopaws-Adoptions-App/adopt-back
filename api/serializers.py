from xml.dom import ValidationErr
from rest_framework import serializers
from .models import PetImage, PetType, Pet

class PetTypeSerializer(serializers.ModelSerializer):

    class Meta:
        model = PetType
        fields = ('id', 'name')

class PetListSerializer(serializers.ModelSerializer):
    pet_type = serializers.CharField(source='pet_type.name')

    class Meta:
        model = Pet
        fields = ('id', 'name', 'age', 'pet_type', 'breed', 'description', 'video', 'description', 'is_vacc', 'is_dewormed', 'extra_data')
        read_only_fields = ('id', 'rescuer', 'owner')

    def save(self, validated_data):
        return Pet.objects.create(**validated_data, rescuer=self.context['request'].user)

    def create2(self, data):
        data = data.copy()
        pet_type = PetType.objects.filter(name=data['pet_type']).first()
        data.pop('pet_type')
        age = int(data['age'])
        data.pop('age')
        print(data)
        photos = data.getlist('photo')
        data.pop('photo')
        video = data.getlist('video')[0]
        data.pop('video')
        print(data, photos, video)
        data = data.dict()
        for key in data:
            if key != 'photo' or key != 'video':
                data[key] = data.get(key)[0]    
        print(data)
        pet = Pet.objects.create(**data, age=age, pet_type=pet_type, rescuer=self.context['request'].user)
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
    pet_type = serializers.CharField(source='pet_type.name')
    rescuer = serializers.CharField(source='rescuer.username', read_only=True)
    photo = serializers.SerializerMethodField()

    class Meta:
        model = Pet
        fields = ('id', 'name', 'age', 'rescuer', 'pet_type', 'breed', 'description', 'owner', 'photo', 'video', 'is_vacc', 'is_dewormed', 'extra_data')
        read_only_fields = ('id', 'rescuer', 'owner')

    def save(self, validated_data):
        return Pet.objects.create(**validated_data, rescuer=self.context['request'].user)

    def get_photo(self, instance):
        images = instance.photo.all()
        links = []
        for image in images:
            links.append({"path": image.image.url, "id": image.id})
        return links