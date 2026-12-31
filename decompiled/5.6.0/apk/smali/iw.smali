.class public final Liw;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lh00;


# instance fields
.field public final a:Lm40;

.field public b:Lg00;

.field public c:Lpv0;

.field public d:Lsq0;

.field public final e:Landroid/os/Handler;

.field public final f:Ls5;

.field public g:I

.field public final h:Lhw;

.field public i:Lgw;


# direct methods
.method public constructor <init>(Lm40;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Liw;->a:Lm40;

    .line 5
    .line 6
    new-instance p1, Landroid/os/Handler;

    .line 7
    .line 8
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Liw;->e:Landroid/os/Handler;

    .line 16
    .line 17
    new-instance p1, Ls5;

    .line 18
    .line 19
    const/16 v0, 0xd

    .line 20
    .line 21
    invoke-direct {p1, v0, p0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iput-object p1, p0, Liw;->f:Ls5;

    .line 25
    .line 26
    const/4 p1, -0x1

    .line 27
    iput p1, p0, Liw;->g:I

    .line 28
    .line 29
    new-instance p1, Lhw;

    .line 30
    .line 31
    const/4 v0, 0x0

    .line 32
    invoke-direct {p1, v0, p0}, Lhw;-><init>(ILjava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    iput-object p1, p0, Liw;->h:Lhw;

    .line 36
    .line 37
    return-void
.end method


# virtual methods
.method public final a(Lg00;)V
    .locals 0

    .line 1
    iput-object p1, p0, Liw;->b:Lg00;

    .line 2
    .line 3
    return-void
.end method

.method public final b()V
    .locals 3

    .line 1
    iget-object v0, p0, Liw;->d:Lsq0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Liw;->c()Landroid/view/Display;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v0, v1}, Lsq0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    :cond_0
    invoke-virtual {p0}, Liw;->d()Lpv0;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    iget-object v1, p0, Liw;->c:Lpv0;

    .line 25
    .line 26
    if-eq v0, v1, :cond_1

    .line 27
    .line 28
    iput-object v0, p0, Liw;->c:Lpv0;

    .line 29
    .line 30
    new-instance v1, Lfw;

    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    invoke-direct {v1, p0, v0, v2}, Lfw;-><init>(Liw;Lpv0;I)V

    .line 34
    .line 35
    .line 36
    iget-object p0, p0, Liw;->e:Landroid/os/Handler;

    .line 37
    .line 38
    invoke-virtual {p0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 39
    .line 40
    .line 41
    :cond_1
    return-void
.end method

.method public final c()Landroid/view/Display;
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1e

    .line 4
    .line 5
    iget-object p0, p0, Liw;->a:Lm40;

    .line 6
    .line 7
    if-lt v0, v1, :cond_0

    .line 8
    .line 9
    invoke-static {p0}, Ln1;->j(Lm40;)Landroid/view/Display;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_0
    const-string v0, "window"

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    check-cast p0, Landroid/view/WindowManager;

    .line 26
    .line 27
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    return-object p0
.end method

.method public final d()Lpv0;
    .locals 1

    .line 1
    invoke-virtual {p0}, Liw;->c()Landroid/view/Display;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Landroid/view/Display;->getRotation()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-eqz p0, :cond_3

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    if-eq p0, v0, :cond_2

    .line 13
    .line 14
    const/4 v0, 0x2

    .line 15
    if-eq p0, v0, :cond_1

    .line 16
    .line 17
    const/4 v0, 0x3

    .line 18
    if-eq p0, v0, :cond_0

    .line 19
    .line 20
    sget-object p0, Lpv0;->PORTRAIT_UP:Lpv0;

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_0
    sget-object p0, Lpv0;->LANDSCAPE_RIGHT:Lpv0;

    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_1
    sget-object p0, Lpv0;->PORTRAIT_DOWN:Lpv0;

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_2
    sget-object p0, Lpv0;->LANDSCAPE_LEFT:Lpv0;

    .line 30
    .line 31
    return-object p0

    .line 32
    :cond_3
    sget-object p0, Lpv0;->PORTRAIT_UP:Lpv0;

    .line 33
    .line 34
    return-object p0
.end method

.method public final e()V
    .locals 2

    .line 1
    iget-object v0, p0, Liw;->i:Lgw;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/view/OrientationEventListener;->disable()V

    .line 6
    .line 7
    .line 8
    :cond_0
    iget-object v0, p0, Liw;->a:Lm40;

    .line 9
    .line 10
    const-string v1, "display"

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    check-cast v0, Landroid/hardware/display/DisplayManager;

    .line 20
    .line 21
    iget-object v1, p0, Liw;->h:Lhw;

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 24
    .line 25
    .line 26
    iget-object v0, p0, Liw;->e:Landroid/os/Handler;

    .line 27
    .line 28
    iget-object v1, p0, Liw;->f:Ls5;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 31
    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Liw;->d:Lsq0;

    .line 35
    .line 36
    return-void
.end method

.method public final onCancel()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Liw;->b:Lg00;

    .line 3
    .line 4
    return-void
.end method
