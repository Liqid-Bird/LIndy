package __PKG__

import android.appwidget.AppWidgetHostView
import android.graphics.drawable.Drawable
import android.view.View
import android.view.ViewGroup
import de.robv.android.xposed.IXposedHookLoadPackage
import de.robv.android.xposed.XC_MethodHook
import de.robv.android.xposed.XposedBridge
import de.robv.android.xposed.XposedHelpers
import de.robv.android.xposed.callbacks.XC_LoadPackage

/**
 * 4.2: Echtes Glas fuer LIndy-Widgets auf dem Homescreen - nur mit Root + LSPosed/Vector.
 *
 * Laeuft nicht in LIndy, sondern im Launcher (in Vector LIndy als Modul aktivieren, Bereich: Pixel Launcher).
 * Legt unter jedes LIndy-Widget im Glas-Design eine echte, live verschwimmende Flaeche: dieselbe
 * Fenster-Unschaerfe (BackgroundBlurDrawable), die Android fuer die Schnelleinstellungen nutzt. Das
 * Glas-Bild des Widgets (ClearGlass: Toenung, Glanz, Lichtkante) liegt wie bisher darueber.
 * Ohne LSPosed/Vector wird diese Klasse nie geladen; jeder Fehler wird nur protokolliert, nie geworfen.
 */
class LindyGlassHook : IXposedHookLoadPackage {
    override fun handleLoadPackage(lp: XC_LoadPackage.LoadPackageParam) {
        if (lp.packageName == "android" || !lp.isFirstApplication) return
        val hook = object : XC_MethodHook() {
            override fun afterHookedMethod(param: MethodHookParam) {
                (param.thisObject as? AppWidgetHostView)?.let { glass(it) }
            }
        }
        try {
            XposedBridge.hookAllMethods(AppWidgetHostView::class.java, "updateAppWidget", hook)
            // Inhalte koennen auch asynchron kommen, dann setzt applyContent die fertige Ansicht ein
            XposedBridge.hookAllMethods(AppWidgetHostView::class.java, "applyContent", hook)
        } catch (t: Throwable) {
            XposedBridge.log("LIndy-Glas: $t")
        }
    }

    companion object {
        private const val PREFIX = "lindy-glass:"
        private const val BLUR_DP = 30f

        fun glass(host: AppWidgetHostView) {
            try {
                val cls = host.appWidgetInfo?.provider?.className ?: return
                if (!cls.startsWith("__PKG__.Lindy")) return
                val root = host.getChildAt(0) as? ViewGroup ?: return
                if (XposedHelpers.getAdditionalInstanceField(root, "lindyGlassL") == null) {
                    XposedHelpers.setAdditionalInstanceField(root, "lindyGlassL", true)
                    root.addOnAttachStateChangeListener(object : View.OnAttachStateChangeListener {
                        override fun onViewAttachedToWindow(v: View) = apply(v as ViewGroup)
                        override fun onViewDetachedFromWindow(v: View) {}
                    })
                }
                if (root.isAttachedToWindow) apply(root)
            } catch (t: Throwable) {
                XposedBridge.log("LIndy-Glas: $t")
            }
        }

        /** Eckenradius in dp steht in der Beschreibung des Hintergrundbilds (nur bei Glas-Designs). */
        private fun radiusDp(root: ViewGroup): Float? {
            for (i in 0 until root.childCount) {
                val d = root.getChildAt(i).contentDescription?.toString() ?: continue
                if (d.startsWith(PREFIX)) return d.removePrefix(PREFIX).toFloatOrNull()
            }
            return null
        }

        private fun apply(root: ViewGroup) {
            try {
                val mine = XposedHelpers.getAdditionalInstanceField(root, "lindyGlassD") as? Drawable
                val r = radiusDp(root)
                if (r == null) {
                    // Karten-Design (deckend): keine Unschaerfe, eine fruehere wieder entfernen
                    if (mine != null && root.background === mine) root.background = null
                    XposedHelpers.removeAdditionalInstanceField(root, "lindyGlassD")
                    return
                }
                val vri = XposedHelpers.callMethod(root, "getViewRootImpl") ?: return
                if (mine != null && root.background === mine &&
                    XposedHelpers.getAdditionalInstanceField(root, "lindyGlassV") === vri &&
                    XposedHelpers.getAdditionalInstanceField(root, "lindyGlassR") == r
                ) return
                val dens = root.resources.displayMetrics.density
                val d = XposedHelpers.callMethod(vri, "createBackgroundBlurDrawable") as Drawable
                XposedHelpers.callMethod(d, "setBlurRadius", (BLUR_DP * dens).toInt())
                // gleicher Radius wie die Squircle-Ecke des Glas-Bilds: weicht hoechstens ~1 px ab,
                // das deckt die Lichtkante
                XposedHelpers.callMethod(d, "setCornerRadius", r * dens)
                root.background = d
                XposedHelpers.setAdditionalInstanceField(root, "lindyGlassD", d)
                XposedHelpers.setAdditionalInstanceField(root, "lindyGlassV", vri)
                XposedHelpers.setAdditionalInstanceField(root, "lindyGlassR", r)
            } catch (t: Throwable) {
                XposedBridge.log("LIndy-Glas: $t")
            }
        }
    }
}
