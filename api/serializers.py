from xml.dom import ValidationErr
import json
from rest_framework import serializers
from .models import PetImage, PetType, Pet, Report
import json

class PetTypeSerializer(serializers.ModelSerializer):

    class Meta:
        model = PetType
        fields = ('id', 'name')

class PetListSerializer(serializers.ModelSerializer):
    data = serializers.SerializerMethodField()
    photo = serializers.SerializerMethodField()
    # pet_type = serializers.CharField(source='pet_type.name')

    class Meta:
        model = Pet
        fields = ('id', 'name', 'video', 'data', 'rescuer', 'photo', 'adopted')
        read_only_fields = ('id', 'rescuer', 'owner')

    def get_data(self, obj):
        if obj.data:
            if type(obj.data) == str:
                k = obj.data.replace("\n", '\\n')
                return json.loads(k)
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
        # video = data.getlist('video')[0]
        # data.pop('video')
        data = data.dict()   
        pet = Pet.objects.create(**data, rescuer=self.context['request'].user)
        try:
            import json
            extra = json.loads(data['data'])
            pet.pet_type = PetType.objects.get(name=extra["1"]['answer'])
            if not pet.pet_type:
                pet.pet_type = PetType.objects.get_or_create(name="Other")[0]
        except Exception as e:
            print(e, "error")
        # pet.video = video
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
            if type(obj.data) == str:
                k = obj.data.replace("\n", '\\n')
                return json.loads(k)
            return json.loads(obj.data)


    def save(self, validated_data):
        return Pet.objects.create(**validated_data, rescuer=self.context['request'].user)

    def get_photo(self, instance):
        images = instance.photo.all()
        links = []
        for image in images:
            links.append({"path": image.image.url, "id": image.id})
        return links

class ReportSerializer(serializers.ModelSerializer):
    class Meta:
        model = Report
        fields = ('id', 'reported_by', 'reported', 'reason')
        read_only_fields = ('id', 'reporter')

    def save(self, validated_data):
        return Report.objects.create(**validated_data, reporter=self.context['request'].user)