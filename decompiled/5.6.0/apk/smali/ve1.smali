.class public final Lve1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Landroid/util/Size;

.field public final c:Lay;

.field public final d:Z

.field public final e:Lib;

.field public final f:Lfb;

.field public final g:Lib;

.field public final h:Lfb;

.field public final i:Lfb;

.field public final j:Lxg0;

.field public k:Ll8;

.field public l:Lwj;

.field public m:Lfe0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    sget-object v0, Lh8;->h:Landroid/util/Range;

    .line 2
    .line 3
    return-void
.end method

.method public constructor <init>(Landroid/util/Size;ZLay;Lfe1;)V
    .locals 8

    .line 1
    const-string v0, "-Surface"

    .line 2
    .line 3
    const-string v1, "-status"

    .line 4
    .line 5
    const-string v2, "-cancellation"

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    new-instance v3, Ljava/lang/Object;

    .line 11
    .line 12
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object v3, p0, Lve1;->a:Ljava/lang/Object;

    .line 16
    .line 17
    iput-object p1, p0, Lve1;->b:Landroid/util/Size;

    .line 18
    .line 19
    iput-boolean p2, p0, Lve1;->d:Z

    .line 20
    .line 21
    invoke-virtual {p3}, Lay;->b()Z

    .line 22
    .line 23
    .line 24
    move-result p2

    .line 25
    const-string v3, "SurfaceRequest\'s DynamicRange must always be fully specified."

    .line 26
    .line 27
    invoke-static {v3, p2}, Lng2;->a(Ljava/lang/String;Z)V

    .line 28
    .line 29
    .line 30
    iput-object p3, p0, Lve1;->c:Lay;

    .line 31
    .line 32
    new-instance p2, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    const-string p3, "SurfaceRequest[size: "

    .line 35
    .line 36
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    const-string p3, ", id: "

    .line 43
    .line 44
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 48
    .line 49
    .line 50
    move-result p3

    .line 51
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string p3, "]"

    .line 55
    .line 56
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p2

    .line 63
    new-instance p3, Ljava/util/concurrent/atomic/AtomicReference;

    .line 64
    .line 65
    const/4 v3, 0x0

    .line 66
    invoke-direct {p3, v3}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    new-instance v4, Lfb;

    .line 70
    .line 71
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 72
    .line 73
    .line 74
    new-instance v5, Lw11;

    .line 75
    .line 76
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 77
    .line 78
    .line 79
    iput-object v5, v4, Lfb;->c:Lw11;

    .line 80
    .line 81
    new-instance v5, Lib;

    .line 82
    .line 83
    invoke-direct {v5, v4}, Lib;-><init>(Lfb;)V

    .line 84
    .line 85
    .line 86
    iput-object v5, v4, Lfb;->b:Lib;

    .line 87
    .line 88
    const-class v6, Lgp;

    .line 89
    .line 90
    iput-object v6, v4, Lfb;->a:Ljava/lang/Object;

    .line 91
    .line 92
    :try_start_0
    invoke-virtual {p3, v4}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {p2, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v2

    .line 99
    iput-object v2, v4, Lfb;->a:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :catch_0
    move-exception v2

    .line 103
    invoke-virtual {v5, v2}, Lib;->b(Ljava/lang/Throwable;)Z

    .line 104
    .line 105
    .line 106
    :goto_0
    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p3

    .line 110
    check-cast p3, Lfb;

    .line 111
    .line 112
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    .line 114
    .line 115
    iput-object p3, p0, Lve1;->i:Lfb;

    .line 116
    .line 117
    new-instance v2, Ljava/util/concurrent/atomic/AtomicReference;

    .line 118
    .line 119
    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 120
    .line 121
    .line 122
    new-instance v4, Lfb;

    .line 123
    .line 124
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 125
    .line 126
    .line 127
    new-instance v7, Lw11;

    .line 128
    .line 129
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 130
    .line 131
    .line 132
    iput-object v7, v4, Lfb;->c:Lw11;

    .line 133
    .line 134
    new-instance v7, Lib;

    .line 135
    .line 136
    invoke-direct {v7, v4}, Lib;-><init>(Lfb;)V

    .line 137
    .line 138
    .line 139
    iput-object v7, v4, Lfb;->b:Lib;

    .line 140
    .line 141
    iput-object v6, v4, Lfb;->a:Ljava/lang/Object;

    .line 142
    .line 143
    :try_start_1
    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 144
    .line 145
    .line 146
    invoke-virtual {p2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    iput-object v1, v4, Lfb;->a:Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 151
    .line 152
    goto :goto_1

    .line 153
    :catch_1
    move-exception v1

    .line 154
    invoke-virtual {v7, v1}, Lib;->b(Ljava/lang/Throwable;)Z

    .line 155
    .line 156
    .line 157
    :goto_1
    iput-object v7, p0, Lve1;->g:Lib;

    .line 158
    .line 159
    new-instance v1, Ldk0;

    .line 160
    .line 161
    const/16 v4, 0x17

    .line 162
    .line 163
    invoke-direct {v1, v4, p3, v5}, Ldk0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 164
    .line 165
    .line 166
    invoke-static {}, Lxw;->a()Lxw;

    .line 167
    .line 168
    .line 169
    move-result-object p3

    .line 170
    new-instance v4, Lna0;

    .line 171
    .line 172
    const/4 v5, 0x0

    .line 173
    invoke-direct {v4, v5, v7, v1}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 174
    .line 175
    .line 176
    invoke-virtual {v7, v4, p3}, Lib;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object p3

    .line 183
    check-cast p3, Lfb;

    .line 184
    .line 185
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 186
    .line 187
    .line 188
    new-instance v1, Ljava/util/concurrent/atomic/AtomicReference;

    .line 189
    .line 190
    invoke-direct {v1, v3}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 191
    .line 192
    .line 193
    new-instance v2, Lfb;

    .line 194
    .line 195
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 196
    .line 197
    .line 198
    new-instance v4, Lw11;

    .line 199
    .line 200
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 201
    .line 202
    .line 203
    iput-object v4, v2, Lfb;->c:Lw11;

    .line 204
    .line 205
    new-instance v4, Lib;

    .line 206
    .line 207
    invoke-direct {v4, v2}, Lib;-><init>(Lfb;)V

    .line 208
    .line 209
    .line 210
    iput-object v4, v2, Lfb;->b:Lib;

    .line 211
    .line 212
    iput-object v6, v2, Lfb;->a:Ljava/lang/Object;

    .line 213
    .line 214
    :try_start_2
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 215
    .line 216
    .line 217
    invoke-virtual {p2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object v0

    .line 221
    iput-object v0, v2, Lfb;->a:Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 222
    .line 223
    goto :goto_2

    .line 224
    :catch_2
    move-exception v0

    .line 225
    invoke-virtual {v4, v0}, Lib;->b(Ljava/lang/Throwable;)Z

    .line 226
    .line 227
    .line 228
    :goto_2
    iput-object v4, p0, Lve1;->e:Lib;

    .line 229
    .line 230
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 231
    .line 232
    .line 233
    move-result-object v0

    .line 234
    check-cast v0, Lfb;

    .line 235
    .line 236
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 237
    .line 238
    .line 239
    iput-object v0, p0, Lve1;->f:Lfb;

    .line 240
    .line 241
    new-instance v0, Lxg0;

    .line 242
    .line 243
    invoke-direct {v0, p0, p1}, Lxg0;-><init>(Lve1;Landroid/util/Size;)V

    .line 244
    .line 245
    .line 246
    iput-object v0, p0, Lve1;->j:Lxg0;

    .line 247
    .line 248
    iget-object p1, v0, Lnv;->e:Lib;

    .line 249
    .line 250
    invoke-static {p1}, Lct1;->d(Lkn0;)Lkn0;

    .line 251
    .line 252
    .line 253
    move-result-object p1

    .line 254
    new-instance v0, Le31;

    .line 255
    .line 256
    const/16 v1, 0xa

    .line 257
    .line 258
    invoke-direct {v0, p1, p3, p2, v1}, Le31;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 259
    .line 260
    .line 261
    invoke-static {}, Lxw;->a()Lxw;

    .line 262
    .line 263
    .line 264
    move-result-object p2

    .line 265
    new-instance p3, Lna0;

    .line 266
    .line 267
    invoke-direct {p3, v5, v4, v0}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v4, p3, p2}, Lib;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 271
    .line 272
    .line 273
    new-instance p2, Lhv;

    .line 274
    .line 275
    const/4 p3, 0x1

    .line 276
    invoke-direct {p2, p0, p3}, Lhv;-><init>(Lve1;I)V

    .line 277
    .line 278
    .line 279
    invoke-static {}, Lxw;->a()Lxw;

    .line 280
    .line 281
    .line 282
    move-result-object p3

    .line 283
    invoke-interface {p1, p2, p3}, Lkn0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 284
    .line 285
    .line 286
    invoke-static {}, Lxw;->a()Lxw;

    .line 287
    .line 288
    .line 289
    move-result-object p1

    .line 290
    new-instance p2, Ljava/util/concurrent/atomic/AtomicReference;

    .line 291
    .line 292
    invoke-direct {p2, v3}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 293
    .line 294
    .line 295
    new-instance p3, Lwj;

    .line 296
    .line 297
    const/16 v0, 0x9

    .line 298
    .line 299
    invoke-direct {p3, v0, p0, p2}, Lwj;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 300
    .line 301
    .line 302
    invoke-static {p3}, Ltw1;->a(Lgb;)Lib;

    .line 303
    .line 304
    .line 305
    move-result-object p3

    .line 306
    new-instance v0, Lte1;

    .line 307
    .line 308
    invoke-direct {v0, v5, p4}, Lte1;-><init>(ILjava/lang/Object;)V

    .line 309
    .line 310
    .line 311
    new-instance p4, Lna0;

    .line 312
    .line 313
    invoke-direct {p4, v5, p3, v0}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 314
    .line 315
    .line 316
    invoke-virtual {p3, p4, p1}, Lib;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 317
    .line 318
    .line 319
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    move-result-object p1

    .line 323
    check-cast p1, Lfb;

    .line 324
    .line 325
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 326
    .line 327
    .line 328
    iput-object p1, p0, Lve1;->h:Lfb;

    .line 329
    .line 330
    return-void
.end method


# virtual methods
.method public final a(Landroid/view/Surface;Ljava/util/concurrent/Executor;Lpo;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/view/Surface;->isValid()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    new-instance p0, Lse1;

    .line 9
    .line 10
    invoke-direct {p0, p3, p1, v1}, Lse1;-><init>(Lpo;Landroid/view/Surface;I)V

    .line 11
    .line 12
    .line 13
    invoke-interface {p2, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    iget-object v0, p0, Lve1;->f:Lfb;

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Lfb;->a(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-nez v0, :cond_2

    .line 24
    .line 25
    iget-object v0, p0, Lve1;->e:Lib;

    .line 26
    .line 27
    invoke-virtual {v0}, Lib;->isCancelled()Z

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-eqz v2, :cond_1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    iget-object p0, v0, Lib;->W:Lhb;

    .line 35
    .line 36
    invoke-virtual {p0}, Lb0;->isDone()Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    const/4 v1, 0x0

    .line 41
    invoke-static {v1, p0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 42
    .line 43
    .line 44
    :try_start_0
    invoke-virtual {v0}, Lib;->get()Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    new-instance p0, Lse1;

    .line 48
    .line 49
    const/4 v0, 0x1

    .line 50
    invoke-direct {p0, p3, p1, v0}, Lse1;-><init>(Lpo;Landroid/view/Surface;I)V

    .line 51
    .line 52
    .line 53
    invoke-interface {p2, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :catch_0
    new-instance p0, Lse1;

    .line 58
    .line 59
    const/4 v0, 0x2

    .line 60
    invoke-direct {p0, p3, p1, v0}, Lse1;-><init>(Lpo;Landroid/view/Surface;I)V

    .line 61
    .line 62
    .line 63
    invoke-interface {p2, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :cond_2
    :goto_0
    new-instance v0, Ldk0;

    .line 68
    .line 69
    const/16 v2, 0x18

    .line 70
    .line 71
    invoke-direct {v0, v2, p3, p1}, Ldk0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    new-instance p1, Lna0;

    .line 75
    .line 76
    iget-object p0, p0, Lve1;->g:Lib;

    .line 77
    .line 78
    invoke-direct {p1, v1, p0, v0}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, p1, p2}, Lib;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 82
    .line 83
    .line 84
    return-void
.end method

.method public final b()V
    .locals 2

    .line 1
    new-instance v0, Lge;

    .line 2
    .line 3
    const-string v1, "Surface request will not complete."

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lve1;->f:Lfb;

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 11
    .line 12
    .line 13
    return-void
.end method
