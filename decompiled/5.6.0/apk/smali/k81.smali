.class public final Lk81;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public final synthetic b0:Ljava/lang/String;

.field public final synthetic c0:Lc91;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lc91;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p4, p0, Lk81;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Lk81;->b0:Ljava/lang/String;

    .line 4
    .line 5
    iput-object p2, p0, Lk81;->c0:Lc91;

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    invoke-direct {p0, p1, p3}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    iget p1, p0, Lk81;->Z:I

    .line 2
    .line 3
    iget-object v0, p0, Lk81;->c0:Lc91;

    .line 4
    .line 5
    iget-object p0, p0, Lk81;->b0:Ljava/lang/String;

    .line 6
    .line 7
    packed-switch p1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    new-instance p1, Lk81;

    .line 11
    .line 12
    const/4 v1, 0x3

    .line 13
    invoke-direct {p1, p0, v0, p2, v1}, Lk81;-><init>(Ljava/lang/String;Lc91;Lkotlin/coroutines/Continuation;I)V

    .line 14
    .line 15
    .line 16
    return-object p1

    .line 17
    :pswitch_0
    new-instance p1, Lk81;

    .line 18
    .line 19
    const/4 v1, 0x2

    .line 20
    invoke-direct {p1, p0, v0, p2, v1}, Lk81;-><init>(Ljava/lang/String;Lc91;Lkotlin/coroutines/Continuation;I)V

    .line 21
    .line 22
    .line 23
    return-object p1

    .line 24
    :pswitch_1
    new-instance p1, Lk81;

    .line 25
    .line 26
    const/4 v1, 0x1

    .line 27
    invoke-direct {p1, p0, v0, p2, v1}, Lk81;-><init>(Ljava/lang/String;Lc91;Lkotlin/coroutines/Continuation;I)V

    .line 28
    .line 29
    .line 30
    return-object p1

    .line 31
    :pswitch_2
    new-instance p1, Lk81;

    .line 32
    .line 33
    const/4 v1, 0x0

    .line 34
    invoke-direct {p1, p0, v0, p2, v1}, Lk81;-><init>(Ljava/lang/String;Lc91;Lkotlin/coroutines/Continuation;I)V

    .line 35
    .line 36
    .line 37
    return-object p1

    .line 38
    nop

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lk81;->Z:I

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
    invoke-virtual {p0, p1, p2}, Lk81;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lk81;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lk81;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lk81;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lk81;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lk81;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :pswitch_1
    invoke-virtual {p0, p1, p2}, Lk81;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    check-cast p0, Lk81;

    .line 41
    .line 42
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Lk81;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0

    .line 49
    :pswitch_2
    invoke-virtual {p0, p1, p2}, Lk81;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    check-cast p0, Lk81;

    .line 54
    .line 55
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 56
    .line 57
    invoke-virtual {p0, p1}, Lk81;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0

    .line 62
    nop

    .line 63
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget v0, p0, Lk81;->Z:I

    .line 2
    .line 3
    const-string v1, "context"

    .line 4
    .line 5
    iget-object v2, p0, Lk81;->c0:Lc91;

    .line 6
    .line 7
    iget-object v3, p0, Lk81;->b0:Ljava/lang/String;

    .line 8
    .line 9
    const-string v4, "call to \'resume\' before \'invoke\' with coroutine"

    .line 10
    .line 11
    const/4 v5, 0x1

    .line 12
    const/4 v6, 0x0

    .line 13
    packed-switch v0, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget v7, p0, Lk81;->a0:I

    .line 21
    .line 22
    if-eqz v7, :cond_1

    .line 23
    .line 24
    if-ne v7, v5, :cond_0

    .line 25
    .line 26
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    move-object p1, v6

    .line 34
    goto :goto_0

    .line 35
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    new-instance p1, Ltw0;

    .line 42
    .line 43
    invoke-direct {p1, v3}, Ltw0;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    iget-object v2, v2, Lc91;->V:Landroid/content/Context;

    .line 47
    .line 48
    if-eqz v2, :cond_3

    .line 49
    .line 50
    invoke-static {v2}, Ld91;->a(Landroid/content/Context;)Lyc0;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    iget-object v1, v1, Lyc0;->W:Ljava/lang/Object;

    .line 55
    .line 56
    check-cast v1, Lwt;

    .line 57
    .line 58
    invoke-interface {v1}, Lwt;->o()Lq30;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    new-instance v2, Lj81;

    .line 63
    .line 64
    const/4 v3, 0x2

    .line 65
    invoke-direct {v2, v1, p1, v3}, Lj81;-><init>(Lq30;Ltw0;I)V

    .line 66
    .line 67
    .line 68
    iput v5, p0, Lk81;->a0:I

    .line 69
    .line 70
    invoke-static {v2, p0}, Lcd2;->b(Lq30;Lap;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    if-ne p1, v0, :cond_2

    .line 75
    .line 76
    move-object p1, v0

    .line 77
    :cond_2
    :goto_0
    return-object p1

    .line 78
    :cond_3
    invoke-static {v1}, Lyh0;->c(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    throw v6

    .line 82
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    iget v7, p0, Lk81;->a0:I

    .line 87
    .line 88
    if-eqz v7, :cond_5

    .line 89
    .line 90
    if-ne v7, v5, :cond_4

    .line 91
    .line 92
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_4
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    move-object p1, v6

    .line 100
    goto :goto_1

    .line 101
    :cond_5
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    new-instance p1, Ltw0;

    .line 108
    .line 109
    invoke-direct {p1, v3}, Ltw0;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    iget-object v2, v2, Lc91;->V:Landroid/content/Context;

    .line 113
    .line 114
    if-eqz v2, :cond_7

    .line 115
    .line 116
    invoke-static {v2}, Ld91;->a(Landroid/content/Context;)Lyc0;

    .line 117
    .line 118
    .line 119
    move-result-object v1

    .line 120
    iget-object v1, v1, Lyc0;->W:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast v1, Lwt;

    .line 123
    .line 124
    invoke-interface {v1}, Lwt;->o()Lq30;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    new-instance v2, Lj81;

    .line 129
    .line 130
    invoke-direct {v2, v1, p1, v5}, Lj81;-><init>(Lq30;Ltw0;I)V

    .line 131
    .line 132
    .line 133
    iput v5, p0, Lk81;->a0:I

    .line 134
    .line 135
    invoke-static {v2, p0}, Lcd2;->b(Lq30;Lap;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    if-ne p1, v0, :cond_6

    .line 140
    .line 141
    move-object p1, v0

    .line 142
    :cond_6
    :goto_1
    return-object p1

    .line 143
    :cond_7
    invoke-static {v1}, Lyh0;->c(Ljava/lang/String;)V

    .line 144
    .line 145
    .line 146
    throw v6

    .line 147
    :pswitch_1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    iget v7, p0, Lk81;->a0:I

    .line 152
    .line 153
    if-eqz v7, :cond_9

    .line 154
    .line 155
    if-ne v7, v5, :cond_8

    .line 156
    .line 157
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 158
    .line 159
    .line 160
    goto :goto_2

    .line 161
    :cond_8
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    move-object p1, v6

    .line 165
    goto :goto_2

    .line 166
    :cond_9
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 167
    .line 168
    .line 169
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 170
    .line 171
    .line 172
    new-instance p1, Ltw0;

    .line 173
    .line 174
    invoke-direct {p1, v3}, Ltw0;-><init>(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    iget-object v3, v2, Lc91;->V:Landroid/content/Context;

    .line 178
    .line 179
    if-eqz v3, :cond_b

    .line 180
    .line 181
    invoke-static {v3}, Ld91;->a(Landroid/content/Context;)Lyc0;

    .line 182
    .line 183
    .line 184
    move-result-object v1

    .line 185
    iget-object v1, v1, Lyc0;->W:Ljava/lang/Object;

    .line 186
    .line 187
    check-cast v1, Lwt;

    .line 188
    .line 189
    invoke-interface {v1}, Lwt;->o()Lq30;

    .line 190
    .line 191
    .line 192
    move-result-object v1

    .line 193
    new-instance v3, Le31;

    .line 194
    .line 195
    const/4 v4, 0x5

    .line 196
    invoke-direct {v3, v1, p1, v2, v4}, Le31;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 197
    .line 198
    .line 199
    iput v5, p0, Lk81;->a0:I

    .line 200
    .line 201
    invoke-static {v3, p0}, Lcd2;->b(Lq30;Lap;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object p1

    .line 205
    if-ne p1, v0, :cond_a

    .line 206
    .line 207
    move-object p1, v0

    .line 208
    :cond_a
    :goto_2
    return-object p1

    .line 209
    :cond_b
    invoke-static {v1}, Lyh0;->c(Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    throw v6

    .line 213
    :pswitch_2
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 214
    .line 215
    .line 216
    move-result-object v0

    .line 217
    iget v7, p0, Lk81;->a0:I

    .line 218
    .line 219
    if-eqz v7, :cond_d

    .line 220
    .line 221
    if-ne v7, v5, :cond_c

    .line 222
    .line 223
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 224
    .line 225
    .line 226
    goto :goto_3

    .line 227
    :cond_c
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 228
    .line 229
    .line 230
    move-object p1, v6

    .line 231
    goto :goto_3

    .line 232
    :cond_d
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 233
    .line 234
    .line 235
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    new-instance p1, Ltw0;

    .line 239
    .line 240
    invoke-direct {p1, v3}, Ltw0;-><init>(Ljava/lang/String;)V

    .line 241
    .line 242
    .line 243
    iget-object v2, v2, Lc91;->V:Landroid/content/Context;

    .line 244
    .line 245
    if-eqz v2, :cond_f

    .line 246
    .line 247
    invoke-static {v2}, Ld91;->a(Landroid/content/Context;)Lyc0;

    .line 248
    .line 249
    .line 250
    move-result-object v1

    .line 251
    iget-object v1, v1, Lyc0;->W:Ljava/lang/Object;

    .line 252
    .line 253
    check-cast v1, Lwt;

    .line 254
    .line 255
    invoke-interface {v1}, Lwt;->o()Lq30;

    .line 256
    .line 257
    .line 258
    move-result-object v1

    .line 259
    new-instance v2, Lj81;

    .line 260
    .line 261
    const/4 v3, 0x0

    .line 262
    invoke-direct {v2, v1, p1, v3}, Lj81;-><init>(Lq30;Ltw0;I)V

    .line 263
    .line 264
    .line 265
    iput v5, p0, Lk81;->a0:I

    .line 266
    .line 267
    invoke-static {v2, p0}, Lcd2;->b(Lq30;Lap;)Ljava/lang/Object;

    .line 268
    .line 269
    .line 270
    move-result-object p1

    .line 271
    if-ne p1, v0, :cond_e

    .line 272
    .line 273
    move-object p1, v0

    .line 274
    :cond_e
    :goto_3
    return-object p1

    .line 275
    :cond_f
    invoke-static {v1}, Lyh0;->c(Ljava/lang/String;)V

    .line 276
    .line 277
    .line 278
    throw v6

    .line 279
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
