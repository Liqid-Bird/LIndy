.class public final Lca;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lom1;


# instance fields
.field public V:Ljava/lang/Object;

.field public W:Lfj;

.field public final synthetic X:Lga;


# direct methods
.method public constructor <init>(Lga;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lca;->X:Lga;

    .line 5
    .line 6
    sget-object p1, Lia;->p:Lmr1;

    .line 7
    .line 8
    iput-object p1, p0, Lca;->V:Ljava/lang/Object;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Lc51;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lca;->W:Lfj;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lfj;->a(Lc51;I)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public final b(Ls30;)Ljava/lang/Object;
    .locals 12

    .line 1
    iget-object v0, p0, Lca;->V:Ljava/lang/Object;

    .line 2
    .line 3
    sget-object v1, Lia;->p:Lmr1;

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    if-eq v0, v1, :cond_0

    .line 7
    .line 8
    sget-object v1, Lia;->l:Lmr1;

    .line 9
    .line 10
    if-eq v0, v1, :cond_0

    .line 11
    .line 12
    goto/16 :goto_8

    .line 13
    .line 14
    :cond_0
    sget-object v0, Lga;->d0:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 15
    .line 16
    iget-object v3, p0, Lca;->X:Lga;

    .line 17
    .line 18
    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    check-cast v0, Lxk;

    .line 23
    .line 24
    :goto_0
    invoke-virtual {v3}, Lga;->u()Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_2

    .line 29
    .line 30
    sget-object p1, Lia;->l:Lmr1;

    .line 31
    .line 32
    iput-object p1, p0, Lca;->V:Ljava/lang/Object;

    .line 33
    .line 34
    invoke-virtual {v3}, Lga;->j()Ljava/lang/Throwable;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    if-nez p0, :cond_1

    .line 39
    .line 40
    const/4 v2, 0x0

    .line 41
    goto/16 :goto_8

    .line 42
    .line 43
    :cond_1
    sget p1, Lhb1;->a:I

    .line 44
    .line 45
    throw p0

    .line 46
    :cond_2
    sget-object v1, Lga;->Z:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    .line 47
    .line 48
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    .line 49
    .line 50
    .line 51
    move-result-wide v6

    .line 52
    sget v1, Lia;->b:I

    .line 53
    .line 54
    int-to-long v4, v1

    .line 55
    div-long v8, v6, v4

    .line 56
    .line 57
    rem-long v4, v6, v4

    .line 58
    .line 59
    long-to-int v5, v4

    .line 60
    iget-wide v10, v0, Lc51;->Y:J

    .line 61
    .line 62
    cmp-long v1, v10, v8

    .line 63
    .line 64
    if-eqz v1, :cond_4

    .line 65
    .line 66
    invoke-virtual {v3, v8, v9, v0}, Lga;->g(JLxk;)Lxk;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    if-nez v1, :cond_3

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_3
    move-object v4, v1

    .line 74
    goto :goto_1

    .line 75
    :cond_4
    move-object v4, v0

    .line 76
    :goto_1
    const/4 v8, 0x0

    .line 77
    invoke-virtual/range {v3 .. v8}, Lga;->G(Lxk;IJLjava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    sget-object v1, Lia;->m:Lmr1;

    .line 82
    .line 83
    const/4 v9, 0x0

    .line 84
    if-eq v0, v1, :cond_14

    .line 85
    .line 86
    sget-object v10, Lia;->o:Lmr1;

    .line 87
    .line 88
    if-ne v0, v10, :cond_6

    .line 89
    .line 90
    invoke-virtual {v3}, Lga;->q()J

    .line 91
    .line 92
    .line 93
    move-result-wide v0

    .line 94
    cmp-long v0, v6, v0

    .line 95
    .line 96
    if-gez v0, :cond_5

    .line 97
    .line 98
    invoke-virtual {v4}, Lfo;->a()V

    .line 99
    .line 100
    .line 101
    :cond_5
    move-object v0, v4

    .line 102
    goto :goto_0

    .line 103
    :cond_6
    sget-object v8, Lia;->n:Lmr1;

    .line 104
    .line 105
    if-ne v0, v8, :cond_13

    .line 106
    .line 107
    invoke-static {p1}, Lfi0;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 108
    .line 109
    .line 110
    move-result-object p1

    .line 111
    invoke-static {p1}, Lzx1;->a(Lkotlin/coroutines/Continuation;)Lfj;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    :try_start_0
    iput-object p1, p0, Lca;->W:Lfj;

    .line 116
    .line 117
    move-object v8, p0

    .line 118
    invoke-virtual/range {v3 .. v8}, Lga;->G(Lxk;IJLjava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    iget-object v0, v3, Lga;->W:Ll90;

    .line 123
    .line 124
    if-ne p0, v1, :cond_7

    .line 125
    .line 126
    invoke-virtual {v8, v4, v5}, Lca;->a(Lc51;I)V

    .line 127
    .line 128
    .line 129
    goto/16 :goto_6

    .line 130
    .line 131
    :catchall_0
    move-exception v0

    .line 132
    move-object p0, v0

    .line 133
    goto/16 :goto_7

    .line 134
    .line 135
    :cond_7
    if-ne p0, v10, :cond_12

    .line 136
    .line 137
    invoke-virtual {v3}, Lga;->q()J

    .line 138
    .line 139
    .line 140
    move-result-wide v1

    .line 141
    cmp-long p0, v6, v1

    .line 142
    .line 143
    if-gez p0, :cond_8

    .line 144
    .line 145
    invoke-virtual {v4}, Lfo;->a()V

    .line 146
    .line 147
    .line 148
    :cond_8
    sget-object p0, Lga;->d0:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 149
    .line 150
    invoke-virtual {p0, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    check-cast p0, Lxk;

    .line 155
    .line 156
    :goto_2
    invoke-virtual {v3}, Lga;->u()Z

    .line 157
    .line 158
    .line 159
    move-result v1

    .line 160
    if-eqz v1, :cond_a

    .line 161
    .line 162
    iget-object p0, v8, Lca;->W:Lfj;

    .line 163
    .line 164
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 165
    .line 166
    .line 167
    iput-object v9, v8, Lca;->W:Lfj;

    .line 168
    .line 169
    sget-object v0, Lia;->l:Lmr1;

    .line 170
    .line 171
    iput-object v0, v8, Lca;->V:Ljava/lang/Object;

    .line 172
    .line 173
    invoke-virtual {v3}, Lga;->j()Ljava/lang/Throwable;

    .line 174
    .line 175
    .line 176
    move-result-object v0

    .line 177
    if-nez v0, :cond_9

    .line 178
    .line 179
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 180
    .line 181
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object v0

    .line 185
    invoke-virtual {p0, v0}, Lfj;->resumeWith(Ljava/lang/Object;)V

    .line 186
    .line 187
    .line 188
    goto/16 :goto_6

    .line 189
    .line 190
    :cond_9
    new-instance v1, Lkotlin/Result$Failure;

    .line 191
    .line 192
    invoke-direct {v1, v0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 193
    .line 194
    .line 195
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    invoke-virtual {p0, v0}, Lfj;->resumeWith(Ljava/lang/Object;)V

    .line 200
    .line 201
    .line 202
    goto/16 :goto_6

    .line 203
    .line 204
    :cond_a
    sget-object v1, Lga;->Z:Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;

    .line 205
    .line 206
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicLongFieldUpdater;->getAndIncrement(Ljava/lang/Object;)J

    .line 207
    .line 208
    .line 209
    move-result-wide v6

    .line 210
    sget v1, Lia;->b:I

    .line 211
    .line 212
    int-to-long v1, v1

    .line 213
    div-long v4, v6, v1

    .line 214
    .line 215
    rem-long v1, v6, v1

    .line 216
    .line 217
    long-to-int v1, v1

    .line 218
    iget-wide v10, p0, Lc51;->Y:J

    .line 219
    .line 220
    cmp-long v2, v10, v4

    .line 221
    .line 222
    if-eqz v2, :cond_c

    .line 223
    .line 224
    invoke-virtual {v3, v4, v5, p0}, Lga;->g(JLxk;)Lxk;

    .line 225
    .line 226
    .line 227
    move-result-object v2

    .line 228
    if-nez v2, :cond_b

    .line 229
    .line 230
    goto :goto_2

    .line 231
    :cond_b
    move-object v4, v2

    .line 232
    :goto_3
    move v5, v1

    .line 233
    goto :goto_4

    .line 234
    :cond_c
    move-object v4, p0

    .line 235
    goto :goto_3

    .line 236
    :goto_4
    invoke-virtual/range {v3 .. v8}, Lga;->G(Lxk;IJLjava/lang/Object;)Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object p0

    .line 240
    move-object v2, v4

    .line 241
    sget-object v1, Lia;->m:Lmr1;

    .line 242
    .line 243
    if-ne p0, v1, :cond_d

    .line 244
    .line 245
    invoke-virtual {v8, v2, v5}, Lca;->a(Lc51;I)V

    .line 246
    .line 247
    .line 248
    goto :goto_6

    .line 249
    :cond_d
    sget-object v1, Lia;->o:Lmr1;

    .line 250
    .line 251
    if-ne p0, v1, :cond_f

    .line 252
    .line 253
    invoke-virtual {v3}, Lga;->q()J

    .line 254
    .line 255
    .line 256
    move-result-wide v4

    .line 257
    cmp-long p0, v6, v4

    .line 258
    .line 259
    if-gez p0, :cond_e

    .line 260
    .line 261
    invoke-virtual {v2}, Lfo;->a()V

    .line 262
    .line 263
    .line 264
    :cond_e
    move-object p0, v2

    .line 265
    goto :goto_2

    .line 266
    :cond_f
    sget-object v1, Lia;->n:Lmr1;

    .line 267
    .line 268
    if-eq p0, v1, :cond_11

    .line 269
    .line 270
    invoke-virtual {v2}, Lfo;->a()V

    .line 271
    .line 272
    .line 273
    iput-object p0, v8, Lca;->V:Ljava/lang/Object;

    .line 274
    .line 275
    iput-object v9, v8, Lca;->W:Lfj;

    .line 276
    .line 277
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 278
    .line 279
    if-eqz v0, :cond_10

    .line 280
    .line 281
    new-instance v9, Laa;

    .line 282
    .line 283
    invoke-direct {v9, v0, p0}, Laa;-><init>(Ll90;Ljava/lang/Object;)V

    .line 284
    .line 285
    .line 286
    :cond_10
    :goto_5
    invoke-virtual {p1, v1, v9}, Lfj;->f(Ljava/lang/Object;Laa0;)V

    .line 287
    .line 288
    .line 289
    goto :goto_6

    .line 290
    :cond_11
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 291
    .line 292
    const-string v0, "unexpected"

    .line 293
    .line 294
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 295
    .line 296
    .line 297
    throw p0

    .line 298
    :cond_12
    invoke-virtual {v4}, Lfo;->a()V

    .line 299
    .line 300
    .line 301
    iput-object p0, v8, Lca;->V:Ljava/lang/Object;

    .line 302
    .line 303
    iput-object v9, v8, Lca;->W:Lfj;

    .line 304
    .line 305
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 306
    .line 307
    if-eqz v0, :cond_10

    .line 308
    .line 309
    new-instance v9, Laa;

    .line 310
    .line 311
    invoke-direct {v9, v0, p0}, Laa;-><init>(Ll90;Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 312
    .line 313
    .line 314
    goto :goto_5

    .line 315
    :goto_6
    invoke-virtual {p1}, Lfj;->s()Ljava/lang/Object;

    .line 316
    .line 317
    .line 318
    move-result-object p0

    .line 319
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 320
    .line 321
    .line 322
    return-object p0

    .line 323
    :goto_7
    invoke-virtual {p1}, Lfj;->A()V

    .line 324
    .line 325
    .line 326
    throw p0

    .line 327
    :cond_13
    move-object v8, p0

    .line 328
    invoke-virtual {v4}, Lfo;->a()V

    .line 329
    .line 330
    .line 331
    iput-object v0, v8, Lca;->V:Ljava/lang/Object;

    .line 332
    .line 333
    :goto_8
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 334
    .line 335
    .line 336
    move-result-object p0

    .line 337
    return-object p0

    .line 338
    :cond_14
    const-string p0, "unreachable"

    .line 339
    .line 340
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 341
    .line 342
    .line 343
    return-object v9
.end method
