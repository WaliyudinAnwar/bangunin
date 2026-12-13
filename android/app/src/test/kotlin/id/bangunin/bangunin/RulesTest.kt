package id.bangunin.bangunin

import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Test
import java.time.LocalDateTime

/** Menjalankan test/fixtures/rule_cases.json yang sama dengan tes Dart. */
class RulesTest {
    private fun JSONObject.intOrNull(k: String) = if (isNull(k)) null else getInt(k)

    @Test
    fun fixtureCases() {
        val text = javaClass.classLoader!!.getResource("rule_cases.json")!!.readText()
        val data = JSONObject(text)
        val base = data.getJSONObject("base")
        val cases = data.getJSONArray("cases")
        val failures = mutableListOf<String>()
        for (i in 0 until cases.length()) {
            val c = cases.getJSONObject(i)
            val m = JSONObject(base.toString())
            val over = c.getJSONObject("trigger")
            for (k in over.keys()) m.put(k, over.get(k))
            val t = NativeTrigger(
                id = "t", name = "Uji", placeName = "Jatinegara", lat = -6.215, lng = 106.87028,
                radiusM = 1000, mode = m.getString("mode"), warnRadiusM = null,
                daysMask = m.getInt("daysMask"),
                timeStartMin = m.intOrNull("timeStartMin"), timeEndMin = m.intOrNull("timeEndMin"),
                repeat = m.getString("repeat"), cooldownMin = m.getInt("cooldownMin"),
                soundId = "builtin:pagi", vibrate = true, snoozeMin = 5,
                enabled = m.getBoolean("enabled"),
                lastFiredAt = if (m.isNull("lastFiredAt")) null else LocalDateTime.parse(m.getString("lastFiredAt")),
            )
            val d = Rules.evaluate(t, GeofenceEvent.valueOf(c.getString("event")), LocalDateTime.parse(c.getString("now")))
            if (d.toString() != c.getString("expect")) failures += "${c.getString("name")}: dapat $d, harap ${c.getString("expect")}"
        }
        assertEquals(failures.joinToString("\n"), 0, failures.size)
    }
}
