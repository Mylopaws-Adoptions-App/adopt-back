import requests
import json
from django.conf import settings

# import checksum generation utility
# You can get this utility from https://developer.paytm.com/docs/checksum/
import paytmchecksum

class PatymHelper:

    def __init__(self, orderId):
        self.orderId = orderId

    def verify(self):
        # initialize a dictionary
        paytmParams = dict()

        # body parameters
        paytmParams["body"] = {

            # Find your MID in your Paytm Dashboard at https://dashboard.paytm.com/next/apikeys
            "mid" : settings.PATYMMID,

            # Enter your order id which needs to be check status for
            "orderId" : self.orderId,
        }

        # Generate checksum by parameters we have in body
        # Find your Merchant Key in your Paytm Dashboard at https://dashboard.paytm.com/next/apikeys
        checksum = paytmchecksum.generateSignature(json.dumps(paytmParams["body"]), "YOUR_MERCHANT_KEY")

        # head parameters
        paytmParams["head"] = {

            # put generated checksum value here
            "signature"	: checksum
        }

        # prepare JSON string for request
        post_data = json.dumps(paytmParams)

        # for Staging
        url = "https://securegw-stage.paytm.in/v3/order/status"

        # for Production
        # url = "https://securegw.paytm.in/v3/order/status"

        response = requests.post(url, data = post_data, headers = {"Content-type": "application/json"}).json()