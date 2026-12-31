package __PKG__

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.Path
import android.graphics.PorterDuff
import android.graphics.PorterDuffXfermode
import android.graphics.RadialGradient
import android.graphics.RectF
import android.graphics.Shader
import android.os.Bundle
import android.view.View
import android.widget.RemoteViews
import org.json.JSONArray
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Date
import java.util.Locale
import kotlin.math.max
import kotlin.math.min

/** Gemeinsame Helfer: Daten speichern/lesen, alle Widgets neu zeichnen. */
object LindyWidgets {
    private const val PREFS = "lindy_widget"
    const val ACTION = "at.lindy.WIDGET_ACTION"
    const val EXTRA = "lindy_action"

    fun save(ctx: Context, json: String) {
        ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putString("data", json).apply()
    }

    fun data(ctx: Context): JSONObject = try {
        JSONObject(ctx.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getString("data", "{}") ?: "{}")
    } catch (e: Exception) {
        JSONObject()
    }

    fun updateAll(ctx: Context) {
        val mgr = AppWidgetManager.getInstance(ctx)
        val all: List<LindyBaseWidget> =
            listOf(LindyNextWidget(), LindyTeacherWidget(), LindyQuickWidget(), LindyDayWidget(), LindyLessonWidget())
        for (w in all) {
            val ids = mgr.getAppWidgetIds(ComponentName(ctx, w.javaClass))
            if (ids.isNotEmpty()) w.onUpdate(ctx, mgr, ids)
        }
    }

    /** Ressourcen per Name (unabhaengig vom Paketnamen der R-Klasse). */
    fun res(ctx: Context, type: String, name: String): Int =
        ctx.resources.getIdentifier(name, type, ctx.packageName)

    fun colorOr(s: String?, fallback: Int): Int = try {
        if (s.isNullOrEmpty()) fallback else Color.parseColor(s)
    } catch (e: IllegalArgumentException) {
        fallback
    }

    fun accent(d: JSONObject): Int = colorOr(d.optString("accent", ""), Color.parseColor("#FFFFB300"))

    /** Lesbare Schrift auf einer Farbe (Schwarz auf hellen, Weiss auf dunklen Farben). */
    fun onColor(c: Int): Int {
        val l = (0.2126 * Color.red(c) + 0.7152 * Color.green(c) + 0.0722 * Color.blue(c)) / 255.0
        return if (l > 0.62) Color.parseColor("#FF111111") else Color.WHITE
    }

    /** Groesse in dp (Hochformat: Breite = min, Hoehe = max). */
    fun sizeDp(mgr: AppWidgetManager, id: Int, defW: Int, defH: Int): Pair<Int, Int> {
        val o = mgr.getAppWidgetOptions(id)
        val w = o.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0)
        val h = o.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT, 0)
        return Pair(if (w > 0) w else defW, if (h > 0) h else defH)
    }

    /** Oeffnet LIndy und uebergibt eine Aktion ('new_entry', 'tab:1', ...). */
    fun open(ctx: Context, action: String, requestCode: Int): PendingIntent {
        val i = Intent(ctx, MainActivity::class.java)
        i.action = ACTION
        i.putExtra(EXTRA, action)
        i.flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP or
            Intent.FLAG_ACTIVITY_CLEAR_TOP
        return PendingIntent.getActivity(
            ctx, requestCode, i, PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE
        )
    }

    /** "Stand 10:22" (mit Datum, wenn nicht von heute). */
    fun stamp(d: JSONObject): String {
        val ts = d.optLong("ts", 0L)
        if (ts == 0L) return ""
        val now = Calendar.getInstance()
        val then = Calendar.getInstance()
        then.timeInMillis = ts
        val sameDay = now.get(Calendar.YEAR) == then.get(Calendar.YEAR) &&
            now.get(Calendar.DAY_OF_YEAR) == then.get(Calendar.DAY_OF_YEAR)
        return SimpleDateFormat(if (sameDay) "HH:mm" else "dd.MM.", Locale.GERMANY).format(Date(ts))
    }
}

