from rest_framework import generics
from rest_framework.permissions import IsAuthenticated

from .models import Reminder
from .reminder_serializer import ReminderSerializer


class ReminderListView(generics.ListAPIView):

    serializer_class = ReminderSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):

        return Reminder.objects.filter(
            schedule__user=self.request.user
        ).order_by("reminder_time")


class ReminderUpdateView(generics.UpdateAPIView):

    serializer_class = ReminderSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):

        return Reminder.objects.filter(
            schedule__user=self.request.user
        )