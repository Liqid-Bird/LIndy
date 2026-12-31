package at.noah.mindy_glass;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.SystemClock;
import android.widget.RemoteViews;
import defpackage.dm0;
import defpackage.gp;
import defpackage.hf2;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import org.json.JSONArray;
import org.json.JSONObject;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyLessonWidget extends dm0 {
    public final String b = "lindy_w_lesson";
    public final int c = 150;
    public final int d = 150;
    public final String e = "tab:untis";
    public final int f = 45;

    public static boolean k(long j, long j2) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        Calendar calendar2 = Calendar.getInstance();
        calendar2.setTimeInMillis(j2);
        return calendar.get(1) == calendar2.get(1) && calendar.get(6) == calendar2.get(6);
    }

    @Override // defpackage.dm0
    public final void b(Context context, RemoteViews remoteViews, JSONObject jSONObject, int i) {
        long j;
        long j2;
        JSONObject jSONObject2;
        JSONObject jSONObject3;
        String str;
        String strConcat;
        int i2;
        AlarmManager alarmManager;
        JSONArray jSONArray;
        long jMin;
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("lessons");
        long jCurrentTimeMillis = System.currentTimeMillis();
        if (jSONArrayOptJSONArray != null) {
            int length = jSONArrayOptJSONArray.length();
            long jMin2 = Long.MAX_VALUE;
            int i3 = 0;
            jSONObject2 = null;
            jSONObject3 = null;
            j = Long.MAX_VALUE;
            while (i3 < length) {
                JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i3);
                if (jSONObjectOptJSONObject == null) {
                    jSONArray = jSONArrayOptJSONArray;
                } else {
                    long j3 = jMin2;
                    JSONArray jSONArray2 = jSONArrayOptJSONArray;
                    long jOptLong = jSONObjectOptJSONObject.optLong("s", 0L);
                    long jOptLong2 = jSONObjectOptJSONObject.optLong("e", 0L);
                    if (jOptLong <= jCurrentTimeMillis && jCurrentTimeMillis < jOptLong2 && jSONObject2 == null) {
                        jSONObject2 = jSONObjectOptJSONObject;
                    }
                    if (jOptLong > jCurrentTimeMillis && jSONObject3 == null) {
                        jSONObject3 = jSONObjectOptJSONObject;
                    }
                    if (jOptLong > jCurrentTimeMillis) {
                        jSONArray = jSONArray2;
                        jMin = Math.min(j3, jOptLong);
                    } else {
                        jSONArray = jSONArray2;
                        jMin = j3;
                    }
                    jMin2 = jOptLong2 > jCurrentTimeMillis ? Math.min(jMin, jOptLong2) : jMin;
                }
                i3++;
                jSONArrayOptJSONArray = jSONArray;
            }
            j2 = jMin2;
        } else {
            j = Long.MAX_VALUE;
            j2 = Long.MAX_VALUE;
            jSONObject2 = null;
            jSONObject3 = null;
        }
        JSONArray jSONArray3 = jSONArrayOptJSONArray;
        if (j2 != j && (alarmManager = (AlarmManager) context.getSystemService(AlarmManager.class)) != null) {
            Intent action = new Intent(context, (Class<?>) LindyBriefReceiver.class).setAction("at.noah.mindy_glass.LESSONW");
            action.getClass();
            PendingIntent broadcast = PendingIntent.getBroadcast(context, 4003, action, 201326592);
            long j4 = j2 + 500;
            if (Build.VERSION.SDK_INT < 31 || alarmManager.canScheduleExactAlarms()) {
                alarmManager.setExactAndAllowWhileIdle(1, j4, broadcast);
            } else {
                alarmManager.setAndAllowWhileIdle(1, j4, broadcast);
            }
        }
        JSONObject jSONObject4 = jSONObject2 == null ? jSONObject3 : jSONObject2;
        if (jSONObject4 == null) {
            dm0.h(context, remoteViews, jSONArray3 == null ? "LUntis in LIndy verbinden" : "Keine Stunden in den nächsten Tagen");
            return;
        }
        boolean z = jSONObject2 != null;
        long jOptLong3 = z ? jSONObject4.optLong("e") : jSONObject4.optLong("s");
        int iJ = dm0.j(context, "title");
        if (z) {
            strConcat = "Jetzt";
        } else {
            Calendar calendar = Calendar.getInstance();
            calendar.setTimeInMillis(jCurrentTimeMillis);
            calendar.add(6, 1);
            if (k(jOptLong3, calendar.getTimeInMillis())) {
                str = "Morgen";
            } else {
                str = new SimpleDateFormat("EE d.M.", Locale.GERMANY).format(new Date(jOptLong3));
                str.getClass();
            }
            strConcat = "Nächste Stunde · ".concat(str);
        }
        remoteViews.setTextViewText(iJ, strConcat);
        remoteViews.setTextViewText(dm0.j(context, "tk"), jSONObject4.optString("n"));
        String strOptString = jSONObject4.optString("r", "");
        remoteViews.setTextViewText(dm0.j(context, "tn"), strOptString);
        int iJ2 = dm0.j(context, "tn");
        strOptString.getClass();
        remoteViews.setViewVisibility(iJ2, strOptString.length() == 0 ? 8 : 0);
        int iA = hf2.a(jSONObject);
        int iC = hf2.c(iA);
        remoteViews.setInt(dm0.j(context, "tcb"), "setColorFilter", iA);
        remoteViews.setOnClickPendingIntent(dm0.j(context, "tcb"), hf2.d(context, 48));
        if (k(jOptLong3, jCurrentTimeMillis)) {
            int iJ3 = dm0.j(context, "tch");
            remoteViews.setViewVisibility(dm0.j(context, "tc"), 8);
            remoteViews.setViewVisibility(iJ3, 0);
            remoteViews.setChronometer(iJ3, (jOptLong3 - jCurrentTimeMillis) + SystemClock.elapsedRealtime(), z ? "noch %s" : "in %s", true);
            remoteViews.setChronometerCountDown(iJ3, true);
            remoteViews.setTextColor(iJ3, iC);
            i2 = 0;
        } else {
            remoteViews.setViewVisibility(dm0.j(context, "tch"), 8);
            i2 = 0;
            remoteViews.setViewVisibility(dm0.j(context, "tc"), 0);
            remoteViews.setTextViewText(dm0.j(context, "tc"), "ab " + new SimpleDateFormat("HH:mm", Locale.GERMANY).format(new Date(jOptLong3)));
            remoteViews.setTextColor(dm0.j(context, "tc"), iC);
        }
        JSONObject jSONObject5 = z ? jSONObject3 : null;
        remoteViews.setTextViewText(dm0.j(context, "t2"), jSONObject5 != null ? gp.j("Danach: ", jSONObject5.optString("n")) : "");
        remoteViews.setViewVisibility(dm0.j(context, "t2"), (jSONObject5 == null || i < 130) ? 8 : i2);
    }

    @Override // defpackage.dm0
    public final String c() {
        return this.e;
    }

    @Override // defpackage.dm0
    public final int d() {
        return this.d;
    }

    @Override // defpackage.dm0
    public final int e() {
        return this.c;
    }

    @Override // defpackage.dm0
    public final String f() {
        return this.b;
    }

    @Override // defpackage.dm0
    public final int g() {
        return this.f;
    }
}
