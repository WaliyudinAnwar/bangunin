package id.bangunin.bangunin

import android.Manifest
import android.app.AlarmManager
import android.app.NotificationManager
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.PowerManager
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/**
 * Jembatan Flutter ↔ native. Flutter memanggil syncGeofences setiap kali pemicu berubah.
 */
class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "bangunin/native").setMethodCallHandler { call, result ->
            when (call.method) {
                "syncGeofences" -> GeofenceManager.sync(this) { r ->
                    r.fold({ result.success(it) }, { result.error("geofence", it.message, null) })
                }
                "testAlarm" -> {
                    val seconds = call.argument<Int>("seconds") ?: 5
                    val id = call.argument<String>("triggerId") ?: "test"
                    AlarmScheduler.scheduleIn(this, id, seconds, test = true)
                    result.success(true)
                }
                "readiness" -> result.success(readiness())
                "openSettings" -> { openSettings(call.argument<String>("which") ?: "app"); result.success(true) }
                else -> result.notImplemented()
            }
        }
    }

    private fun granted(p: String) = checkSelfPermission(p) == PackageManager.PERMISSION_GRANTED

    /** Status untuk layar Cek kesiapan. */
    private fun readiness(): Map<String, Any> {
        val nm = getSystemService(NotificationManager::class.java)
        val am = getSystemService(AlarmManager::class.java)
        val pm = getSystemService(PowerManager::class.java)
        return mapOf(
            "locationFine" to granted(Manifest.permission.ACCESS_FINE_LOCATION),
            "locationBackground" to granted(Manifest.permission.ACCESS_BACKGROUND_LOCATION),
            "notifications" to nm.areNotificationsEnabled(),
            "exactAlarm" to (Build.VERSION.SDK_INT < 31 || am.canScheduleExactAlarms()),
            "fullScreen" to (Build.VERSION.SDK_INT < 34 || nm.canUseFullScreenIntent()),
            "batteryExempt" to pm.isIgnoringBatteryOptimizations(packageName),
            "manufacturer" to Build.MANUFACTURER,
            "model" to Build.MODEL,
        )
    }

    private fun openSettings(which: String) {
        val pkg = Uri.parse("package:$packageName")
        val intent = when (which) {
            "battery" -> Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS, pkg)
            "exactAlarm" -> Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM, pkg)
            "fullScreen" -> if (Build.VERSION.SDK_INT >= 34) Intent(Settings.ACTION_MANAGE_APP_USE_FULL_SCREEN_INTENT, pkg)
                            else Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, pkg)
            "notifications" -> Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS).putExtra(Settings.EXTRA_APP_PACKAGE, packageName)
            else -> Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, pkg)
        }
        runCatching { startActivity(intent) }.onFailure {
            startActivity(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, pkg))
        }
    }
}