/**
 * Klarglas: durchsichtig, der Homescreen scheint durch. Leichte Abdunkelung fuer die Lesbarkeit
 * (Staerke = Toenung aus der App), Glanz, Lichtkante und im Quality-Modus Farbsaeume am Rand.
 * Eine echte Brechung des Homescreens erlaubt Android Widgets nicht.
 */
object ClearGlass {
    private fun alpha(c: Int, a: Int): Int = Color.argb(a.coerceIn(0, 255), Color.red(c), Color.green(c), Color.blue(c))
    private fun white(a: Int): Int = Color.argb(a.coerceIn(0, 255), 255, 255, 255)
    private fun black(a: Int): Int = Color.argb(a.coerceIn(0, 255), 0, 0, 0)

    fun render(
        ctx: Context, wDp: Int, hDp: Int, accent: Int, tint: Float, level: Int, wash: Boolean, radiusDp: Float = 24f
    ): Bitmap {
        val dens = ctx.resources.displayMetrics.density
        // Nur weiche Verlaeufe: eine kleinere Bitmap wird ohne sichtbaren Unterschied gestreckt
        // und bleibt sicher unter der Groessengrenze fuer Widget-Updates.
        val k = min(1f, 640f / (max(wDp, hDp) * dens))
        val s = dens * k // Bildpunkte pro dp
        val w = max(8, (wDp * s).toInt())
        val h = max(8, (hDp * s).toInt())
        val wf = w.toFloat()
        val hf = h.toFloat()
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val c = Canvas(bmp)
        val rect = RectF(0f, 0f, wf, hf)
        val r = radiusDp * s
        val p = Paint(Paint.ANTI_ALIAS_FLAG)
        val layer = c.saveLayer(rect, null)

        // Abdunkelung: haelt weisse Schrift auf jedem Hintergrundbild lesbar
        val dim = (0.10f + 0.32f * tint.coerceIn(0f, 1f)) * 255f
        p.shader = LinearGradient(0f, 0f, 0f, hf, black((dim * 0.8f).toInt()), black((dim * 1.2f).toInt()), Shader.TileMode.CLAMP)
        c.drawRect(rect, p)
        // Hauch der Widget-Farbe von oben links (nicht bei "ohne Farbe")
        if (wash) {
            p.shader = RadialGradient(
                wf * 0.08f, 0f, max(wf, hf) * 0.95f,
                alpha(accent, if (level >= 1) 52 else 34), alpha(accent, 0), Shader.TileMode.CLAMP
            )
            c.drawRect(rect, p)
        }
        // Glanz oben
        p.shader = LinearGradient(0f, 0f, 0f, hf * 0.5f, white(if (level >= 1) 62 else 38), white(0), Shader.TileMode.CLAMP)
        c.drawRect(0f, 0f, wf, hf * 0.5f, p)
        // Diagonaler Lichtstreif
        if (level >= 1) {
            p.shader = LinearGradient(
                wf * 0.1f, 0f, wf * 0.6f, hf,
                intArrayOf(white(0), white(if (level >= 2) 34 else 20), white(0)),
                floatArrayOf(0.2f, 0.5f, 0.8f), Shader.TileMode.CLAMP
            )
            c.drawRect(rect, p)
        }
        // Volumen: Rand unten etwas dunkler
        p.shader = LinearGradient(0f, hf * 0.72f, 0f, hf, black(0), black(46), Shader.TileMode.CLAMP)
        c.drawRect(0f, hf * 0.72f, wf, hf, p)
        // runde Ecken (weich, antialiased)
        p.shader = null
        p.xfermode = PorterDuffXfermode(PorterDuff.Mode.DST_IN)
        p.color = Color.WHITE
        c.drawPath(Squircle.path(0f, 0f, wf, hf, r), p)
        p.xfermode = null
        c.restoreToCount(layer)

        // Lichtkante
        p.style = Paint.Style.STROKE
        val sw = 1.3f * s
        var ins = sw / 2f
        p.strokeWidth = sw
        p.shader = LinearGradient(
            0f, 0f, wf, hf,
            intArrayOf(white(235), white(46), white(160)), floatArrayOf(0f, 0.5f, 1f), Shader.TileMode.CLAMP
        )
        c.drawPath(Squircle.path(ins, ins, wf - ins, hf - ins, r - ins), p)
        // zweite, innere Kante (Glasdicke)
        ins = sw * 1.9f
        p.strokeWidth = sw * 0.8f
        p.shader = LinearGradient(0f, 0f, 0f, hf, white(80), white(0), Shader.TileMode.CLAMP)
        c.drawPath(Squircle.path(ins, ins, wf - ins, hf - ins, r - ins), p)
        // Farbsaeume wie Dispersion an der Glaskante (Quality)
        if (level >= 2) {
            ins = sw * 2.8f
            p.strokeWidth = sw * 1.3f
            p.shader = LinearGradient(
                0f, 0f, wf, hf,
                intArrayOf(Color.argb(96, 90, 215, 255), white(0), white(0), Color.argb(86, 255, 120, 175)),
                floatArrayOf(0f, 0.28f, 0.72f, 1f), Shader.TileMode.CLAMP
            )
            c.drawPath(Squircle.path(ins, ins, wf - ins, hf - ins, r - ins), p)
        }
        p.shader = null
        return bmp
    }
}

