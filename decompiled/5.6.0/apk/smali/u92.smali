.class public abstract Lu92;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Lkp;)Lwo;
    .locals 3

    .line 1
    new-instance v0, Lwo;

    .line 2
    .line 3
    sget-object v1, Lmo2;->c0:Lmo2;

    .line 4
    .line 5
    invoke-interface {p0, v1}, Lkp;->o(Ljp;)Lip;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    new-instance v1, Lui0;

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    invoke-direct {v1, v2}, Lui0;-><init>(Lsi0;)V

    .line 16
    .line 17
    .line 18
    invoke-interface {p0, v1}, Lkp;->l(Lkp;)Lkp;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    :goto_0
    invoke-direct {v0, p0}, Lwo;-><init>(Lkp;)V

    .line 23
    .line 24
    .line 25
    return-object v0
.end method

.method public static b(Lup;)V
    .locals 2

    .line 1
    invoke-interface {p0}, Lup;->e()Lkp;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lmo2;->c0:Lmo2;

    .line 6
    .line 7
    invoke-interface {v0, v1}, Lkp;->o(Ljp;)Lip;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lsi0;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    invoke-interface {v0, p0}, Lsi0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :cond_0
    const-string v0, "Scope cannot be cancelled because it does not have a job: "

    .line 21
    .line 22
    invoke-static {v0, p0}, Lb5;->w(Ljava/lang/String;Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public static final c(Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    .line 1
    new-instance v0, Ln41;

    .line 2
    .line 3
    invoke-interface {p1}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {v0, v1, p1}, Ln41;-><init>(Lkp;Lkotlin/coroutines/Continuation;)V

    .line 8
    .line 9
    .line 10
    const/4 p1, 0x1

    .line 11
    invoke-static {v0, p1, v0, p0}, Lvh2;->a(Ln41;ZLn41;Lz90;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    return-object p0
.end method

.method public static final d(Lup;)Z
    .locals 1

    .line 1
    invoke-interface {p0}, Lup;->e()Lkp;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    sget-object v0, Lmo2;->c0:Lmo2;

    .line 6
    .line 7
    invoke-interface {p0, v0}, Lkp;->o(Ljp;)Lip;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lsi0;

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    invoke-interface {p0}, Lsi0;->a()Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    :cond_0
    const/4 p0, 0x1

    .line 21
    return p0
.end method
