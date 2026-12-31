.class public final Lp61;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ls50;
.implements Lh1;


# instance fields
.field public V:Ldh1;

.field public W:Lq61;

.field public X:Lx0;


# virtual methods
.method public final onAttachedToActivity(Li1;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lp61;->W:Lq61;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    check-cast p1, Lx40;

    .line 10
    .line 11
    invoke-virtual {p1, v0}, Lx40;->a(Low0;)V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lp61;->V:Ldh1;

    .line 15
    .line 16
    if-eqz p0, :cond_0

    .line 17
    .line 18
    iget-object p1, p1, Lx40;->a:Lm40;

    .line 19
    .line 20
    iput-object p1, p0, Ldh1;->c:Ljava/lang/Object;

    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const-string p0, "share"

    .line 24
    .line 25
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    throw v1

    .line 29
    :cond_1
    const-string p0, "manager"

    .line 30
    .line 31
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    throw v1
.end method

.method public final onAttachedToEngine(Lr50;)V
    .locals 3

    .line 1
    new-instance v0, Lx0;

    .line 2
    .line 3
    iget-object v1, p1, Lr50;->c:Lu9;

    .line 4
    .line 5
    const-string v2, "dev.fluttercommunity.plus/share"

    .line 6
    .line 7
    invoke-direct {v0, v1, v2}, Lx0;-><init>(Lu9;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iput-object v0, p0, Lp61;->X:Lx0;

    .line 11
    .line 12
    new-instance v0, Lq61;

    .line 13
    .line 14
    iget-object p1, p1, Lr50;->a:Landroid/content/Context;

    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    .line 24
    const/4 v2, 0x1

    .line 25
    invoke-direct {v1, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 26
    .line 27
    .line 28
    iput-object v1, v0, Lq61;->W:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 29
    .line 30
    iput-object v0, p0, Lp61;->W:Lq61;

    .line 31
    .line 32
    new-instance v1, Ldh1;

    .line 33
    .line 34
    invoke-direct {v1, p1, v0}, Ldh1;-><init>(Landroid/content/Context;Lq61;)V

    .line 35
    .line 36
    .line 37
    iput-object v1, p0, Lp61;->V:Ldh1;

    .line 38
    .line 39
    new-instance p1, Ldk0;

    .line 40
    .line 41
    iget-object v0, p0, Lp61;->W:Lq61;

    .line 42
    .line 43
    const/4 v2, 0x0

    .line 44
    if-eqz v0, :cond_1

    .line 45
    .line 46
    invoke-direct {p1, v1, v0}, Ldk0;-><init>(Ldh1;Lq61;)V

    .line 47
    .line 48
    .line 49
    iget-object p0, p0, Lp61;->X:Lx0;

    .line 50
    .line 51
    if-eqz p0, :cond_0

    .line 52
    .line 53
    invoke-virtual {p0, p1}, Lx0;->E(Lnq0;)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_0
    const-string p0, "methodChannel"

    .line 58
    .line 59
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw v2

    .line 63
    :cond_1
    const-string p0, "manager"

    .line 64
    .line 65
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    throw v2
.end method

.method public final onDetachedFromActivity()V
    .locals 1

    .line 1
    iget-object p0, p0, Lp61;->V:Ldh1;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p0, :cond_0

    .line 5
    .line 6
    iput-object v0, p0, Ldh1;->c:Ljava/lang/Object;

    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    const-string p0, "share"

    .line 10
    .line 11
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    throw v0
.end method

.method public final onDetachedFromActivityForConfigChanges()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lp61;->onDetachedFromActivity()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onDetachedFromEngine(Lr50;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lp61;->X:Lx0;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p1, :cond_1

    .line 5
    .line 6
    invoke-virtual {p1, v0}, Lx0;->E(Lnq0;)V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lp61;->V:Ldh1;

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    iget-object p0, p0, Ldh1;->e:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p0, Lwo;

    .line 16
    .line 17
    invoke-static {p0}, Lu92;->b(Lup;)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_0
    const-string p0, "share"

    .line 22
    .line 23
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    throw v0

    .line 27
    :cond_1
    const-string p0, "methodChannel"

    .line 28
    .line 29
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    throw v0
.end method

.method public final onReattachedToActivityForConfigChanges(Li1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lp61;->onAttachedToActivity(Li1;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
