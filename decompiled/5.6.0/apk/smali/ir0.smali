.class public final Lir0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ls50;
.implements Lh1;


# instance fields
.field public V:Li1;

.field public W:Lr50;

.field public X:Lc9;

.field public Y:Lgr0;


# virtual methods
.method public final onAttachedToActivity(Li1;)V
    .locals 14

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lir0;->W:Lr50;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    iget-object v4, v0, Lr50;->c:Lu9;

    .line 10
    .line 11
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    new-instance v1, Lgr0;

    .line 15
    .line 16
    move-object v0, p1

    .line 17
    check-cast v0, Lx40;

    .line 18
    .line 19
    iget-object v2, v0, Lx40;->a:Lm40;

    .line 20
    .line 21
    iget-object v3, p0, Lir0;->X:Lc9;

    .line 22
    .line 23
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    new-instance v5, Lvi;

    .line 27
    .line 28
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    new-instance v6, Lvc0;

    .line 32
    .line 33
    const/4 v12, 0x0

    .line 34
    const/4 v13, 0x4

    .line 35
    const/4 v7, 0x1

    .line 36
    const-class v9, Li1;

    .line 37
    .line 38
    const-string v10, "addRequestPermissionsResultListener"

    .line 39
    .line 40
    const-string v11, "addRequestPermissionsResultListener(Lio/flutter/plugin/common/PluginRegistry$RequestPermissionsResultListener;)V"

    .line 41
    .line 42
    move-object v8, p1

    .line 43
    invoke-direct/range {v6 .. v13}, Lvc0;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    .line 44
    .line 45
    .line 46
    iget-object p1, p0, Lir0;->W:Lr50;

    .line 47
    .line 48
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 49
    .line 50
    .line 51
    iget-object v7, p1, Lr50;->d:Lio/flutter/embedding/engine/renderer/e;

    .line 52
    .line 53
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    invoke-direct/range {v1 .. v7}, Lgr0;-><init>(Lm40;Lc9;Lu9;Lvi;Lvc0;Lio/flutter/embedding/engine/renderer/e;)V

    .line 57
    .line 58
    .line 59
    iput-object v1, p0, Lir0;->Y:Lgr0;

    .line 60
    .line 61
    iput-object v8, p0, Lir0;->V:Li1;

    .line 62
    .line 63
    return-void
.end method

.method public final onAttachedToEngine(Lr50;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lir0;->W:Lr50;

    .line 2
    .line 3
    new-instance v0, Lc9;

    .line 4
    .line 5
    iget-object p1, p1, Lr50;->c:Lu9;

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-direct {v0, p1}, Lc9;-><init>(Lu9;)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lir0;->X:Lc9;

    .line 14
    .line 15
    return-void
.end method

.method public final onDetachedFromActivity()V
    .locals 5

    .line 1
    iget-object v0, p0, Lir0;->Y:Lgr0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_4

    .line 5
    .line 6
    iget-object v2, p0, Lir0;->V:Li1;

    .line 7
    .line 8
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    iget-object v3, v0, Lgr0;->d0:Lx0;

    .line 12
    .line 13
    if-eqz v3, :cond_0

    .line 14
    .line 15
    invoke-virtual {v3, v1}, Lx0;->E(Lnq0;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    iput-object v1, v0, Lgr0;->d0:Lx0;

    .line 19
    .line 20
    iget-object v3, v0, Lgr0;->e0:Lo4;

    .line 21
    .line 22
    if-eqz v3, :cond_1

    .line 23
    .line 24
    invoke-virtual {v3, v1}, Lo4;->x(Lh00;)V

    .line 25
    .line 26
    .line 27
    :cond_1
    iput-object v1, v0, Lgr0;->e0:Lo4;

    .line 28
    .line 29
    iget-object v3, v0, Lgr0;->f0:Lbr0;

    .line 30
    .line 31
    if-eqz v3, :cond_3

    .line 32
    .line 33
    iget-object v4, v3, Lbr0;->i:Lml0;

    .line 34
    .line 35
    if-nez v4, :cond_2

    .line 36
    .line 37
    iget-object v4, v3, Lbr0;->j:Ljx0;

    .line 38
    .line 39
    if-nez v4, :cond_2

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_2
    const/4 v4, 0x0

    .line 43
    invoke-virtual {v3, v4}, Lbr0;->e(Z)V

    .line 44
    .line 45
    .line 46
    :cond_3
    :goto_0
    iput-object v1, v0, Lgr0;->f0:Lbr0;

    .line 47
    .line 48
    iget-object v0, v0, Lgr0;->X:Lvi;

    .line 49
    .line 50
    iget-object v0, v0, Lvi;->b:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v0, Lhr0;

    .line 53
    .line 54
    if-eqz v0, :cond_4

    .line 55
    .line 56
    check-cast v2, Lx40;

    .line 57
    .line 58
    iget-object v2, v2, Lx40;->c:Ljava/util/HashSet;

    .line 59
    .line 60
    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    :cond_4
    iput-object v1, p0, Lir0;->Y:Lgr0;

    .line 64
    .line 65
    iput-object v1, p0, Lir0;->V:Li1;

    .line 66
    .line 67
    return-void
.end method

.method public final onDetachedFromActivityForConfigChanges()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lir0;->onDetachedFromActivity()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onDetachedFromEngine(Lr50;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lir0;->X:Lc9;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    iget-object v1, p1, Lc9;->b:Lo4;

    .line 7
    .line 8
    invoke-virtual {v1, v0}, Lo4;->x(Lh00;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p1, Lc9;->c:Lg00;

    .line 12
    .line 13
    :cond_0
    iput-object v0, p0, Lir0;->X:Lc9;

    .line 14
    .line 15
    iput-object v0, p0, Lir0;->W:Lr50;

    .line 16
    .line 17
    return-void
.end method

.method public final onReattachedToActivityForConfigChanges(Li1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0, p1}, Lir0;->onAttachedToActivity(Li1;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
