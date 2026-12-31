.class public final Lw2;
.super Landroid/hardware/camera2/CameraExtensionSession$StateCallback;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lk2;

.field public final b:Ll10;

.field public final c:Lyc;

.field public final d:Lao;

.field public final e:Lni0;

.field public final f:Lm5;

.field public final g:Lm5;


# direct methods
.method public constructor <init>(Lk2;Ll10;Li61;Lyc;Lao;Lni0;)V
    .locals 0

    .line 1
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Landroid/hardware/camera2/CameraExtensionSession$StateCallback;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lw2;->a:Lk2;

    .line 8
    .line 9
    iput-object p2, p0, Lw2;->b:Ll10;

    .line 10
    .line 11
    iput-object p4, p0, Lw2;->c:Lyc;

    .line 12
    .line 13
    iput-object p5, p0, Lw2;->d:Lao;

    .line 14
    .line 15
    iput-object p6, p0, Lw2;->e:Lni0;

    .line 16
    .line 17
    invoke-static {p3}, Lmv1;->c(Ljava/lang/Object;)Lm5;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, p0, Lw2;->f:Lm5;

    .line 22
    .line 23
    const/4 p1, 0x0

    .line 24
    invoke-static {p1}, Lmv1;->c(Ljava/lang/Object;)Lm5;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    iput-object p1, p0, Lw2;->g:Lm5;

    .line 29
    .line 30
    return-void
.end method


# virtual methods
.method public final a(Landroid/hardware/camera2/CameraExtensionSession;Lyc;)Lm2;
    .locals 3

    .line 1
    iget-object v0, p0, Lw2;->g:Lm5;

    .line 2
    .line 3
    iget-object v0, v0, Lm5;->a:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lm2;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    return-object v0

    .line 10
    :cond_0
    new-instance v0, Lm2;

    .line 11
    .line 12
    iget-object v1, p0, Lw2;->a:Lk2;

    .line 13
    .line 14
    iget-object v2, p0, Lw2;->e:Lni0;

    .line 15
    .line 16
    invoke-direct {v0, v1, p1, p2, v2}, Lm2;-><init>(Lk2;Landroid/hardware/camera2/CameraExtensionSession;Lyc;Lni0;)V

    .line 17
    .line 18
    .line 19
    iget-object p1, p0, Lw2;->g:Lm5;

    .line 20
    .line 21
    const/4 p2, 0x0

    .line 22
    invoke-virtual {p1, p2, v0}, Lm5;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    if-eqz p1, :cond_1

    .line 27
    .line 28
    return-object v0

    .line 29
    :cond_1
    iget-object p0, p0, Lw2;->g:Lm5;

    .line 30
    .line 31
    iget-object p0, p0, Lm5;->a:Ljava/lang/Object;

    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    check-cast p0, Lm2;

    .line 37
    .line 38
    return-object p0
.end method

.method public final onClosed(Landroid/hardware/camera2/CameraExtensionSession;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lw2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lw2;->a(Landroid/hardware/camera2/CameraExtensionSession;Lyc;)Lm2;

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0, p1, v0}, Lw2;->a(Landroid/hardware/camera2/CameraExtensionSession;Lyc;)Lm2;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    iget-object v0, p0, Lw2;->b:Ll10;

    .line 14
    .line 15
    iget-object v1, v0, Ll10;->a:Lgk;

    .line 16
    .line 17
    invoke-virtual {v1, p1}, Lgk;->h(Lae;)V

    .line 18
    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    sget-object v1, Lm5;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 22
    .line 23
    iget-object v2, p0, Lw2;->f:Lm5;

    .line 24
    .line 25
    invoke-virtual {v1, v2, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    check-cast p1, Li61;

    .line 30
    .line 31
    if-eqz p1, :cond_0

    .line 32
    .line 33
    invoke-interface {p1}, Li61;->b()V

    .line 34
    .line 35
    .line 36
    :cond_0
    invoke-virtual {v0}, Ll10;->b()V

    .line 37
    .line 38
    .line 39
    iget-object p1, p0, Lw2;->d:Lao;

    .line 40
    .line 41
    if-eqz p1, :cond_1

    .line 42
    .line 43
    iget-object p0, p0, Lw2;->a:Lk2;

    .line 44
    .line 45
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 46
    .line 47
    invoke-virtual {p1, p0}, Lao;->L(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    :cond_1
    return-void
.end method

.method public final onConfigureFailed(Landroid/hardware/camera2/CameraExtensionSession;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lw2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lw2;->a(Landroid/hardware/camera2/CameraExtensionSession;Lyc;)Lm2;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v0, p0, Lw2;->b:Ll10;

    .line 11
    .line 12
    iget-object v1, v0, Ll10;->a:Lgk;

    .line 13
    .line 14
    invoke-virtual {v1, p1}, Lgk;->g(Lae;)V

    .line 15
    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    sget-object v1, Lm5;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 19
    .line 20
    iget-object v2, p0, Lw2;->f:Lm5;

    .line 21
    .line 22
    invoke-virtual {v1, v2, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    check-cast p1, Li61;

    .line 27
    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    invoke-interface {p1}, Li61;->b()V

    .line 31
    .line 32
    .line 33
    :cond_0
    invoke-virtual {v0}, Ll10;->b()V

    .line 34
    .line 35
    .line 36
    iget-object p1, p0, Lw2;->d:Lao;

    .line 37
    .line 38
    if-eqz p1, :cond_1

    .line 39
    .line 40
    iget-object p0, p0, Lw2;->a:Lk2;

    .line 41
    .line 42
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 43
    .line 44
    invoke-virtual {p1, p0}, Lao;->M(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    :cond_1
    return-void
.end method

.method public final onConfigured(Landroid/hardware/camera2/CameraExtensionSession;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lw2;->c:Lyc;

    .line 5
    .line 6
    invoke-virtual {p0, p1, v0}, Lw2;->a(Landroid/hardware/camera2/CameraExtensionSession;Lyc;)Lm2;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object v0, p0, Lw2;->b:Ll10;

    .line 11
    .line 12
    iget-object v0, v0, Ll10;->a:Lgk;

    .line 13
    .line 14
    invoke-virtual {v0, p1}, Lgk;->f(Lae;)V

    .line 15
    .line 16
    .line 17
    const/4 p1, 0x0

    .line 18
    sget-object v0, Lm5;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 19
    .line 20
    iget-object v1, p0, Lw2;->f:Lm5;

    .line 21
    .line 22
    invoke-virtual {v0, v1, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    check-cast p1, Li61;

    .line 27
    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    invoke-interface {p1}, Li61;->b()V

    .line 31
    .line 32
    .line 33
    :cond_0
    iget-object p1, p0, Lw2;->d:Lao;

    .line 34
    .line 35
    if-eqz p1, :cond_1

    .line 36
    .line 37
    iget-object p0, p0, Lw2;->a:Lk2;

    .line 38
    .line 39
    iget-object p0, p0, Lk2;->X:Ljava/lang/String;

    .line 40
    .line 41
    invoke-virtual {p1, p0}, Lao;->N(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    :cond_1
    return-void
.end method
