from celery import shared_task
from django.utils import timezone
from .utils import create_next_reminder
from .models import Reminder


@shared_task
def check_due_reminders():
    """
    Find reminders that are due but not yet sent.
    """

    now = timezone.now()

    reminders = Reminder.objects.filter(
        sent=False,
        reminder_time__lte=now,
    )

    print("\n==============================")
    print("Checking reminders...")
    print("==============================")

    if not reminders.exists():
        print("No reminders due.\n")
        return

    for reminder in reminders:

        print(f"""
🔔 Reminder

Title      : {reminder.schedule.title}
Category   : {reminder.schedule.category}
Time       : {reminder.reminder_time}
User       : {reminder.schedule.user.username}
""")

        reminder.sent = True
        reminder.notification_sent_at = timezone.now()
        reminder.save()

        create_next_reminder(reminder)

    print("Finished checking reminders.\n")