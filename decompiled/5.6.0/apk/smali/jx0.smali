.class public final Ljx0;
.super Laj1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final x:Lhx0;

.field public static final y:Ljava/util/concurrent/ScheduledExecutorService;


# instance fields
.field public q:Lix0;

.field public r:Ljava/util/concurrent/Executor;

.field public s:Lv51;

.field public t:Lxg0;

.field public u:Lke1;

.field public v:Lve1;

.field public w:Lw51;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lhx0;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ljx0;->x:Lhx0;

    .line 7
    .line 8
    invoke-static {}, Loo0;->c()Ljava/util/concurrent/ScheduledExecutorService;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    sput-object v0, Ljx0;->y:Ljava/util/concurrent/ScheduledExecutorService;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final B(Landroid/graphics/Rect;)V
    .locals 3

    .line 1
    iput-object p1, p0, Laj1;->k:Landroid/graphics/Rect;

    .line 2
    .line 3
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-object v0, p0, Ljx0;->u:Lke1;

    .line 8
    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Laj1;->n(Lvf;)Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    invoke-virtual {p0, p1, v1}, Laj1;->i(Lvf;Z)I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    iget-object p0, p0, Laj1;->h:Lbk1;

    .line 22
    .line 23
    check-cast p0, Ltf0;

    .line 24
    .line 25
    sget-object v1, Ltf0;->q:Lf7;

    .line 26
    .line 27
    const/4 v2, -0x1

    .line 28
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-interface {p0, v1, v2}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    check-cast p0, Ljava/lang/Integer;

    .line 37
    .line 38
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    new-instance v1, Lie1;

    .line 43
    .line 44
    invoke-direct {v1, v0, p1, p0}, Lie1;-><init>(Lke1;II)V

    .line 45
    .line 46
    .line 47
    invoke-static {v1}, Lnh2;->c(Ljava/lang/Runnable;)V

    .line 48
    .line 49
    .line 50
    :cond_0
    return-void
.end method

.method public final F()V
    .locals 3

    .line 1
    iget-object v0, p0, Ljx0;->w:Lw51;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {v0}, Lw51;->b()V

    .line 7
    .line 8
    .line 9
    iput-object v1, p0, Ljx0;->w:Lw51;

    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Ljx0;->t:Lxg0;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-virtual {v0}, Lnv;->a()V

    .line 16
    .line 17
    .line 18
    iput-object v1, p0, Ljx0;->t:Lxg0;

    .line 19
    .line 20
    :cond_1
    iget-object v0, p0, Ljx0;->u:Lke1;

    .line 21
    .line 22
    if-eqz v0, :cond_2

    .line 23
    .line 24
    invoke-virtual {v0}, Lke1;->b()V

    .line 25
    .line 26
    .line 27
    iput-object v1, p0, Ljx0;->u:Lke1;

    .line 28
    .line 29
    :cond_2
    iget-object v0, p0, Ljx0;->v:Lve1;

    .line 30
    .line 31
    if-eqz v0, :cond_3

    .line 32
    .line 33
    iget-object v2, v0, Lve1;->a:Ljava/lang/Object;

    .line 34
    .line 35
    monitor-enter v2

    .line 36
    :try_start_0
    iput-object v1, v0, Lve1;->l:Lwj;

    .line 37
    .line 38
    iput-object v1, v0, Lve1;->m:Lfe0;

    .line 39
    .line 40
    monitor-exit v2

    .line 41
    goto :goto_0

    .line 42
    :catchall_0
    move-exception p0

    .line 43
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    throw p0

    .line 45
    :cond_3
    :goto_0
    iput-object v1, p0, Ljx0;->v:Lve1;

    .line 46
    .line 47
    return-void
.end method

