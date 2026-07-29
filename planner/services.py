from datetime import datetime
from django.utils import timezone

from .models import Reminder


def create_first_reminder(schedule):
    """
    Create the first reminder for a schedule.
    """

    reminder_datetime = timezone.make_aware(
        datetime.combine(
            schedule.schedule_date,
            schedule.schedule_time,
        )
    )

    Reminder.objects.create(
        schedule=schedule,
        reminder_time=reminder_datetime,
    )