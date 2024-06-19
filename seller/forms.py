from django import forms
from django.contrib.auth.forms import UserCreationForm
from django.contrib.auth.models import User
from django.forms import ValidationError
import re
from user.models import Category, Subcategory


# Create your forms here.
class SignUpForm(UserCreationForm):
    categories = forms.ModelMultipleChoiceField(queryset=Category.objects.all(), required=False, widget=forms.CheckboxSelectMultiple)
    subcategories = forms.ModelMultipleChoiceField(queryset=Subcategory.objects.all(), required=False, widget=forms.CheckboxSelectMultiple)
    def __init__(self, *args, **kwargs):
        super(SignUpForm, self).__init__(*args, **kwargs)
        self.fields['username'].label = "Mobile Number"
        self.fields['username'].help_text = 'Mobile number up to 10 digits allowed with indian country code.'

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
        categories = self.cleaned_data.get('categories')
        subcategories = self.cleaned_data.get('subcategories')
        print(username, password1, password2)
        mobile_regex = '^[0-9]{10}$' # '^(\+)([91])(\d{11})$'
        if len(username) > 10:
            self._errors['username'] = self.error_class(['A minimum of 10 digit mobile number is required.'])
        elif not re.search(mobile_regex, username):
            raise ValidationError("Phone number up to 10 digits allowed.")

        user = User.objects.filter(username__iexact=username).exists()
        if user:
            raise ValidationError('You can not use this username.')

        if password1 and password1 != password2:
            raise ValidationError("Password and Confirm password do not match.")

        # Ensure categories and subcategories are provided if the user is a seller
        if self.cleaned_data.get('is_seller'):
            if not categories:
                self._errors['categories'] = self.error_class(['This field is required for sellers.'])
            if not subcategories:
                self._errors['subcategories'] = self.error_class(['This field is required for sellers.'])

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
