.class public final Lpj1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public Z:Ljava/lang/Object;

.field public a0:Ljava/util/List;

.field public b0:Ljava/util/List;

.field public c0:Lxn0;

.field public d0:Lz1;

.field public e0:J

.field public f0:I

.field public final synthetic g0:Ltj1;

.field public final synthetic h0:Ljava/util/List;

.field public final synthetic i0:Ljava/util/List;

.field public final synthetic j0:Ljava/util/List;

.field public final synthetic k0:Lxn0;

.field public final synthetic l0:Lz1;

.field public final synthetic m0:J


# direct methods
.method public constructor <init>(Ltj1;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;JLkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lpj1;->g0:Ltj1;

    .line 2
    .line 3
    iput-object p2, p0, Lpj1;->h0:Ljava/util/List;

    .line 4
    .line 5
    iput-object p3, p0, Lpj1;->i0:Ljava/util/List;

    .line 6
    .line 7
    iput-object p4, p0, Lpj1;->j0:Ljava/util/List;

    .line 8
    .line 9
    iput-object p5, p0, Lpj1;->k0:Lxn0;

    .line 10
    .line 11
    iput-object p6, p0, Lpj1;->l0:Lz1;

    .line 12
    .line 13
    iput-wide p7, p0, Lpj1;->m0:J

    .line 14
    .line 15
    const/4 p1, 0x1

    .line 16
    invoke-direct {p0, p1, p9}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lpj1;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lpj1;

    .line 8
    .line 9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lpj1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10

    .line 1
    new-instance v0, Lpj1;

    .line 2
    .line 3
    iget-object v6, p0, Lpj1;->l0:Lz1;

    .line 4
    .line 5
    iget-wide v7, p0, Lpj1;->m0:J

    .line 6
    .line 7
    iget-object v1, p0, Lpj1;->g0:Ltj1;

    .line 8
    .line 9
    iget-object v2, p0, Lpj1;->h0:Ljava/util/List;

    .line 10
    .line 11
    iget-object v3, p0, Lpj1;->i0:Ljava/util/List;

    .line 12
    .line 13
    iget-object v4, p0, Lpj1;->j0:Ljava/util/List;

    .line 14
    .line 15
    iget-object v5, p0, Lpj1;->k0:Lxn0;

    .line 16
    .line 17
    move-object v9, p1

    .line 18
    invoke-direct/range {v0 .. v9}, Lpj1;-><init>(Ltj1;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;JLkotlin/coroutines/Continuation;)V

    .line 19
    .line 20
    .line 21
    return-object v0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 16

    .line 1
    move-object/from16 v12, p0

    .line 2
    .line 3
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v13

    .line 7
    iget v0, v12, Lpj1;->f0:I

    .line 8
    .line 9
    const/4 v1, 0x2

    .line 10
    const/4 v2, 0x1

    .line 11
    const-string v14, "CXCP"

    .line 12
    .line 13
    const/4 v8, 0x0

    .line 14
    if-eqz v0, :cond_3

    .line 15
    .line 16
    if-eq v0, v2, :cond_1

    .line 17
    .line 18
    if-ne v0, v1, :cond_0

    .line 19
    .line 20
    iget-object v0, v12, Lpj1;->Z:Ljava/lang/Object;

    .line 21
    .line 22
    move-object v1, v0

    .line 23
    check-cast v1, Ljava/lang/AutoCloseable;

    .line 24
    .line 25
    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    .line 27
    .line 28
    move-object/from16 v0, p1

    .line 29
    .line 30
    goto/16 :goto_4

    .line 31
    .line 32
    :catchall_0
    move-exception v0

    .line 33
    move-object v15, v1

    .line 34
    :goto_0
    move-object v1, v0

    .line 35
    goto/16 :goto_5

    .line 36
    .line 37
    :cond_0
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 38
    .line 39
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    return-object v8

    .line 43
    :cond_1
    iget-wide v2, v12, Lpj1;->e0:J

    .line 44
    .line 45
    iget-object v0, v12, Lpj1;->d0:Lz1;

    .line 46
    .line 47
    iget-object v4, v12, Lpj1;->c0:Lxn0;

    .line 48
    .line 49
    iget-object v5, v12, Lpj1;->b0:Ljava/util/List;

    .line 50
    .line 51
    iget-object v6, v12, Lpj1;->a0:Ljava/util/List;

    .line 52
    .line 53
    iget-object v7, v12, Lpj1;->Z:Ljava/lang/Object;

    .line 54
    .line 55
    check-cast v7, Ljava/util/List;

    .line 56
    .line 57
    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    .line 58
    .line 59
    .line 60
    move-wide v9, v2

    .line 61
    move-object v3, v0

    .line 62
    move-object/from16 v0, p1

    .line 63
    .line 64
    :cond_2
    move-object v2, v5

    .line 65
    move-object v5, v4

    .line 66
    goto :goto_1

    .line 67
    :catch_0
    move-exception v0

    .line 68
    goto/16 :goto_6

    .line 69
    .line 70
    :cond_3
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    invoke-static {v14}, Lnf2;->e(Ljava/lang/String;)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-eqz v0, :cond_4

    .line 78
    .line 79
    const-string v0, "UseCaseCameraRequestControlImpl#startFocusAndMeteringAsync"

    .line 80
    .line 81
    invoke-static {v14, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    .line 83
    .line 84
    :cond_4
    iget-object v0, v12, Lpj1;->g0:Ltj1;

    .line 85
    .line 86
    iget-object v7, v12, Lpj1;->h0:Ljava/util/List;

    .line 87
    .line 88
    iget-object v6, v12, Lpj1;->i0:Ljava/util/List;

    .line 89
    .line 90
    iget-object v5, v12, Lpj1;->j0:Ljava/util/List;

    .line 91
    .line 92
    iget-object v4, v12, Lpj1;->k0:Lxn0;

    .line 93
    .line 94
    iget-object v3, v12, Lpj1;->l0:Lz1;

    .line 95
    .line 96
    iget-wide v9, v12, Lpj1;->m0:J

    .line 97
    .line 98
    :try_start_2
    iget-object v0, v0, Ltj1;->c:Lgk1;

    .line 99
    .line 100
    invoke-virtual {v0}, Lgk1;->a()Llf;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    iput-object v7, v12, Lpj1;->Z:Ljava/lang/Object;

    .line 105
    .line 106
    iput-object v6, v12, Lpj1;->a0:Ljava/util/List;

    .line 107
    .line 108
    iput-object v5, v12, Lpj1;->b0:Ljava/util/List;

    .line 109
    .line 110
    iput-object v4, v12, Lpj1;->c0:Lxn0;

    .line 111
    .line 112
    iput-object v3, v12, Lpj1;->d0:Lz1;

    .line 113
    .line 114
    iput-wide v9, v12, Lpj1;->e0:J

    .line 115
    .line 116
    iput v2, v12, Lpj1;->f0:I

    .line 117
    .line 118
    invoke-virtual {v0, v12}, Llf;->b(Lap;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    if-ne v0, v13, :cond_2

    .line 123
    .line 124
    goto :goto_3

    .line 125
    :goto_1
    move-object v15, v0

    .line 126
    check-cast v15, Ljava/lang/AutoCloseable;
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_0

    .line 127
    .line 128
    :try_start_3
    move-object v0, v15

    .line 129
    check-cast v0, Lof;

    .line 130
    .line 131
    iput-object v15, v12, Lpj1;->Z:Ljava/lang/Object;

    .line 132
    .line 133
    iput-object v8, v12, Lpj1;->a0:Ljava/util/List;

    .line 134
    .line 135
    iput-object v8, v12, Lpj1;->b0:Ljava/util/List;

    .line 136
    .line 137
    iput-object v8, v12, Lpj1;->c0:Lxn0;

    .line 138
    .line 139
    iput-object v8, v12, Lpj1;->d0:Lz1;

    .line 140
    .line 141
    iput v1, v12, Lpj1;->f0:I

    .line 142
    .line 143
    const/16 v1, 0x1c07

    .line 144
    .line 145
    and-int/lit8 v4, v1, 0x8

    .line 146
    .line 147
    if-eqz v4, :cond_5

    .line 148
    .line 149
    move-object v7, v8

    .line 150
    :cond_5
    and-int/lit8 v4, v1, 0x10

    .line 151
    .line 152
    if-eqz v4, :cond_6

    .line 153
    .line 154
    move-object v6, v8

    .line 155
    :cond_6
    and-int/lit8 v4, v1, 0x20

    .line 156
    .line 157
    if-eqz v4, :cond_7

    .line 158
    .line 159
    move-object v2, v8

    .line 160
    :cond_7
    and-int/lit16 v1, v1, 0x200

    .line 161
    .line 162
    if-eqz v1, :cond_8

    .line 163
    .line 164
    move-object v3, v8

    .line 165
    :cond_8
    iget-object v1, v0, Lof;->V:Lgs0;

    .line 166
    .line 167
    invoke-virtual {v1}, Lgs0;->a()Z

    .line 168
    .line 169
    .line 170
    move-result v1

    .line 171
    if-nez v1, :cond_9

    .line 172
    .line 173
    iget-object v0, v0, Lof;->X:Lcp;

    .line 174
    .line 175
    new-instance v1, Ljava/lang/Long;

    .line 176
    .line 177
    invoke-direct {v1, v9, v10}, Ljava/lang/Long;-><init>(J)V

    .line 178
    .line 179
    .line 180
    new-instance v11, Ljava/lang/Long;

    .line 181
    .line 182
    invoke-direct {v11, v9, v10}, Ljava/lang/Long;-><init>(J)V

    .line 183
    .line 184
    .line 185
    move-object v10, v1

    .line 186
    move-object v1, v7

    .line 187
    move-object v7, v3

    .line 188
    move-object v3, v2

    .line 189
    move-object v2, v6

    .line 190
    const/4 v6, 0x0

    .line 191
    const/4 v4, 0x0

    .line 192
    const/16 v9, 0x3c

    .line 193
    .line 194
    invoke-virtual/range {v0 .. v12}, Lcp;->a(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lxn0;Lxn0;Lz1;Ll90;ILjava/lang/Long;Ljava/lang/Long;Lap;)Ljava/lang/Object;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    goto :goto_2

    .line 199
    :cond_9
    const-string v1, "Cannot call lock3A on "

    .line 200
    .line 201
    const-string v2, " after close."

    .line 202
    .line 203
    invoke-static {v1, v0, v2}, Lb5;->p(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 204
    .line 205
    .line 206
    move-object v0, v8

    .line 207
    :goto_2
    if-ne v0, v13, :cond_a

    .line 208
    .line 209
    :goto_3
    return-object v13

    .line 210
    :cond_a
    move-object v1, v15

    .line 211
    :goto_4
    :try_start_4
    check-cast v0, Lov;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 212
    .line 213
    :try_start_5
    invoke-static {v1, v8}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_5
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_0

    .line 214
    .line 215
    .line 216
    return-object v0

    .line 217
    :catchall_1
    move-exception v0

    .line 218
    goto/16 :goto_0

    .line 219
    .line 220
    :goto_5
    :try_start_6
    throw v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 221
    :catchall_2
    move-exception v0

    .line 222
    :try_start_7
    invoke-static {v15, v1}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 223
    .line 224
    .line 225
    throw v0
    :try_end_7
    .catch Ljava/util/concurrent/CancellationException; {:try_start_7 .. :try_end_7} :catch_0

    .line 226
    :goto_6
    invoke-static {v14}, Lnf2;->e(Ljava/lang/String;)Z

    .line 227
    .line 228
    .line 229
    move-result v1

    .line 230
    if-eqz v1, :cond_b

    .line 231
    .line 232
    const-string v1, "Cannot acquire the CameraGraph.Session"

    .line 233
    .line 234
    invoke-static {v14, v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    .line 236
    .line 237
    :cond_b
    sget-object v0, Ltj1;->l:Lzm;

    .line 238
    .line 239
    return-object v0
.end method
