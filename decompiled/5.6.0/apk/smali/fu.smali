.class public final Lfu;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lr30;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lr30;


# direct methods
.method public synthetic constructor <init>(Lr30;I)V
    .locals 0

    .line 1
    iput p2, p0, Lfu;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lfu;->W:Lr30;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget v0, p0, Lfu;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lfu;->W:Lr30;

    .line 4
    .line 5
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 6
    .line 7
    const/high16 v3, -0x80000000

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    const/4 v5, 0x0

    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    instance-of v0, p2, Lw81;

    .line 15
    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    move-object v0, p2

    .line 19
    check-cast v0, Lw81;

    .line 20
    .line 21
    iget v6, v0, Lw81;->Z:I

    .line 22
    .line 23
    and-int v7, v6, v3

    .line 24
    .line 25
    if-eqz v7, :cond_0

    .line 26
    .line 27
    sub-int/2addr v6, v3

    .line 28
    iput v6, v0, Lw81;->Z:I

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    new-instance v0, Lw81;

    .line 32
    .line 33
    invoke-direct {v0, p0, p2}, Lw81;-><init>(Lfu;Lkotlin/coroutines/Continuation;)V

    .line 34
    .line 35
    .line 36
    :goto_0
    iget-object p0, v0, Lw81;->Y:Ljava/lang/Object;

    .line 37
    .line 38
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p2

    .line 42
    iget v3, v0, Lw81;->Z:I

    .line 43
    .line 44
    if-eqz v3, :cond_2

    .line 45
    .line 46
    if-ne v3, v4, :cond_1

    .line 47
    .line 48
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_1
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    goto :goto_2

    .line 56
    :cond_2
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    check-cast p1, Las0;

    .line 60
    .line 61
    invoke-virtual {p1}, Las0;->a()Ljava/util/Map;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 66
    .line 67
    .line 68
    move-result-object p0

    .line 69
    iput v4, v0, Lw81;->Z:I

    .line 70
    .line 71
    invoke-interface {v1, p0, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    if-ne p0, p2, :cond_3

    .line 76
    .line 77
    move-object v5, p2

    .line 78
    goto :goto_2

    .line 79
    :cond_3
    :goto_1
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 80
    .line 81
    :goto_2
    return-object v5

    .line 82
    :pswitch_0
    instance-of v0, p2, Liv0;

    .line 83
    .line 84
    if-eqz v0, :cond_4

    .line 85
    .line 86
    move-object v0, p2

    .line 87
    check-cast v0, Liv0;

    .line 88
    .line 89
    iget v6, v0, Liv0;->Z:I

    .line 90
    .line 91
    and-int v7, v6, v3

    .line 92
    .line 93
    if-eqz v7, :cond_4

    .line 94
    .line 95
    sub-int/2addr v6, v3

    .line 96
    iput v6, v0, Liv0;->Z:I

    .line 97
    .line 98
    goto :goto_3

    .line 99
    :cond_4
    new-instance v0, Liv0;

    .line 100
    .line 101
    invoke-direct {v0, p0, p2}, Liv0;-><init>(Lfu;Lkotlin/coroutines/Continuation;)V

    .line 102
    .line 103
    .line 104
    :goto_3
    iget-object p0, v0, Liv0;->Y:Ljava/lang/Object;

    .line 105
    .line 106
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    iget v3, v0, Liv0;->Z:I

    .line 111
    .line 112
    if-eqz v3, :cond_6

    .line 113
    .line 114
    if-ne v3, v4, :cond_5

    .line 115
    .line 116
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    goto :goto_6

    .line 120
    :cond_5
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    goto :goto_7

    .line 124
    :cond_6
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    check-cast p1, Ljava/util/List;

    .line 128
    .line 129
    new-instance p0, Ljava/util/ArrayList;

    .line 130
    .line 131
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 132
    .line 133
    .line 134
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    :cond_7
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 139
    .line 140
    .line 141
    move-result v2

    .line 142
    if-eqz v2, :cond_8

    .line 143
    .line 144
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v2

    .line 148
    check-cast v2, Lqf;

    .line 149
    .line 150
    iget-object v2, v2, Lqf;->a:Ljava/lang/String;

    .line 151
    .line 152
    :try_start_0
    invoke-static {v2, v5, v5}, Lmx1;->a(Ljava/lang/String;Ljava/lang/String;Lr7;)Lrf;

    .line 153
    .line 154
    .line 155
    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 156
    goto :goto_5

    .line 157
    :catch_0
    move-exception v3

    .line 158
    new-instance v6, Ljava/lang/StringBuilder;

    .line 159
    .line 160
    const-string v7, "Failed to create CameraIdentifier for pipeId: "

    .line 161
    .line 162
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 163
    .line 164
    .line 165
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 166
    .line 167
    .line 168
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    const-string v6, "PipePresenceSrc"

    .line 173
    .line 174
    invoke-static {v6, v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 175
    .line 176
    .line 177
    move-object v2, v5

    .line 178
    :goto_5
    if-eqz v2, :cond_7

    .line 179
    .line 180
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 181
    .line 182
    .line 183
    goto :goto_4

    .line 184
    :cond_8
    iput v4, v0, Liv0;->Z:I

    .line 185
    .line 186
    invoke-interface {v1, p0, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    if-ne p0, p2, :cond_9

    .line 191
    .line 192
    move-object v5, p2

    .line 193
    goto :goto_7

    .line 194
    :cond_9
    :goto_6
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 195
    .line 196
    :goto_7
    return-object v5

    .line 197
    :pswitch_1
    instance-of v0, p2, Leu;

    .line 198
    .line 199
    if-eqz v0, :cond_a

    .line 200
    .line 201
    move-object v0, p2

    .line 202
    check-cast v0, Leu;

    .line 203
    .line 204
    iget v6, v0, Leu;->Z:I

    .line 205
    .line 206
    and-int v7, v6, v3

    .line 207
    .line 208
    if-eqz v7, :cond_a

    .line 209
    .line 210
    sub-int/2addr v6, v3

    .line 211
    iput v6, v0, Leu;->Z:I

    .line 212
    .line 213
    goto :goto_8

    .line 214
    :cond_a
    new-instance v0, Leu;

    .line 215
    .line 216
    invoke-direct {v0, p0, p2}, Leu;-><init>(Lfu;Lkotlin/coroutines/Continuation;)V

    .line 217
    .line 218
    .line 219
    :goto_8
    iget-object p0, v0, Leu;->Y:Ljava/lang/Object;

    .line 220
    .line 221
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    move-result-object p2

    .line 225
    iget v3, v0, Leu;->Z:I

    .line 226
    .line 227
    if-eqz v3, :cond_c

    .line 228
    .line 229
    if-ne v3, v4, :cond_b

    .line 230
    .line 231
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 232
    .line 233
    .line 234
    goto :goto_9

    .line 235
    :cond_b
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 236
    .line 237
    .line 238
    goto :goto_b

    .line 239
    :cond_c
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 240
    .line 241
    .line 242
    check-cast p1, Lqb1;

    .line 243
    .line 244
    instance-of p0, p1, Lc01;

    .line 245
    .line 246
    if-nez p0, :cond_11

    .line 247
    .line 248
    instance-of p0, p1, Lst;

    .line 249
    .line 250
    if-eqz p0, :cond_e

    .line 251
    .line 252
    check-cast p1, Lst;

    .line 253
    .line 254
    iget-object p0, p1, Lst;->b:Ljava/lang/Object;

    .line 255
    .line 256
    iput v4, v0, Leu;->Z:I

    .line 257
    .line 258
    invoke-interface {v1, p0, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 259
    .line 260
    .line 261
    move-result-object p0

    .line 262
    if-ne p0, p2, :cond_d

    .line 263
    .line 264
    move-object v5, p2

    .line 265
    goto :goto_b

    .line 266
    :cond_d
    :goto_9
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 267
    .line 268
    goto :goto_b

    .line 269
    :cond_e
    instance-of p0, p1, Ll30;

    .line 270
    .line 271
    if-nez p0, :cond_10

    .line 272
    .line 273
    instance-of p0, p1, Ldi1;

    .line 274
    .line 275
    if-nez p0, :cond_10

    .line 276
    .line 277
    instance-of p0, p1, Lxs0;

    .line 278
    .line 279
    if-eqz p0, :cond_f

    .line 280
    .line 281
    goto :goto_a

    .line 282
    :cond_f
    invoke-static {}, Lb5;->m()V

    .line 283
    .line 284
    .line 285
    goto :goto_b

    .line 286
    :cond_10
    :goto_a
    const-string p0, "This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542"

    .line 287
    .line 288
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 289
    .line 290
    .line 291
    :goto_b
    return-object v5

    .line 292
    :cond_11
    check-cast p1, Lc01;

    .line 293
    .line 294
    iget-object p0, p1, Lc01;->b:Ljava/lang/Throwable;

    .line 295
    .line 296
    throw p0

    .line 297
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
