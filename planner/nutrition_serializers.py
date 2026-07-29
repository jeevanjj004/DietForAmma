from rest_framework import serializers
from .models import Meal, WaterIntake


class MealSerializer(serializers.ModelSerializer):

    class Meta:
        model = Meal
        fields = "__all__"
        read_only_fields = ["user"]


class WaterSerializer(serializers.ModelSerializer):

    class Meta:
        model = WaterIntake
        fields = "__all__"
        read_only_fields = [
            "user",
            "intake_time",
        ]