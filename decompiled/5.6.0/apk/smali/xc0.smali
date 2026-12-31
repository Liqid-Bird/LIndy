.class public final Lxc0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ls50;
.implements Lh1;


# instance fields
.field public V:Luc0;

.field public W:Lu9;

.field public X:Li1;


# virtual methods
.method public final onAttachedToActivity(Li1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lxc0;->X:Li1;

    .line 5
    .line 6
    iget-object p0, p0, Lxc0;->V:Luc0;

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    check-cast p1, Lx40;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Lx40;->a(Low0;)V

    .line 13
    .line 14
    .line 15
    iget-object p1, p1, Lx40;->a:Lm40;

    .line 16
    .line 17
    iput-object p1, p0, Luc0;->Y:Lm40;

    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final onAttachedToEngine(Lr50;)V
    .locals 10

    .line 1
    iget-object v0, p1, Lr50;->c:Lu9;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object p1, p1, Lr50;->a:Landroid/content/Context;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    new-instance v1, Luc0;

    .line 12
    .line 13
    new-instance v2, Lvc0;

    .line 14
    .line 15
    const/4 v8, 0x0

    .line 16
    const/4 v9, 0x0

    .line 17
    const/4 v3, 0x1

    .line 18
    sget-object v4, Lir;->a:Lir;

    .line 19
    .line 20
    const-class v5, Lir;

    .line 21
    .line 22
    const-string v6, "create"

    .line 23
    .line 24
    const-string v7, "create(Landroid/content/Context;)Landroidx/credentials/CredentialManager;"

    .line 25
    .line 26
    invoke-direct/range {v2 .. v9}, Lvc0;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    .line 27
    .line 28
    .line 29
    sget-object v3, Lwc0;->V:Lwc0;

    .line 30
    .line 31
    new-instance v3, Llp;

    .line 32
    .line 33
    const/4 v4, 0x4

    .line 34
    invoke-direct {v3, v4}, Llp;-><init>(I)V

    .line 35
    .line 36
    .line 37
    invoke-direct {v1, p1, v2, v3}, Luc0;-><init>(Landroid/content/Context;Lvc0;Llp;)V

    .line 38
    .line 39
    .line 40
    iput-object v0, p0, Lxc0;->W:Lu9;

    .line 41
    .line 42
    iput-object v1, p0, Lxc0;->V:Luc0;

    .line 43
    .line 44
    sget-object p0, Lqc0;->k:Lpc0;

    .line 45
    .line 46
    invoke-static {p0, v0, v1}, Lpc0;->b(Lpc0;Lu9;Luc0;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method public final onDetachedFromActivity()V
    .locals 3

    .line 1
    iget-object v0, p0, Lxc0;->V:Luc0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    iget-object v2, p0, Lxc0;->X:Li1;

    .line 7
    .line 8
    if-eqz v2, :cond_0

    .line 9
    .line 10
    check-cast v2, Lx40;

    .line 11
    .line 12
    iget-object v2, v2, Lx40;->d:Ljava/util/HashSet;

    .line 13
    .line 14
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    :cond_0
    iput-object v1, v0, Luc0;->Y:Lm40;

    .line 18
    .line 19
    :cond_1
    iput-object v1, p0, Lxc0;->X:Li1;

    .line 20
    .line 21
    return-void
.end method

.method public final onDetachedFromActivityForConfigChanges()V
    .locals 3

    .line 1
    iget-object v0, p0, Lxc0;->V:Luc0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    iget-object v2, p0, Lxc0;->X:Li1;

    .line 7
    .line 8
    if-eqz v2, :cond_0

    .line 9
    .line 10
    check-cast v2, Lx40;

    .line 11
    .line 12
    iget-object v2, v2, Lx40;->d:Ljava/util/HashSet;

    .line 13
    .line 14
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    :cond_0
    iput-object v1, v0, Luc0;->Y:Lm40;

    .line 18
    .line 19
    :cond_1
    iput-object v1, p0, Lxc0;->X:Li1;

    .line 20
    .line 21
    return-void
.end method

.method public final onDetachedFromEngine(Lr50;)V
    .locals 2

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Lxc0;->V:Luc0;

    .line 3
    .line 4
    iget-object v0, p0, Lxc0;->W:Lu9;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    sget-object v1, Lqc0;->k:Lpc0;

    .line 9
    .line 10
    invoke-static {v1, v0, p1}, Lpc0;->b(Lpc0;Lu9;Luc0;)V

    .line 11
    .line 12
    .line 13
    :cond_0
    iput-object p1, p0, Lxc0;->W:Lu9;

    .line 14
    .line 15
    return-void
.end method

.method public final onReattachedToActivityForConfigChanges(Li1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lxc0;->X:Li1;

    .line 5
    .line 6
    iget-object p0, p0, Lxc0;->V:Luc0;

    .line 7
    .line 8
    if-eqz p0, :cond_0

    .line 9
    .line 10
    check-cast p1, Lx40;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Lx40;->a(Low0;)V

    .line 13
    .line 14
    .line 15
    iget-object p1, p1, Lx40;->a:Lm40;

    .line 16
    .line 17
    iput-object p1, p0, Luc0;->Y:Lm40;

    .line 18
    .line 19
    :cond_0
    return-void
.end method
