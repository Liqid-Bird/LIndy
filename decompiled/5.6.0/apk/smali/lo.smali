.class public final Llo;
.super Lga;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final n0:Ly9;


# direct methods
.method public constructor <init>(ILy9;Ll90;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p3}, Lga;-><init>(ILl90;)V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Llo;->n0:Ly9;

    .line 5
    .line 6
    sget-object p0, Ly9;->SUSPEND:Ly9;

    .line 7
    .line 8
    if-eq p2, p0, :cond_1

    .line 9
    .line 10
    const/4 p0, 0x1

    .line 11
    if-lt p1, p0, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    const-string p0, "Buffered channel capacity must be at least 1, but "

    .line 15
    .line 16
    const-string p2, " was specified"

    .line 17
    .line 18
    invoke-static {p0, p2, p1}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    const/4 p0, 0x0

    .line 26
    throw p0

    .line 27
    :cond_1
    const-class p0, Lga;

    .line 28
    .line 29
    invoke-static {p0}, Ln01;->a(Ljava/lang/Class;)Lfl;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-virtual {p0}, Lfl;->b()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    new-instance p1, Ljava/lang/StringBuilder;

    .line 38
    .line 39
    const-string p2, "This implementation does not support suspension for senders, use "

    .line 40
    .line 41
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    const-string p0, " instead"

    .line 48
    .line 49
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 57
    .line 58
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw p1
.end method


