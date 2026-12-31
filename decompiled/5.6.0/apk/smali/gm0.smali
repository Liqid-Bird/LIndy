.class public final synthetic Lgm0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lat/noah/mindy_glass/LindyBgJob;

.field public final synthetic X:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lat/noah/mindy_glass/LindyBgJob;Landroid/app/job/JobParameters;I)V
    .locals 0

    .line 1
    iput p3, p0, Lgm0;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lgm0;->W:Lat/noah/mindy_glass/LindyBgJob;

    .line 4
    .line 5
    iput-object p2, p0, Lgm0;->X:Landroid/app/job/JobParameters;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Lgm0;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lgm0;->X:Landroid/app/job/JobParameters;

    .line 4
    .line 5
    iget-object p0, p0, Lgm0;->W:Lat/noah/mindy_glass/LindyBgJob;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    sget v0, Lat/noah/mindy_glass/LindyBgJob;->V:I

    .line 11
    .line 12
    sget-object v0, Lvm0;->a:Landroid/os/Handler;

    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    new-instance v2, Ld1;

    .line 22
    .line 23
    const/16 v3, 0x16

    .line 24
    .line 25
    invoke-direct {v2, v3, p0, v1}, Ld1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    const/4 p0, 0x0

    .line 29
    invoke-static {v0, p0, v2}, Lvm0;->a(Landroid/content/Context;ZLj90;)V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :pswitch_0
    sget v0, Lat/noah/mindy_glass/LindyBgJob;->V:I

    .line 34
    .line 35
    sget-object v0, Lfm0;->a:Lfm0;

    .line 36
    .line 37
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0, v2}, Lfm0;->i(Landroid/content/Context;)V

    .line 45
    .line 46
    .line 47
    new-instance v0, Landroid/os/Handler;

    .line 48
    .line 49
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 54
    .line 55
    .line 56
    new-instance v2, Lgm0;

    .line 57
    .line 58
    const/4 v3, 0x1

    .line 59
    invoke-direct {v2, p0, v1, v3}, Lgm0;-><init>(Lat/noah/mindy_glass/LindyBgJob;Landroid/app/job/JobParameters;I)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    nop

    .line 67
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
