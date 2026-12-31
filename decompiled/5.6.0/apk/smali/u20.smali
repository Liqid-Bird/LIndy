.class public final Lu20;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ls50;
.implements Lh1;


# instance fields
.field public V:Lyc0;

.field public W:Lr50;


# virtual methods
.method public final onAttachedToActivity(Li1;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Lyc0;

    .line 5
    .line 6
    const/16 v1, 0xb

    .line 7
    .line 8
    invoke-direct {v0, v1, p1}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lu20;->V:Lyc0;

    .line 12
    .line 13
    iget-object p1, p0, Lu20;->W:Lr50;

    .line 14
    .line 15
    if-eqz p1, :cond_0

    .line 16
    .line 17
    sget-object v0, Ly20;->j:Lx20;

    .line 18
    .line 19
    iget-object p1, p1, Lr50;->c:Lu9;

    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Lu20;->V:Lyc0;

    .line 25
    .line 26
    invoke-static {v0, p1, p0}, Lx20;->a(Lx20;Lu9;Ly20;)V

    .line 27
    .line 28
    .line 29
    :cond_0
    return-void
.end method

.method public final onAttachedToEngine(Lr50;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lu20;->W:Lr50;

    .line 2
    .line 3
    return-void
.end method

.method public final onDetachedFromActivity()V
    .locals 1

    .line 1
    iget-object p0, p0, Lu20;->V:Lyc0;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final onDetachedFromActivityForConfigChanges()V
    .locals 1

    .line 1
    iget-object p0, p0, Lu20;->V:Lyc0;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final onDetachedFromEngine(Lr50;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Lu20;->W:Lr50;

    .line 3
    .line 4
    return-void
.end method

.method public final onReattachedToActivityForConfigChanges(Li1;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lu20;->V:Lyc0;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iput-object p1, v0, Lyc0;->W:Ljava/lang/Object;

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    new-instance v0, Lyc0;

    .line 12
    .line 13
    const/16 v1, 0xb

    .line 14
    .line 15
    invoke-direct {v0, v1, p1}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Lu20;->V:Lyc0;

    .line 19
    .line 20
    iget-object p1, p0, Lu20;->W:Lr50;

    .line 21
    .line 22
    if-eqz p1, :cond_1

    .line 23
    .line 24
    sget-object v0, Ly20;->j:Lx20;

    .line 25
    .line 26
    iget-object p1, p1, Lr50;->c:Lu9;

    .line 27
    .line 28
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    iget-object p0, p0, Lu20;->V:Lyc0;

    .line 32
    .line 33
    invoke-static {v0, p1, p0}, Lx20;->a(Lx20;Lu9;Ly20;)V

    .line 34
    .line 35
    .line 36
    :cond_1
    return-void
.end method