/** Kontinuierliche Ecken wie iOS (Squircle), statt Kreisbogen. */
object Squircle {
    fun path(l: Float, t: Float, r: Float, b: Float, radius: Float): Path {
        val w = r - l
        val h = b - t
        val k = 1.52866483f
        val rad = max(0f, min(radius, min(w, h) / 2f / k))
        val p = Path()
        p.moveTo(l + k * rad, t)
        p.lineTo(r - k * rad, t)
        p.cubicTo(r - 1.08849323f * rad, t, r - 0.86840689f * rad, t + 0.02065201f * rad, r - 0.63149399f * rad, t + 0.07491100f * rad)
        p.cubicTo(r - 0.37282392f * rad, t + 0.16749401f * rad, r - 0.16749401f * rad, t + 0.37282392f * rad, r - 0.07491100f * rad, t + 0.63149399f * rad)
        p.cubicTo(r - 0.02065201f * rad, t + 0.86840689f * rad, r, t + 1.08849323f * rad, r, t + k * rad)
        p.lineTo(r, b - k * rad)
        p.cubicTo(r, b - 1.08849323f * rad, r - 0.02065201f * rad, b - 0.86840689f * rad, r - 0.07491100f * rad, b - 0.63149399f * rad)
        p.cubicTo(r - 0.16749401f * rad, b - 0.37282392f * rad, r - 0.37282392f * rad, b - 0.16749401f * rad, r - 0.63149399f * rad, b - 0.07491100f * rad)
        p.cubicTo(r - 0.86840689f * rad, b - 0.02065201f * rad, r - 1.08849323f * rad, b, r - k * rad, b)
        p.lineTo(l + k * rad, b)
        p.cubicTo(l + 1.08849323f * rad, b, l + 0.86840689f * rad, b - 0.02065201f * rad, l + 0.63149399f * rad, b - 0.07491100f * rad)
        p.cubicTo(l + 0.37282392f * rad, b - 0.16749401f * rad, l + 0.16749401f * rad, b - 0.37282392f * rad, l + 0.07491100f * rad, b - 0.63149399f * rad)
        p.cubicTo(l + 0.02065201f * rad, b - 0.86840689f * rad, l, b - 1.08849323f * rad, l, b - k * rad)
        p.lineTo(l, t + k * rad)
        p.cubicTo(l, t + 1.08849323f * rad, l + 0.02065201f * rad, t + 0.86840689f * rad, l + 0.07491100f * rad, t + 0.63149399f * rad)
        p.cubicTo(l + 0.16749401f * rad, t + 0.37282392f * rad, l + 0.37282392f * rad, t + 0.16749401f * rad, l + 0.63149399f * rad, t + 0.07491100f * rad)
        p.cubicTo(l + 0.86840689f * rad, t + 0.02065201f * rad, l + 1.08849323f * rad, t, l + k * rad, t)
        p.close()
        return p
    }
}

