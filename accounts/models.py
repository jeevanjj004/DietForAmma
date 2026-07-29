from django.db import models
from django.conf import settings
from django.contrib.auth.models import AbstractUser


class User(AbstractUser):
    email = models.EmailField(unique=True)

    phone = models.CharField(
        max_length=15,
        blank=True
    )

    USER_TYPE = (
        ('MOTHER', 'Mother'),
        ('DOCTOR', 'Doctor'),
        ('ADMIN', 'Admin'),
    )

    user_type = models.CharField(
        max_length=20,
        choices=USER_TYPE,
        default='MOTHER'
    )

    def __str__(self):
        return self.username


class PregnancyProfile(models.Model):
    user = models.OneToOneField(
        settings.AUTH_USER_MODEL,
        on_delete=models.CASCADE
    )

    age = models.IntegerField()
    pregnancy_week = models.IntegerField()
    due_date = models.DateField()

    blood_group = models.CharField(
        max_length=10,
        blank=True
    )

    doctor_name = models.CharField(
        max_length=100,
        blank=True
    )

    emergency_contact = models.CharField(
        max_length=15,
        blank=True
    )

    def __str__(self):
        return self.user.username