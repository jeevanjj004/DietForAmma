from rest_framework import serializers
from .models import Schedule
from rest_framework import serializers
from .models import Reminder

class ScheduleSerializer(serializers.ModelSerializer):

    class Meta:
        model = Schedule
        fields = "__all__"
        read_only_fields = ("user",)