/**
 * Deckende/halbdurchsichtige Flaeche fuer die System-Designs und das eigene Design (4.0):
 * Verlauf, optional Glanz, Farbschimmer (HyperOS), Punktraster (Nothing) und Haarlinie.
 */
object SolidCard {
    fun render(ctx: Context, wDp: Int, hDp: Int, look: JSONObject, accent: Int): Bitmap {
        val dens = ctx.resources.displayMetrics.density
        val k = min(1f, 640f / (max(wDp, hDp) * dens))
        val s = dens * k
        val w = max(8, (wDp * s).toInt())
        val h = max(8, (hDp * s).toInt())
        val wf = w.toFloat()
        val hf = h.toFloat()
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        val c = Canvas(bmp)
        val rect = RectF(0f, 0f, wf, hf)
        val r = look.optDouble("r", 24.0).toFloat() * s
        val p = Paint(Paint.ANTI_ALIAS_FLAG)
        val bg = LindyWidgets.colorOr(look.optString("bg", ""), Color.argb(230, 28, 28, 30))
        val bg2 = LindyWidgets.colorOr(look.optString("bg2", ""), bg)
        val layer = c.saveLayer(rect, null)
        p.shader = LinearGradient(0f, 0f, 0f, hf, bg, bg2, Shader.TileMode.CLAMP)
        c.drawRect(rect, p)
        val glow = look.optInt("glow", 0)
        if (glow > 0) {
            // weicher Farbkern von unten (HyperOS: Glas, das von innen leuchtet)
            p.shader = RadialGradient(
                wf * 0.5f, hf * 1.05f, max(wf, hf) * 0.9f,
                Color.argb(glow.coerceIn(0, 255), Color.red(accent), Color.green(accent), Color.blue(accent)),
                Color.argb(0, Color.red(accent), Color.green(accent), Color.blue(accent)), Shader.TileMode.CLAMP
            )
            c.drawRect(rect, p)
        }
        val shine = look.optInt("shine", 0)
        if (shine > 0) {
            p.shader = LinearGradient(
                0f, 0f, 0f, hf * 0.45f, Color.argb(shine.coerceIn(0, 255), 255, 255, 255), Color.argb(0, 255, 255, 255),
                Shader.TileMode.CLAMP
            )
            c.drawRect(0f, 0f, wf, hf * 0.45f, p)
        }
        p.shader = null
        if (look.optBoolean("dots", false)) {
            // Nothing: feines Punktraster
            val fg = LindyWidgets.colorOr(look.optString("fg", ""), Color.WHITE)
            p.color = Color.argb(30, Color.red(fg), Color.green(fg), Color.blue(fg))
            val step = 7f * s
            val dot = 0.85f * s
            var y = step / 2f
            while (y < hf) {
                var x = step / 2f
                while (x < wf) {
                    c.drawCircle(x, y, dot, p)
                    x += step
                }
                y += step
            }
        }
        p.xfermode = PorterDuffXfermode(PorterDuff.Mode.DST_IN)
        p.color = Color.WHITE
        c.drawPath(Squircle.path(0f, 0f, wf, hf, r), p)
        p.xfermode = null
        c.restoreToCount(layer)
        val edge = LindyWidgets.colorOr(look.optString("edge", ""), Color.TRANSPARENT)
        if (Color.alpha(edge) > 0) {
            val sw = 1f * s
            val ins = sw / 2f
            p.style = Paint.Style.STROKE
            p.strokeWidth = sw
            p.color = edge
            c.drawPath(Squircle.path(ins, ins, wf - ins, hf - ins, r - ins), p)
        }
        return bmp
    }
}

