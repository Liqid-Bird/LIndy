package at.noah.mindy_glass;

import android.content.Context;
import android.widget.RemoteViews;
import defpackage.dm0;
import defpackage.gp;
import defpackage.hf2;
import org.json.JSONArray;
import org.json.JSONObject;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyTeacherWidget extends dm0 {
    public final String b = "lindy_w_teacher";
    public final int c = 150;
    public final int d = 150;
    public final String e = "tab:profile";
    public final int f = 42;

    @Override // defpackage.dm0
    public final void b(Context context, RemoteViews remoteViews, JSONObject jSONObject, int i) {
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("fav");
        JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.optJSONObject(0) : null;
        if (jSONObjectOptJSONObject == null) {
            dm0.h(context, remoteViews, "Öffne dein Profil, dann wird die Statistik berechnet");
            return;
        }
        int iA = hf2.a(jSONObject);
        int iOptInt = jSONObject.optInt("favTotal", 0);
        int iOptInt2 = jSONObjectOptJSONObject.optInt("c", 0);
        remoteViews.setTextViewText(dm0.j(context, "tk"), jSONObjectOptJSONObject.optString("k"));
        String strOptString = jSONObjectOptJSONObject.optString("n", "");
        remoteViews.setTextViewText(dm0.j(context, "tn"), strOptString);
        int iJ = dm0.j(context, "tn");
        strOptString.getClass();
        remoteViews.setViewVisibility(iJ, strOptString.length() == 0 ? 8 : 0);
        String strK = iOptInt > 0 ? gp.k(" · ", " %", Math.round((iOptInt2 * 100.0f) / iOptInt)) : "";
        remoteViews.setTextViewText(dm0.j(context, "tc"), iOptInt2 + " Std." + strK);
        remoteViews.setInt(dm0.j(context, "tcb"), "setColorFilter", iA);
        remoteViews.setTextColor(dm0.j(context, "tc"), hf2.c(iA));
        int i2 = 1;
        while (i2 < 3) {
            int i3 = i2 + 1;
            int iJ2 = dm0.j(context, "t" + i3);
            JSONObject jSONObjectOptJSONObject2 = jSONArrayOptJSONArray != null ? jSONArrayOptJSONArray.optJSONObject(i2) : null;
            if (jSONObjectOptJSONObject2 == null || i < 165) {
                remoteViews.setViewVisibility(iJ2, 8);
            } else {
                remoteViews.setViewVisibility(iJ2, 0);
                remoteViews.setTextViewText(iJ2, i3 + ".  " + jSONObjectOptJSONObject2.optString("k") + " · " + jSONObjectOptJSONObject2.optInt("c", 0) + " Std.");
            }
            i2 = i3;
        }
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
