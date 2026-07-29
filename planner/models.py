from django.db import models
from django.conf import settings


class Schedule(models.Model):

    CATEGORY_CHOICES = (
        ("MEDICINE", "Medicine"),
        ("FOOD", "Food"),
        ("WATER", "Water"),
        ("EXERCISE", "Exercise"),
        ("CHECKUP", "Pregnancy Checkup"),
    )

    REPEAT_CHOICES = (
        ("ONCE", "One Time"),
        ("DAILY", "Daily"),
        ("WEEKLY", "Weekly"),
        ("MONTHLY", "Monthly"),
    )

    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="schedules",
    )

    title = models.CharField(max_length=200)

    category = models.CharField(
        max_length=20,
        choices=CATEGORY_CHOICES,
    )

    description = models.TextField(blank=True)

    schedule_date = models.DateField()

    schedule_time = models.TimeField()

    repeat = models.CharField(
        max_length=20,
        choices=REPEAT_CHOICES,
        default="ONCE",
    )

    end_date = models.DateField(
        null=True,
        blank=True,
    )

    is_active = models.BooleanField(default=True)

    completed = models.BooleanField(default=False)

    created_at = models.DateTimeField(auto_now_add=True)

    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        ordering = ["schedule_date", "schedule_time"]

    def __str__(self):
        return self.title


class Reminder(models.Model):

    schedule = models.ForeignKey(
        Schedule,
        on_delete=models.CASCADE,
        related_name="reminders",
    )

    reminder_time = models.DateTimeField()

    sent = models.BooleanField(default=False)

    read = models.BooleanField(default=False)

    notification_sent_at = models.DateTimeField(
        null=True,
        blank=True,
    )

    created_at = models.DateTimeField(auto_now_add=True)

    updated_at = models.DateTimeField(auto_now=True)

    class Meta:
        ordering = ["reminder_time"]

        indexes = [
            models.Index(fields=["sent"]),
            models.Index(fields=["read"]),
            models.Index(fields=["reminder_time"]),
        ]

    def __str__(self):
        return f"{self.schedule.title} - {self.reminder_time}"


class HealthLog(models.Model):

    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="health_logs",
    )

    weight = models.DecimalField(
        max_digits=5,
        decimal_places=2,
    )

    blood_pressure = models.CharField(
        max_length=20,
    )

    blood_sugar = models.DecimalField(
        max_digits=5,
        decimal_places=2,
    )

    baby_kicks = models.PositiveIntegerField()

    symptoms = models.TextField(blank=True)

    notes = models.TextField(blank=True)

    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-created_at"]

    def __str__(self):
        return f"{self.user.username} - {self.created_at.date()}"


class Meal(models.Model):

    MEAL_TYPES = (
        ("BREAKFAST", "Breakfast"),
        ("LUNCH", "Lunch"),
        ("DINNER", "Dinner"),
        ("SNACK", "Snack"),
    )

    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="meals",
    )

    meal_type = models.CharField(
        max_length=20,
        choices=MEAL_TYPES,
    )

    meal_name = models.CharField(max_length=200)

    calories = models.PositiveIntegerField()

    protein = models.FloatField()

    carbohydrates = models.FloatField()

    fat = models.FloatField()

    meal_date = models.DateField()

    created_at = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-meal_date"]

    def __str__(self):
        return self.meal_name


class WaterIntake(models.Model):

    user = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE,
        related_name="water_intakes",
    )

    amount_ml = models.PositiveIntegerField()

    intake_time = models.DateTimeField(auto_now_add=True)

    class Meta:
        ordering = ["-intake_time"]

    def __str__(self):
        return f"{self.user.username} - {self.amount_ml} ml"