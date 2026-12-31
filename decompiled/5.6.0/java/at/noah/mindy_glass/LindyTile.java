package at.noah.mindy_glass;

import android.app.PendingIntent;
import android.content.Intent;
import android.os.Build;
import android.service.quicksettings.TileService;
import defpackage.s5;
import java.text.SimpleDateFormat;
import java.util.Date;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyTile extends TileService {
    public static final /* synthetic */ int V = 0;

    public static final String b(LindyTile lindyTile, long j, String str) {
        return new SimpleDateFormat(str, lindyTile.getResources().getConfiguration().getLocales().get(0)).format(new Date(j));
    }

    public final void a() {
        if (Build.VERSION.SDK_INT < 34) {
            startActivityAndCollapse(new Intent(this, (Class<?>) MainActivity.class).setAction("at.lindy.WIDGET_ACTION").putExtra("lindy_action", "tab:untis").addFlags(872415232));
            return;
        }
        Intent intent = new Intent(this, (Class<?>) MainActivity.class);
        intent.setAction("at.lindy.WIDGET_ACTION");
        intent.putExtra("lindy_action", "tab:untis");
        intent.setFlags(872415232);
        PendingIntent activity = PendingIntent.getActivity(this, 49, intent, 201326592);
        activity.getClass();
        startActivityAndCollapse(activity);
    }

    @Override // android.service.quicksettings.TileService
    public final void onClick() {
        if (isLocked()) {
            unlockAndRun(new s5(22, this));
        } else {
            a();
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:79:0x0189  */
    @Override // android.service.quicksettings.TileService
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    public final void onStartListening() {
        /*
            Method dump skipped, instructions count: 448
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: at.noah.mindy_glass.LindyTile.onStartListening():void");
    }
}
