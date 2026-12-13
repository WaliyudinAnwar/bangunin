package id.bangunin.bangunin

import android.app.PendingIntent
import android.app.Service
import android.content.Context
import android.content.Intent
import android.content.pm.ServiceInfo
import android.media.AudioAttributes
import android.media.MediaPlayer
import android.os.Handler
import android.os.IBinder
import android.os.Looper
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import androidx.core.app.ServiceCompat
import java.time.Duration
import java.time.LocalDateTime

/**
 * Memutar alarm di stream ALARM (berbunyi walau mode senyap atau getar), berulang sampai
 * Stop, Tunda, atau batas 10 menit. Menampilkan notifikasi penuh layar.
 */
class AlarmService : Service() {
    private var player: MediaPlayer? = null
    private var vibrator: Vibrator? = null
    private val handler = Handler(Looper.getMainLooper())
    private var triggerId: String? = null
    private var snoozeMin = 0
    private var startedAt: LocalDateTime = LocalDateTime.now()

    override fun onBind(intent: Intent?): IBinder? = null

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        when (intent?.action) {
            ACTION_STOP -> { finish("stopped"); return START_NOT_STICKY }
            ACTION_SNOOZE -> { snooze(); return START_NOT_STICKY }
        }
        val id = intent?.getStringExtra(AlarmScheduler.EXTRA_TRIGGER_ID) ?: return START_NOT_STICKY
        val test = intent.getBooleanExtra(AlarmScheduler.EXTRA_TEST, false)
        val t = TriggerStore(this).load().firstOrNull { it.id == id }
        triggerId = id
        snoozeMin = t?.snoozeMin ?: 0
        startedAt = LocalDateTime.now()
        current = id

        val title = if (test) "Uji alarm" else "Hampir sampai: ${t?.placeName ?: "tujuan"}"
        val text = if (t == null) "Bersiap turun." else "Sekitar ${Format.distance(t.radiusM)} lagi. Bersiap turun."
        val notification = Notifications.alarmNotification(this, id, title, text, snoozeMin)
        ServiceCompat.startForeground(
            this, Notifications.ALARM_NOTIFICATION_ID, notification,
            ServiceInfo.FOREGROUND_SERVICE_TYPE_MEDIA_PLAYBACK,
        )
        play(t?.soundId ?: "builtin:pagi")
        if (t?.vibrate != false) vibrate()
        handler.postDelayed({ finish("timeout") }, MAX_RING_MS)
        return START_NOT_STICKY
    }

    private fun play(soundId: String) {
        val res = Sounds.rawFor(soundId) ?: return
        player = MediaPlayer().apply {
            setAudioAttributes(
                AudioAttributes.Builder()
                    .setUsage(AudioAttributes.USAGE_ALARM)
                    .setContentType(AudioAttributes.CONTENT_TYPE_SONIFICATION)
                    .build(),
            )
            val afd = resources.openRawResourceFd(res)
            setDataSource(afd.fileDescriptor, afd.startOffset, afd.length)
            afd.close()
            isLooping = true
            prepare()
            start()
        }
    }

    private fun vibrate() {
        val v = getSystemService(VibratorManager::class.java).defaultVibrator
        vibrator = v
        v.vibrate(VibrationEffect.createWaveform(longArrayOf(0, 800, 600), 0))
    }

    private fun snooze() {
        val id = triggerId ?: current
        if (id != null && snoozeMin > 0) {
            TriggerStore(this).logEvent(id, "snoozed")
            AlarmScheduler.scheduleIn(this, id, snoozeMin * 60)
        }
        stopEverything()
    }

    private fun finish(type: String) {
        val id = triggerId ?: current
        if (id != null) {
            val secs = Duration.between(startedAt, LocalDateTime.now()).seconds
            TriggerStore(this).logEvent(id, type, reason = "${secs}s")
        }
        stopEverything()
    }

    private fun stopEverything() {
        handler.removeCallbacksAndMessages(null)
        player?.runCatching { stop(); release() }
        player = null
        vibrator?.cancel()
        current = null
        sendBroadcast(Intent(ACTION_FINISHED).setPackage(packageName))
        ServiceCompat.stopForeground(this, ServiceCompat.STOP_FOREGROUND_REMOVE)
        stopSelf()
    }

    override fun onDestroy() {
        handler.removeCallbacksAndMessages(null)
        player?.runCatching { release() }
        vibrator?.cancel()
        super.onDestroy()
    }

    companion object {
        const val ACTION_STOP = "id.bangunin.bangunin.STOP"
        const val ACTION_SNOOZE = "id.bangunin.bangunin.SNOOZE"
        const val ACTION_FINISHED = "id.bangunin.bangunin.FINISHED"
        private const val MAX_RING_MS = 10 * 60 * 1000L

        @Volatile var current: String? = null

        fun start(context: Context, triggerId: String, test: Boolean) {
            val i = Intent(context, AlarmService::class.java)
                .putExtra(AlarmScheduler.EXTRA_TRIGGER_ID, triggerId)
                .putExtra(AlarmScheduler.EXTRA_TEST, test)
            context.startForegroundService(i)
        }

        fun send(context: Context, action: String) {
            context.startService(Intent(context, AlarmService::class.java).setAction(action))
        }

        fun actionIntent(context: Context, action: String): PendingIntent =
            PendingIntent.getService(
                context, action.hashCode(),
                Intent(context, AlarmService::class.java).setAction(action),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE,
            )
    }
}

object Sounds {
    fun rawFor(soundId: String): Int? = when (soundId) {
        "builtin:getar" -> null
        "builtin:bel" -> R.raw.tone_bel
        "builtin:lonceng" -> R.raw.tone_lonceng
        "builtin:klasik" -> R.raw.tone_klasik
        else -> R.raw.tone_pagi
    }
}
