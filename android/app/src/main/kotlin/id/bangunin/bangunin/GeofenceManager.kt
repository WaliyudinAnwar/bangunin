package id.bangunin.bangunin

import android.annotation.SuppressLint
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.util.Log
import com.google.android.gms.location.Geofence
import com.google.android.gms.location.GeofencingRequest
import com.google.android.gms.location.LocationServices

/**
 * Mendaftarkan geofence untuk semua pemicu aktif di triggers.json.
 * Satu pemicu = satu geofence alarm, ditambah satu geofence peringatan jika mode bertahap.
 * Batas Google Play Services: 100 geofence per aplikasi.
 */
object GeofenceManager {
    private const val TAG = "BanguninGeofence"
    const val MAX_GEOFENCES = 100
    private const val SEP = "|"

    fun requestId(triggerId: String, kind: GeofenceEvent) = triggerId + SEP + kind.name

    fun parseRequestId(id: String): Pair<String, GeofenceEvent>? {
        val i = id.lastIndexOf(SEP)
        if (i <= 0) return null
        val kind = runCatching { GeofenceEvent.valueOf(id.substring(i + 1)) }.getOrNull() ?: return null
        return id.substring(0, i) to kind
    }

    private fun pendingIntent(context: Context): PendingIntent {
        val intent = Intent(context, GeofenceReceiver::class.java)
        return PendingIntent.getBroadcast(
            context, 0, intent,
            PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_MUTABLE,
        )
    }

    /** Hapus semua geofence lalu daftarkan ulang. Dipanggil saat pemicu berubah, saat app dibuka, dan saat boot. */
    @SuppressLint("MissingPermission")
    fun sync(context: Context, onDone: (Result<Int>) -> Unit = {}) {
        val client = LocationServices.getGeofencingClient(context)
        val triggers = TriggerStore(context).load().filter { it.enabled }
        val fences = buildList {
            for (t in triggers) {
                add(fence(requestId(t.id, GeofenceEvent.enterAlarm), t.lat, t.lng, t.radiusM))
                val warn = t.warnRadiusM
                if (t.mode == "staged" && warn != null && warn > t.radiusM) {
                    add(fence(requestId(t.id, GeofenceEvent.enterWarn), t.lat, t.lng, warn))
                }
            }
        }.take(MAX_GEOFENCES)

        val pi = pendingIntent(context)
        client.removeGeofences(pi).addOnCompleteListener {
            if (fences.isEmpty()) {
                onDone(Result.success(0))
                return@addOnCompleteListener
            }
            // Tanpa INITIAL_TRIGGER_ENTER: jika HP sudah di dalam lingkaran saat diaktifkan, alarm tidak langsung berbunyi.
            val request = GeofencingRequest.Builder()
                .setInitialTrigger(0)
                .addGeofences(fences)
                .build()
            client.addGeofences(request, pi)
                .addOnSuccessListener {
                    Log.i(TAG, "${fences.size} geofence terdaftar")
                    onDone(Result.success(fences.size))
                }
                .addOnFailureListener { e ->
                    Log.e(TAG, "Gagal mendaftarkan geofence", e)
                    onDone(Result.failure(e))
                }
        }
    }

    private fun fence(id: String, lat: Double, lng: Double, radiusM: Int): Geofence =
        Geofence.Builder()
            .setRequestId(id)
            .setCircularRegion(lat, lng, radiusM.toFloat())
            .setExpirationDuration(Geofence.NEVER_EXPIRE)
            .setTransitionTypes(Geofence.GEOFENCE_TRANSITION_ENTER)
            // Respons secepat mungkin: kereta bisa menempuh 1 km dalam sekitar satu menit.
            .setNotificationResponsiveness(0)
            .build()
}
