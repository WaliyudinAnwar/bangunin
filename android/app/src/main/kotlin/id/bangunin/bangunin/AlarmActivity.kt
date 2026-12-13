package id.bangunin.bangunin

import android.app.Activity
import android.app.KeyguardManager
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.Color
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.os.Bundle
import android.util.TypedValue
import android.view.Gravity
import android.widget.Button
import android.widget.LinearLayout
import android.widget.TextView
import java.time.LocalTime
import java.time.format.DateTimeFormatter

/**
 * Layar alarm penuh di atas layar kunci (desain: layar "Alarm berbunyi").
 * Native, bukan Flutter, agar muncul cepat walau aplikasi tidak berjalan.
 */
class AlarmActivity : Activity() {
    private val finished = object : BroadcastReceiver() {
        override fun onReceive(c: Context, i: Intent) = finish()
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setShowWhenLocked(true)
        setTurnScreenOn(true)
        getSystemService(KeyguardManager::class.java).requestDismissKeyguard(this, null)

        val id = intent.getStringExtra(AlarmScheduler.EXTRA_TRIGGER_ID)
        val t = id?.let { TriggerStore(this).byId(it) }
        val dark = Color.rgb(194, 65, 12)
        val light = Color.rgb(255, 237, 213)

        fun dp(v: Int) = TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, v.toFloat(), resources.displayMetrics).toInt()
        fun text(s: String, sp: Float, bold: Boolean = false, color: Int = Color.WHITE) = TextView(this).apply {
            this.text = s
            setTextColor(color)
            textSize = sp
            gravity = Gravity.CENTER
            if (bold) typeface = Typeface.DEFAULT_BOLD
        }
        fun pill(label: String, filled: Boolean, onClick: () -> Unit) = Button(this).apply {
            text = label
            isAllCaps = false
            textSize = if (filled) 20f else 16f
            typeface = Typeface.DEFAULT_BOLD
            setTextColor(if (filled) dark else Color.WHITE)
            background = GradientDrawable().apply {
                cornerRadius = dp(32).toFloat()
                if (filled) setColor(Color.WHITE) else { setColor(Color.TRANSPARENT); setStroke(dp(2), Color.WHITE) }
            }
            setOnClickListener { onClick() }
        }

        val root = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            setBackgroundColor(dark)
            gravity = Gravity.CENTER_HORIZONTAL
            setPadding(dp(24), dp(56), dp(24), dp(40))
        }
        root.addView(text(LocalTime.now().format(DateTimeFormatter.ofPattern("HH.mm")), 64f, bold = true))
        root.addView(LinearLayout(this), LinearLayout.LayoutParams(1, 0, 1f))
        root.addView(text(t?.let { "${it.name} · hampir sampai" } ?: "Hampir sampai", 16f, color = light))
        root.addView(text(t?.let { "Stasiun ${it.placeName}" } ?: "Tujuan Anda", 34f, bold = true))
        root.addView(text(t?.let { "Sekitar ${Format.distance(it.radiusM)} lagi. Bersiap turun." } ?: "Bersiap turun.", 18f))
        root.addView(LinearLayout(this), LinearLayout.LayoutParams(1, dp(40)))
        root.addView(pill("Stop", filled = true) { AlarmService.send(this, AlarmService.ACTION_STOP); finish() },
            LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(64)))
        if ((t?.snoozeMin ?: 0) > 0) {
            root.addView(LinearLayout(this), LinearLayout.LayoutParams(1, dp(12)))
            root.addView(pill("Tunda ${t!!.snoozeMin} menit", filled = false) { AlarmService.send(this, AlarmService.ACTION_SNOOZE); finish() },
                LinearLayout.LayoutParams(LinearLayout.LayoutParams.MATCH_PARENT, dp(56)))
        }
        setContentView(root)
        registerReceiver(finished, IntentFilter(AlarmService.ACTION_FINISHED), RECEIVER_NOT_EXPORTED)
    }

    override fun onDestroy() {
        runCatching { unregisterReceiver(finished) }
        super.onDestroy()
    }
}
