package at.noah.mindy_glass;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import defpackage.hf2;
import defpackage.uo;
import defpackage.yh0;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyBriefReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        context.getClass();
        intent.getClass();
        try {
            if (yh0.a(intent.getAction(), "at.noah.mindy_glass.LESSONW")) {
                hf2.e(context);
                return;
            }
            if (yh0.a(intent.getAction(), "at.noah.mindy_glass.PAUSE")) {
                uo.K(context);
                return;
            }
            try {
                if (yh0.a(intent.getAction(), "at.noah.mindy_glass.BRIEF")) {
                    uo.w(context, false);
                }
            } catch (Exception unused) {
            }
            uo.E(context);
            uo.K(context);
        } catch (Exception unused2) {
        }
    }
}
