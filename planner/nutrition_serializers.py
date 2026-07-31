from rest_framework import serializers

from .models import WaterIntake


class WaterIntakeSerializer(serializers.ModelSerializer):

    class Meta:
        model = WaterIntake
        fields = [
            "id",
            "amount",
            "intake_time",
            "intake_date",
        ]
        read_only_fields = [
            "id",
            "intake_time",
            "intake_date",
        ]