# virtual methods
.method public final K(Ljava/lang/Object;Z)Ljava/lang/Object;
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Llo;->n0:Ly9;

    .line 4
    .line 5
    sget-object v2, Ly9;->DROP_LATEST:Ly9;

    .line 6
    .line 7
    const/4 v8, 0x0

    .line 8
    if-ne v1, v2, :cond_4

    .line 9
    .line 10
    invoke-super/range {p0 .. p1}, Lga;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    instance-of v2, v1, Lvk;

    .line 15
    .line 16
    if-eqz v2, :cond_3

    .line 17
    .line 18
    instance-of v2, v1, Luk;

    .line 19
    .line 20
    if-eqz v2, :cond_0

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_0
    if-eqz p2, :cond_2

    .line 24
    .line 25
    iget-object v0, v0, Lga;->W:Ll90;

    .line 26
    .line 27
    if-eqz v0, :cond_2

    .line 28
    .line 29
    move-object/from16 v3, p1

    .line 30
    .line 31
    invoke-static {v0, v3, v8}, Leg2;->b(Ll90;Ljava/lang/Object;Ldn;)Ldn;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    if-nez v0, :cond_1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    throw v0

    .line 39
    :cond_2
    :goto_0
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 40
    .line 41
    return-object v0

    .line 42
    :cond_3
    :goto_1
    return-object v1

    .line 43
    :cond_4
    move-object/from16 v3, p1

    .line 44
    .line 45
    sget-object v6, Lia;->d:Lmr1;

    .line 46
    .line 47
    sget-object v1, Lga;->c0:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 48
    .line 49
    invoke-virtual {v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    check-cast v1, Lxk;

    .line 54
    .line 55
    :cond_5
    :goto_2
    sget-object v2, Lga;->Y:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    .line 56
    .line 57
    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    .line 58
    .line 59
    .line 60
    move-result-wide v4

    .line 61
    const-wide v9, 0xfffffffffffffffL

    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    and-long/2addr v9, v4

    .line 67
    const/4 v2, 0x0

    .line 68
    invoke-virtual {v0, v4, v5, v2}, Lga;->t(JZ)Z

    .line 69
    .line 70
    .line 71
    move-result v7

    .line 72
    sget v11, Lia;->b:I

    .line 73
    .line 74
    int-to-long v12, v11

    .line 75
    div-long v4, v9, v12

    .line 76
    .line 77
    rem-long v14, v9, v12

    .line 78
    .line 79
    long-to-int v2, v14

    .line 80
    iget-wide v14, v1, Lc51;->Y:J

    .line 81
    .line 82
    cmp-long v14, v14, v4

    .line 83
    .line 84
    if-eqz v14, :cond_7

    .line 85
    .line 86
    invoke-virtual {v0, v4, v5, v1}, Lga;->h(JLxk;)Lxk;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    if-nez v4, :cond_6

    .line 91
    .line 92
    if-eqz v7, :cond_5

    .line 93
    .line 94
    invoke-virtual {v0}, Lga;->p()Ljava/lang/Throwable;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    new-instance v1, Luk;

    .line 99
    .line 100
    invoke-direct {v1, v0}, Luk;-><init>(Ljava/lang/Throwable;)V

    .line 101
    .line 102
    .line 103
    return-object v1

    .line 104
    :cond_6
    move-object v1, v4

    .line 105
    :cond_7
    move-wide v4, v9

    .line 106
    invoke-virtual/range {v0 .. v7}, Lga;->H(Lxk;ILjava/lang/Object;JLjava/lang/Object;Z)I

    .line 107
    .line 108
    .line 109
    move-result v9

    .line 110
    if-eqz v9, :cond_11

    .line 111
    .line 112
    const/4 v3, 0x1

    .line 113
    if-eq v9, v3, :cond_10

    .line 114
    .line 115
    const/4 v3, 0x2

    .line 116
    if-eq v9, v3, :cond_c

    .line 117
    .line 118
    const/4 v2, 0x3

    .line 119
    if-eq v9, v2, :cond_b

    .line 120
    .line 121
    const/4 v2, 0x4

    .line 122
    if-eq v9, v2, :cond_9

    .line 123
    .line 124
    const/4 v2, 0x5

    .line 125
    if-eq v9, v2, :cond_8

    .line 126
    .line 127
    goto :goto_3

    .line 128
    :cond_8
    invoke-virtual {v1}, Lfo;->a()V

    .line 129
    .line 130
    .line 131
    :goto_3
    move-object/from16 v3, p1

    .line 132
    .line 133
    goto :goto_2

    .line 134
    :cond_9
    invoke-virtual {v0}, Lga;->o()J

    .line 135
    .line 136
    .line 137
    move-result-wide v2

    .line 138
    cmp-long v2, v4, v2

    .line 139
    .line 140
    if-gez v2, :cond_a

    .line 141
    .line 142
    invoke-virtual {v1}, Lfo;->a()V

    .line 143
    .line 144
    .line 145
    :cond_a
    invoke-virtual {v0}, Lga;->p()Ljava/lang/Throwable;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    new-instance v1, Luk;

    .line 150
    .line 151
    invoke-direct {v1, v0}, Luk;-><init>(Ljava/lang/Throwable;)V

    .line 152
    .line 153
    .line 154
    return-object v1

    .line 155
    :cond_b
    const-string v0, "unexpected"

    .line 156
    .line 157
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 158
    .line 159
    .line 160
    return-object v8

    .line 161
    :cond_c
    if-eqz v7, :cond_d

    .line 162
    .line 163
    invoke-virtual {v1}, Lc51;->i()V

    .line 164
    .line 165
    .line 166
    invoke-virtual {v0}, Lga;->p()Ljava/lang/Throwable;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    new-instance v1, Luk;

    .line 171
    .line 172
    invoke-direct {v1, v0}, Luk;-><init>(Ljava/lang/Throwable;)V

    .line 173
    .line 174
    .line 175
    return-object v1

    .line 176
    :cond_d
    instance-of v3, v6, Lom1;

    .line 177
    .line 178
    if-eqz v3, :cond_e

    .line 179
    .line 180
    move-object v8, v6

    .line 181
    check-cast v8, Lom1;

    .line 182
    .line 183
    :cond_e
    if-eqz v8, :cond_f

    .line 184
    .line 185
    add-int v3, v2, v11

    .line 186
    .line 187
    invoke-interface {v8, v1, v3}, Lom1;->a(Lc51;I)V

    .line 188
    .line 189
    .line 190
    :cond_f
    iget-wide v3, v1, Lc51;->Y:J

    .line 191
    .line 192
    mul-long/2addr v3, v12

    .line 193
    int-to-long v1, v2

    .line 194
    add-long/2addr v3, v1

    .line 195
    invoke-virtual {v0, v3, v4}, Lga;->e(J)V

    .line 196
    .line 197
    .line 198
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 199
    .line 200
    return-object v0

    .line 201
    :cond_10
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 202
    .line 203
    return-object v0

    .line 204
    :cond_11
    invoke-virtual {v1}, Lfo;->a()V

    .line 205
    .line 206
    .line 207
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 208
    .line 209
    return-object v0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, p1, v0}, Llo;->K(Ljava/lang/Object;Z)Ljava/lang/Object;

    .line 3
    .line 4
    .line 5
    move-result-object p0

    .line 6
    return-object p0
.end method

.method public final m(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    .line 1
    const/4 p2, 0x1

    .line 2
    invoke-virtual {p0, p1, p2}, Llo;->K(Ljava/lang/Object;Z)Ljava/lang/Object;

    .line 3
    .line 4
    .line 5
    move-result-object p2

    .line 6
    instance-of p2, p2, Luk;

    .line 7
    .line 8
    if-eqz p2, :cond_1

    .line 9
    .line 10
    iget-object p2, p0, Lga;->W:Ll90;

    .line 11
    .line 12
    if-eqz p2, :cond_0

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    invoke-static {p2, p1, v0}, Leg2;->b(Ll90;Ljava/lang/Object;Ldn;)Ldn;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    invoke-virtual {p0}, Lga;->p()Ljava/lang/Throwable;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    invoke-static {p1, p0}, Lub2;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 26
    .line 27
    .line 28
    throw p1

    .line 29
    :cond_0
    invoke-virtual {p0}, Lga;->p()Ljava/lang/Throwable;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    throw p0

    .line 34
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 35
    .line 36
    return-object p0
.end method

.method public final w()Z
    .locals 1

    .line 1
    iget-object p0, p0, Llo;->n0:Ly9;

    .line 2
    .line 3
    sget-object v0, Ly9;->DROP_OLDEST:Ly9;

    .line 4
    .line 5
    if-ne p0, v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method
