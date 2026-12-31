package at.noah.mindy_glass;

import android.app.job.JobParameters;
import android.app.job.JobService;
import defpackage.gm0;
import defpackage.vm0;

/* compiled from: r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf */
/* loaded from: classes.dex */
public final class LindyBgJob extends JobService {
    public static final /* synthetic */ int V = 0;

    @Override // android.app.job.JobService
    public final boolean onStartJob(JobParameters jobParameters) {
        new Thread(new gm0(this, jobParameters, 0)).start();
        return true;
    }

    @Override // android.app.job.JobService
    public final boolean onStopJob(JobParameters jobParameters) {
        vm0.b();
        return true;
    }
}
