from rest_framework import generics
from rest_framework.permissions import IsAuthenticated

from .models import Schedule
from .serializers import ScheduleSerializer

from datetime import date

class ScheduleListCreateView(generics.ListCreateAPIView):

    serializer_class = ScheduleSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        queryset = Schedule.objects.filter(user=self.request.user)

        category = self.request.query_params.get("category")
        today = self.request.query_params.get("today")

        if category:
            queryset = queryset.filter(category=category)

        if today == "true":
            queryset = queryset.filter(schedule_date=date.today())

        return queryset

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)

from rest_framework import generics
from rest_framework.permissions import IsAuthenticated
from .models import Schedule
from .serializers import ScheduleSerializer


class ScheduleDetailView(generics.RetrieveUpdateDestroyAPIView):

    serializer_class = ScheduleSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return Schedule.objects.filter(user=self.request.user)