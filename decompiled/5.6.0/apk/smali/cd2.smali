.class public abstract Lcd2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Lq30;Lz90;Lap;)Ljava/lang/Object;
    .locals 6

    .line 1
    instance-of v0, p2, Lg40;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lg40;

    .line 7
    .line 8
    iget v1, v0, Lg40;->b0:I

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
    iput v1, v0, Lg40;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lg40;

    .line 21
    .line 22
    invoke-direct {v0, p2}, Lap;-><init>(Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lg40;->a0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lg40;->b0:I

    .line 32
    .line 33
    sget-object v3, Lmt1;->a:Lmr1;

    .line 34
    .line 35
    const/4 v4, 0x1

    .line 36
    if-eqz v2, :cond_2

    .line 37
    .line 38
    if-ne v2, v4, :cond_1

    .line 39
    .line 40
    iget-object p0, v0, Lg40;->Z:Lob;

    .line 41
    .line 42
    iget-object p1, v0, Lg40;->Y:Lm01;

    .line 43
    .line 44
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lb; {:try_start_0 .. :try_end_0} :catch_0

    .line 45
    .line 46
    .line 47
    goto :goto_2

    .line 48
    :catch_0
    move-exception p2

    .line 49
    goto :goto_1

    .line 50
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 51
    .line 52
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    const/4 p0, 0x0

    .line 56
    return-object p0

    .line 57
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    new-instance p2, Lm01;

    .line 61
    .line 62
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 63
    .line 64
    .line 65
    iput-object v3, p2, Lm01;->V:Ljava/lang/Object;

    .line 66
    .line 67
    new-instance v2, Lob;

    .line 68
    .line 69
    const/4 v5, 0x3

    .line 70
    invoke-direct {v2, v5, p1, p2}, Lob;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    :try_start_1
    iput-object p2, v0, Lg40;->Y:Lm01;

    .line 74
    .line 75
    iput-object v2, v0, Lg40;->Z:Lob;

    .line 76
    .line 77
    iput v4, v0, Lg40;->b0:I

    .line 78
    .line 79
    invoke-interface {p0, v2, v0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p0
    :try_end_1
    .catch Lb; {:try_start_1 .. :try_end_1} :catch_1

    .line 83
    if-ne p0, v1, :cond_3

    .line 84
    .line 85
    return-object v1

    .line 86
    :cond_3
    move-object p1, p2

    .line 87
    goto :goto_2

    .line 88
    :catch_1
    move-exception p0

    .line 89
    move-object p1, p2

    .line 90
    move-object p2, p0

    .line 91
    move-object p0, v2

    .line 92
    :goto_1
    iget-object v1, p2, Lb;->V:Lr30;

    .line 93
    .line 94
    if-ne v1, p0, :cond_5

    .line 95
    .line 96
    iget-object p0, v0, Lap;->W:Lkp;

    .line 97
    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    invoke-static {p0}, Lte2;->a(Lkp;)V

    .line 102
    .line 103
    .line 104
    :goto_2
    iget-object p0, p1, Lm01;->V:Ljava/lang/Object;

    .line 105
    .line 106
    if-eq p0, v3, :cond_4

    .line 107
    .line 108
    return-object p0

    .line 109
    :cond_4
    new-instance p0, Ljava/util/NoSuchElementException;

    .line 110
    .line 111
    const-string p1, "Expected at least one element matching the predicate"

    .line 112
    .line 113
    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    throw p0

    .line 117
    :cond_5
    throw p2
.end method

.method public static final b(Lq30;Lap;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p1, Lh40;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lh40;

    .line 7
    .line 8
    iget v1, v0, Lh40;->b0:I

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
    iput v1, v0, Lh40;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lh40;

    .line 21
    .line 22
    invoke-direct {v0, p1}, Lap;-><init>(Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, Lh40;->a0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lh40;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    iget-object p0, v0, Lh40;->Z:Ldb;

    .line 39
    .line 40
    iget-object v1, v0, Lh40;->Y:Lm01;

    .line 41
    .line 42
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lb; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    .line 44
    .line 45
    goto :goto_2

    .line 46
    :catch_0
    move-exception p1

    .line 47
    goto :goto_1

    .line 48
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 49
    .line 50
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    const/4 p0, 0x0

    .line 54
    return-object p0

    .line 55
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    new-instance p1, Lm01;

    .line 59
    .line 60
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 61
    .line 62
    .line 63
    new-instance v2, Ldb;

    .line 64
    .line 65
    const/4 v4, 0x3

    .line 66
    invoke-direct {v2, v4, p1}, Ldb;-><init>(ILjava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    :try_start_1
    iput-object p1, v0, Lh40;->Y:Lm01;

    .line 70
    .line 71
    iput-object v2, v0, Lh40;->Z:Ldb;

    .line 72
    .line 73
    iput v3, v0, Lh40;->b0:I

    .line 74
    .line 75
    invoke-interface {p0, v2, v0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p0
    :try_end_1
    .catch Lb; {:try_start_1 .. :try_end_1} :catch_1

    .line 79
    if-ne p0, v1, :cond_3

    .line 80
    .line 81
    return-object v1

    .line 82
    :cond_3
    move-object v1, p1

    .line 83
    goto :goto_2

    .line 84
    :catch_1
    move-exception p0

    .line 85
    move-object v1, p1

    .line 86
    move-object p1, p0

    .line 87
    move-object p0, v2

    .line 88
    :goto_1
    iget-object v2, p1, Lb;->V:Lr30;

    .line 89
    .line 90
    if-ne v2, p0, :cond_4

    .line 91
    .line 92
    iget-object p0, v0, Lap;->W:Lkp;

    .line 93
    .line 94
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    invoke-static {p0}, Lte2;->a(Lkp;)V

    .line 98
    .line 99
    .line 100
    :goto_2
    iget-object p0, v1, Lm01;->V:Ljava/lang/Object;

    .line 101
    .line 102
    return-object p0

    .line 103
    :cond_4
    throw p1
.end method
