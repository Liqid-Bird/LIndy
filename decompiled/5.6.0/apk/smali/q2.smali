.class public final Lq2;
.super Landroid/hardware/camera2/CameraCaptureSession$StateCallback;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lk2;

.field public final b:Lzd;

.field public final c:Lyc;

.field public final d:Lao;

.field public final e:Landroid/os/Handler;

.field public final f:Lm5;

.field public final g:Lm5;


# direct methods
.method public constructor <init>(Lk2;Lzd;Li61;Lyc;Lao;Landroid/os/Handler;)V
    .locals 0

    .line 1
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lq2;->a:Lk2;

    .line 11
    .line 12
    iput-object p2, p0, Lq2;->b:Lzd;

    .line 13
    .line 14
    iput-object p4, p0, Lq2;->c:Lyc;

    .line 15
    .line 16
    iput-object p5, p0, Lq2;->d:Lao;

    .line 17
    .line 18
    iput-object p6, p0, Lq2;->e:Landroid/os/Handler;

    .line 19
    .line 20
    invoke-static {p3}, Lmv1;->c(Ljava/lang/Object;)Lm5;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    iput-object p1, p0, Lq2;->f:Lm5;

    .line 25
    .line 26
    const/4 p1, 0x0

    .line 27
    invoke-static {p1}, Lmv1;->c(Ljava/lang/Object;)Lm5;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iput-object p1, p0, Lq2;->g:Lm5;

    .line 32
    .line 33
    return-void
.end method


