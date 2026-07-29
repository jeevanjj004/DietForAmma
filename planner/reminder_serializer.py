from rest_framework import serializers
from .models import Reminder


class ReminderSerializer(serializers.ModelSerializer):
    title = serializers.CharField(
        source="schedule.title",
        read_only=True
    )

    category = serializers.CharField(
        source="schedule.category",
        read_only=True
    )

    class Meta:
        model = Reminder
        fields = [
            "id",
            "title",
            "category",
            "reminder_time",
            "sent",
            "read",
        ]