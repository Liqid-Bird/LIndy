package __PKG__

import android.Manifest
import android.app.Activity
import android.app.AlarmManager
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.app.job.JobInfo
import android.app.job.JobParameters
import android.app.job.JobScheduler
import android.app.job.JobService
import android.content.BroadcastReceiver
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.content.pm.PackageInstaller
import android.content.pm.PackageManager
import android.hardware.biometrics.BiometricManager
import android.hardware.biometrics.BiometricPrompt
import android.app.KeyguardManager
import android.net.Uri
import android.os.Build
import android.os.CancellationSignal
import android.os.Handler
import android.os.Looper
import android.provider.Settings
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import org.json.JSONArray
import org.json.JSONObject
import java.io.File
import java.net.HttpURLConnection
import java.net.URL
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale

/**
 * Android-Teil von LIndy (ohne Zusatz-Bibliotheken):
 * Hintergrund-Pruefung (Platz-frei-Wecker, Erinnerungen), Benachrichtigungen,
 * Fingerabdruck-Sperre, App-Updates installieren, Systemfarben (Material You).
 */
object LindyNative {
    private const val PREFS = "lindy_bg"
    private const val JOB_ID = 47110
    const val CH_WATCH = "lindy_watch"
    const val CH_REMIND = "lindy_remind"
    const val CH_UPDATE = "lindy_update"
    const val CH_BRIEF = "lindy_brief"
    const val ACTION_BRIEF = "__PKG__.BRIEF"
    const val CH_PAUSE = "lindy_pause"
    const val ACTION_PAUSE = "__PKG__.PAUSE"
    private const val PAUSE_ID = 4201

