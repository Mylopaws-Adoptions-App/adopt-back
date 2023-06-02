from pyfcm import FCMNotification
from django.conf import settings

APP_ROUTES_PAGES = {
    "Home" : 0,
    "Ads" : 1,
    "Chat" : 2,
    "Profile" : 3,
}
DEFAULT_PAGE = "/landingPage"

def sendnotif(reg_token, title, message, data_message={}):
    push_service = FCMNotification(api_key=settings.FIREBASE_KEY)
    # Your api-key can be gotten from:  https://console.firebase.google.com/project/<project-name>/settings/cloudmessaging
    if isinstance(reg_token,list):
        registration_ids = reg_token
    else:
        registration_ids = [reg_token]
    result = push_service.notify_multiple_devices(
        registration_ids=registration_ids, message_title=title, message_body=message, data_message=data_message)
    return result


if __name__ == "__main__":
    reg_token = "YOUR_REG"
    sendnotif(reg_token, "Hello", "World")