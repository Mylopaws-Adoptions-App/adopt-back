from rest_framework import status
from rest_framework.response import Response
from rest_framework.generics import ListAPIView
from rest_framework.views import APIView
from rest_framework.authtoken.models import Token
from rest_framework.permissions import IsAuthenticated
from rest_framework.parsers import MultiPartParser, FormParser
from .serializers import IntraCityTravelDriverSerializer
from .models import IntraCityTravelDriver

class RegisterIntraCityTravelDriverView(APIView):
    permission_classes = [IsAuthenticated]
    serializer_class = IntraCityTravelDriverSerializer
    parser_classes = (MultiPartParser, FormParser)
    def post(self, request):
        api_key = request.headers.get('Authorization')
        api_key = api_key[6:]
        user_id = self.request.user.profile.id
        request.data['user_id'] = user_id
        token = Token.objects.filter(key=api_key).first()
        if token and token.key != api_key:
            return Response({'error': 'Invalid API key'}, status=status.HTTP_401_UNAUTHORIZED)
        serializer = IntraCityTravelDriverSerializer(data=request.data, context={'request': request})
        if serializer.is_valid():
            driver = serializer.save()
            return Response(serializer.data, status=status.HTTP_201_CREATED)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    def put(self, request, pk=None):
        try:
            driver = IntraCityTravelDriver.objects.get(pk=pk)
        except IntraCityTravelDriver.DoesNotExist:
            return Response({'error': 'Driver not found'}, status=status.HTTP_404_NOT_FOUND)

        serializer = IntraCityTravelDriverSerializer(driver, data=request.data, context={'request': request})
        if serializer.is_valid():
            driver = serializer.save()
            return Response(serializer.data, status=status.HTTP_200_OK)
        return Response(serializer.errors, status=status.HTTP_400_BAD_REQUEST)

    def get(self, request, pk=None):
        try:
            driver = IntraCityTravelDriver.objects.get(pk=pk)
        except IntraCityTravelDriver.DoesNotExist:
            return Response({'error': 'Driver not found'}, status=status.HTTP_404_NOT_FOUND)
        if driver:
            serializer = IntraCityTravelDriverSerializer(driver)
            return Response(serializer.data, status=status.HTTP_200_OK)
        else:
            return Response({'error': 'Driver not found'}, status=status.HTTP_404_NOT_FOUND)