/** Grundgeruest aller LIndy-Widgets: Glas, Kopfzeile, Abmelde-Hinweis, Antippen. */
abstract class LindyBaseWidget : AppWidgetProvider() {
    protected abstract val layoutName: String
    protected abstract val defW: Int
    protected abstract val defH: Int
    protected abstract val clickAction: String
    protected abstract val requestCode: Int
    protected abstract fun fill(ctx: Context, rv: RemoteViews, d: JSONObject, wDp: Int, hDp: Int)

    /** Schriftfarbe des gewaehlten Designs (Standard: Weiss) */
    protected var fg: Int = Color.WHITE

    private fun fgA(a: Int): Int = Color.argb(a, Color.red(fg), Color.green(fg), Color.blue(fg))

    /** Alle Texte auf die Schriftfarbe des Designs (fehlende Ansichten ignoriert RemoteViews). */
    private fun recolor(ctx: Context, rv: RemoteViews) {
        val alphas = mapOf(
            "title" to 255, "stamp" to 191, "msg" to 230, "ds" to 230, "none" to 204, "tk" to 255, "tn" to 230,
            "t2" to 217, "t3" to 217, "qt" to 255, "qs" to 230, "qpt" to 255,
            "r0c" to 217, "r1c" to 217, "r2c" to 217, "r3c" to 217
        )
        for ((n, a) in alphas) {
            val id = vid(ctx, n)
            if (id != 0) rv.setTextColor(id, fgA(a))
        }
        val pill = vid(ctx, "qpb")
        if (pill != 0) rv.setInt(pill, "setColorFilter", fg)
    }

    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        for (id in appWidgetIds) appWidgetManager.updateAppWidget(id, build(context, appWidgetManager, id))
    }

    override fun onAppWidgetOptionsChanged(
        context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int, newOptions: Bundle
    ) {
        appWidgetManager.updateAppWidget(appWidgetId, build(context, appWidgetManager, appWidgetId))
    }

    private fun build(ctx: Context, mgr: AppWidgetManager, id: Int): RemoteViews {
        val d = LindyWidgets.data(ctx)
        val size = LindyWidgets.sizeDp(mgr, id, defW, defH)
        val rv = RemoteViews(ctx.packageName, LindyWidgets.res(ctx, "layout", layoutName))
        val tint = d.optDouble("tint", 0.35).toFloat()
        val look = d.optJSONObject("look")
        fg = LindyWidgets.colorOr(look?.optString("fg", ""), Color.WHITE)
        val glass = look == null || look.optBoolean("glass", true)
        val radius = look?.optDouble("r", 24.0)?.toFloat() ?: 24f
        rv.setImageViewBitmap(
            vid(ctx, "bg"),
            if (glass) {
                ClearGlass.render(
                    ctx, size.first, size.second, LindyWidgets.accent(d),
                    look?.optDouble("tint", tint.toDouble())?.toFloat() ?: tint,
                    look?.optInt("level", d.optInt("level", 2)) ?: d.optInt("level", 2),
                    !d.optBoolean("neutral", false), radius
                )
            } else {
                SolidCard.render(ctx, size.first, size.second, look, LindyWidgets.accent(d))
            }
        )
        // 4.2: Root-Glas (LindyGlassHook im Launcher) liest hier den Eckenradius; Karten-Designs: keins
        rv.setContentDescription(vid(ctx, "bg"), if (glass) "lindy-glass:$radius" else null)
        rv.setTextViewText(vid(ctx, "stamp"), LindyWidgets.stamp(d))
        if (d.optBoolean("in", false)) {
            rv.setViewVisibility(vid(ctx, "content"), View.VISIBLE)
            rv.setViewVisibility(vid(ctx, "msg"), View.GONE)
            fill(ctx, rv, d, size.first, size.second)
        } else {
            message(ctx, rv, if (d.has("in")) "Bitte in LIndy anmelden" else "Öffne LIndy einmal")
        }
        recolor(ctx, rv)
        rv.setOnClickPendingIntent(vid(ctx, "root"), LindyWidgets.open(ctx, clickAction, requestCode))
        return rv
    }

    protected fun vid(ctx: Context, n: String): Int = LindyWidgets.res(ctx, "id", n)

    /** Statt Inhalt nur einen Hinweis zeigen. */
    protected fun message(ctx: Context, rv: RemoteViews, text: String) {
        rv.setViewVisibility(vid(ctx, "content"), View.GONE)
        rv.setViewVisibility(vid(ctx, "msg"), View.VISIBLE)
        rv.setTextViewText(vid(ctx, "msg"), text)
    }

    /** Zeilen r0..r3: Stunden-Plakette (h), Zeile a, optional Zeile b. Liefert die Anzahl. */
    protected fun rows(
        ctx: Context, rv: RemoteViews, arr: JSONArray?, maxRows: Int, accent: Int, twoLine: Boolean
    ): Int {
        var shown = 0
        for (i in 0 until 4) {
            val row = vid(ctx, "r$i")
            val o = if (i < maxRows) arr?.optJSONObject(i) else null
            if (o == null) {
                rv.setViewVisibility(row, View.GONE)
                continue
            }
            shown++
            rv.setViewVisibility(row, View.VISIBLE)
            val badge = LindyWidgets.colorOr(o.optString("bc", ""), accent)
            rv.setInt(vid(ctx, "r${i}b"), "setColorFilter", badge)
            rv.setTextViewText(vid(ctx, "r${i}h"), o.optString("h"))
            rv.setTextColor(vid(ctx, "r${i}h"), LindyWidgets.onColor(badge))
            rv.setTextViewText(vid(ctx, "r${i}a"), o.optString("a"))
            rv.setTextColor(vid(ctx, "r${i}a"), if (o.optBoolean("dim", false)) fgA(175) else fg)
            if (twoLine) {
                val subId = vid(ctx, "r${i}c")
                val sub = o.optString("b", "")
                rv.setTextViewText(subId, sub)
                rv.setViewVisibility(subId, if (sub.isEmpty()) View.GONE else View.VISIBLE)
            }
        }
        return shown
    }
}

