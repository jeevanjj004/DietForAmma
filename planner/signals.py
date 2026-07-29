from django.db.models.signals import post_save
from django.dispatch import receiver

from .models import Schedule
from .services import create_first_reminder


@receiver(post_save, sender=Schedule)
def schedule_created(sender, instance, created, **kwargs):

    if created:
        create_first_reminder(instance)