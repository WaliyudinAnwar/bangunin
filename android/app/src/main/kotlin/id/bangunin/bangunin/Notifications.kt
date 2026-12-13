package id.bangunin.bangunin

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.graphics.Color
import androidx.core.app.NotificationCompat

object Notifications {
    const val CHANNEL_ALARM = "alarm"
    const val CHANNEL_WARNING = "warning"
    const val ALARM_NOTIFICATION_ID = 4201
    private const val ORANGE = 0xFFC2410C.toInt()

    fun ensureChannels(context: Context) {
        val nm = context.getSystemService(NotificationManager::class.java)
        val alarm = NotificationChannel(CHANNEL_ALARM, "Alarm tujuan", NotificationManager.IMPORTANCE_HIGH).apply {
            description = "Alarm penuh layar saat mendekati tujuan"
            setSound(null, null) // suara diputar sendiri di stream alarm
            enableVibration(false) // getar diatur sendiri sesuai pengaturan pemicu
            lockscreenVisibility = Notification.VISIBILITY_PUBLIC
            lightColor = Color.rgb(249, 115, 22)
        }
        val warning = NotificationChannel(CHANNEL_WARNING, "Peringatan awal", NotificationManager.IMPORTANCE_HIGH).apply {
            description = "Notifikasi saat masuk jarak peringatan (mode bertahap)"
        }
        nm.createNotificationChannels(listOf(alarm, warning))
    }

    fun alarmNotification(context: Context, triggerId: String, title: String, text: String, snoozeMin: Int): Notification {
        ensureChannels(context)
        val full = PendingIntent.getActivity(
            context, 1,
            Intent(context, AlarmActivity::class.java)
                .putExtra(AlarmScheduler.EXTRA_TRIGGER_ID, triggerId)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_NO_USER_ACTION),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val b = NotificationCompat.Builder(context, CHANNEL_ALARM)
            .setSmallIcon(R.drawable.ic_stat_alarm)
            .setColor(ORANGE)
            .setContentTitle(title)
            .setContentText(text)
            .setCategory(NotificationCompat.CATEGORY_ALARM)
            .setPriority(NotificationCompat.PRIORITY_MAX)
            .setVisibility(NotificationCompat.VISIBILITY_PUBLIC)
            .setOngoing(true)
            .setFullScreenIntent(full, true)
            .setContentIntent(full)
            .addAction(0, "Stop", AlarmService.actionIntent(context, AlarmService.ACTION_STOP))
        if (snoozeMin > 0) b.addAction(0, "Tunda $snoozeMin menit", AlarmService.actionIntent(context, AlarmService.ACTION_SNOOZE))
        return b.build()
    }

    fun showWarning(context: Context, t: NativeTrigger) {
        ensureChannels(context)
        val open = PendingIntent.getActivity(
            context, 2, Intent(context, MainActivity::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val km = (t.warnRadiusM ?: 0) / 1000.0
        val n = NotificationCompat.Builder(context, CHANNEL_WARNING)
            .setSmallIcon(R.drawable.ic_stat_alarm)
            .setColor(ORANGE)
            .setContentTitle("Bersiap: ${t.placeName}")
            .setContentText("Sekitar ${"%.1f".format(km).replace('.', ',')} km lagi. Alarm berbunyi di ${Format.distance(t.radiusM)}.")
            .setPriority(NotificationCompat.PRIORITY_HIGH)
            .setContentIntent(open)
            .setAutoCancel(true)
            .build()
        runCatching { context.getSystemService(NotificationManager::class.java).notify(t.id.hashCode(), n) }
    }
}

object Format {
    fun distance(m: Int): String {
        if (m < 1000) return "$m m"
        val km = Math.round(m / 100.0) / 10.0
        val s = if (km == Math.floor(km)) km.toInt().toString() else km.toString().replace('.', ',')
        return "$s km"
    }
}
