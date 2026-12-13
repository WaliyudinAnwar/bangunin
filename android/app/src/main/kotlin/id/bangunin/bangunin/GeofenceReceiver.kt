package id.bangunin.bangunin

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.util.Log
import com.google.android.gms.location.Geofence
import com.google.android.gms.location.GeofencingEvent
import java.time.LocalDateTime

/** Dibangunkan sistem saat HP masuk lingkaran. Cek aturan, lalu bunyikan alarm atau kirim peringatan. */
class GeofenceReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        val event = GeofencingEvent.fromIntent(intent) ?: return
        if (event.hasError()) {
            Log.e("BanguninGeofence", "Geofence error ${event.errorCode}")
            return
        }
        if (event.geofenceTransition != Geofence.GEOFENCE_TRANSITION_ENTER) return

        val pending = goAsync()
        try {
            val store = TriggerStore(context)
            val loc = event.triggeringLocation
            val now = LocalDateTime.now()
            for (fence in event.triggeringGeofences.orEmpty()) {
                val (triggerId, kind) = GeofenceManager.parseRequestId(fence.requestId) ?: continue
                val t = store.byId(triggerId) ?: continue
                store.logEvent(t.id, "entered", kind.name, loc?.latitude, loc?.longitude, loc?.accuracy)
                val d = Rules.evaluate(t, kind, now)
                when {
                    d.fires -> {
                        store.markFired(t, now)
                        store.logEvent(t.id, "fired")
                        AlarmScheduler.scheduleIn(context, t.id, seconds = 3)
                    }
                    d.warns -> {
                        store.logEvent(t.id, "warned")
                        Notifications.showWarning(context, t)
                    }
                    else -> store.logEvent(t.id, "skipped", d.reason)
                }
            }
        } finally {
            pending.finish()
        }
    }
}
