package id.bangunin.bangunin

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent

/** Geofence hilang saat HP restart atau aplikasi diperbarui; daftarkan ulang. */
class BootReceiver : BroadcastReceiver() {
    override fun onReceive(context: Context, intent: Intent) {
        when (intent.action) {
            Intent.ACTION_BOOT_COMPLETED, Intent.ACTION_MY_PACKAGE_REPLACED -> {
                val pending = goAsync()
                GeofenceManager.sync(context) { pending.finish() }
            }
        }
    }
}