    fun prefs(ctx: Context) = ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    fun register(activity: Activity, engine: FlutterEngine) {
        val ctx = activity.applicationContext
        MethodChannel(engine.dartExecutor.binaryMessenger, "lindy/native").setMethodCallHandler { call, result ->
            try {
                when (call.method) {
                    "systemColors" -> result.success(systemColors(activity))
                    "setRefresh" -> {
                        setRefresh(activity, call.argument<Int>("hz") ?: 0)
                        result.success(true)
                    }
                    "notifyAllowed" -> result.success(notifyAllowed(ctx))
                    "requestNotify" -> {
                        if (Build.VERSION.SDK_INT >= 33 &&
                            activity.checkSelfPermission(Manifest.permission.POST_NOTIFICATIONS) != PackageManager.PERMISSION_GRANTED
                        ) {
                            activity.requestPermissions(arrayOf(Manifest.permission.POST_NOTIFICATIONS), 7)
                        }
                        result.success(notifyAllowed(ctx))
                    }
                    "bgConfig" -> {
                        val json = call.arguments as? String ?: "{}"
                        saveConfig(ctx, JSONObject(json))
                        schedule(ctx)
                        result.success(true)
                    }
                    "bgTakeTokens" -> {
                        val p = prefs(ctx)
                        if (p.getBoolean("dirty", false)) {
                            val o = JSONObject()
                            o.put("access", p.getString("access", null))
                            o.put("refresh", p.getString("refresh", null))
                            p.edit().putBoolean("dirty", false).apply()
                            result.success(o.toString())
                        } else {
                            result.success(null)
                        }
                    }
                    "bgStatus" -> {
                        val p = prefs(ctx)
                        val o = JSONObject()
                        o.put("lastRun", p.getLong("lastRun", 0))
                        o.put("lastError", p.getString("lastError", null))
                        o.put("authFailed", p.getBoolean("authFailed", false))
                        o.put("watches", JSONArray(p.getString("watches", "[]")))
                        result.success(o.toString())
                    }
                    "bgRunNow" -> {
                        Thread { LindyBg.run(ctx) }.start()
                        result.success(true)
                    }
                    "briefSet" -> {
                        val json = call.arguments as? String ?: "{}"
                        saveBrief(ctx, JSONObject(json))
                        scheduleBrief(ctx)
                        result.success(true)
                    }
                    "briefTest" -> {
                        postBrief(ctx, test = true)
                        result.success(true)
                    }
                    "keepOn" -> {
                        val on = call.arguments as? Boolean ?: false
                        val f = android.view.WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON
                        if (on) activity.window.addFlags(f) else activity.window.clearFlags(f)
                        result.success(true)
                    }
                    "pauseSet" -> {
                        val json = call.arguments as? String ?: "{}"
                        savePause(ctx, JSONObject(json))
                        updatePause(ctx)
                        result.success(true)
                    }
                    "liveAllowed" -> result.success(liveAllowed(ctx))
                    "openLiveSettings" -> {
                        try {
                            val i = Intent("android.settings.MANAGE_APP_PROMOTED_NOTIFICATIONS")
                            i.putExtra("android.provider.extra.APP_PACKAGE", ctx.packageName)
                            activity.startActivity(i)
                        } catch (e: Exception) {
                            try {
                                val i = Intent(Settings.ACTION_APP_NOTIFICATION_SETTINGS)
                                i.putExtra(Settings.EXTRA_APP_PACKAGE, ctx.packageName)
                                activity.startActivity(i)
                            } catch (ignored: Exception) {}
                        }
                        result.success(true)
                    }
                    "openUrl" -> {
                        try {
                            val i = Intent(Intent.ACTION_VIEW, Uri.parse(call.arguments as? String ?: ""))
                            i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                            activity.startActivity(i)
                            result.success(true)
                        } catch (e: Exception) {
                            result.success(false)
                        }
                    }
                    "openFile" -> {
                        // Datei aus cache/anhaenge mit einer passenden App oeffnen (FileProvider per Reflection,
                        // damit es auch ohne androidx im Compile-Pfad baut)
                        try {
                            val f = java.io.File(call.argument<String>("path") ?: "")
                            val mime = call.argument<String>("mime") ?: "*/*"
                            val uri = Class.forName("androidx.core.content.FileProvider")
                                .getMethod("getUriForFile", Context::class.java, String::class.java, java.io.File::class.java)
                                .invoke(null, ctx, ctx.packageName + ".lindyfiles", f) as Uri
                            val i = Intent(Intent.ACTION_VIEW).setDataAndType(uri, mime)
                                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION or Intent.FLAG_ACTIVITY_NEW_TASK)
                            activity.startActivity(i)
                            result.success(true)
                        } catch (e: Exception) {
                            result.success(false)
                        }
                    }
                    "batteryFree" -> {
                        val pm = ctx.getSystemService(android.os.PowerManager::class.java)
                        result.success(pm?.isIgnoringBatteryOptimizations(ctx.packageName) ?: true)
                    }
                    "requestLocation" -> {
                        val ok = activity.checkSelfPermission(Manifest.permission.ACCESS_COARSE_LOCATION) ==
                            PackageManager.PERMISSION_GRANTED
                        if (!ok) activity.requestPermissions(arrayOf(Manifest.permission.ACCESS_COARSE_LOCATION), 8)
                        result.success(ok)
                    }
                    "location" -> {
                        if (activity.checkSelfPermission(Manifest.permission.ACCESS_COARSE_LOCATION) !=
                            PackageManager.PERMISSION_GRANTED
                        ) {
                            result.success(null)
                        } else {
                            // grober Standort: letzter bekannter (bis 3 h alt), sonst einmal frisch holen
                            val lm = ctx.getSystemService(android.location.LocationManager::class.java)
                            var best: android.location.Location? = null
                            for (p in lm?.getProviders(true) ?: emptyList()) {
                                val l = try { lm?.getLastKnownLocation(p) } catch (_: Exception) { null } ?: continue
                                val cur = best
                                if (cur == null || l.time > cur.time) best = l
                            }
                            val b = best
                            val fresh = b != null && System.currentTimeMillis() - b.time < 3 * 3600 * 1000L
                            val net = android.location.LocationManager.NETWORK_PROVIDER
                            val fallback = b?.let { listOf(it.latitude, it.longitude) }
                            if (fresh || lm == null || Build.VERSION.SDK_INT < 30 || !lm.isProviderEnabled(net)) {
                                result.success(fallback)
                            } else {
                                val done = java.util.concurrent.atomic.AtomicBoolean(false)
                                val h = android.os.Handler(android.os.Looper.getMainLooper())
                                h.postDelayed({ if (done.compareAndSet(false, true)) result.success(fallback) }, 10000)
                                try {
                                    lm.getCurrentLocation(net, null, ctx.mainExecutor) { l ->
                                        if (done.compareAndSet(false, true)) {
                                            result.success(l?.let { listOf(it.latitude, it.longitude) } ?: fallback)
                                        }
                                    }
                                } catch (_: Exception) {
                                    if (done.compareAndSet(false, true)) result.success(fallback)
                                }
                            }
                        }
                    }
                    "powerSave" -> {
                        val pm = ctx.getSystemService(android.os.PowerManager::class.java)
                        result.success(pm?.isPowerSaveMode ?: false)
                    }
                    "requestBatteryFree" -> {
                        // System-Dialog: LIndy von der Akku-Optimierung ausnehmen (Pushs kommen puenktlicher)
                        try {
                            val i = Intent(Settings.ACTION_REQUEST_IGNORE_BATTERY_OPTIMIZATIONS)
                            i.data = Uri.parse("package:" + ctx.packageName)
                            activity.startActivity(i)
                        } catch (e: Exception) {
                            try {
                                activity.startActivity(Intent(Settings.ACTION_IGNORE_BATTERY_OPTIMIZATION_SETTINGS))
                            } catch (ignored: Exception) {}
                        }
                        result.success(true)
                    }
                    "testNotify" -> {
                        notify(ctx, CH_REMIND, 9001, "LIndy", "So sehen Benachrichtigungen von LIndy aus. 👋", "tab:untis")
                        result.success(true)
                    }
                    "biometricAvailable" -> result.success(biometricAvailable(activity))
                    "lockCaps" -> result.success(lockCaps(activity))
                    "authenticate" -> authenticate(
                        activity,
                        call.argument<String>("reason") ?: "LIndy entsperren",
                        call.argument<String>("mode") ?: "device",
                        result
                    )
                    "canInstall" -> result.success(
                        Build.VERSION.SDK_INT < 26 || ctx.packageManager.canRequestPackageInstalls()
                    )
                    "openInstallSettings" -> {
                        if (Build.VERSION.SDK_INT >= 26) {
                            val i = Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:" + ctx.packageName))
                            i.flags = Intent.FLAG_ACTIVITY_NEW_TASK
                            activity.startActivity(i)
                        }
                        result.success(true)
                    }
                    "playVideo" -> playVideo(activity, call.arguments as? String ?: "assets/fx/p5.mp4", result)
                    // NFC Handy an Handy (Teilen von IndY-Eintraegen)
                    "nfcState" -> result.success(LindyNfc.state(activity))
                    "nfcSettings" -> { LindyNfc.settings(activity); result.success(true) }
                    "nfcSend" -> { LindyNfc.send(activity, call.arguments as? String ?: ""); result.success(true) }
                    "nfcSendStop" -> { LindyNfc.stopSend(activity); result.success(true) }
                    "nfcSent" -> result.success(LindyNfc.sent)
                    "nfcReceive" -> LindyNfc.receive(activity, result)
                    "nfcReceiveStop" -> { LindyNfc.stopReceive(activity); result.success(true) }
                    "installApk" -> {
                        val path = call.argument<String>("path") ?: ""
                        Thread {
                            val r = installApk(ctx, path)
                            Handler(Looper.getMainLooper()).post { result.success(r) }
                        }.start()
                    }
                    else -> result.notImplemented()
                }
            } catch (e: Exception) {
                result.error("lindy", e.message, null)
            }
        }
    }

    // ---------------- Video im Vollbild (Androids eigener Player statt video_player/ExoPlayer) ----------------

    /** Spielt ein Flutter-Asset im Vollbild mit Ton und meldet sich, wenn es fertig ist oder weggewischt wurde. */
    private fun playVideo(activity: Activity, asset: String, result: MethodChannel.Result) {
        var done = false
        fun finish(ok: Boolean) {
            if (done) return
            done = true
            result.success(ok)
        }
        try {
            val key = io.flutter.FlutterInjector.instance().flutterLoader().getLookupKeyForAsset(asset)
            val out = File(activity.cacheDir, "lindy_" + asset.substringAfterLast('/'))
            activity.assets.open(key).use { i -> out.outputStream().use { o -> i.copyTo(o) } }
            val dialog = android.app.Dialog(activity, android.R.style.Theme_Black_NoTitleBar_Fullscreen)
            val frame = android.widget.FrameLayout(activity)
            frame.setBackgroundColor(android.graphics.Color.BLACK)
            val video = android.widget.VideoView(activity)
            frame.addView(
                video,
                android.widget.FrameLayout.LayoutParams(
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.ViewGroup.LayoutParams.MATCH_PARENT,
                    android.view.Gravity.CENTER
                )
            )
            dialog.setContentView(frame)
            video.setOnCompletionListener {
                try { dialog.dismiss() } catch (_: Throwable) {}
                finish(true)
            }
            video.setOnErrorListener { _, _, _ ->
                try { dialog.dismiss() } catch (_: Throwable) {}
                finish(false)
                true
            }
            dialog.setOnDismissListener { finish(true) }
            video.setVideoPath(out.absolutePath)
            dialog.show()
            dialog.window?.decorView?.systemUiVisibility = (android.view.View.SYSTEM_UI_FLAG_FULLSCREEN
                or android.view.View.SYSTEM_UI_FLAG_HIDE_NAVIGATION
                or android.view.View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY
                or android.view.View.SYSTEM_UI_FLAG_LAYOUT_STABLE)
            video.start()
        } catch (e: Throwable) {
            finish(false)
        }
    }

    // ---------------- Systemfarben ----------------

    private fun systemColors(activity: Activity): List<Int>? {
        if (Build.VERSION.SDK_INT < 31) return null
        val ids = intArrayOf(
            android.R.color.system_accent1_500,
            android.R.color.system_accent1_200,
            android.R.color.system_accent2_500,
            android.R.color.system_accent3_500,
            android.R.color.system_neutral1_900,
        )
        return ids.map { activity.resources.getColor(it, activity.theme) }
    }

    // ---------------- Bildwiederholrate ----------------

    /** 0 = Standard des Handys (bis 120 Hz), sonst die naechstgelegene Rate (z. B. 60 Hz). */
    private fun setRefresh(activity: Activity, hz: Int) {
        activity.runOnUiThread {
            try {
                val w = activity.window
                val lp = w.attributes
                val display = if (Build.VERSION.SDK_INT >= 30) {
                    activity.display
                } else {
                    @Suppress("DEPRECATION")
                    activity.windowManager.defaultDisplay
                }
                if (display == null) {
                    lp.preferredDisplayModeId = 0
                    lp.preferredRefreshRate = 0f
                } else {
                    val cur = display.mode
                    val same = display.supportedModes
                        .filter { it.physicalWidth == cur.physicalWidth && it.physicalHeight == cur.physicalHeight }
                    // 0 = Maximum: den schnellsten Modus ausdruecklich waehlen. Viele Hersteller-ROMs
                    // (Samsung, Xiaomi, OnePlus ...) lassen Apps sonst bei 60 oder 90 Hz haengen.
                    val best = if (hz <= 0) {
                        same.maxByOrNull { it.refreshRate }
                    } else {
                        same.minByOrNull { kotlin.math.abs(it.refreshRate - hz) }
                    }
                    lp.preferredDisplayModeId = best?.modeId ?: 0
                    lp.preferredRefreshRate = best?.refreshRate ?: 0f
                }
                w.attributes = lp
                // Android 15+: die adaptive Bildrate senkt sonst mitten im Scrollen auf weniger Hz,
                // weil Flutter dem System keine Scroll-Geschwindigkeit meldet. Bei 120 Hz/Maximum
                // ausschalten (per Reflection, baut auch mit aelterem compileSdk).
                if (Build.VERSION.SDK_INT >= 35) {
                    try {
                        w.javaClass.getMethod("setFrameRatePowerSavingsBalanced", Boolean::class.javaPrimitiveType)
                            .invoke(w, hz in 1..60)
                    } catch (e: Exception) {}
                }
            } catch (e: Exception) {
                // nicht kritisch
            }
        }
    }

    // ---------------- Benachrichtigungen ----------------

    fun notifyAllowed(ctx: Context): Boolean {
        val nm = ctx.getSystemService(NotificationManager::class.java) ?: return false
        return nm.areNotificationsEnabled()
    }

    private fun channels(ctx: Context) {
        if (Build.VERSION.SDK_INT < 26) return
        val nm = ctx.getSystemService(NotificationManager::class.java) ?: return
        if (nm.getNotificationChannel(CH_WATCH) == null) {
            val c = NotificationChannel(CH_WATCH, "Platz frei", NotificationManager.IMPORTANCE_HIGH)
            c.description = "Meldet, wenn in einer vollen IndY-Stunde ein Platz frei wird"
            nm.createNotificationChannel(c)
        }
        if (nm.getNotificationChannel(CH_REMIND) == null) {
            val c = NotificationChannel(CH_REMIND, "Erinnerungen", NotificationManager.IMPORTANCE_DEFAULT)
            c.description = "Einträge für morgen, fehlende Unterschriften"
            nm.createNotificationChannel(c)
        }
        if (nm.getNotificationChannel(CH_BRIEF) == null) {
            val c = NotificationChannel(CH_BRIEF, "Tagesübersicht", NotificationManager.IMPORTANCE_DEFAULT)
            c.description = "Morgens: was heute ansteht (Tests, Hausübungen, Änderungen, IndY)"
            nm.createNotificationChannel(c)
        }
        if (nm.getNotificationChannel(CH_PAUSE) == null) {
            // leise (kein Ton, kein Aufpoppen), aber nicht MIN: sonst gibt es kein Live-Update / keine Now Bar
            val c = NotificationChannel(CH_PAUSE, "Pausen-Countdown", NotificationManager.IMPORTANCE_LOW)
            c.description = "Dauerhafte Benachrichtigung mit dem Countdown bis zur Pause (auch Samsung Now Bar)"
            c.setShowBadge(false)
            nm.createNotificationChannel(c)
        }
        if (nm.getNotificationChannel(CH_UPDATE) == null) {
            val c = NotificationChannel(CH_UPDATE, "Updates", NotificationManager.IMPORTANCE_DEFAULT)
            c.description = "Meldet, sobald eine neue LIndy-Version da ist"
            nm.createNotificationChannel(c)
        }
    }

    fun notify(ctx: Context, channel: String, id: Int, title: String, text: String, action: String) {
        if (!notifyAllowed(ctx)) return
        channels(ctx)
        val icon = LindyWidgets.res(ctx, "drawable", "lindy_n_icon").let { if (it != 0) it else ctx.applicationInfo.icon }
        val b = if (Build.VERSION.SDK_INT >= 26) {
            android.app.Notification.Builder(ctx, channel)
        } else {
            @Suppress("DEPRECATION")
            android.app.Notification.Builder(ctx)
        }
        b.setSmallIcon(icon)
            .setContentTitle(title)
            .setContentText(text)
            .setStyle(android.app.Notification.BigTextStyle().bigText(text))
            .setAutoCancel(true)
            .setContentIntent(LindyWidgets.open(ctx, action, 500 + id % 100))
        val nm = ctx.getSystemService(NotificationManager::class.java) ?: return
        nm.notify(id, b.build())
    }

    // ---------------- Pausen-Countdown (dauerhafte Benachrichtigung, Live-Update / Now Bar) ----------------
    // Flutter rechnet die Abschnitte der naechsten Schultage vor (von, bis, Titel, Text). Die
    // Benachrichtigung zaehlt mit einem Chronometer selbst herunter; ein Wecker an jeder Grenze
    // (Stunde beginnt/endet) stellt den naechsten Abschnitt ein. Ausserhalb der Schulzeit: nichts.

    private fun savePause(ctx: Context, o: JSONObject) {
        val e = prefs(ctx).edit()
        e.putBoolean("pauseOn", o.optBoolean("on", false))
        e.putBoolean("pauseLive", o.optBoolean("live", false))
        if (o.has("phases")) e.putString("pausePhases", (o.optJSONArray("phases") ?: JSONArray()).toString())
        e.apply()
    }

    /** Live-Updates erlaubt? null = vor Android 16 (gibt es dort nicht). */
    fun liveAllowed(ctx: Context): Boolean? {
        if (Build.VERSION.SDK_INT < 36) return null
        val nm = ctx.getSystemService(NotificationManager::class.java) ?: return false
        return try {
            nm.javaClass.getMethod("canPostPromotedNotifications").invoke(nm) as? Boolean ?: false
        } catch (e: Exception) {
            null
        }
    }

    const val ACTION_LESSONW = "__PKG__.LESSONW"

    /** Widget "Naechste Stunde": an der naechsten Stundengrenze neu zeichnen. */
    fun scheduleLessonWidget(ctx: Context, at: Long) {
        val am = ctx.getSystemService(AlarmManager::class.java) ?: return
        val i = Intent(ctx, LindyBriefReceiver::class.java).setAction(ACTION_LESSONW)
        val pi = PendingIntent.getBroadcast(ctx, 4003, i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        val t = at + 500
        if (Build.VERSION.SDK_INT < 31 || am.canScheduleExactAlarms()) {
            am.setExactAndAllowWhileIdle(AlarmManager.RTC, t, pi)
        } else {
            am.setAndAllowWhileIdle(AlarmManager.RTC, t, pi)
        }
    }

    private fun pauseIntent(ctx: Context): PendingIntent {
        val i = Intent(ctx, LindyBriefReceiver::class.java).setAction(ACTION_PAUSE)
        return PendingIntent.getBroadcast(
            ctx, 4002, i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    /** Aktuellen Abschnitt zeigen (oder entfernen) und den Wecker fuer die naechste Grenze stellen. */
    fun updatePause(ctx: Context) {
        val p = prefs(ctx)
        val nm = ctx.getSystemService(NotificationManager::class.java) ?: return
        val am = ctx.getSystemService(AlarmManager::class.java) ?: return
        val pi = pauseIntent(ctx)
        am.cancel(pi)
        if (!p.getBoolean("pauseOn", false) || !notifyAllowed(ctx)) {
            nm.cancel(PAUSE_ID)
            return
        }
        val arr = try {
            JSONArray(p.getString("pausePhases", "[]") ?: "[]")
        } catch (e: Exception) {
            JSONArray()
        }
        val now = System.currentTimeMillis()
        var cur: JSONObject? = null
        var next = Long.MAX_VALUE
        for (i in 0 until arr.length()) {
            val o = arr.optJSONObject(i) ?: continue
            val f = o.optLong("f", 0)
            val t = o.optLong("t", 0)
            if (f <= now && now < t) {
                if (cur == null) cur = o
                if (t < next) next = t
            } else if (f > now && f < next) {
                next = f
            }
        }
        val c = cur
        if (c == null) nm.cancel(PAUSE_ID) else postPause(ctx, nm, c, p.getBoolean("pauseLive", false))
        if (next != Long.MAX_VALUE) {
            val at = next + 300
            // genaue Wecker, damit der Countdown nicht ins Minus laeuft (LIndy ist keine Play-Store-App)
            if (Build.VERSION.SDK_INT < 31 || am.canScheduleExactAlarms()) {
                am.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
            } else {
                am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, at, pi)
            }
        }
    }

    private fun postPause(ctx: Context, nm: NotificationManager, o: JSONObject, live: Boolean) {
        channels(ctx)
        val icon = LindyWidgets.res(ctx, "drawable", "lindy_n_icon").let { if (it != 0) it else ctx.applicationInfo.icon }
        val to = o.optLong("w", o.optLong("t", 0)) // Countdown-Ziel (Pause bzw. Schluss)
        val title = o.optString("title", "Pause in")
        val text = o.optString("text", "")
        val b = if (Build.VERSION.SDK_INT >= 26) {
            android.app.Notification.Builder(ctx, CH_PAUSE)
        } else {
            @Suppress("DEPRECATION")
            android.app.Notification.Builder(ctx)
        }
        b.setSmallIcon(icon)
            .setContentTitle(title)
            .setContentText(text)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .setShowWhen(true)
            .setWhen(to)
            .setUsesChronometer(true)
            .setCategory(android.app.Notification.CATEGORY_PROGRESS)
            .setVisibility(android.app.Notification.VISIBILITY_PUBLIC)
            .setContentIntent(LindyWidgets.open(ctx, "tab:start", 590))
        if (Build.VERSION.SDK_INT >= 24) b.setChronometerCountDown(true)
        if (text.isNotEmpty()) b.setStyle(android.app.Notification.BigTextStyle().bigText(text))
        if (live) {
            // Android 16 "Live Update": Status-Chip und auf Samsung (One UI 8) die Now Bar.
            // Als Extra statt setRequestPromotedOngoing, damit es auch mit aelterem compileSdk baut.
            val ex = android.os.Bundle()
            ex.putBoolean("android.requestPromotedOngoing", true)
            b.addExtras(ex)
        }
        nm.notify(PAUSE_ID, b.build())
    }

    // ---------------- Tagesuebersicht am Morgen ----------------
    // Flutter rechnet die Uebersicht fuer die naechsten Tage vor (Stundenplan, Tests, Hausuebungen,
    // Aenderungen, IndY) und gibt sie hierher. Ein Wecker zur eingestellten Uhrzeit zeigt den heutigen Tag.

    private fun saveBrief(ctx: Context, o: JSONObject) {
        val e = prefs(ctx).edit()
        e.putBoolean("briefOn", o.optBoolean("on", true))
        e.putInt("briefMin", o.optInt("min", 390))
        if (o.has("days")) {
            e.putString("briefDays", (o.optJSONObject("days") ?: JSONObject()).toString())
            e.putLong("briefSync", System.currentTimeMillis())
        }
        e.apply()
    }

    private fun briefIntent(ctx: Context): PendingIntent {
        val i = Intent(ctx, LindyBriefReceiver::class.java).setAction(ACTION_BRIEF)
        return PendingIntent.getBroadcast(
            ctx, 4001, i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    /** Naechsten Wecker stellen (heute zur Uhrzeit, sonst morgen). Ohne Sonder-Erlaubnis, auf ein paar Minuten genau. */
    fun scheduleBrief(ctx: Context) {
        val am = ctx.getSystemService(AlarmManager::class.java) ?: return
        val p = prefs(ctx)
        val pi = briefIntent(ctx)
        am.cancel(pi)
        if (!p.getBoolean("briefOn", true)) return
        val min = p.getInt("briefMin", 390)
        val c = Calendar.getInstance()
        c.set(Calendar.HOUR_OF_DAY, min / 60)
        c.set(Calendar.MINUTE, min % 60)
        c.set(Calendar.SECOND, 0)
        c.set(Calendar.MILLISECOND, 0)
        if (c.timeInMillis <= System.currentTimeMillis() + 5000) c.add(Calendar.DAY_OF_MONTH, 1)
        am.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP, c.timeInMillis, pi)
    }

    fun postBrief(ctx: Context, test: Boolean = false) {
        val p = prefs(ctx)
        if (!test && !p.getBoolean("briefOn", true)) return
        val today = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(java.util.Date())
        val days = try {
            JSONObject(p.getString("briefDays", "{}") ?: "{}")
        } catch (e: Exception) {
            JSONObject()
        }
        val o = days.optJSONObject(today)
        val fresh = System.currentTimeMillis() - p.getLong("briefSync", 0) < 8L * 24 * 3600 * 1000
        if (o == null || !fresh) {
            if (test) {
                notify(ctx, CH_BRIEF, 4101, "Tagesübersicht", "Für heute hat LIndy noch keine Übersicht. Öffne kurz die App, dann ist sie da.", "tab:start")
            }
            return
        }
        // freie Tage ohne alles (Wochenende, Ferien): keine Nachricht
        if (o.optBoolean("skip", false) && !test) return
        val lines = o.optJSONArray("l") ?: JSONArray()
        val text = (0 until lines.length()).joinToString("\n") { lines.optString(it) }
        notify(ctx, CH_BRIEF, 4101, o.optString("t", "Dein Tag"), text, "tab:start")
    }

    // ---------------- Hintergrund-Pruefung ----------------

    /** Einstellungen aus Flutter: Server, Tokens, Wecker, Erinnerungen. */
    private fun saveConfig(ctx: Context, o: JSONObject) {
        val e = prefs(ctx).edit()
        e.putString("base", o.optString("base", ""))
        if (o.has("access") && !o.isNull("access")) e.putString("access", o.getString("access"))
        if (o.has("refresh") && !o.isNull("refresh")) e.putString("refresh", o.getString("refresh"))
        if (o.optBoolean("logout", false)) {
            e.remove("access").remove("refresh")
        }
        e.putString("watches", (o.optJSONArray("watches") ?: JSONArray()).toString())
        e.putBoolean("remindTomorrow", o.optBoolean("remindTomorrow", false))
        e.putInt("remindHour", o.optInt("remindHour", 18))
        e.putBoolean("remindUnsigned", o.optBoolean("remindUnsigned", false))
        e.putString("unsignedText", o.optString("unsignedText", ""))
        e.putString("updateSource", o.optString("updateSource", ""))
        e.putBoolean("updatePush", o.optBoolean("updatePush", true))
        if (o.has("build")) e.putInt("build", o.optInt("build", 0))
        e.putBoolean("enabled", o.optBoolean("enabled", false))
        e.putBoolean("authFailed", false)
        e.apply()
    }

    fun schedule(ctx: Context) {
        val js = ctx.getSystemService(JobScheduler::class.java) ?: return
        val p = prefs(ctx)
        val watches = JSONArray(p.getString("watches", "[]") ?: "[]")
        val indy = p.getString("refresh", null) != null &&
            (watches.length() > 0 || p.getBoolean("remindTomorrow", false) || p.getBoolean("remindUnsigned", false))
        val updates = p.getBoolean("updatePush", true) && !(p.getString("updateSource", "") ?: "").isBlank()
        val needed = p.getBoolean("enabled", false) && (indy || updates)
        if (!needed) {
            js.cancel(JOB_ID)
            return
        }
        // immer alle 15 Minuten (das Minimum von Android), damit Update- und IndY-Pushs zeitnah kommen
        val period = 15 * 60 * 1000L
        val cur = js.getPendingJob(JOB_ID)
        if (cur != null && cur.intervalMillis == period) return
        val job = JobInfo.Builder(JOB_ID, ComponentName(ctx, LindyBgJob::class.java))
            .setRequiredNetworkType(JobInfo.NETWORK_TYPE_ANY)
            .setPersisted(true)
            .setPeriodic(period)
            .build()
        js.schedule(job)
    }

    // ---------------- Fingerabdruck ----------------

    private fun biometricAvailable(activity: Activity): Boolean {
        if (Build.VERSION.SDK_INT >= 30) {
            val bm = activity.getSystemService(BiometricManager::class.java) ?: return false
            return bm.canAuthenticate(
                BiometricManager.Authenticators.BIOMETRIC_STRONG or BiometricManager.Authenticators.DEVICE_CREDENTIAL
            ) == BiometricManager.BIOMETRIC_SUCCESS
        }
        val km = activity.getSystemService(KeyguardManager::class.java) ?: return false
        return Build.VERSION.SDK_INT >= 28 && km.isDeviceSecure
    }

    /** Was kann das Handy? Fingerabdruck, Gesicht, Iris, Biometrie eingerichtet, Displaysperre gesetzt. */
    private fun lockCaps(activity: Activity): String {
        val pm = activity.packageManager
        val o = JSONObject()
        o.put("fingerprint", pm.hasSystemFeature(PackageManager.FEATURE_FINGERPRINT))
        o.put("face", Build.VERSION.SDK_INT >= 29 && pm.hasSystemFeature(PackageManager.FEATURE_FACE))
        o.put("iris", Build.VERSION.SDK_INT >= 29 && pm.hasSystemFeature(PackageManager.FEATURE_IRIS))
        var bio = false
        if (Build.VERSION.SDK_INT >= 30) {
            val bm = activity.getSystemService(BiometricManager::class.java)
            if (bm != null) {
                bio = bm.canAuthenticate(BiometricManager.Authenticators.BIOMETRIC_WEAK) == BiometricManager.BIOMETRIC_SUCCESS
            }
        } else if (Build.VERSION.SDK_INT >= 29) {
            val bm = activity.getSystemService(BiometricManager::class.java)
            @Suppress("DEPRECATION")
            if (bm != null) bio = bm.canAuthenticate() == BiometricManager.BIOMETRIC_SUCCESS
        }
        o.put("bio", bio)
        val km = activity.getSystemService(KeyguardManager::class.java)
        o.put("device", km != null && km.isDeviceSecure)
        return o.toString()
    }

    /**
     * mode "bio": nur Fingerabdruck/Gesicht (mit Knopf "LIndy-PIN" als Ausweg),
     * mode "device": wie beim Entsperren des Handys (Biometrie oder PIN/Muster/Passwort).
     */
    private fun authenticate(activity: Activity, reason: String, mode: String, result: MethodChannel.Result) {
        if (Build.VERSION.SDK_INT < 28) {
            result.success(false)
            return
        }
        var done = false
        fun finish(ok: Boolean) {
            if (done) return
            done = true
            result.success(ok)
        }
        val b = BiometricPrompt.Builder(activity)
            .setTitle("LIndy entsperren")
            .setSubtitle(reason)
        if (mode == "bio") {
            if (Build.VERSION.SDK_INT >= 30) {
                b.setAllowedAuthenticators(BiometricManager.Authenticators.BIOMETRIC_WEAK)
            }
            b.setNegativeButton("LIndy-PIN", activity.mainExecutor) { _, _ -> finish(false) }
        } else if (Build.VERSION.SDK_INT >= 30) {
            b.setAllowedAuthenticators(
                BiometricManager.Authenticators.BIOMETRIC_WEAK or BiometricManager.Authenticators.DEVICE_CREDENTIAL
            )
        } else if (Build.VERSION.SDK_INT >= 29) {
            @Suppress("DEPRECATION")
            b.setDeviceCredentialAllowed(true)
        } else {
            b.setNegativeButton("Abbrechen", activity.mainExecutor) { _, _ -> finish(false) }
        }
        b.build().authenticate(CancellationSignal(), activity.mainExecutor, object : BiometricPrompt.AuthenticationCallback() {
            override fun onAuthenticationSucceeded(r: BiometricPrompt.AuthenticationResult?) = finish(true)
            override fun onAuthenticationError(code: Int, msg: CharSequence?) = finish(false)
        })
    }

    // ---------------- App-Update installieren ----------------

    private fun installApk(ctx: Context, path: String): String {
        return try {
            val f = File(path)
            if (!f.exists()) return "Datei fehlt"
            val pi = ctx.packageManager.packageInstaller
            val params = PackageInstaller.SessionParams(PackageInstaller.SessionParams.MODE_FULL_INSTALL)
            params.setAppPackageName(ctx.packageName)
            val sid = pi.createSession(params)
            pi.openSession(sid).use { s ->
                s.openWrite("lindy.apk", 0, f.length()).use { out ->
                    f.inputStream().use { it.copyTo(out) }
                    s.fsync(out)
                }
                val i = Intent(ctx, LindyInstallReceiver::class.java)
                val flags = PendingIntent.FLAG_UPDATE_CURRENT or (if (Build.VERSION.SDK_INT >= 31) PendingIntent.FLAG_MUTABLE else 0)
                val pending = PendingIntent.getBroadcast(ctx, sid, i, flags)
                s.commit(pending.intentSender)
            }
            "ok"
        } catch (e: Exception) {
            e.message ?: "Fehler"
        }
    }
}

/** Antwort des Paket-Installers: Bestaetigung anzeigen oder Fehler merken. */
/** Wecker der Tagesuebersicht; nach Neustart oder Update wird er neu gestellt. */
class LindyBriefReceiver : BroadcastReceiver() {
    override fun onReceive(ctx: Context, intent: Intent) {
        // Widget "Naechste Stunde": Stundengrenze erreicht
        if (intent.action == LindyNative.ACTION_LESSONW) {
            try {
                LindyWidgets.updateAll(ctx)
            } catch (e: Exception) {
                // nicht kritisch
            }
            return
        }
        // Pausen-Countdown: naechster Abschnitt
        if (intent.action == LindyNative.ACTION_PAUSE) {
            try {
                LindyNative.updatePause(ctx)
            } catch (e: Exception) {
                // nicht kritisch
            }
            return
        }
        try {
            if (intent.action == LindyNative.ACTION_BRIEF) LindyNative.postBrief(ctx)
        } catch (e: Exception) {
            // nicht kritisch
        }
        LindyNative.scheduleBrief(ctx)
        // nach Neustart/Update auch den Pausen-Countdown wieder aufnehmen
        try {
            LindyNative.updatePause(ctx)
        } catch (e: Exception) {
            // nicht kritisch
        }
    }
}

class LindyInstallReceiver : BroadcastReceiver() {
    override fun onReceive(ctx: Context, intent: Intent) {
        val status = intent.getIntExtra(PackageInstaller.EXTRA_STATUS, PackageInstaller.STATUS_FAILURE)
        when (status) {
            PackageInstaller.STATUS_PENDING_USER_ACTION -> {
                @Suppress("DEPRECATION")
                val confirm = intent.getParcelableExtra<Intent>(Intent.EXTRA_INTENT) ?: return
                confirm.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                ctx.startActivity(confirm)
            }
            PackageInstaller.STATUS_SUCCESS -> Unit
            else -> {
                val msg = intent.getStringExtra(PackageInstaller.EXTRA_STATUS_MESSAGE) ?: "Installation fehlgeschlagen"
                LindyNative.prefs(ctx).edit().putString("installError", msg).apply()
                LindyNative.notify(ctx, LindyNative.CH_REMIND, 9100, "Update nicht installiert", msg, "tab:profile")
            }
        }
    }
}

/** Periodischer Hintergrund-Job (JobScheduler). */
class LindyBgJob : JobService() {
    override fun onStartJob(params: JobParameters?): Boolean {
        Thread {
            LindyBg.run(applicationContext)
            jobFinished(params, false)
        }.start()
        return true
    }

    override fun onStopJob(params: JobParameters?): Boolean = true
}

/** Die eigentliche Pruefung im Hintergrund. */
object LindyBg {
    private val day = SimpleDateFormat("yyyy-MM-dd", Locale.US)

    @Synchronized
    fun run(ctx: Context) {
        val p = LindyNative.prefs(ctx)
        p.edit().putLong("lastRun", System.currentTimeMillis()).apply()
        // Updates und Wrapped zuerst und fuer sich: brauchen keine IndY-Anmeldung
        try {
            checkUpdate(ctx)
        } catch (e: Exception) {
            // naechstes Mal wieder
        }
        try {
            checkWrapped(ctx)
        } catch (e: Exception) {
            // naechstes Mal wieder
        }
        try {
            LindyNative.updatePause(ctx)
        } catch (e: Exception) {
            // naechstes Mal wieder
        }
        try {
            if (p.getString("refresh", null) != null) {
                checkWatches(ctx)
                checkTomorrow(ctx)
                checkUnsigned(ctx)
            }
            p.edit().remove("lastError").apply()
        } catch (e: AuthException) {
            p.edit().putBoolean("authFailed", true).putString("lastError", "Anmeldung abgelaufen").apply()
        } catch (e: Exception) {
            p.edit().putString("lastError", e.message ?: e.javaClass.simpleName).apply()
        }
        LindyNative.schedule(ctx)
    }

    class AuthException : Exception("auth")

    // ---- HTTP mit Token (bei Bedarf erneuert) ----

    private fun request(ctx: Context, path: String, retry: Boolean = true): String {
        val p = LindyNative.prefs(ctx)
        val base = p.getString("base", "") ?: ""
        val access = p.getString("access", null)
        val c = URL(base + path).openConnection() as HttpURLConnection
        c.connectTimeout = 15000
        c.readTimeout = 15000
        c.setRequestProperty("Accept", "application/json")
        if (access != null) c.setRequestProperty("Authorization", "Bearer $access")
        val code = c.responseCode
        if (code == 401 || code == 403) {
            c.disconnect()
            if (retry && refresh(ctx)) return request(ctx, path, false)
            throw AuthException()
        }
        if (code >= 300) {
            c.disconnect()
            throw Exception("HTTP $code")
        }
        val body = c.inputStream.bufferedReader().use { it.readText() }
        c.disconnect()
        return body
    }

    private fun refresh(ctx: Context): Boolean {
        val p = LindyNative.prefs(ctx)
        val rt = p.getString("refresh", null) ?: return false
        val base = p.getString("base", "") ?: ""
        return try {
            val c = URL("$base/refresh").openConnection() as HttpURLConnection
            c.connectTimeout = 15000
            c.readTimeout = 15000
            c.requestMethod = "POST"
            c.doOutput = true
            c.setRequestProperty("Content-Type", "application/json")
            c.outputStream.use { it.write(JSONObject().put("refresh_token", rt).toString().toByteArray()) }
            if (c.responseCode != 200) {
                c.disconnect()
                return false
            }
            val o = JSONObject(c.inputStream.bufferedReader().use { it.readText() })
            c.disconnect()
            val a = o.optString("access_token", "")
            if (a.isEmpty()) return false
            val e = p.edit().putString("access", a).putBoolean("dirty", true)
            val nr = o.optString("refresh_token", "")
            if (nr.isNotEmpty()) e.putString("refresh", nr)
            e.apply()
            true
        } catch (e: Exception) {
            false
        }
    }

    // ---- IndY Wrapped zum Schulschluss (letzter Schultag in NOE) ----

    /** Freitag vor dem Samstag zwischen 28. Juni und 4. Juli (Beginn der Sommerferien im Osten). */
    private fun lastSchoolDay(year: Int): Calendar {
        val c = Calendar.getInstance()
        c.clear()
        c.set(year, Calendar.JUNE, 28)
        while (c.get(Calendar.DAY_OF_WEEK) != Calendar.SATURDAY) c.add(Calendar.DAY_OF_MONTH, 1)
        c.add(Calendar.DAY_OF_MONTH, -1)
        return c
    }

    private fun checkWrapped(ctx: Context) {
        val p = LindyNative.prefs(ctx)
        val now = Calendar.getInstance()
        val year = now.get(Calendar.YEAR)
        if (p.getInt("wrappedNotified", 0) == year) return
        if (now.get(Calendar.MONTH) > Calendar.AUGUST) return
        val today = Calendar.getInstance()
        today.clear()
        today.set(year, now.get(Calendar.MONTH), now.get(Calendar.DAY_OF_MONTH))
        val last = lastSchoolDay(year)
        if (today.before(last)) return
        // am letzten Schultag erst nach dem Zeugnis (ab 11 Uhr), danach sofort
        if (today.timeInMillis == last.timeInMillis && now.get(Calendar.HOUR_OF_DAY) < 11) return
        p.edit().putInt("wrappedNotified", year).apply()
        LindyNative.notify(
            ctx, LindyNative.CH_REMIND, 3101,
            "Schuljahr geschafft! 🎉", "Dein IndY Wrapped ist da. Tippe hier für deinen Rückblick.", "wrapped"
        )
    }

    // ---- Neue LIndy-Version (GitHub-Release oder update.json) ----

    private fun get(url: String): String {
        val c = URL(url).openConnection() as HttpURLConnection
        c.connectTimeout = 15000
        c.readTimeout = 15000
        c.setRequestProperty("Accept", "application/vnd.github+json, application/json")
        c.setRequestProperty("User-Agent", "LIndy")
        val code = c.responseCode
        if (code >= 300) {
            c.disconnect()
            throw Exception("HTTP $code")
        }
        val body = c.inputStream.bufferedReader().use { it.readText() }
        c.disconnect()
        return body
    }

    /** Build-Nummer aus "v2.4.0+240" oder "LIndy-240.apk" (wie in der App). */
    private fun buildFrom(s: String): Int {
        Regex("\\+(\\d+)").find(s)?.let { return it.groupValues[1].toInt() }
        return Regex("(?:^|[^\\d.])b?(\\d{3,})(?:\\D|$)").find(s)?.groupValues?.get(1)?.toInt() ?: 0
    }

    private fun checkUpdate(ctx: Context) {
        val p = LindyNative.prefs(ctx)
        if (!p.getBoolean("updatePush", true)) return
        val src = (p.getString("updateSource", "") ?: "").trim()
        if (src.isEmpty()) return
        val now = System.currentTimeMillis()
        if (now - p.getLong("lastUpdateCheck", 0) < 10 * 60 * 1000L) return
        p.edit().putLong("lastUpdateCheck", now).apply()
        var build: Int
        var ver: String
        val gh = Regex("github\\.com/([\\w.-]+)/([\\w.-]+)").find(src) ?: Regex("^([\\w.-]+)/([\\w.-]+)$").find(src)
        if (gh != null) {
            val repo = gh.groupValues[2].removeSuffix(".git")
            val o = JSONObject(get("https://api.github.com/repos/${gh.groupValues[1]}/$repo/releases/latest"))
            val tag = o.optString("tag_name", "")
            build = buildFrom(tag)
            ver = Regex("(\\d+\\.\\d+(?:\\.\\d+)?)").find(tag)?.groupValues?.get(1) ?: tag
            if (build == 0) {
                val assets = o.optJSONArray("assets") ?: JSONArray()
                for (i in 0 until assets.length()) {
                    val name = assets.optJSONObject(i)?.optString("name", "") ?: ""
                    if (name.lowercase().endsWith(".apk")) {
                        build = buildFrom(name)
                        break
                    }
                }
            }
        } else {
            val o = JSONObject(get(src))
            build = o.optInt("build", 0)
            ver = o.optString("version", "")
        }
        val cur = p.getInt("build", 0)
        if (build <= cur || build <= p.getInt("notifiedBuild", 0)) return
        p.edit().putInt("notifiedBuild", build).apply()
        LindyNative.notify(
            ctx, LindyNative.CH_UPDATE, 3001,
            "LIndy $ver ist da 🎉", "Eine neue Version ist verfügbar. Tippe hier, um sie zu installieren.", "update"
        )
    }

    // ---- Platz-frei-Wecker ----

    private fun checkWatches(ctx: Context) {
        val p = LindyNative.prefs(ctx)
        val all = JSONArray(p.getString("watches", "[]") ?: "[]")
        if (all.length() == 0) return
        val today = day.format(Calendar.getInstance().time)
        val keep = JSONArray()
        val counts = HashMap<String, JSONArray>()
        for (i in 0 until all.length()) {
            val w = all.getJSONObject(i)
            val date = w.optString("date")
            if (date < today) continue // vorbei
            val rows = counts.getOrPut(date) { JSONArray(request(ctx, "/studentcount/?indy_date=$date")) }
            val teacher = w.optString("teacher")
            val hour = w.optInt("hour")
            var n = 0
            for (j in 0 until rows.length()) {
                val r = rows.optJSONObject(j) ?: continue
                if (r.opt("teacher_id")?.toString() == teacher && r.optInt("hour", -1) == hour) n += r.optInt("student_count", 0)
            }
            val limit = w.optInt("limit", 0)
            if (limit > 0 && n < limit) {
                val label = w.optString("label", "IndY")
                LindyNative.notify(
                    ctx, LindyNative.CH_WATCH, 1000 + (i % 500),
                    "Platz frei! 🎉", "$label: jetzt $n von $limit belegt. Schnell eintragen!", "tab:indy"
                )
            } else {
                keep.put(w)
            }
        }
        p.edit().putString("watches", keep.toString()).apply()
    }

    // ---- Erinnerung: morgen noch nichts eingetragen ----

    private fun checkTomorrow(ctx: Context) {
        val p = LindyNative.prefs(ctx)
        if (!p.getBoolean("remindTomorrow", false)) return
        val now = Calendar.getInstance()
        if (now.get(Calendar.HOUR_OF_DAY) < p.getInt("remindHour", 18)) return
        val today = day.format(now.time)
        if (p.getString("lastTomorrow", "") == today) return
        val t = Calendar.getInstance()
        t.add(Calendar.DAY_OF_YEAR, 1)
        val tomorrow = day.format(t.time)
        val valid = JSONArray(request(ctx, "/validdays/?start_date=$tomorrow&end_date=$tomorrow"))
        p.edit().putString("lastTomorrow", today).apply()
        if (valid.length() == 0) return
        val entries = JSONObject(request(ctx, "/entry/date/?indy_date=$tomorrow"))
        var any = false
        val keys = entries.keys()
        while (keys.hasNext()) {
            val v = entries.opt(keys.next())
            if (v is JSONArray && v.length() > 0) any = true
        }
        if (!any) {
            LindyNative.notify(
                ctx, LindyNative.CH_REMIND, 2001,
                "Morgen ist IndY-Tag", "Du hast für morgen noch nichts eingetragen. Jetzt eine Stunde wählen?", "new_entry"
            )
        }
    }

    // ---- Erinnerung: fehlende Unterschriften (freitags) ----

    private fun checkUnsigned(ctx: Context) {
        val p = LindyNative.prefs(ctx)
        if (!p.getBoolean("remindUnsigned", false)) return
        val now = Calendar.getInstance()
        if (now.get(Calendar.DAY_OF_WEEK) != Calendar.FRIDAY || now.get(Calendar.HOUR_OF_DAY) < 12) return
        val week = "${now.get(Calendar.YEAR)}-${now.get(Calendar.WEEK_OF_YEAR)}"
        if (p.getString("lastUnsigned", "") == week) return
        p.edit().putString("lastUnsigned", week).apply()
        val text = p.getString("unsignedText", "") ?: ""
        if (text.isNotEmpty()) {
            LindyNative.notify(ctx, LindyNative.CH_REMIND, 2002, "Unterschriften fehlen noch", text, "tab:indy")
        }
    }
}
