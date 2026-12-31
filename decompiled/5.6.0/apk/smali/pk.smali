.class public final Lpk;
.super Lok;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# virtual methods
.method public final b(Lkp;ILy9;)Lmk;
    .locals 1

    .line 1
    new-instance v0, Lpk;

    .line 2
    .line 3
    iget-object p0, p0, Lok;->Y:Lq30;

    .line 4
    .line 5
    invoke-direct {v0, p2, p3, p1, p0}, Lok;-><init>(ILy9;Lkp;Lq30;)V

    .line 6
    .line 7
    .line 8
    return-object v0
.end method

.method public final c()Lq30;
    .locals 0

    .line 1
    iget-object p0, p0, Lok;->Y:Lq30;

    .line 2
    .line 3
    return-object p0
.end method

.method public final d(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lok;->Y:Lq30;

    .line 2
    .line 3
    invoke-interface {p0, p1, p2}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    if-ne p0, p1, :cond_0

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 15
    .line 16
    return-object p0
.end method
