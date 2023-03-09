import paytmchecksum
from django.conf import settings
import json
import requests

class PaytmPaymentProcess:

    def __init__(self):
        self.mid = settings.PAYTM_MERCHANT_ID
        self.secret_key = settings.PAYTM_SECRET_KEY
        self.server_type = settings.PAYTM_PRODUCTION

    def verify_payment(self, orderId):
        print(self.mid)
        # initialize a dictionary
        paytmParams = dict()

        # body parameters
        paytmParams["body"] = {
            # Find your MID in your Paytm Dashboard at https://dashboard.paytm.com/next/apikeys
            "mid": self.mid,

            # Enter your order id which needs to be check status for
            "orderId": orderId,
        }

        # Generate checksum by parameters we have in body
        # Find your Merchant Key in your Paytm Dashboard at https://dashboard.paytm.com/next/apikeys
        checksum = paytmchecksum.generateSignature(json.dumps(paytmParams["body"]), self.secret_key)

        # head parameters
        paytmParams["head"] = {

            # put generated checksum value here
            "signature": checksum
        }

        # prepare JSON string for request
        post_data = json.dumps(paytmParams)

        if self.server_type:
            url = settings.PAYTM_PRODUCTION_URL
        else:
            url = settings.PAYTM_STAGING_URL

        response = requests.post(url, data=post_data, headers={"Content-type": "application/json"})

        if response.status_code == 200:
            response = response.json()
        else:
            response = {}

        # print(response)
        return response
