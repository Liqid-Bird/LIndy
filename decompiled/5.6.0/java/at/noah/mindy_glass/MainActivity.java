package at.noah.mindy_glass;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import defpackage.cf1;
import defpackage.m40;
import defpackage.tg;
import defpackage.um0;
import defpackage.ux;
import defpackage.wm0;
import defpackage.y1;
import defpackage.yh0;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class MainActivity extends m40 {
    public static final /* synthetic */ int c0 = 0;
    public String a0;
    public final cf1 b0 = new cf1(new y1(14, this));

    public final void o(Intent intent) {
        if (intent == null) {
            return;
        }
        Uri data = intent.getData();
        if ((yh0.a(intent.getAction(), "android.intent.action.VIEW") || yh0.a(intent.getAction(), "android.nfc.action.NDEF_DISCOVERED")) && data != null && (yh0.a(data.getScheme(), "lindy") || (yh0.a(data.getScheme(), "https") && yh0.a(data.getHost(), "liquid-bird.github.io")))) {
            this.a0 = "link:" + data;
            intent.setData(null);
            return;
        }
        String stringExtra = intent.getStringExtra("lindy_action");
        if (stringExtra == null) {
            return;
        }
        this.a0 = stringExtra;
        intent.removeExtra("lindy_action");
    }

    @Override // defpackage.m40, android.app.Activity
    public final void onCreate(Bundle bundle) {
        o(getIntent());
        super.onCreate(bundle);
    }

    @Override // defpackage.m40, android.app.Activity
    public final void onDestroy() {
        ((wm0) this.b0.getValue()).onCancel();
        ux uxVar = um0.g;
        if (uxVar != null) {
            um0.i.removeCallbacks(uxVar);
        }
        um0.g = null;
        if (um0.e == this) {
            um0.i.removeCallbacks(um0.f);
            um0.b = null;
            um0.e = null;
            Context applicationContext = getApplicationContext();
            applicationContext.getClass();
            um0.a(applicationContext);
        }
        super.onDestroy();
    }

    @Override // defpackage.m40, android.app.Activity
    public final void onNewIntent(Intent intent) {
        intent.getClass();
        o(intent);
        super.onNewIntent(intent);
        setIntent(intent);
    }

    @Override // defpackage.m40, android.app.Activity
    public final void onResume() {
        super.onResume();
        if (um0.e == null || um0.b != null) {
            return;
        }
        Handler handler = um0.i;
        tg tgVar = um0.f;
        handler.removeCallbacks(tgVar);
        handler.postDelayed(tgVar, 6000L);
    }
}
