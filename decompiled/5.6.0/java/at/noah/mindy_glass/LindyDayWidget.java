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
public final class LindyDayWidget extends dm0 {
    public final String b = "lindy_w_day";
    public final int c = 250;
    public final int d = 170;
    public final String e = "tab:indy";
    public final int f = 44;

    @Override // defpackage.dm0
    public final void b(Context context, RemoteViews remoteViews, JSONObject jSONObject, int i) {
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("day");
        if (jSONObjectOptJSONObject == null) {
            dm0.h(context, remoteViews, "Kein IndY-Tag in den nächsten 7 Tagen");
            return;
        }
        remoteViews.setTextViewText(dm0.j(context, "title"), jSONObjectOptJSONObject.optString("t"));
        remoteViews.setTextViewText(dm0.j(context, "ds"), jSONObjectOptJSONObject.optString("s"));
        int iJ = dm0.j(context, "dsd");
        String strOptString = jSONObjectOptJSONObject.optString("sc", "");
        int color = -7829368;
        if (strOptString != null) {
            try {
                if (strOptString.length() != 0) {
                    color = Color.parseColor(strOptString);
                }
            } catch (IllegalArgumentException unused) {
            }
        }
        remoteViews.setInt(iJ, "setColorFilter", color);
        int iA = rg2.a((i - 70) / 32, 1, 4);
        JSONArray jSONArrayOptJSONArray = jSONObjectOptJSONObject.optJSONArray("rows");
        String strOptString2 = jSONObject.optString("accent", "");
        int color2 = Color.parseColor("#FFFFB300");
        if (strOptString2 != null) {
            try {
                if (strOptString2.length() != 0) {
                    color2 = Color.parseColor(strOptString2);
                }
            } catch (IllegalArgumentException unused2) {
            }
        }
        remoteViews.setViewVisibility(dm0.j(context, "none"), i(context, remoteViews, jSONArrayOptJSONArray, iA, color2, false) == 0 ? 0 : 8);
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
