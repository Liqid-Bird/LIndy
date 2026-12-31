.class public final Llu;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public b0:Ljava/lang/Object;

.field public final synthetic c0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p3, p0, Llu;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Llu;->c0:Ljava/lang/Object;

    .line 4
    .line 5
    const/4 p1, 0x1

    .line 6
    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Llu;->Z:I

    .line 2
    .line 3
    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p1}, Llu;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Llu;

    .line 13
    .line 14
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Llu;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0

    .line 21
    :pswitch_0
    invoke-virtual {p0, p1}, Llu;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    check-cast p0, Llu;

    .line 26
    .line 27
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Llu;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0

    .line 34
    :pswitch_1
    invoke-virtual {p0, p1}, Llu;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    check-cast p0, Llu;

    .line 39
    .line 40
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Llu;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    return-object p0

    .line 47
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    iget v0, p0, Llu;->Z:I

    .line 2
    .line 3
    iget-object p0, p0, Llu;->c0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance v0, Llu;

    .line 9
    .line 10
    check-cast p0, Ltj1;

    .line 11
    .line 12
    const/4 v1, 0x2

    .line 13
    invoke-direct {v0, p0, p1, v1}, Llu;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 14
    .line 15
    .line 16
    return-object v0

    .line 17
    :pswitch_0
    new-instance v0, Llu;

    .line 18
    .line 19
    check-cast p0, Lr20;

    .line 20
    .line 21
    const/4 v1, 0x1

    .line 22
    invoke-direct {v0, p0, p1, v1}, Llu;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 23
    .line 24
    .line 25
    return-object v0

    .line 26
    :pswitch_1
    new-instance v0, Llu;

    .line 27
    .line 28
    check-cast p0, Lru;

    .line 29
    .line 30
    const/4 v1, 0x0

    .line 31
    invoke-direct {v0, p0, p1, v1}, Llu;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 32
    .line 33
    .line 34
    return-object v0

    .line 35
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 20

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    iget v0, v1, Llu;->Z:I

    .line 4
    .line 5
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    const/4 v4, 0x2

    .line 9
    iget-object v5, v1, Llu;->c0:Ljava/lang/Object;

    .line 10
    .line 11
    const/4 v6, 0x0

    .line 12
    packed-switch v0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    check-cast v5, Ltj1;

    .line 16
    .line 17
    iget-object v5, v5, Ltj1;->c:Lgk1;

    .line 18
    .line 19
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v7

    .line 23
    iget v0, v1, Llu;->a0:I

    .line 24
    .line 25
    const-string v8, "Cannot acquire the CameraGraph.Session"

    .line 26
    .line 27
    const/4 v9, 0x4

    .line 28
    const/4 v10, 0x3

    .line 29
    const-string v11, "CXCP"

    .line 30
    .line 31
    if-eqz v0, :cond_4

    .line 32
    .line 33
    if-eq v0, v3, :cond_3

    .line 34
    .line 35
    if-eq v0, v4, :cond_2

    .line 36
    .line 37
    if-eq v0, v10, :cond_1

    .line 38
    .line 39
    if-ne v0, v9, :cond_0

    .line 40
    .line 41
    :try_start_0
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    .line 43
    .line 44
    move-object/from16 v0, p1

    .line 45
    .line 46
    goto/16 :goto_7

    .line 47
    .line 48
    :catch_0
    move-exception v0

    .line 49
    goto/16 :goto_9

    .line 50
    .line 51
    :cond_0
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    goto/16 :goto_a

    .line 55
    .line 56
    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    goto/16 :goto_5

    .line 60
    .line 61
    :cond_2
    iget-object v0, v1, Llu;->b0:Ljava/lang/Object;

    .line 62
    .line 63
    move-object v2, v0

    .line 64
    check-cast v2, Ljava/lang/AutoCloseable;

    .line 65
    .line 66
    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 67
    .line 68
    .line 69
    move-object/from16 v0, p1

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :catchall_0
    move-exception v0

    .line 73
    move-object v3, v2

    .line 74
    move-object v2, v0

    .line 75
    goto :goto_2

    .line 76
    :cond_3
    :try_start_2
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_1

    .line 77
    .line 78
    .line 79
    move-object/from16 v0, p1

    .line 80
    .line 81
    goto :goto_0

    .line 82
    :catch_1
    move-exception v0

    .line 83
    goto :goto_3

    .line 84
    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    invoke-static {v11}, Lnf2;->e(Ljava/lang/String;)Z

    .line 88
    .line 89
    .line 90
    move-result v0

    .line 91
    if-eqz v0, :cond_5

    .line 92
    .line 93
    const-string v0, "UseCaseCameraRequestControlImpl#cancelFocusAndMeteringAsync"

    .line 94
    .line 95
    invoke-static {v11, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    .line 97
    .line 98
    :cond_5
    :try_start_3
    invoke-virtual {v5}, Lgk1;->a()Llf;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    iput v3, v1, Llu;->a0:I

    .line 103
    .line 104
    invoke-virtual {v0, v1}, Llf;->b(Lap;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    if-ne v0, v7, :cond_6

    .line 109
    .line 110
    goto :goto_6

    .line 111
    :cond_6
    :goto_0
    move-object v2, v0

    .line 112
    check-cast v2, Ljava/lang/AutoCloseable;
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_1

    .line 113
    .line 114
    :try_start_4
    move-object v0, v2

    .line 115
    check-cast v0, Lof;

    .line 116
    .line 117
    iput-object v2, v1, Llu;->b0:Ljava/lang/Object;

    .line 118
    .line 119
    iput v4, v1, Llu;->a0:I

    .line 120
    .line 121
    const-wide/16 v3, 0x0

    .line 122
    .line 123
    const/16 v12, 0x38

    .line 124
    .line 125
    invoke-static {v0, v3, v4, v12}, Lof;->d(Lof;JI)Lzm;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    if-ne v0, v7, :cond_7

    .line 130
    .line 131
    goto :goto_6

    .line 132
    :cond_7
    :goto_1
    check-cast v0, Lov;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 133
    .line 134
    :try_start_5
    invoke-static {v2, v6}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_5
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_1

    .line 135
    .line 136
    .line 137
    goto :goto_4

    .line 138
    :goto_2
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 139
    :catchall_1
    move-exception v0

    .line 140
    :try_start_7
    invoke-static {v3, v2}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 141
    .line 142
    .line 143
    throw v0
    :try_end_7
    .catch Ljava/util/concurrent/CancellationException; {:try_start_7 .. :try_end_7} :catch_1

    .line 144
    :goto_3
    invoke-static {v11}, Lnf2;->e(Ljava/lang/String;)Z

    .line 145
    .line 146
    .line 147
    move-result v2

    .line 148
    if-eqz v2, :cond_8

    .line 149
    .line 150
    invoke-static {v11, v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 151
    .line 152
    .line 153
    :cond_8
    sget-object v0, Ltj1;->l:Lzm;

    .line 154
    .line 155
    :goto_4
    iput-object v6, v1, Llu;->b0:Ljava/lang/Object;

    .line 156
    .line 157
    iput v10, v1, Llu;->a0:I

    .line 158
    .line 159
    invoke-interface {v0, v1}, Lov;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v0

    .line 163
    if-ne v0, v7, :cond_9

    .line 164
    .line 165
    goto :goto_6

    .line 166
    :cond_9
    :goto_5
    :try_start_8
    invoke-virtual {v5}, Lgk1;->a()Llf;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    iput v9, v1, Llu;->a0:I

    .line 171
    .line 172
    invoke-virtual {v0, v1}, Llf;->b(Lap;)Ljava/lang/Object;

    .line 173
    .line 174
    .line 175
    move-result-object v0

    .line 176
    if-ne v0, v7, :cond_a

    .line 177
    .line 178
    :goto_6
    move-object v6, v7

    .line 179
    goto :goto_a

    .line 180
    :cond_a
    :goto_7
    move-object v1, v0

    .line 181
    check-cast v1, Ljava/lang/AutoCloseable;
    :try_end_8
    .catch Ljava/util/concurrent/CancellationException; {:try_start_8 .. :try_end_8} :catch_0

    .line 182
    .line 183
    :try_start_9
    move-object v12, v1

    .line 184
    check-cast v12, Lof;

    .line 185
    .line 186
    sget-object v0, Lcf;->a:[Landroid/hardware/camera2/params/MeteringRectangle;

    .line 187
    .line 188
    invoke-static {v0}, La5;->b([Ljava/lang/Object;)Ljava/util/List;

    .line 189
    .line 190
    .line 191
    move-result-object v16

    .line 192
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 193
    .line 194
    .line 195
    move-result-object v17

    .line 196
    invoke-virtual/range {v17 .. v17}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 197
    .line 198
    .line 199
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 200
    .line 201
    .line 202
    move-result-object v18

    .line 203
    invoke-virtual/range {v18 .. v18}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 204
    .line 205
    .line 206
    const/16 v19, 0x7

    .line 207
    .line 208
    const/4 v13, 0x0

    .line 209
    const/4 v14, 0x0

    .line 210
    const/4 v15, 0x0

    .line 211
    invoke-static/range {v12 .. v19}, Lme;->a(Lof;Lz1;La2;Lr8;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lov;

    .line 212
    .line 213
    .line 214
    move-result-object v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 215
    :try_start_a
    invoke-static {v1, v6}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_a
    .catch Ljava/util/concurrent/CancellationException; {:try_start_a .. :try_end_a} :catch_0

    .line 216
    .line 217
    .line 218
    :goto_8
    move-object v6, v0

    .line 219
    goto :goto_a

    .line 220
    :catchall_2
    move-exception v0

    .line 221
    move-object v2, v0

    .line 222
    :try_start_b
    throw v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 223
    :catchall_3
    move-exception v0

    .line 224
    :try_start_c
    invoke-static {v1, v2}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 225
    .line 226
    .line 227
    throw v0
    :try_end_c
    .catch Ljava/util/concurrent/CancellationException; {:try_start_c .. :try_end_c} :catch_0

    .line 228
    :goto_9
    invoke-static {v11}, Lnf2;->e(Ljava/lang/String;)Z

    .line 229
    .line 230
    .line 231
    move-result v1

    .line 232
    if-eqz v1, :cond_b

    .line 233
    .line 234
    invoke-static {v11, v8, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 235
    .line 236
    .line 237
    :cond_b
    sget-object v0, Ltj1;->l:Lzm;

    .line 238
    .line 239
    goto :goto_8

    .line 240
    :goto_a
    return-object v6

    .line 241
    :pswitch_0
    check-cast v5, Lr20;

    .line 242
    .line 243
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 244
    .line 245
    .line 246
    move-result-object v7

    .line 247
    iget v0, v1, Llu;->a0:I

    .line 248
    .line 249
    if-eqz v0, :cond_e

    .line 250
    .line 251
    if-eq v0, v3, :cond_d

    .line 252
    .line 253
    if-ne v0, v4, :cond_c

    .line 254
    .line 255
    iget-object v0, v1, Llu;->b0:Ljava/lang/Object;

    .line 256
    .line 257
    move-object v1, v0

    .line 258
    check-cast v1, Ljava/io/FileInputStream;

    .line 259
    .line 260
    :try_start_d
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 261
    .line 262
    .line 263
    move-object/from16 v0, p1

    .line 264
    .line 265
    goto :goto_10

    .line 266
    :catchall_4
    move-exception v0

    .line 267
    move-object v2, v1

    .line 268
    :goto_b
    move-object v1, v0

    .line 269
    goto :goto_11

    .line 270
    :cond_c
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    goto/16 :goto_13

    .line 274
    .line 275
    :cond_d
    iget-object v0, v1, Llu;->b0:Ljava/lang/Object;

    .line 276
    .line 277
    move-object v2, v0

    .line 278
    check-cast v2, Ljava/io/FileInputStream;

    .line 279
    .line 280
    :try_start_e
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 281
    .line 282
    .line 283
    move-object/from16 v0, p1

    .line 284
    .line 285
    goto :goto_c

    .line 286
    :catchall_5
    move-exception v0

    .line 287
    move-object v8, v2

    .line 288
    move-object v2, v0

    .line 289
    goto :goto_e

    .line 290
    :cond_e
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 291
    .line 292
    .line 293
    :try_start_f
    new-instance v2, Ljava/io/FileInputStream;

    .line 294
    .line 295
    iget-object v0, v5, Lr20;->a:Ljava/io/File;

    .line 296
    .line 297
    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_f
    .catch Ljava/io/FileNotFoundException; {:try_start_f .. :try_end_f} :catch_2

    .line 298
    .line 299
    .line 300
    :try_start_10
    iput-object v2, v1, Llu;->b0:Ljava/lang/Object;

    .line 301
    .line 302
    iput v3, v1, Llu;->a0:I

    .line 303
    .line 304
    invoke-static {v2}, Lbj2;->k(Ljava/io/FileInputStream;)Las0;

    .line 305
    .line 306
    .line 307
    move-result-object v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    .line 308
    if-ne v0, v7, :cond_f

    .line 309
    .line 310
    goto :goto_f

    .line 311
    :cond_f
    :goto_c
    :try_start_11
    invoke-static {v2, v6}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_11
    .catch Ljava/io/FileNotFoundException; {:try_start_11 .. :try_end_11} :catch_2

    .line 312
    .line 313
    .line 314
    :goto_d
    move-object v6, v0

    .line 315
    goto :goto_13

    .line 316
    :goto_e
    :try_start_12
    throw v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_6

    .line 317
    :catchall_6
    move-exception v0

    .line 318
    :try_start_13
    invoke-static {v8, v2}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 319
    .line 320
    .line 321
    throw v0
    :try_end_13
    .catch Ljava/io/FileNotFoundException; {:try_start_13 .. :try_end_13} :catch_2

    .line 322
    :catch_2
    iget-object v0, v5, Lr20;->a:Ljava/io/File;

    .line 323
    .line 324
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 325
    .line 326
    .line 327
    move-result v0

    .line 328
    if-eqz v0, :cond_12

    .line 329
    .line 330
    :try_start_14
    new-instance v2, Ljava/io/FileInputStream;

    .line 331
    .line 332
    iget-object v0, v5, Lr20;->a:Ljava/io/File;

    .line 333
    .line 334
    invoke-direct {v2, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_3

    .line 335
    .line 336
    .line 337
    :try_start_15
    iput-object v2, v1, Llu;->b0:Ljava/lang/Object;

    .line 338
    .line 339
    iput v4, v1, Llu;->a0:I

    .line 340
    .line 341
    invoke-static {v2}, Lbj2;->k(Ljava/io/FileInputStream;)Las0;

    .line 342
    .line 343
    .line 344
    move-result-object v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    .line 345
    if-ne v0, v7, :cond_10

    .line 346
    .line 347
    :goto_f
    move-object v6, v7

    .line 348
    goto :goto_13

    .line 349
    :cond_10
    move-object v1, v2

    .line 350
    :goto_10
    :try_start_16
    invoke-static {v1, v6}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_3

    .line 351
    .line 352
    .line 353
    goto :goto_d

    .line 354
    :catch_3
    move-exception v0

    .line 355
    goto :goto_12

    .line 356
    :catchall_7
    move-exception v0

    .line 357
    goto :goto_b

    .line 358
    :goto_11
    :try_start_17
    throw v1
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_8

    .line 359
    :catchall_8
    move-exception v0

    .line 360
    :try_start_18
    invoke-static {v2, v1}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 361
    .line 362
    .line 363
    throw v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_3

    .line 364
    :goto_12
    instance-of v1, v0, Ljava/io/FileNotFoundException;

    .line 365
    .line 366
    if-eqz v1, :cond_11

    .line 367
    .line 368
    iget-object v1, v5, Lr20;->a:Ljava/io/File;

    .line 369
    .line 370
    invoke-virtual {v1}, Ljava/io/File;->getParent()Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    move-result-object v1

    .line 374
    check-cast v0, Ljava/io/FileNotFoundException;

    .line 375
    .line 376
    invoke-static {v1, v0}, Lwa2;->a(Ljava/lang/String;Ljava/io/FileNotFoundException;)Ljava/lang/Exception;

    .line 377
    .line 378
    .line 379
    move-result-object v0

    .line 380
    :cond_11
    throw v0

    .line 381
    :cond_12
    new-instance v0, Las0;

    .line 382
    .line 383
    invoke-direct {v0, v3}, Las0;-><init>(Z)V

    .line 384
    .line 385
    .line 386
    goto :goto_d

    .line 387
    :goto_13
    return-object v6

    .line 388
    :pswitch_1
    check-cast v5, Lru;

    .line 389
    .line 390
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 391
    .line 392
    .line 393
    move-result-object v7

    .line 394
    iget v0, v1, Llu;->a0:I

    .line 395
    .line 396
    if-eqz v0, :cond_15

    .line 397
    .line 398
    if-eq v0, v3, :cond_14

    .line 399
    .line 400
    if-ne v0, v4, :cond_13

    .line 401
    .line 402
    iget-object v0, v1, Llu;->b0:Ljava/lang/Object;

    .line 403
    .line 404
    check-cast v0, Ljava/lang/Throwable;

    .line 405
    .line 406
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 407
    .line 408
    .line 409
    move-object/from16 v1, p1

    .line 410
    .line 411
    goto :goto_17

    .line 412
    :cond_13
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 413
    .line 414
    .line 415
    goto :goto_19

    .line 416
    :cond_14
    :try_start_19
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_9

    .line 417
    .line 418
    .line 419
    move-object/from16 v0, p1

    .line 420
    .line 421
    goto :goto_14

    .line 422
    :catchall_9
    move-exception v0

    .line 423
    goto :goto_15

    .line 424
    :cond_15
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 425
    .line 426
    .line 427
    :try_start_1a
    iput v3, v1, Llu;->a0:I

    .line 428
    .line 429
    invoke-virtual {v5, v3, v1}, Lru;->g(ZLap;)Ljava/lang/Object;

    .line 430
    .line 431
    .line 432
    move-result-object v0

    .line 433
    if-ne v0, v7, :cond_16

    .line 434
    .line 435
    goto :goto_16

    .line 436
    :cond_16
    :goto_14
    check-cast v0, Lqb1;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_9

    .line 437
    .line 438
    goto :goto_18

    .line 439
    :goto_15
    invoke-virtual {v5}, Lru;->b()Lfa1;

    .line 440
    .line 441
    .line 442
    move-result-object v2

    .line 443
    iput-object v0, v1, Llu;->b0:Ljava/lang/Object;

    .line 444
    .line 445
    iput v4, v1, Llu;->a0:I

    .line 446
    .line 447
    invoke-virtual {v2}, Lfa1;->a()Ljava/lang/Integer;

    .line 448
    .line 449
    .line 450
    move-result-object v1

    .line 451
    if-ne v1, v7, :cond_17

    .line 452
    .line 453
    :goto_16
    move-object v6, v7

    .line 454
    goto :goto_19

    .line 455
    :cond_17
    :goto_17
    check-cast v1, Ljava/lang/Number;

    .line 456
    .line 457
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    .line 458
    .line 459
    .line 460
    move-result v1

    .line 461
    new-instance v2, Lc01;

    .line 462
    .line 463
    invoke-direct {v2, v0, v1}, Lc01;-><init>(Ljava/lang/Throwable;I)V

    .line 464
    .line 465
    .line 466
    move-object v0, v2

    .line 467
    :goto_18
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 468
    .line 469
    new-instance v6, Lbv0;

    .line 470
    .line 471
    invoke-direct {v6, v0, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 472
    .line 473
    .line 474
    :goto_19
    return-object v6

    .line 475
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
