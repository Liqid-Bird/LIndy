.class public final Lzb1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:Ljava/lang/Object;

.field public b0:Ljava/lang/Object;

.field public c0:Ljava/lang/Object;

.field public d0:I

.field public e0:Ljava/lang/Object;

.field public f0:Ljava/lang/Object;

.field public g0:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lbc1;Lkj1;Lyb1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    const/4 p3, 0x0

    iput p3, p0, Lzb1;->Z:I

    .line 18
    iput-object p1, p0, Lzb1;->c0:Ljava/lang/Object;

    iput-object p2, p0, Lzb1;->a0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public constructor <init>(Lbc1;Lkotlin/coroutines/Continuation;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lzb1;->Z:I

    .line 19
    iput-object p1, p0, Lzb1;->g0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public constructor <init>(Ld61;Llk1;Ljava/util/List;Ljava/util/Map;Llf;Lkotlin/coroutines/Continuation;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    iput v0, p0, Lzb1;->Z:I

    .line 3
    .line 4
    iput-object p1, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 5
    .line 6
    iput-object p2, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 7
    .line 8
    iput-object p3, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 9
    .line 10
    iput-object p4, p0, Lzb1;->c0:Ljava/lang/Object;

    .line 11
    .line 12
    iput-object p5, p0, Lzb1;->a0:Ljava/lang/Object;

    .line 13
    .line 14
    invoke-direct {p0, v0, p6}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    .line 1
    iget v0, p0, Lzb1;->Z:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance v1, Lzb1;

    .line 7
    .line 8
    iget-object v0, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 9
    .line 10
    move-object v2, v0

    .line 11
    check-cast v2, Ld61;

    .line 12
    .line 13
    iget-object v0, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 14
    .line 15
    move-object v3, v0

    .line 16
    check-cast v3, Llk1;

    .line 17
    .line 18
    iget-object v0, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 19
    .line 20
    move-object v4, v0

    .line 21
    check-cast v4, Ljava/util/List;

    .line 22
    .line 23
    iget-object v0, p0, Lzb1;->c0:Ljava/lang/Object;

    .line 24
    .line 25
    move-object v5, v0

    .line 26
    check-cast v5, Ljava/util/Map;

    .line 27
    .line 28
    iget-object p0, p0, Lzb1;->a0:Ljava/lang/Object;

    .line 29
    .line 30
    move-object v6, p0

    .line 31
    check-cast v6, Llf;

    .line 32
    .line 33
    move-object v7, p2

    .line 34
    invoke-direct/range {v1 .. v7}, Lzb1;-><init>(Ld61;Llk1;Ljava/util/List;Ljava/util/Map;Llf;Lkotlin/coroutines/Continuation;)V

    .line 35
    .line 36
    .line 37
    iput-object p1, v1, Lzb1;->e0:Ljava/lang/Object;

    .line 38
    .line 39
    return-object v1

    .line 40
    :pswitch_0
    move-object v7, p2

    .line 41
    new-instance p1, Lzb1;

    .line 42
    .line 43
    iget-object p0, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast p0, Lbc1;

    .line 46
    .line 47
    invoke-direct {p1, p0, v7}, Lzb1;-><init>(Lbc1;Lkotlin/coroutines/Continuation;)V

    .line 48
    .line 49
    .line 50
    return-object p1

    .line 51
    :pswitch_1
    move-object v7, p2

    .line 52
    new-instance p1, Lzb1;

    .line 53
    .line 54
    iget-object p2, p0, Lzb1;->c0:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast p2, Lbc1;

    .line 57
    .line 58
    iget-object p0, p0, Lzb1;->a0:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast p0, Lkj1;

    .line 61
    .line 62
    const/4 v0, 0x0

    .line 63
    invoke-direct {p1, p2, p0, v0, v7}, Lzb1;-><init>(Lbc1;Lkj1;Lyb1;Lkotlin/coroutines/Continuation;)V

    .line 64
    .line 65
    .line 66
    return-object p1

    .line 67
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lzb1;->Z:I

    .line 2
    .line 3
    check-cast p1, Lup;

    .line 4
    .line 5
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Lzb1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lzb1;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lzb1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lzb1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lzb1;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lzb1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :pswitch_1
    invoke-virtual {p0, p1, p2}, Lzb1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    check-cast p0, Lzb1;

    .line 41
    .line 42
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Lzb1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0

    .line 49
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    .line 1
    iget v0, p0, Lzb1;->Z:I

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x1

    .line 5
    const/4 v3, 0x0

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iget v1, p0, Lzb1;->d0:I

    .line 14
    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    if-ne v1, v2, :cond_0

    .line 18
    .line 19
    iget-object v0, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v0, Lup;

    .line 22
    .line 23
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lmv; {:try_start_0 .. :try_end_0} :catch_0
    .catch Lqg1; {:try_start_0 .. :try_end_0} :catch_1

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :catch_0
    move-exception p1

    .line 28
    goto/16 :goto_5

    .line 29
    .line 30
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 31
    .line 32
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    goto/16 :goto_6

    .line 36
    .line 37
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    iget-object p1, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast p1, Lup;

    .line 43
    .line 44
    iget-object v1, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v1, Ld61;

    .line 47
    .line 48
    iget-object v1, v1, Ld61;->e:Lcf1;

    .line 49
    .line 50
    invoke-virtual {v1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    check-cast v1, Lz51;

    .line 55
    .line 56
    invoke-virtual {v1}, Lz51;->c()Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    if-eqz v1, :cond_10

    .line 61
    .line 62
    :try_start_1
    iget-object v1, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast v1, Llk1;

    .line 65
    .line 66
    iget-object v4, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast v4, Ljava/util/List;

    .line 69
    .line 70
    iput-object p1, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 71
    .line 72
    iput v2, p0, Lzb1;->d0:I

    .line 73
    .line 74
    const-wide/16 v5, 0x1388

    .line 75
    .line 76
    invoke-virtual {v1, v4, v5, v6, p0}, Llk1;->b(Ljava/util/List;JLap;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    if-ne v1, v0, :cond_2

    .line 81
    .line 82
    move-object v3, v0

    .line 83
    goto/16 :goto_6

    .line 84
    .line 85
    :cond_2
    move-object v0, p1

    .line 86
    move-object p1, v1

    .line 87
    :goto_0
    check-cast p1, Ljava/util/List;
    :try_end_1
    .catch Lmv; {:try_start_1 .. :try_end_1} :catch_0
    .catch Lqg1; {:try_start_1 .. :try_end_1} :catch_1

    .line 88
    .line 89
    invoke-static {v0}, Lu92;->d(Lup;)Z

    .line 90
    .line 91
    .line 92
    move-result v1

    .line 93
    if-eqz v1, :cond_c

    .line 94
    .line 95
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 96
    .line 97
    .line 98
    move-result v1

    .line 99
    if-eqz v1, :cond_3

    .line 100
    .line 101
    goto/16 :goto_4

    .line 102
    .line 103
    :cond_3
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 104
    .line 105
    .line 106
    move-result v0

    .line 107
    if-nez v0, :cond_a

    .line 108
    .line 109
    invoke-interface {p1, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 110
    .line 111
    .line 112
    move-result v0

    .line 113
    if-nez v0, :cond_a

    .line 114
    .line 115
    iget-object v0, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast v0, Llk1;

    .line 118
    .line 119
    iget-object v1, v0, Llk1;->e:Ljava/lang/Object;

    .line 120
    .line 121
    iget-object v2, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast v2, Ljava/util/List;

    .line 124
    .line 125
    monitor-enter v1

    .line 126
    :try_start_2
    invoke-static {v2}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 127
    .line 128
    .line 129
    move-result v3

    .line 130
    invoke-static {v3}, Lbp0;->b(I)I

    .line 131
    .line 132
    .line 133
    move-result v3

    .line 134
    const/16 v4, 0x10

    .line 135
    .line 136
    if-ge v3, v4, :cond_4

    .line 137
    .line 138
    move v3, v4

    .line 139
    :cond_4
    new-instance v4, Ljava/util/LinkedHashMap;

    .line 140
    .line 141
    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 142
    .line 143
    .line 144
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 145
    .line 146
    .line 147
    move-result-object v3

    .line 148
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 149
    .line 150
    .line 151
    move-result v5

    .line 152
    if-eqz v5, :cond_6

    .line 153
    .line 154
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v5

    .line 158
    move-object v6, v5

    .line 159
    check-cast v6, Lnv;

    .line 160
    .line 161
    invoke-interface {v2, v6}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 162
    .line 163
    .line 164
    move-result v6

    .line 165
    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 166
    .line 167
    .line 168
    move-result-object v6

    .line 169
    if-eqz v6, :cond_5

    .line 170
    .line 171
    check-cast v6, Landroid/view/Surface;

    .line 172
    .line 173
    invoke-interface {v4, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    goto :goto_1

    .line 177
    :catchall_0
    move-exception p0

    .line 178
    goto/16 :goto_3

    .line 179
    .line 180
    :cond_5
    const-string p0, "Required value was null."

    .line 181
    .line 182
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 183
    .line 184
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 185
    .line 186
    .line 187
    throw p1

    .line 188
    :cond_6
    iput-object v4, v0, Llk1;->h:Ljava/util/LinkedHashMap;

    .line 189
    .line 190
    invoke-virtual {v0}, Llk1;->d()V

    .line 191
    .line 192
    .line 193
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 194
    .line 195
    monitor-exit v1

    .line 196
    iget-object v0, p0, Lzb1;->c0:Ljava/lang/Object;

    .line 197
    .line 198
    check-cast v0, Ljava/util/Map;

    .line 199
    .line 200
    iget-object v1, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 201
    .line 202
    check-cast v1, Ljava/util/List;

    .line 203
    .line 204
    iget-object v2, p0, Lzb1;->a0:Ljava/lang/Object;

    .line 205
    .line 206
    check-cast v2, Llf;

    .line 207
    .line 208
    iget-object p0, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 209
    .line 210
    check-cast p0, Llk1;

    .line 211
    .line 212
    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 213
    .line 214
    .line 215
    move-result-object v0

    .line 216
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 221
    .line 222
    .line 223
    move-result v3

    .line 224
    if-eqz v3, :cond_8

    .line 225
    .line 226
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 227
    .line 228
    .line 229
    move-result-object v3

    .line 230
    check-cast v3, Ljava/util/Map$Entry;

    .line 231
    .line 232
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    move-result-object v4

    .line 236
    check-cast v4, Loc1;

    .line 237
    .line 238
    iget v4, v4, Loc1;->a:I

    .line 239
    .line 240
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    move-result-object v5

    .line 244
    invoke-interface {v1, v5}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 245
    .line 246
    .line 247
    move-result v5

    .line 248
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 249
    .line 250
    .line 251
    move-result-object v5

    .line 252
    check-cast v5, Landroid/view/Surface;

    .line 253
    .line 254
    const-string v6, "CXCP"

    .line 255
    .line 256
    invoke-static {v6}, Lnf2;->e(Ljava/lang/String;)Z

    .line 257
    .line 258
    .line 259
    move-result v6

    .line 260
    if-eqz v6, :cond_7

    .line 261
    .line 262
    const-string v6, "CXCP"

    .line 263
    .line 264
    new-instance v7, Ljava/lang/StringBuilder;

    .line 265
    .line 266
    const-string v8, "Configured "

    .line 267
    .line 268
    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 269
    .line 270
    .line 271
    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 272
    .line 273
    .line 274
    const-string v8, " for "

    .line 275
    .line 276
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    .line 278
    .line 279
    invoke-static {v4}, Loc1;->a(I)Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v8

    .line 283
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 284
    .line 285
    .line 286
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 287
    .line 288
    .line 289
    move-result-object v7

    .line 290
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    .line 292
    .line 293
    :cond_7
    invoke-virtual {v2, v4, v5}, Llf;->d(ILandroid/view/Surface;)V

    .line 294
    .line 295
    .line 296
    iget-object v5, p0, Llk1;->c:Lah0;

    .line 297
    .line 298
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 299
    .line 300
    .line 301
    move-result-object v3

    .line 302
    check-cast v3, Lnv;

    .line 303
    .line 304
    invoke-interface {v5, v4, v3, v2}, Lah0;->e(ILnv;Llf;)V

    .line 305
    .line 306
    .line 307
    goto :goto_2

    .line 308
    :cond_8
    invoke-static {}, Lnf2;->g()Z

    .line 309
    .line 310
    .line 311
    move-result p0

    .line 312
    if-eqz p0, :cond_9

    .line 313
    .line 314
    const-string p0, "CXCP"

    .line 315
    .line 316
    const-string p1, "Surface setup complete"

    .line 317
    .line 318
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 319
    .line 320
    .line 321
    :cond_9
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 322
    .line 323
    goto/16 :goto_6

    .line 324
    .line 325
    :goto_3
    monitor-exit v1

    .line 326
    throw p0

    .line 327
    :cond_a
    invoke-static {}, Lnf2;->i()Z

    .line 328
    .line 329
    .line 330
    move-result v0

    .line 331
    if-eqz v0, :cond_b

    .line 332
    .line 333
    const-string v0, "CXCP"

    .line 334
    .line 335
    const-string v1, "Surface setup failed: Some Surfaces are invalid"

    .line 336
    .line 337
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 338
    .line 339
    .line 340
    :cond_b
    iget-object v0, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 341
    .line 342
    check-cast v0, Ld61;

    .line 343
    .line 344
    iget-object p0, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 345
    .line 346
    check-cast p0, Ljava/util/List;

    .line 347
    .line 348
    invoke-interface {p1, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 349
    .line 350
    .line 351
    move-result p1

    .line 352
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 353
    .line 354
    .line 355
    move-result-object p0

    .line 356
    check-cast p0, Lnv;

    .line 357
    .line 358
    invoke-virtual {v0, p0}, Ld61;->a(Lnv;)V

    .line 359
    .line 360
    .line 361
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 362
    .line 363
    goto :goto_6

    .line 364
    :cond_c
    :goto_4
    invoke-static {}, Lnf2;->g()Z

    .line 365
    .line 366
    .line 367
    move-result p0

    .line 368
    if-eqz p0, :cond_d

    .line 369
    .line 370
    const-string p0, "CXCP"

    .line 371
    .line 372
    new-instance v1, Ljava/lang/StringBuilder;

    .line 373
    .line 374
    const-string v2, "Failed to get Surfaces: isActive="

    .line 375
    .line 376
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 377
    .line 378
    .line 379
    invoke-static {v0}, Lu92;->d(Lup;)Z

    .line 380
    .line 381
    .line 382
    move-result v0

    .line 383
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 384
    .line 385
    .line 386
    const-string v0, ", surfaces="

    .line 387
    .line 388
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 389
    .line 390
    .line 391
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 392
    .line 393
    .line 394
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object p1

    .line 398
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 399
    .line 400
    .line 401
    :cond_d
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 402
    .line 403
    goto :goto_6

    .line 404
    :catch_1
    invoke-static {}, Lnf2;->i()Z

    .line 405
    .line 406
    .line 407
    move-result p0

    .line 408
    if-eqz p0, :cond_e

    .line 409
    .line 410
    const-string p0, "CXCP"

    .line 411
    .line 412
    const-string p1, "Failed to get Surfaces within 5000 ms"

    .line 413
    .line 414
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 415
    .line 416
    .line 417
    :cond_e
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 418
    .line 419
    goto :goto_6

    .line 420
    :goto_5
    invoke-static {}, Lnf2;->i()Z

    .line 421
    .line 422
    .line 423
    move-result v0

    .line 424
    if-eqz v0, :cond_f

    .line 425
    .line 426
    const-string v0, "CXCP"

    .line 427
    .line 428
    const-string v1, "Failed to get Surfaces: Surfaces closed"

    .line 429
    .line 430
    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 431
    .line 432
    .line 433
    :cond_f
    iget-object p0, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 434
    .line 435
    check-cast p0, Ld61;

    .line 436
    .line 437
    iget-object p1, p1, Lmv;->V:Lnv;

    .line 438
    .line 439
    invoke-virtual {p0, p1}, Ld61;->a(Lnv;)V

    .line 440
    .line 441
    .line 442
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 443
    .line 444
    goto :goto_6

    .line 445
    :cond_10
    const-string p0, "Check failed."

    .line 446
    .line 447
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 448
    .line 449
    .line 450
    :goto_6
    return-object v3

    .line 451
    :pswitch_0
    iget-object v0, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 452
    .line 453
    check-cast v0, Lbc1;

    .line 454
    .line 455
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 456
    .line 457
    .line 458
    move-result-object v4

    .line 459
    iget v5, p0, Lzb1;->d0:I

    .line 460
    .line 461
    if-eqz v5, :cond_14

    .line 462
    .line 463
    if-eq v5, v2, :cond_13

    .line 464
    .line 465
    if-eq v5, v1, :cond_12

    .line 466
    .line 467
    const/4 v0, 0x3

    .line 468
    if-ne v5, v0, :cond_11

    .line 469
    .line 470
    iget-object v0, p0, Lzb1;->c0:Ljava/lang/Object;

    .line 471
    .line 472
    check-cast v0, Lbc1;

    .line 473
    .line 474
    iget-object v1, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 475
    .line 476
    check-cast v1, Lkj1;

    .line 477
    .line 478
    iget-object v2, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 479
    .line 480
    check-cast v2, Lbc1;

    .line 481
    .line 482
    iget-object p0, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 483
    .line 484
    check-cast p0, Lds0;

    .line 485
    .line 486
    :try_start_3
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 487
    .line 488
    .line 489
    check-cast p1, Lov;

    .line 490
    .line 491
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 492
    .line 493
    .line 494
    new-instance v4, Lhp;

    .line 495
    .line 496
    invoke-direct {v4, v0, p1, v3, v1}, Lhp;-><init>(Lbc1;Lov;Lyb1;Lkj1;)V

    .line 497
    .line 498
    .line 499
    check-cast p1, Lej0;

    .line 500
    .line 501
    invoke-virtual {p1, v4}, Lej0;->t(Ll90;)Ljx;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 502
    .line 503
    .line 504
    goto :goto_a

    .line 505
    :catchall_1
    move-exception p1

    .line 506
    goto/16 :goto_b

    .line 507
    .line 508
    :cond_11
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 509
    .line 510
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 511
    .line 512
    .line 513
    goto/16 :goto_d

    .line 514
    .line 515
    :cond_12
    iget-object v0, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 516
    .line 517
    check-cast v0, Lbc1;

    .line 518
    .line 519
    iget-object p0, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 520
    .line 521
    check-cast p0, Lds0;

    .line 522
    .line 523
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 524
    .line 525
    .line 526
    goto :goto_9

    .line 527
    :cond_13
    iget-object v2, p0, Lzb1;->a0:Ljava/lang/Object;

    .line 528
    .line 529
    check-cast v2, Lkj1;

    .line 530
    .line 531
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 532
    .line 533
    .line 534
    goto :goto_7

    .line 535
    :cond_14
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 536
    .line 537
    .line 538
    iget-object p1, v0, Lbc1;->d:Lkj1;

    .line 539
    .line 540
    if-nez p1, :cond_15

    .line 541
    .line 542
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 543
    .line 544
    goto :goto_d

    .line 545
    :cond_15
    iput-object p1, p0, Lzb1;->a0:Ljava/lang/Object;

    .line 546
    .line 547
    iput v2, p0, Lzb1;->d0:I

    .line 548
    .line 549
    invoke-interface {p1, p0}, Lkj1;->h(Lze1;)Ljava/lang/Object;

    .line 550
    .line 551
    .line 552
    move-result-object v2

    .line 553
    if-ne v2, v4, :cond_16

    .line 554
    .line 555
    goto :goto_8

    .line 556
    :cond_16
    move-object v10, v2

    .line 557
    move-object v2, p1

    .line 558
    move-object p1, v10

    .line 559
    :goto_7
    check-cast p1, Ljava/lang/Boolean;

    .line 560
    .line 561
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 562
    .line 563
    .line 564
    move-result p1

    .line 565
    if-eqz p1, :cond_19

    .line 566
    .line 567
    iget-object p1, v0, Lbc1;->c:Lfs0;

    .line 568
    .line 569
    iput-object v2, p0, Lzb1;->a0:Ljava/lang/Object;

    .line 570
    .line 571
    iput-object p1, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 572
    .line 573
    iput-object v0, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 574
    .line 575
    iput v1, p0, Lzb1;->d0:I

    .line 576
    .line 577
    invoke-virtual {p1, p0}, Lfs0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 578
    .line 579
    .line 580
    move-result-object p0

    .line 581
    if-ne p0, v4, :cond_17

    .line 582
    .line 583
    :goto_8
    move-object v3, v4

    .line 584
    goto :goto_d

    .line 585
    :cond_17
    move-object p0, p1

    .line 586
    :goto_9
    move-object v2, v0

    .line 587
    :goto_a
    :try_start_4
    iget-object p1, v2, Lbc1;->e:Ljava/util/LinkedList;

    .line 588
    .line 589
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    .line 590
    .line 591
    .line 592
    move-result p1

    .line 593
    if-nez p1, :cond_18

    .line 594
    .line 595
    iget-object p1, v2, Lbc1;->e:Ljava/util/LinkedList;

    .line 596
    .line 597
    invoke-virtual {p1}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    .line 598
    .line 599
    .line 600
    move-result-object p1

    .line 601
    check-cast p1, Lyb1;

    .line 602
    .line 603
    goto :goto_a

    .line 604
    :cond_18
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 605
    .line 606
    check-cast p0, Lfs0;

    .line 607
    .line 608
    invoke-virtual {p0, v3}, Lfs0;->f(Ljava/lang/Object;)V

    .line 609
    .line 610
    .line 611
    goto :goto_c

    .line 612
    :goto_b
    check-cast p0, Lfs0;

    .line 613
    .line 614
    invoke-virtual {p0, v3}, Lfs0;->f(Ljava/lang/Object;)V

    .line 615
    .line 616
    .line 617
    throw p1

    .line 618
    :cond_19
    :goto_c
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 619
    .line 620
    :goto_d
    return-object v3

    .line 621
    :pswitch_1
    const-string v0, "CXCP"

    .line 622
    .line 623
    iget-object v4, p0, Lzb1;->c0:Ljava/lang/Object;

    .line 624
    .line 625
    check-cast v4, Lbc1;

    .line 626
    .line 627
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 628
    .line 629
    .line 630
    move-result-object v5

    .line 631
    iget v6, p0, Lzb1;->d0:I

    .line 632
    .line 633
    if-eqz v6, :cond_1c

    .line 634
    .line 635
    if-eq v6, v2, :cond_1b

    .line 636
    .line 637
    if-ne v6, v1, :cond_1a

    .line 638
    .line 639
    iget-object v1, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 640
    .line 641
    check-cast v1, Lyb1;

    .line 642
    .line 643
    iget-object v2, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 644
    .line 645
    move-object v4, v2

    .line 646
    check-cast v4, Lbc1;

    .line 647
    .line 648
    iget-object p0, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 649
    .line 650
    check-cast p0, Lds0;

    .line 651
    .line 652
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 653
    .line 654
    .line 655
    goto/16 :goto_10

    .line 656
    .line 657
    :cond_1a
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 658
    .line 659
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 660
    .line 661
    .line 662
    goto/16 :goto_12

    .line 663
    .line 664
    :cond_1b
    iget-object v2, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 665
    .line 666
    check-cast v2, Lbc1;

    .line 667
    .line 668
    iget-object v6, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 669
    .line 670
    check-cast v6, Lkj1;

    .line 671
    .line 672
    iget-object v7, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 673
    .line 674
    check-cast v7, Lyb1;

    .line 675
    .line 676
    iget-object v8, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 677
    .line 678
    check-cast v8, Lj01;

    .line 679
    .line 680
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 681
    .line 682
    .line 683
    goto :goto_e

    .line 684
    :cond_1c
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 685
    .line 686
    .line 687
    new-instance v8, Lj01;

    .line 688
    .line 689
    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    .line 690
    .line 691
    .line 692
    iput-boolean v2, v8, Lj01;->V:Z

    .line 693
    .line 694
    iget-object v6, v4, Lbc1;->d:Lkj1;

    .line 695
    .line 696
    if-eqz v6, :cond_1e

    .line 697
    .line 698
    iget-object p1, p0, Lzb1;->a0:Ljava/lang/Object;

    .line 699
    .line 700
    check-cast p1, Lkj1;

    .line 701
    .line 702
    invoke-static {p1, v6}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 703
    .line 704
    .line 705
    move-result p1

    .line 706
    if-nez p1, :cond_1e

    .line 707
    .line 708
    iput-object v8, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 709
    .line 710
    iput-object v3, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 711
    .line 712
    iput-object v6, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 713
    .line 714
    iput-object v4, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 715
    .line 716
    iput v2, p0, Lzb1;->d0:I

    .line 717
    .line 718
    invoke-virtual {v4, v3, v6, p0}, Lbc1;->a(Lyb1;Lkj1;Lap;)Ljava/lang/Object;

    .line 719
    .line 720
    .line 721
    move-result-object p1

    .line 722
    if-ne p1, v5, :cond_1d

    .line 723
    .line 724
    goto :goto_f

    .line 725
    :cond_1d
    move-object v7, v3

    .line 726
    move-object v2, v4

    .line 727
    :goto_e
    check-cast p1, Lov;

    .line 728
    .line 729
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 730
    .line 731
    .line 732
    new-instance v9, Lhp;

    .line 733
    .line 734
    invoke-direct {v9, v2, p1, v7, v6}, Lhp;-><init>(Lbc1;Lov;Lyb1;Lkj1;)V

    .line 735
    .line 736
    .line 737
    check-cast p1, Lej0;

    .line 738
    .line 739
    invoke-virtual {p1, v9}, Lej0;->t(Ll90;)Ljx;

    .line 740
    .line 741
    .line 742
    const/4 p1, 0x0

    .line 743
    iput-boolean p1, v8, Lj01;->V:Z

    .line 744
    .line 745
    :cond_1e
    iget-boolean p1, v8, Lj01;->V:Z

    .line 746
    .line 747
    if-eqz p1, :cond_20

    .line 748
    .line 749
    iget-object p1, v4, Lbc1;->c:Lfs0;

    .line 750
    .line 751
    iput-object p1, p0, Lzb1;->e0:Ljava/lang/Object;

    .line 752
    .line 753
    iput-object v4, p0, Lzb1;->f0:Ljava/lang/Object;

    .line 754
    .line 755
    iput-object v3, p0, Lzb1;->g0:Ljava/lang/Object;

    .line 756
    .line 757
    iput-object v3, p0, Lzb1;->b0:Ljava/lang/Object;

    .line 758
    .line 759
    iput v1, p0, Lzb1;->d0:I

    .line 760
    .line 761
    invoke-virtual {p1, p0}, Lfs0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 762
    .line 763
    .line 764
    move-result-object p0

    .line 765
    if-ne p0, v5, :cond_1f

    .line 766
    .line 767
    :goto_f
    move-object v3, v5

    .line 768
    goto :goto_12

    .line 769
    :cond_1f
    move-object p0, p1

    .line 770
    move-object v1, v3

    .line 771
    :goto_10
    :try_start_5
    iget-object p1, v4, Lbc1;->e:Ljava/util/LinkedList;

    .line 772
    .line 773
    invoke-virtual {p1, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 774
    .line 775
    .line 776
    check-cast p0, Lfs0;

    .line 777
    .line 778
    invoke-virtual {p0, v3}, Lfs0;->f(Ljava/lang/Object;)V

    .line 779
    .line 780
    .line 781
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 782
    .line 783
    .line 784
    move-result p0

    .line 785
    if-eqz p0, :cond_20

    .line 786
    .line 787
    new-instance p0, Ljava/lang/StringBuilder;

    .line 788
    .line 789
    const-string p1, "StillCaptureRequestControl: failed to submit "

    .line 790
    .line 791
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 792
    .line 793
    .line 794
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 795
    .line 796
    .line 797
    const-string p1, ", will be retried with a future UseCaseCamera"

    .line 798
    .line 799
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 800
    .line 801
    .line 802
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 803
    .line 804
    .line 805
    move-result-object p0

    .line 806
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 807
    .line 808
    .line 809
    goto :goto_11

    .line 810
    :catchall_2
    move-exception p1

    .line 811
    check-cast p0, Lfs0;

    .line 812
    .line 813
    invoke-virtual {p0, v3}, Lfs0;->f(Ljava/lang/Object;)V

    .line 814
    .line 815
    .line 816
    throw p1

    .line 817
    :cond_20
    :goto_11
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 818
    .line 819
    :goto_12
    return-object v3

    .line 820
    nop

    .line 821
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
