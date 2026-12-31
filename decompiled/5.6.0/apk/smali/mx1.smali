.class public abstract Lmx1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Ljava/lang/String;Ljava/lang/String;Lr7;)Lrf;
    .locals 0

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    filled-new-array {p0}, [Ljava/lang/String;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    invoke-static {p0}, Lgm;->d([Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    :cond_0
    new-instance p1, Lrf;

    .line 18
    .line 19
    invoke-direct {p1, p0, p2}, Lrf;-><init>(Ljava/util/ArrayList;Lr7;)V

    .line 20
    .line 21
    .line 22
    return-object p1
.end method

.method public static final b(Lw1;Lw1;)Lrf;
    .locals 1

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    iget-object p1, p1, Lp70;->V:Ltf;

    .line 4
    .line 5
    invoke-interface {p1}, Ltf;->f()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 p1, 0x0

    .line 11
    :goto_0
    iget-object v0, p0, Lw1;->X:Lce;

    .line 12
    .line 13
    check-cast v0, Lee;

    .line 14
    .line 15
    iget-object v0, v0, Lee;->V:Lr7;

    .line 16
    .line 17
    iget-object p0, p0, Lp70;->V:Ltf;

    .line 18
    .line 19
    invoke-interface {p0}, Ltf;->f()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    invoke-static {p0, p1, v0}, Lmx1;->a(Ljava/lang/String;Ljava/lang/String;Lr7;)Lrf;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method
