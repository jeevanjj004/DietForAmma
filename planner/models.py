from django.db import models
from django.conf import settings


class Schedule(models.Model):

    CATEGORY_CHOICES = [
        ("MEDICINE", "Medicine"),
        ("FOOD", "Food"),
        ("WATER", "Water"),
        ("EXERCISE", "Exercise"),
        ("CHECKUP", "Checkup"),
    ]

    REPEAT_CHOICES = [
        ("ONCE", "Once"),
        ("DAILY", "Daily"),
        ("WEEKLY", "Weekly"),
        ("MONTHLY", "Monthly"),
    ]

    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="schedules",
    )

    title = models.CharField(max_length=255)

    description = models.TextField(
        blank=True,
    )

    category = models.CharField(
        max_length=20,
        choices=CATEGORY_CHOICES,
    )

    schedule_date = models.DateField()

    schedule_time = models.TimeField()

    repeat = models.CharField(
        max_length=20,
        choices=REPEAT_CHOICES,
        default="ONCE",
    )

    completed = models.BooleanField(
        default=False,
    )

    created_at = models.DateTimeField(
        auto_now_add=True,
    )

    updated_at = models.DateTimeField(
        auto_now=True,
    )

    def __str__(self):
        return self.title


class Reminder(models.Model):

    schedule = models.ForeignKey(
        Schedule,
        on_delete=models.CASCADE,
        related_name="reminders",
    )

    reminder_time = models.DateTimeField()

    sent = models.BooleanField(
        default=False,
    )

    read = models.BooleanField(
        default=False,
    )

    created_at = models.DateTimeField(
        auto_now_add=True,
    )

    def __str__(self):
        return f"{self.schedule.title} - {self.reminder_time}"


class WaterIntake(models.Model):

    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="water_intakes",
    )

    amount = models.PositiveIntegerField(
        help_text="Water consumed in millilitres"
    )

    intake_time = models.DateTimeField(
        auto_now_add=True,
    )

    intake_date = models.DateField(
        auto_now_add=True,
    )

    class Meta:
        ordering = ["-intake_time"]

    def __str__(self):
        return f"{self.user.username} - {self.amount} ml"