/** Naechste IndY-Stunden: die naechsten eigenen Eintraege. */
class LindyNextWidget : LindyBaseWidget() {
    override val layoutName = "lindy_w_next"
    override val defW = 250
    override val defH = 170
    override val clickAction = "tab:indy"
    override val requestCode = 41

    override fun fill(ctx: Context, rv: RemoteViews, d: JSONObject, wDp: Int, hDp: Int) {
        val maxRows = ((hDp - 52) / 42).coerceIn(1, 4)
        val n = rows(ctx, rv, d.optJSONArray("next"), maxRows, LindyWidgets.accent(d), true)
        if (n == 0) message(ctx, rv, "Keine Einträge in den nächsten Tagen")
    }
}

/** Lieblingslehrer: meiste Stunden laut Profil-Statistik. */
class LindyTeacherWidget : LindyBaseWidget() {
    override val layoutName = "lindy_w_teacher"
    override val defW = 150
    override val defH = 150
    override val clickAction = "tab:profile"
    override val requestCode = 42

    override fun fill(ctx: Context, rv: RemoteViews, d: JSONObject, wDp: Int, hDp: Int) {
        val fav = d.optJSONArray("fav")
        val top = fav?.optJSONObject(0)
        if (top == null) {
            message(ctx, rv, "Öffne dein Profil, dann wird die Statistik berechnet")
            return
        }
        val acc = LindyWidgets.accent(d)
        val total = d.optInt("favTotal", 0)
        val cnt = top.optInt("c", 0)
        rv.setTextViewText(vid(ctx, "tk"), top.optString("k"))
        val name = top.optString("n", "")
        rv.setTextViewText(vid(ctx, "tn"), name)
        rv.setViewVisibility(vid(ctx, "tn"), if (name.isEmpty()) View.GONE else View.VISIBLE)
        val pct = if (total > 0) " · ${Math.round(cnt * 100f / total)} %" else ""
        rv.setTextViewText(vid(ctx, "tc"), "$cnt Std.$pct")
        rv.setInt(vid(ctx, "tcb"), "setColorFilter", acc)
        rv.setTextColor(vid(ctx, "tc"), LindyWidgets.onColor(acc))
        // Platz 2 und 3 nur, wenn das Widget hoch genug ist
        for (i in 1..2) {
            val id = vid(ctx, "t${i + 1}")
            val o = fav?.optJSONObject(i)
            if (o != null && hDp >= 165) {
                rv.setViewVisibility(id, View.VISIBLE)
                rv.setTextViewText(id, "${i + 1}.  ${o.optString("k")} · ${o.optInt("c", 0)} Std.")
            } else {
                rv.setViewVisibility(id, View.GONE)
            }
        }
    }
}

