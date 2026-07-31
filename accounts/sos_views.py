from django.utils import timezone
from config.firebase import *
from rest_framework import generics, status
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework.views import APIView

from firebase.fcm import send_sos_notification

from .models import (
    Guardian,
    SOSAlert,
    SOSLocation,
)

from .serializers import (
    GuardianSerializer,
    AddGuardianSerializer,
    SOSAlertSerializer,
    CreateSOSSerializer,
)


class GuardianListCreateView(generics.ListCreateAPIView):
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return Guardian.objects.filter(
            mother=self.request.user
        )

    def get_serializer_class(self):
        if self.request.method == "POST":
            return AddGuardianSerializer
        return GuardianSerializer

    def create(self, request, *args, **kwargs):

        serializer = AddGuardianSerializer(
            data=request.data
        )

        serializer.is_valid(
            raise_exception=True
        )

        guardian = serializer.validated_data["guardian"]

        relationship = serializer.validated_data["relationship"]

        obj, created = Guardian.objects.get_or_create(
            mother=request.user,
            guardian=guardian,
            defaults={
                "relationship": relationship,
            },
        )

        return Response(
            GuardianSerializer(obj).data,
            status=status.HTTP_201_CREATED,
        )


class GuardianDeleteView(generics.DestroyAPIView):
    permission_classes = [IsAuthenticated]
    serializer_class = GuardianSerializer

    def get_queryset(self):
        return Guardian.objects.filter(
            mother=self.request.user
        )


class SendSOSView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):

        serializer = CreateSOSSerializer(
            data=request.data
        )

        serializer.is_valid(
            raise_exception=True
        )

        alert = SOSAlert.objects.create(
            mother=request.user,
            latitude=serializer.validated_data["latitude"],
            longitude=serializer.validated_data["longitude"],
            message=serializer.validated_data["message"],
        )

        SOSLocation.objects.create(
            alert=alert,
            latitude=alert.latitude,
            longitude=alert.longitude,
        )

        # Send Firebase notification to all guardians
        try:
            send_sos_notification(alert)
        except Exception as e:
            print("FCM Error:", e)

        return Response(
            SOSAlertSerializer(alert).data
        )


class UpdateSOSLocationView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):

        alert = SOSAlert.objects.filter(
            mother=request.user,
            status="ACTIVE",
        ).first()

        if not alert:
            return Response(
                {"error": "No active SOS"},
                status=404,
            )

        latitude = request.data.get("latitude")
        longitude = request.data.get("longitude")

        alert.latitude = latitude
        alert.longitude = longitude
        alert.save()

        SOSLocation.objects.create(
            alert=alert,
            latitude=latitude,
            longitude=longitude,
        )

        return Response(
            {"success": True}
        )


class CancelSOSView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):

        alert = SOSAlert.objects.filter(
            mother=request.user,
            status="ACTIVE",
        ).first()

        if not alert:
            return Response(
                {"message": "No active SOS"}
            )

        alert.status = "RESOLVED"
        alert.resolved_at = timezone.now()
        alert.save()

        return Response(
            {"message": "SOS Cancelled"}
        )

class ActiveSOSView(generics.RetrieveAPIView):
    permission_classes = [IsAuthenticated]
    serializer_class = SOSAlertSerializer

    def get_object(self):

        # Mother: return her own active SOS
        if self.request.user.user_type == "MOTHER":
            return SOSAlert.objects.filter(
                mother=self.request.user,
                status="ACTIVE",
            ).first()

        # Guardian: return active SOS of linked mother
        guardian = Guardian.objects.filter(
            guardian=self.request.user,
        ).select_related("mother").first()

        if guardian is None:
            return None

        return SOSAlert.objects.filter(
            mother=guardian.mother,
            status="ACTIVE",
        ).first()