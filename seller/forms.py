from django import forms
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth.models import User
from django.forms import ValidationError
import re


# Create your forms here.
class SignUpForm(UserCreationForm):
    def __init__(self, *args, **kwargs):
        super(SignUpForm, self).__init__(*args, **kwargs)
        self.fields['username'].label = "Mobile Number"
        self.fields['username'].help_text = 'Mobile number up to 13 digits allowed with indian country code.'

    # email = forms.EmailField(label='Email', help_text='Required. Enter an existing email address.')
    class Meta:
        model = User
        fields = ['username', 'password1', 'password2']

    def clean(self):
        super(SignUpForm, self).clean()

        # getting username and password from cleaned_data
        # email = self.cleaned_data['email']
        username = self.cleaned_data.get('username')
        password1 = self.cleaned_data.get('password1')
        password2 = self.cleaned_data.get('password2')
        print(username, password1, password2)
        mobile_regex = '^(\+)([91])(\d{11})$'
        try:
            print(re.search(mobile_regex, username))
            print(re.search('^(\+)([91])(\d{11})$', username))
        except Exception as e:
            print(e)

        if len(username) < 13 and len(username) > 10:
            self._errors['username'] = self.error_class(['A minimum of 13 characters is required with country code'])
        elif not re.search(mobile_regex, username):
            raise ValidationError("Phone number up to 13 digits allowed with indian country code.")

        user = User.objects.filter(username__iexact=username).exists()
        if user:
            raise ValidationError('You can not use this username.')

        
        return self.cleaned_data


class UserCacheMixin:
    user_cache = None


class SignIn(UserCacheMixin, forms.Form):
    password = forms.CharField(label='Password', strip=False, widget=forms.PasswordInput)

    def __init__(self, *args, **kwargs):
        super().__init__(*args, **kwargs)

        # if settings.USE_REMEMBER_ME:
        self.fields['remember_me'] = forms.BooleanField(label='Remember me', required=False)

    def clean_password(self):
        password = self.cleaned_data['password']

        if not self.user_cache:
            return password

        if not self.user_cache.check_password(password):
            raise ValidationError('You entered an invalid password.')

        return password


class SignInForm(SignIn):
    username = forms.CharField(label='Username')

    @property
    def field_order(self):
        # if settings.USE_REMEMBER_ME:
        return ['username', 'password', 'remember_me']
        # return ['username', 'password']

    def clean_username(self):
        username = self.cleaned_data['username']
        user = User.objects.filter(username=username, is_seller=True).first()
        if not user:
            raise ValidationError('You entered an invalid username.')

        if not user.is_active:
            raise ValidationError('This account is not active.')

        self.user_cache = user

        return username

# class SellerForm(UserCreationForm):
#     email = forms.EmailField(required=True)
#     phone_number = forms.CharField(required=True)
#
#     def __init__(self, *args, **kwargs):
#         super(SellerForm, self).__init__(*args, **kwargs)
#         for visible in self.visible_fields():
#             visible.field.widget.attrs['class'] = 'form-control'
#
#     class Meta:
#         model = User
#         fields = ("username", "email", "password1", "password2", "phone_number")
#
#     def clean(self):
#         super(SellerForm, self).clean()
#
#         # getting username and password from cleaned_data
#         username = self.cleaned_data.get('username')
#         password = self.cleaned_data.get('password1')
#
#         # validating the username and password
#         if len(username) < 5:
#             self._errors['username'] = self.error_class(['A minimum of 5 characters is required'])
#
#         if len(password) < 8:
#             self._errors['password1'] = self.error_class(['Password length should not be less than 8 characters'])
#
#         return self.cleaned_data
#
#     def save(self, commit=True):
#         user = super(SellerForm, self).save(commit=False)
#         user.email = self.cleaned_data['email']
#         if commit:
#             pass
#         # user.save()
#         return user
