import requests
from rest_framework.response import Response
from rest_framework import status
from django.views.decorators.csrf import csrf_exempt
from rest_framework.decorators import api_view

@api_view(['POST'])
@csrf_exempt
def sendOTP(request):
    headers = {'Content-Type': "application/JSON"}
    # Add mobile number with 91 for India without + sign
    mobile = request.data.get('mobile')
    url = (f"https://control.msg91.com/api/v5/otp"
           f"?template_id=6683c2b3d6fc057dc17a52d2"
           f"&mobile={mobile}"
           f"&authkey=423708ABrmbapp6667f903P1"
           f"&realTimeResponse=")
    
    response = requests.post(url, headers=headers)
    data = response.json()
    if data['type'] == "success":
        return Response({'success': status.HTTP_200_OK, "message": "OTP Sent Successfully"})
    else:
        return Response({'error': status.HTTP_400_BAD_REQUEST, "message": "Failed to Send OTP"})
@csrf_exempt
@api_view(['GET'])
def verifyOTP(request):
    otp = request.GET.get('otp')
    mobile = request.GET.get('mobile')
    headers = {'authkey': "423708ABrmbapp6667f903P1"}
    response = requests.get(
        f'https://control.msg91.com/api/v5/otp/verify?otp={otp}&mobile={mobile}', headers=headers)
    data = response.json()
    if data['type'] == "success":
        return Response({'success': status.HTTP_200_OK, "message": "OTP Verified Successfully"})
    else:
        return Response({'error': status.HTTP_400_BAD_REQUEST, "message": "Invalid OTP"})

@csrf_exempt
@api_view(['GET'])
def resendOTP(request):
    mobile = request.GET.get('mobile')
    response = requests.get(
        f'https://control.msg91.com/api/v5/otp/retry?authkey=423708ABrmbapp6667f903P1&retrytype=text&mobile={mobile}')
    data = response.json()
    if data['type'] == "success":
        return Response({'success': status.HTTP_200_OK, "message": "OTP Resent Successfully"})
    else:
        return Response({'error': status.HTTP_400_BAD_REQUEST, "message": "Failed to Resend OTP"})