/**
 * Schnellzugriff: naechster offener Tag zum Eintragen, dazu ein eigener Knopf fuer die
 * Pausen-Uhr im Vollbild (3.6.1: ohne Suche).
 */
class LindyQuickWidget : LindyBaseWidget() {
    override val layoutName = "lindy_w_quick"
    override val defW = 150
    override val defH = 150
    override val clickAction = "new_entry"
    override val requestCode = 43

    override fun fill(ctx: Context, rv: RemoteViews, d: JSONObject, wDp: Int, hDp: Int) {
        val q = d.optJSONObject("quick")
        val acc = LindyWidgets.accent(d)
        rv.setTextViewText(vid(ctx, "qt"), q?.optString("t", "") ?: "")
        rv.setTextViewText(vid(ctx, "qs"), q?.optString("s", "") ?: "")
        rv.setInt(vid(ctx, "qbb"), "setColorFilter", acc)
        rv.setTextColor(vid(ctx, "qb"), LindyWidgets.onColor(acc))
        // Untertitel nur, wenn das Widget hoch genug fuer beide Knopfreihen ist
        rv.setViewVisibility(vid(ctx, "qs"), if (hDp >= 170) View.VISIBLE else View.GONE)
        rv.setOnClickPendingIntent(vid(ctx, "qpause"), LindyWidgets.open(ctx, "pause_full", 47))
    }
}

/** Tagesuebersicht: heute (oder der naechste IndY-Tag), Stunde fuer Stunde. */
class LindyDayWidget : LindyBaseWidget() {
    override val layoutName = "lindy_w_day"
    override val defW = 250
    override val defH = 170
    override val clickAction = "tab:indy"
    override val requestCode = 44

    override fun fill(ctx: Context, rv: RemoteViews, d: JSONObject, wDp: Int, hDp: Int) {
        val day = d.optJSONObject("day")
        if (day == null) {
            message(ctx, rv, "Kein IndY-Tag in den nächsten 7 Tagen")
            return
        }
        rv.setTextViewText(vid(ctx, "title"), day.optString("t"))
        rv.setTextViewText(vid(ctx, "ds"), day.optString("s"))
        rv.setInt(vid(ctx, "dsd"), "setColorFilter", LindyWidgets.colorOr(day.optString("sc", ""), Color.GRAY))
        val maxRows = ((hDp - 70) / 32).coerceIn(1, 4)
        val n = rows(ctx, rv, day.optJSONArray("rows"), maxRows, LindyWidgets.accent(d), false)
        rv.setViewVisibility(vid(ctx, "none"), if (n == 0) View.VISIBLE else View.GONE)
    }
}

/**
 * Naechste Stunde laut LUntis: Fach, Raum und ein Countdown, der im Widget selbst weiterlaeuft.
 * An jeder Stundengrenze stellt ein Wecker das Widget auf die naechste Stunde um.
 */
class LindyLessonWidget : LindyBaseWidget() {
    override val layoutName = "lindy_w_lesson"
    override val defW = 150
    override val defH = 150
    override val clickAction = "tab:untis"
    override val requestCode = 45 // eigener Code: mit 44 (Tagesuebersicht) oeffneten beide denselben Tab

