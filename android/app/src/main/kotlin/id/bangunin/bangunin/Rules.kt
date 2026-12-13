package id.bangunin.bangunin

import java.time.LocalDateTime
import java.time.temporal.ChronoUnit

/**
 * Port Kotlin dari lib/domain/rules.dart. Diuji dengan test/fixtures/rule_cases.json yang sama.
 */
enum class GeofenceEvent { enterAlarm, enterWarn }

data class Decision(val outcome: String, val reason: String? = null) {
    override fun toString() = if (reason == null) outcome else "$outcome:$reason"
    val fires get() = outcome == "fire"
    val warns get() = outcome == "warn"
}

data class NativeTrigger(
    val id: String,
    val name: String,
    val placeName: String,
    val lat: Double,
    val lng: Double,
    val radiusM: Int,
    val mode: String,
    val warnRadiusM: Int?,
    val daysMask: Int,
    val timeStartMin: Int?,
    val timeEndMin: Int?,
    val repeat: String,
    val cooldownMin: Int,
    val soundId: String,
    val vibrate: Boolean,
    val snoozeMin: Int,
    val enabled: Boolean,
    val lastFiredAt: LocalDateTime?,
) {
    val allDay get() = timeStartMin == null || timeEndMin == null
}

object Rules {
    /** Bit hari: Senin=1 ... Minggu=64. java.time: MONDAY=1 ... SUNDAY=7. */
    private fun dayBit(t: LocalDateTime) = 1 shl (t.dayOfWeek.value - 1)

    fun evaluate(t: NativeTrigger, event: GeofenceEvent, now: LocalDateTime): Decision {
        if (!t.enabled) return Decision("skip", "disabled")
        if (event == GeofenceEvent.enterWarn && t.mode != "staged") return Decision("skip", "notStaged")

        val minute = now.hour * 60 + now.minute
        var dayOf = now
        if (!t.allDay) {
            val start = t.timeStartMin!!
            val end = t.timeEndMin!!
            val inWindow = if (start <= end) minute in start until end else (minute >= start || minute < end)
            if (!inWindow) return Decision("skip", "outsideHours")
            if (start > end && minute < end) dayOf = now.minusDays(1)
        }
        if (t.daysMask and dayBit(dayOf) == 0) return Decision("skip", "outsideDays")

        val last = t.lastFiredAt
        if (event == GeofenceEvent.enterAlarm && last != null) {
            if (t.repeat == "once") return Decision("skip", "alreadyFired")
            if (ChronoUnit.MINUTES.between(last, now) < t.cooldownMin) return Decision("skip", "cooldown")
        }
        return Decision(if (event == GeofenceEvent.enterAlarm) "fire" else "warn")
    }
}
