.class public abstract Lvh2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Ln41;ZLn41;Lz90;)Ljava/lang/Object;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    instance-of v1, p3, Ld9;

    .line 3
    .line 4
    if-nez v1, :cond_0

    .line 5
    .line 6
    invoke-static {p3, p2, p0}, Lfi0;->wrapWithContinuationImpl(Lz90;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p2

    .line 10
    goto :goto_1

    .line 11
    :catchall_0
    move-exception p2

    .line 12
    goto :goto_0

    .line 13
    :catch_0
    move-exception p1

    .line 14
    goto :goto_3

    .line 15
    :cond_0
    const/4 v1, 0x2

    .line 16
    invoke-static {v1, p3}, Lth1;->b(ILjava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    invoke-interface {p3, p2, p0}, Lz90;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p2
    :try_end_0
    .catch Lzw; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    goto :goto_1

    .line 24
    :goto_0
    new-instance p3, Lcn;

    .line 25
    .line 26
    invoke-direct {p3, v0, p2}, Lcn;-><init>(ZLjava/lang/Throwable;)V

    .line 27
    .line 28
    .line 29
    move-object p2, p3

    .line 30
    :goto_1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p3

    .line 34
    if-ne p2, p3, :cond_1

    .line 35
    .line 36
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0

    .line 41
    :cond_1
    invoke-virtual {p0, p2}, Lej0;->T(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object p3

    .line 45
    sget-object v0, Ldt1;->b:Lmr1;

    .line 46
    .line 47
    if-ne p3, v0, :cond_2

    .line 48
    .line 49
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    return-object p0

    .line 54
    :cond_2
    invoke-virtual {p0}, Ln41;->i0()V

    .line 55
    .line 56
    .line 57
    instance-of v0, p3, Lcn;

    .line 58
    .line 59
    if-eqz v0, :cond_5

    .line 60
    .line 61
    if-nez p1, :cond_4

    .line 62
    .line 63
    move-object p1, p3

    .line 64
    check-cast p1, Lcn;

    .line 65
    .line 66
    iget-object p1, p1, Lcn;->a:Ljava/lang/Throwable;

    .line 67
    .line 68
    instance-of v0, p1, Lqg1;

    .line 69
    .line 70
    if-eqz v0, :cond_4

    .line 71
    .line 72
    check-cast p1, Lqg1;

    .line 73
    .line 74
    iget-object p1, p1, Lqg1;->V:Lrg1;

    .line 75
    .line 76
    if-ne p1, p0, :cond_4

    .line 77
    .line 78
    instance-of p0, p2, Lcn;

    .line 79
    .line 80
    if-nez p0, :cond_3

    .line 81
    .line 82
    goto :goto_2

    .line 83
    :cond_3
    check-cast p2, Lcn;

    .line 84
    .line 85
    iget-object p0, p2, Lcn;->a:Ljava/lang/Throwable;

    .line 86
    .line 87
    throw p0

    .line 88
    :cond_4
    check-cast p3, Lcn;

    .line 89
    .line 90
    iget-object p0, p3, Lcn;->a:Ljava/lang/Throwable;

    .line 91
    .line 92
    throw p0

    .line 93
    :cond_5
    invoke-static {p3}, Ldt1;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object p2

    .line 97
    :goto_2
    return-object p2

    .line 98
    :goto_3
    new-instance p2, Lcn;

    .line 99
    .line 100
    iget-object p1, p1, Lzw;->V:Ljava/lang/Throwable;

    .line 101
    .line 102
    invoke-direct {p2, v0, p1}, Lcn;-><init>(ZLjava/lang/Throwable;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {p0, p2}, Lej0;->S(Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    throw p1
.end method
