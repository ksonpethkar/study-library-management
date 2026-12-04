package com.studylibrary.app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.widget.RemoteViews

class SeatOccupancyWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        val prefs = context.getSharedPreferences("FlutterSharedPreferences", Context.MODE_PRIVATE)
        val role = prefs.getString("flutter.widget_role", "admin") ?: "admin"
        val libraryName = prefs.getString("flutter.widget_library_name", "Cozy Corner Library") ?: "Cozy Corner Library"

        when (role) {
            "student" -> {
                val studentName = prefs.getString("flutter.widget_student_name", "Student") ?: "Student"
                val deskLabel = prefs.getString("flutter.widget_student_desk", "No Desk") ?: "No Desk"
                val daysLeft = prefs.getLong("flutter.widget_student_days_left", -999L)
                for (appWidgetId in appWidgetIds) {
                    updateStudentWidget(context, appWidgetManager, appWidgetId, libraryName, studentName, deskLabel, daysLeft)
                }
            }
            "none" -> {
                for (appWidgetId in appWidgetIds) {
                    clearWidgetView(context, appWidgetManager, appWidgetId)
                }
            }
            else -> {
                val occupied = prefs.getLong("flutter.widget_occupied_seats", -1L)
                val total = prefs.getLong("flutter.widget_total_seats", -1L)
                for (appWidgetId in appWidgetIds) {
                    updateWidget(context, appWidgetManager, appWidgetId, libraryName, occupied, total)
                }
            }
        }
    }

    companion object {
        private fun bindRootClick(context: Context, views: RemoteViews) {
            val intent = Intent(context, MainActivity::class.java).apply {
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP
            }
            val pendingIntent = PendingIntent.getActivity(
                context,
                0,
                intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
            )
            views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)
        }

        fun updateWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int,
            libraryName: String,
            occupied: Long,
            total: Long
        ) {
            val views = RemoteViews(context.packageName, R.layout.seat_widget_layout)

            views.setTextViewText(R.id.widget_title, libraryName)
            views.setTextViewText(R.id.widget_primary_label, "Seats Occupied")
            views.setTextViewText(R.id.widget_badge_label, "Vacant")
            views.setTextViewText(R.id.widget_footer, "Tap to open Admin Hall")

            if (occupied >= 0 && total >= 0) {
                views.setTextViewText(R.id.widget_occupancy_number, "$occupied / $total")
                val vacant = (total - occupied).coerceAtLeast(0)
                views.setTextViewText(R.id.widget_vacant_number, "$vacant")
            } else {
                views.setTextViewText(R.id.widget_occupancy_number, "-- / --")
                views.setTextViewText(R.id.widget_vacant_number, "--")
            }

            bindRootClick(context, views)
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }

        fun updateStudentWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int,
            libraryName: String,
            studentName: String,
            deskLabel: String,
            daysRemaining: Long
        ) {
            val views = RemoteViews(context.packageName, R.layout.seat_widget_layout)
            views.setTextViewText(R.id.widget_title, libraryName)
            views.setTextViewText(R.id.widget_occupancy_number, deskLabel.ifEmpty { "No Desk" })
            views.setTextViewText(R.id.widget_primary_label, "$studentName • Assigned Desk")

            if (daysRemaining == -999L) {
                views.setTextViewText(R.id.widget_vacant_number, "--")
                views.setTextViewText(R.id.widget_badge_label, "Status")
            } else if (daysRemaining < 0L) {
                views.setTextViewText(R.id.widget_vacant_number, "Exp")
                views.setTextViewText(R.id.widget_badge_label, "Renew")
            } else if (daysRemaining == 0L) {
                views.setTextViewText(R.id.widget_vacant_number, "Today")
                views.setTextViewText(R.id.widget_badge_label, "Expiring")
            } else {
                views.setTextViewText(R.id.widget_vacant_number, "${daysRemaining}d")
                views.setTextViewText(R.id.widget_badge_label, "Days Left")
            }
            views.setTextViewText(R.id.widget_footer, "Tap to view Digital Pass")

            bindRootClick(context, views)
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }

        fun clearWidgetView(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int
        ) {
            val views = RemoteViews(context.packageName, R.layout.seat_widget_layout)
            views.setTextViewText(R.id.widget_title, "Cozy Corner Study Centre")
            views.setTextViewText(R.id.widget_occupancy_number, "Signed Out")
            views.setTextViewText(R.id.widget_primary_label, "Tap to sign in")
            views.setTextViewText(R.id.widget_vacant_number, "--")
            views.setTextViewText(R.id.widget_badge_label, "Status")
            views.setTextViewText(R.id.widget_footer, "Tap to open App")

            bindRootClick(context, views)
            appWidgetManager.updateAppWidget(appWidgetId, views)
        }

        fun updateAllWidgets(context: Context, libraryName: String, occupied: Long, total: Long) {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val thisWidget = ComponentName(context, SeatOccupancyWidgetProvider::class.java)
            val allWidgetIds = appWidgetManager.getAppWidgetIds(thisWidget)
            for (widgetId in allWidgetIds) {
                updateWidget(context, appWidgetManager, widgetId, libraryName, occupied, total)
            }
        }

        fun updateAllStudentWidgets(
            context: Context,
            libraryName: String,
            studentName: String,
            deskLabel: String,
            daysRemaining: Long
        ) {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val thisWidget = ComponentName(context, SeatOccupancyWidgetProvider::class.java)
            val allWidgetIds = appWidgetManager.getAppWidgetIds(thisWidget)
            for (widgetId in allWidgetIds) {
                updateStudentWidget(context, appWidgetManager, widgetId, libraryName, studentName, deskLabel, daysRemaining)
            }
        }

        fun clearAllWidgets(context: Context) {
            val appWidgetManager = AppWidgetManager.getInstance(context)
            val thisWidget = ComponentName(context, SeatOccupancyWidgetProvider::class.java)
            val allWidgetIds = appWidgetManager.getAppWidgetIds(thisWidget)
            for (widgetId in allWidgetIds) {
                clearWidgetView(context, appWidgetManager, widgetId)
            }
        }
    }
}
