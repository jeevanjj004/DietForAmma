from django.urls import path

from .views import (
    ProfileView,
    PregnancyProfileView,
)

from .views import (
    RegisterView,
    LoginView,
    ProfileView,
    SaveFCMTokenView,

    PregnancyProfileView,
)

from .sos_views import (
    GuardianListCreateView,
    GuardianDeleteView,
    SendSOSView,
    UpdateSOSLocationView,
    CancelSOSView,
    ActiveSOSView,
)

urlpatterns = [

    # Authentication
    path(
        "register/",
        RegisterView.as_view(),
        name="register",
    ),

    path(
        "login/",
        LoginView.as_view(),
        name="login",
    ),

    # Profile
    path(
        "profile/",
        ProfileView.as_view(),
        name="profile",
    ),

    path(
        "pregnancy/",
        PregnancyProfileView.as_view(),
        name="pregnancy-profile",
    ),

    # Guardians
    path(
        "guardians/",
        GuardianListCreateView.as_view(),
        name="guardian-list",
    ),

    path(
        "guardians/<int:pk>/",
        GuardianDeleteView.as_view(),
        name="guardian-delete",
    ),

    # SOS
    path(
        "sos/",
        SendSOSView.as_view(),
        name="send-sos",
    ),

    path(
        "sos/active/",
        ActiveSOSView.as_view(),
        name="active-sos",
    ),

    path(
        "sos/location/",
        UpdateSOSLocationView.as_view(),
        name="update-sos-location",
    ),

    path(
        "sos/cancel/",
        CancelSOSView.as_view(),
        name="cancel-sos",
    ),
    path(
    "fcm-token/",
    SaveFCMTokenView.as_view(),
    name="save-fcm-token",

),
]