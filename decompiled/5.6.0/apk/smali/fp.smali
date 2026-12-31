.class public final synthetic Lfp;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lfp;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Lfp;->X:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Lfp;->W:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    iget v0, p0, Lfp;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Lik1;

    .line 10
    .line 11
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lej0;

    .line 14
    .line 15
    check-cast p1, Ljava/lang/Throwable;

    .line 16
    .line 17
    iget-object p1, v0, Lik1;->k:Ljava/lang/Object;

    .line 18
    .line 19
    monitor-enter p1

    .line 20
    :try_start_0
    iget-object v0, v0, Lik1;->w:Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    .line 24
    .line 25
    monitor-exit p1

    .line 26
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 27
    .line 28
    return-object p0

    .line 29
    :catchall_0
    move-exception p0

    .line 30
    monitor-exit p1

    .line 31
    throw p0

    .line 32
    :pswitch_0
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast v0, Ljava/util/HashMap;

    .line 35
    .line 36
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast p0, Ltf;

    .line 39
    .line 40
    check-cast p1, Laj1;

    .line 41
    .line 42
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    if-eqz v0, :cond_0

    .line 50
    .line 51
    check-cast v0, Lmi;

    .line 52
    .line 53
    iget-object v1, v0, Lmi;->a:Lbk1;

    .line 54
    .line 55
    iget-object v0, v0, Lmi;->b:Lbk1;

    .line 56
    .line 57
    invoke-virtual {p1, p0, v1, v0}, Laj1;->o(Ltf;Lbk1;Lbk1;)Lbk1;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    goto :goto_0

    .line 65
    :cond_0
    const-string p0, "Required value was null."

    .line 66
    .line 67
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    :goto_0
    return-object v1

    .line 71
    :pswitch_1
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast v0, Ljava/util/List;

    .line 74
    .line 75
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast p0, Lpb1;

    .line 78
    .line 79
    check-cast p1, Ljava/lang/Throwable;

    .line 80
    .line 81
    if-eqz p1, :cond_1

    .line 82
    .line 83
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 84
    .line 85
    .line 86
    move-result-object v1

    .line 87
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 88
    .line 89
    .line 90
    move-result v2

    .line 91
    if-eqz v2, :cond_2

    .line 92
    .line 93
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    check-cast v2, Lzm;

    .line 98
    .line 99
    invoke-virtual {v2, p1}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 100
    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    if-eqz v1, :cond_2

    .line 112
    .line 113
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    check-cast v1, Lzm;

    .line 118
    .line 119
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 120
    .line 121
    invoke-virtual {v1, v2}, Lej0;->S(Ljava/lang/Object;)Z

    .line 122
    .line 123
    .line 124
    goto :goto_2

    .line 125
    :cond_2
    iget-object p1, p0, Lpb1;->d:Ljava/lang/Object;

    .line 126
    .line 127
    monitor-enter p1

    .line 128
    :try_start_1
    iget-object p0, p0, Lpb1;->f:Ljava/util/ArrayList;

    .line 129
    .line 130
    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 131
    .line 132
    .line 133
    monitor-exit p1

    .line 134
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 135
    .line 136
    return-object p0

    .line 137
    :catchall_1
    move-exception p0

    .line 138
    monitor-exit p1

    .line 139
    throw p0

    .line 140
    :pswitch_2
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 141
    .line 142
    check-cast v0, Ljava/util/concurrent/Executor;

    .line 143
    .line 144
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 145
    .line 146
    check-cast p0, Ljr;

    .line 147
    .line 148
    check-cast p1, Lfb0;

    .line 149
    .line 150
    invoke-static {v0, p0, p1}, Landroidx/credentials/playservices/controllers/ResponseUtils$Companion;->$r8$lambda$Y1y08ow1t71qyW_X-seA_tVzVBA(Ljava/util/concurrent/Executor;Ljr;Lfb0;)Lkotlin/Unit;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    return-object p0

    .line 155
    :pswitch_3
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 156
    .line 157
    check-cast v0, Ll90;

    .line 158
    .line 159
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 160
    .line 161
    check-cast p0, Lbr0;

    .line 162
    .line 163
    check-cast p1, Ljava/lang/Integer;

    .line 164
    .line 165
    iget-object p0, p0, Lbr0;->q:Lv6;

    .line 166
    .line 167
    if-eqz p0, :cond_3

    .line 168
    .line 169
    const/4 p0, 0x2

    .line 170
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 171
    .line 172
    .line 173
    move-result-object p1

    .line 174
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 175
    .line 176
    .line 177
    invoke-interface {v0, p1}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 181
    .line 182
    return-object p0

    .line 183
    :pswitch_4
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 184
    .line 185
    check-cast v0, Ldk0;

    .line 186
    .line 187
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 188
    .line 189
    check-cast p0, Lg60;

    .line 190
    .line 191
    check-cast p1, Lkotlin/Result;

    .line 192
    .line 193
    invoke-virtual {p1}, Lkotlin/Result;->unbox-impl()Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object p1

    .line 197
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 198
    .line 199
    .line 200
    move-result-object v2

    .line 201
    if-nez v2, :cond_4

    .line 202
    .line 203
    check-cast p1, Lkotlin/Unit;

    .line 204
    .line 205
    goto :goto_3

    .line 206
    :cond_4
    iget-object p1, v0, Ldk0;->X:Ljava/lang/Object;

    .line 207
    .line 208
    check-cast p1, Lq61;

    .line 209
    .line 210
    iget-object v0, p1, Lq61;->W:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 211
    .line 212
    const/4 v3, 0x1

    .line 213
    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 214
    .line 215
    .line 216
    iput-object v1, p1, Lq61;->V:Lg60;

    .line 217
    .line 218
    const-string p1, "Share failed"

    .line 219
    .line 220
    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object v0

    .line 224
    invoke-virtual {p0, p1, v0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 225
    .line 226
    .line 227
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 228
    .line 229
    return-object p0

    .line 230
    :pswitch_5
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 231
    .line 232
    check-cast v0, Lbe0;

    .line 233
    .line 234
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 235
    .line 236
    check-cast p0, Lux;

    .line 237
    .line 238
    check-cast p1, Ljava/lang/Throwable;

    .line 239
    .line 240
    iget-object p1, v0, Lbe0;->X:Landroid/os/Handler;

    .line 241
    .line 242
    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 243
    .line 244
    .line 245
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 246
    .line 247
    return-object p0

    .line 248
    :pswitch_6
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 249
    .line 250
    check-cast v0, Lc00;

    .line 251
    .line 252
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 253
    .line 254
    check-cast p0, Lb00;

    .line 255
    .line 256
    check-cast p1, Ljava/lang/Throwable;

    .line 257
    .line 258
    iget-object p1, v0, Lc00;->b:Lxm;

    .line 259
    .line 260
    invoke-virtual {p1, p0}, Lxm;->c(Ld11;)V

    .line 261
    .line 262
    .line 263
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 264
    .line 265
    return-object p0

    .line 266
    :pswitch_7
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 267
    .line 268
    check-cast v0, Lfb;

    .line 269
    .line 270
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 271
    .line 272
    check-cast p0, Lzm;

    .line 273
    .line 274
    check-cast p1, Ljava/lang/Throwable;

    .line 275
    .line 276
    if-eqz p1, :cond_6

    .line 277
    .line 278
    instance-of p0, p1, Ljava/util/concurrent/CancellationException;

    .line 279
    .line 280
    if-eqz p0, :cond_5

    .line 281
    .line 282
    invoke-virtual {v0}, Lfb;->b()V

    .line 283
    .line 284
    .line 285
    goto :goto_4

    .line 286
    :cond_5
    invoke-virtual {v0, p1}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 287
    .line 288
    .line 289
    goto :goto_4

    .line 290
    :cond_6
    invoke-virtual {p0}, Lzm;->d()Ljava/lang/Object;

    .line 291
    .line 292
    .line 293
    move-result-object p0

    .line 294
    invoke-virtual {v0, p0}, Lfb;->a(Ljava/lang/Object;)Z

    .line 295
    .line 296
    .line 297
    :goto_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 298
    .line 299
    return-object p0

    .line 300
    :pswitch_8
    iget-object v0, p0, Lfp;->X:Ljava/lang/Object;

    .line 301
    .line 302
    check-cast v0, Lov;

    .line 303
    .line 304
    iget-object p0, p0, Lfp;->W:Ljava/lang/Object;

    .line 305
    .line 306
    check-cast p0, Lzm;

    .line 307
    .line 308
    check-cast p1, Ljava/lang/Throwable;

    .line 309
    .line 310
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 311
    .line 312
    .line 313
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 314
    .line 315
    .line 316
    if-eqz p1, :cond_8

    .line 317
    .line 318
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    .line 319
    .line 320
    if-eqz v0, :cond_7

    .line 321
    .line 322
    check-cast p1, Ljava/util/concurrent/CancellationException;

    .line 323
    .line 324
    invoke-virtual {p0, p1}, Lej0;->A(Ljava/lang/Throwable;)V

    .line 325
    .line 326
    .line 327
    goto :goto_5

    .line 328
    :cond_7
    invoke-virtual {p0, p1}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 329
    .line 330
    .line 331
    goto :goto_5

    .line 332
    :cond_8
    invoke-interface {v0}, Lov;->d()Ljava/lang/Object;

    .line 333
    .line 334
    .line 335
    move-result-object p1

    .line 336
    invoke-virtual {p0, p1}, Lej0;->S(Ljava/lang/Object;)Z

    .line 337
    .line 338
    .line 339
    :goto_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 340
    .line 341
    return-object p0

    .line 342
    nop

    .line 343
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
