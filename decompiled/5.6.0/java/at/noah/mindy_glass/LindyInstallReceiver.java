package at.noah.mindy_glass;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import defpackage.uo;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyInstallReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        context.getClass();
        intent.getClass();
        int intExtra = intent.getIntExtra("android.content.pm.extra.STATUS", 1);
        if (intExtra == -1) {
            Intent intent2 = (Intent) intent.getParcelableExtra("android.intent.extra.INTENT");
            if (intent2 == null) {
                return;
            }
            intent2.addFlags(268435456);
            context.startActivity(intent2);
            return;
        }
        if (intExtra != 0) {
            String stringExtra = intent.getStringExtra("android.content.pm.extra.STATUS_MESSAGE");
            if (stringExtra == null) {
                stringExtra = "Installation fehlgeschlagen";
            }
            String str = stringExtra;
            context.getSharedPreferences("lindy_bg", 0).edit().putString("installError", str).apply();
            uo.s(context, "lindy_remind", 9100, "Update nicht installiert", str, "tab:profile");
        }
    }
}
