package at.noah.mindy_glass;

import android.appwidget.AppWidgetHostView;
import de.robv.android.xposed.IXposedHookLoadPackage;
import de.robv.android.xposed.XposedBridge;
import de.robv.android.xposed.callbacks.XC_LoadPackage;
import defpackage.im0;
import defpackage.jm0;
import defpackage.yh0;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyGlassHook implements IXposedHookLoadPackage {
    private static final float BLUR_DP = 30.0f;
    public static final im0 Companion = new im0();
    private static final String PREFIX = "lindy-glass:";

    public void handleLoadPackage(XC_LoadPackage.LoadPackageParam loadPackageParam) {
        loadPackageParam.getClass();
        if (yh0.a(loadPackageParam.packageName, "android") || !loadPackageParam.isFirstApplication) {
            return;
        }
        jm0 jm0Var = new jm0();
        try {
            XposedBridge.hookAllMethods(AppWidgetHostView.class, "updateAppWidget", jm0Var);
            XposedBridge.hookAllMethods(AppWidgetHostView.class, "applyContent", jm0Var);
        } catch (Throwable th) {
            XposedBridge.log("LIndy-Glas: " + th);
        }
    }
}
