from django.db.models import Sum
from django.utils import timezone

from rest_framework import generics, status
from rest_framework.permissions import IsAuthenticated
from rest_framework.response import Response
from rest_framework.views import APIView

from .models import WaterIntake
from .nutrition_serializers import WaterIntakeSerializer


class WaterListCreateView(generics.ListCreateAPIView):
    serializer_class = WaterIntakeSerializer
    permission_classes = [IsAuthenticated]

    def get_queryset(self):
        return WaterIntake.objects.filter(
            user=self.request.user
        )

    def perform_create(self, serializer):
        serializer.save(
            user=self.request.user
        )


class WaterTodayView(APIView):
    permission_classes = [IsAuthenticated]

    def get(self, request):
        today = timezone.localdate()

        queryset = WaterIntake.objects.filter(
            user=request.user,
            intake_date=today,
        )

        total = queryset.aggregate(
            total=Sum("amount")
        )["total"] or 0

        return Response({
            "goal": 3000,
            "total": total,
            "remaining": max(3000 - total, 0),
            "percentage": min(
                round((total / 3000) * 100),
                100,
            ),
            "history": WaterIntakeSerializer(
                queryset,
                many=True,
            ).data,
        })


class WaterQuickAddView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):
        amount = int(
            request.data.get("amount", 250)
        )

        WaterIntake.objects.create(
            user=request.user,
            amount=amount,
        )

        return Response(
            {
                "message": "Water added successfully"
            },
            status=status.HTTP_201_CREATED,
        )


class WaterUndoView(APIView):
    permission_classes = [IsAuthenticated]

    def post(self, request):
        last = WaterIntake.objects.filter(
            user=request.user
        ).first()

        if last:
            last.delete()
            return Response({
                "message": "Last water intake removed"
            })

        return Response(
            {
                "message": "No water intake found"
            },
            status=status.HTTP_404_NOT_FOUND,
        )