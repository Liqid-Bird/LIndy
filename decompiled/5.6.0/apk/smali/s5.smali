.class public final synthetic Ls5;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ls5;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Ls5;->W:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method private final a()V
    .locals 0

    .line 1
    return-void
.end method

.method private final b()V
    .locals 3

    .line 1
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lhf0;

    .line 4
    .line 5
    iget-object v0, p0, Lhf0;->r0:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    const/4 v1, 0x0

    .line 9
    :try_start_0
    iput-object v1, p0, Lhf0;->t0:Lgf0;

    .line 10
    .line 11
    iget-object v2, p0, Lhf0;->s0:Lng0;

    .line 12
    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    iput-object v1, p0, Lhf0;->s0:Lng0;

    .line 16
    .line 17
    invoke-virtual {p0, v2}, Lhf0;->f(Lng0;)V

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catchall_0
    move-exception p0

    .line 22
    goto :goto_1

    .line 23
    :cond_0
    :goto_0
    monitor-exit v0

    .line 24
    return-void

    .line 25
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    throw p0
.end method

.method private final c()V
    .locals 4

    .line 1
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lol0;

    .line 4
    .line 5
    iget-object v0, p0, Lol0;->e:Lzi;

    .line 6
    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    invoke-virtual {p0}, Lol0;->g()V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lol0;->f:Lrl0;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    iget-object p0, p0, Lol0;->i:Ljava/util/HashSet;

    .line 18
    .line 19
    iget-object v1, v0, Lrl0;->a:Ljava/lang/Object;

    .line 20
    .line 21
    monitor-enter v1

    .line 22
    :try_start_0
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-eqz v2, :cond_1

    .line 31
    .line 32
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    check-cast v2, Lt7;

    .line 37
    .line 38
    iget-object v3, v0, Lrl0;->b:Ljava/util/HashMap;

    .line 39
    .line 40
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v3

    .line 44
    if-eqz v3, :cond_0

    .line 45
    .line 46
    iget-object v3, v0, Lrl0;->b:Ljava/util/HashMap;

    .line 47
    .line 48
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    check-cast v2, Lml0;

    .line 53
    .line 54
    invoke-virtual {v0, v2}, Lrl0;->k(Lml0;)V

    .line 55
    .line 56
    .line 57
    goto :goto_0

    .line 58
    :catchall_0
    move-exception p0

    .line 59
    goto :goto_1

    .line 60
    :cond_1
    monitor-exit v1

    .line 61
    return-void

    .line 62
    :goto_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    throw p0

    .line 64
    :cond_2
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget v0, p0, Ls5;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x2

    .line 5
    const/4 v3, 0x0

    .line 6
    const/4 v4, 0x1

    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    move v1, v3

    .line 19
    :goto_0
    if-ge v1, v0, :cond_0

    .line 20
    .line 21
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    add-int/lit8 v1, v1, 0x1

    .line 26
    .line 27
    check-cast v2, Ljava/util/concurrent/ExecutorService;

    .line 28
    .line 29
    invoke-interface {v2}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    :goto_1
    if-ge v3, v0, :cond_1

    .line 38
    .line 39
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    add-int/lit8 v3, v3, 0x1

    .line 44
    .line 45
    check-cast v1, Ljava/util/concurrent/ExecutorService;

    .line 46
    .line 47
    const-wide/16 v4, 0x1

    .line 48
    .line 49
    sget-object v2, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 50
    .line 51
    invoke-interface {v1, v4, v5, v2}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 52
    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_1
    return-void

    .line 56
    :pswitch_0
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast p0, Lif1;

    .line 59
    .line 60
    invoke-virtual {p0}, Lif1;->c()V

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :pswitch_1
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast p0, Le31;

    .line 67
    .line 68
    iget-object p0, p0, Le31;->X:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast p0, Lyx;

    .line 71
    .line 72
    if-eqz p0, :cond_2

    .line 73
    .line 74
    invoke-virtual {p0}, Ljava/util/AbstractMap;->values()Ljava/util/Collection;

    .line 75
    .line 76
    .line 77
    move-result-object p0

    .line 78
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-eqz v0, :cond_2

    .line 87
    .line 88
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    check-cast v0, Lke1;

    .line 93
    .line 94
    invoke-virtual {v0}, Lke1;->b()V

    .line 95
    .line 96
    .line 97
    goto :goto_2

    .line 98
    :cond_2
    return-void

    .line 99
    :pswitch_2
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast p0, Lsx0;

    .line 102
    .line 103
    iget-object v0, p0, Lsx0;->a0:Lam0;

    .line 104
    .line 105
    iget v1, p0, Lsx0;->W:I

    .line 106
    .line 107
    if-nez v1, :cond_3

    .line 108
    .line 109
    iput-boolean v4, p0, Lsx0;->X:Z

    .line 110
    .line 111
    sget-object v1, Ljl0;->ON_PAUSE:Ljl0;

    .line 112
    .line 113
    invoke-virtual {v0, v1}, Lam0;->e(Ljl0;)V

    .line 114
    .line 115
    .line 116
    :cond_3
    iget v1, p0, Lsx0;->V:I

    .line 117
    .line 118
    if-nez v1, :cond_4

    .line 119
    .line 120
    iget-boolean v1, p0, Lsx0;->X:Z

    .line 121
    .line 122
    if-eqz v1, :cond_4

    .line 123
    .line 124
    sget-object v1, Ljl0;->ON_STOP:Ljl0;

    .line 125
    .line 126
    invoke-virtual {v0, v1}, Lam0;->e(Ljl0;)V

    .line 127
    .line 128
    .line 129
    iput-boolean v4, p0, Lsx0;->Y:Z

    .line 130
    .line 131
    :cond_4
    return-void

    .line 132
    :pswitch_3
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 133
    .line 134
    check-cast p0, Ljx0;

    .line 135
    .line 136
    invoke-virtual {p0}, Laj1;->q()V

    .line 137
    .line 138
    .line 139
    return-void

    .line 140
    :pswitch_4
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 141
    .line 142
    check-cast p0, Llw0;

    .line 143
    .line 144
    invoke-virtual {p0, v3}, Llw0;->g(Z)V

    .line 145
    .line 146
    .line 147
    return-void

    .line 148
    :pswitch_5
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 149
    .line 150
    check-cast p0, Lbr0;

    .line 151
    .line 152
    iput-boolean v3, p0, Lbr0;->n:Z

    .line 153
    .line 154
    return-void

    .line 155
    :pswitch_6
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 156
    .line 157
    check-cast p0, Lat/noah/mindy_glass/LindyTile;

    .line 158
    .line 159
    sget v0, Lat/noah/mindy_glass/LindyTile;->V:I

    .line 160
    .line 161
    invoke-virtual {p0}, Lat/noah/mindy_glass/LindyTile;->a()V

    .line 162
    .line 163
    .line 164
    return-void

    .line 165
    :pswitch_7
    invoke-direct {p0}, Ls5;->c()V

    .line 166
    .line 167
    .line 168
    return-void

    .line 169
    :pswitch_8
    invoke-direct {p0}, Ls5;->b()V

    .line 170
    .line 171
    .line 172
    return-void

    .line 173
    :pswitch_9
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 174
    .line 175
    check-cast p0, Le70;

    .line 176
    .line 177
    const-string v0, "fetchFonts result is not OK. ("

    .line 178
    .line 179
    iget-object v1, p0, Le70;->c:Ljava/lang/Object;

    .line 180
    .line 181
    monitor-enter v1

    .line 182
    :try_start_0
    iget-object v4, p0, Le70;->g:Lib2;

    .line 183
    .line 184
    if-nez v4, :cond_5

    .line 185
    .line 186
    monitor-exit v1

    .line 187
    goto/16 :goto_9

    .line 188
    .line 189
    :catchall_0
    move-exception p0

    .line 190
    goto/16 :goto_b

    .line 191
    .line 192
    :cond_5
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 193
    :try_start_1
    invoke-virtual {p0}, Le70;->c()Ln70;

    .line 194
    .line 195
    .line 196
    move-result-object v1

    .line 197
    iget v4, v1, Ln70;->f:I

    .line 198
    .line 199
    if-ne v4, v2, :cond_6

    .line 200
    .line 201
    iget-object v2, p0, Le70;->c:Ljava/lang/Object;

    .line 202
    .line 203
    monitor-enter v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 204
    :try_start_2
    monitor-exit v2

    .line 205
    goto :goto_3

    .line 206
    :catchall_1
    move-exception v0

    .line 207
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 208
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 209
    :catchall_2
    move-exception v0

    .line 210
    goto/16 :goto_7

    .line 211
    .line 212
    :cond_6
    :goto_3
    if-nez v4, :cond_9

    .line 213
    .line 214
    :try_start_4
    const-string v0, "EmojiCompat.FontRequestEmojiCompatConfig.buildTypeface"

    .line 215
    .line 216
    sget v2, Lgh1;->a:I

    .line 217
    .line 218
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 219
    .line 220
    .line 221
    iget-object v0, p0, Le70;->a:Landroid/content/Context;

    .line 222
    .line 223
    filled-new-array {v1}, [Ln70;

    .line 224
    .line 225
    .line 226
    move-result-object v2

    .line 227
    sget-object v4, Lvh1;->a:Lsh2;

    .line 228
    .line 229
    const-string v4, "TypefaceCompat.createFromFontInfo"

    .line 230
    .line 231
    invoke-static {v4}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 232
    .line 233
    .line 234
    move-result-object v4

    .line 235
    invoke-static {v4}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    .line 236
    .line 237
    .line 238
    :try_start_5
    sget-object v4, Lvh1;->a:Lsh2;

    .line 239
    .line 240
    invoke-virtual {v4, v0, v2, v3}, Lsh2;->b(Landroid/content/Context;[Ln70;I)Landroid/graphics/Typeface;

    .line 241
    .line 242
    .line 243
    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 244
    :try_start_6
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 245
    .line 246
    .line 247
    iget-object v2, p0, Le70;->a:Landroid/content/Context;

    .line 248
    .line 249
    iget-object v1, v1, Ln70;->a:Landroid/net/Uri;

    .line 250
    .line 251
    invoke-static {v2, v1}, Lth2;->d(Landroid/content/Context;Landroid/net/Uri;)Ljava/nio/MappedByteBuffer;

    .line 252
    .line 253
    .line 254
    move-result-object v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 255
    if-eqz v1, :cond_8

    .line 256
    .line 257
    if-eqz v0, :cond_8

    .line 258
    .line 259
    :try_start_7
    const-string v2, "EmojiCompat.MetadataRepo.create"

    .line 260
    .line 261
    invoke-static {v2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 262
    .line 263
    .line 264
    new-instance v2, Lx0;

    .line 265
    .line 266
    invoke-static {v1}, Lyf2;->a(Ljava/nio/MappedByteBuffer;)Lfq0;

    .line 267
    .line 268
    .line 269
    move-result-object v1

    .line 270
    invoke-direct {v2, v0, v1}, Lx0;-><init>(Landroid/graphics/Typeface;Lfq0;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 271
    .line 272
    .line 273
    :try_start_8
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    .line 274
    .line 275
    .line 276
    :try_start_9
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 277
    .line 278
    .line 279
    iget-object v0, p0, Le70;->c:Ljava/lang/Object;

    .line 280
    .line 281
    monitor-enter v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 282
    :try_start_a
    iget-object v1, p0, Le70;->g:Lib2;

    .line 283
    .line 284
    if-eqz v1, :cond_7

    .line 285
    .line 286
    invoke-virtual {v1, v2}, Lib2;->b(Lx0;)V

    .line 287
    .line 288
    .line 289
    goto :goto_4

    .line 290
    :catchall_3
    move-exception v1

    .line 291
    goto :goto_5

    .line 292
    :cond_7
    :goto_4
    monitor-exit v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 293
    :try_start_b
    invoke-virtual {p0}, Le70;->b()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 294
    .line 295
    .line 296
    goto :goto_9

    .line 297
    :goto_5
    :try_start_c
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 298
    :try_start_d
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 299
    :catchall_4
    move-exception v0

    .line 300
    :try_start_e
    sget v1, Lgh1;->a:I

    .line 301
    .line 302
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 303
    .line 304
    .line 305
    throw v0

    .line 306
    :cond_8
    new-instance v0, Ljava/lang/RuntimeException;

    .line 307
    .line 308
    const-string v1, "Unable to open file."

    .line 309
    .line 310
    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 311
    .line 312
    .line 313
    throw v0

    .line 314
    :catchall_5
    move-exception v0

    .line 315
    goto :goto_6

    .line 316
    :catchall_6
    move-exception v0

    .line 317
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 318
    .line 319
    .line 320
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 321
    :goto_6
    :try_start_f
    sget v1, Lgh1;->a:I

    .line 322
    .line 323
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 324
    .line 325
    .line 326
    throw v0

    .line 327
    :cond_9
    new-instance v1, Ljava/lang/RuntimeException;

    .line 328
    .line 329
    new-instance v2, Ljava/lang/StringBuilder;

    .line 330
    .line 331
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 332
    .line 333
    .line 334
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 335
    .line 336
    .line 337
    const-string v0, ")"

    .line 338
    .line 339
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    .line 341
    .line 342
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v0

    .line 346
    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 347
    .line 348
    .line 349
    throw v1
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 350
    :goto_7
    iget-object v2, p0, Le70;->c:Ljava/lang/Object;

    .line 351
    .line 352
    monitor-enter v2

    .line 353
    :try_start_10
    iget-object v1, p0, Le70;->g:Lib2;

    .line 354
    .line 355
    if-eqz v1, :cond_a

    .line 356
    .line 357
    invoke-virtual {v1, v0}, Lib2;->a(Ljava/lang/Throwable;)V

    .line 358
    .line 359
    .line 360
    goto :goto_8

    .line 361
    :catchall_7
    move-exception p0

    .line 362
    goto :goto_a

    .line 363
    :cond_a
    :goto_8
    monitor-exit v2
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 364
    invoke-virtual {p0}, Le70;->b()V

    .line 365
    .line 366
    .line 367
    :goto_9
    return-void

    .line 368
    :goto_a
    :try_start_11
    monitor-exit v2
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    .line 369
    throw p0

    .line 370
    :goto_b
    :try_start_12
    monitor-exit v1
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 371
    throw p0

    .line 372
    :pswitch_a
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 373
    .line 374
    check-cast p0, Lg60;

    .line 375
    .line 376
    invoke-virtual {p0}, Lg60;->b()V

    .line 377
    .line 378
    .line 379
    :pswitch_b
    return-void

    .line 380
    :pswitch_c
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 381
    .line 382
    check-cast p0, Ln50;

    .line 383
    .line 384
    iget-object p0, p0, Ln50;->b:Lp50;

    .line 385
    .line 386
    iget-object p0, p0, Lp50;->f:Lio/flutter/embedding/engine/FlutterJNI;

    .line 387
    .line 388
    invoke-virtual {p0}, Lio/flutter/embedding/engine/FlutterJNI;->prefetchDefaultFontManager()V

    .line 389
    .line 390
    .line 391
    return-void

    .line 392
    :pswitch_d
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 393
    .line 394
    check-cast p0, Le8;

    .line 395
    .line 396
    iget-object p0, p0, Le8;->Y:Ljava/lang/Object;

    .line 397
    .line 398
    check-cast p0, Lyx;

    .line 399
    .line 400
    if-eqz p0, :cond_b

    .line 401
    .line 402
    invoke-virtual {p0}, Ljava/util/AbstractMap;->values()Ljava/util/Collection;

    .line 403
    .line 404
    .line 405
    move-result-object p0

    .line 406
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 407
    .line 408
    .line 409
    move-result-object p0

    .line 410
    :goto_c
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 411
    .line 412
    .line 413
    move-result v0

    .line 414
    if-eqz v0, :cond_b

    .line 415
    .line 416
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 417
    .line 418
    .line 419
    move-result-object v0

    .line 420
    check-cast v0, Lke1;

    .line 421
    .line 422
    invoke-virtual {v0}, Lke1;->b()V

    .line 423
    .line 424
    .line 425
    goto :goto_c

    .line 426
    :cond_b
    return-void

    .line 427
    :pswitch_e
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 428
    .line 429
    check-cast p0, Lwx;

    .line 430
    .line 431
    iput-boolean v4, p0, Lwx;->f:Z

    .line 432
    .line 433
    invoke-virtual {p0}, Lwx;->a()V

    .line 434
    .line 435
    .line 436
    return-void

    .line 437
    :pswitch_f
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 438
    .line 439
    check-cast p0, Liw;

    .line 440
    .line 441
    invoke-virtual {p0}, Liw;->b()V

    .line 442
    .line 443
    .line 444
    return-void

    .line 445
    :pswitch_10
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 446
    .line 447
    check-cast p0, Ljv;

    .line 448
    .line 449
    iput-boolean v4, p0, Ljv;->j:Z

    .line 450
    .line 451
    invoke-virtual {p0}, Ljv;->a()V

    .line 452
    .line 453
    .line 454
    return-void

    .line 455
    :pswitch_11
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 456
    .line 457
    check-cast p0, Lqe1;

    .line 458
    .line 459
    invoke-virtual {p0}, Lqe1;->close()V

    .line 460
    .line 461
    .line 462
    return-void

    .line 463
    :pswitch_12
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 464
    .line 465
    check-cast p0, Lqt;

    .line 466
    .line 467
    iget-object v0, p0, Lqt;->a:Ljava/util/concurrent/ExecutorService;

    .line 468
    .line 469
    iget-object v1, p0, Lqt;->b:Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 470
    .line 471
    iget-object v2, p0, Lqt;->c:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 472
    .line 473
    invoke-virtual {v2, v3, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 474
    .line 475
    .line 476
    move-result v4

    .line 477
    if-eqz v4, :cond_e

    .line 478
    .line 479
    const/16 v4, 0xa

    .line 480
    .line 481
    :try_start_13
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->poll()Ljava/lang/Object;

    .line 482
    .line 483
    .line 484
    move-result-object v5

    .line 485
    check-cast v5, Ljava/lang/Runnable;

    .line 486
    .line 487
    if-eqz v5, :cond_c

    .line 488
    .line 489
    invoke-interface {v5}, Ljava/lang/Runnable;->run()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_8

    .line 490
    .line 491
    .line 492
    goto :goto_d

    .line 493
    :catchall_8
    move-exception v5

    .line 494
    goto :goto_e

    .line 495
    :cond_c
    :goto_d
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 496
    .line 497
    .line 498
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    .line 499
    .line 500
    .line 501
    move-result v1

    .line 502
    if-nez v1, :cond_e

    .line 503
    .line 504
    new-instance v1, Ls5;

    .line 505
    .line 506
    invoke-direct {v1, v4, p0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 507
    .line 508
    .line 509
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 510
    .line 511
    .line 512
    goto :goto_f

    .line 513
    :goto_e
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 514
    .line 515
    .line 516
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    .line 517
    .line 518
    .line 519
    move-result v1

    .line 520
    if-nez v1, :cond_d

    .line 521
    .line 522
    new-instance v1, Ls5;

    .line 523
    .line 524
    invoke-direct {v1, v4, p0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 525
    .line 526
    .line 527
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 528
    .line 529
    .line 530
    :cond_d
    throw v5

    .line 531
    :cond_e
    :goto_f
    return-void

    .line 532
    :pswitch_13
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 533
    .line 534
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;

    .line 535
    .line 536
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;->$r8$lambda$jARvyOoIjsftj6YUKJyjuXIVkpY(Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;)V

    .line 537
    .line 538
    .line 539
    return-void

    .line 540
    :pswitch_14
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 541
    .line 542
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;

    .line 543
    .line 544
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;->$r8$lambda$vcaMDUUzv8I9b2oK0q8enPFn_gQ(Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;)V

    .line 545
    .line 546
    .line 547
    return-void

    .line 548
    :pswitch_15
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 549
    .line 550
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;

    .line 551
    .line 552
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;->$r8$lambda$XT5K_AZvAW1ghUnM_MzUj7fBAsk(Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;)V

    .line 553
    .line 554
    .line 555
    return-void

    .line 556
    :pswitch_16
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 557
    .line 558
    check-cast p0, Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;

    .line 559
    .line 560
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;->$r8$lambda$vkKC_qUqVF9-wOBsyy-_S1A6Hoo(Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;)V

    .line 561
    .line 562
    .line 563
    return-void

    .line 564
    :pswitch_17
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 565
    .line 566
    check-cast p0, Lun;

    .line 567
    .line 568
    invoke-static {p0}, Lun;->d(Lun;)V

    .line 569
    .line 570
    .line 571
    return-void

    .line 572
    :pswitch_18
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 573
    .line 574
    check-cast p0, Lon;

    .line 575
    .line 576
    iget-object v0, p0, Lon;->W:Ljava/lang/Runnable;

    .line 577
    .line 578
    if-eqz v0, :cond_f

    .line 579
    .line 580
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 581
    .line 582
    .line 583
    iput-object v1, p0, Lon;->W:Ljava/lang/Runnable;

    .line 584
    .line 585
    :cond_f
    return-void

    .line 586
    :pswitch_19
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 587
    .line 588
    check-cast p0, Ljava/lang/Runnable;

    .line 589
    .line 590
    const/4 v0, -0x3

    .line 591
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    .line 592
    .line 593
    .line 594
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 595
    .line 596
    .line 597
    return-void

    .line 598
    :pswitch_1a
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 599
    .line 600
    check-cast p0, Lhd;

    .line 601
    .line 602
    new-instance v0, Lf1;

    .line 603
    .line 604
    invoke-direct {v0, p0, v1, v2}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 605
    .line 606
    .line 607
    sget-object p0, Lhz;->V:Lhz;

    .line 608
    .line 609
    invoke-static {p0, v0}, Llw1;->a(Lkp;Lz90;)Ljava/lang/Object;

    .line 610
    .line 611
    .line 612
    return-void

    .line 613
    :pswitch_1b
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 614
    .line 615
    check-cast p0, Ltc;

    .line 616
    .line 617
    iget-object p0, p0, Ltc;->e:Lwo;

    .line 618
    .line 619
    invoke-static {p0}, Lu92;->b(Lup;)V

    .line 620
    .line 621
    .line 622
    return-void

    .line 623
    :pswitch_1c
    iget-object p0, p0, Ls5;->W:Ljava/lang/Object;

    .line 624
    .line 625
    check-cast p0, Lu5;

    .line 626
    .line 627
    iget-object p0, p0, Lu5;->a:Lwo;

    .line 628
    .line 629
    invoke-static {p0}, Lu92;->b(Lup;)V

    .line 630
    .line 631
    .line 632
    return-void

    .line 633
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
