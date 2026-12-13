package id.bangunin.bangunin

import android.content.Context
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.time.LocalDateTime
import java.time.OffsetDateTime
import java.time.format.DateTimeParseException

/**
 * Membaca triggers.json (ditulis Flutter) dan menyimpan status native di native_state.json:
 * kapan terakhir berbunyi dan pemicu sekali jalan yang sudah dinonaktifkan. Flutter membaca
 * file status ini saat dibuka. Native tidak menyentuh SQLite.
 */
class TriggerStore(private val context: Context) {
    private val dir: File get() = context.filesDir
    private val triggersFile get() = File(dir, "triggers.json")
    private val stateFile get() = File(dir, "native_state.json")
    private val eventsFile get() = File(dir, "events.jsonl")

    @Synchronized
    fun load(): List<NativeTrigger> {
        if (!triggersFile.exists()) return emptyList()
        val root = JSONObject(triggersFile.readText())
        val arr = root.optJSONArray("triggers") ?: JSONArray()
        val state = readState()
        return (0 until arr.length()).map { i -> parse(arr.getJSONObject(i), state) }
    }

    fun byId(id: String) = load().firstOrNull { it.id == id }

    @Synchronized
    fun markFired(t: NativeTrigger, at: LocalDateTime) {
        val state = readState()
        val entry = state.optJSONObject(t.id) ?: JSONObject()
        entry.put("lastFiredAt", at.toString())
        if (t.repeat == "once") entry.put("disabled", true)
        state.put(t.id, entry)
        atomicWrite(stateFile, state.toString())
    }

    /** Riwayat untuk layar Riwayat. Flutter memindahkannya ke tabel events saat dibuka. */
    @Synchronized
    fun logEvent(triggerId: String, type: String, reason: String? = null, lat: Double? = null, lng: Double? = null, accuracy: Float? = null) {
        val o = JSONObject()
            .put("triggerId", triggerId)
            .put("type", type)
            .put("at", LocalDateTime.now().toString())
        reason?.let { o.put("reason", it) }
        lat?.let { o.put("lat", it) }
        lng?.let { o.put("lng", it) }
        accuracy?.let { o.put("accuracyM", it.toDouble()) }
        eventsFile.appendText(o.toString() + "\n")
    }

    private fun readState(): JSONObject =
        if (stateFile.exists()) runCatching { JSONObject(stateFile.readText()) }.getOrDefault(JSONObject()) else JSONObject()

    private fun parse(o: JSONObject, state: JSONObject): NativeTrigger {
        val s = state.optJSONObject(o.getString("id"))
        val lastFromFlutter = parseTime(o.optString("lastFiredAt", ""))
        val lastFromNative = parseTime(s?.optString("lastFiredAt", "") ?: "")
        val last = listOfNotNull(lastFromFlutter, lastFromNative).maxOrNull()
        return NativeTrigger(
            id = o.getString("id"),
            name = o.getString("name"),
            placeName = o.getString("placeName"),
            lat = o.getDouble("lat"),
            lng = o.getDouble("lng"),
            radiusM = o.getInt("radiusM"),
            mode = o.getString("mode"),
            warnRadiusM = if (o.isNull("warnRadiusM")) null else o.getInt("warnRadiusM"),
            daysMask = o.getInt("daysMask"),
            timeStartMin = if (o.isNull("timeStartMin")) null else o.getInt("timeStartMin"),
            timeEndMin = if (o.isNull("timeEndMin")) null else o.getInt("timeEndMin"),
            repeat = o.getString("repeat"),
            cooldownMin = o.getInt("cooldownMin"),
            soundId = o.getString("soundId"),
            vibrate = o.getBoolean("vibrate"),
            snoozeMin = o.getInt("snoozeMin"),
            enabled = o.getBoolean("enabled") && s?.optBoolean("disabled", false) != true,
            lastFiredAt = last,
        )
    }

    companion object {
        fun parseTime(s: String): LocalDateTime? {
            if (s.isBlank() || s == "null") return null
            return try {
                LocalDateTime.parse(s)
            } catch (_: DateTimeParseException) {
                runCatching { OffsetDateTime.parse(s).toLocalDateTime() }.getOrNull()
            }
        }

        fun atomicWrite(file: File, text: String) {
            val tmp = File(file.parentFile, file.name + ".tmp")
            tmp.writeText(text)
            if (!tmp.renameTo(file)) {
                file.writeText(text)
                tmp.delete()
            }
        }
    }
}
