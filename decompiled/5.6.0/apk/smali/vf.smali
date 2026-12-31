.class public interface abstract Lvf;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lfd;
.implements Lzi1;


# virtual methods
.method public a()Ltf;
    .locals 0

    .line 1
    invoke-interface {p0}, Lvf;->k()Ltf;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public b(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public d()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public e()Z
    .locals 0

    .line 1
    invoke-interface {p0}, Lvf;->a()Ltf;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Ltf;->b()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    return p0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    return p0
.end method

.method public abstract f(Ljava/util/ArrayList;)V
.end method

.method public abstract g(Ljava/util/ArrayList;)V
.end method

.method public h()V
    .locals 0

    .line 1
    return-void
.end method

.method public i()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public j(Z)V
    .locals 0

    .line 1
    return-void
.end method

.method public abstract k()Ltf;
.end method

.method public abstract m()Lje;
.end method

.method public o()Lce;
    .locals 0

    .line 1
    sget-object p0, Lfe;->a:Lee;

    .line 2
    .line 3
    return-object p0
.end method

.method public q(Lce;)V
    .locals 0

    .line 1
    return-void
.end method

.method public abstract release()Lkn0;
.end method
