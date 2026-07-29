from rest_framework import generics
from rest_framework.permissions import IsAuthenticated

from .models import HealthLog
from .health_serializers import HealthLogSerializer


class HealthLogListCreateView(generics.ListCreateAPIView):

    serializer_class = HealthLogSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return HealthLog.objects.filter(
            user=self.request.user
        )

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)


class HealthLogDetailView(generics.RetrieveUpdateDestroyAPIView):

    serializer_class = HealthLogSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return HealthLog.objects.filter(
            user=self.request.user
        )