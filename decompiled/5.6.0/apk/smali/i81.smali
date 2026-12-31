.class public final Li81;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lr30;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lr30;

.field public final synthetic X:Ltw0;


# direct methods
.method public synthetic constructor <init>(Lr30;Ltw0;I)V
    .locals 0

    .line 1
    iput p3, p0, Li81;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Li81;->W:Lr30;

    .line 4
    .line 5
    iput-object p2, p0, Li81;->X:Ltw0;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    .line 1
    iget v0, p0, Li81;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Li81;->X:Ltw0;

    .line 4
    .line 5
    iget-object v2, p0, Li81;->W:Lr30;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const-string v4, "call to \'resume\' before \'invoke\' with coroutine"

    .line 9
    .line 10
    const/high16 v5, -0x80000000

    .line 11
    .line 12
    const/4 v6, 0x1

    .line 13
    packed-switch v0, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    instance-of v0, p2, Lu81;

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    move-object v0, p2

    .line 21
    check-cast v0, Lu81;

    .line 22
    .line 23
    iget v7, v0, Lu81;->Z:I

    .line 24
    .line 25
    and-int v8, v7, v5

    .line 26
    .line 27
    if-eqz v8, :cond_0

    .line 28
    .line 29
    sub-int/2addr v7, v5

    .line 30
    iput v7, v0, Lu81;->Z:I

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    new-instance v0, Lu81;

    .line 34
    .line 35
    invoke-direct {v0, p0, p2}, Lu81;-><init>(Li81;Lkotlin/coroutines/Continuation;)V

    .line 36
    .line 37
    .line 38
    :goto_0
    iget-object p0, v0, Lu81;->Y:Ljava/lang/Object;

    .line 39
    .line 40
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p2

    .line 44
    iget v5, v0, Lu81;->Z:I

    .line 45
    .line 46
    if-eqz v5, :cond_2

    .line 47
    .line 48
    if-ne v5, v6, :cond_1

    .line 49
    .line 50
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_1
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_2
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    check-cast p1, Las0;

    .line 62
    .line 63
    invoke-virtual {p1, v1}, Las0;->c(Ltw0;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    iput v6, v0, Lu81;->Z:I

    .line 68
    .line 69
    invoke-interface {v2, p0, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    if-ne p0, p2, :cond_3

    .line 74
    .line 75
    move-object v3, p2

    .line 76
    goto :goto_2

    .line 77
    :cond_3
    :goto_1
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 78
    .line 79
    :goto_2
    return-object v3

    .line 80
    :pswitch_0
    instance-of v0, p2, Ls81;

    .line 81
    .line 82
    if-eqz v0, :cond_4

    .line 83
    .line 84
    move-object v0, p2

    .line 85
    check-cast v0, Ls81;

    .line 86
    .line 87
    iget v7, v0, Ls81;->Z:I

    .line 88
    .line 89
    and-int v8, v7, v5

    .line 90
    .line 91
    if-eqz v8, :cond_4

    .line 92
    .line 93
    sub-int/2addr v7, v5

    .line 94
    iput v7, v0, Ls81;->Z:I

    .line 95
    .line 96
    goto :goto_3

    .line 97
    :cond_4
    new-instance v0, Ls81;

    .line 98
    .line 99
    invoke-direct {v0, p0, p2}, Ls81;-><init>(Li81;Lkotlin/coroutines/Continuation;)V

    .line 100
    .line 101
    .line 102
    :goto_3
    iget-object p0, v0, Ls81;->Y:Ljava/lang/Object;

    .line 103
    .line 104
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object p2

    .line 108
    iget v5, v0, Ls81;->Z:I

    .line 109
    .line 110
    if-eqz v5, :cond_6

    .line 111
    .line 112
    if-ne v5, v6, :cond_5

    .line 113
    .line 114
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    goto :goto_4

    .line 118
    :cond_5
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 119
    .line 120
    .line 121
    goto :goto_5

    .line 122
    :cond_6
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    check-cast p1, Las0;

    .line 126
    .line 127
    invoke-virtual {p1, v1}, Las0;->c(Ltw0;)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    check-cast p0, Ljava/lang/String;

    .line 132
    .line 133
    iput v6, v0, Ls81;->Z:I

    .line 134
    .line 135
    invoke-interface {v2, p0, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    if-ne p0, p2, :cond_7

    .line 140
    .line 141
    move-object v3, p2

    .line 142
    goto :goto_5

    .line 143
    :cond_7
    :goto_4
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 144
    .line 145
    :goto_5
    return-object v3

    .line 146
    :pswitch_1
    instance-of v0, p2, Lo81;

    .line 147
    .line 148
    if-eqz v0, :cond_8

    .line 149
    .line 150
    move-object v0, p2

    .line 151
    check-cast v0, Lo81;

    .line 152
    .line 153
    iget v7, v0, Lo81;->Z:I

    .line 154
    .line 155
    and-int v8, v7, v5

    .line 156
    .line 157
    if-eqz v8, :cond_8

    .line 158
    .line 159
    sub-int/2addr v7, v5

    .line 160
    iput v7, v0, Lo81;->Z:I

    .line 161
    .line 162
    goto :goto_6

    .line 163
    :cond_8
    new-instance v0, Lo81;

    .line 164
    .line 165
    invoke-direct {v0, p0, p2}, Lo81;-><init>(Li81;Lkotlin/coroutines/Continuation;)V

    .line 166
    .line 167
    .line 168
    :goto_6
    iget-object p0, v0, Lo81;->Y:Ljava/lang/Object;

    .line 169
    .line 170
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object p2

    .line 174
    iget v5, v0, Lo81;->Z:I

    .line 175
    .line 176
    if-eqz v5, :cond_a

    .line 177
    .line 178
    if-ne v5, v6, :cond_9

    .line 179
    .line 180
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 181
    .line 182
    .line 183
    goto :goto_7

    .line 184
    :cond_9
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 185
    .line 186
    .line 187
    goto :goto_8

    .line 188
    :cond_a
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    check-cast p1, Las0;

    .line 192
    .line 193
    invoke-virtual {p1, v1}, Las0;->c(Ltw0;)Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object p0

    .line 197
    check-cast p0, Ljava/lang/Long;

    .line 198
    .line 199
    iput v6, v0, Lo81;->Z:I

    .line 200
    .line 201
    invoke-interface {v2, p0, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object p0

    .line 205
    if-ne p0, p2, :cond_b

    .line 206
    .line 207
    move-object v3, p2

    .line 208
    goto :goto_8

    .line 209
    :cond_b
    :goto_7
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 210
    .line 211
    :goto_8
    return-object v3

    .line 212
    :pswitch_2
    instance-of v0, p2, Lh81;

    .line 213
    .line 214
    if-eqz v0, :cond_c

    .line 215
    .line 216
    move-object v0, p2

    .line 217
    check-cast v0, Lh81;

    .line 218
    .line 219
    iget v7, v0, Lh81;->Z:I

    .line 220
    .line 221
    and-int v8, v7, v5

    .line 222
    .line 223
    if-eqz v8, :cond_c

    .line 224
    .line 225
    sub-int/2addr v7, v5

    .line 226
    iput v7, v0, Lh81;->Z:I

    .line 227
    .line 228
    goto :goto_9

    .line 229
    :cond_c
    new-instance v0, Lh81;

    .line 230
    .line 231
    invoke-direct {v0, p0, p2}, Lh81;-><init>(Li81;Lkotlin/coroutines/Continuation;)V

    .line 232
    .line 233
    .line 234
    :goto_9
    iget-object p0, v0, Lh81;->Y:Ljava/lang/Object;

    .line 235
    .line 236
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object p2

    .line 240
    iget v5, v0, Lh81;->Z:I

    .line 241
    .line 242
    if-eqz v5, :cond_e

    .line 243
    .line 244
    if-ne v5, v6, :cond_d

    .line 245
    .line 246
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 247
    .line 248
    .line 249
    goto :goto_a

    .line 250
    :cond_d
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    goto :goto_b

    .line 254
    :cond_e
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 255
    .line 256
    .line 257
    check-cast p1, Las0;

    .line 258
    .line 259
    invoke-virtual {p1, v1}, Las0;->c(Ltw0;)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    move-result-object p0

    .line 263
    check-cast p0, Ljava/lang/Boolean;

    .line 264
    .line 265
    iput v6, v0, Lh81;->Z:I

    .line 266
    .line 267
    invoke-interface {v2, p0, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 268
    .line 269
    .line 270
    move-result-object p0

    .line 271
    if-ne p0, p2, :cond_f

    .line 272
    .line 273
    move-object v3, p2

    .line 274
    goto :goto_b

    .line 275
    :cond_f
    :goto_a
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 276
    .line 277
    :goto_b
    return-object v3

    .line 278
    nop

    .line 279
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
