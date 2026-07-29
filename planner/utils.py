from datetime import timedelta
from calendar import monthrange

from planner.models import Reminder


def add_one_month(date_obj):
    """
    Add one month while handling month-end dates.
    Example:
    Jan 31 -> Feb 28
    """

    month = date_obj.month + 1
    year = date_obj.year

    if month > 12:
        month = 1
        year += 1

    day = min(
        date_obj.day,
        monthrange(year, month)[1]
    )

    return date_obj.replace(
        year=year,
        month=month,
        day=day,
    )


def create_next_reminder(reminder):
    schedule = reminder.schedule

    if schedule.repeat == "ONCE":
        return

    current_time = reminder.reminder_time

    if schedule.repeat == "DAILY":
        next_time = current_time + timedelta(days=1)

    elif schedule.repeat == "WEEKLY":
        next_time = current_time + timedelta(days=7)

    elif schedule.repeat == "MONTHLY":
        next_time = add_one_month(current_time)

    else:
        return

    if schedule.end_date and next_time.date() > schedule.end_date:
        return

    Reminder.objects.create(
        schedule=schedule,
        reminder_time=next_time,
    )