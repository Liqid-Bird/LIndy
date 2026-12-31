.class public abstract Loh2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(JLz90;Lap;)Ljava/lang/Object;
    .locals 7

    .line 1
    instance-of v0, p3, Lsg1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lsg1;

    .line 7
    .line 8
    iget v1, v0, Lsg1;->a0:I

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
    iput v1, v0, Lsg1;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lsg1;

    .line 21
    .line 22
    invoke-direct {v0, p3}, Lap;-><init>(Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lsg1;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lsg1;->a0:I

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
    iget-object p0, v0, Lsg1;->Y:Lm01;

    .line 40
    .line 41
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lqg1; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    .line 43
    .line 44
    return-object p3

    .line 45
    :catch_0
    move-exception p1

    .line 46
    goto :goto_3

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
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    const-wide/16 v5, 0x0

    .line 57
    .line 58
    cmp-long p3, p0, v5

    .line 59
    .line 60
    if-gtz p3, :cond_3

    .line 61
    .line 62
    goto :goto_4

    .line 63
    :cond_3
    new-instance p3, Lm01;

    .line 64
    .line 65
    invoke-direct {p3}, Ljava/lang/Object;-><init>()V

    .line 66
    .line 67
    .line 68
    :try_start_1
    iput-object p3, v0, Lsg1;->Y:Lm01;

    .line 69
    .line 70
    iput v4, v0, Lsg1;->a0:I

    .line 71
    .line 72
    new-instance v2, Lrg1;

    .line 73
    .line 74
    invoke-direct {v2, p0, p1, v0}, Lrg1;-><init>(JLsg1;)V

    .line 75
    .line 76
    .line 77
    iput-object v2, p3, Lm01;->V:Ljava/lang/Object;
    :try_end_1
    .catch Lqg1; {:try_start_1 .. :try_end_1} :catch_1

    .line 78
    .line 79
    :try_start_2
    iget-object p0, v2, Ln41;->Z:Lkotlin/coroutines/Continuation;

    .line 80
    .line 81
    invoke-interface {p0}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-static {p0}, Loa2;->b(Lkp;)Lyv;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    iget-wide v5, v2, Lrg1;->a0:J

    .line 90
    .line 91
    iget-object p1, v2, Lj;->Y:Lkp;

    .line 92
    .line 93
    invoke-interface {p0, v5, v6, v2, p1}, Lyv;->e(JLrg1;Lkp;)Ljx;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    new-instance p1, Lkx;

    .line 98
    .line 99
    invoke-direct {p1, p0}, Lkx;-><init>(Ljx;)V

    .line 100
    .line 101
    .line 102
    invoke-static {v2, v4, p1}, Lte2;->b(Lsi0;ZLvi0;)Ljx;

    .line 103
    .line 104
    .line 105
    const/4 p0, 0x0

    .line 106
    invoke-static {v2, p0, v2, p2}, Lvh2;->a(Ln41;ZLn41;Lz90;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p0
    :try_end_2
    .catch Lqg1; {:try_start_2 .. :try_end_2} :catch_2

    .line 110
    :try_start_3
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    :try_end_3
    .catch Lqg1; {:try_start_3 .. :try_end_3} :catch_1

    .line 111
    .line 112
    .line 113
    if-ne p0, v1, :cond_4

    .line 114
    .line 115
    return-object v1

    .line 116
    :cond_4
    return-object p0

    .line 117
    :catch_1
    move-exception p1

    .line 118
    :goto_1
    move-object p0, p3

    .line 119
    goto :goto_3

    .line 120
    :goto_2
    move-object p1, p0

    .line 121
    goto :goto_1

    .line 122
    :catch_2
    move-exception p0

    .line 123
    goto :goto_2

    .line 124
    :goto_3
    iget-object p2, p1, Lqg1;->V:Lrg1;

    .line 125
    .line 126
    iget-object p0, p0, Lm01;->V:Ljava/lang/Object;

    .line 127
    .line 128
    if-ne p2, p0, :cond_5

    .line 129
    .line 130
    :goto_4
    return-object v3

    .line 131
    :cond_5
    throw p1
.end method
