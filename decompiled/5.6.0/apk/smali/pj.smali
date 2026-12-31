.class public final Lpj;
.super Lqd;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# virtual methods
.method public final d(II)V
    .locals 1

    .line 1
    invoke-static {}, Loo0;->c()Ljava/util/concurrent/ScheduledExecutorService;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Ltg;

    .line 6
    .line 7
    invoke-direct {v0, p0, p2}, Ltg;-><init>(Lpj;I)V

    .line 8
    .line 9
    .line 10
    check-cast p1, Lfe0;

    .line 11
    .line 12
    invoke-virtual {p1, v0}, Lfe0;->execute(Ljava/lang/Runnable;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final e(I)V
    .locals 2

    .line 1
    invoke-static {}, Loo0;->c()Ljava/util/concurrent/ScheduledExecutorService;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Ltg;

    .line 6
    .line 7
    const/4 v1, 0x1

    .line 8
    invoke-direct {v0, v1, p0}, Ltg;-><init>(ILjava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    check-cast p1, Lfe0;

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Lfe0;->execute(Ljava/lang/Runnable;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
