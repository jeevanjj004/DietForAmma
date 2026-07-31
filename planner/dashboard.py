# planner/dashboard.py

from datetime import date
from rest_framework.views import APIView
from rest_framework.response import Response
from rest_framework.permissions import IsAuthenticated

from accounts.models import PregnancyProfile
from .models import Schedule
from .serializers import ScheduleSerializer


class DashboardView(APIView):

    permission_classes = [IsAuthenticated]

    def get(self, request):

        user = request.user

        try:
            profile = PregnancyProfile.objects.get(user=user)

            profile_data = {
    "age": profile.age,
    "pregnancy_week": profile.pregnancy_week,
    "pregnancy_day": profile.pregnancy_day,
    "pregnancy_progress": profile.pregnancy_progress,
    "blood_group": profile.blood_group,
    "doctor_name": profile.doctor_name,
    "hospital_name": profile.hospital_name,
    "emergency_contact": profile.emergency_contact,
    "emergency_contact_name": profile.emergency_contact_name,
    "allergies": profile.allergies,
}

        except PregnancyProfile.DoesNotExist:

            profile_data = None

        today = date.today()

        today_schedule = Schedule.objects.filter(
            user=user,
            schedule_date=today
        )

        appointments = Schedule.objects.filter(
    user=user,
    category="CHECKUP",
    completed=False
).order_by("schedule_date")

        medicines = Schedule.objects.filter(
            user=user,
            category="MEDICINE",
            completed=False
        )

        upcoming_checkups = Schedule.objects.filter(
        user=user,
        category="CHECKUP",
        completed=False
    ).order_by("schedule_date")
        return Response({

            "user": {
                "username": user.username,
                "email": user.email,
            },

            "pregnancy_profile": profile_data,

            "today_schedule":
                ScheduleSerializer(today_schedule, many=True).data,

            "pending_medicines":
                ScheduleSerializer(medicines, many=True).data,

            "upcoming_appointments":
                ScheduleSerializer(appointments, many=True).data,
                "upcoming_checkups": ScheduleSerializer(
    upcoming_checkups,
    many=True
).data,
        })