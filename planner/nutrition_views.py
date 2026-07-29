from datetime import date

from rest_framework import generics
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework.views import APIView

from .models import Meal, WaterIntake
from .nutrition_serializers import (
    MealSerializer,
    WaterSerializer,
)


class MealListCreateView(generics.ListCreateAPIView):

    serializer_class = MealSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return Meal.objects.filter(
            user=self.request.user
        )

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)


class MealDetailView(generics.RetrieveUpdateDestroyAPIView):

    serializer_class = MealSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return Meal.objects.filter(
            user=self.request.user
        )


class WaterListCreateView(generics.ListCreateAPIView):

    serializer_class = WaterSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return WaterIntake.objects.filter(
            user=self.request.user
        )

    def perform_create(self, serializer):
        serializer.save(user=self.request.user)


class WaterTodayView(APIView):

    permission_classes = [IsAuthenticated]

    def get(self, request):

        today = date.today()

        drinks = WaterIntake.objects.filter(
            user=request.user,
            intake_time__date=today,
        )

        total = sum(item.amount_ml for item in drinks)

        goal = 3000

        percent = min(int((total / goal) * 100), 100)

        return Response({
            "today_ml": total,
            "goal_ml": goal,
            "percentage": percent,
            "count": drinks.count(),
        })


class WaterQuickAddView(APIView):

    permission_classes = [IsAuthenticated]

    def post(self, request):

        amount = int(request.data.get("amount_ml", 250))

        WaterIntake.objects.create(
            user=request.user,
            amount_ml=amount,
        )

        return Response({
            "message": "Water added successfully"
        })


class WaterUndoView(APIView):

    permission_classes = [IsAuthenticated]

    def delete(self, request):

        last = WaterIntake.objects.filter(
            user=request.user
        ).order_by("-intake_time").first()

        if last:
            last.delete()

        return Response({
            "message": "Last water entry removed"
        })