    override fun fill(ctx: Context, rv: RemoteViews, d: JSONObject, wDp: Int, hDp: Int) {
        val arr = d.optJSONArray("lessons")
        val now = System.currentTimeMillis()
        var cur: JSONObject? = null
        var next: JSONObject? = null
        var boundary = Long.MAX_VALUE // naechste Grenze (Beginn oder Ende) fuer den Wecker
        if (arr != null) {
            for (i in 0 until arr.length()) {
                val o = arr.optJSONObject(i) ?: continue
                val s = o.optLong("s", 0)
                val e = o.optLong("e", 0)
                if (s <= now && now < e && cur == null) cur = o
                if (s > now && next == null) next = o
                if (s > now) boundary = min(boundary, s)
                if (e > now) boundary = min(boundary, e)
            }
        }
        if (boundary != Long.MAX_VALUE) LindyNative.scheduleLessonWidget(ctx, boundary)
        val show = cur ?: next
        if (show == null) {
            message(ctx, rv, if (arr == null) "LUntis in LIndy verbinden" else "Keine Stunden in den nächsten Tagen")
            return
        }
        val isNow = cur != null
        val target = if (isNow) show.optLong("e") else show.optLong("s")
        rv.setTextViewText(vid(ctx, "title"), if (isNow) "Jetzt" else "Nächste Stunde · ${day(target, now)}")
        rv.setTextViewText(vid(ctx, "tk"), show.optString("n"))
        val room = show.optString("r", "")
        rv.setTextViewText(vid(ctx, "tn"), room)
        rv.setViewVisibility(vid(ctx, "tn"), if (room.isEmpty()) View.GONE else View.VISIBLE)

        val acc = LindyWidgets.accent(d)
        val fg = LindyWidgets.onColor(acc)
        rv.setInt(vid(ctx, "tcb"), "setColorFilter", acc)
        // Countdown antippen: Pausen-Uhr im Vollbild
        rv.setOnClickPendingIntent(vid(ctx, "tcb"), LindyWidgets.open(ctx, "pause_full", 48))
        if (sameDay(target, now)) {
            // Countdown zaehlt ohne weitere Updates selbst herunter
            val tch = vid(ctx, "tch")
            rv.setViewVisibility(vid(ctx, "tc"), View.GONE)
            rv.setViewVisibility(tch, View.VISIBLE)
            rv.setChronometer(tch, android.os.SystemClock.elapsedRealtime() + (target - now), if (isNow) "noch %s" else "in %s", true)
            if (android.os.Build.VERSION.SDK_INT >= 24) rv.setChronometerCountDown(tch, true)
            rv.setTextColor(tch, fg)
        } else {
            rv.setViewVisibility(vid(ctx, "tch"), View.GONE)
            rv.setViewVisibility(vid(ctx, "tc"), View.VISIBLE)
            rv.setTextViewText(vid(ctx, "tc"), "ab " + SimpleDateFormat("HH:mm", Locale.GERMANY).format(Date(target)))
            rv.setTextColor(vid(ctx, "tc"), fg)
        }
        val after = if (isNow) next else null
        rv.setTextViewText(vid(ctx, "t2"), if (after != null) "Danach: ${after.optString("n")}" else "")
        rv.setViewVisibility(vid(ctx, "t2"), if (after != null && hDp >= 130) View.VISIBLE else View.GONE)
    }

    private fun sameDay(a: Long, b: Long): Boolean {
        val x = Calendar.getInstance().apply { timeInMillis = a }
        val y = Calendar.getInstance().apply { timeInMillis = b }
        return x.get(Calendar.YEAR) == y.get(Calendar.YEAR) && x.get(Calendar.DAY_OF_YEAR) == y.get(Calendar.DAY_OF_YEAR)
    }

    /** "Morgen" oder "Mo 7.12." */
    private fun day(t: Long, now: Long): String {
        val tomorrow = Calendar.getInstance().apply { timeInMillis = now; add(Calendar.DAY_OF_YEAR, 1) }
        if (sameDay(t, tomorrow.timeInMillis)) return "Morgen"
        return SimpleDateFormat("EE d.M.", Locale.GERMANY).format(Date(t))
    }
}
