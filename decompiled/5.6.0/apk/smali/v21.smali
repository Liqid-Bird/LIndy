.class public final Lv21;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lc10;
.implements Llt0;
.implements Lu9;
.implements Lb51;
.implements Lk1;
.implements Lla0;
.implements Lv01;
.implements Lnq0;
.implements Lhg1;
.implements Lq30;


# static fields
.field public static X:Lv21;

.field public static final Y:Lw21;

.field public static final Z:Lv21;

.field public static final a0:Lv21;


# instance fields
.field public final synthetic V:I

.field public W:Ljava/lang/Object;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Lw21;

    .line 2
    .line 3
    const/4 v4, 0x0

    .line 4
    const/4 v5, 0x0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x0

    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-direct/range {v0 .. v5}, Lw21;-><init>(IZZII)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lv21;->Y:Lw21;

    .line 12
    .line 13
    new-instance v0, Lv21;

    .line 14
    .line 15
    const-string v1, "NONE"

    .line 16
    .line 17
    const/4 v2, 0x1

    .line 18
    invoke-direct {v0, v2, v1}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    sput-object v0, Lv21;->Z:Lv21;

    .line 22
    .line 23
    new-instance v0, Lv21;

    .line 24
    .line 25
    const-string v1, "FULL"

    .line 26
    .line 27
    invoke-direct {v0, v2, v1}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    sput-object v0, Lv21;->a0:Lv21;

    .line 31
    .line 32
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lv21;->V:I

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    invoke-static {}, Lzr0;->o()Lzr0;

    move-result-object v0

    iput-object v0, p0, Lv21;->W:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 43
    iput p1, p0, Lv21;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 32
    iput p1, p0, Lv21;->V:I

    iput-object p2, p0, Lv21;->W:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lmo2;)V
    .locals 0

    const/4 p2, 0x7

    iput p2, p0, Lv21;->V:I

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lv21;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/util/Size;Landroid/graphics/Rect;I)V
    .locals 1

    const/16 v0, 0x19

    iput v0, p0, Lv21;->V:I

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Lb8;

    .line 37
    invoke-direct {v0, p1, p2, p3}, Lb8;-><init>(Landroid/util/Size;Landroid/graphics/Rect;I)V

    .line 38
    iput-object v0, p0, Lv21;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Llt;)V
    .locals 8

    .line 1
    const/16 v0, 0x1b

    .line 2
    .line 3
    iput v0, p0, Lv21;->V:I

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    new-instance v0, Lmr1;

    .line 9
    .line 10
    const/16 v1, 0x15

    .line 11
    .line 12
    invoke-direct {v0, v1, p0}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    new-instance v2, Lx0;

    .line 16
    .line 17
    sget-object v5, Lbj2;->d0:Lbj2;

    .line 18
    .line 19
    const/4 v6, 0x0

    .line 20
    const/16 v7, 0xc

    .line 21
    .line 22
    const-string v4, "flutter/scribe"

    .line 23
    .line 24
    move-object v3, p1

    .line 25
    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v2, v0}, Lx0;->E(Lnq0;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public constructor <init>(Ly82;)V
    .locals 1

    const/16 v0, 0x1c

    iput v0, p0, Lv21;->V:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    sget-object p1, Lg61;->PENDING:Lg61;

    invoke-static {p1}, Lmv1;->c(Ljava/lang/Object;)Lm5;

    move-result-object p1

    iput-object p1, p0, Lv21;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Z)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lv21;->V:I

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v0, p0, Lv21;->W:Ljava/lang/Object;

    return-void
.end method

.method public static A(I)Z
    .locals 1

    .line 1
    const/16 v0, 0x30

    .line 2
    .line 3
    if-gt v0, p0, :cond_0

    .line 4
    .line 5
    const/16 v0, 0x39

    .line 6
    .line 7
    if-le p0, v0, :cond_2

    .line 8
    .line 9
    :cond_0
    const/16 v0, 0x23

    .line 10
    .line 11
    if-eq p0, v0, :cond_2

    .line 12
    .line 13
    const/16 v0, 0x2a

    .line 14
    .line 15
    if-ne p0, v0, :cond_1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    const/4 p0, 0x0

    .line 19
    return p0

    .line 20
    :cond_2
    :goto_0
    const/4 p0, 0x1

    .line 21
    return p0
.end method

.method public static declared-synchronized u()Lv21;
    .locals 3

    .line 1
    const-class v0, Lv21;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lv21;->X:Lv21;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lv21;

    .line 9
    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-direct {v1, v2}, Lv21;-><init>(I)V

    .line 12
    .line 13
    .line 14
    sput-object v1, Lv21;->X:Lv21;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :catchall_0
    move-exception v1

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    :goto_0
    monitor-exit v0

    .line 20
    return-object v1

    .line 21
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    throw v1
.end method