# virtual methods
.method public final a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;
    .locals 3

    .line 1
    iget-object v0, p0, Lq2;->g:Lm5;

    .line 2
    .line 3
    iget-object v0, v0, Lm5;->a:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lae;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    return-object v0

    .line 10
    :cond_0
    iget-object v0, p0, Lq2;->e:Landroid/os/Handler;

    .line 11
    .line 12
    instance-of v1, p1, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    .line 13
    .line 14
    iget-object v2, p0, Lq2;->a:Lk2;

    .line 15
    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    new-instance v1, Lj2;

    .line 19
    .line 20
    check-cast p1, Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;

    .line 21
    .line 22
    invoke-direct {v1, v2, p1, p2, v0}, Lj2;-><init>(Lk2;Landroid/hardware/camera2/CameraConstrainedHighSpeedCaptureSession;Lyc;Landroid/os/Handler;)V

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    new-instance v1, Li2;

    .line 27
    .line 28
    invoke-direct {v1, v2, p1, p2, v0}, Li2;-><init>(Lk2;Landroid/hardware/camera2/CameraCaptureSession;Lyc;Landroid/os/Handler;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object p1, p0, Lq2;->g:Lm5;

    .line 32
    .line 33
    const/4 p2, 0x0

    .line 34
    invoke-virtual {p1, p2, v1}, Lm5;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    if-eqz p1, :cond_2

    .line 39
    .line 40
    return-object v1

    .line 41
    :cond_2
    iget-object p0, p0, Lq2;->g:Lm5;

    .line 42
    .line 43
    iget-object p0, p0, Lm5;->a:Ljava/lang/Object;

    .line 44
    .line 45
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    check-cast p0, Lae;

    .line 49
    .line 50
    return-object p0
.end method

.method public final onActive(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lq2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lq2;->b:Lzd;

    .line 10
    .line 11
    iget-object v1, p0, Lq2;->c:Lyc;

    .line 12
    .line 13
    invoke-virtual {p0, p1, v1}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-interface {v0, p1}, Lzd;->e(Lae;)V

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Lq2;->d:Lao;

    .line 21
    .line 22
    if-eqz p1, :cond_0

    .line 23
    .line 24
    iget-object p0, p0, Lq2;->a:Lk2;

    .line 25
    .line 26
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    iget-object p0, p1, Lao;->X:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast p0, Lm5;

    .line 34
    .line 35
    iget-object p0, p0, Lm5;->a:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast p0, Ljava/util/List;

    .line 38
    .line 39
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_0

    .line 48
    .line 49
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    .line 54
    .line 55
    iget-object v1, p1, Lao;->W:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v1, Lt01;

    .line 58
    .line 59
    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onActive(Landroid/hardware/camera2/CameraCaptureSession;)V

    .line 60
    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_0
    return-void
.end method

.method public final onCaptureQueueEmpty(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lq2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lq2;->b:Lzd;

    .line 10
    .line 11
    iget-object v1, p0, Lq2;->c:Lyc;

    .line 12
    .line 13
    invoke-virtual {p0, p1, v1}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-interface {v0, p1}, Lzd;->d(Lae;)V

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Lq2;->d:Lao;

    .line 21
    .line 22
    if-eqz p1, :cond_1

    .line 23
    .line 24
    iget-object p0, p0, Lq2;->a:Lk2;

    .line 25
    .line 26
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 32
    .line 33
    const/16 v0, 0x1a

    .line 34
    .line 35
    if-lt p0, v0, :cond_0

    .line 36
    .line 37
    iget-object p0, p1, Lao;->W:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast p0, Lt01;

    .line 40
    .line 41
    iget-object p1, p1, Lao;->X:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast p1, Lm5;

    .line 44
    .line 45
    iget-object p1, p1, Lm5;->a:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p1, Ljava/util/List;

    .line 48
    .line 49
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    if-eqz v0, :cond_1

    .line 58
    .line 59
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    .line 64
    .line 65
    invoke-static {v0, p0}, Ly0;->p(Landroid/hardware/camera2/CameraCaptureSession$StateCallback;Landroid/hardware/camera2/CameraCaptureSession;)V

    .line 66
    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_0
    invoke-static {}, Lnf2;->f()Z

    .line 70
    .line 71
    .line 72
    move-result p0

    .line 73
    if-eqz p0, :cond_1

    .line 74
    .line 75
    const-string p0, "onCaptureQueueEmpty called for unsupported OS version."

    .line 76
    .line 77
    const-string p1, "CXCP"

    .line 78
    .line 79
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    :cond_1
    return-void
.end method

.method public final onClosed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lq2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1, v0}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    iget-object v0, p0, Lq2;->b:Lzd;

    .line 14
    .line 15
    invoke-interface {v0, p1}, Lzd;->h(Lae;)V

    .line 16
    .line 17
    .line 18
    const/4 p1, 0x0

    .line 19
    sget-object v1, Lm5;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 20
    .line 21
    iget-object v2, p0, Lq2;->f:Lm5;

    .line 22
    .line 23
    invoke-virtual {v1, v2, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    check-cast p1, Li61;

    .line 28
    .line 29
    if-eqz p1, :cond_0

    .line 30
    .line 31
    invoke-interface {p1}, Li61;->b()V

    .line 32
    .line 33
    .line 34
    :cond_0
    invoke-interface {v0}, Li61;->b()V

    .line 35
    .line 36
    .line 37
    iget-object p1, p0, Lq2;->d:Lao;

    .line 38
    .line 39
    if-eqz p1, :cond_1

    .line 40
    .line 41
    iget-object p0, p0, Lq2;->a:Lk2;

    .line 42
    .line 43
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 44
    .line 45
    invoke-virtual {p1, p0}, Lao;->L(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    :cond_1
    return-void
.end method

.method public final onConfigureFailed(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lq2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v0, p0, Lq2;->b:Lzd;

    .line 11
    .line 12
    invoke-interface {v0, p1}, Lzd;->g(Lae;)V

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    sget-object v1, Lm5;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 17
    .line 18
    iget-object v2, p0, Lq2;->f:Lm5;

    .line 19
    .line 20
    invoke-virtual {v1, v2, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    check-cast p1, Li61;

    .line 25
    .line 26
    if-eqz p1, :cond_0

    .line 27
    .line 28
    invoke-interface {p1}, Li61;->b()V

    .line 29
    .line 30
    .line 31
    :cond_0
    invoke-interface {v0}, Li61;->b()V

    .line 32
    .line 33
    .line 34
    iget-object p1, p0, Lq2;->d:Lao;

    .line 35
    .line 36
    if-eqz p1, :cond_1

    .line 37
    .line 38
    iget-object p0, p0, Lq2;->a:Lk2;

    .line 39
    .line 40
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 41
    .line 42
    invoke-virtual {p1, p0}, Lao;->M(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    :cond_1
    return-void
.end method

.method public final onConfigured(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lq2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v0, p0, Lq2;->b:Lzd;

    .line 11
    .line 12
    invoke-interface {v0, p1}, Lzd;->f(Lae;)V

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    sget-object v0, Lm5;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 17
    .line 18
    iget-object v1, p0, Lq2;->f:Lm5;

    .line 19
    .line 20
    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    check-cast p1, Li61;

    .line 25
    .line 26
    if-eqz p1, :cond_0

    .line 27
    .line 28
    invoke-interface {p1}, Li61;->b()V

    .line 29
    .line 30
    .line 31
    :cond_0
    iget-object p1, p0, Lq2;->d:Lao;

    .line 32
    .line 33
    if-eqz p1, :cond_1

    .line 34
    .line 35
    iget-object p0, p0, Lq2;->a:Lk2;

    .line 36
    .line 37
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {p1, p0}, Lao;->N(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    :cond_1
    return-void
.end method

.method public final onReady(Landroid/hardware/camera2/CameraCaptureSession;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lq2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lq2;->b:Lzd;

    .line 10
    .line 11
    iget-object v1, p0, Lq2;->c:Lyc;

    .line 12
    .line 13
    invoke-virtual {p0, p1, v1}, Lq2;->a(Landroid/hardware/camera2/CameraCaptureSession;Lyc;)Lae;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-interface {v0, p1}, Lzd;->a(Lae;)V

    .line 18
    .line 19
    .line 20
    iget-object p1, p0, Lq2;->d:Lao;

    .line 21
    .line 22
    if-eqz p1, :cond_0

    .line 23
    .line 24
    iget-object p0, p0, Lq2;->a:Lk2;

    .line 25
    .line 26
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    iget-object p0, p1, Lao;->X:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast p0, Lm5;

    .line 34
    .line 35
    iget-object p0, p0, Lm5;->a:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast p0, Ljava/util/List;

    .line 38
    .line 39
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_0

    .line 48
    .line 49
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    check-cast v0, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    .line 54
    .line 55
    iget-object v1, p1, Lao;->W:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v1, Lt01;

    .line 58
    .line 59
    invoke-virtual {v0, v1}, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;->onReady(Landroid/hardware/camera2/CameraCaptureSession;)V

    .line 60
    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_0
    return-void
.end method
