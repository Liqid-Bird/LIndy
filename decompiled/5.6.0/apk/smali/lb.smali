.class public final Llb;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public b0:Ljava/lang/Object;

.field public c0:Ljava/lang/Object;

.field public final synthetic d0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 14
    iput p5, p0, Llb;->Z:I

    iput-object p1, p0, Llb;->b0:Ljava/lang/Object;

    iput-object p2, p0, Llb;->c0:Ljava/lang/Object;

    iput-object p3, p0, Llb;->d0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 15
    iput p4, p0, Llb;->Z:I

    iput-object p1, p0, Llb;->c0:Ljava/lang/Object;

    iput-object p2, p0, Llb;->d0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 16
    iput p3, p0, Llb;->Z:I

    iput-object p1, p0, Llb;->d0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public synthetic constructor <init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p5, p0, Llb;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Llb;->b0:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Llb;->c0:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p4, p0, Llb;->d0:Ljava/lang/Object;

    .line 8
    .line 9
    const/4 p1, 0x2

    .line 10
    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 9

    .line 1
    iget v0, p0, Llb;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Llb;->d0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance v0, Llb;

    .line 9
    .line 10
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Lte1;

    .line 13
    .line 14
    check-cast v1, Landroid/app/Activity;

    .line 15
    .line 16
    const/16 v2, 0x10

    .line 17
    .line 18
    invoke-direct {v0, p0, v1, p2, v2}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 19
    .line 20
    .line 21
    iput-object p1, v0, Llb;->b0:Ljava/lang/Object;

    .line 22
    .line 23
    return-object v0

    .line 24
    :pswitch_0
    new-instance p0, Llb;

    .line 25
    .line 26
    check-cast v1, Lbc1;

    .line 27
    .line 28
    const/16 p1, 0xf

    .line 29
    .line 30
    invoke-direct {p0, v1, p2, p1}, Llb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 31
    .line 32
    .line 33
    return-object p0

    .line 34
    :pswitch_1
    new-instance v2, Llb;

    .line 35
    .line 36
    iget-object p1, p0, Llb;->b0:Ljava/lang/Object;

    .line 37
    .line 38
    move-object v3, p1

    .line 39
    check-cast v3, Lc91;

    .line 40
    .line 41
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 42
    .line 43
    move-object v4, p0

    .line 44
    check-cast v4, Ljava/util/List;

    .line 45
    .line 46
    move-object v5, v1

    .line 47
    check-cast v5, Ljava/lang/String;

    .line 48
    .line 49
    const/16 v7, 0xe

    .line 50
    .line 51
    move-object v6, p2

    .line 52
    invoke-direct/range {v2 .. v7}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 53
    .line 54
    .line 55
    return-object v2

    .line 56
    :pswitch_2
    move-object v7, p2

    .line 57
    new-instance v3, Llb;

    .line 58
    .line 59
    iget-object p1, p0, Llb;->b0:Ljava/lang/Object;

    .line 60
    .line 61
    move-object v4, p1

    .line 62
    check-cast v4, Ldh1;

    .line 63
    .line 64
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 65
    .line 66
    move-object v5, p0

    .line 67
    check-cast v5, Lfp;

    .line 68
    .line 69
    move-object v6, v1

    .line 70
    check-cast v6, Ljava/util/Map;

    .line 71
    .line 72
    const/16 v8, 0xd

    .line 73
    .line 74
    invoke-direct/range {v3 .. v8}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 75
    .line 76
    .line 77
    return-object v3

    .line 78
    :pswitch_3
    move-object v7, p2

    .line 79
    new-instance p0, Llb;

    .line 80
    .line 81
    check-cast v1, Lb4;

    .line 82
    .line 83
    const/16 p2, 0xc

    .line 84
    .line 85
    invoke-direct {p0, v1, v7, p2}, Llb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 86
    .line 87
    .line 88
    iput-object p1, p0, Llb;->c0:Ljava/lang/Object;

    .line 89
    .line 90
    return-object p0

    .line 91
    :pswitch_4
    move-object v7, p2

    .line 92
    new-instance p2, Llb;

    .line 93
    .line 94
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast p0, Lkv0;

    .line 97
    .line 98
    check-cast v1, Lj01;

    .line 99
    .line 100
    const/16 v0, 0xb

    .line 101
    .line 102
    invoke-direct {p2, p0, v1, v7, v0}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 103
    .line 104
    .line 105
    iput-object p1, p2, Llb;->b0:Ljava/lang/Object;

    .line 106
    .line 107
    return-object p2

    .line 108
    :pswitch_5
    move-object v7, p2

    .line 109
    new-instance v3, Llb;

    .line 110
    .line 111
    iget-object p1, p0, Llb;->b0:Ljava/lang/Object;

    .line 112
    .line 113
    move-object v4, p1

    .line 114
    check-cast v4, Lnb1;

    .line 115
    .line 116
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 117
    .line 118
    move-object v5, p0

    .line 119
    check-cast v5, Lq30;

    .line 120
    .line 121
    move-object v6, v1

    .line 122
    check-cast v6, Lv61;

    .line 123
    .line 124
    const/16 v8, 0xa

    .line 125
    .line 126
    invoke-direct/range {v3 .. v8}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 127
    .line 128
    .line 129
    return-object v3

    .line 130
    :pswitch_6
    move-object v7, p2

    .line 131
    new-instance p2, Llb;

    .line 132
    .line 133
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 134
    .line 135
    check-cast p0, Lq30;

    .line 136
    .line 137
    check-cast v1, Lv61;

    .line 138
    .line 139
    const/16 v0, 0x9

    .line 140
    .line 141
    invoke-direct {p2, p0, v1, v7, v0}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 142
    .line 143
    .line 144
    iput-object p1, p2, Llb;->b0:Ljava/lang/Object;

    .line 145
    .line 146
    return-object p2

    .line 147
    :pswitch_7
    move-object v7, p2

    .line 148
    new-instance v3, Llb;

    .line 149
    .line 150
    iget-object p1, p0, Llb;->b0:Ljava/lang/Object;

    .line 151
    .line 152
    move-object v4, p1

    .line 153
    check-cast v4, Lxv;

    .line 154
    .line 155
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 156
    .line 157
    move-object v6, p0

    .line 158
    check-cast v6, Lzc;

    .line 159
    .line 160
    check-cast v1, Ljava/util/Map;

    .line 161
    .line 162
    const/16 v8, 0x8

    .line 163
    .line 164
    move-object v5, v7

    .line 165
    move-object v7, v1

    .line 166
    invoke-direct/range {v3 .. v8}, Llb;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 167
    .line 168
    .line 169
    return-object v3

    .line 170
    :pswitch_8
    move-object v7, p2

    .line 171
    new-instance v3, Llb;

    .line 172
    .line 173
    iget-object p1, p0, Llb;->b0:Ljava/lang/Object;

    .line 174
    .line 175
    move-object v4, p1

    .line 176
    check-cast v4, Lxv;

    .line 177
    .line 178
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 179
    .line 180
    move-object v6, p0

    .line 181
    check-cast v6, Ljava/util/List;

    .line 182
    .line 183
    check-cast v1, Ljj1;

    .line 184
    .line 185
    const/4 v8, 0x7

    .line 186
    move-object v5, v7

    .line 187
    move-object v7, v1

    .line 188
    invoke-direct/range {v3 .. v8}, Llb;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 189
    .line 190
    .line 191
    return-object v3

    .line 192
    :pswitch_9
    move-object v7, p2

    .line 193
    new-instance p2, Llb;

    .line 194
    .line 195
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 196
    .line 197
    check-cast p0, Lru;

    .line 198
    .line 199
    check-cast v1, Lz90;

    .line 200
    .line 201
    const/4 v0, 0x6

    .line 202
    invoke-direct {p2, p0, v1, v7, v0}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 203
    .line 204
    .line 205
    iput-object p1, p2, Llb;->b0:Ljava/lang/Object;

    .line 206
    .line 207
    return-object p2

    .line 208
    :pswitch_a
    move-object v7, p2

    .line 209
    new-instance p0, Llb;

    .line 210
    .line 211
    check-cast v1, Lru;

    .line 212
    .line 213
    const/4 p2, 0x5

    .line 214
    invoke-direct {p0, v1, v7, p2}, Llb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 215
    .line 216
    .line 217
    iput-object p1, p0, Llb;->c0:Ljava/lang/Object;

    .line 218
    .line 219
    return-object p0

    .line 220
    :pswitch_b
    move-object v7, p2

    .line 221
    new-instance p2, Llb;

    .line 222
    .line 223
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 224
    .line 225
    check-cast p0, Lm51;

    .line 226
    .line 227
    const/4 v0, 0x4

    .line 228
    invoke-direct {p2, p0, v1, v7, v0}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 229
    .line 230
    .line 231
    iput-object p1, p2, Llb;->b0:Ljava/lang/Object;

    .line 232
    .line 233
    return-object p2

    .line 234
    :pswitch_c
    move-object v7, p2

    .line 235
    new-instance p2, Llb;

    .line 236
    .line 237
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 238
    .line 239
    check-cast p0, Lr30;

    .line 240
    .line 241
    check-cast v1, Lmk;

    .line 242
    .line 243
    const/4 v0, 0x3

    .line 244
    invoke-direct {p2, p0, v1, v7, v0}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 245
    .line 246
    .line 247
    iput-object p1, p2, Llb;->b0:Ljava/lang/Object;

    .line 248
    .line 249
    return-object p2

    .line 250
    :pswitch_d
    move-object v7, p2

    .line 251
    new-instance v3, Llb;

    .line 252
    .line 253
    iget-object p1, p0, Llb;->b0:Ljava/lang/Object;

    .line 254
    .line 255
    move-object v4, p1

    .line 256
    check-cast v4, Luh;

    .line 257
    .line 258
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 259
    .line 260
    move-object v5, p0

    .line 261
    check-cast v5, Ljava/lang/String;

    .line 262
    .line 263
    move-object v6, v1

    .line 264
    check-cast v6, Lo2;

    .line 265
    .line 266
    const/4 v8, 0x2

    .line 267
    invoke-direct/range {v3 .. v8}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 268
    .line 269
    .line 270
    return-object v3

    .line 271
    :pswitch_e
    move-object v7, p2

    .line 272
    new-instance v3, Llb;

    .line 273
    .line 274
    iget-object p1, p0, Llb;->b0:Ljava/lang/Object;

    .line 275
    .line 276
    move-object v4, p1

    .line 277
    check-cast v4, Lx0;

    .line 278
    .line 279
    iget-object p0, p0, Llb;->c0:Ljava/lang/Object;

    .line 280
    .line 281
    move-object v5, p0

    .line 282
    check-cast v5, Ljava/lang/String;

    .line 283
    .line 284
    move-object v6, v1

    .line 285
    check-cast v6, Lrb;

    .line 286
    .line 287
    const/4 v8, 0x1

    .line 288
    invoke-direct/range {v3 .. v8}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 289
    .line 290
    .line 291
    return-object v3

    .line 292
    :pswitch_f
    move-object v7, p2

    .line 293
    new-instance p0, Llb;

    .line 294
    .line 295
    check-cast v1, Lmb;

    .line 296
    .line 297
    const/4 p1, 0x0

    .line 298
    invoke-direct {p0, v1, v7, p1}, Llb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 299
    .line 300
    .line 301
    return-object p0

    .line 302
    nop

    .line 303
    :pswitch_data_0
    .packed-switch 0x0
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

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Llb;->Z:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Lzx0;

    .line 7
    .line 8
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Llb;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    check-cast p1, Lup;

    .line 24
    .line 25
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 26
    .line 27
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Llb;

    .line 32
    .line 33
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0

    .line 40
    :pswitch_1
    check-cast p1, Lup;

    .line 41
    .line 42
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 43
    .line 44
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    check-cast p0, Llb;

    .line 49
    .line 50
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 51
    .line 52
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0

    .line 57
    :pswitch_2
    check-cast p1, Lup;

    .line 58
    .line 59
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 60
    .line 61
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    check-cast p0, Llb;

    .line 66
    .line 67
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 68
    .line 69
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    return-object p0

    .line 74
    :pswitch_3
    check-cast p1, Lup;

    .line 75
    .line 76
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 77
    .line 78
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    check-cast p0, Llb;

    .line 83
    .line 84
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 85
    .line 86
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    return-object p0

    .line 91
    :pswitch_4
    check-cast p1, Ljava/util/List;

    .line 92
    .line 93
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 94
    .line 95
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    check-cast p0, Llb;

    .line 100
    .line 101
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 102
    .line 103
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    return-object p0

    .line 108
    :pswitch_5
    check-cast p1, Lup;

    .line 109
    .line 110
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 111
    .line 112
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    check-cast p0, Llb;

    .line 117
    .line 118
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 119
    .line 120
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    return-object p0

    .line 125
    :pswitch_6
    check-cast p1, Le91;

    .line 126
    .line 127
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 128
    .line 129
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    check-cast p0, Llb;

    .line 134
    .line 135
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 136
    .line 137
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object p0

    .line 141
    return-object p0

    .line 142
    :pswitch_7
    check-cast p1, Lup;

    .line 143
    .line 144
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 145
    .line 146
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 147
    .line 148
    .line 149
    move-result-object p0

    .line 150
    check-cast p0, Llb;

    .line 151
    .line 152
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 153
    .line 154
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object p0

    .line 158
    return-object p0

    .line 159
    :pswitch_8
    check-cast p1, Lup;

    .line 160
    .line 161
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 162
    .line 163
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    check-cast p0, Llb;

    .line 168
    .line 169
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 170
    .line 171
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object p0

    .line 175
    return-object p0

    .line 176
    :pswitch_9
    check-cast p1, Lup;

    .line 177
    .line 178
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 179
    .line 180
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    check-cast p0, Llb;

    .line 185
    .line 186
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 187
    .line 188
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object p0

    .line 192
    return-object p0

    .line 193
    :pswitch_a
    check-cast p1, Lr30;

    .line 194
    .line 195
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 196
    .line 197
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 198
    .line 199
    .line 200
    move-result-object p0

    .line 201
    check-cast p0, Llb;

    .line 202
    .line 203
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 204
    .line 205
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    move-result-object p0

    .line 209
    return-object p0

    .line 210
    :pswitch_b
    check-cast p1, Lup;

    .line 211
    .line 212
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 213
    .line 214
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 215
    .line 216
    .line 217
    move-result-object p0

    .line 218
    check-cast p0, Llb;

    .line 219
    .line 220
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 221
    .line 222
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    .line 224
    .line 225
    move-result-object p0

    .line 226
    return-object p0

    .line 227
    :pswitch_c
    check-cast p1, Lup;

    .line 228
    .line 229
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 230
    .line 231
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 232
    .line 233
    .line 234
    move-result-object p0

    .line 235
    check-cast p0, Llb;

    .line 236
    .line 237
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 238
    .line 239
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    .line 241
    .line 242
    move-result-object p0

    .line 243
    return-object p0

    .line 244
    :pswitch_d
    check-cast p1, Lup;

    .line 245
    .line 246
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 247
    .line 248
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 249
    .line 250
    .line 251
    move-result-object p0

    .line 252
    check-cast p0, Llb;

    .line 253
    .line 254
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 255
    .line 256
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 257
    .line 258
    .line 259
    move-result-object p0

    .line 260
    return-object p0

    .line 261
    :pswitch_e
    check-cast p1, Lup;

    .line 262
    .line 263
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 264
    .line 265
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 266
    .line 267
    .line 268
    move-result-object p0

    .line 269
    check-cast p0, Llb;

    .line 270
    .line 271
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 272
    .line 273
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 274
    .line 275
    .line 276
    move-result-object p0

    .line 277
    return-object p0

    .line 278
    :pswitch_f
    check-cast p1, Lup;

    .line 279
    .line 280
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 281
    .line 282
    invoke-virtual {p0, p1, p2}, Llb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 283
    .line 284
    .line 285
    move-result-object p0

    .line 286
    check-cast p0, Llb;

    .line 287
    .line 288
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 289
    .line 290
    invoke-virtual {p0, p1}, Llb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 291
    .line 292
    .line 293
    move-result-object p0

    .line 294
    return-object p0

    .line 295
    :pswitch_data_0
    .packed-switch 0x0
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

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Llb;->Z:I

    .line 4
    .line 5
    const/16 v2, 0x16

    .line 6
    .line 7
    const/16 v3, 0x9

    .line 8
    .line 9
    const/4 v4, 0x4

    .line 10
    const/4 v5, 0x0

    .line 11
    const/4 v6, 0x2

    .line 12
    const/4 v7, 0x3

    .line 13
    const/4 v8, 0x1

    .line 14
    const/4 v9, 0x0

    .line 15
    packed-switch v1, :pswitch_data_0

    .line 16
    .line 17
    .line 18
    iget-object v1, v0, Llb;->c0:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v1, Lte1;

    .line 21
    .line 22
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    iget v3, v0, Llb;->a0:I

    .line 27
    .line 28
    if-eqz v3, :cond_1

    .line 29
    .line 30
    if-ne v3, v8, :cond_0

    .line 31
    .line 32
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 37
    .line 38
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    goto :goto_1

    .line 42
    :cond_1
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    iget-object v3, v0, Llb;->b0:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v3, Lzx0;

    .line 48
    .line 49
    new-instance v4, Lp60;

    .line 50
    .line 51
    invoke-direct {v4, v7, v3}, Lp60;-><init>(ILjava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object v5, v1, Lte1;->W:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v5, Lqm1;

    .line 57
    .line 58
    iget-object v6, v0, Llb;->d0:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v6, Landroid/app/Activity;

    .line 61
    .line 62
    new-instance v7, Lay0;

    .line 63
    .line 64
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 65
    .line 66
    .line 67
    invoke-interface {v5, v6, v7, v4}, Lqm1;->b(Landroid/content/Context;Lay0;Lp60;)V

    .line 68
    .line 69
    .line 70
    new-instance v5, Lum1;

    .line 71
    .line 72
    invoke-direct {v5, v1, v4}, Lum1;-><init>(Lte1;Lp60;)V

    .line 73
    .line 74
    .line 75
    iput v8, v0, Llb;->a0:I

    .line 76
    .line 77
    invoke-static {v3, v5, v0}, Lpg2;->a(Lzx0;Lj90;Lap;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    if-ne v0, v2, :cond_2

    .line 82
    .line 83
    move-object v9, v2

    .line 84
    goto :goto_1

    .line 85
    :cond_2
    :goto_0
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 86
    .line 87
    :goto_1
    return-object v9

    .line 88
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    iget v2, v0, Llb;->a0:I

    .line 93
    .line 94
    if-eqz v2, :cond_4

    .line 95
    .line 96
    if-ne v2, v8, :cond_3

    .line 97
    .line 98
    iget-object v1, v0, Llb;->c0:Ljava/lang/Object;

    .line 99
    .line 100
    check-cast v1, Lbc1;

    .line 101
    .line 102
    iget-object v0, v0, Llb;->b0:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v0, Lfs0;

    .line 105
    .line 106
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    move-object v3, v0

    .line 110
    goto :goto_2

    .line 111
    :cond_3
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 112
    .line 113
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    goto :goto_3

    .line 117
    :cond_4
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    iget-object v2, v0, Llb;->d0:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast v2, Lbc1;

    .line 123
    .line 124
    iget-object v3, v2, Lbc1;->c:Lfs0;

    .line 125
    .line 126
    iput-object v3, v0, Llb;->b0:Ljava/lang/Object;

    .line 127
    .line 128
    iput-object v2, v0, Llb;->c0:Ljava/lang/Object;

    .line 129
    .line 130
    iput v8, v0, Llb;->a0:I

    .line 131
    .line 132
    invoke-virtual {v3, v0}, Lfs0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    if-ne v0, v1, :cond_5

    .line 137
    .line 138
    move-object v9, v1

    .line 139
    goto :goto_3

    .line 140
    :cond_5
    move-object v1, v2

    .line 141
    :goto_2
    :try_start_0
    iget-object v0, v1, Lbc1;->e:Ljava/util/LinkedList;

    .line 142
    .line 143
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 144
    .line 145
    .line 146
    move-result v0

    .line 147
    if-nez v0, :cond_6

    .line 148
    .line 149
    iget-object v0, v1, Lbc1;->e:Ljava/util/LinkedList;

    .line 150
    .line 151
    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    check-cast v0, Lyb1;

    .line 156
    .line 157
    goto :goto_2

    .line 158
    :catchall_0
    move-exception v0

    .line 159
    goto :goto_4

    .line 160
    :cond_6
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 161
    .line 162
    invoke-virtual {v3, v9}, Lfs0;->f(Ljava/lang/Object;)V

    .line 163
    .line 164
    .line 165
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 166
    .line 167
    :goto_3
    return-object v9

    .line 168
    :goto_4
    invoke-virtual {v3, v9}, Lfs0;->f(Ljava/lang/Object;)V

    .line 169
    .line 170
    .line 171
    throw v0

    .line 172
    :pswitch_1
    iget-object v1, v0, Llb;->b0:Ljava/lang/Object;

    .line 173
    .line 174
    check-cast v1, Lc91;

    .line 175
    .line 176
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    move-result-object v2

    .line 180
    iget v3, v0, Llb;->a0:I

    .line 181
    .line 182
    if-eqz v3, :cond_8

    .line 183
    .line 184
    if-ne v3, v8, :cond_7

    .line 185
    .line 186
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    goto :goto_5

    .line 190
    :cond_7
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 191
    .line 192
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    goto :goto_6

    .line 196
    :cond_8
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 197
    .line 198
    .line 199
    iget-object v3, v1, Lc91;->Z:Ls00;

    .line 200
    .line 201
    iget-object v4, v0, Llb;->c0:Ljava/lang/Object;

    .line 202
    .line 203
    check-cast v4, Ljava/util/List;

    .line 204
    .line 205
    invoke-virtual {v3, v4}, Ls00;->f(Ljava/util/List;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v3

    .line 209
    const-string v4, "VGhpcyBpcyB0aGUgcHJlZml4IGZvciBhIGxpc3Qu"

    .line 210
    .line 211
    invoke-virtual {v4, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v3

    .line 215
    iget-object v4, v0, Llb;->d0:Ljava/lang/Object;

    .line 216
    .line 217
    check-cast v4, Ljava/lang/String;

    .line 218
    .line 219
    iput v8, v0, Llb;->a0:I

    .line 220
    .line 221
    invoke-virtual {v1, v4, v3, v0}, Lc91;->a(Ljava/lang/String;Ljava/lang/String;Lap;)Ljava/lang/Object;

    .line 222
    .line 223
    .line 224
    move-result-object v0

    .line 225
    if-ne v0, v2, :cond_9

    .line 226
    .line 227
    move-object v9, v2

    .line 228
    goto :goto_6

    .line 229
    :cond_9
    :goto_5
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 230
    .line 231
    :goto_6
    return-object v9

    .line 232
    :pswitch_2
    iget-object v1, v0, Llb;->c0:Ljava/lang/Object;

    .line 233
    .line 234
    check-cast v1, Lfp;

    .line 235
    .line 236
    iget-object v2, v0, Llb;->b0:Ljava/lang/Object;

    .line 237
    .line 238
    check-cast v2, Ldh1;

    .line 239
    .line 240
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 241
    .line 242
    .line 243
    move-result-object v4

    .line 244
    iget v5, v0, Llb;->a0:I

    .line 245
    .line 246
    if-eqz v5, :cond_b

    .line 247
    .line 248
    if-ne v5, v8, :cond_a

    .line 249
    .line 250
    :try_start_1
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 251
    .line 252
    .line 253
    move-object/from16 v0, p1

    .line 254
    .line 255
    goto :goto_7

    .line 256
    :catchall_1
    move-exception v0

    .line 257
    goto :goto_8

    .line 258
    :cond_a
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 259
    .line 260
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 261
    .line 262
    .line 263
    goto :goto_a

    .line 264
    :cond_b
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 265
    .line 266
    .line 267
    :try_start_2
    iget-object v5, v2, Ldh1;->f:Ljava/lang/Object;

    .line 268
    .line 269
    check-cast v5, Lnp;

    .line 270
    .line 271
    new-instance v6, Lt5;

    .line 272
    .line 273
    iget-object v7, v0, Llb;->d0:Ljava/lang/Object;

    .line 274
    .line 275
    check-cast v7, Ljava/util/Map;

    .line 276
    .line 277
    invoke-direct {v6, v2, v7, v9, v3}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 278
    .line 279
    .line 280
    iput v8, v0, Llb;->a0:I

    .line 281
    .line 282
    invoke-static {v5, v6, v0}, Liw1;->c(Lkp;Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 283
    .line 284
    .line 285
    move-result-object v0

    .line 286
    if-ne v0, v4, :cond_c

    .line 287
    .line 288
    move-object v9, v4

    .line 289
    goto :goto_a

    .line 290
    :cond_c
    :goto_7
    check-cast v0, Landroid/content/Intent;

    .line 291
    .line 292
    invoke-virtual {v2, v0}, Ldh1;->e(Landroid/content/Intent;)V

    .line 293
    .line 294
    .line 295
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 296
    .line 297
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object v0

    .line 301
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 302
    .line 303
    .line 304
    move-result-object v0

    .line 305
    invoke-virtual {v1, v0}, Lfp;->d(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/util/concurrent/CancellationException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 306
    .line 307
    .line 308
    goto :goto_9

    .line 309
    :catch_0
    move-exception v0

    .line 310
    goto :goto_b

    .line 311
    :goto_8
    new-instance v2, Lkotlin/Result$Failure;

    .line 312
    .line 313
    invoke-direct {v2, v0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 314
    .line 315
    .line 316
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    .line 318
    .line 319
    move-result-object v0

    .line 320
    invoke-static {v0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 321
    .line 322
    .line 323
    move-result-object v0

    .line 324
    invoke-virtual {v1, v0}, Lfp;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    .line 326
    .line 327
    :goto_9
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 328
    .line 329
    :goto_a
    return-object v9

    .line 330
    :goto_b
    throw v0

    .line 331
    :pswitch_3
    const-string v1, "CXCP"

    .line 332
    .line 333
    iget-object v2, v0, Llb;->d0:Ljava/lang/Object;

    .line 334
    .line 335
    check-cast v2, Lb4;

    .line 336
    .line 337
    iget-object v3, v2, Lb4;->a0:Ljava/lang/Object;

    .line 338
    .line 339
    check-cast v3, Ls4;

    .line 340
    .line 341
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    move-result-object v4

    .line 345
    iget v5, v0, Llb;->a0:I

    .line 346
    .line 347
    if-eqz v5, :cond_e

    .line 348
    .line 349
    if-ne v5, v8, :cond_d

    .line 350
    .line 351
    iget-object v5, v0, Llb;->b0:Ljava/lang/Object;

    .line 352
    .line 353
    check-cast v5, Lm01;

    .line 354
    .line 355
    iget-object v10, v0, Llb;->c0:Ljava/lang/Object;

    .line 356
    .line 357
    check-cast v10, Lup;

    .line 358
    .line 359
    :try_start_3
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 360
    .line 361
    .line 362
    goto/16 :goto_e

    .line 363
    .line 364
    :catchall_2
    move-exception v0

    .line 365
    goto/16 :goto_10

    .line 366
    .line 367
    :cond_d
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 368
    .line 369
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    goto/16 :goto_12

    .line 373
    .line 374
    :cond_e
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 375
    .line 376
    .line 377
    iget-object v5, v0, Llb;->c0:Ljava/lang/Object;

    .line 378
    .line 379
    check-cast v5, Lup;

    .line 380
    .line 381
    new-instance v10, Lm01;

    .line 382
    .line 383
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 384
    .line 385
    .line 386
    move-object/from16 v21, v10

    .line 387
    .line 388
    move-object v10, v5

    .line 389
    move-object/from16 v5, v21

    .line 390
    .line 391
    :cond_f
    :goto_c
    invoke-static {v10}, Lu92;->d(Lup;)Z

    .line 392
    .line 393
    .line 394
    move-result v11

    .line 395
    if-eqz v11, :cond_14

    .line 396
    .line 397
    :try_start_4
    new-instance v11, Lf51;

    .line 398
    .line 399
    iget-object v12, v0, Lap;->W:Lkp;

    .line 400
    .line 401
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 402
    .line 403
    .line 404
    invoke-direct {v11, v12}, Lf51;-><init>(Lkp;)V

    .line 405
    .line 406
    .line 407
    iget-object v12, v2, Lb4;->Z:Ljava/lang/Object;

    .line 408
    .line 409
    check-cast v12, Lga;

    .line 410
    .line 411
    invoke-virtual {v12}, Lga;->l()Lx0;

    .line 412
    .line 413
    .line 414
    move-result-object v12

    .line 415
    new-instance v13, Lt5;

    .line 416
    .line 417
    const/16 v14, 0x8

    .line 418
    .line 419
    invoke-direct {v13, v2, v9, v14}, Lt5;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 420
    .line 421
    .line 422
    invoke-virtual {v11, v12, v13}, Lf51;->f(Lx0;Lz90;)V

    .line 423
    .line 424
    .line 425
    iget-object v12, v5, Lm01;->V:Ljava/lang/Object;

    .line 426
    .line 427
    check-cast v12, Lov;

    .line 428
    .line 429
    if-eqz v12, :cond_10

    .line 430
    .line 431
    invoke-interface {v12}, Lov;->h()Lx0;

    .line 432
    .line 433
    .line 434
    move-result-object v12

    .line 435
    new-instance v13, Ldk;

    .line 436
    .line 437
    invoke-direct {v13, v5, v9, v6}, Ldk;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 438
    .line 439
    .line 440
    invoke-virtual {v11, v12, v13}, Lf51;->f(Lx0;Lz90;)V

    .line 441
    .line 442
    .line 443
    :cond_10
    iput-object v10, v0, Llb;->c0:Ljava/lang/Object;

    .line 444
    .line 445
    iput-object v5, v0, Llb;->b0:Ljava/lang/Object;

    .line 446
    .line 447
    iput v8, v0, Llb;->a0:I

    .line 448
    .line 449
    sget-object v12, Ld5;->a:Lsun/misc/Unsafe;

    .line 450
    .line 451
    sget-wide v13, Lf51;->a0:J

    .line 452
    .line 453
    invoke-virtual {v12, v11, v13, v14}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 454
    .line 455
    .line 456
    move-result-object v12

    .line 457
    instance-of v12, v12, Ld51;

    .line 458
    .line 459
    if-eqz v12, :cond_11

    .line 460
    .line 461
    invoke-virtual {v11, v0}, Lf51;->c(Lap;)Ljava/lang/Object;

    .line 462
    .line 463
    .line 464
    move-result-object v11

    .line 465
    goto :goto_d

    .line 466
    :cond_11
    invoke-virtual {v11, v0}, Lf51;->d(Lap;)Ljava/lang/Object;

    .line 467
    .line 468
    .line 469
    move-result-object v11
    :try_end_4
    .catch Ljava/util/concurrent/CancellationException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 470
    :goto_d
    if-ne v11, v4, :cond_12

    .line 471
    .line 472
    move-object v9, v4

    .line 473
    goto :goto_12

    .line 474
    :cond_12
    :goto_e
    invoke-virtual {v3}, Ls4;->isEmpty()Z

    .line 475
    .line 476
    .line 477
    move-result v11

    .line 478
    if-nez v11, :cond_f

    .line 479
    .line 480
    iget-object v11, v5, Lm01;->V:Ljava/lang/Object;

    .line 481
    .line 482
    if-eqz v11, :cond_13

    .line 483
    .line 484
    goto :goto_c

    .line 485
    :cond_13
    invoke-virtual {v3}, Ls4;->first()Ljava/lang/Object;

    .line 486
    .line 487
    .line 488
    move-result-object v11

    .line 489
    new-instance v12, Leb;

    .line 490
    .line 491
    const/16 v13, 0xc

    .line 492
    .line 493
    invoke-direct {v12, v2, v11, v9, v13}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 494
    .line 495
    .line 496
    invoke-static {v10, v9, v9, v12, v7}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 497
    .line 498
    .line 499
    move-result-object v12

    .line 500
    invoke-virtual {v12}, Lej0;->isCancelled()Z

    .line 501
    .line 502
    .line 503
    move-result v13

    .line 504
    if-eqz v13, :cond_15

    .line 505
    .line 506
    new-instance v0, Ljava/lang/StringBuilder;

    .line 507
    .line 508
    const-string v3, "Unable to process "

    .line 509
    .line 510
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 511
    .line 512
    .line 513
    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 514
    .line 515
    .line 516
    const-string v3, " due to Job cancellation"

    .line 517
    .line 518
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 519
    .line 520
    .line 521
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 522
    .line 523
    .line 524
    move-result-object v0

    .line 525
    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 526
    .line 527
    .line 528
    :cond_14
    :goto_f
    move-object v0, v9

    .line 529
    goto :goto_11

    .line 530
    :cond_15
    invoke-virtual {v3}, Ls4;->removeFirst()Ljava/lang/Object;

    .line 531
    .line 532
    .line 533
    iput-object v12, v5, Lm01;->V:Ljava/lang/Object;

    .line 534
    .line 535
    goto/16 :goto_c

    .line 536
    .line 537
    :goto_10
    const-string v3, "Encountered exception during processing"

    .line 538
    .line 539
    invoke-static {v1, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 540
    .line 541
    .line 542
    goto :goto_11

    .line 543
    :catch_1
    const-string v0, "PruningProcessingQueue: Scope cancelled"

    .line 544
    .line 545
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 546
    .line 547
    .line 548
    goto :goto_f

    .line 549
    :goto_11
    invoke-virtual {v2, v0}, Lb4;->d(Ljava/lang/Throwable;)V

    .line 550
    .line 551
    .line 552
    if-nez v0, :cond_16

    .line 553
    .line 554
    :goto_12
    return-object v9

    .line 555
    :cond_16
    throw v0

    .line 556
    :pswitch_4
    iget-object v1, v0, Llb;->d0:Ljava/lang/Object;

    .line 557
    .line 558
    check-cast v1, Lj01;

    .line 559
    .line 560
    iget-object v2, v0, Llb;->c0:Ljava/lang/Object;

    .line 561
    .line 562
    check-cast v2, Lkv0;

    .line 563
    .line 564
    const-string v3, "PipePresenceSrc"

    .line 565
    .line 566
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 567
    .line 568
    .line 569
    move-result-object v4

    .line 570
    iget v6, v0, Llb;->a0:I

    .line 571
    .line 572
    if-eqz v6, :cond_18

    .line 573
    .line 574
    if-ne v6, v8, :cond_17

    .line 575
    .line 576
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 577
    .line 578
    .line 579
    goto :goto_13

    .line 580
    :cond_17
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 581
    .line 582
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 583
    .line 584
    .line 585
    goto :goto_15

    .line 586
    :cond_18
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 587
    .line 588
    .line 589
    iget-object v6, v0, Llb;->b0:Ljava/lang/Object;

    .line 590
    .line 591
    move-object v10, v6

    .line 592
    check-cast v10, Ljava/util/List;

    .line 593
    .line 594
    const/4 v14, 0x0

    .line 595
    const/16 v15, 0x3f

    .line 596
    .line 597
    const/4 v11, 0x0

    .line 598
    const/4 v12, 0x0

    .line 599
    const/4 v13, 0x0

    .line 600
    invoke-static/range {v10 .. v15}, Lfm;->q(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ll90;I)Ljava/lang/String;

    .line 601
    .line 602
    .line 603
    move-result-object v6

    .line 604
    const-string v7, "Flow emitted new camera set: "

    .line 605
    .line 606
    invoke-virtual {v7, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 607
    .line 608
    .line 609
    move-result-object v6

    .line 610
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 611
    .line 612
    .line 613
    iget-object v6, v2, Lkv0;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 614
    .line 615
    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 616
    .line 617
    .line 618
    move-result v6

    .line 619
    if-eqz v6, :cond_1b

    .line 620
    .line 621
    iget-boolean v6, v1, Lj01;->V:Z

    .line 622
    .line 623
    if-eqz v6, :cond_1a

    .line 624
    .line 625
    const-string v6, "Handling first camera set, triggering fresh query."

    .line 626
    .line 627
    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 628
    .line 629
    .line 630
    invoke-virtual {v2}, Lkv0;->a()Lkn0;

    .line 631
    .line 632
    .line 633
    move-result-object v2

    .line 634
    iput v8, v0, Llb;->a0:I

    .line 635
    .line 636
    invoke-static {v2, v0}, Llf2;->a(Lkn0;Lze1;)Ljava/lang/Object;

    .line 637
    .line 638
    .line 639
    move-result-object v0

    .line 640
    if-ne v0, v4, :cond_19

    .line 641
    .line 642
    move-object v9, v4

    .line 643
    goto :goto_15

    .line 644
    :cond_19
    :goto_13
    iput-boolean v5, v1, Lj01;->V:Z

    .line 645
    .line 646
    goto :goto_14

    .line 647
    :cond_1a
    invoke-virtual {v2, v10, v9}, Lkv0;->c(Ljava/util/List;Ljava/lang/Throwable;)V

    .line 648
    .line 649
    .line 650
    goto :goto_14

    .line 651
    :cond_1b
    const-string v0, "Ignoring camera update because monitoring is stopped."

    .line 652
    .line 653
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 654
    .line 655
    .line 656
    move-result v0

    .line 657
    new-instance v1, Ljava/lang/Integer;

    .line 658
    .line 659
    invoke-direct {v1, v0}, Ljava/lang/Integer;-><init>(I)V

    .line 660
    .line 661
    .line 662
    :goto_14
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 663
    .line 664
    :goto_15
    return-object v9

    .line 665
    :pswitch_5
    iget-object v1, v0, Llb;->c0:Ljava/lang/Object;

    .line 666
    .line 667
    check-cast v1, Lq30;

    .line 668
    .line 669
    iget-object v10, v0, Llb;->d0:Ljava/lang/Object;

    .line 670
    .line 671
    check-cast v10, Lv61;

    .line 672
    .line 673
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 674
    .line 675
    .line 676
    move-result-object v11

    .line 677
    iget v12, v0, Llb;->a0:I

    .line 678
    .line 679
    if-eqz v12, :cond_1f

    .line 680
    .line 681
    if-eq v12, v8, :cond_1e

    .line 682
    .line 683
    if-eq v12, v6, :cond_1d

    .line 684
    .line 685
    if-eq v12, v7, :cond_1e

    .line 686
    .line 687
    if-ne v12, v4, :cond_1c

    .line 688
    .line 689
    goto :goto_16

    .line 690
    :cond_1c
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 691
    .line 692
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 693
    .line 694
    .line 695
    goto/16 :goto_1c

    .line 696
    .line 697
    :cond_1d
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 698
    .line 699
    .line 700
    goto :goto_17

    .line 701
    :cond_1e
    :goto_16
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 702
    .line 703
    .line 704
    goto/16 :goto_1b

    .line 705
    .line 706
    :cond_1f
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 707
    .line 708
    .line 709
    iget-object v12, v0, Llb;->b0:Ljava/lang/Object;

    .line 710
    .line 711
    check-cast v12, Lnb1;

    .line 712
    .line 713
    sget-object v13, Lf91;->a:Lo00;

    .line 714
    .line 715
    if-ne v12, v13, :cond_20

    .line 716
    .line 717
    iput v8, v0, Llb;->a0:I

    .line 718
    .line 719
    invoke-interface {v1, v10, v0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 720
    .line 721
    .line 722
    move-result-object v0

    .line 723
    if-ne v0, v11, :cond_25

    .line 724
    .line 725
    goto/16 :goto_1a

    .line 726
    .line 727
    :cond_20
    sget-object v13, Lf91;->b:Ls00;

    .line 728
    .line 729
    if-ne v12, v13, :cond_22

    .line 730
    .line 731
    invoke-virtual {v10}, Ld0;->f()Lid1;

    .line 732
    .line 733
    .line 734
    move-result-object v2

    .line 735
    new-instance v3, Lsh;

    .line 736
    .line 737
    invoke-direct {v3, v6, v9, v8}, Lsh;-><init>(ILkotlin/coroutines/Continuation;I)V

    .line 738
    .line 739
    .line 740
    iput v6, v0, Llb;->a0:I

    .line 741
    .line 742
    invoke-static {v2, v3, v0}, Lcd2;->a(Lq30;Lz90;Lap;)Ljava/lang/Object;

    .line 743
    .line 744
    .line 745
    move-result-object v2

    .line 746
    if-ne v2, v11, :cond_21

    .line 747
    .line 748
    goto :goto_1a

    .line 749
    :cond_21
    :goto_17
    iput v7, v0, Llb;->a0:I

    .line 750
    .line 751
    invoke-interface {v1, v10, v0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 752
    .line 753
    .line 754
    move-result-object v0

    .line 755
    if-ne v0, v11, :cond_25

    .line 756
    .line 757
    goto :goto_1a

    .line 758
    :cond_22
    invoke-virtual {v10}, Ld0;->f()Lid1;

    .line 759
    .line 760
    .line 761
    move-result-object v14

    .line 762
    new-instance v13, Lmb1;

    .line 763
    .line 764
    invoke-direct {v13, v12, v9}, Lmb1;-><init>(Lnb1;Lkotlin/coroutines/Continuation;)V

    .line 765
    .line 766
    .line 767
    sget v7, Le40;->a:I

    .line 768
    .line 769
    new-instance v12, Ltk;

    .line 770
    .line 771
    sget-object v15, Lhz;->V:Lhz;

    .line 772
    .line 773
    sget-object v17, Ly9;->SUSPEND:Ly9;

    .line 774
    .line 775
    const/16 v16, -0x2

    .line 776
    .line 777
    invoke-direct/range {v12 .. v17}, Ltk;-><init>(Laa0;Lq30;Lkp;ILy9;)V

    .line 778
    .line 779
    .line 780
    new-instance v7, Le1;

    .line 781
    .line 782
    const/4 v8, 0x5

    .line 783
    invoke-direct {v7, v6, v9, v8}, Le1;-><init>(ILkotlin/coroutines/Continuation;I)V

    .line 784
    .line 785
    .line 786
    new-instance v6, Lao;

    .line 787
    .line 788
    invoke-direct {v6, v2, v12, v7}, Lao;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 789
    .line 790
    .line 791
    invoke-static {v6}, Lbt1;->a(Lq30;)Lq30;

    .line 792
    .line 793
    .line 794
    move-result-object v2

    .line 795
    invoke-static {v2}, Lbt1;->a(Lq30;)Lq30;

    .line 796
    .line 797
    .line 798
    move-result-object v2

    .line 799
    new-instance v6, Llb;

    .line 800
    .line 801
    invoke-direct {v6, v1, v10, v9, v3}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 802
    .line 803
    .line 804
    iput v4, v0, Llb;->a0:I

    .line 805
    .line 806
    new-instance v1, Ld40;

    .line 807
    .line 808
    invoke-direct {v1, v6, v9}, Ld40;-><init>(Llb;Lkotlin/coroutines/Continuation;)V

    .line 809
    .line 810
    .line 811
    move-object/from16 v18, v15

    .line 812
    .line 813
    new-instance v15, Ltk;

    .line 814
    .line 815
    const/16 v19, -0x2

    .line 816
    .line 817
    move-object/from16 v16, v1

    .line 818
    .line 819
    move-object/from16 v20, v17

    .line 820
    .line 821
    move-object/from16 v17, v2

    .line 822
    .line 823
    invoke-direct/range {v15 .. v20}, Ltk;-><init>(Laa0;Lq30;Lkp;ILy9;)V

    .line 824
    .line 825
    .line 826
    invoke-static {v15, v5}, Lwc2;->a(Lq30;I)Lq30;

    .line 827
    .line 828
    .line 829
    move-result-object v1

    .line 830
    sget-object v2, Lct0;->V:Lct0;

    .line 831
    .line 832
    invoke-interface {v1, v2, v0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 833
    .line 834
    .line 835
    move-result-object v0

    .line 836
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 837
    .line 838
    .line 839
    move-result-object v1

    .line 840
    if-ne v0, v1, :cond_23

    .line 841
    .line 842
    goto :goto_18

    .line 843
    :cond_23
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 844
    .line 845
    :goto_18
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 846
    .line 847
    .line 848
    move-result-object v1

    .line 849
    if-ne v0, v1, :cond_24

    .line 850
    .line 851
    goto :goto_19

    .line 852
    :cond_24
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 853
    .line 854
    :goto_19
    if-ne v0, v11, :cond_25

    .line 855
    .line 856
    :goto_1a
    move-object v9, v11

    .line 857
    goto :goto_1c

    .line 858
    :cond_25
    :goto_1b
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 859
    .line 860
    :goto_1c
    return-object v9

    .line 861
    :pswitch_6
    iget-object v1, v0, Llb;->d0:Ljava/lang/Object;

    .line 862
    .line 863
    move-object v10, v1

    .line 864
    check-cast v10, Lv61;

    .line 865
    .line 866
    iget-object v1, v0, Llb;->b0:Ljava/lang/Object;

    .line 867
    .line 868
    check-cast v1, Le91;

    .line 869
    .line 870
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 871
    .line 872
    .line 873
    move-result-object v2

    .line 874
    iget v3, v0, Llb;->a0:I

    .line 875
    .line 876
    if-eqz v3, :cond_27

    .line 877
    .line 878
    if-ne v3, v8, :cond_26

    .line 879
    .line 880
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 881
    .line 882
    .line 883
    goto :goto_1d

    .line 884
    :cond_26
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 885
    .line 886
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 887
    .line 888
    .line 889
    goto :goto_1e

    .line 890
    :cond_27
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 891
    .line 892
    .line 893
    sget-object v3, Li40;->a:[I

    .line 894
    .line 895
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    .line 896
    .line 897
    .line 898
    move-result v1

    .line 899
    aget v1, v3, v1

    .line 900
    .line 901
    if-eq v1, v8, :cond_29

    .line 902
    .line 903
    if-eq v1, v6, :cond_2a

    .line 904
    .line 905
    if-ne v1, v7, :cond_28

    .line 906
    .line 907
    monitor-enter v10

    .line 908
    :try_start_5
    invoke-virtual {v10}, Lv61;->p()J

    .line 909
    .line 910
    .line 911
    move-result-wide v0

    .line 912
    iget v2, v10, Lv61;->f0:I

    .line 913
    .line 914
    int-to-long v2, v2

    .line 915
    add-long v11, v0, v2

    .line 916
    .line 917
    iget-wide v13, v10, Lv61;->e0:J

    .line 918
    .line 919
    invoke-virtual {v10}, Lv61;->p()J

    .line 920
    .line 921
    .line 922
    move-result-wide v0

    .line 923
    iget v2, v10, Lv61;->f0:I

    .line 924
    .line 925
    int-to-long v2, v2

    .line 926
    add-long v15, v0, v2

    .line 927
    .line 928
    invoke-virtual {v10}, Lv61;->p()J

    .line 929
    .line 930
    .line 931
    move-result-wide v0

    .line 932
    iget v2, v10, Lv61;->f0:I

    .line 933
    .line 934
    int-to-long v2, v2

    .line 935
    add-long/2addr v0, v2

    .line 936
    iget v2, v10, Lv61;->g0:I

    .line 937
    .line 938
    int-to-long v2, v2

    .line 939
    add-long v17, v0, v2

    .line 940
    .line 941
    invoke-virtual/range {v10 .. v18}, Lv61;->v(JJJJ)V

    .line 942
    .line 943
    .line 944
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 945
    .line 946
    monitor-exit v10

    .line 947
    goto :goto_1d

    .line 948
    :catchall_3
    move-exception v0

    .line 949
    monitor-exit v10

    .line 950
    throw v0

    .line 951
    :cond_28
    invoke-static {}, Lb5;->m()V

    .line 952
    .line 953
    .line 954
    goto :goto_1e

    .line 955
    :cond_29
    iget-object v1, v0, Llb;->c0:Ljava/lang/Object;

    .line 956
    .line 957
    check-cast v1, Lq30;

    .line 958
    .line 959
    iput-object v9, v0, Llb;->b0:Ljava/lang/Object;

    .line 960
    .line 961
    iput v8, v0, Llb;->a0:I

    .line 962
    .line 963
    invoke-interface {v1, v10, v0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 964
    .line 965
    .line 966
    move-result-object v0

    .line 967
    if-ne v0, v2, :cond_2a

    .line 968
    .line 969
    move-object v9, v2

    .line 970
    goto :goto_1e

    .line 971
    :cond_2a
    :goto_1d
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 972
    .line 973
    :goto_1e
    return-object v9

    .line 974
    :pswitch_7
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 975
    .line 976
    .line 977
    move-result-object v1

    .line 978
    iget v2, v0, Llb;->a0:I

    .line 979
    .line 980
    if-eqz v2, :cond_2c

    .line 981
    .line 982
    if-ne v2, v8, :cond_2b

    .line 983
    .line 984
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 985
    .line 986
    .line 987
    move-object/from16 v0, p1

    .line 988
    .line 989
    goto :goto_1f

    .line 990
    :cond_2b
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 991
    .line 992
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 993
    .line 994
    .line 995
    move-object v0, v9

    .line 996
    goto :goto_1f

    .line 997
    :cond_2c
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 998
    .line 999
    .line 1000
    iget-object v2, v0, Llb;->b0:Ljava/lang/Object;

    .line 1001
    .line 1002
    check-cast v2, Lxv;

    .line 1003
    .line 1004
    invoke-virtual {v2}, Lxv;->m()Ltj1;

    .line 1005
    .line 1006
    .line 1007
    move-result-object v2

    .line 1008
    iget-object v3, v0, Llb;->c0:Ljava/lang/Object;

    .line 1009
    .line 1010
    check-cast v3, Lzc;

    .line 1011
    .line 1012
    iget-object v4, v0, Llb;->d0:Ljava/lang/Object;

    .line 1013
    .line 1014
    check-cast v4, Ljava/util/Map;

    .line 1015
    .line 1016
    invoke-virtual {v2, v3, v4}, Ltj1;->j(Lzc;Ljava/util/Map;)Lov;

    .line 1017
    .line 1018
    .line 1019
    move-result-object v2

    .line 1020
    iput v8, v0, Llb;->a0:I

    .line 1021
    .line 1022
    check-cast v2, Lzm;

    .line 1023
    .line 1024
    invoke-virtual {v2, v0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1025
    .line 1026
    .line 1027
    move-result-object v0

    .line 1028
    if-ne v0, v1, :cond_2d

    .line 1029
    .line 1030
    move-object v0, v1

    .line 1031
    :cond_2d
    :goto_1f
    return-object v0

    .line 1032
    :pswitch_8
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v1

    .line 1036
    iget v2, v0, Llb;->a0:I

    .line 1037
    .line 1038
    if-eqz v2, :cond_2f

    .line 1039
    .line 1040
    if-ne v2, v8, :cond_2e

    .line 1041
    .line 1042
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1043
    .line 1044
    .line 1045
    move-object/from16 v0, p1

    .line 1046
    .line 1047
    goto :goto_20

    .line 1048
    :cond_2e
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1049
    .line 1050
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1051
    .line 1052
    .line 1053
    move-object v0, v9

    .line 1054
    goto :goto_20

    .line 1055
    :cond_2f
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1056
    .line 1057
    .line 1058
    iget-object v2, v0, Llb;->b0:Ljava/lang/Object;

    .line 1059
    .line 1060
    check-cast v2, Lxv;

    .line 1061
    .line 1062
    invoke-virtual {v2}, Lxv;->m()Ltj1;

    .line 1063
    .line 1064
    .line 1065
    move-result-object v2

    .line 1066
    iget-object v3, v0, Llb;->c0:Ljava/lang/Object;

    .line 1067
    .line 1068
    check-cast v3, Ljava/util/List;

    .line 1069
    .line 1070
    iget-object v4, v0, Llb;->d0:Ljava/lang/Object;

    .line 1071
    .line 1072
    check-cast v4, Ljj1;

    .line 1073
    .line 1074
    invoke-virtual {v2, v3, v4}, Ltj1;->l(Ljava/util/List;Ljj1;)Lov;

    .line 1075
    .line 1076
    .line 1077
    move-result-object v2

    .line 1078
    iput v8, v0, Llb;->a0:I

    .line 1079
    .line 1080
    check-cast v2, Lzm;

    .line 1081
    .line 1082
    invoke-virtual {v2, v0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1083
    .line 1084
    .line 1085
    move-result-object v0

    .line 1086
    if-ne v0, v1, :cond_30

    .line 1087
    .line 1088
    move-object v0, v1

    .line 1089
    :cond_30
    :goto_20
    return-object v0

    .line 1090
    :pswitch_9
    iget-object v1, v0, Llb;->c0:Ljava/lang/Object;

    .line 1091
    .line 1092
    check-cast v1, Lru;

    .line 1093
    .line 1094
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1095
    .line 1096
    .line 1097
    move-result-object v2

    .line 1098
    iget v3, v0, Llb;->a0:I

    .line 1099
    .line 1100
    if-eqz v3, :cond_32

    .line 1101
    .line 1102
    if-ne v3, v8, :cond_31

    .line 1103
    .line 1104
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1105
    .line 1106
    .line 1107
    move-object/from16 v9, p1

    .line 1108
    .line 1109
    goto/16 :goto_21

    .line 1110
    .line 1111
    :cond_31
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1112
    .line 1113
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1114
    .line 1115
    .line 1116
    goto/16 :goto_21

    .line 1117
    .line 1118
    :cond_32
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1119
    .line 1120
    .line 1121
    iget-object v3, v0, Llb;->b0:Ljava/lang/Object;

    .line 1122
    .line 1123
    check-cast v3, Lup;

    .line 1124
    .line 1125
    new-instance v4, Lzm;

    .line 1126
    .line 1127
    invoke-direct {v4}, Lzm;-><init>()V

    .line 1128
    .line 1129
    .line 1130
    iget-object v5, v1, Lru;->b0:Lmr1;

    .line 1131
    .line 1132
    invoke-virtual {v5}, Lmr1;->D()Lqb1;

    .line 1133
    .line 1134
    .line 1135
    move-result-object v5

    .line 1136
    instance-of v6, v5, Lst;

    .line 1137
    .line 1138
    if-eqz v6, :cond_33

    .line 1139
    .line 1140
    new-instance v6, Lxs0;

    .line 1141
    .line 1142
    check-cast v5, Lst;

    .line 1143
    .line 1144
    iget v5, v5, Lqb1;->a:I

    .line 1145
    .line 1146
    invoke-direct {v6, v5}, Lqb1;-><init>(I)V

    .line 1147
    .line 1148
    .line 1149
    move-object v5, v6

    .line 1150
    :cond_33
    new-instance v6, Lnp0;

    .line 1151
    .line 1152
    iget-object v10, v0, Llb;->d0:Ljava/lang/Object;

    .line 1153
    .line 1154
    check-cast v10, Lz90;

    .line 1155
    .line 1156
    invoke-interface {v3}, Lup;->e()Lkp;

    .line 1157
    .line 1158
    .line 1159
    move-result-object v3

    .line 1160
    invoke-direct {v6, v10, v4, v5, v3}, Lnp0;-><init>(Lz90;Lzm;Lqb1;Lkp;)V

    .line 1161
    .line 1162
    .line 1163
    iget-object v1, v1, Lru;->f0:Lx0;

    .line 1164
    .line 1165
    iget-object v3, v1, Lx0;->Y:Ljava/lang/Object;

    .line 1166
    .line 1167
    check-cast v3, Lga;

    .line 1168
    .line 1169
    invoke-interface {v3, v6}, Lm51;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1170
    .line 1171
    .line 1172
    move-result-object v3

    .line 1173
    instance-of v5, v3, Luk;

    .line 1174
    .line 1175
    if-eqz v5, :cond_35

    .line 1176
    .line 1177
    check-cast v3, Luk;

    .line 1178
    .line 1179
    iget-object v0, v3, Luk;->a:Ljava/lang/Throwable;

    .line 1180
    .line 1181
    if-nez v0, :cond_34

    .line 1182
    .line 1183
    new-instance v0, Lwl;

    .line 1184
    .line 1185
    const-string v1, "Channel was closed normally"

    .line 1186
    .line 1187
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 1188
    .line 1189
    .line 1190
    :cond_34
    throw v0

    .line 1191
    :cond_35
    instance-of v3, v3, Lvk;

    .line 1192
    .line 1193
    if-nez v3, :cond_38

    .line 1194
    .line 1195
    iget-object v3, v1, Lx0;->Z:Ljava/lang/Object;

    .line 1196
    .line 1197
    check-cast v3, Ld50;

    .line 1198
    .line 1199
    iget-object v3, v3, Ld50;->W:Ljava/lang/Object;

    .line 1200
    .line 1201
    check-cast v3, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1202
    .line 1203
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    .line 1204
    .line 1205
    .line 1206
    move-result v3

    .line 1207
    if-nez v3, :cond_36

    .line 1208
    .line 1209
    iget-object v3, v1, Lx0;->W:Ljava/lang/Object;

    .line 1210
    .line 1211
    check-cast v3, Lup;

    .line 1212
    .line 1213
    new-instance v5, Leb;

    .line 1214
    .line 1215
    const/16 v6, 0xd

    .line 1216
    .line 1217
    invoke-direct {v5, v1, v9, v6}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 1218
    .line 1219
    .line 1220
    invoke-static {v3, v9, v9, v5, v7}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 1221
    .line 1222
    .line 1223
    :cond_36
    iput v8, v0, Llb;->a0:I

    .line 1224
    .line 1225
    invoke-virtual {v4, v0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1226
    .line 1227
    .line 1228
    move-result-object v0

    .line 1229
    if-ne v0, v2, :cond_37

    .line 1230
    .line 1231
    move-object v9, v2

    .line 1232
    goto :goto_21

    .line 1233
    :cond_37
    move-object v9, v0

    .line 1234
    goto :goto_21

    .line 1235
    :cond_38
    const-string v0, "Check failed."

    .line 1236
    .line 1237
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1238
    .line 1239
    .line 1240
    :goto_21
    return-object v9

    .line 1241
    :pswitch_a
    const-string v1, "This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542"

    .line 1242
    .line 1243
    iget-object v10, v0, Llb;->d0:Ljava/lang/Object;

    .line 1244
    .line 1245
    check-cast v10, Lru;

    .line 1246
    .line 1247
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1248
    .line 1249
    .line 1250
    move-result-object v11

    .line 1251
    iget v12, v0, Llb;->a0:I

    .line 1252
    .line 1253
    if-eqz v12, :cond_3c

    .line 1254
    .line 1255
    if-eq v12, v8, :cond_3b

    .line 1256
    .line 1257
    if-eq v12, v6, :cond_3a

    .line 1258
    .line 1259
    if-ne v12, v7, :cond_39

    .line 1260
    .line 1261
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1262
    .line 1263
    .line 1264
    goto/16 :goto_26

    .line 1265
    .line 1266
    :cond_39
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1267
    .line 1268
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1269
    .line 1270
    .line 1271
    goto/16 :goto_27

    .line 1272
    .line 1273
    :cond_3a
    iget-object v1, v0, Llb;->b0:Ljava/lang/Object;

    .line 1274
    .line 1275
    check-cast v1, Lst;

    .line 1276
    .line 1277
    iget-object v8, v0, Llb;->c0:Ljava/lang/Object;

    .line 1278
    .line 1279
    check-cast v8, Lr30;

    .line 1280
    .line 1281
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1282
    .line 1283
    .line 1284
    goto :goto_23

    .line 1285
    :cond_3b
    iget-object v8, v0, Llb;->c0:Ljava/lang/Object;

    .line 1286
    .line 1287
    check-cast v8, Lr30;

    .line 1288
    .line 1289
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1290
    .line 1291
    .line 1292
    move-object v12, v8

    .line 1293
    move-object/from16 v8, p1

    .line 1294
    .line 1295
    goto :goto_22

    .line 1296
    :cond_3c
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1297
    .line 1298
    .line 1299
    iget-object v12, v0, Llb;->c0:Ljava/lang/Object;

    .line 1300
    .line 1301
    check-cast v12, Lr30;

    .line 1302
    .line 1303
    iput-object v12, v0, Llb;->c0:Ljava/lang/Object;

    .line 1304
    .line 1305
    iput v8, v0, Llb;->a0:I

    .line 1306
    .line 1307
    iget-object v8, v10, Lru;->W:Lup;

    .line 1308
    .line 1309
    invoke-interface {v8}, Lup;->e()Lkp;

    .line 1310
    .line 1311
    .line 1312
    move-result-object v8

    .line 1313
    new-instance v13, Lcu;

    .line 1314
    .line 1315
    invoke-direct {v13, v10, v9, v6}, Lcu;-><init>(Lru;Lkotlin/coroutines/Continuation;I)V

    .line 1316
    .line 1317
    .line 1318
    invoke-static {v8, v13, v0}, Liw1;->c(Lkp;Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1319
    .line 1320
    .line 1321
    move-result-object v8

    .line 1322
    if-ne v8, v11, :cond_3d

    .line 1323
    .line 1324
    goto :goto_25

    .line 1325
    :cond_3d
    :goto_22
    check-cast v8, Lqb1;

    .line 1326
    .line 1327
    instance-of v13, v8, Lst;

    .line 1328
    .line 1329
    if-eqz v13, :cond_42

    .line 1330
    .line 1331
    move-object v1, v8

    .line 1332
    check-cast v1, Lst;

    .line 1333
    .line 1334
    iget-object v13, v1, Lst;->b:Ljava/lang/Object;

    .line 1335
    .line 1336
    iput-object v12, v0, Llb;->c0:Ljava/lang/Object;

    .line 1337
    .line 1338
    iput-object v1, v0, Llb;->b0:Ljava/lang/Object;

    .line 1339
    .line 1340
    iput v6, v0, Llb;->a0:I

    .line 1341
    .line 1342
    invoke-interface {v12, v13, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1343
    .line 1344
    .line 1345
    move-result-object v1

    .line 1346
    if-ne v1, v11, :cond_3e

    .line 1347
    .line 1348
    goto :goto_25

    .line 1349
    :cond_3e
    move-object v1, v8

    .line 1350
    move-object v8, v12

    .line 1351
    :goto_23
    iget-object v12, v10, Lru;->b0:Lmr1;

    .line 1352
    .line 1353
    iget-object v12, v12, Lmr1;->W:Ljava/lang/Object;

    .line 1354
    .line 1355
    check-cast v12, Ltb1;

    .line 1356
    .line 1357
    new-instance v13, Lcu;

    .line 1358
    .line 1359
    invoke-direct {v13, v10, v9, v5}, Lcu;-><init>(Lru;Lkotlin/coroutines/Continuation;I)V

    .line 1360
    .line 1361
    .line 1362
    new-instance v5, Lao;

    .line 1363
    .line 1364
    const/16 v14, 0x14

    .line 1365
    .line 1366
    invoke-direct {v5, v14, v13, v12}, Lao;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1367
    .line 1368
    .line 1369
    new-instance v12, Le1;

    .line 1370
    .line 1371
    invoke-direct {v12, v6, v9, v7}, Le1;-><init>(ILkotlin/coroutines/Continuation;I)V

    .line 1372
    .line 1373
    .line 1374
    new-instance v6, Lao;

    .line 1375
    .line 1376
    const/16 v13, 0x17

    .line 1377
    .line 1378
    invoke-direct {v6, v13, v5, v12}, Lao;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1379
    .line 1380
    .line 1381
    new-instance v5, Lt5;

    .line 1382
    .line 1383
    invoke-direct {v5, v1, v9, v4}, Lt5;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 1384
    .line 1385
    .line 1386
    new-instance v1, Lao;

    .line 1387
    .line 1388
    invoke-direct {v1, v2, v6, v5}, Lao;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1389
    .line 1390
    .line 1391
    new-instance v2, Lyc0;

    .line 1392
    .line 1393
    invoke-direct {v2, v3, v1}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 1394
    .line 1395
    .line 1396
    new-instance v1, Ldu;

    .line 1397
    .line 1398
    invoke-direct {v1, v10, v9}, Ldu;-><init>(Lru;Lkotlin/coroutines/Continuation;)V

    .line 1399
    .line 1400
    .line 1401
    new-instance v3, Lao;

    .line 1402
    .line 1403
    const/16 v4, 0x13

    .line 1404
    .line 1405
    invoke-direct {v3, v4, v2, v1}, Lao;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1406
    .line 1407
    .line 1408
    iput-object v9, v0, Llb;->c0:Ljava/lang/Object;

    .line 1409
    .line 1410
    iput-object v9, v0, Llb;->b0:Ljava/lang/Object;

    .line 1411
    .line 1412
    iput v7, v0, Llb;->a0:I

    .line 1413
    .line 1414
    instance-of v1, v8, Lpg1;

    .line 1415
    .line 1416
    if-nez v1, :cond_41

    .line 1417
    .line 1418
    invoke-virtual {v3, v8, v0}, Lao;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1419
    .line 1420
    .line 1421
    move-result-object v0

    .line 1422
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1423
    .line 1424
    .line 1425
    move-result-object v1

    .line 1426
    if-ne v0, v1, :cond_3f

    .line 1427
    .line 1428
    goto :goto_24

    .line 1429
    :cond_3f
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1430
    .line 1431
    :goto_24
    if-ne v0, v11, :cond_40

    .line 1432
    .line 1433
    :goto_25
    move-object v9, v11

    .line 1434
    goto :goto_27

    .line 1435
    :cond_40
    :goto_26
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1436
    .line 1437
    goto :goto_27

    .line 1438
    :cond_41
    check-cast v8, Lpg1;

    .line 1439
    .line 1440
    iget-object v0, v8, Lpg1;->V:Ljava/lang/Throwable;

    .line 1441
    .line 1442
    throw v0

    .line 1443
    :cond_42
    instance-of v0, v8, Ldi1;

    .line 1444
    .line 1445
    if-nez v0, :cond_46

    .line 1446
    .line 1447
    instance-of v0, v8, Lc01;

    .line 1448
    .line 1449
    if-nez v0, :cond_45

    .line 1450
    .line 1451
    instance-of v0, v8, Ll30;

    .line 1452
    .line 1453
    if-eqz v0, :cond_43

    .line 1454
    .line 1455
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1456
    .line 1457
    goto :goto_27

    .line 1458
    :cond_43
    instance-of v0, v8, Lxs0;

    .line 1459
    .line 1460
    if-eqz v0, :cond_44

    .line 1461
    .line 1462
    invoke-static {v1}, Lb5;->g(Ljava/lang/String;)V

    .line 1463
    .line 1464
    .line 1465
    goto :goto_27

    .line 1466
    :cond_44
    invoke-static {}, Lb5;->m()V

    .line 1467
    .line 1468
    .line 1469
    goto :goto_27

    .line 1470
    :cond_45
    check-cast v8, Lc01;

    .line 1471
    .line 1472
    iget-object v0, v8, Lc01;->b:Ljava/lang/Throwable;

    .line 1473
    .line 1474
    throw v0

    .line 1475
    :cond_46
    invoke-static {v1}, Lb5;->g(Ljava/lang/String;)V

    .line 1476
    .line 1477
    .line 1478
    :goto_27
    return-object v9

    .line 1479
    :pswitch_b
    iget-object v1, v0, Llb;->b0:Ljava/lang/Object;

    .line 1480
    .line 1481
    check-cast v1, Lup;

    .line 1482
    .line 1483
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1484
    .line 1485
    .line 1486
    move-result-object v1

    .line 1487
    iget v2, v0, Llb;->a0:I

    .line 1488
    .line 1489
    if-eqz v2, :cond_48

    .line 1490
    .line 1491
    if-ne v2, v8, :cond_47

    .line 1492
    .line 1493
    :try_start_6
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .line 1494
    .line 1495
    .line 1496
    goto :goto_28

    .line 1497
    :cond_47
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1498
    .line 1499
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1500
    .line 1501
    .line 1502
    goto :goto_2b

    .line 1503
    :cond_48
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1504
    .line 1505
    .line 1506
    iget-object v2, v0, Llb;->c0:Ljava/lang/Object;

    .line 1507
    .line 1508
    check-cast v2, Lm51;

    .line 1509
    .line 1510
    iget-object v3, v0, Llb;->d0:Ljava/lang/Object;

    .line 1511
    .line 1512
    :try_start_7
    iput-object v9, v0, Llb;->b0:Ljava/lang/Object;

    .line 1513
    .line 1514
    iput v8, v0, Llb;->a0:I

    .line 1515
    .line 1516
    invoke-interface {v2, v3, v0}, Lm51;->m(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1517
    .line 1518
    .line 1519
    move-result-object v0

    .line 1520
    if-ne v0, v1, :cond_49

    .line 1521
    .line 1522
    move-object v9, v1

    .line 1523
    goto :goto_2b

    .line 1524
    :cond_49
    :goto_28
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1525
    .line 1526
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1527
    .line 1528
    .line 1529
    move-result-object v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 1530
    goto :goto_29

    .line 1531
    :catchall_4
    move-exception v0

    .line 1532
    new-instance v1, Lkotlin/Result$Failure;

    .line 1533
    .line 1534
    invoke-direct {v1, v0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 1535
    .line 1536
    .line 1537
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1538
    .line 1539
    .line 1540
    move-result-object v0

    .line 1541
    :goto_29
    invoke-static {v0}, Lkotlin/Result;->isSuccess-impl(Ljava/lang/Object;)Z

    .line 1542
    .line 1543
    .line 1544
    move-result v1

    .line 1545
    if-eqz v1, :cond_4a

    .line 1546
    .line 1547
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1548
    .line 1549
    goto :goto_2a

    .line 1550
    :cond_4a
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 1551
    .line 1552
    .line 1553
    move-result-object v0

    .line 1554
    new-instance v1, Luk;

    .line 1555
    .line 1556
    invoke-direct {v1, v0}, Luk;-><init>(Ljava/lang/Throwable;)V

    .line 1557
    .line 1558
    .line 1559
    move-object v0, v1

    .line 1560
    :goto_2a
    new-instance v9, Lwk;

    .line 1561
    .line 1562
    invoke-direct {v9, v0}, Lwk;-><init>(Ljava/lang/Object;)V

    .line 1563
    .line 1564
    .line 1565
    :goto_2b
    return-object v9

    .line 1566
    :pswitch_c
    iget-object v1, v0, Llb;->b0:Ljava/lang/Object;

    .line 1567
    .line 1568
    check-cast v1, Lup;

    .line 1569
    .line 1570
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1571
    .line 1572
    .line 1573
    move-result-object v2

    .line 1574
    iget v3, v0, Llb;->a0:I

    .line 1575
    .line 1576
    if-eqz v3, :cond_4c

    .line 1577
    .line 1578
    if-ne v3, v8, :cond_4b

    .line 1579
    .line 1580
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1581
    .line 1582
    .line 1583
    goto :goto_2d

    .line 1584
    :cond_4b
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1585
    .line 1586
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1587
    .line 1588
    .line 1589
    goto :goto_2e

    .line 1590
    :cond_4c
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1591
    .line 1592
    .line 1593
    iget-object v3, v0, Llb;->c0:Ljava/lang/Object;

    .line 1594
    .line 1595
    check-cast v3, Lr30;

    .line 1596
    .line 1597
    iget-object v5, v0, Llb;->d0:Ljava/lang/Object;

    .line 1598
    .line 1599
    check-cast v5, Lmk;

    .line 1600
    .line 1601
    iget-object v6, v5, Lmk;->V:Lkp;

    .line 1602
    .line 1603
    iget v7, v5, Lmk;->W:I

    .line 1604
    .line 1605
    const/4 v10, -0x3

    .line 1606
    if-ne v7, v10, :cond_4d

    .line 1607
    .line 1608
    const/4 v7, -0x2

    .line 1609
    :cond_4d
    iget-object v10, v5, Lmk;->X:Ly9;

    .line 1610
    .line 1611
    sget-object v11, Lxp;->ATOMIC:Lxp;

    .line 1612
    .line 1613
    new-instance v12, Leb;

    .line 1614
    .line 1615
    invoke-direct {v12, v5, v9, v4}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 1616
    .line 1617
    .line 1618
    invoke-static {v7, v10, v9, v4}, Lky1;->a(ILy9;Ll90;I)Lga;

    .line 1619
    .line 1620
    .line 1621
    move-result-object v4

    .line 1622
    invoke-static {v1, v6}, Lm92;->b(Lup;Lkp;)Lkp;

    .line 1623
    .line 1624
    .line 1625
    move-result-object v1

    .line 1626
    new-instance v5, Lzx0;

    .line 1627
    .line 1628
    invoke-direct {v5, v1, v4}, Lzx0;-><init>(Lkp;Lga;)V

    .line 1629
    .line 1630
    .line 1631
    invoke-virtual {v5, v11, v5, v12}, Lj;->h0(Lxp;Lj;Lz90;)V

    .line 1632
    .line 1633
    .line 1634
    iput-object v9, v0, Llb;->b0:Ljava/lang/Object;

    .line 1635
    .line 1636
    iput v8, v0, Llb;->a0:I

    .line 1637
    .line 1638
    invoke-static {v3, v5, v8, v0}, Luc2;->a(Lr30;Lzx0;ZLap;)Ljava/lang/Object;

    .line 1639
    .line 1640
    .line 1641
    move-result-object v0

    .line 1642
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1643
    .line 1644
    .line 1645
    move-result-object v1

    .line 1646
    if-ne v0, v1, :cond_4e

    .line 1647
    .line 1648
    goto :goto_2c

    .line 1649
    :cond_4e
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1650
    .line 1651
    :goto_2c
    if-ne v0, v2, :cond_4f

    .line 1652
    .line 1653
    move-object v9, v2

    .line 1654
    goto :goto_2e

    .line 1655
    :cond_4f
    :goto_2d
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1656
    .line 1657
    :goto_2e
    return-object v9

    .line 1658
    :pswitch_d
    iget-object v1, v0, Llb;->d0:Ljava/lang/Object;

    .line 1659
    .line 1660
    check-cast v1, Lo2;

    .line 1661
    .line 1662
    iget-object v2, v0, Llb;->c0:Ljava/lang/Object;

    .line 1663
    .line 1664
    check-cast v2, Ljava/lang/String;

    .line 1665
    .line 1666
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1667
    .line 1668
    .line 1669
    move-result-object v3

    .line 1670
    iget v4, v0, Llb;->a0:I

    .line 1671
    .line 1672
    if-eqz v4, :cond_51

    .line 1673
    .line 1674
    if-ne v4, v8, :cond_50

    .line 1675
    .line 1676
    :try_start_8
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .line 1677
    .line 1678
    .line 1679
    goto :goto_31

    .line 1680
    :catch_2
    move-exception v0

    .line 1681
    goto :goto_2f

    .line 1682
    :cond_50
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1683
    .line 1684
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1685
    .line 1686
    .line 1687
    goto :goto_31

    .line 1688
    :cond_51
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1689
    .line 1690
    .line 1691
    :try_start_9
    iget-object v4, v0, Llb;->b0:Ljava/lang/Object;

    .line 1692
    .line 1693
    check-cast v4, Luh;

    .line 1694
    .line 1695
    iget-object v4, v4, Luh;->V:Ljava/lang/Object;

    .line 1696
    .line 1697
    check-cast v4, Lao;

    .line 1698
    .line 1699
    iput v8, v0, Llb;->a0:I

    .line 1700
    .line 1701
    invoke-virtual {v4, v2, v1}, Lao;->P(Ljava/lang/String;Landroid/hardware/camera2/CameraDevice$StateCallback;)Lkotlin/Unit;

    .line 1702
    .line 1703
    .line 1704
    move-result-object v0
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_2

    .line 1705
    if-ne v0, v3, :cond_53

    .line 1706
    .line 1707
    move-object v9, v3

    .line 1708
    goto :goto_31

    .line 1709
    :goto_2f
    const-string v3, "CXCP"

    .line 1710
    .line 1711
    new-instance v4, Ljava/lang/StringBuilder;

    .line 1712
    .line 1713
    const-string v5, "Failed to open "

    .line 1714
    .line 1715
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1716
    .line 1717
    .line 1718
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 1719
    .line 1720
    .line 1721
    move-result-object v2

    .line 1722
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1723
    .line 1724
    .line 1725
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1726
    .line 1727
    .line 1728
    move-result-object v2

    .line 1729
    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1730
    .line 1731
    .line 1732
    invoke-static {v0}, Lhx1;->a(Ljava/lang/Exception;)I

    .line 1733
    .line 1734
    .line 1735
    move-result v2

    .line 1736
    if-nez v2, :cond_52

    .line 1737
    .line 1738
    goto :goto_30

    .line 1739
    :cond_52
    new-instance v3, Ln2;

    .line 1740
    .line 1741
    sget-object v4, Lul;->CAMERA2_EXCEPTION:Lul;

    .line 1742
    .line 1743
    new-instance v5, Lte;

    .line 1744
    .line 1745
    invoke-direct {v5, v2}, Lte;-><init>(I)V

    .line 1746
    .line 1747
    .line 1748
    invoke-direct {v3, v4, v5, v0, v6}, Ln2;-><init>(Lul;Lte;Ljava/lang/Exception;I)V

    .line 1749
    .line 1750
    .line 1751
    invoke-virtual {v1, v9, v3}, Lo2;->b(Landroid/hardware/camera2/CameraDevice;Ln2;)V

    .line 1752
    .line 1753
    .line 1754
    :goto_30
    invoke-static {v0}, Lhx1;->a(Ljava/lang/Exception;)I

    .line 1755
    .line 1756
    .line 1757
    :cond_53
    :goto_31
    return-object v9

    .line 1758
    :pswitch_e
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1759
    .line 1760
    .line 1761
    move-result-object v1

    .line 1762
    iget v2, v0, Llb;->a0:I

    .line 1763
    .line 1764
    if-eqz v2, :cond_55

    .line 1765
    .line 1766
    if-ne v2, v8, :cond_54

    .line 1767
    .line 1768
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1769
    .line 1770
    .line 1771
    goto :goto_32

    .line 1772
    :cond_54
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1773
    .line 1774
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1775
    .line 1776
    .line 1777
    goto :goto_33

    .line 1778
    :cond_55
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1779
    .line 1780
    .line 1781
    iget-object v2, v0, Llb;->b0:Ljava/lang/Object;

    .line 1782
    .line 1783
    check-cast v2, Lx0;

    .line 1784
    .line 1785
    iget-object v2, v2, Lx0;->Z:Ljava/lang/Object;

    .line 1786
    .line 1787
    check-cast v2, Lcb;

    .line 1788
    .line 1789
    new-instance v3, Lob;

    .line 1790
    .line 1791
    iget-object v4, v0, Llb;->c0:Ljava/lang/Object;

    .line 1792
    .line 1793
    check-cast v4, Ljava/lang/String;

    .line 1794
    .line 1795
    iget-object v6, v0, Llb;->d0:Ljava/lang/Object;

    .line 1796
    .line 1797
    check-cast v6, Lrb;

    .line 1798
    .line 1799
    invoke-direct {v3, v5, v4, v6}, Lob;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1800
    .line 1801
    .line 1802
    iput v8, v0, Llb;->a0:I

    .line 1803
    .line 1804
    invoke-virtual {v2, v3, v0}, Lmk;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1805
    .line 1806
    .line 1807
    move-result-object v0

    .line 1808
    if-ne v0, v1, :cond_56

    .line 1809
    .line 1810
    move-object v9, v1

    .line 1811
    goto :goto_33

    .line 1812
    :cond_56
    :goto_32
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1813
    .line 1814
    :goto_33
    return-object v9

    .line 1815
    :pswitch_f
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1816
    .line 1817
    .line 1818
    move-result-object v1

    .line 1819
    iget v2, v0, Llb;->a0:I

    .line 1820
    .line 1821
    if-eqz v2, :cond_59

    .line 1822
    .line 1823
    if-eq v2, v8, :cond_58

    .line 1824
    .line 1825
    if-ne v2, v6, :cond_57

    .line 1826
    .line 1827
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1828
    .line 1829
    .line 1830
    goto/16 :goto_37

    .line 1831
    .line 1832
    :cond_57
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1833
    .line 1834
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1835
    .line 1836
    .line 1837
    goto/16 :goto_38

    .line 1838
    .line 1839
    :cond_58
    iget-object v2, v0, Llb;->c0:Ljava/lang/Object;

    .line 1840
    .line 1841
    check-cast v2, Lzb;

    .line 1842
    .line 1843
    iget-object v3, v0, Llb;->b0:Ljava/lang/Object;

    .line 1844
    .line 1845
    check-cast v3, Ljava/util/Iterator;

    .line 1846
    .line 1847
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1848
    .line 1849
    .line 1850
    move-object/from16 v4, p1

    .line 1851
    .line 1852
    goto :goto_35

    .line 1853
    :cond_59
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1854
    .line 1855
    .line 1856
    iget-object v2, v0, Llb;->d0:Ljava/lang/Object;

    .line 1857
    .line 1858
    check-cast v2, Lmb;

    .line 1859
    .line 1860
    iget-object v3, v2, Lmb;->f:Ljava/lang/Object;

    .line 1861
    .line 1862
    monitor-enter v3

    .line 1863
    :try_start_a
    iget-object v2, v2, Lmb;->g:Ljava/util/LinkedHashSet;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 1864
    .line 1865
    monitor-exit v3

    .line 1866
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1867
    .line 1868
    .line 1869
    move-result-object v2

    .line 1870
    move-object v3, v2

    .line 1871
    :cond_5a
    :goto_34
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 1872
    .line 1873
    .line 1874
    move-result v2

    .line 1875
    if-eqz v2, :cond_5c

    .line 1876
    .line 1877
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1878
    .line 1879
    .line 1880
    move-result-object v2

    .line 1881
    check-cast v2, Lzb;

    .line 1882
    .line 1883
    const-string v4, "CXCP"

    .line 1884
    .line 1885
    new-instance v5, Ljava/lang/StringBuilder;

    .line 1886
    .line 1887
    const-string v7, "Camera2Backend#shutdownAsync: Awaiting closure from "

    .line 1888
    .line 1889
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1890
    .line 1891
    .line 1892
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1893
    .line 1894
    .line 1895
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1896
    .line 1897
    .line 1898
    move-result-object v5

    .line 1899
    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1900
    .line 1901
    .line 1902
    iput-object v3, v0, Llb;->b0:Ljava/lang/Object;

    .line 1903
    .line 1904
    iput-object v2, v0, Llb;->c0:Ljava/lang/Object;

    .line 1905
    .line 1906
    iput v8, v0, Llb;->a0:I

    .line 1907
    .line 1908
    invoke-virtual {v2, v0}, Lzb;->a(Lap;)Ljava/lang/Object;

    .line 1909
    .line 1910
    .line 1911
    move-result-object v4

    .line 1912
    if-ne v4, v1, :cond_5b

    .line 1913
    .line 1914
    goto :goto_36

    .line 1915
    :cond_5b
    :goto_35
    check-cast v4, Ljava/lang/Boolean;

    .line 1916
    .line 1917
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1918
    .line 1919
    .line 1920
    move-result v4

    .line 1921
    if-nez v4, :cond_5a

    .line 1922
    .line 1923
    const-string v4, "CXCP"

    .line 1924
    .line 1925
    new-instance v5, Ljava/lang/StringBuilder;

    .line 1926
    .line 1927
    const-string v7, "Failed to await closure from "

    .line 1928
    .line 1929
    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1930
    .line 1931
    .line 1932
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1933
    .line 1934
    .line 1935
    const/16 v2, 0x21

    .line 1936
    .line 1937
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1938
    .line 1939
    .line 1940
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1941
    .line 1942
    .line 1943
    move-result-object v2

    .line 1944
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1945
    .line 1946
    .line 1947
    goto :goto_34

    .line 1948
    :cond_5c
    const-string v2, "CXCP"

    .line 1949
    .line 1950
    const-string v3, "Camera2Backend#shutdownAsync: Closing all cameras (if any)"

    .line 1951
    .line 1952
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1953
    .line 1954
    .line 1955
    iget-object v2, v0, Llb;->d0:Ljava/lang/Object;

    .line 1956
    .line 1957
    check-cast v2, Lmb;

    .line 1958
    .line 1959
    iget-object v2, v2, Lmb;->d:Lbz0;

    .line 1960
    .line 1961
    iget-object v3, v2, Lbz0;->a:Lr21;

    .line 1962
    .line 1963
    iget-object v3, v3, Lr21;->a:Luh;

    .line 1964
    .line 1965
    iget-object v3, v3, Luh;->c0:Ljava/lang/Object;

    .line 1966
    .line 1967
    check-cast v3, Lzm;

    .line 1968
    .line 1969
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1970
    .line 1971
    invoke-virtual {v3, v4}, Lej0;->S(Ljava/lang/Object;)Z

    .line 1972
    .line 1973
    .line 1974
    new-instance v3, Lg11;

    .line 1975
    .line 1976
    invoke-direct {v3}, Lg11;-><init>()V

    .line 1977
    .line 1978
    .line 1979
    iget-object v5, v3, Lg11;->a:Lzm;

    .line 1980
    .line 1981
    iget-object v2, v2, Lbz0;->e:Lb4;

    .line 1982
    .line 1983
    iget-object v2, v2, Lb4;->Z:Ljava/lang/Object;

    .line 1984
    .line 1985
    check-cast v2, Lga;

    .line 1986
    .line 1987
    invoke-interface {v2, v3}, Lm51;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1988
    .line 1989
    .line 1990
    move-result-object v2

    .line 1991
    instance-of v2, v2, Lvk;

    .line 1992
    .line 1993
    if-eqz v2, :cond_5d

    .line 1994
    .line 1995
    const-string v2, "CXCP"

    .line 1996
    .line 1997
    const-string v3, "Camera close all request failed!"

    .line 1998
    .line 1999
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2000
    .line 2001
    .line 2002
    invoke-virtual {v5, v4}, Lej0;->S(Ljava/lang/Object;)Z

    .line 2003
    .line 2004
    .line 2005
    :cond_5d
    iput-object v9, v0, Llb;->b0:Ljava/lang/Object;

    .line 2006
    .line 2007
    iput-object v9, v0, Llb;->c0:Ljava/lang/Object;

    .line 2008
    .line 2009
    iput v6, v0, Llb;->a0:I

    .line 2010
    .line 2011
    invoke-virtual {v5, v0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 2012
    .line 2013
    .line 2014
    move-result-object v0

    .line 2015
    if-ne v0, v1, :cond_5e

    .line 2016
    .line 2017
    :goto_36
    move-object v9, v1

    .line 2018
    goto :goto_38

    .line 2019
    :cond_5e
    :goto_37
    sget-object v9, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 2020
    .line 2021
    :goto_38
    return-object v9

    .line 2022
    :catchall_5
    move-exception v0

    .line 2023
    monitor-exit v3

    .line 2024
    throw v0

    :pswitch_data_0
    .packed-switch 0x0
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