.method public static y(Lyd0;Ljava/util/List;)Le20;
    .locals 7

    .line 1
    const/4 v0, 0x1

    .line 2
    const/4 v1, 0x0

    .line 3
    if-eqz p1, :cond_1

    .line 4
    .line 5
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    if-eqz v2, :cond_1

    .line 10
    .line 11
    :cond_0
    move v2, v1

    .line 12
    goto :goto_0

    .line 13
    :cond_1
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_0

    .line 22
    .line 23
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v3

    .line 27
    check-cast v3, Laj1;

    .line 28
    .line 29
    instance-of v3, v3, Llf0;

    .line 30
    .line 31
    if-eqz v3, :cond_2

    .line 32
    .line 33
    move v2, v0

    .line 34
    :goto_0
    if-eqz p1, :cond_4

    .line 35
    .line 36
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 37
    .line 38
    .line 39
    move-result v3

    .line 40
    if-eqz v3, :cond_4

    .line 41
    .line 42
    :cond_3
    move v3, v1

    .line 43
    goto :goto_1

    .line 44
    :cond_4
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    :cond_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    if-eqz v4, :cond_3

    .line 53
    .line 54
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    check-cast v4, Laj1;

    .line 59
    .line 60
    instance-of v5, v4, Ljx0;

    .line 61
    .line 62
    if-nez v5, :cond_6

    .line 63
    .line 64
    invoke-static {v4}, Lzh2;->b(Laj1;)Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    if-eqz v4, :cond_5

    .line 69
    .line 70
    :cond_6
    move v3, v0

    .line 71
    :goto_1
    if-eqz p1, :cond_8

    .line 72
    .line 73
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 74
    .line 75
    .line 76
    move-result v4

    .line 77
    if-eqz v4, :cond_8

    .line 78
    .line 79
    :cond_7
    move v4, v1

    .line 80
    goto :goto_2

    .line 81
    :cond_8
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    :cond_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 86
    .line 87
    .line 88
    move-result v5

    .line 89
    if-eqz v5, :cond_7

    .line 90
    .line 91
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v5

    .line 95
    check-cast v5, Laj1;

    .line 96
    .line 97
    instance-of v6, v5, Ljx0;

    .line 98
    .line 99
    if-nez v6, :cond_a

    .line 100
    .line 101
    instance-of v6, v5, Laf0;

    .line 102
    .line 103
    if-nez v6, :cond_a

    .line 104
    .line 105
    invoke-static {v5}, Lzh2;->b(Laj1;)Z

    .line 106
    .line 107
    .line 108
    move-result v5

    .line 109
    if-eqz v5, :cond_9

    .line 110
    .line 111
    :cond_a
    move v4, v0

    .line 112
    :goto_2
    if-eqz p1, :cond_b

    .line 113
    .line 114
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 115
    .line 116
    .line 117
    move-result v5

    .line 118
    if-eqz v5, :cond_b

    .line 119
    .line 120
    goto :goto_3

    .line 121
    :cond_b
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    :cond_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 126
    .line 127
    .line 128
    move-result v5

    .line 129
    if-eqz v5, :cond_d

    .line 130
    .line 131
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object v5

    .line 135
    check-cast v5, Laj1;

    .line 136
    .line 137
    invoke-static {v5}, Lzh2;->b(Laj1;)Z

    .line 138
    .line 139
    .line 140
    move-result v5

    .line 141
    if-eqz v5, :cond_c

    .line 142
    .line 143
    move v1, v0

    .line 144
    :cond_d
    :goto_3
    invoke-virtual {p0}, Lyd0;->a()Lg20;

    .line 145
    .line 146
    .line 147
    move-result-object p1

    .line 148
    sget-object v5, Lyu;->b:[I

    .line 149
    .line 150
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 151
    .line 152
    .line 153
    move-result p1

    .line 154
    aget p1, v5, p1

    .line 155
    .line 156
    const/4 v5, 0x0

    .line 157
    if-eq p1, v0, :cond_15

    .line 158
    .line 159
    const/4 v2, 0x2

    .line 160
    const-string v6, " or "

    .line 161
    .line 162
    if-eq p1, v2, :cond_14

    .line 163
    .line 164
    const/4 v3, 0x3

    .line 165
    if-eq p1, v3, :cond_13

    .line 166
    .line 167
    const/4 v3, 0x4

    .line 168
    if-eq p1, v3, :cond_10

    .line 169
    .line 170
    const/4 v0, 0x5

    .line 171
    if-ne p1, v0, :cond_f

    .line 172
    .line 173
    sget-object p1, Lrk1;->VIDEO_CAPTURE:Lrk1;

    .line 174
    .line 175
    invoke-virtual {p1}, Lrk1;->toString()Ljava/lang/String;

    .line 176
    .line 177
    .line 178
    move-result-object p1

    .line 179
    if-nez v1, :cond_e

    .line 180
    .line 181
    goto/16 :goto_5

    .line 182
    .line 183
    :cond_e
    :goto_4
    move-object p1, v5

    .line 184
    goto/16 :goto_5

    .line 185
    .line 186
    :cond_f
    invoke-static {}, Lb5;->m()V

    .line 187
    .line 188
    .line 189
    return-object v5

    .line 190
    :cond_10
    move-object p1, p0

    .line 191
    check-cast p1, Lnl1;

    .line 192
    .line 193
    iget-object p1, p1, Lnl1;->a:Lll1;

    .line 194
    .line 195
    sget-object v3, Lyu;->a:[I

    .line 196
    .line 197
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 198
    .line 199
    .line 200
    move-result p1

    .line 201
    aget p1, v3, p1

    .line 202
    .line 203
    if-eq p1, v0, :cond_12

    .line 204
    .line 205
    if-eq p1, v2, :cond_11

    .line 206
    .line 207
    goto :goto_4

    .line 208
    :cond_11
    sget-object p1, Lrk1;->VIDEO_CAPTURE:Lrk1;

    .line 209
    .line 210
    invoke-virtual {p1}, Lrk1;->toString()Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object p1

    .line 214
    if-nez v1, :cond_e

    .line 215
    .line 216
    goto :goto_5

    .line 217
    :cond_12
    new-instance p1, Ljava/lang/StringBuilder;

    .line 218
    .line 219
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 220
    .line 221
    .line 222
    sget-object v0, Lrk1;->PREVIEW:Lrk1;

    .line 223
    .line 224
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 225
    .line 226
    .line 227
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 228
    .line 229
    .line 230
    sget-object v0, Lrk1;->VIDEO_CAPTURE:Lrk1;

    .line 231
    .line 232
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 233
    .line 234
    .line 235
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    sget-object v0, Lrk1;->IMAGE_ANALYSIS:Lrk1;

    .line 239
    .line 240
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 241
    .line 242
    .line 243
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 244
    .line 245
    .line 246
    move-result-object p1

    .line 247
    if-nez v4, :cond_e

    .line 248
    .line 249
    goto :goto_5

    .line 250
    :cond_13
    new-instance p1, Ljava/lang/StringBuilder;

    .line 251
    .line 252
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 253
    .line 254
    .line 255
    sget-object v0, Lrk1;->PREVIEW:Lrk1;

    .line 256
    .line 257
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 258
    .line 259
    .line 260
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 261
    .line 262
    .line 263
    sget-object v0, Lrk1;->VIDEO_CAPTURE:Lrk1;

    .line 264
    .line 265
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 266
    .line 267
    .line 268
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    sget-object v0, Lrk1;->IMAGE_ANALYSIS:Lrk1;

    .line 272
    .line 273
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 274
    .line 275
    .line 276
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object p1

    .line 280
    if-nez v4, :cond_e

    .line 281
    .line 282
    goto :goto_5

    .line 283
    :cond_14
    new-instance p1, Ljava/lang/StringBuilder;

    .line 284
    .line 285
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 286
    .line 287
    .line 288
    sget-object v0, Lrk1;->PREVIEW:Lrk1;

    .line 289
    .line 290
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 291
    .line 292
    .line 293
    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    .line 295
    .line 296
    sget-object v0, Lrk1;->VIDEO_CAPTURE:Lrk1;

    .line 297
    .line 298
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 299
    .line 300
    .line 301
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 302
    .line 303
    .line 304
    move-result-object p1

    .line 305
    if-nez v3, :cond_e

    .line 306
    .line 307
    goto :goto_5

    .line 308
    :cond_15
    sget-object p1, Lrk1;->IMAGE_CAPTURE:Lrk1;

    .line 309
    .line 310
    invoke-virtual {p1}, Lrk1;->toString()Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object p1

    .line 314
    if-nez v2, :cond_e

    .line 315
    .line 316
    :goto_5
    if-eqz p1, :cond_16

    .line 317
    .line 318
    new-instance v0, Le20;

    .line 319
    .line 320
    invoke-direct {v0, p1, p0}, Le20;-><init>(Ljava/lang/String;Lyd0;)V

    .line 321
    .line 322
    .line 323
    return-object v0

    .line 324
    :cond_16
    return-object v5
.end method


# virtual methods
.method public C()V
    .locals 2

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lm5;

    .line 4
    .line 5
    sget-object v0, Lg61;->CREATED:Lg61;

    .line 6
    .line 7
    sget-object v1, Lm5;->b:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 8
    .line 9
    invoke-virtual {v1, p0, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->getAndSet(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    sget-object v0, Lg61;->CREATING:Lg61;

    .line 14
    .line 15
    if-eq p0, v0, :cond_0

    .line 16
    .line 17
    return-void

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    throw p0
.end method

.method public a(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lv21;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    :pswitch_0
    check-cast p1, Ljava/lang/Void;

    .line 7
    .line 8
    return-void

    .line 9
    :pswitch_1
    check-cast p1, Ljava/lang/Void;

    .line 10
    .line 11
    return-void

    .line 12
    :pswitch_2
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Lfb;

    .line 15
    .line 16
    :try_start_0
    invoke-virtual {p0, p1}, Lfb;->a(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catchall_0
    move-exception p1

    .line 21
    invoke-virtual {p0, p1}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 22
    .line 23
    .line 24
    :goto_0
    return-void

    .line 25
    :pswitch_3
    check-cast p1, Ljava/lang/Void;

    .line 26
    .line 27
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast p0, Ld3;

    .line 30
    .line 31
    iget-object p1, p0, Ld3;->X:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast p1, Le60;

    .line 34
    .line 35
    iget-object p0, p0, Ld3;->W:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast p0, Lb51;

    .line 38
    .line 39
    sget-object v0, Le60;->f:Ljava/nio/charset/Charset;

    .line 40
    .line 41
    const/4 v0, 0x1

    .line 42
    invoke-virtual {p1, p0, v0}, Le60;->y(Lb51;Z)V

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    nop

    .line 47
    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lyb0;

    .line 4
    .line 5
    check-cast p1, Le21;

    .line 6
    .line 7
    check-cast p2, Lmf1;

    .line 8
    .line 9
    new-instance v0, Lwh0;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, p2, v1}, Lwh0;-><init>(Lmf1;I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->p()Landroid/os/IInterface;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Lse0;

    .line 20
    .line 21
    check-cast p1, Lqe0;

    .line 22
    .line 23
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    const-string v2, "com.google.android.gms.auth.blockstore.restorecredential.internal.IRestoreCredentialService"

    .line 28
    .line 29
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    sget v2, Lzv1;->a:I

    .line 33
    .line 34
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 35
    .line 36
    .line 37
    const/4 v1, 0x0

    .line 38
    invoke-virtual {p0, p2, v1}, Lyb0;->writeToParcel(Landroid/os/Parcel;I)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 42
    .line 43
    .line 44
    const/4 p0, 0x2

    .line 45
    invoke-virtual {p1, p0, p2}, Lqe0;->a(ILandroid/os/Parcel;)V

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public b(Lbj2;)Lbj2;
    .locals 0

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lrt;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Lrt;->b(Lbj2;)Lbj2;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0
.end method

.method public c(Ljava/lang/String;Ls9;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lrt;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    invoke-virtual {p0, p1, p2, v0}, Lrt;->h(Ljava/lang/String;Ls9;Lbj2;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public d(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lrt;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    invoke-virtual {p0, p1, p2, v0}, Lrt;->f(Ljava/lang/String;Ljava/nio/ByteBuffer;Lt9;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 1

    .line 1
    iget v0, p0, Lv21;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0

    .line 11
    :pswitch_0
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lb8;

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lb8;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x19
        :pswitch_0
    .end packed-switch
.end method

.method public f(Ljava/lang/String;Ljava/nio/ByteBuffer;Lt9;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lrt;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2, p3}, Lrt;->f(Ljava/lang/String;Ljava/nio/ByteBuffer;Lt9;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public h(Ljava/lang/String;Ls9;Lbj2;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lrt;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2, p3}, Lrt;->h(Ljava/lang/String;Ls9;Lbj2;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public hashCode()I
    .locals 1

    .line 1
    iget v0, p0, Lv21;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->hashCode()I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    return p0

    .line 11
    :pswitch_0
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lb8;

    .line 14
    .line 15
    invoke-virtual {p0}, Lb8;->hashCode()I

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x19
        :pswitch_0
    .end packed-switch
.end method

.method public i(Ljava/lang/String;)V
    .locals 8

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ldk0;

    .line 4
    .line 5
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lur0;

    .line 8
    .line 9
    const/16 v0, 0x3e8

    .line 10
    .line 11
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sget-object v1, Ldk0;->Z:Lyx;

    .line 16
    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    new-instance v1, Lyx;

    .line 20
    .line 21
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 22
    .line 23
    .line 24
    const/16 v2, 0x3f2

    .line 25
    .line 26
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    const-string v3, "alias"

    .line 31
    .line 32
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    const/16 v2, 0x3f5

    .line 36
    .line 37
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    const-string v3, "allScroll"

    .line 42
    .line 43
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    const-string v3, "basic"

    .line 47
    .line 48
    invoke-virtual {v1, v3, v0}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    const/16 v3, 0x3ee

    .line 52
    .line 53
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    const-string v4, "cell"

    .line 58
    .line 59
    invoke-virtual {v1, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    const/16 v3, 0x3ea

    .line 63
    .line 64
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 65
    .line 66
    .line 67
    move-result-object v3

    .line 68
    const-string v4, "click"

    .line 69
    .line 70
    invoke-virtual {v1, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    const/16 v3, 0x3e9

    .line 74
    .line 75
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    const-string v4, "contextMenu"

    .line 80
    .line 81
    invoke-virtual {v1, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    const/16 v3, 0x3f3

    .line 85
    .line 86
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 87
    .line 88
    .line 89
    move-result-object v3

    .line 90
    const-string v4, "copy"

    .line 91
    .line 92
    invoke-virtual {v1, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    const/16 v3, 0x3f4

    .line 96
    .line 97
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 98
    .line 99
    .line 100
    move-result-object v3

    .line 101
    const-string v4, "forbidden"

    .line 102
    .line 103
    invoke-virtual {v1, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    const/16 v4, 0x3fc

    .line 107
    .line 108
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v4

    .line 112
    const-string v5, "grab"

    .line 113
    .line 114
    invoke-virtual {v1, v5, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    const/16 v4, 0x3fd

    .line 118
    .line 119
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 120
    .line 121
    .line 122
    move-result-object v4

    .line 123
    const-string v5, "grabbing"

    .line 124
    .line 125
    invoke-virtual {v1, v5, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    const/16 v4, 0x3eb

    .line 129
    .line 130
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    const-string v5, "help"

    .line 135
    .line 136
    invoke-virtual {v1, v5, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    const-string v4, "move"

    .line 140
    .line 141
    invoke-virtual {v1, v4, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    const/4 v2, 0x0

    .line 145
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 146
    .line 147
    .line 148
    move-result-object v2

    .line 149
    const-string v4, "none"

    .line 150
    .line 151
    invoke-virtual {v1, v4, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    const-string v2, "noDrop"

    .line 155
    .line 156
    invoke-virtual {v1, v2, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    const/16 v2, 0x3ef

    .line 160
    .line 161
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 162
    .line 163
    .line 164
    move-result-object v2

    .line 165
    const-string v3, "precise"

    .line 166
    .line 167
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    const/16 v2, 0x3f0

    .line 171
    .line 172
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 173
    .line 174
    .line 175
    move-result-object v2

    .line 176
    const-string v3, "text"

    .line 177
    .line 178
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    .line 180
    .line 181
    const/16 v2, 0x3f6

    .line 182
    .line 183
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 184
    .line 185
    .line 186
    move-result-object v2

    .line 187
    const-string v3, "resizeColumn"

    .line 188
    .line 189
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    const/16 v3, 0x3f7

    .line 193
    .line 194
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 195
    .line 196
    .line 197
    move-result-object v3

    .line 198
    const-string v4, "resizeDown"

    .line 199
    .line 200
    invoke-virtual {v1, v4, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    const/16 v4, 0x3f8

    .line 204
    .line 205
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 206
    .line 207
    .line 208
    move-result-object v4

    .line 209
    const-string v5, "resizeUpLeft"

    .line 210
    .line 211
    invoke-virtual {v1, v5, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    const/16 v6, 0x3f9

    .line 215
    .line 216
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 217
    .line 218
    .line 219
    move-result-object v6

    .line 220
    const-string v7, "resizeDownRight"

    .line 221
    .line 222
    invoke-virtual {v1, v7, v6}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    .line 224
    .line 225
    const-string v7, "resizeLeft"

    .line 226
    .line 227
    invoke-virtual {v1, v7, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    const-string v7, "resizeLeftRight"

    .line 231
    .line 232
    invoke-virtual {v1, v7, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    const-string v7, "resizeRight"

    .line 236
    .line 237
    invoke-virtual {v1, v7, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    const-string v2, "resizeRow"

    .line 241
    .line 242
    invoke-virtual {v1, v2, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    const-string v2, "resizeUp"

    .line 246
    .line 247
    invoke-virtual {v1, v2, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 248
    .line 249
    .line 250
    const-string v2, "resizeUpDown"

    .line 251
    .line 252
    invoke-virtual {v1, v2, v3}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    invoke-virtual {v1, v5, v6}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    const-string v2, "resizeUpRight"

    .line 259
    .line 260
    invoke-virtual {v1, v2, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    const-string v2, "resizeUpLeftDownRight"

    .line 264
    .line 265
    invoke-virtual {v1, v2, v6}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    const-string v2, "resizeUpRightDownLeft"

    .line 269
    .line 270
    invoke-virtual {v1, v2, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 271
    .line 272
    .line 273
    const/16 v2, 0x3f1

    .line 274
    .line 275
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 276
    .line 277
    .line 278
    move-result-object v2

    .line 279
    const-string v3, "verticalText"

    .line 280
    .line 281
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 282
    .line 283
    .line 284
    const/16 v2, 0x3ec

    .line 285
    .line 286
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 287
    .line 288
    .line 289
    move-result-object v2

    .line 290
    const-string v3, "wait"

    .line 291
    .line 292
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 293
    .line 294
    .line 295
    const/16 v2, 0x3fa

    .line 296
    .line 297
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 298
    .line 299
    .line 300
    move-result-object v2

    .line 301
    const-string v3, "zoomIn"

    .line 302
    .line 303
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    .line 305
    .line 306
    const/16 v2, 0x3fb

    .line 307
    .line 308
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 309
    .line 310
    .line 311
    move-result-object v2

    .line 312
    const-string v3, "zoomOut"

    .line 313
    .line 314
    invoke-virtual {v1, v3, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    .line 316
    .line 317
    sput-object v1, Ldk0;->Z:Lyx;

    .line 318
    .line 319
    :cond_0
    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    move-result-object p1

    .line 323
    check-cast p1, Ljava/lang/Integer;

    .line 324
    .line 325
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 326
    .line 327
    .line 328
    move-result p1

    .line 329
    move-object v0, p0

    .line 330
    check-cast v0, Lt60;

    .line 331
    .line 332
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 333
    .line 334
    .line 335
    move-result-object v0

    .line 336
    invoke-static {v0, p1}, Landroid/view/PointerIcon;->getSystemIcon(Landroid/content/Context;I)Landroid/view/PointerIcon;

    .line 337
    .line 338
    .line 339
    move-result-object p1

    .line 340
    invoke-interface {p0, p1}, Lur0;->setPointerIcon(Landroid/view/PointerIcon;)V

    .line 341
    .line 342
    .line 343
    return-void
.end method

.method public j(Lo4;)Lyg;
    .locals 18

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    const-string v1, "TransportRuntime."

    .line 4
    .line 5
    move-object/from16 v2, p0

    .line 6
    .line 7
    iget-object v2, v2, Lv21;->W:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v2, Lik;

    .line 10
    .line 11
    iget-object v3, v0, Lo4;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v3, Ljava/net/URL;

    .line 14
    .line 15
    const-string v4, "CctTransportBackend"

    .line 16
    .line 17
    const-string v5, "Making request to: %s"

    .line 18
    .line 19
    invoke-static {v4, v5, v3}, Lpf2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v3}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    .line 23
    .line 24
    .line 25
    move-result-object v3

    .line 26
    check-cast v3, Ljava/net/HttpURLConnection;

    .line 27
    .line 28
    const/16 v5, 0x7530

    .line 29
    .line 30
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 31
    .line 32
    .line 33
    const v5, 0x9c40

    .line 34
    .line 35
    .line 36
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 37
    .line 38
    .line 39
    const/4 v5, 0x1

    .line 40
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->setDoOutput(Z)V

    .line 41
    .line 42
    .line 43
    const/4 v5, 0x0

    .line 44
    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 45
    .line 46
    .line 47
    const-string v5, "POST"

    .line 48
    .line 49
    invoke-virtual {v3, v5}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    const-string v5, "User-Agent"

    .line 53
    .line 54
    const-string v6, "datatransport/2.3.3 android/"

    .line 55
    .line 56
    invoke-virtual {v3, v5, v6}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    const-string v5, "Content-Encoding"

    .line 60
    .line 61
    const-string v6, "gzip"

    .line 62
    .line 63
    invoke-virtual {v3, v5, v6}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    const-string v7, "application/json"

    .line 67
    .line 68
    const-string v8, "Content-Type"

    .line 69
    .line 70
    invoke-virtual {v3, v8, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    const-string v7, "Accept-Encoding"

    .line 74
    .line 75
    invoke-virtual {v3, v7, v6}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    iget-object v7, v0, Lo4;->Y:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v7, Ljava/lang/String;

    .line 81
    .line 82
    if-eqz v7, :cond_0

    .line 83
    .line 84
    const-string v9, "X-Goog-Api-Key"

    .line 85
    .line 86
    invoke-virtual {v3, v9, v7}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    :cond_0
    :try_start_0
    invoke-virtual {v3}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    .line 90
    .line 91
    .line 92
    move-result-object v10
    :try_end_0
    .catch Ljava/net/ConnectException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ltz; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    :try_start_1
    new-instance v11, Ljava/util/zip/GZIPOutputStream;

    .line 94
    .line 95
    invoke-direct {v11, v10}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 96
    .line 97
    .line 98
    :try_start_2
    iget-object v2, v2, Lik;->a:Ld50;

    .line 99
    .line 100
    iget-object v0, v0, Lo4;->X:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast v0, Lz6;

    .line 103
    .line 104
    new-instance v13, Ljava/io/BufferedWriter;

    .line 105
    .line 106
    new-instance v12, Ljava/io/OutputStreamWriter;

    .line 107
    .line 108
    invoke-direct {v12, v11}, Ljava/io/OutputStreamWriter;-><init>(Ljava/io/OutputStream;)V

    .line 109
    .line 110
    .line 111
    invoke-direct {v13, v12}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 112
    .line 113
    .line 114
    new-instance v12, Ljj0;

    .line 115
    .line 116
    iget-object v2, v2, Ld50;->W:Ljava/lang/Object;

    .line 117
    .line 118
    check-cast v2, Lij0;

    .line 119
    .line 120
    iget-object v14, v2, Lij0;->a:Ljava/util/HashMap;

    .line 121
    .line 122
    iget-object v7, v2, Lij0;->b:Ljava/util/HashMap;

    .line 123
    .line 124
    iget-object v9, v2, Lij0;->c:Lfj0;

    .line 125
    .line 126
    iget-boolean v2, v2, Lij0;->d:Z

    .line 127
    .line 128
    move/from16 v17, v2

    .line 129
    .line 130
    move-object v15, v7

    .line 131
    move-object/from16 v16, v9

    .line 132
    .line 133
    invoke-direct/range {v12 .. v17}, Ljj0;-><init>(Ljava/io/Writer;Ljava/util/Map;Ljava/util/Map;Lit0;Z)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v12, v0}, Ljj0;->a(Ljava/lang/Object;)Ljj0;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v12}, Ljj0;->c()V

    .line 140
    .line 141
    .line 142
    iget-object v0, v12, Ljj0;->b:Landroid/util/JsonWriter;

    .line 143
    .line 144
    invoke-virtual {v0}, Landroid/util/JsonWriter;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    .line 145
    .line 146
    .line 147
    :try_start_3
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 148
    .line 149
    .line 150
    if-eqz v10, :cond_1

    .line 151
    .line 152
    :try_start_4
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catch Ljava/net/ConnectException; {:try_start_4 .. :try_end_4} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_4 .. :try_end_4} :catch_2
    .catch Ltz; {:try_start_4 .. :try_end_4} :catch_1
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 153
    .line 154
    .line 155
    goto :goto_1

    .line 156
    :catch_0
    move-exception v0

    .line 157
    goto/16 :goto_7

    .line 158
    .line 159
    :catch_1
    move-exception v0

    .line 160
    goto/16 :goto_7

    .line 161
    .line 162
    :catch_2
    move-exception v0

    .line 163
    :goto_0
    const-wide/16 v2, 0x0

    .line 164
    .line 165
    const/4 v6, 0x0

    .line 166
    goto/16 :goto_8

    .line 167
    .line 168
    :catch_3
    move-exception v0

    .line 169
    goto :goto_0

    .line 170
    :cond_1
    :goto_1
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 171
    .line 172
    .line 173
    move-result v0

    .line 174
    const-string v2, "Status Code: "

    .line 175
    .line 176
    invoke-static {v0, v2}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v2

    .line 180
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v7

    .line 184
    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    .line 186
    .line 187
    new-instance v2, Ljava/lang/StringBuilder;

    .line 188
    .line 189
    const-string v7, "Content-Type: "

    .line 190
    .line 191
    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    invoke-virtual {v3, v8}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v7

    .line 198
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 199
    .line 200
    .line 201
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object v2

    .line 205
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v7

    .line 209
    invoke-static {v7, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    .line 211
    .line 212
    new-instance v2, Ljava/lang/StringBuilder;

    .line 213
    .line 214
    const-string v7, "Content-Encoding: "

    .line 215
    .line 216
    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 217
    .line 218
    .line 219
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object v7

    .line 223
    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 224
    .line 225
    .line 226
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object v2

    .line 230
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v1

    .line 234
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 235
    .line 236
    .line 237
    const/16 v1, 0x12e

    .line 238
    .line 239
    if-eq v0, v1, :cond_9

    .line 240
    .line 241
    const/16 v1, 0x12d

    .line 242
    .line 243
    if-eq v0, v1, :cond_9

    .line 244
    .line 245
    const/16 v1, 0x133

    .line 246
    .line 247
    if-ne v0, v1, :cond_2

    .line 248
    .line 249
    goto :goto_5

    .line 250
    :cond_2
    const/16 v1, 0xc8

    .line 251
    .line 252
    if-eq v0, v1, :cond_3

    .line 253
    .line 254
    new-instance v1, Lyg;

    .line 255
    .line 256
    const-wide/16 v2, 0x0

    .line 257
    .line 258
    const/4 v4, 0x0

    .line 259
    invoke-direct {v1, v0, v4, v2, v3}, Lyg;-><init>(ILjava/net/URL;J)V

    .line 260
    .line 261
    .line 262
    return-object v1

    .line 263
    :cond_3
    invoke-virtual {v3}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 264
    .line 265
    .line 266
    move-result-object v1

    .line 267
    :try_start_5
    invoke-virtual {v3, v5}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object v2

    .line 271
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 272
    .line 273
    .line 274
    move-result v2

    .line 275
    if-eqz v2, :cond_4

    .line 276
    .line 277
    new-instance v2, Ljava/util/zip/GZIPInputStream;

    .line 278
    .line 279
    invoke-direct {v2, v1}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 280
    .line 281
    .line 282
    goto :goto_2

    .line 283
    :cond_4
    move-object v2, v1

    .line 284
    :goto_2
    :try_start_6
    new-instance v3, Ljava/io/BufferedReader;

    .line 285
    .line 286
    new-instance v4, Ljava/io/InputStreamReader;

    .line 287
    .line 288
    invoke-direct {v4, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    .line 289
    .line 290
    .line 291
    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 292
    .line 293
    .line 294
    invoke-static {v3}, Lw7;->a(Ljava/io/BufferedReader;)Lw7;

    .line 295
    .line 296
    .line 297
    move-result-object v3

    .line 298
    iget-wide v3, v3, Lw7;->a:J

    .line 299
    .line 300
    new-instance v5, Lyg;

    .line 301
    .line 302
    const/4 v6, 0x0

    .line 303
    invoke-direct {v5, v0, v6, v3, v4}, Lyg;-><init>(ILjava/net/URL;J)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 304
    .line 305
    .line 306
    if-eqz v2, :cond_5

    .line 307
    .line 308
    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 309
    .line 310
    .line 311
    goto :goto_3

    .line 312
    :catchall_0
    move-exception v0

    .line 313
    goto :goto_4

    .line 314
    :cond_5
    :goto_3
    if-eqz v1, :cond_6

    .line 315
    .line 316
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 317
    .line 318
    .line 319
    :cond_6
    return-object v5

    .line 320
    :catchall_1
    move-exception v0

    .line 321
    if-eqz v2, :cond_7

    .line 322
    .line 323
    :try_start_8
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 324
    .line 325
    .line 326
    :catchall_2
    :cond_7
    :try_start_9
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 327
    :goto_4
    if-eqz v1, :cond_8

    .line 328
    .line 329
    :try_start_a
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 330
    .line 331
    .line 332
    :catchall_3
    :cond_8
    throw v0

    .line 333
    :cond_9
    :goto_5
    const-string v1, "Location"

    .line 334
    .line 335
    invoke-virtual {v3, v1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v1

    .line 339
    new-instance v2, Lyg;

    .line 340
    .line 341
    new-instance v3, Ljava/net/URL;

    .line 342
    .line 343
    invoke-direct {v3, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 344
    .line 345
    .line 346
    const-wide/16 v4, 0x0

    .line 347
    .line 348
    invoke-direct {v2, v0, v3, v4, v5}, Lyg;-><init>(ILjava/net/URL;J)V

    .line 349
    .line 350
    .line 351
    return-object v2

    .line 352
    :catchall_4
    move-exception v0

    .line 353
    goto :goto_6

    .line 354
    :catchall_5
    move-exception v0

    .line 355
    :try_start_b
    invoke-virtual {v11}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    .line 356
    .line 357
    .line 358
    :catchall_6
    :try_start_c
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 359
    :goto_6
    if-eqz v10, :cond_a

    .line 360
    .line 361
    :try_start_d
    invoke-virtual {v10}, Ljava/io/OutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 362
    .line 363
    .line 364
    :catchall_7
    :cond_a
    :try_start_e
    throw v0
    :try_end_e
    .catch Ljava/net/ConnectException; {:try_start_e .. :try_end_e} :catch_3
    .catch Ljava/net/UnknownHostException; {:try_start_e .. :try_end_e} :catch_2
    .catch Ltz; {:try_start_e .. :try_end_e} :catch_1
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_0

    .line 365
    :goto_7
    const-string v2, "Couldn\'t encode request, returning with 400"

    .line 366
    .line 367
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 368
    .line 369
    .line 370
    move-result-object v1

    .line 371
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 372
    .line 373
    .line 374
    new-instance v0, Lyg;

    .line 375
    .line 376
    const/16 v1, 0x190

    .line 377
    .line 378
    const-wide/16 v2, 0x0

    .line 379
    .line 380
    const/4 v6, 0x0

    .line 381
    invoke-direct {v0, v1, v6, v2, v3}, Lyg;-><init>(ILjava/net/URL;J)V

    .line 382
    .line 383
    .line 384
    goto :goto_9

    .line 385
    :goto_8
    const-string v5, "Couldn\'t open connection, returning with 500"

    .line 386
    .line 387
    invoke-virtual {v1, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 388
    .line 389
    .line 390
    move-result-object v1

    .line 391
    invoke-static {v1, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 392
    .line 393
    .line 394
    new-instance v0, Lyg;

    .line 395
    .line 396
    const/16 v1, 0x1f4

    .line 397
    .line 398
    invoke-direct {v0, v1, v6, v2, v3}, Lyg;-><init>(ILjava/net/URL;J)V

    .line 399
    .line 400
    .line 401
    :goto_9
    return-object v0
.end method

.method public k(Lap;)Ljava/lang/Object;
    .locals 4

    .line 1
    instance-of v0, p1, Lh61;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lh61;

    .line 7
    .line 8
    iget v1, v0, Lh61;->a0:I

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
    iput v1, v0, Lh61;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lh61;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Lh61;-><init>(Lv21;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, Lh61;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    iget v0, v0, Lh61;->a0:I

    .line 31
    .line 32
    const/4 v1, 0x0

    .line 33
    if-eqz v0, :cond_3

    .line 34
    .line 35
    const/4 v2, 0x1

    .line 36
    if-ne v0, v2, :cond_2

    .line 37
    .line 38
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast p0, Lm5;

    .line 44
    .line 45
    sget-object p1, Lg61;->PENDING:Lg61;

    .line 46
    .line 47
    sget-object v0, Lg61;->CREATING:Lg61;

    .line 48
    .line 49
    invoke-virtual {p0, p1, v0}, Lm5;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    if-eqz p0, :cond_1

    .line 54
    .line 55
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 56
    .line 57
    return-object p0

    .line 58
    :cond_1
    throw v1

    .line 59
    :cond_2
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 60
    .line 61
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    return-object v1

    .line 65
    :cond_3
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    throw v1
.end method

.method public l()Lzc;
    .locals 2

    .line 1
    new-instance v0, Lzc;

    .line 2
    .line 3
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lzr0;

    .line 6
    .line 7
    invoke-static {p0}, Lhu0;->a(Lio;)Lhu0;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const/4 v1, 0x5

    .line 12
    invoke-direct {v0, v1, p0}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    return-object v0
.end method

.method public m(Lfw0;)J
    .locals 2

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Llw0;

    .line 4
    .line 5
    invoke-static {p1}, Llw0;->f(Lfw0;)V

    .line 6
    .line 7
    .line 8
    iget v0, p1, Lfw0;->a:I

    .line 9
    .line 10
    iget-object v1, p0, Llw0;->i0:Landroid/util/SparseArray;

    .line 11
    .line 12
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-nez v1, :cond_3

    .line 17
    .line 18
    iget-object v1, p0, Llw0;->Z:Lio/flutter/embedding/engine/renderer/e;

    .line 19
    .line 20
    if-eqz v1, :cond_2

    .line 21
    .line 22
    iget-object v1, p0, Llw0;->X:Lt60;

    .line 23
    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    iget-object p0, p0, Llw0;->V:Lw40;

    .line 27
    .line 28
    iget-object p1, p1, Lfw0;->b:Ljava/lang/String;

    .line 29
    .line 30
    iget-object p0, p0, Lw40;->a:Ljava/util/HashMap;

    .line 31
    .line 32
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    if-nez p0, :cond_0

    .line 37
    .line 38
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 39
    .line 40
    const-string v0, "Trying to create a platform view of unregistered type: "

    .line 41
    .line 42
    invoke-static {v0, p1}, Lgp;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p0

    .line 50
    :cond_0
    new-instance p0, Ljava/lang/ClassCastException;

    .line 51
    .line 52
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 53
    .line 54
    .line 55
    throw p0

    .line 56
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 57
    .line 58
    const-string p1, "Flutter view is null. This means the platform views controller doesn\'t have an attached view, view id: "

    .line 59
    .line 60
    invoke-static {v0, p1}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw p0

    .line 68
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 69
    .line 70
    const-string p1, "Texture registry is null. This means that platform views controller was detached, view id: "

    .line 71
    .line 72
    invoke-static {v0, p1}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    throw p0

    .line 80
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 81
    .line 82
    const-string p1, "Trying to create an already created platform view, view id: "

    .line 83
    .line 84
    invoke-static {v0, p1}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    throw p0
.end method

.method public n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    .line 1
    iget v0, p0, Lv21;->V:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    instance-of v0, p2, Ll;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    move-object v0, p2

    .line 12
    check-cast v0, Ll;

    .line 13
    .line 14
    iget v2, v0, Ll;->b0:I

    .line 15
    .line 16
    const/high16 v3, -0x80000000

    .line 17
    .line 18
    and-int v4, v2, v3

    .line 19
    .line 20
    if-eqz v4, :cond_0

    .line 21
    .line 22
    sub-int/2addr v2, v3

    .line 23
    iput v2, v0, Ll;->b0:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    new-instance v0, Ll;

    .line 27
    .line 28
    invoke-direct {v0, p0, p2}, Ll;-><init>(Lv21;Lkotlin/coroutines/Continuation;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object p2, v0, Ll;->Z:Ljava/lang/Object;

    .line 32
    .line 33
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v2

    .line 37
    iget v3, v0, Ll;->b0:I

    .line 38
    .line 39
    if-eqz v3, :cond_2

    .line 40
    .line 41
    if-ne v3, v1, :cond_1

    .line 42
    .line 43
    iget-object p0, v0, Ll;->Y:Lj31;

    .line 44
    .line 45
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 46
    .line 47
    .line 48
    goto :goto_2

    .line 49
    :catchall_0
    move-exception p1

    .line 50
    goto :goto_5

    .line 51
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 52
    .line 53
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    const/4 v2, 0x0

    .line 57
    goto :goto_3

    .line 58
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    new-instance p2, Lj31;

    .line 62
    .line 63
    iget-object v3, v0, Lap;->W:Lkp;

    .line 64
    .line 65
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    invoke-direct {p2, p1, v3}, Lj31;-><init>(Lr30;Lkp;)V

    .line 69
    .line 70
    .line 71
    :try_start_1
    iput-object p2, v0, Ll;->Y:Lj31;

    .line 72
    .line 73
    iput v1, v0, Ll;->b0:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 74
    .line 75
    :try_start_2
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast p0, Lz90;

    .line 78
    .line 79
    invoke-interface {p0, p2, v0}, Lz90;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    if-ne p0, p1, :cond_3

    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 91
    .line 92
    :goto_1
    if-ne p0, v2, :cond_4

    .line 93
    .line 94
    goto :goto_3

    .line 95
    :cond_4
    move-object p0, p2

    .line 96
    :goto_2
    invoke-virtual {p0}, Lap;->l()V

    .line 97
    .line 98
    .line 99
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 100
    .line 101
    :goto_3
    return-object v2

    .line 102
    :catchall_1
    move-exception p0

    .line 103
    move-object p1, p0

    .line 104
    :goto_4
    move-object p0, p2

    .line 105
    goto :goto_5

    .line 106
    :catchall_2
    move-exception p1

    .line 107
    goto :goto_4

    .line 108
    :goto_5
    invoke-virtual {p0}, Lap;->l()V

    .line 109
    .line 110
    .line 111
    throw p1

    .line 112
    :pswitch_0
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 113
    .line 114
    check-cast p0, Lq30;

    .line 115
    .line 116
    new-instance v0, Lfu;

    .line 117
    .line 118
    invoke-direct {v0, p1, v1}, Lfu;-><init>(Lr30;I)V

    .line 119
    .line 120
    .line 121
    invoke-interface {p0, v0, p2}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object p1

    .line 129
    if-ne p0, p1, :cond_5

    .line 130
    .line 131
    goto :goto_6

    .line 132
    :cond_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 133
    .line 134
    :goto_6
    return-object p0

    .line 135
    :pswitch_data_0
    .packed-switch 0x15
        :pswitch_0
    .end packed-switch
.end method

.method public o(Ljava/lang/Object;)V
    .locals 3

    .line 1
    check-cast p1, Lj1;

    .line 2
    .line 3
    iget-object v0, p0, Lv21;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lk80;

    .line 6
    .line 7
    iget-object v1, v0, Lk80;->E:Ljava/util/ArrayDeque;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pollLast()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Lg80;

    .line 14
    .line 15
    const-string v2, "FragmentManager"

    .line 16
    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    new-instance p1, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v0, "No Activities were started for result for "

    .line 22
    .line 23
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_0
    iget-object p0, v1, Lg80;->V:Ljava/lang/String;

    .line 38
    .line 39
    iget v1, v1, Lg80;->W:I

    .line 40
    .line 41
    iget-object v0, v0, Lk80;->c:Lx0;

    .line 42
    .line 43
    invoke-virtual {v0, p0}, Lx0;->o(Ljava/lang/String;)Lw70;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    new-instance p1, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    const-string v0, "Activity result delivered for unknown Fragment "

    .line 52
    .line 53
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :cond_1
    iget p0, p1, Lj1;->V:I

    .line 68
    .line 69
    iget-object p1, p1, Lj1;->W:Landroid/content/Intent;

    .line 70
    .line 71
    invoke-virtual {v0, v1, p0, p1}, Lw70;->p(IILandroid/content/Intent;)V

    .line 72
    .line 73
    .line 74
    return-void
.end method

.method public onError(Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast p0, Lxg;

    .line 7
    .line 8
    iget-object v0, p0, Lxg;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-nez v0, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const-string v0, "CameraPresencePrvdr"

    .line 18
    .line 19
    const-string v1, "Error from source camera presence observable. Triggering refresh."

    .line 20
    .line 21
    invoke-static {v0, v1, p1}, Lnf2;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Lxg;->h:Lkv0;

    .line 25
    .line 26
    if-eqz p0, :cond_1

    .line 27
    .line 28
    invoke-virtual {p0}, Lkv0;->a()Lkn0;

    .line 29
    .line 30
    .line 31
    :cond_1
    :goto_0
    return-void
.end method

.method public p(Ljava/lang/Object;)V
    .locals 8

    .line 1
    check-cast p1, Ljava/util/List;

    .line 2
    .line 3
    iget-object v0, p0, Lv21;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lxg;

    .line 6
    .line 7
    iget-object v0, v0, Lxg;->l:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    goto/16 :goto_10

    .line 16
    .line 17
    :cond_0
    iget-object v0, p0, Lv21;->W:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v0, Lxg;

    .line 20
    .line 21
    iget-object v1, v0, Lxg;->f:Lye;

    .line 22
    .line 23
    if-nez v1, :cond_1

    .line 24
    .line 25
    goto/16 :goto_10

    .line 26
    .line 27
    :cond_1
    iget-object v2, v0, Lxg;->g:Lch;

    .line 28
    .line 29
    if-nez v2, :cond_2

    .line 30
    .line 31
    goto/16 :goto_10

    .line 32
    .line 33
    :cond_2
    iget-object v0, v0, Lxg;->i:Lvi;

    .line 34
    .line 35
    if-nez v0, :cond_3

    .line 36
    .line 37
    goto/16 :goto_10

    .line 38
    .line 39
    :cond_3
    if-eqz p1, :cond_4

    .line 40
    .line 41
    new-instance v3, Ljava/util/ArrayList;

    .line 42
    .line 43
    invoke-static {p1}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 48
    .line 49
    .line 50
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 55
    .line 56
    .line 57
    move-result v4

    .line 58
    if-eqz v4, :cond_5

    .line 59
    .line 60
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v4

    .line 64
    check-cast v4, Lrf;

    .line 65
    .line 66
    invoke-virtual {v4}, Lrf;->a()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v4

    .line 70
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_4
    sget-object v3, Ljz;->V:Ljz;

    .line 75
    .line 76
    :cond_5
    const/4 p1, 0x0

    .line 77
    :try_start_0
    iget-object v4, p0, Lv21;->W:Ljava/lang/Object;

    .line 78
    .line 79
    check-cast v4, Lxg;

    .line 80
    .line 81
    iget-object v4, v4, Lxg;->k:Ljava/util/List;

    .line 82
    .line 83
    iget-object v5, v1, Lye;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 84
    .line 85
    invoke-virtual {v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 86
    .line 87
    .line 88
    move-result v5

    .line 89
    if-eqz v5, :cond_6

    .line 90
    .line 91
    sget-object v5, Ljz;->V:Ljz;

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_6
    invoke-virtual {v1, v3}, Lye;->a(Ljava/util/List;)Ljava/util/LinkedHashSet;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    invoke-static {v5}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 99
    .line 100
    .line 101
    move-result-object v5

    .line 102
    :goto_1
    new-instance v6, Ljava/util/ArrayList;

    .line 103
    .line 104
    invoke-static {v5}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 105
    .line 106
    .line 107
    move-result v7

    .line 108
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 109
    .line 110
    .line 111
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 112
    .line 113
    .line 114
    move-result-object v5

    .line 115
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 116
    .line 117
    .line 118
    move-result v7

    .line 119
    if-eqz v7, :cond_7

    .line 120
    .line 121
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v7

    .line 125
    check-cast v7, Ljava/lang/String;

    .line 126
    .line 127
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    .line 129
    .line 130
    invoke-static {v7, p1, p1}, Lmx1;->a(Ljava/lang/String;Ljava/lang/String;Lr7;)Lrf;

    .line 131
    .line 132
    .line 133
    move-result-object v7

    .line 134
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 135
    .line 136
    .line 137
    goto :goto_2

    .line 138
    :catch_0
    move-exception v0

    .line 139
    goto :goto_3

    .line 140
    :cond_7
    invoke-static {v4}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 141
    .line 142
    .line 143
    move-result-object v4

    .line 144
    invoke-static {v6}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    invoke-static {v4, v5}, Lk61;->a(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    .line 149
    .line 150
    .line 151
    move-result-object v4

    .line 152
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    .line 153
    .line 154
    .line 155
    move-result v5

    .line 156
    if-nez v5, :cond_8

    .line 157
    .line 158
    invoke-virtual {v2}, Lch;->c()Ljava/util/LinkedHashSet;

    .line 159
    .line 160
    .line 161
    move-result-object v2

    .line 162
    invoke-virtual {v0, v2, v4}, Lvi;->b(Ljava/util/LinkedHashSet;Ljava/util/Set;)Z

    .line 163
    .line 164
    .line 165
    move-result v0

    .line 166
    if-eqz v0, :cond_8

    .line 167
    .line 168
    const-string v0, "CameraPresencePrvdr"

    .line 169
    .line 170
    const-string v2, "Camera removal update invalid. Aborting."

    .line 171
    .line 172
    invoke-static {v0, v2}, Lnf2;->k(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 173
    .line 174
    .line 175
    return-void

    .line 176
    :goto_3
    const-string v2, "CameraPresencePrvdr"

    .line 177
    .line 178
    const-string v4, "Failed to interrogate camera factory. Falling back to full update."

    .line 179
    .line 180
    invoke-static {v2, v4, v0}, Lnf2;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 181
    .line 182
    .line 183
    :cond_8
    :try_start_1
    invoke-virtual {v1, v3}, Lye;->d(Ljava/util/List;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 184
    .line 185
    .line 186
    invoke-virtual {v1}, Lye;->b()Ljava/util/Set;

    .line 187
    .line 188
    .line 189
    move-result-object v0

    .line 190
    new-instance v1, Ljava/util/ArrayList;

    .line 191
    .line 192
    invoke-static {v0}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 193
    .line 194
    .line 195
    move-result v2

    .line 196
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 197
    .line 198
    .line 199
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 204
    .line 205
    .line 206
    move-result v2

    .line 207
    if-eqz v2, :cond_9

    .line 208
    .line 209
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object v2

    .line 213
    check-cast v2, Ljava/lang/String;

    .line 214
    .line 215
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 216
    .line 217
    .line 218
    invoke-static {v2, p1, p1}, Lmx1;->a(Ljava/lang/String;Ljava/lang/String;Lr7;)Lrf;

    .line 219
    .line 220
    .line 221
    move-result-object v2

    .line 222
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 223
    .line 224
    .line 225
    goto :goto_4

    .line 226
    :cond_9
    iget-object v0, p0, Lv21;->W:Ljava/lang/Object;

    .line 227
    .line 228
    check-cast v0, Lxg;

    .line 229
    .line 230
    iget-object v0, v0, Lxg;->k:Ljava/util/List;

    .line 231
    .line 232
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 233
    .line 234
    .line 235
    move-result v0

    .line 236
    if-eqz v0, :cond_a

    .line 237
    .line 238
    goto/16 :goto_10

    .line 239
    .line 240
    :cond_a
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 241
    .line 242
    check-cast p0, Lxg;

    .line 243
    .line 244
    iget-object v0, p0, Lxg;->k:Ljava/util/List;

    .line 245
    .line 246
    invoke-static {v0}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 247
    .line 248
    .line 249
    move-result-object v0

    .line 250
    invoke-virtual {v1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 251
    .line 252
    .line 253
    move-result v2

    .line 254
    if-eqz v2, :cond_b

    .line 255
    .line 256
    goto/16 :goto_10

    .line 257
    .line 258
    :cond_b
    iget-object v2, p0, Lxg;->d:Ljava/lang/Object;

    .line 259
    .line 260
    monitor-enter v2

    .line 261
    :try_start_2
    iget-object v3, p0, Lxg;->e:Ljava/util/concurrent/ScheduledFuture;

    .line 262
    .line 263
    const/4 v4, 0x0

    .line 264
    if-eqz v3, :cond_c

    .line 265
    .line 266
    const-string v3, "CameraPresencePrvdr"

    .line 267
    .line 268
    const-string v5, "Camera list updated. Cancelling any pending retries."

    .line 269
    .line 270
    invoke-static {v3, v5}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    .line 272
    .line 273
    iget-object v3, p0, Lxg;->e:Ljava/util/concurrent/ScheduledFuture;

    .line 274
    .line 275
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 276
    .line 277
    .line 278
    invoke-interface {v3, v4}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 279
    .line 280
    .line 281
    iput-object p1, p0, Lxg;->e:Ljava/util/concurrent/ScheduledFuture;

    .line 282
    .line 283
    goto :goto_5

    .line 284
    :catchall_0
    move-exception p0

    .line 285
    goto/16 :goto_f

    .line 286
    .line 287
    :cond_c
    :goto_5
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 288
    .line 289
    monitor-exit v2

    .line 290
    invoke-static {v0}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 291
    .line 292
    .line 293
    move-result-object p1

    .line 294
    invoke-static {v1}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 295
    .line 296
    .line 297
    move-result-object v2

    .line 298
    invoke-static {v2, p1}, Lk61;->a(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    .line 299
    .line 300
    .line 301
    move-result-object v3

    .line 302
    invoke-static {p1, v2}, Lk61;->a(Ljava/util/Set;Ljava/util/Set;)Ljava/util/Set;

    .line 303
    .line 304
    .line 305
    move-result-object p1

    .line 306
    new-instance v2, Ljava/util/ArrayList;

    .line 307
    .line 308
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 309
    .line 310
    .line 311
    new-instance v5, Ljava/util/ArrayList;

    .line 312
    .line 313
    invoke-static {v1}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 314
    .line 315
    .line 316
    move-result v6

    .line 317
    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    .line 318
    .line 319
    .line 320
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 321
    .line 322
    .line 323
    move-result v6

    .line 324
    :goto_6
    if-ge v4, v6, :cond_d

    .line 325
    .line 326
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v7

    .line 330
    add-int/lit8 v4, v4, 0x1

    .line 331
    .line 332
    check-cast v7, Lrf;

    .line 333
    .line 334
    invoke-virtual {v7}, Lrf;->a()Ljava/lang/String;

    .line 335
    .line 336
    .line 337
    move-result-object v7

    .line 338
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 339
    .line 340
    .line 341
    goto :goto_6

    .line 342
    :cond_d
    :try_start_3
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 343
    .line 344
    .line 345
    move-result-object v4

    .line 346
    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 347
    .line 348
    .line 349
    move-result v6

    .line 350
    if-eqz v6, :cond_e

    .line 351
    .line 352
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 353
    .line 354
    .line 355
    move-result-object v6

    .line 356
    check-cast v6, Lrf;

    .line 357
    .line 358
    invoke-virtual {v6}, Lrf;->a()Ljava/lang/String;

    .line 359
    .line 360
    .line 361
    move-result-object v6

    .line 362
    invoke-virtual {p0, v6}, Lxg;->c(Ljava/lang/String;)V

    .line 363
    .line 364
    .line 365
    goto :goto_7

    .line 366
    :catch_1
    move-exception v1

    .line 367
    goto/16 :goto_a

    .line 368
    .line 369
    :cond_e
    iget-object v4, p0, Lxg;->g:Lch;

    .line 370
    .line 371
    if-eqz v4, :cond_f

    .line 372
    .line 373
    const-string v6, "CameraPresencePrvdr"

    .line 374
    .line 375
    const-string v7, "Updating CameraRepository..."

    .line 376
    .line 377
    invoke-static {v6, v7}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    .line 379
    .line 380
    invoke-virtual {v4, v5}, Lch;->a(Ljava/util/List;)V

    .line 381
    .line 382
    .line 383
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 384
    .line 385
    .line 386
    const-string v4, "CameraPresencePrvdr"

    .line 387
    .line 388
    const-string v6, "CameraRepository updated successfully."

    .line 389
    .line 390
    invoke-static {v4, v6}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 391
    .line 392
    .line 393
    :cond_f
    iget-object v4, p0, Lxg;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 394
    .line 395
    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->isEmpty()Z

    .line 396
    .line 397
    .line 398
    move-result v4

    .line 399
    if-nez v4, :cond_10

    .line 400
    .line 401
    const-string v4, "CameraPresencePrvdr"

    .line 402
    .line 403
    new-instance v6, Ljava/lang/StringBuilder;

    .line 404
    .line 405
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 406
    .line 407
    .line 408
    const-string v7, "Updating "

    .line 409
    .line 410
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 411
    .line 412
    .line 413
    iget-object v7, p0, Lxg;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 414
    .line 415
    invoke-virtual {v7}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    .line 416
    .line 417
    .line 418
    move-result v7

    .line 419
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 420
    .line 421
    .line 422
    const-string v7, " dependent listeners..."

    .line 423
    .line 424
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 425
    .line 426
    .line 427
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v6

    .line 431
    invoke-static {v4, v6}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 432
    .line 433
    .line 434
    iget-object v4, p0, Lxg;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 435
    .line 436
    invoke-virtual {v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 437
    .line 438
    .line 439
    move-result-object v4

    .line 440
    :goto_8
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 441
    .line 442
    .line 443
    move-result v6

    .line 444
    if-eqz v6, :cond_10

    .line 445
    .line 446
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 447
    .line 448
    .line 449
    move-result-object v6

    .line 450
    check-cast v6, Lsh0;

    .line 451
    .line 452
    invoke-interface {v6, v5}, Lsh0;->a(Ljava/util/List;)V

    .line 453
    .line 454
    .line 455
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 456
    .line 457
    .line 458
    goto :goto_8

    .line 459
    :cond_10
    iput-object v1, p0, Lxg;->k:Ljava/util/List;

    .line 460
    .line 461
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 462
    .line 463
    .line 464
    move-result-object v1

    .line 465
    :goto_9
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 466
    .line 467
    .line 468
    move-result v4

    .line 469
    if-eqz v4, :cond_11

    .line 470
    .line 471
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 472
    .line 473
    .line 474
    move-result-object v4

    .line 475
    check-cast v4, Lrf;

    .line 476
    .line 477
    invoke-virtual {v4}, Lrf;->a()Ljava/lang/String;

    .line 478
    .line 479
    .line 480
    move-result-object v4

    .line 481
    invoke-virtual {p0, v4}, Lxg;->a(Ljava/lang/String;)V

    .line 482
    .line 483
    .line 484
    goto :goto_9

    .line 485
    :cond_11
    invoke-virtual {p0, v3, p1}, Lxg;->b(Ljava/util/Set;Ljava/util/Set;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 486
    .line 487
    .line 488
    goto/16 :goto_10

    .line 489
    .line 490
    :goto_a
    const-string v4, "CameraPresencePrvdr"

    .line 491
    .line 492
    const-string v5, "A core module failed to update. Rolling back changes."

    .line 493
    .line 494
    invoke-static {v4, v5, v1}, Lnf2;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 495
    .line 496
    .line 497
    new-instance v1, Ljava/util/ArrayList;

    .line 498
    .line 499
    invoke-static {v0}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 500
    .line 501
    .line 502
    move-result v4

    .line 503
    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 504
    .line 505
    .line 506
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 507
    .line 508
    .line 509
    move-result-object v0

    .line 510
    :goto_b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 511
    .line 512
    .line 513
    move-result v4

    .line 514
    if-eqz v4, :cond_12

    .line 515
    .line 516
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 517
    .line 518
    .line 519
    move-result-object v4

    .line 520
    check-cast v4, Lrf;

    .line 521
    .line 522
    invoke-virtual {v4}, Lrf;->a()Ljava/lang/String;

    .line 523
    .line 524
    .line 525
    move-result-object v4

    .line 526
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 527
    .line 528
    .line 529
    goto :goto_b

    .line 530
    :cond_12
    new-instance v0, Lt21;

    .line 531
    .line 532
    invoke-direct {v0, v2}, Lt21;-><init>(Ljava/util/ArrayList;)V

    .line 533
    .line 534
    .line 535
    invoke-virtual {v0}, Lt21;->iterator()Ljava/util/Iterator;

    .line 536
    .line 537
    .line 538
    move-result-object v0

    .line 539
    :goto_c
    move-object v2, v0

    .line 540
    check-cast v2, Ls21;

    .line 541
    .line 542
    iget-object v4, v2, Ls21;->V:Ljava/util/ListIterator;

    .line 543
    .line 544
    invoke-interface {v4}, Ljava/util/ListIterator;->hasPrevious()Z

    .line 545
    .line 546
    .line 547
    move-result v4

    .line 548
    if-eqz v4, :cond_13

    .line 549
    .line 550
    iget-object v2, v2, Ls21;->V:Ljava/util/ListIterator;

    .line 551
    .line 552
    invoke-interface {v2}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 553
    .line 554
    .line 555
    move-result-object v2

    .line 556
    check-cast v2, Lsh0;

    .line 557
    .line 558
    :try_start_4
    invoke-interface {v2, v1}, Lsh0;->a(Ljava/util/List;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 559
    .line 560
    .line 561
    goto :goto_c

    .line 562
    :catch_2
    move-exception v4

    .line 563
    const-string v5, "CameraPresencePrvdr"

    .line 564
    .line 565
    new-instance v6, Ljava/lang/StringBuilder;

    .line 566
    .line 567
    const-string v7, "Failed to rollback listener: "

    .line 568
    .line 569
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 570
    .line 571
    .line 572
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 573
    .line 574
    .line 575
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 576
    .line 577
    .line 578
    move-result-object v2

    .line 579
    invoke-static {v5, v2, v4}, Lnf2;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 580
    .line 581
    .line 582
    goto :goto_c

    .line 583
    :cond_13
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 584
    .line 585
    .line 586
    move-result-object p1

    .line 587
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 588
    .line 589
    .line 590
    move-result v0

    .line 591
    if-eqz v0, :cond_14

    .line 592
    .line 593
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 594
    .line 595
    .line 596
    move-result-object v0

    .line 597
    check-cast v0, Lrf;

    .line 598
    .line 599
    invoke-virtual {v0}, Lrf;->a()Ljava/lang/String;

    .line 600
    .line 601
    .line 602
    move-result-object v0

    .line 603
    invoke-virtual {p0, v0}, Lxg;->a(Ljava/lang/String;)V

    .line 604
    .line 605
    .line 606
    goto :goto_d

    .line 607
    :cond_14
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 608
    .line 609
    .line 610
    move-result-object p1

    .line 611
    :goto_e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 612
    .line 613
    .line 614
    move-result v0

    .line 615
    if-eqz v0, :cond_15

    .line 616
    .line 617
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 618
    .line 619
    .line 620
    move-result-object v0

    .line 621
    check-cast v0, Lrf;

    .line 622
    .line 623
    invoke-virtual {v0}, Lrf;->a()Ljava/lang/String;

    .line 624
    .line 625
    .line 626
    move-result-object v0

    .line 627
    invoke-virtual {p0, v0}, Lxg;->c(Ljava/lang/String;)V

    .line 628
    .line 629
    .line 630
    goto :goto_e

    .line 631
    :goto_f
    monitor-exit v2

    .line 632
    throw p0

    .line 633
    :catch_3
    move-exception p0

    .line 634
    const-string p1, "CameraPresencePrvdr"

    .line 635
    .line 636
    const-string v0, "CameraFactory failed to update. The camera list may be stale until the next update."

    .line 637
    .line 638
    invoke-static {p1, v0, p0}, Lnf2;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 639
    .line 640
    .line 641
    :cond_15
    :goto_10
    return-void
.end method

.method public q()Ljava/util/ArrayList;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Landroid/content/Context;

    .line 9
    .line 10
    const-class v1, Lcom/google/mlkit/common/internal/MlKitComponentDiscoveryService;

    .line 11
    .line 12
    const-string v2, "ComponentDiscovery"

    .line 13
    .line 14
    const/4 v3, 0x0

    .line 15
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 16
    .line 17
    .line 18
    move-result-object v4

    .line 19
    if-nez v4, :cond_0

    .line 20
    .line 21
    const-string p0, "Context has no PackageManager."

    .line 22
    .line 23
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    new-instance v5, Landroid/content/ComponentName;

    .line 28
    .line 29
    invoke-direct {v5, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 30
    .line 31
    .line 32
    const/16 p0, 0x80

    .line 33
    .line 34
    invoke-virtual {v4, v5, p0}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    if-nez p0, :cond_1

    .line 39
    .line 40
    new-instance p0, Ljava/lang/StringBuilder;

    .line 41
    .line 42
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    const-string v1, " has no service info."

    .line 49
    .line 50
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_1
    iget-object v3, p0, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :catch_0
    const-string p0, "Application info not found."

    .line 65
    .line 66
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    :goto_0
    if-nez v3, :cond_2

    .line 70
    .line 71
    const-string p0, "Could not retrieve metadata, returning empty list of registrars."

    .line 72
    .line 73
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 74
    .line 75
    .line 76
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 77
    .line 78
    goto :goto_2

    .line 79
    :cond_2
    new-instance p0, Ljava/util/ArrayList;

    .line 80
    .line 81
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 82
    .line 83
    .line 84
    invoke-virtual {v3}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 93
    .line 94
    .line 95
    move-result v2

    .line 96
    if-eqz v2, :cond_4

    .line 97
    .line 98
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v2

    .line 102
    check-cast v2, Ljava/lang/String;

    .line 103
    .line 104
    invoke-virtual {v3, v2}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v4

    .line 108
    const-string v5, "com.google.firebase.components.ComponentRegistrar"

    .line 109
    .line 110
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v4

    .line 114
    if-eqz v4, :cond_3

    .line 115
    .line 116
    const-string v4, "com.google.firebase.components:"

    .line 117
    .line 118
    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 119
    .line 120
    .line 121
    move-result v4

    .line 122
    if-eqz v4, :cond_3

    .line 123
    .line 124
    const/16 v4, 0x1f

    .line 125
    .line 126
    invoke-virtual {v2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_4
    :goto_2
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 135
    .line 136
    .line 137
    move-result-object p0

    .line 138
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 139
    .line 140
    .line 141
    move-result v1

    .line 142
    if-eqz v1, :cond_5

    .line 143
    .line 144
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v1

    .line 148
    check-cast v1, Ljava/lang/String;

    .line 149
    .line 150
    new-instance v2, Lvn;

    .line 151
    .line 152
    const/4 v3, 0x0

    .line 153
    invoke-direct {v2, v3, v1}, Lvn;-><init>(ILjava/lang/Object;)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 157
    .line 158
    .line 159
    goto :goto_3

    .line 160
    :cond_5
    return-object v0
.end method

.method public r(I)V
    .locals 1

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Llw0;

    .line 4
    .line 5
    iget-object p0, p0, Llw0;->f0:Landroid/util/SparseArray;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    new-instance p0, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v0, "Disposing unknown platform view with id: "

    .line 16
    .line 17
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    const-string p1, "PlatformViewsController"

    .line 28
    .line 29
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :cond_0
    invoke-static {}, Lox0;->a()V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public s(Ldh1;Ljava/util/ArrayList;ILjava/util/List;)Lf20;
    .locals 4

    .line 1
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-lt p3, v0, :cond_8

    .line 6
    .line 7
    iget-object p2, p1, Ldh1;->d:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p2, Ljava/util/Set;

    .line 10
    .line 11
    invoke-static {p2, p4}, Lk61;->b(Ljava/util/Set;Ljava/util/Collection;)Ljava/util/LinkedHashSet;

    .line 12
    .line 13
    .line 14
    move-result-object p2

    .line 15
    new-instance p3, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    const-string p4, "getFeatureListResolvedByPriority: features = "

    .line 18
    .line 19
    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const-string p4, ", useCases = "

    .line 26
    .line 27
    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    iget-object p4, p1, Ldh1;->f:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast p4, Ljava/util/List;

    .line 33
    .line 34
    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p3

    .line 41
    const-string p4, "DefaultFeatureGroupResolver"

    .line 42
    .line 43
    invoke-static {p4, p3}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    new-instance p3, Ljava/util/ArrayList;

    .line 47
    .line 48
    invoke-static {p2}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 49
    .line 50
    .line 51
    move-result p4

    .line 52
    invoke-direct {p3, p4}, Ljava/util/ArrayList;-><init>(I)V

    .line 53
    .line 54
    .line 55
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 56
    .line 57
    .line 58
    move-result-object p4

    .line 59
    :goto_0
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    .line 60
    .line 61
    .line 62
    move-result v0

    .line 63
    if-eqz v0, :cond_0

    .line 64
    .line 65
    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    check-cast v0, Lyd0;

    .line 70
    .line 71
    invoke-virtual {v0}, Lyd0;->a()Lg20;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_0
    invoke-static {p3}, Lfm;->D(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 80
    .line 81
    .line 82
    move-result-object p3

    .line 83
    invoke-static {p3}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 84
    .line 85
    .line 86
    move-result-object p3

    .line 87
    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 88
    .line 89
    .line 90
    move-result-object p3

    .line 91
    :cond_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    .line 92
    .line 93
    .line 94
    move-result p4

    .line 95
    if-eqz p4, :cond_4

    .line 96
    .line 97
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object p4

    .line 101
    check-cast p4, Lg20;

    .line 102
    .line 103
    new-instance v0, Ljava/util/ArrayList;

    .line 104
    .line 105
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .line 107
    .line 108
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    :cond_2
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    if-eqz v2, :cond_3

    .line 117
    .line 118
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    move-object v3, v2

    .line 123
    check-cast v3, Lyd0;

    .line 124
    .line 125
    invoke-virtual {v3}, Lyd0;->a()Lg20;

    .line 126
    .line 127
    .line 128
    move-result-object v3

    .line 129
    if-ne v3, p4, :cond_2

    .line 130
    .line 131
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_3
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 136
    .line 137
    .line 138
    move-result p4

    .line 139
    const/4 v0, 0x1

    .line 140
    if-le p4, v0, :cond_1

    .line 141
    .line 142
    goto :goto_3

    .line 143
    :cond_4
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 144
    .line 145
    check-cast p0, Ltf;

    .line 146
    .line 147
    new-instance p3, Lv21;

    .line 148
    .line 149
    const/4 p4, 0x2

    .line 150
    invoke-direct {p3, p4, p2}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 151
    .line 152
    .line 153
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 158
    .line 159
    .line 160
    move-result v1

    .line 161
    const-string v2, "CameraInfoInternal"

    .line 162
    .line 163
    if-eqz v1, :cond_6

    .line 164
    .line 165
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v1

    .line 169
    check-cast v1, Lyd0;

    .line 170
    .line 171
    invoke-virtual {v1, p0, p1}, Lyd0;->b(Ltf;Ldh1;)Z

    .line 172
    .line 173
    .line 174
    move-result v3

    .line 175
    if-nez v3, :cond_5

    .line 176
    .line 177
    new-instance p0, Ljava/lang/StringBuilder;

    .line 178
    .line 179
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 180
    .line 181
    .line 182
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 183
    .line 184
    .line 185
    const-string p1, " is not supported."

    .line 186
    .line 187
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 188
    .line 189
    .line 190
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    invoke-static {v2, p0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    goto :goto_3

    .line 198
    :cond_6
    :try_start_0
    invoke-static {p0, p1, p3}, Lxh2;->a(Ltf;Ldh1;Lv21;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lki; {:try_start_0 .. :try_end_0} :catch_0

    .line 199
    .line 200
    .line 201
    new-instance p0, Lb20;

    .line 202
    .line 203
    new-instance p1, Lv21;

    .line 204
    .line 205
    invoke-direct {p1, p4, p2}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 206
    .line 207
    .line 208
    invoke-direct {p0, p1}, Lb20;-><init>(Lv21;)V

    .line 209
    .line 210
    .line 211
    return-object p0

    .line 212
    :catch_0
    move-exception p0

    .line 213
    goto :goto_2

    .line 214
    :catch_1
    move-exception p0

    .line 215
    :goto_2
    invoke-static {v2}, Lnf2;->j(Ljava/lang/String;)Ljava/lang/String;

    .line 216
    .line 217
    .line 218
    move-result-object p1

    .line 219
    const/4 p2, 0x3

    .line 220
    invoke-static {p2, p1}, Lnf2;->h(ILjava/lang/String;)Z

    .line 221
    .line 222
    .line 223
    move-result p2

    .line 224
    if-eqz p2, :cond_7

    .line 225
    .line 226
    const-string p2, "CameraInfoInternal.isResolvedFeatureGroupSupported failed"

    .line 227
    .line 228
    invoke-static {p1, p2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 229
    .line 230
    .line 231
    :cond_7
    :goto_3
    sget-object p0, Lc20;->a:Lc20;

    .line 232
    .line 233
    return-object p0

    .line 234
    :cond_8
    add-int/lit8 v0, p3, 0x1

    .line 235
    .line 236
    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object p3

    .line 240
    invoke-static {p3, p4}, Lfm;->t(Ljava/lang/Object;Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 241
    .line 242
    .line 243
    move-result-object p3

    .line 244
    invoke-virtual {p0, p1, p2, v0, p3}, Lv21;->s(Ldh1;Ljava/util/ArrayList;ILjava/util/List;)Lf20;

    .line 245
    .line 246
    .line 247
    move-result-object p3

    .line 248
    instance-of v1, p3, Lb20;

    .line 249
    .line 250
    if-eqz v1, :cond_9

    .line 251
    .line 252
    return-object p3

    .line 253
    :cond_9
    invoke-virtual {p0, p1, p2, v0, p4}, Lv21;->s(Ldh1;Ljava/util/ArrayList;ILjava/util/List;)Lf20;

    .line 254
    .line 255
    .line 256
    move-result-object p0

    .line 257
    return-object p0
.end method

.method public t(Ljava/lang/Throwable;)V
    .locals 6

    .line 1
    iget v0, p0, Lv21;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lol0;

    .line 9
    .line 10
    new-instance p1, Ls5;

    .line 11
    .line 12
    const/16 v0, 0x15

    .line 13
    .line 14
    invoke-direct {p1, v0, p0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    invoke-static {}, Lnh2;->b()Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    const/4 v1, 0x1

    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    invoke-virtual {p1}, Ls5;->run()V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    .line 29
    .line 30
    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 31
    .line 32
    .line 33
    new-instance v2, Landroid/os/Handler;

    .line 34
    .line 35
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 40
    .line 41
    .line 42
    new-instance v3, Lux;

    .line 43
    .line 44
    const/16 v4, 0x13

    .line 45
    .line 46
    invoke-direct {v3, v4, p1, v0}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    const-string v2, "Unable to post to main thread"

    .line 54
    .line 55
    invoke-static {v2, p1}, Lng2;->f(Ljava/lang/String;Z)V

    .line 56
    .line 57
    .line 58
    :try_start_0
    sget-object p1, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 59
    .line 60
    const-wide/16 v2, 0x7530

    .line 61
    .line 62
    invoke-virtual {v0, v2, v3, p1}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    .line 63
    .line 64
    .line 65
    move-result p1
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 66
    if-eqz p1, :cond_a

    .line 67
    .line 68
    :goto_0
    iget-object p1, p0, Lol0;->e:Lzi;

    .line 69
    .line 70
    if-eqz p1, :cond_9

    .line 71
    .line 72
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    iget-object p1, p1, Lzi;->n:Lxg;

    .line 76
    .line 77
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    iget-object p1, p1, Lxg;->n:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 81
    .line 82
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    sub-int/2addr v0, v1

    .line 90
    const/4 v2, 0x0

    .line 91
    if-ltz v0, :cond_4

    .line 92
    .line 93
    move v3, v2

    .line 94
    :goto_1
    invoke-virtual {p1, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    move-object v5, v4

    .line 99
    check-cast v5, Lwg;

    .line 100
    .line 101
    iget-object v5, v5, Lwg;->a:Lol0;

    .line 102
    .line 103
    invoke-virtual {v5, p0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v5

    .line 107
    if-ne v5, v1, :cond_1

    .line 108
    .line 109
    goto :goto_2

    .line 110
    :cond_1
    if-eq v3, v2, :cond_2

    .line 111
    .line 112
    invoke-virtual {p1, v3, v4}, Ljava/util/concurrent/CopyOnWriteArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    :cond_2
    add-int/lit8 v3, v3, 0x1

    .line 116
    .line 117
    :goto_2
    if-eq v2, v0, :cond_3

    .line 118
    .line 119
    add-int/lit8 v2, v2, 0x1

    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_3
    move v2, v3

    .line 123
    :cond_4
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    .line 124
    .line 125
    .line 126
    move-result v0

    .line 127
    if-ge v2, v0, :cond_5

    .line 128
    .line 129
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    .line 130
    .line 131
    .line 132
    move-result v0

    .line 133
    sub-int/2addr v0, v1

    .line 134
    if-gt v2, v0, :cond_5

    .line 135
    .line 136
    :goto_3
    invoke-virtual {p1, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(I)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    if-eq v0, v2, :cond_5

    .line 140
    .line 141
    add-int/lit8 v0, v0, -0x1

    .line 142
    .line 143
    goto :goto_3

    .line 144
    :cond_5
    iget-object p1, p0, Lol0;->e:Lzi;

    .line 145
    .line 146
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 147
    .line 148
    .line 149
    iget-object v0, p1, Lzi;->b:Ljava/lang/Object;

    .line 150
    .line 151
    monitor-enter v0

    .line 152
    :try_start_1
    iget-object v2, p1, Lzi;->e:Landroid/os/Handler;

    .line 153
    .line 154
    const-string v3, "retry_token"

    .line 155
    .line 156
    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 157
    .line 158
    .line 159
    iget-object v2, p1, Lzi;->p:Lyi;

    .line 160
    .line 161
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 162
    .line 163
    .line 164
    move-result v2

    .line 165
    if-eqz v2, :cond_8

    .line 166
    .line 167
    if-eq v2, v1, :cond_7

    .line 168
    .line 169
    const/4 v1, 0x2

    .line 170
    if-eq v2, v1, :cond_6

    .line 171
    .line 172
    const/4 v3, 0x3

    .line 173
    if-eq v2, v3, :cond_6

    .line 174
    .line 175
    goto :goto_4

    .line 176
    :cond_6
    sget-object v2, Lyi;->SHUTDOWN:Lyi;

    .line 177
    .line 178
    iput-object v2, p1, Lzi;->p:Lyi;

    .line 179
    .line 180
    iget-object v2, p1, Lzi;->r:Ljava/lang/Integer;

    .line 181
    .line 182
    invoke-static {v2}, Lzi;->a(Ljava/lang/Integer;)V

    .line 183
    .line 184
    .line 185
    new-instance v2, Lep;

    .line 186
    .line 187
    invoke-direct {v2, v1, p1}, Lep;-><init>(ILjava/lang/Object;)V

    .line 188
    .line 189
    .line 190
    invoke-static {v2}, Ltw1;->a(Lgb;)Lib;

    .line 191
    .line 192
    .line 193
    move-result-object v1

    .line 194
    iput-object v1, p1, Lzi;->q:Lkn0;

    .line 195
    .line 196
    :goto_4
    iget-object p1, p1, Lzi;->q:Lkn0;

    .line 197
    .line 198
    monitor-exit v0

    .line 199
    goto :goto_6

    .line 200
    :catchall_0
    move-exception p0

    .line 201
    goto :goto_5

    .line 202
    :cond_7
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 203
    .line 204
    const-string p1, "CameraX could not be shutdown when it is initializing."

    .line 205
    .line 206
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    throw p0

    .line 210
    :cond_8
    sget-object v1, Lyi;->SHUTDOWN:Lyi;

    .line 211
    .line 212
    iput-object v1, p1, Lzi;->p:Lyi;

    .line 213
    .line 214
    sget-object p1, Lwg0;->X:Lwg0;

    .line 215
    .line 216
    monitor-exit v0

    .line 217
    goto :goto_6

    .line 218
    :goto_5
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 219
    throw p0

    .line 220
    :cond_9
    sget-object p1, Lwg0;->X:Lwg0;

    .line 221
    .line 222
    :goto_6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 223
    .line 224
    .line 225
    iget-object v0, p0, Lol0;->a:Ljava/lang/Object;

    .line 226
    .line 227
    monitor-enter v0

    .line 228
    const/4 v1, 0x0

    .line 229
    :try_start_2
    iput-object v1, p0, Lol0;->c:Lma0;

    .line 230
    .line 231
    iput-object p1, p0, Lol0;->d:Lkn0;

    .line 232
    .line 233
    iget-object p1, p0, Lol0;->h:Ljava/util/HashMap;

    .line 234
    .line 235
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 236
    .line 237
    .line 238
    iget-object p1, p0, Lol0;->i:Ljava/util/HashSet;

    .line 239
    .line 240
    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    .line 241
    .line 242
    .line 243
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 244
    .line 245
    monitor-exit v0

    .line 246
    invoke-virtual {p0, v1, v1}, Lol0;->e(Lzi;Landroid/content/Context;)V

    .line 247
    .line 248
    .line 249
    return-void

    .line 250
    :catchall_1
    move-exception p0

    .line 251
    monitor-exit v0

    .line 252
    throw p0

    .line 253
    :cond_a
    :try_start_3
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 254
    .line 255
    const-string p1, "Timeout to wait main thread execution"

    .line 256
    .line 257
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 258
    .line 259
    .line 260
    throw p0
    :try_end_3
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_0

    .line 261
    :catch_0
    move-exception p0

    .line 262
    new-instance p1, Ldn;

    .line 263
    .line 264
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 265
    .line 266
    .line 267
    throw p1

    .line 268
    :pswitch_0
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 269
    .line 270
    check-cast p0, Lgf0;

    .line 271
    .line 272
    invoke-virtual {p0}, Lr70;->close()V

    .line 273
    .line 274
    .line 275
    return-void

    .line 276
    :pswitch_1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 277
    .line 278
    check-cast p0, Lfb;

    .line 279
    .line 280
    invoke-virtual {p0, p1}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 281
    .line 282
    .line 283
    return-void

    .line 284
    nop

    .line 285
    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, Lv21;->V:I

    .line 2
    .line 3
    sparse-switch v0, :sswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :sswitch_0
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lb8;

    .line 14
    .line 15
    invoke-virtual {p0}, Lb8;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0

    .line 20
    :sswitch_1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    const-string v1, "ResolvedFeatureGroup(features="

    .line 23
    .line 24
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast p0, Ljava/util/LinkedHashSet;

    .line 30
    .line 31
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const/16 p0, 0x29

    .line 35
    .line 36
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0

    .line 44
    :sswitch_2
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast p0, Ljava/lang/String;

    .line 47
    .line 48
    return-object p0

    .line 49
    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_2
        0x2 -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch
.end method

.method public v(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ld3;

    .line 4
    .line 5
    iget-object p0, p0, Ld3;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lb51;

    .line 8
    .line 9
    invoke-interface {p0, p1}, Lb51;->v(Ljava/lang/Exception;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public w(Lmq0;Lg60;)V
    .locals 38

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget v3, v0, Lv21;->V:I

    .line 8
    .line 9
    const/4 v4, 0x2

    .line 10
    const/4 v5, 0x0

    .line 11
    const-string v6, "error"

    .line 12
    .line 13
    const/4 v7, 0x1

    .line 14
    const/4 v8, 0x0

    .line 15
    sparse-switch v3, :sswitch_data_0

    .line 16
    .line 17
    .line 18
    iget-object v0, v0, Lv21;->W:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Ld50;

    .line 21
    .line 22
    iget-object v3, v0, Ld50;->W:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v3, Lfb1;

    .line 25
    .line 26
    if-nez v3, :cond_0

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    iget-object v3, v1, Lmq0;->a:Ljava/lang/String;

    .line 30
    .line 31
    iget-object v1, v1, Lmq0;->b:Ljava/lang/Object;

    .line 32
    .line 33
    const-string v4, "SpellCheck.initiateSpellCheck"

    .line 34
    .line 35
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    if-nez v3, :cond_1

    .line 40
    .line 41
    invoke-virtual {v2}, Lg60;->b()V

    .line 42
    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    :try_start_0
    check-cast v1, Ljava/util/ArrayList;

    .line 46
    .line 47
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    check-cast v3, Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    check-cast v1, Ljava/lang/String;

    .line 58
    .line 59
    iget-object v0, v0, Ld50;->W:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast v0, Lfb1;

    .line 62
    .line 63
    invoke-virtual {v0, v3, v1, v2}, Lfb1;->a(Ljava/lang/String;Ljava/lang/String;Lg60;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    .line 65
    .line 66
    goto :goto_0

    .line 67
    :catch_0
    move-exception v0

    .line 68
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    :goto_0
    return-void

    .line 76
    :sswitch_0
    iget-object v0, v0, Lv21;->W:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast v0, Ldk0;

    .line 79
    .line 80
    iget-object v3, v0, Ldk0;->X:Ljava/lang/Object;

    .line 81
    .line 82
    check-cast v3, Lvx0;

    .line 83
    .line 84
    if-nez v3, :cond_2

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_2
    iget-object v9, v1, Lmq0;->a:Ljava/lang/String;

    .line 88
    .line 89
    iget-object v1, v1, Lmq0;->b:Ljava/lang/Object;

    .line 90
    .line 91
    const-string v10, "ProcessText.processTextAction"

    .line 92
    .line 93
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v10

    .line 97
    if-nez v10, :cond_4

    .line 98
    .line 99
    const-string v0, "ProcessText.queryTextActions"

    .line 100
    .line 101
    invoke-virtual {v9, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 102
    .line 103
    .line 104
    move-result v0

    .line 105
    if-nez v0, :cond_3

    .line 106
    .line 107
    invoke-virtual {v2}, Lg60;->b()V

    .line 108
    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_3
    :try_start_1
    invoke-virtual {v3}, Lvx0;->c()Ljava/util/HashMap;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-virtual {v2, v0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    .line 116
    .line 117
    .line 118
    goto :goto_1

    .line 119
    :catch_1
    move-exception v0

    .line 120
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    goto :goto_1

    .line 128
    :cond_4
    :try_start_2
    check-cast v1, Ljava/util/ArrayList;

    .line 129
    .line 130
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 131
    .line 132
    .line 133
    move-result-object v3

    .line 134
    check-cast v3, Ljava/lang/String;

    .line 135
    .line 136
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v7

    .line 140
    check-cast v7, Ljava/lang/String;

    .line 141
    .line 142
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    check-cast v1, Ljava/lang/Boolean;

    .line 147
    .line 148
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 149
    .line 150
    .line 151
    move-result v1

    .line 152
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 153
    .line 154
    check-cast v0, Lvx0;

    .line 155
    .line 156
    invoke-virtual {v0, v3, v7, v1, v2}, Lvx0;->b(Ljava/lang/String;Ljava/lang/String;ZLg60;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_2

    .line 157
    .line 158
    .line 159
    goto :goto_1

    .line 160
    :catch_2
    move-exception v0

    .line 161
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 166
    .line 167
    .line 168
    :goto_1
    return-void

    .line 169
    :sswitch_1
    iget-object v0, v0, Lv21;->W:Ljava/lang/Object;

    .line 170
    .line 171
    check-cast v0, Lmr1;

    .line 172
    .line 173
    iget-object v3, v0, Lmr1;->W:Ljava/lang/Object;

    .line 174
    .line 175
    move-object v9, v3

    .line 176
    check-cast v9, Lx0;

    .line 177
    .line 178
    if-nez v9, :cond_5

    .line 179
    .line 180
    goto/16 :goto_c

    .line 181
    .line 182
    :cond_5
    iget-object v3, v1, Lmq0;->a:Ljava/lang/String;

    .line 183
    .line 184
    iget-object v1, v1, Lmq0;->b:Ljava/lang/Object;

    .line 185
    .line 186
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    .line 187
    .line 188
    .line 189
    move-result v10

    .line 190
    const/4 v11, 0x3

    .line 191
    const/16 v16, -0x1

    .line 192
    .line 193
    sparse-switch v10, :sswitch_data_1

    .line 194
    .line 195
    .line 196
    goto/16 :goto_2

    .line 197
    .line 198
    :sswitch_2
    const-string v10, "dispose"

    .line 199
    .line 200
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result v3

    .line 204
    if-nez v3, :cond_6

    .line 205
    .line 206
    goto/16 :goto_2

    .line 207
    .line 208
    :cond_6
    const/16 v16, 0x8

    .line 209
    .line 210
    goto/16 :goto_2

    .line 211
    .line 212
    :sswitch_3
    const-string v10, "setDirection"

    .line 213
    .line 214
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 215
    .line 216
    .line 217
    move-result v3

    .line 218
    if-nez v3, :cond_7

    .line 219
    .line 220
    goto/16 :goto_2

    .line 221
    .line 222
    :cond_7
    const/16 v16, 0x7

    .line 223
    .line 224
    goto :goto_2

    .line 225
    :sswitch_4
    const-string v10, "rejectGesture"

    .line 226
    .line 227
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 228
    .line 229
    .line 230
    move-result v3

    .line 231
    if-nez v3, :cond_8

    .line 232
    .line 233
    goto :goto_2

    .line 234
    :cond_8
    const/16 v16, 0x6

    .line 235
    .line 236
    goto :goto_2

    .line 237
    :sswitch_5
    const-string v10, "touch"

    .line 238
    .line 239
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 240
    .line 241
    .line 242
    move-result v3

    .line 243
    if-nez v3, :cond_9

    .line 244
    .line 245
    goto :goto_2

    .line 246
    :cond_9
    const/16 v16, 0x5

    .line 247
    .line 248
    goto :goto_2

    .line 249
    :sswitch_6
    const-string v10, "synchronizeToNativeViewHierarchy"

    .line 250
    .line 251
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 252
    .line 253
    .line 254
    move-result v3

    .line 255
    if-nez v3, :cond_a

    .line 256
    .line 257
    goto :goto_2

    .line 258
    :cond_a
    const/16 v16, 0x4

    .line 259
    .line 260
    goto :goto_2

    .line 261
    :sswitch_7
    const-string v10, "clearFocus"

    .line 262
    .line 263
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 264
    .line 265
    .line 266
    move-result v3

    .line 267
    if-nez v3, :cond_b

    .line 268
    .line 269
    goto :goto_2

    .line 270
    :cond_b
    move/from16 v16, v11

    .line 271
    .line 272
    goto :goto_2

    .line 273
    :sswitch_8
    const-string v10, "resize"

    .line 274
    .line 275
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 276
    .line 277
    .line 278
    move-result v3

    .line 279
    if-nez v3, :cond_c

    .line 280
    .line 281
    goto :goto_2

    .line 282
    :cond_c
    move/from16 v16, v4

    .line 283
    .line 284
    goto :goto_2

    .line 285
    :sswitch_9
    const-string v10, "offset"

    .line 286
    .line 287
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 288
    .line 289
    .line 290
    move-result v3

    .line 291
    if-nez v3, :cond_d

    .line 292
    .line 293
    goto :goto_2

    .line 294
    :cond_d
    move/from16 v16, v7

    .line 295
    .line 296
    goto :goto_2

    .line 297
    :sswitch_a
    const-string v10, "create"

    .line 298
    .line 299
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 300
    .line 301
    .line 302
    move-result v3

    .line 303
    if-nez v3, :cond_e

    .line 304
    .line 305
    goto :goto_2

    .line 306
    :cond_e
    move/from16 v16, v8

    .line 307
    .line 308
    :goto_2
    const-string v3, "left"

    .line 309
    .line 310
    const-string v10, "top"

    .line 311
    .line 312
    const-string v12, "height"

    .line 313
    .line 314
    const-string v13, "width"

    .line 315
    .line 316
    const-string v14, "direction"

    .line 317
    .line 318
    const-string v15, "id"

    .line 319
    .line 320
    packed-switch v16, :pswitch_data_0

    .line 321
    .line 322
    .line 323
    invoke-virtual {v2}, Lg60;->b()V

    .line 324
    .line 325
    .line 326
    goto/16 :goto_c

    .line 327
    .line 328
    :pswitch_0
    check-cast v1, Ljava/util/Map;

    .line 329
    .line 330
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    move-result-object v1

    .line 334
    check-cast v1, Ljava/lang/Integer;

    .line 335
    .line 336
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 337
    .line 338
    .line 339
    move-result v1

    .line 340
    :try_start_3
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 341
    .line 342
    check-cast v0, Lx0;

    .line 343
    .line 344
    iget-object v3, v0, Lx0;->X:Ljava/lang/Object;

    .line 345
    .line 346
    check-cast v3, Lkw0;

    .line 347
    .line 348
    invoke-virtual {v3, v1}, Lkw0;->d(I)V

    .line 349
    .line 350
    .line 351
    iget-object v0, v0, Lx0;->Y:Ljava/lang/Object;

    .line 352
    .line 353
    check-cast v0, Lv21;

    .line 354
    .line 355
    invoke-virtual {v0, v1}, Lv21;->r(I)V

    .line 356
    .line 357
    .line 358
    invoke-virtual {v2, v5}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_3

    .line 359
    .line 360
    .line 361
    goto/16 :goto_c

    .line 362
    .line 363
    :catch_3
    move-exception v0

    .line 364
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v0

    .line 368
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 369
    .line 370
    .line 371
    goto/16 :goto_c

    .line 372
    .line 373
    :pswitch_1
    check-cast v1, Ljava/util/Map;

    .line 374
    .line 375
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 376
    .line 377
    .line 378
    move-result-object v3

    .line 379
    check-cast v3, Ljava/lang/Integer;

    .line 380
    .line 381
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 382
    .line 383
    .line 384
    move-result v3

    .line 385
    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    .line 387
    .line 388
    move-result-object v1

    .line 389
    check-cast v1, Ljava/lang/Integer;

    .line 390
    .line 391
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 392
    .line 393
    .line 394
    move-result v1

    .line 395
    :try_start_4
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 396
    .line 397
    check-cast v0, Lx0;

    .line 398
    .line 399
    invoke-virtual {v0, v3, v1}, Lx0;->C(II)V

    .line 400
    .line 401
    .line 402
    invoke-virtual {v2, v5}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_4

    .line 403
    .line 404
    .line 405
    goto/16 :goto_c

    .line 406
    .line 407
    :catch_4
    move-exception v0

    .line 408
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 413
    .line 414
    .line 415
    goto/16 :goto_c

    .line 416
    .line 417
    :pswitch_2
    check-cast v1, Ljava/util/Map;

    .line 418
    .line 419
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 420
    .line 421
    .line 422
    move-result-object v3

    .line 423
    check-cast v3, Ljava/lang/Integer;

    .line 424
    .line 425
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 426
    .line 427
    .line 428
    move-result v3

    .line 429
    const-string v4, "gestureId"

    .line 430
    .line 431
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    .line 433
    .line 434
    move-result-object v1

    .line 435
    check-cast v1, Ljava/lang/Number;

    .line 436
    .line 437
    if-eqz v1, :cond_f

    .line 438
    .line 439
    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    .line 440
    .line 441
    .line 442
    move-result-wide v7

    .line 443
    goto :goto_3

    .line 444
    :cond_f
    const-wide/16 v7, 0x0

    .line 445
    .line 446
    :goto_3
    :try_start_5
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 447
    .line 448
    check-cast v0, Lx0;

    .line 449
    .line 450
    invoke-virtual {v0, v7, v8, v3}, Lx0;->x(JI)V

    .line 451
    .line 452
    .line 453
    invoke-virtual {v2, v5}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_5
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_5

    .line 454
    .line 455
    .line 456
    goto/16 :goto_c

    .line 457
    .line 458
    :catch_5
    move-exception v0

    .line 459
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 460
    .line 461
    .line 462
    move-result-object v0

    .line 463
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 464
    .line 465
    .line 466
    goto/16 :goto_c

    .line 467
    .line 468
    :pswitch_3
    check-cast v1, Ljava/util/List;

    .line 469
    .line 470
    new-instance v20, Lgw0;

    .line 471
    .line 472
    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 473
    .line 474
    .line 475
    move-result-object v3

    .line 476
    check-cast v3, Ljava/lang/Integer;

    .line 477
    .line 478
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 479
    .line 480
    .line 481
    move-result v21

    .line 482
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 483
    .line 484
    .line 485
    move-result-object v3

    .line 486
    move-object/from16 v22, v3

    .line 487
    .line 488
    check-cast v22, Ljava/lang/Number;

    .line 489
    .line 490
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 491
    .line 492
    .line 493
    move-result-object v3

    .line 494
    move-object/from16 v23, v3

    .line 495
    .line 496
    check-cast v23, Ljava/lang/Number;

    .line 497
    .line 498
    invoke-interface {v1, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 499
    .line 500
    .line 501
    move-result-object v3

    .line 502
    check-cast v3, Ljava/lang/Integer;

    .line 503
    .line 504
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 505
    .line 506
    .line 507
    move-result v24

    .line 508
    const/4 v3, 0x4

    .line 509
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 510
    .line 511
    .line 512
    move-result-object v3

    .line 513
    check-cast v3, Ljava/lang/Integer;

    .line 514
    .line 515
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 516
    .line 517
    .line 518
    move-result v25

    .line 519
    const/4 v3, 0x5

    .line 520
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 521
    .line 522
    .line 523
    move-result-object v26

    .line 524
    const/4 v3, 0x6

    .line 525
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 526
    .line 527
    .line 528
    move-result-object v27

    .line 529
    const/4 v3, 0x7

    .line 530
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 531
    .line 532
    .line 533
    move-result-object v3

    .line 534
    check-cast v3, Ljava/lang/Integer;

    .line 535
    .line 536
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 537
    .line 538
    .line 539
    move-result v28

    .line 540
    const/16 v3, 0x8

    .line 541
    .line 542
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 543
    .line 544
    .line 545
    move-result-object v3

    .line 546
    check-cast v3, Ljava/lang/Integer;

    .line 547
    .line 548
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 549
    .line 550
    .line 551
    move-result v29

    .line 552
    const/16 v3, 0x9

    .line 553
    .line 554
    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 555
    .line 556
    .line 557
    move-result-object v3

    .line 558
    check-cast v3, Ljava/lang/Double;

    .line 559
    .line 560
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    .line 561
    .line 562
    .line 563
    move-result-wide v3

    .line 564
    double-to-float v3, v3

    .line 565
    const/16 v4, 0xa

    .line 566
    .line 567
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 568
    .line 569
    .line 570
    move-result-object v4

    .line 571
    check-cast v4, Ljava/lang/Double;

    .line 572
    .line 573
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 574
    .line 575
    .line 576
    move-result-wide v7

    .line 577
    double-to-float v4, v7

    .line 578
    const/16 v7, 0xb

    .line 579
    .line 580
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 581
    .line 582
    .line 583
    move-result-object v7

    .line 584
    check-cast v7, Ljava/lang/Integer;

    .line 585
    .line 586
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 587
    .line 588
    .line 589
    move-result v32

    .line 590
    const/16 v7, 0xc

    .line 591
    .line 592
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 593
    .line 594
    .line 595
    move-result-object v7

    .line 596
    check-cast v7, Ljava/lang/Integer;

    .line 597
    .line 598
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 599
    .line 600
    .line 601
    move-result v33

    .line 602
    const/16 v7, 0xd

    .line 603
    .line 604
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 605
    .line 606
    .line 607
    move-result-object v7

    .line 608
    check-cast v7, Ljava/lang/Integer;

    .line 609
    .line 610
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 611
    .line 612
    .line 613
    move-result v34

    .line 614
    const/16 v7, 0xe

    .line 615
    .line 616
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 617
    .line 618
    .line 619
    move-result-object v7

    .line 620
    check-cast v7, Ljava/lang/Integer;

    .line 621
    .line 622
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 623
    .line 624
    .line 625
    move-result v35

    .line 626
    const/16 v7, 0xf

    .line 627
    .line 628
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 629
    .line 630
    .line 631
    move-result-object v1

    .line 632
    check-cast v1, Ljava/lang/Number;

    .line 633
    .line 634
    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    .line 635
    .line 636
    .line 637
    move-result-wide v36

    .line 638
    move/from16 v30, v3

    .line 639
    .line 640
    move/from16 v31, v4

    .line 641
    .line 642
    invoke-direct/range {v20 .. v37}, Lgw0;-><init>(ILjava/lang/Number;Ljava/lang/Number;IILjava/lang/Object;Ljava/lang/Object;IIFFIIIIJ)V

    .line 643
    .line 644
    .line 645
    move-object/from16 v1, v20

    .line 646
    .line 647
    :try_start_6
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 648
    .line 649
    check-cast v0, Lx0;

    .line 650
    .line 651
    invoke-virtual {v0, v1}, Lx0;->y(Lgw0;)V

    .line 652
    .line 653
    .line 654
    invoke-virtual {v2, v5}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/lang/IllegalStateException; {:try_start_6 .. :try_end_6} :catch_6

    .line 655
    .line 656
    .line 657
    goto/16 :goto_c

    .line 658
    .line 659
    :catch_6
    move-exception v0

    .line 660
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 661
    .line 662
    .line 663
    move-result-object v0

    .line 664
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 665
    .line 666
    .line 667
    goto/16 :goto_c

    .line 668
    .line 669
    :pswitch_4
    check-cast v1, Ljava/lang/Boolean;

    .line 670
    .line 671
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 672
    .line 673
    .line 674
    move-result v1

    .line 675
    :try_start_7
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 676
    .line 677
    check-cast v0, Lx0;

    .line 678
    .line 679
    iget-object v0, v0, Lx0;->Y:Ljava/lang/Object;

    .line 680
    .line 681
    check-cast v0, Lv21;

    .line 682
    .line 683
    iget-object v0, v0, Lv21;->W:Ljava/lang/Object;

    .line 684
    .line 685
    check-cast v0, Llw0;

    .line 686
    .line 687
    iput-boolean v1, v0, Llw0;->l0:Z

    .line 688
    .line 689
    invoke-virtual {v2, v5}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/IllegalStateException; {:try_start_7 .. :try_end_7} :catch_7

    .line 690
    .line 691
    .line 692
    goto/16 :goto_c

    .line 693
    .line 694
    :catch_7
    move-exception v0

    .line 695
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 696
    .line 697
    .line 698
    move-result-object v0

    .line 699
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 700
    .line 701
    .line 702
    goto/16 :goto_c

    .line 703
    .line 704
    :pswitch_5
    check-cast v1, Ljava/lang/Integer;

    .line 705
    .line 706
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 707
    .line 708
    .line 709
    move-result v1

    .line 710
    :try_start_8
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 711
    .line 712
    check-cast v0, Lx0;

    .line 713
    .line 714
    invoke-virtual {v0, v1}, Lx0;->j(I)V

    .line 715
    .line 716
    .line 717
    invoke-virtual {v2, v5}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_8
    .catch Ljava/lang/IllegalStateException; {:try_start_8 .. :try_end_8} :catch_8

    .line 718
    .line 719
    .line 720
    goto/16 :goto_c

    .line 721
    .line 722
    :catch_8
    move-exception v0

    .line 723
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 724
    .line 725
    .line 726
    move-result-object v0

    .line 727
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 728
    .line 729
    .line 730
    goto/16 :goto_c

    .line 731
    .line 732
    :pswitch_6
    check-cast v1, Ljava/util/Map;

    .line 733
    .line 734
    new-instance v16, Ljw0;

    .line 735
    .line 736
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 737
    .line 738
    .line 739
    move-result-object v3

    .line 740
    check-cast v3, Ljava/lang/Integer;

    .line 741
    .line 742
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 743
    .line 744
    .line 745
    move-result v17

    .line 746
    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 747
    .line 748
    .line 749
    move-result-object v3

    .line 750
    check-cast v3, Ljava/lang/Double;

    .line 751
    .line 752
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    .line 753
    .line 754
    .line 755
    move-result-wide v18

    .line 756
    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 757
    .line 758
    .line 759
    move-result-object v1

    .line 760
    check-cast v1, Ljava/lang/Double;

    .line 761
    .line 762
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 763
    .line 764
    .line 765
    move-result-wide v20

    .line 766
    invoke-direct/range {v16 .. v21}, Ljw0;-><init>(IDD)V

    .line 767
    .line 768
    .line 769
    move-object/from16 v1, v16

    .line 770
    .line 771
    :try_start_9
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 772
    .line 773
    check-cast v0, Lx0;

    .line 774
    .line 775
    new-instance v3, Lb5;

    .line 776
    .line 777
    const/16 v4, 0x1c

    .line 778
    .line 779
    invoke-direct {v3, v4, v2}, Lb5;-><init>(ILjava/lang/Object;)V

    .line 780
    .line 781
    .line 782
    invoke-virtual {v0, v1, v3}, Lx0;->z(Ljw0;Lb5;)V
    :try_end_9
    .catch Ljava/lang/IllegalStateException; {:try_start_9 .. :try_end_9} :catch_9

    .line 783
    .line 784
    .line 785
    goto/16 :goto_c

    .line 786
    .line 787
    :catch_9
    move-exception v0

    .line 788
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 789
    .line 790
    .line 791
    move-result-object v0

    .line 792
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 793
    .line 794
    .line 795
    goto/16 :goto_c

    .line 796
    .line 797
    :pswitch_7
    check-cast v1, Ljava/util/Map;

    .line 798
    .line 799
    :try_start_a
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 800
    .line 801
    .line 802
    move-result-object v0

    .line 803
    check-cast v0, Ljava/lang/Integer;

    .line 804
    .line 805
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 806
    .line 807
    .line 808
    move-result v0

    .line 809
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 810
    .line 811
    .line 812
    move-result-object v4

    .line 813
    check-cast v4, Ljava/lang/Double;

    .line 814
    .line 815
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 816
    .line 817
    .line 818
    move-result-wide v11

    .line 819
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 820
    .line 821
    .line 822
    move-result-object v1

    .line 823
    check-cast v1, Ljava/lang/Double;

    .line 824
    .line 825
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 826
    .line 827
    .line 828
    move-result-wide v13

    .line 829
    move v10, v0

    .line 830
    invoke-virtual/range {v9 .. v14}, Lx0;->w(IDD)V

    .line 831
    .line 832
    .line 833
    invoke-virtual {v2, v5}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_a
    .catch Ljava/lang/IllegalStateException; {:try_start_a .. :try_end_a} :catch_a

    .line 834
    .line 835
    .line 836
    goto/16 :goto_c

    .line 837
    .line 838
    :catch_a
    move-exception v0

    .line 839
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 840
    .line 841
    .line 842
    move-result-object v0

    .line 843
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 844
    .line 845
    .line 846
    goto/16 :goto_c

    .line 847
    .line 848
    :pswitch_8
    const-string v4, "hybridFallback"

    .line 849
    .line 850
    check-cast v1, Ljava/util/Map;

    .line 851
    .line 852
    const-string v9, "hybrid"

    .line 853
    .line 854
    invoke-interface {v1, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 855
    .line 856
    .line 857
    move-result v11

    .line 858
    if-eqz v11, :cond_10

    .line 859
    .line 860
    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 861
    .line 862
    .line 863
    move-result-object v9

    .line 864
    check-cast v9, Ljava/lang/Boolean;

    .line 865
    .line 866
    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    .line 867
    .line 868
    .line 869
    move-result v9

    .line 870
    if-eqz v9, :cond_10

    .line 871
    .line 872
    move v9, v7

    .line 873
    goto :goto_4

    .line 874
    :cond_10
    move v9, v8

    .line 875
    :goto_4
    const-string v11, "params"

    .line 876
    .line 877
    invoke-interface {v1, v11}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 878
    .line 879
    .line 880
    move-result v16

    .line 881
    if-eqz v16, :cond_11

    .line 882
    .line 883
    invoke-interface {v1, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 884
    .line 885
    .line 886
    move-result-object v11

    .line 887
    check-cast v11, [B

    .line 888
    .line 889
    invoke-static {v11}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 890
    .line 891
    .line 892
    move-result-object v11

    .line 893
    move-object/from16 v29, v11

    .line 894
    .line 895
    goto :goto_5

    .line 896
    :cond_11
    move-object/from16 v29, v5

    .line 897
    .line 898
    :goto_5
    :try_start_b
    iget-object v11, v0, Lmr1;->W:Ljava/lang/Object;

    .line 899
    .line 900
    check-cast v11, Lx0;

    .line 901
    .line 902
    iget-object v11, v11, Lx0;->X:Ljava/lang/Object;

    .line 903
    .line 904
    check-cast v11, Lkw0;

    .line 905
    .line 906
    iget-object v11, v11, Lkw0;->Y:Lio/flutter/embedding/engine/FlutterJNI;

    .line 907
    .line 908
    if-nez v11, :cond_12

    .line 909
    .line 910
    move v11, v8

    .line 911
    goto :goto_6

    .line 912
    :cond_12
    invoke-virtual {v11}, Lio/flutter/embedding/engine/FlutterJNI;->IsSurfaceControlEnabled()Z

    .line 913
    .line 914
    .line 915
    move-result v11
    :try_end_b
    .catch Ljava/lang/IllegalStateException; {:try_start_b .. :try_end_b} :catch_b

    .line 916
    :goto_6
    const-string v7, "viewType"

    .line 917
    .line 918
    if-nez v11, :cond_18

    .line 919
    .line 920
    if-nez v9, :cond_17

    .line 921
    .line 922
    :try_start_c
    invoke-interface {v1, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 923
    .line 924
    .line 925
    move-result v9

    .line 926
    if-eqz v9, :cond_13

    .line 927
    .line 928
    invoke-interface {v1, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 929
    .line 930
    .line 931
    move-result-object v4

    .line 932
    check-cast v4, Ljava/lang/Boolean;

    .line 933
    .line 934
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 935
    .line 936
    .line 937
    move-result v4

    .line 938
    if-eqz v4, :cond_13

    .line 939
    .line 940
    const/16 v16, 0x1

    .line 941
    .line 942
    goto :goto_7

    .line 943
    :catch_b
    move-exception v0

    .line 944
    goto/16 :goto_b

    .line 945
    .line 946
    :cond_13
    move/from16 v16, v8

    .line 947
    .line 948
    :goto_7
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 949
    .line 950
    .line 951
    move-result-object v4

    .line 952
    check-cast v4, Ljava/lang/Integer;

    .line 953
    .line 954
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 955
    .line 956
    .line 957
    move-result v17

    .line 958
    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 959
    .line 960
    .line 961
    move-result-object v4

    .line 962
    move-object/from16 v18, v4

    .line 963
    .line 964
    check-cast v18, Ljava/lang/String;

    .line 965
    .line 966
    invoke-interface {v1, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 967
    .line 968
    .line 969
    move-result v4

    .line 970
    const-wide/16 v7, 0x0

    .line 971
    .line 972
    if-eqz v4, :cond_14

    .line 973
    .line 974
    invoke-interface {v1, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 975
    .line 976
    .line 977
    move-result-object v4

    .line 978
    check-cast v4, Ljava/lang/Double;

    .line 979
    .line 980
    invoke-virtual {v4}, Ljava/lang/Double;->doubleValue()D

    .line 981
    .line 982
    .line 983
    move-result-wide v9

    .line 984
    move-wide/from16 v19, v9

    .line 985
    .line 986
    goto :goto_8

    .line 987
    :cond_14
    move-wide/from16 v19, v7

    .line 988
    .line 989
    :goto_8
    invoke-interface {v1, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 990
    .line 991
    .line 992
    move-result v4

    .line 993
    if-eqz v4, :cond_15

    .line 994
    .line 995
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 996
    .line 997
    .line 998
    move-result-object v3

    .line 999
    check-cast v3, Ljava/lang/Double;

    .line 1000
    .line 1001
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    .line 1002
    .line 1003
    .line 1004
    move-result-wide v7

    .line 1005
    :cond_15
    move-wide/from16 v21, v7

    .line 1006
    .line 1007
    invoke-interface {v1, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1008
    .line 1009
    .line 1010
    move-result-object v3

    .line 1011
    check-cast v3, Ljava/lang/Double;

    .line 1012
    .line 1013
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    .line 1014
    .line 1015
    .line 1016
    move-result-wide v23

    .line 1017
    invoke-interface {v1, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1018
    .line 1019
    .line 1020
    move-result-object v3

    .line 1021
    check-cast v3, Ljava/lang/Double;

    .line 1022
    .line 1023
    invoke-virtual {v3}, Ljava/lang/Double;->doubleValue()D

    .line 1024
    .line 1025
    .line 1026
    move-result-wide v25

    .line 1027
    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1028
    .line 1029
    .line 1030
    move-result-object v1

    .line 1031
    check-cast v1, Ljava/lang/Integer;

    .line 1032
    .line 1033
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 1034
    .line 1035
    .line 1036
    move-result v27

    .line 1037
    move/from16 v8, v16

    .line 1038
    .line 1039
    new-instance v16, Lfw0;

    .line 1040
    .line 1041
    if-eqz v8, :cond_16

    .line 1042
    .line 1043
    sget-object v1, Lew0;->TEXTURE_WITH_HYBRID_FALLBACK:Lew0;

    .line 1044
    .line 1045
    :goto_9
    move-object/from16 v28, v1

    .line 1046
    .line 1047
    goto :goto_a

    .line 1048
    :cond_16
    sget-object v1, Lew0;->TEXTURE_WITH_VIRTUAL_FALLBACK:Lew0;

    .line 1049
    .line 1050
    goto :goto_9

    .line 1051
    :goto_a
    invoke-direct/range {v16 .. v29}, Lfw0;-><init>(ILjava/lang/String;DDDDILew0;Ljava/nio/ByteBuffer;)V

    .line 1052
    .line 1053
    .line 1054
    move-object/from16 v1, v16

    .line 1055
    .line 1056
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 1057
    .line 1058
    check-cast v0, Lx0;

    .line 1059
    .line 1060
    iget-object v0, v0, Lx0;->Y:Ljava/lang/Object;

    .line 1061
    .line 1062
    check-cast v0, Lv21;

    .line 1063
    .line 1064
    invoke-virtual {v0, v1}, Lv21;->m(Lfw0;)J

    .line 1065
    .line 1066
    .line 1067
    throw v5

    .line 1068
    :cond_17
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v3

    .line 1072
    check-cast v3, Ljava/lang/Integer;

    .line 1073
    .line 1074
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 1075
    .line 1076
    .line 1077
    move-result v17

    .line 1078
    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1079
    .line 1080
    .line 1081
    move-result-object v3

    .line 1082
    move-object/from16 v18, v3

    .line 1083
    .line 1084
    check-cast v18, Ljava/lang/String;

    .line 1085
    .line 1086
    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1087
    .line 1088
    .line 1089
    move-result-object v1

    .line 1090
    check-cast v1, Ljava/lang/Integer;

    .line 1091
    .line 1092
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 1093
    .line 1094
    .line 1095
    move-result v27

    .line 1096
    new-instance v16, Lfw0;

    .line 1097
    .line 1098
    sget-object v28, Lew0;->HYBRID_ONLY:Lew0;

    .line 1099
    .line 1100
    const-wide/16 v19, 0x0

    .line 1101
    .line 1102
    const-wide/16 v21, 0x0

    .line 1103
    .line 1104
    const-wide/16 v23, 0x0

    .line 1105
    .line 1106
    const-wide/16 v25, 0x0

    .line 1107
    .line 1108
    invoke-direct/range {v16 .. v29}, Lfw0;-><init>(ILjava/lang/String;DDDDILew0;Ljava/nio/ByteBuffer;)V

    .line 1109
    .line 1110
    .line 1111
    move-object/from16 v1, v16

    .line 1112
    .line 1113
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 1114
    .line 1115
    check-cast v0, Lx0;

    .line 1116
    .line 1117
    invoke-virtual {v0, v1}, Lx0;->k(Lfw0;)V

    .line 1118
    .line 1119
    .line 1120
    throw v5

    .line 1121
    :cond_18
    invoke-interface {v1, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1122
    .line 1123
    .line 1124
    move-result-object v3

    .line 1125
    check-cast v3, Ljava/lang/Integer;

    .line 1126
    .line 1127
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1128
    .line 1129
    .line 1130
    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1131
    .line 1132
    .line 1133
    move-result-object v3

    .line 1134
    check-cast v3, Ljava/lang/String;

    .line 1135
    .line 1136
    invoke-interface {v1, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1137
    .line 1138
    .line 1139
    move-result-object v1

    .line 1140
    check-cast v1, Ljava/lang/Integer;

    .line 1141
    .line 1142
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1143
    .line 1144
    .line 1145
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 1146
    .line 1147
    check-cast v0, Lx0;

    .line 1148
    .line 1149
    iget-object v0, v0, Lx0;->Z:Ljava/lang/Object;

    .line 1150
    .line 1151
    check-cast v0, Ld50;

    .line 1152
    .line 1153
    iget-object v0, v0, Ld50;->W:Ljava/lang/Object;

    .line 1154
    .line 1155
    check-cast v0, Lkw0;

    .line 1156
    .line 1157
    iget-object v0, v0, Lkw0;->V:Lw40;

    .line 1158
    .line 1159
    iget-object v0, v0, Lw40;->a:Ljava/util/HashMap;

    .line 1160
    .line 1161
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1162
    .line 1163
    .line 1164
    move-result-object v0

    .line 1165
    if-nez v0, :cond_19

    .line 1166
    .line 1167
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 1168
    .line 1169
    new-instance v1, Ljava/lang/StringBuilder;

    .line 1170
    .line 1171
    const-string v4, "Trying to create a platform view of unregistered type: "

    .line 1172
    .line 1173
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1174
    .line 1175
    .line 1176
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1177
    .line 1178
    .line 1179
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1180
    .line 1181
    .line 1182
    move-result-object v1

    .line 1183
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1184
    .line 1185
    .line 1186
    throw v0

    .line 1187
    :cond_19
    new-instance v0, Ljava/lang/ClassCastException;

    .line 1188
    .line 1189
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 1190
    .line 1191
    .line 1192
    throw v0
    :try_end_c
    .catch Ljava/lang/IllegalStateException; {:try_start_c .. :try_end_c} :catch_b

    .line 1193
    :goto_b
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 1194
    .line 1195
    .line 1196
    move-result-object v0

    .line 1197
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1198
    .line 1199
    .line 1200
    :goto_c
    return-void

    .line 1201
    :sswitch_b
    const-string v3, "locale"

    .line 1202
    .line 1203
    iget-object v0, v0, Lv21;->W:Ljava/lang/Object;

    .line 1204
    .line 1205
    check-cast v0, Ldk0;

    .line 1206
    .line 1207
    iget-object v4, v0, Ldk0;->X:Ljava/lang/Object;

    .line 1208
    .line 1209
    check-cast v4, Ld50;

    .line 1210
    .line 1211
    if-nez v4, :cond_1a

    .line 1212
    .line 1213
    goto :goto_f

    .line 1214
    :cond_1a
    iget-object v4, v1, Lmq0;->a:Ljava/lang/String;

    .line 1215
    .line 1216
    const-string v7, "Localization.getStringResource"

    .line 1217
    .line 1218
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1219
    .line 1220
    .line 1221
    move-result v4

    .line 1222
    if-nez v4, :cond_1b

    .line 1223
    .line 1224
    invoke-virtual {v2}, Lg60;->b()V

    .line 1225
    .line 1226
    .line 1227
    goto :goto_f

    .line 1228
    :cond_1b
    iget-object v1, v1, Lmq0;->b:Ljava/lang/Object;

    .line 1229
    .line 1230
    check-cast v1, Lorg/json/JSONObject;

    .line 1231
    .line 1232
    :try_start_d
    const-string v4, "key"

    .line 1233
    .line 1234
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 1235
    .line 1236
    .line 1237
    move-result-object v4

    .line 1238
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 1239
    .line 1240
    .line 1241
    move-result v7

    .line 1242
    if-eqz v7, :cond_1c

    .line 1243
    .line 1244
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 1245
    .line 1246
    .line 1247
    move-result-object v1

    .line 1248
    goto :goto_d

    .line 1249
    :catch_c
    move-exception v0

    .line 1250
    goto :goto_e

    .line 1251
    :cond_1c
    move-object v1, v5

    .line 1252
    :goto_d
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 1253
    .line 1254
    check-cast v0, Ld50;

    .line 1255
    .line 1256
    invoke-virtual {v0, v4, v1}, Ld50;->p(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1257
    .line 1258
    .line 1259
    move-result-object v0

    .line 1260
    invoke-virtual {v2, v0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_c

    .line 1261
    .line 1262
    .line 1263
    goto :goto_f

    .line 1264
    :goto_e
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1265
    .line 1266
    .line 1267
    move-result-object v0

    .line 1268
    invoke-virtual {v2, v6, v0, v5}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1269
    .line 1270
    .line 1271
    :goto_f
    return-void

    .line 1272
    nop

    .line 1273
    :sswitch_data_0
    .sparse-switch
        0x12 -> :sswitch_b
        0x16 -> :sswitch_1
        0x18 -> :sswitch_0
    .end sparse-switch

    .line 1274
    .line 1275
    .line 1276
    .line 1277
    .line 1278
    .line 1279
    .line 1280
    .line 1281
    .line 1282
    .line 1283
    .line 1284
    .line 1285
    .line 1286
    .line 1287
    :sswitch_data_1
    .sparse-switch
        -0x509a5f04 -> :sswitch_a
        -0x3cc89b6d -> :sswitch_9
        -0x37b2634c -> :sswitch_8
        -0x2d106975 -> :sswitch_7
        -0x126acbb2 -> :sswitch_6
        0x696df3f -> :sswitch_5
        0xe5900aa -> :sswitch_4
        0x2261393d -> :sswitch_3
        0x63a5261f -> :sswitch_2
    .end sparse-switch

    .line 1288
    .line 1289
    .line 1290
    .line 1291
    .line 1292
    .line 1293
    .line 1294
    .line 1295
    .line 1296
    .line 1297
    .line 1298
    .line 1299
    .line 1300
    .line 1301
    .line 1302
    .line 1303
    .line 1304
    .line 1305
    .line 1306
    .line 1307
    .line 1308
    .line 1309
    .line 1310
    .line 1311
    .line 1312
    .line 1313
    .line 1314
    .line 1315
    .line 1316
    .line 1317
    .line 1318
    .line 1319
    .line 1320
    .line 1321
    .line 1322
    .line 1323
    .line 1324
    .line 1325
    :pswitch_data_0
    .packed-switch 0x0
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

.method public x()Lzr0;
    .locals 0

    const/4 p0, 0x0

    throw p0
.end method

.method public z(Lio;)V
    .locals 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-interface {p1}, Lio;->e()Ljava/util/Set;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Lf7;

    .line 23
    .line 24
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    iget-object v2, p0, Lv21;->W:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v2, Lzr0;

    .line 30
    .line 31
    invoke-interface {p1, v1}, Lio;->c(Lf7;)Lho;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-interface {p1, v1}, Lio;->f(Lf7;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    invoke-virtual {v2, v1, v3, v4}, Lzr0;->r(Lf7;Lho;Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    return-void
.end method
