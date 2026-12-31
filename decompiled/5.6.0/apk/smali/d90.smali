.class public final Ld90;
.super Lc90;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lku0;


# instance fields
.field public final c:I

.field public final d:I

.field public final e:Lk5;

.field public final synthetic f:Lg90;


# direct methods
.method public constructor <init>(Lg90;IILk5;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ld90;->f:Lg90;

    .line 2
    .line 3
    invoke-direct {p0}, Lc90;-><init>()V

    .line 4
    .line 5
    .line 6
    iput p2, p0, Ld90;->c:I

    .line 7
    .line 8
    iput p3, p0, Ld90;->d:I

    .line 9
    .line 10
    iput-object p4, p0, Ld90;->e:Lk5;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 7

    .line 1
    instance-of v0, p1, Lsu0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    move-object v1, p1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v1, 0x0

    .line 10
    :goto_0
    check-cast v1, Lou0;

    .line 11
    .line 12
    const/4 v2, 0x2

    .line 13
    const/4 v3, 0x1

    .line 14
    if-eqz v1, :cond_8

    .line 15
    .line 16
    instance-of p1, v1, Lx61;

    .line 17
    .line 18
    if-eqz p1, :cond_1

    .line 19
    .line 20
    check-cast v1, Lx61;

    .line 21
    .line 22
    invoke-virtual {v1}, Lx61;->a()Lx61;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    goto :goto_1

    .line 27
    :cond_1
    const-class p1, Lx61;

    .line 28
    .line 29
    invoke-static {p1}, Ln01;->a(Ljava/lang/Class;)Lfl;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-interface {v1, p1}, Lsi1;->n(Lfl;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    check-cast p1, Lx61;

    .line 38
    .line 39
    if-eqz p1, :cond_2

    .line 40
    .line 41
    invoke-virtual {p1}, Lx61;->a()Lx61;

    .line 42
    .line 43
    .line 44
    move-result-object p1

    .line 45
    goto :goto_1

    .line 46
    :cond_2
    new-instance p1, Le31;

    .line 47
    .line 48
    invoke-direct {p1, v1}, Le31;-><init>(Lou0;)V

    .line 49
    .line 50
    .line 51
    new-instance v0, Lx61;

    .line 52
    .line 53
    invoke-direct {v0, v1, p1}, Lx61;-><init>(Lou0;Le31;)V

    .line 54
    .line 55
    .line 56
    move-object p1, v0

    .line 57
    :goto_1
    iget-object v0, p0, Lc90;->b:Lzm;

    .line 58
    .line 59
    new-instance v1, Lqu0;

    .line 60
    .line 61
    invoke-direct {v1, p1}, Lqu0;-><init>(Ljava/lang/Object;)V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v0, v1}, Lej0;->S(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    if-nez v0, :cond_b

    .line 69
    .line 70
    instance-of v0, p1, Ljava/lang/AutoCloseable;

    .line 71
    .line 72
    if-eqz v0, :cond_3

    .line 73
    .line 74
    invoke-virtual {p1}, Lx61;->close()V

    .line 75
    .line 76
    .line 77
    goto :goto_4

    .line 78
    :cond_3
    instance-of v0, p1, Ljava/util/concurrent/ExecutorService;

    .line 79
    .line 80
    if-eqz v0, :cond_7

    .line 81
    .line 82
    check-cast p1, Ljava/util/concurrent/ExecutorService;

    .line 83
    .line 84
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    if-ne p1, v0, :cond_4

    .line 89
    .line 90
    goto :goto_4

    .line 91
    :cond_4
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    if-nez v0, :cond_b

    .line 96
    .line 97
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 98
    .line 99
    .line 100
    const/4 v1, 0x0

    .line 101
    :cond_5
    :goto_2
    if-nez v0, :cond_6

    .line 102
    .line 103
    :try_start_0
    sget-object v4, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    .line 104
    .line 105
    const-wide/16 v5, 0x1

    .line 106
    .line 107
    invoke-interface {p1, v5, v6, v4}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 108
    .line 109
    .line 110
    move-result v0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 111
    goto :goto_2

    .line 112
    :catch_0
    if-nez v1, :cond_5

    .line 113
    .line 114
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 115
    .line 116
    .line 117
    move v1, v3

    .line 118
    goto :goto_2

    .line 119
    :cond_6
    if-eqz v1, :cond_b

    .line 120
    .line 121
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 122
    .line 123
    .line 124
    move-result-object p1

    .line 125
    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 126
    .line 127
    .line 128
    goto :goto_4

    .line 129
    :cond_7
    invoke-static {}, Lb5;->d()V

    .line 130
    .line 131
    .line 132
    return-void

    .line 133
    :cond_8
    iget-object v1, p0, Lc90;->b:Lzm;

    .line 134
    .line 135
    if-nez v0, :cond_9

    .line 136
    .line 137
    if-eqz p1, :cond_9

    .line 138
    .line 139
    move p1, v3

    .line 140
    goto :goto_3

    .line 141
    :cond_9
    if-nez p1, :cond_a

    .line 142
    .line 143
    move p1, v2

    .line 144
    goto :goto_3

    .line 145
    :cond_a
    check-cast p1, Lsu0;

    .line 146
    .line 147
    iget p1, p1, Lsu0;->a:I

    .line 148
    .line 149
    :goto_3
    new-instance v0, Lsu0;

    .line 150
    .line 151
    invoke-direct {v0, p1}, Lsu0;-><init>(I)V

    .line 152
    .line 153
    .line 154
    new-instance p1, Lqu0;

    .line 155
    .line 156
    invoke-direct {p1, v0}, Lqu0;-><init>(Ljava/lang/Object;)V

    .line 157
    .line 158
    .line 159
    invoke-virtual {v1, p1}, Lej0;->S(Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    :cond_b
    :goto_4
    iget-object p1, p0, Ld90;->e:Lk5;

    .line 163
    .line 164
    sget-object v0, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 165
    .line 166
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I

    .line 167
    .line 168
    .line 169
    move-result p1

    .line 170
    if-nez p1, :cond_13

    .line 171
    .line 172
    iget-object p1, p0, Ld90;->f:Lg90;

    .line 173
    .line 174
    iget-object p1, p1, Lg90;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 175
    .line 176
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 177
    .line 178
    .line 179
    move-result-object p1

    .line 180
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 181
    .line 182
    .line 183
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 184
    .line 185
    .line 186
    move-result v1

    .line 187
    if-nez v1, :cond_12

    .line 188
    .line 189
    iget-object p0, p0, Ld90;->f:Lg90;

    .line 190
    .line 191
    iget-object p1, p0, Lg90;->g:Lk5;

    .line 192
    .line 193
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 194
    .line 195
    .line 196
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I

    .line 197
    .line 198
    .line 199
    move-result p1

    .line 200
    if-eqz p1, :cond_c

    .line 201
    .line 202
    goto/16 :goto_6

    .line 203
    .line 204
    :cond_c
    iget-object v0, p0, Lg90;->f:Lm5;

    .line 205
    .line 206
    :cond_d
    iget-object p1, v0, Lm5;->a:Ljava/lang/Object;

    .line 207
    .line 208
    move-object v1, p1

    .line 209
    check-cast v1, Le90;

    .line 210
    .line 211
    sget-object v4, Lf90;->a:[I

    .line 212
    .line 213
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    .line 214
    .line 215
    .line 216
    move-result v5

    .line 217
    aget v4, v4, v5

    .line 218
    .line 219
    if-eq v4, v3, :cond_f

    .line 220
    .line 221
    if-ne v4, v2, :cond_e

    .line 222
    .line 223
    sget-object v1, Le90;->COMPLETE:Le90;

    .line 224
    .line 225
    goto :goto_5

    .line 226
    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 227
    .line 228
    new-instance v0, Ljava/lang/StringBuilder;

    .line 229
    .line 230
    const-string v2, "Unexpected frame state for "

    .line 231
    .line 232
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 233
    .line 234
    .line 235
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 236
    .line 237
    .line 238
    const-string p0, "! State is "

    .line 239
    .line 240
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 241
    .line 242
    .line 243
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 244
    .line 245
    .line 246
    const/16 p0, 0x20

    .line 247
    .line 248
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 249
    .line 250
    .line 251
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object p0

    .line 255
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 256
    .line 257
    .line 258
    throw p1

    .line 259
    :cond_f
    sget-object v1, Le90;->STREAM_RESULTS_COMPLETE:Le90;

    .line 260
    .line 261
    :goto_5
    invoke-virtual {v0, p1, v1}, Lm5;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 262
    .line 263
    .line 264
    move-result p1

    .line 265
    if-eqz p1, :cond_d

    .line 266
    .line 267
    iget-object p1, p0, Lg90;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 268
    .line 269
    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 270
    .line 271
    .line 272
    move-result-object p1

    .line 273
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 274
    .line 275
    .line 276
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 277
    .line 278
    .line 279
    move-result v0

    .line 280
    if-nez v0, :cond_11

    .line 281
    .line 282
    sget-object p1, Le90;->COMPLETE:Le90;

    .line 283
    .line 284
    if-ne v1, p1, :cond_13

    .line 285
    .line 286
    iget-object p0, p0, Lg90;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 287
    .line 288
    invoke-virtual {p0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 289
    .line 290
    .line 291
    move-result-object p0

    .line 292
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 293
    .line 294
    .line 295
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 296
    .line 297
    .line 298
    move-result p1

    .line 299
    if-nez p1, :cond_10

    .line 300
    .line 301
    goto :goto_6

    .line 302
    :cond_10
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 303
    .line 304
    .line 305
    move-result-object p0

    .line 306
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 307
    .line 308
    .line 309
    invoke-static {}, Lox0;->a()V

    .line 310
    .line 311
    .line 312
    return-void

    .line 313
    :cond_11
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 314
    .line 315
    .line 316
    move-result-object p0

    .line 317
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 318
    .line 319
    .line 320
    invoke-static {}, Lox0;->a()V

    .line 321
    .line 322
    .line 323
    return-void

    .line 324
    :cond_12
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 325
    .line 326
    .line 327
    move-result-object p0

    .line 328
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 329
    .line 330
    .line 331
    invoke-static {}, Lox0;->a()V

    .line 332
    .line 333
    .line 334
    :cond_13
    :goto_6
    return-void
.end method
