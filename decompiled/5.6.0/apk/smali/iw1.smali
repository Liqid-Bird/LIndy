.class public abstract Liw1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Lup;Lr00;Lxp;Lz90;I)Lqv;
    .locals 1

    .line 1
    and-int/lit8 v0, p4, 0x1

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p1, Lhz;->V:Lhz;

    .line 6
    .line 7
    :cond_0
    and-int/lit8 p4, p4, 0x2

    .line 8
    .line 9
    if-eqz p4, :cond_1

    .line 10
    .line 11
    sget-object p2, Lxp;->DEFAULT:Lxp;

    .line 12
    .line 13
    :cond_1
    invoke-static {p0, p1}, Lm92;->b(Lup;Lkp;)Lkp;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    sget-object p1, Lxp;->LAZY:Lxp;

    .line 21
    .line 22
    if-ne p2, p1, :cond_2

    .line 23
    .line 24
    new-instance p1, Lqk0;

    .line 25
    .line 26
    invoke-direct {p1, p0, p3}, Lqk0;-><init>(Lkp;Lz90;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_2
    new-instance p1, Lqv;

    .line 31
    .line 32
    const/4 p4, 0x1

    .line 33
    invoke-direct {p1, p0, p4}, Lj;-><init>(Lkp;Z)V

    .line 34
    .line 35
    .line 36
    :goto_0
    invoke-virtual {p1, p2, p1, p3}, Lj;->h0(Lxp;Lj;Lz90;)V

    .line 37
    .line 38
    .line 39
    return-object p1
.end method

.method public static b(Lup;Lkp;Lxp;Lz90;I)Lib1;
    .locals 1

    .line 1
    and-int/lit8 v0, p4, 0x1

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p1, Lhz;->V:Lhz;

    .line 6
    .line 7
    :cond_0
    and-int/lit8 p4, p4, 0x2

    .line 8
    .line 9
    if-eqz p4, :cond_1

    .line 10
    .line 11
    sget-object p2, Lxp;->DEFAULT:Lxp;

    .line 12
    .line 13
    :cond_1
    invoke-static {p0, p1}, Lm92;->b(Lup;Lkp;)Lkp;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    sget-object p1, Lxp;->LAZY:Lxp;

    .line 21
    .line 22
    if-ne p2, p1, :cond_2

    .line 23
    .line 24
    new-instance p1, Ltk0;

    .line 25
    .line 26
    invoke-direct {p1, p0, p3}, Ltk0;-><init>(Lkp;Lz90;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_2
    new-instance p1, Lib1;

    .line 31
    .line 32
    const/4 p4, 0x1

    .line 33
    invoke-direct {p1, p0, p4}, Lj;-><init>(Lkp;Z)V

    .line 34
    .line 35
    .line 36
    :goto_0
    invoke-virtual {p1, p2, p1, p3}, Lj;->h0(Lxp;Lj;Lz90;)V

    .line 37
    .line 38
    .line 39
    return-object p1
.end method

.method public static final c(Lkp;Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    .line 1
    invoke-interface {p2}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 6
    .line 7
    new-instance v2, Lpm;

    .line 8
    .line 9
    const/4 v3, 0x2

    .line 10
    invoke-direct {v2, v3}, Lpm;-><init>(I)V

    .line 11
    .line 12
    .line 13
    invoke-interface {p0, v1, v2}, Lkp;->i(Ljava/lang/Object;Lz90;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    check-cast v1, Ljava/lang/Boolean;

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-nez v1, :cond_0

    .line 24
    .line 25
    invoke-interface {v0, p0}, Lkp;->l(Lkp;)Lkp;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    goto :goto_0

    .line 30
    :cond_0
    const/4 v1, 0x0

    .line 31
    invoke-static {v0, p0, v1}, Lm92;->a(Lkp;Lkp;Z)Lkp;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    :goto_0
    invoke-static {p0}, Lte2;->a(Lkp;)V

    .line 36
    .line 37
    .line 38
    const/4 v1, 0x1

    .line 39
    if-ne p0, v0, :cond_1

    .line 40
    .line 41
    new-instance v0, Ln41;

    .line 42
    .line 43
    invoke-direct {v0, p0, p2}, Ln41;-><init>(Lkp;Lkotlin/coroutines/Continuation;)V

    .line 44
    .line 45
    .line 46
    invoke-static {v0, v1, v0, p1}, Lvh2;->a(Ln41;ZLn41;Lz90;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    goto :goto_1

    .line 51
    :cond_1
    sget-object v2, Lmo2;->a0:Lmo2;

    .line 52
    .line 53
    invoke-interface {p0, v2}, Lkp;->o(Ljp;)Lip;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    invoke-interface {v0, v2}, Lkp;->o(Ljp;)Lip;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-static {v4, v0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    const/4 v2, 0x0

    .line 66
    if-eqz v0, :cond_2

    .line 67
    .line 68
    new-instance v0, Lgi1;

    .line 69
    .line 70
    invoke-direct {v0, p0, p2}, Lgi1;-><init>(Lkp;Lkotlin/coroutines/Continuation;)V

    .line 71
    .line 72
    .line 73
    iget-object p0, v0, Lj;->Y:Lkp;

    .line 74
    .line 75
    invoke-static {p0, v2}, Lku1;->c(Lkp;Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p2

    .line 79
    :try_start_0
    invoke-static {v0, v1, v0, p1}, Lvh2;->a(Ln41;ZLn41;Lz90;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 83
    invoke-static {p0, p2}, Lku1;->a(Lkp;Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    move-object p0, p1

    .line 87
    goto :goto_1

    .line 88
    :catchall_0
    move-exception v0

    .line 89
    move-object p1, v0

    .line 90
    invoke-static {p0, p2}, Lku1;->a(Lkp;Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    throw p1

    .line 94
    :cond_2
    new-instance v5, Lbx;

    .line 95
    .line 96
    invoke-direct {v5, p0, p2}, Ln41;-><init>(Lkp;Lkotlin/coroutines/Continuation;)V

    .line 97
    .line 98
    .line 99
    invoke-static {p1, v5, v5}, Lcy1;->a(Lz90;Lj;Lj;)V

    .line 100
    .line 101
    .line 102
    :cond_3
    sget-object v4, Ld5;->a:Lsun/misc/Unsafe;

    .line 103
    .line 104
    sget-wide v6, Lbx;->a0:J

    .line 105
    .line 106
    invoke-virtual {v4, v5, v6, v7}, Lsun/misc/Unsafe;->getIntVolatile(Ljava/lang/Object;J)I

    .line 107
    .line 108
    .line 109
    move-result p0

    .line 110
    if-eqz p0, :cond_6

    .line 111
    .line 112
    if-ne p0, v3, :cond_5

    .line 113
    .line 114
    invoke-virtual {v5}, Lej0;->L()Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    invoke-static {p0}, Ldt1;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    instance-of p1, p0, Lcn;

    .line 123
    .line 124
    if-nez p1, :cond_4

    .line 125
    .line 126
    goto :goto_1

    .line 127
    :cond_4
    check-cast p0, Lcn;

    .line 128
    .line 129
    iget-object p0, p0, Lcn;->a:Ljava/lang/Throwable;

    .line 130
    .line 131
    throw p0

    .line 132
    :cond_5
    const-string p0, "Already suspended"

    .line 133
    .line 134
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    return-object v2

    .line 138
    :cond_6
    const/4 v8, 0x0

    .line 139
    const/4 v9, 0x1

    .line 140
    invoke-virtual/range {v4 .. v9}, Lsun/misc/Unsafe;->compareAndSwapInt(Ljava/lang/Object;JII)Z

    .line 141
    .line 142
    .line 143
    move-result p0

    .line 144
    if-eqz p0, :cond_3

    .line 145
    .line 146
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 147
    .line 148
    .line 149
    move-result-object p0

    .line 150
    :goto_1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    return-object p0
.end method
