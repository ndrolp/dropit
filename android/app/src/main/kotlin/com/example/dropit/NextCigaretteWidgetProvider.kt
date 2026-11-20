package dropit.ndrolp.tech

import android.appwidget.AppWidgetManager
import android.content.Context
import android.content.SharedPreferences
import android.net.Uri
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetProvider

/**
 * Home-screen widget showing the Next cigarette. Its texts are prepared and
 * localised on the Dart side (lib/core/services/home_widget_sync.dart); the
 * buttons open the app with a dropit://widget/... link so every write goes
 * through the app's SmokingTracker.
 */
class NextCigaretteWidgetProvider : HomeWidgetProvider() {
    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray,
        widgetData: SharedPreferences,
    ) {
        for (id in appWidgetIds) {
            val views = RemoteViews(context.packageName, R.layout.next_cigarette_widget).apply {
                setTextViewText(
                    R.id.widget_title,
                    widgetData.getString("title", null)
                        ?: context.getString(R.string.widget_next_cigarette),
                )
                setTextViewText(R.id.widget_headline, widgetData.getString("headline", null) ?: "—")
                setTextViewText(R.id.widget_caption, widgetData.getString("caption", null) ?: "")
                setTextViewText(
                    R.id.widget_smoked,
                    widgetData.getString("smoked", null) ?: context.getString(R.string.widget_smoked),
                )
                setTextViewText(
                    R.id.widget_craving,
                    widgetData.getString("craving", null) ?: context.getString(R.string.widget_craving),
                )
                setOnClickPendingIntent(
                    R.id.widget_root,
                    HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java),
                )
                setOnClickPendingIntent(
                    R.id.widget_smoked,
                    HomeWidgetLaunchIntent.getActivity(
                        context,
                        MainActivity::class.java,
                        Uri.parse("dropit://widget/smoked"),
                    ),
                )
                setOnClickPendingIntent(
                    R.id.widget_craving,
                    HomeWidgetLaunchIntent.getActivity(
                        context,
                        MainActivity::class.java,
                        Uri.parse("dropit://widget/craving"),
                    ),
                )
            }
            appWidgetManager.updateAppWidget(id, views)
        }
    }
}
