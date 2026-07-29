from django.urls import path
from .views import (
    ScheduleListCreateView,
    ScheduleDetailView,
)

from .dashboard import DashboardView
from .reminder_views import (
    ReminderListView,
    ReminderUpdateView,
)


from .health_views import (
    HealthLogListCreateView,
    HealthLogDetailView,
)

from .nutrition_views import (
    MealListCreateView,
    MealDetailView,
    WaterListCreateView,
)
from .nutrition_views import (
    MealListCreateView,
    MealDetailView,
    WaterListCreateView,
    WaterTodayView,
    WaterQuickAddView,
    WaterUndoView,
)
urlpatterns = [

    path(
        "dashboard/",
        DashboardView.as_view(),
        name="dashboard",
    ),

    path(
        "schedules/",
        ScheduleListCreateView.as_view(),
        name="schedule-list",
    ),

    path(
        "schedules/<int:pk>/",
        ScheduleDetailView.as_view(),
        name="schedule-detail",
    ),


    path(
    "reminders/",
    ReminderListView.as_view(),
    name="reminder-list",
),

path(
    "reminders/<int:pk>/",
    ReminderUpdateView.as_view(),
    name="reminder-update",
),


path(
    "health/",
    HealthLogListCreateView.as_view(),
    name="health-list",
),

path(
    "health/<int:pk>/",
    HealthLogDetailView.as_view(),
    name="health-detail",
),

path(
    "meals/",
    MealListCreateView.as_view(),
    name="meal-list",
),

path(
    "meals/<int:pk>/",
    MealDetailView.as_view(),
    name="meal-detail",
),

path(
    "water/",
    WaterListCreateView.as_view(),
    name="water-list",
),

path(
    "water/today/",
    WaterTodayView.as_view(),
    name="water-today",
),

path(
    "water/add/",
    WaterQuickAddView.as_view(),
    name="water-add",
),

path(
    "water/undo/",
    WaterUndoView.as_view(),
    name="water-undo",
),





]