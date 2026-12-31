.class public final Lfj1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:Lhj1;

.field public final synthetic a0:Z


# direct methods
.method public constructor <init>(Lkotlin/coroutines/Continuation;Lhj1;Z)V
    .locals 0

    .line 1
    iput-object p2, p0, Lfj1;->Z:Lhj1;

    .line 2
    .line 3
    iput-boolean p3, p0, Lfj1;->a0:Z

    .line 4
    .line 5
    const/4 p2, 0x2

    .line 6
    invoke-direct {p0, p2, p1}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    new-instance p1, Lfj1;

    .line 2
    .line 3
    iget-object v0, p0, Lfj1;->Z:Lhj1;

    .line 4
    .line 5
    iget-boolean p0, p0, Lfj1;->a0:Z

    .line 6
    .line 7
    invoke-direct {p1, p2, v0, p0}, Lfj1;-><init>(Lkotlin/coroutines/Continuation;Lhj1;Z)V

    .line 8
    .line 9
    .line 10
    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lup;

    .line 2
    .line 3
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lfj1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lfj1;

    .line 10
    .line 11
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lfj1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    iget-object p1, p0, Lfj1;->Z:Lhj1;

    .line 8
    .line 9
    iget-object p1, p1, Lhj1;->h:Lj5;

    .line 10
    .line 11
    invoke-virtual {p1}, Lj5;->b()Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    if-eqz p1, :cond_0

    .line 16
    .line 17
    const-string p0, "CXCP"

    .line 18
    .line 19
    invoke-static {p0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    if-eqz p0, :cond_1

    .line 24
    .line 25
    const-string p0, "CXCP"

    .line 26
    .line 27
    const-string p1, "UseCaseCamera is closed before setActiveResumeMode, skipping setup."

    .line 28
    .line 29
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    iget-object p1, p0, Lfj1;->Z:Lhj1;

    .line 34
    .line 35
    iget-object p1, p1, Lhj1;->a:Lgk1;

    .line 36
    .line 37
    invoke-virtual {p1}, Lgk1;->a()Llf;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    iget-boolean p0, p0, Lfj1;->a0:Z

    .line 42
    .line 43
    iget-object p1, p1, Llf;->Z:Lzb;

    .line 44
    .line 45
    iget-object v0, p1, Lzb;->q:Ljava/lang/Object;

    .line 46
    .line 47
    monitor-enter v0

    .line 48
    :try_start_0
    iput-boolean p0, p1, Lzb;->r:Z

    .line 49
    .line 50
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    .line 52
    monitor-exit v0

    .line 53
    :cond_1
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 54
    .line 55
    return-object p0

    .line 56
    :catchall_0
    move-exception p0

    .line 57
    monitor-exit v0

    .line 58
    throw p0
.end method
