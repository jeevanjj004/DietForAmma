from django.db import models
from django.conf import settings
from django.contrib.auth.models import AbstractUser
from django.utils import timezone


class User(AbstractUser):
    email = models.EmailField(unique=True)

    phone = models.CharField(
        max_length=15,
        blank=True
    )

    USER_TYPE = (
        ('MOTHER', 'Mother'),
        ('GUARDIAN', 'Guardian'),
        ('DOCTOR', 'Doctor'),
        ('ADMIN', 'Admin'),
    )

    user_type = models.CharField(
        max_length=20,
        choices=USER_TYPE,
        default='MOTHER'
    )

    fcm_token = models.TextField(
        blank=True,
        default=""
    )

    def __str__(self):
        return self.username


class PregnancyProfile(models.Model):
    user = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE
    )

    age = models.IntegerField(default=0)
    height = models.FloatField(default=0)
    weight = models.FloatField(default=0)

    current_pregnancy_day = models.IntegerField(default=1)

    blood_group = models.CharField(
        max_length=10,
        blank=True
    )

    doctor_name = models.CharField(
        max_length=100,
        blank=True
    )

    hospital_name = models.CharField(
        max_length=150,
        blank=True
    )

    emergency_contact = models.CharField(
        max_length=20,
        blank=True
    )

    emergency_contact_name = models.CharField(
        max_length=100,
        blank=True
    )

    allergies = models.TextField(
        blank=True
    )

    @property
    def pregnancy_week(self):
        return ((self.current_pregnancy_day - 1) // 7) + 1

    @property
    def pregnancy_day(self):
        return ((self.current_pregnancy_day - 1) % 7) + 1

    @property
    def pregnancy_progress(self):
        return round(
            (self.current_pregnancy_day / 280) * 100,
            1
        )

    def __str__(self):
        return self.user.username


class Guardian(models.Model):
    mother = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        related_name="guardians",
        on_delete=models.CASCADE
    )

    guardian = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        related_name="protecting",
        on_delete=models.CASCADE
    )

    relationship = models.CharField(
        max_length=50,
        default="Husband"
    )

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    class Meta:
        unique_together = (
            "mother",
            "guardian",
        )

    def __str__(self):
        return f"{self.guardian.username} protects {self.mother.username}"


class SOSAlert(models.Model):

    STATUS = (
        ("ACTIVE", "ACTIVE"),
        ("RESOLVED", "RESOLVED"),
    )

    mother = models.ForeignKey(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE
    )

    latitude = models.FloatField()

    longitude = models.FloatField()

    message = models.TextField(
        default="Emergency! I need help."
    )

    status = models.CharField(
        max_length=20,
        choices=STATUS,
        default="ACTIVE"
    )

    created_at = models.DateTimeField(
        default=timezone.now
    )

    resolved_at = models.DateTimeField(
        null=True,
        blank=True
    )

    def __str__(self):
        return f"{self.mother.username} SOS"


class SOSLocation(models.Model):

    alert = models.ForeignKey(
        SOSAlert,
        related_name="locations",
        on_delete=models.CASCADE
    )

    latitude = models.FloatField()

    longitude = models.FloatField()

    created_at = models.DateTimeField(
        auto_now_add=True
    )

    class Meta:
        ordering = [
            "-created_at"
        ]