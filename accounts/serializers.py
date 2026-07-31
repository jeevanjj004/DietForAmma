from rest_framework import serializers

from .models import (
    User,
    PregnancyProfile,
    Guardian,
    SOSAlert,
    SOSLocation,
)


class PregnancyProfileSerializer(serializers.ModelSerializer):

    pregnancy_days = serializers.ReadOnlyField()
    pregnancy_week = serializers.ReadOnlyField()
    pregnancy_day = serializers.ReadOnlyField()
    pregnancy_progress = serializers.ReadOnlyField()
    trimester = serializers.ReadOnlyField()
    due_date = serializers.ReadOnlyField()

    class Meta:
        model = PregnancyProfile
        fields = [
            "id",
            "age",
            "height",
            "weight",
            "blood_group",
            "address",
            "current_pregnancy_day",
            "doctor_name",
            "hospital_name",
            "emergency_contact_name",
            "emergency_contact",
            "allergies",
            "high_risk",
            "notes",
            "pregnancy_days",
            "pregnancy_week",
            "pregnancy_day",
            "pregnancy_progress",
            "trimester",
            "due_date",
        ]


class UserProfileSerializer(serializers.ModelSerializer):

    pregnancy_profile = PregnancyProfileSerializer(
        read_only=True,
    )

    class Meta:
        model = User
        fields = [
            "id",
            "username",
            "email",
            "phone",
            "user_type",
            "pregnancy_profile",
        ]


class GuardianSerializer(serializers.ModelSerializer):

    guardian_username = serializers.CharField(
        source="guardian.username",
        read_only=True,
    )

    guardian_email = serializers.CharField(
        source="guardian.email",
        read_only=True,
    )

    class Meta:
        model = Guardian
        fields = [
            "id",
            "guardian",
            "guardian_username",
            "guardian_email",
            "relationship",
            "created_at",
        ]


class AddGuardianSerializer(serializers.Serializer):

    email = serializers.EmailField()

    relationship = serializers.CharField()

    def validate(self, attrs):

        email = attrs["email"]

        try:
            guardian = User.objects.get(email=email)
        except User.DoesNotExist:
            raise serializers.ValidationError(
                "Guardian email not found."
            )

        if guardian.user_type != "GUARDIAN":
            raise serializers.ValidationError(
                "Selected user is not registered as a guardian."
            )

        attrs["guardian"] = guardian

        return attrs


class SOSAlertSerializer(serializers.ModelSerializer):
    mother_username = serializers.CharField(
        source="mother.username",
        read_only=True,
    )

    mother_email = serializers.CharField(
        source="mother.email",
        read_only=True,
    )

    class Meta:
        model = SOSAlert
        fields = [
            "id",
            "mother",
            "mother_username",
            "mother_email",
            "latitude",
            "longitude",
            "message",
            "status",
            "created_at",
            "resolved_at",
        ]

    class Meta:
        model = SOSAlert
        fields = "__all__"


class CreateSOSSerializer(serializers.Serializer):

    latitude = serializers.FloatField()

    longitude = serializers.FloatField()

    message = serializers.CharField(
        required=False,
        default="Emergency! I need help.",
    )


class SOSLocationSerializer(serializers.ModelSerializer):

    class Meta:
        model = SOSLocation
        fields = "__all__"