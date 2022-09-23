from rest_framework import serializers
from .models import PetType, Pet

class PetTypeSerializer(serializers.ModelSerializer):

    class Meta:
        model = PetType
        fields = ('id', 'name')

class PetListSerializer(serializers.ModelSerializer):
    pet_type = serializers.CharField(source='pet_type.name')

    class Meta:
        model = Pet
        fields = ('id', 'name', 'age', 'pet_type', 'breed', 'description', 'image')


class PetDetailSerializer(serializers.ModelSerializer):
    pet_type = serializers.CharField(source='pet_type.name')
    rescuer = serializers.CharField(source='rescuer.username', read_only=True)

    class Meta:
        model = Pet
        fields = ('id', 'name', 'age', 'rescuer', 'pet_type', 'breed', 'description', 'owner', 'image')

    def save(self, validated_data):
        return Pet.objects.create(**validated_data, rescuer=self.context['request'].user)