package at.noah.mindy_glass;

import android.content.Context;
import android.widget.RemoteViews;
import defpackage.dm0;
import defpackage.hf2;
import org.json.JSONObject;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyQuickWidget extends dm0 {
    public final String b = "lindy_w_quick";
    public final int c = 150;
    public final int d = 150;
    public final String e = "new_entry";
    public final int f = 43;

    @Override // defpackage.dm0
    public final void b(Context context, RemoteViews remoteViews, JSONObject jSONObject, int i) {
        String strOptString;
        String strOptString2;
        JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("quick");
        int iA = hf2.a(jSONObject);
        int iJ = dm0.j(context, "qt");
        String str = "";
        if (jSONObjectOptJSONObject == null || (strOptString = jSONObjectOptJSONObject.optString("t", "")) == null) {
            strOptString = "";
        }
        remoteViews.setTextViewText(iJ, strOptString);
        int iJ2 = dm0.j(context, "qs");
        if (jSONObjectOptJSONObject != null && (strOptString2 = jSONObjectOptJSONObject.optString("s", "")) != null) {
            str = strOptString2;
        }
        remoteViews.setTextViewText(iJ2, str);
        remoteViews.setInt(dm0.j(context, "qbb"), "setColorFilter", iA);
        remoteViews.setTextColor(dm0.j(context, "qb"), hf2.c(iA));
        remoteViews.setViewVisibility(dm0.j(context, "qs"), i >= 170 ? 0 : 8);
        remoteViews.setOnClickPendingIntent(dm0.j(context, "qpause"), hf2.d(context, 47));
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
