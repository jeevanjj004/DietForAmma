from firebase_admin import messaging

from accounts.models import Guardian


def send_sos_notification(alert):
    """
    Send SOS notification to all guardians of the mother.
    """

    guardians = Guardian.objects.filter(
        mother=alert.mother
    ).select_related("guardian")

    tokens = [
        g.guardian.fcm_token
        for g in guardians
        if g.guardian.fcm_token
    ]

    if not tokens:
        return

    message = messaging.MulticastMessage(
        data={
            "type": "SOS",
            "title": "🚨 EMERGENCY SOS",
            "body": f"{alert.mother.username} needs help immediately!",
            "alert_id": str(alert.id),
            "latitude": str(alert.latitude),
            "longitude": str(alert.longitude),
        },
        android=messaging.AndroidConfig(
            priority="high",
        ),
        tokens=tokens,
    )

    response = messaging.send_each_for_multicast(message)

    print("===================================")
    print("FCM Success:", response.success_count)
    print("FCM Failure:", response.failure_count)

    for i, resp in enumerate(response.responses):
        print(f"Token {i}: {tokens[i]}")

        if resp.success:
            print("Status: SUCCESS")
        else:
            print("Status: FAILED")
            print(resp.exception)

    print("===================================")