.method public final G(Lix0;)V
    .locals 1

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ljx0;->q:Lix0;

    .line 5
    .line 6
    sget-object p1, Ljx0;->y:Ljava/util/concurrent/ScheduledExecutorService;

    .line 7
    .line 8
    iput-object p1, p0, Ljx0;->r:Ljava/util/concurrent/Executor;

    .line 9
    .line 10
    invoke-virtual {p0}, Laj1;->c()Landroid/util/Size;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    iget-object p1, p0, Laj1;->h:Lbk1;

    .line 17
    .line 18
    check-cast p1, Lkx0;

    .line 19
    .line 20
    iget-object v0, p0, Laj1;->i:Lh8;

    .line 21
    .line 22
    invoke-virtual {p0, p1, v0}, Ljx0;->H(Lkx0;Lh8;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p0}, Laj1;->q()V

    .line 26
    .line 27
    .line 28
    :cond_0
    invoke-virtual {p0}, Laj1;->p()V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public final H(Lkx0;Lh8;)V
    .locals 14

    .line 1
    move-object/from16 v3, p2

    .line 2
    .line 3
    const/4 v0, -0x1

    .line 4
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 5
    .line 6
    .line 7
    move-result-object v10

    .line 8
    invoke-static {}, Lnh2;->a()V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p0}, Ljx0;->F()V

    .line 19
    .line 20
    .line 21
    iget-object v1, p0, Ljx0;->u:Lke1;

    .line 22
    .line 23
    const/4 v11, 0x0

    .line 24
    const/4 v12, 0x1

    .line 25
    if-nez v1, :cond_0

    .line 26
    .line 27
    move v1, v12

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    move v1, v11

    .line 30
    :goto_0
    const/4 v2, 0x0

    .line 31
    invoke-static {v2, v1}, Lng2;->f(Ljava/lang/String;Z)V

    .line 32
    .line 33
    .line 34
    new-instance v1, Lke1;

    .line 35
    .line 36
    iget-object v4, p0, Laj1;->l:Landroid/graphics/Matrix;

    .line 37
    .line 38
    invoke-interface {v0}, Lvf;->i()Z

    .line 39
    .line 40
    .line 41
    move-result v5

    .line 42
    iget-object v6, v3, Lh8;->a:Landroid/util/Size;

    .line 43
    .line 44
    iget-object v7, p0, Laj1;->k:Landroid/graphics/Rect;

    .line 45
    .line 46
    if-eqz v7, :cond_1

    .line 47
    .line 48
    move-object v6, v7

    .line 49
    goto :goto_1

    .line 50
    :cond_1
    if-eqz v6, :cond_2

    .line 51
    .line 52
    new-instance v2, Landroid/graphics/Rect;

    .line 53
    .line 54
    invoke-virtual {v6}, Landroid/util/Size;->getWidth()I

    .line 55
    .line 56
    .line 57
    move-result v7

    .line 58
    invoke-virtual {v6}, Landroid/util/Size;->getHeight()I

    .line 59
    .line 60
    .line 61
    move-result v6

    .line 62
    invoke-direct {v2, v11, v11, v7, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 63
    .line 64
    .line 65
    :cond_2
    move-object v6, v2

    .line 66
    :goto_1
    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    invoke-virtual {p0, v0}, Laj1;->n(Lvf;)Z

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    invoke-virtual {p0, v0, v2}, Laj1;->i(Lvf;Z)I

    .line 74
    .line 75
    .line 76
    move-result v7

    .line 77
    iget-object v2, p0, Laj1;->h:Lbk1;

    .line 78
    .line 79
    check-cast v2, Ltf0;

    .line 80
    .line 81
    sget-object v13, Ltf0;->q:Lf7;

    .line 82
    .line 83
    invoke-interface {v2, v13, v10}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v2

    .line 87
    check-cast v2, Ljava/lang/Integer;

    .line 88
    .line 89
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 90
    .line 91
    .line 92
    move-result v8

    .line 93
    invoke-interface {v0}, Lvf;->i()Z

    .line 94
    .line 95
    .line 96
    move-result v2

    .line 97
    if-eqz v2, :cond_3

    .line 98
    .line 99
    invoke-virtual {p0, v0}, Laj1;->n(Lvf;)Z

    .line 100
    .line 101
    .line 102
    move-result v0

    .line 103
    if-eqz v0, :cond_3

    .line 104
    .line 105
    move v9, v12

    .line 106
    :goto_2
    move-object v0, v1

    .line 107
    goto :goto_3

    .line 108
    :cond_3
    move v9, v11

    .line 109
    goto :goto_2

    .line 110
    :goto_3
    const/4 v1, 0x1

    .line 111
    const/16 v2, 0x22

    .line 112
    .line 113
    invoke-direct/range {v0 .. v9}, Lke1;-><init>(IILh8;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V

    .line 114
    .line 115
    .line 116
    iput-object v0, p0, Ljx0;->u:Lke1;

    .line 117
    .line 118
    new-instance v1, Ls5;

    .line 119
    .line 120
    const/16 v2, 0x19

    .line 121
    .line 122
    invoke-direct {v1, v2, p0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    invoke-static {}, Lnh2;->a()V

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0}, Lke1;->a()V

    .line 129
    .line 130
    .line 131
    iget-object v0, v0, Lke1;->m:Ljava/util/HashSet;

    .line 132
    .line 133
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    iget-object v0, p0, Ljx0;->u:Lke1;

    .line 137
    .line 138
    invoke-virtual {v0, v12}, Lke1;->c(Z)Lve1;

    .line 139
    .line 140
    .line 141
    move-result-object v0

    .line 142
    iput-object v0, p0, Ljx0;->v:Lve1;

    .line 143
    .line 144
    iget-object v0, v0, Lve1;->j:Lxg0;

    .line 145
    .line 146
    iput-object v0, p0, Ljx0;->t:Lxg0;

    .line 147
    .line 148
    iget-object v0, p0, Ljx0;->q:Lix0;

    .line 149
    .line 150
    if-eqz v0, :cond_5

    .line 151
    .line 152
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 153
    .line 154
    .line 155
    move-result-object v0

    .line 156
    iget-object v1, p0, Ljx0;->u:Lke1;

    .line 157
    .line 158
    if-eqz v0, :cond_4

    .line 159
    .line 160
    if-eqz v1, :cond_4

    .line 161
    .line 162
    invoke-virtual {p0, v0}, Laj1;->n(Lvf;)Z

    .line 163
    .line 164
    .line 165
    move-result v2

    .line 166
    invoke-virtual {p0, v0, v2}, Laj1;->i(Lvf;Z)I

    .line 167
    .line 168
    .line 169
    move-result v0

    .line 170
    iget-object v2, p0, Laj1;->h:Lbk1;

    .line 171
    .line 172
    check-cast v2, Ltf0;

    .line 173
    .line 174
    invoke-interface {v2, v13, v10}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    move-result-object v2

    .line 178
    check-cast v2, Ljava/lang/Integer;

    .line 179
    .line 180
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 181
    .line 182
    .line 183
    move-result v2

    .line 184
    new-instance v4, Lie1;

    .line 185
    .line 186
    invoke-direct {v4, v1, v0, v2}, Lie1;-><init>(Lke1;II)V

    .line 187
    .line 188
    .line 189
    invoke-static {v4}, Lnh2;->c(Ljava/lang/Runnable;)V

    .line 190
    .line 191
    .line 192
    :cond_4
    iget-object v0, p0, Ljx0;->q:Lix0;

    .line 193
    .line 194
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 195
    .line 196
    .line 197
    iget-object v1, p0, Ljx0;->v:Lve1;

    .line 198
    .line 199
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    .line 201
    .line 202
    iget-object v2, p0, Ljx0;->r:Ljava/util/concurrent/Executor;

    .line 203
    .line 204
    new-instance v4, Lux;

    .line 205
    .line 206
    const/16 v5, 0xe

    .line 207
    .line 208
    invoke-direct {v4, v5, v0, v1}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 209
    .line 210
    .line 211
    invoke-interface {v2, v4}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 212
    .line 213
    .line 214
    :cond_5
    iget-object v0, v3, Lh8;->a:Landroid/util/Size;

    .line 215
    .line 216
    invoke-static {p1, v0}, Lv51;->d(Lbk1;Landroid/util/Size;)Lv51;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    iget-object v1, v0, Lu51;->b:Ljj;

    .line 221
    .line 222
    iget v2, v3, Lh8;->d:I

    .line 223
    .line 224
    iput v2, v0, Lu51;->h:I

    .line 225
    .line 226
    invoke-virtual {p0, v0, v3}, Laj1;->a(Lv51;Lh8;)V

    .line 227
    .line 228
    .line 229
    invoke-interface {p1}, Lbk1;->u()I

    .line 230
    .line 231
    .line 232
    move-result p1

    .line 233
    if-eqz p1, :cond_6

    .line 234
    .line 235
    if-eqz p1, :cond_6

    .line 236
    .line 237
    sget-object v2, Lbk1;->P:Lf7;

    .line 238
    .line 239
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 240
    .line 241
    .line 242
    move-result-object p1

    .line 243
    iget-object v4, v1, Ljj;->Y:Ljava/lang/Object;

    .line 244
    .line 245
    check-cast v4, Lzr0;

    .line 246
    .line 247
    invoke-virtual {v4, v2, p1}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 248
    .line 249
    .line 250
    :cond_6
    iget-object p1, v3, Lh8;->f:Lio;

    .line 251
    .line 252
    if-eqz p1, :cond_7

    .line 253
    .line 254
    invoke-virtual {v1, p1}, Ljj;->e(Lio;)V

    .line 255
    .line 256
    .line 257
    :cond_7
    iget-object p1, p0, Ljx0;->q:Lix0;

    .line 258
    .line 259
    if-eqz p1, :cond_8

    .line 260
    .line 261
    iget-object p1, p0, Ljx0;->t:Lxg0;

    .line 262
    .line 263
    iget-object v1, v3, Lh8;->c:Lay;

    .line 264
    .line 265
    iget-object v2, p0, Laj1;->h:Lbk1;

    .line 266
    .line 267
    check-cast v2, Ltf0;

    .line 268
    .line 269
    sget-object v3, Ltf0;->r:Lf7;

    .line 270
    .line 271
    invoke-interface {v2, v3, v10}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v2

    .line 275
    check-cast v2, Ljava/lang/Integer;

    .line 276
    .line 277
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 278
    .line 279
    .line 280
    move-result v2

    .line 281
    invoke-virtual {v0, p1, v1, v2}, Lv51;->b(Lnv;Lay;I)V

    .line 282
    .line 283
    .line 284
    :cond_8
    iget-object p1, p0, Ljx0;->w:Lw51;

    .line 285
    .line 286
    if-eqz p1, :cond_9

    .line 287
    .line 288
    invoke-virtual {p1}, Lw51;->b()V

    .line 289
    .line 290
    .line 291
    :cond_9
    new-instance p1, Lw51;

    .line 292
    .line 293
    new-instance v1, Lif0;

    .line 294
    .line 295
    invoke-direct {v1, v12, p0}, Lif0;-><init>(ILjava/lang/Object;)V

    .line 296
    .line 297
    .line 298
    invoke-direct {p1, v1}, Lw51;-><init>(Lx51;)V

    .line 299
    .line 300
    .line 301
    iput-object p1, p0, Ljx0;->w:Lw51;

    .line 302
    .line 303
    iput-object p1, v0, Lu51;->f:Lw51;

    .line 304
    .line 305
    iput-object v0, p0, Ljx0;->s:Lv51;

    .line 306
    .line 307
    invoke-virtual {v0}, Lv51;->c()Lb61;

    .line 308
    .line 309
    .line 310
    move-result-object p1

    .line 311
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 312
    .line 313
    .line 314
    move-result-object p1

    .line 315
    new-instance v0, Ljava/util/ArrayList;

    .line 316
    .line 317
    invoke-direct {v0, v12}, Ljava/util/ArrayList;-><init>(I)V

    .line 318
    .line 319
    .line 320
    aget-object p1, p1, v11

    .line 321
    .line 322
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 323
    .line 324
    .line 325
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 326
    .line 327
    .line 328
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 329
    .line 330
    .line 331
    move-result-object p1

    .line 332
    invoke-virtual {p0, p1}, Laj1;->D(Ljava/util/List;)V

    .line 333
    .line 334
    .line 335
    return-void
.end method

.method public final g(ZLek1;)Lbk1;
    .locals 3

    .line 1
    sget-object v0, Ljx0;->x:Lhx0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    sget-object v0, Lhx0;->a:Lkx0;

    .line 7
    .line 8
    invoke-interface {v0}, Lbk1;->k()Ldk1;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-interface {p2, v1, v2}, Lek1;->a(Ldk1;I)Lio;

    .line 14
    .line 15
    .line 16
    move-result-object p2

    .line 17
    if-eqz p1, :cond_0

    .line 18
    .line 19
    invoke-static {p2, v0}, Lio;->C(Lio;Lio;)Lhu0;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    :cond_0
    if-nez p2, :cond_1

    .line 24
    .line 25
    const/4 p0, 0x0

    .line 26
    return-object p0

    .line 27
    :cond_1
    invoke-virtual {p0, p2}, Ljx0;->l(Lio;)Lak1;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Lxe0;

    .line 32
    .line 33
    new-instance p1, Lkx0;

    .line 34
    .line 35
    iget-object p0, p0, Lxe0;->W:Lzr0;

    .line 36
    .line 37
    invoke-static {p0}, Lhu0;->a(Lio;)Lhu0;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-direct {p1, p0}, Lkx0;-><init>(Lhu0;)V

    .line 42
    .line 43
    .line 44
    return-object p1
.end method

.method public final k()Ljava/util/Set;
    .locals 1

    .line 1
    new-instance p0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x1

    .line 7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    return-object p0
.end method

.method public final l(Lio;)Lak1;
    .locals 1

    .line 1
    new-instance p0, Lxe0;

    .line 2
    .line 3
    invoke-static {p1}, Lzr0;->q(Lio;)Lzr0;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    const/4 v0, 0x2

    .line 8
    invoke-direct {p0, p1, v0}, Lxe0;-><init>(Lzr0;I)V

    .line 9
    .line 10
    .line 11
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Laj1;->h()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    const-string v0, "Preview:"

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final u(Ltf;Lak1;)Lbk1;
    .locals 1

    .line 1
    invoke-interface {p2}, Lc10;->x()Lzr0;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    sget-object p1, Lsf0;->l:Lf7;

    .line 6
    .line 7
    const/16 v0, 0x22

    .line 8
    .line 9
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {p0, p1, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    invoke-interface {p2}, Lak1;->B()Lbk1;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0
.end method

.method public final x(Lio;)Lh8;
    .locals 3

    .line 1
    iget-object v0, p0, Ljx0;->s:Lv51;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lv51;->a(Lio;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Ljx0;->s:Lv51;

    .line 7
    .line 8
    invoke-virtual {v0}, Lv51;->c()Lb61;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    new-instance v1, Ljava/util/ArrayList;

    .line 17
    .line 18
    const/4 v2, 0x1

    .line 19
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 20
    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    aget-object v0, v0, v2

    .line 24
    .line 25
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {p0, v0}, Laj1;->D(Ljava/util/List;)V

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Laj1;->i:Lh8;

    .line 39
    .line 40
    invoke-virtual {p0}, Lh8;->b()Ldh1;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    iput-object p1, p0, Ldh1;->g:Ljava/lang/Object;

    .line 45
    .line 46
    invoke-virtual {p0}, Ldh1;->a()Lh8;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public final y(Lh8;Lh8;)Lh8;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "onSuggestedStreamSpecUpdated: primaryStreamSpec = "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string v1, ", secondaryStreamSpec "

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    const-string v0, "Preview"

    .line 24
    .line 25
    invoke-static {v0, p2}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iget-object p2, p0, Laj1;->h:Lbk1;

    .line 29
    .line 30
    check-cast p2, Lkx0;

    .line 31
    .line 32
    invoke-virtual {p0, p2, p1}, Ljx0;->H(Lkx0;Lh8;)V

    .line 33
    .line 34
    .line 35
    return-object p1
.end method

.method public final z()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Ljx0;->F()V

    .line 2
    .line 3
    .line 4
    return-void
.end method
