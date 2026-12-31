package at.noah.mindy_glass;

import android.content.Context;
import android.graphics.Color;
import android.widget.RemoteViews;
import defpackage.dm0;
import defpackage.rg2;
import org.json.JSONArray;
import org.json.JSONObject;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyNextWidget extends dm0 {
    public final String b = "lindy_w_next";
    public final int c = 250;
    public final int d = 170;
    public final String e = "tab:indy";
    public final int f = 41;

    @Override // defpackage.dm0
    public final void b(Context context, RemoteViews remoteViews, JSONObject jSONObject, int i) {
        int iA = rg2.a((i - 52) / 42, 1, 4);
        JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("next");
        String strOptString = jSONObject.optString("accent", "");
        int color = Color.parseColor("#FFFFB300");
        if (strOptString != null) {
            try {
                if (strOptString.length() != 0) {
                    color = Color.parseColor(strOptString);
                }
            } catch (IllegalArgumentException unused) {
            }
        }
        if (i(context, remoteViews, jSONArrayOptJSONArray, iA, color, true) == 0) {
            dm0.h(context, remoteViews, "Keine Einträge in den nächsten Tagen");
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
