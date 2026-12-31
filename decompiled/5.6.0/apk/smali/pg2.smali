.class public abstract Lpg2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Lzx0;Lj90;Lap;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p2, Lxx0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lxx0;

    .line 7
    .line 8
    iget v1, v0, Lxx0;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lxx0;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lxx0;

    .line 21
    .line 22
    invoke-direct {v0, p2}, Lap;-><init>(Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lxx0;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lxx0;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x1

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    if-ne v2, v4, :cond_1

    .line 38
    .line 39
    iget-object p1, v0, Lxx0;->Y:Lj90;

    .line 40
    .line 41
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :catchall_0
    move-exception p0

    .line 46
    goto :goto_2

    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-object v3

    .line 53
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    iget-object p2, v0, Lap;->W:Lkp;

    .line 57
    .line 58
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    sget-object v2, Lmo2;->c0:Lmo2;

    .line 62
    .line 63
    invoke-interface {p2, v2}, Lkp;->o(Ljp;)Lip;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    if-ne p2, p0, :cond_4

    .line 68
    .line 69
    :try_start_1
    iput-object p1, v0, Lxx0;->Y:Lj90;

    .line 70
    .line 71
    iput v4, v0, Lxx0;->a0:I

    .line 72
    .line 73
    new-instance p2, Lfj;

    .line 74
    .line 75
    invoke-static {v0}, Lfi0;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-direct {p2, v4, v0}, Lfj;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p2}, Lfj;->t()V

    .line 83
    .line 84
    .line 85
    new-instance v0, Lyx0;

    .line 86
    .line 87
    invoke-direct {v0, p2}, Lyx0;-><init>(Lfj;)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {p0, v0}, Lzx0;->i0(Lyx0;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p2}, Lfj;->s()Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 98
    .line 99
    .line 100
    if-ne p0, v1, :cond_3

    .line 101
    .line 102
    return-object v1

    .line 103
    :cond_3
    :goto_1
    invoke-interface {p1}, Lj90;->a()Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 107
    .line 108
    return-object p0

    .line 109
    :goto_2
    invoke-interface {p1}, Lj90;->a()Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    throw p0

    .line 113
    :cond_4
    const-string p0, "awaitClose() can only be invoked from the producer context"

    .line 114
    .line 115
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    return-object v3
.end method
