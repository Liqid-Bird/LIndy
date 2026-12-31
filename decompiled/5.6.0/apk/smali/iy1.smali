.class public abstract Liy1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Lkp;Ljava/lang/Object;Ljava/lang/Object;Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p4, Lnk;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lnk;

    .line 7
    .line 8
    iget v1, v0, Lnk;->c0:I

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
    iput v1, v0, Lnk;->c0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lnk;

    .line 21
    .line 22
    invoke-direct {v0, p4}, Lap;-><init>(Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p4, v0, Lnk;->b0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lnk;->c0:I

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
    iget-object p0, v0, Lnk;->a0:Ljava/lang/Object;

    .line 39
    .line 40
    iget-object p1, v0, Lnk;->Z:Lkp;

    .line 41
    .line 42
    :try_start_0
    invoke-static {p4}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    .line 44
    .line 45
    move-object p2, p0

    .line 46
    move-object p0, p1

    .line 47
    goto :goto_3

    .line 48
    :catchall_0
    move-exception p2

    .line 49
    move-object v4, p2

    .line 50
    move-object p2, p0

    .line 51
    move-object p0, p1

    .line 52
    move-object p1, v4

    .line 53
    goto :goto_4

    .line 54
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 55
    .line 56
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const/4 p0, 0x0

    .line 60
    return-object p0

    .line 61
    :cond_2
    invoke-static {p4}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    invoke-static {p0, p2}, Lku1;->c(Lkp;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p2

    .line 68
    :try_start_1
    iput-object p1, v0, Lnk;->Y:Ljava/lang/Object;

    .line 69
    .line 70
    iput-object p0, v0, Lnk;->Z:Lkp;

    .line 71
    .line 72
    iput-object p2, v0, Lnk;->a0:Ljava/lang/Object;

    .line 73
    .line 74
    iput v3, v0, Lnk;->c0:I

    .line 75
    .line 76
    new-instance p4, Lgb1;

    .line 77
    .line 78
    invoke-direct {p4, v0, p0}, Lgb1;-><init>(Lnk;Lkp;)V

    .line 79
    .line 80
    .line 81
    if-nez p3, :cond_3

    .line 82
    .line 83
    invoke-static {p3, p1, p4}, Lfi0;->wrapWithContinuationImpl(Lz90;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    :goto_1
    move-object p4, p1

    .line 88
    goto :goto_2

    .line 89
    :catchall_1
    move-exception p1

    .line 90
    goto :goto_4

    .line 91
    :cond_3
    const/4 v0, 0x2

    .line 92
    invoke-static {v0, p3}, Lth1;->b(ILjava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    invoke-interface {p3, p1, p4}, Lz90;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    goto :goto_1

    .line 100
    :goto_2
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 101
    .line 102
    .line 103
    if-ne p4, v1, :cond_4

    .line 104
    .line 105
    return-object v1

    .line 106
    :cond_4
    :goto_3
    invoke-static {p0, p2}, Lku1;->a(Lkp;Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    return-object p4

    .line 110
    :goto_4
    invoke-static {p0, p2}, Lku1;->a(Lkp;Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    throw p1
.end method
