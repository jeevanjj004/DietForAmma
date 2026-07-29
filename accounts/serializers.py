from rest_framework import serializers
from .models import User

class RegisterSerializer(serializers.ModelSerializer):
    password = serializers.CharField(write_only=True)

    class Meta:
        model = User
        fields = ['username', 'email', 'password']

    def create(self, validated_data):
        return User.objects.create_user(**validated_data)


from .models import PregnancyProfile

class PregnancyProfileSerializer(serializers.ModelSerializer):
    class Meta:
        model = PregnancyProfile
        fields = [
            "age",
            "pregnancy_week",
            "due_date",
            "blood_group",
            "doctor_name",
            "emergency_contact",
        ]