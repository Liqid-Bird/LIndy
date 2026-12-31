package __PKG__

import android.content.Intent
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

/** Flutter-Activity mit Bruecke zu den LIndy-Homescreen-Widgets. */
class MainActivity : FlutterActivity() {
    /** Aktion aus einem angetippten Widget, bis Flutter sie abholt. */
    private var pendingAction: String? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        // vor Flutter: sonst wuerde Flutter den Link als Seiten-Route deuten
        takeFrom(intent)
        super.onCreate(savedInstanceState)
    }

    override fun onNewIntent(intent: Intent) {
        takeFrom(intent) // zuerst, damit Flutter den Link nicht als Route bekommt
        super.onNewIntent(intent)
        setIntent(intent)
    }

    private fun takeFrom(i: Intent?) {
        if (i == null) return
        // geteilter IndY-Eintrag (lindy://e/CODE oder direkt https://liquid-bird.github.io/Lindy/e/#CODE)
        val d = i.data
        if (i.action == Intent.ACTION_VIEW && d != null &&
            (d.scheme == "lindy" || (d.scheme == "https" && (d.host == "liqid-bird.github.io" || d.host == "liquid-bird.github.io")))) {
            pendingAction = "link:" + d.toString()
            i.data = null
            return
        }
        val a = i.getStringExtra(LindyWidgets.EXTRA) ?: return
        pendingAction = a
        i.removeExtra(LindyWidgets.EXTRA)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "lindy/widget")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "update" -> {
                        val json = call.arguments as? String ?: "{}"
                        LindyWidgets.save(applicationContext, json)
                        LindyWidgets.updateAll(applicationContext)
                        result.success(true)
                    }
                    "takeAction" -> {
                        val a = pendingAction
                        pendingAction = null
                        result.success(a)
                    }
                    else -> result.notImplemented()
                }
            }
        // Hintergrund, Benachrichtigungen, Fingerabdruck, Updates, Systemfarben
        LindyNative.register(this, flutterEngine)
    }
}
