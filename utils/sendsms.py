import boto3
from django.conf import settings
import sys

def send_sms(phone_number, message):
    try:
        client = boto3.client(
            "sns",
            aws_access_key_id=settings.AWS_ACCESS_KEY_ID,
            aws_secret_access_key=settings.AWS_SECRET_ACCESS_KEY,
            region_name=settings.AWS_SES_REGION_NAME,
        )

        # client.set_sms_attributes(
        #     attributes={
        #         'DefaultSMSType': 'Transactional',
        #         'DeliveryStatusSuccessSamplingRate': '100',
        #         'DefaultSenderID': 'Mylopaws'
        #     }
        # )

        smsattrs = {
            'AWS.SNS.SMS.SenderID': {'DataType': 'String', 'StringValue': 'Mylopaws'},
            'AWS.SNS.SMS.SMSType': {'DataType': 'String', 'StringValue': 'Transactional'}
        }

        # Send your sms message.
        response = client.publish(
            PhoneNumber=phone_number,
            Message=message,
            MessageAttributes=smsattrs
        )
        print(response)
    except:
        print('Error------', sys.exc_info()[0])
