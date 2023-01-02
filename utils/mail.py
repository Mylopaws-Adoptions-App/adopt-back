import boto3
from django.conf import settings
from django.urls import reverse

def send_mail(subject, recipient_list, message="", html_message=""):
    try:
        print("2")
        client = boto3.client(
            "ses",
            aws_access_key_id=settings.AWS_ACCESS_KEY_ID,
            aws_secret_access_key=settings.AWS_SECRET_ACCESS_KEY,
            region_name=settings.AWS_SES_REGION_NAME,
        )
        client.send_email(
            Destination={
                "ToAddresses": recipient_list,
            },
            Message={
                "Body": {
                    "Html": {
                        "Charset": "UTF-8",
                        "Data": html_message,
                    },
                    "Text": {
                        "Charset": "UTF-8",
                        "Data": message,
                    },
                },
                "Subject": {
                    "Charset": "UTF-8",
                    "Data": subject,
                },
            },
            ReplyToAddresses=[settings.AWS_SES_REPLY_TO_ADDRESSES],
            Source=settings.AWS_SES_FROM_EMAIL,
        )
        print("1", recipient_list)
        with open("mail_errors.txt", "a") as f:
            f.write(f"success {recipient_list}")
        f.close()
        return True
    except Exception as e:
        print("3")
        with open("mail_errors.txt", "a") as f:
            f.write(str(e))
        f.close()
        return False
