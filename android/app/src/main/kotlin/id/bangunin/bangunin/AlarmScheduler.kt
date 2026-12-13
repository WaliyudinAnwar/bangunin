package id.bangunin.bangunin

import android.app.AlarmManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent

/**
 * Alarm dijadwalkan lewat setAlarmClock: dikecualikan dari Doze dan tampil sebagai alarm sistem.
 */
object AlarmScheduler {
    const val EXTRA_TRIGGER_ID = "triggerId"
    const val EXTRA_TEST = "test"

    fun scheduleIn(context: Context, triggerId: String, seconds: Int, test: Boolean = false) {
        val am = context.getSystemService(AlarmManager::class.java)
        val at = System.currentTimeMillis() + seconds * 1000L
        val fire = Intent(context, AlarmReceiver::class.java)
            .putExtra(EXTRA_TRIGGER_ID, triggerId)
            .putExtra(EXTRA_TEST, test)
        val firePi = PendingIntent.getBroadcast(
            context, triggerId.hashCode(), fire,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        val show = PendingIntent.getActivity(
            context, 0, Intent(context, MainActivity::class.java),
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
        )
        am.setAlarmClock(AlarmManager.AlarmClockInfo(at, show), firePi)
    }
}

class AlarmReceiver : android.content.BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val id = intent.getStringExtra(AlarmScheduler.EXTRA_TRIGGER_ID) ?: return
        val test = intent.getBooleanExtra(AlarmScheduler.EXTRA_TEST, false)
        AlarmService.start(context, id, test)
    }
}
