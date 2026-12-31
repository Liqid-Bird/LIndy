.class public final synthetic Lsq0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lbr0;


# direct methods
.method public synthetic constructor <init>(Lbr0;I)V
    .locals 0

    .line 1
    iput p2, p0, Lsq0;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lsq0;->W:Lbr0;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    iget v0, p0, Lsq0;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    iget-object p0, p0, Lsq0;->W:Lbr0;

    .line 7
    .line 8
    packed-switch v0, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    check-cast p1, La7;

    .line 12
    .line 13
    iget-object p1, p1, La7;->a:Lfh;

    .line 14
    .line 15
    sget-object v0, Lyq0;->a:[I

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    aget p1, v0, p1

    .line 22
    .line 23
    if-eq p1, v3, :cond_2

    .line 24
    .line 25
    const/4 v0, 0x2

    .line 26
    if-eq p1, v0, :cond_7

    .line 27
    .line 28
    iget-object p0, p0, Lbr0;->q:Lv6;

    .line 29
    .line 30
    if-eqz p0, :cond_7

    .line 31
    .line 32
    iget-boolean p1, p0, Lv6;->c:Z

    .line 33
    .line 34
    if-nez p1, :cond_0

    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_0
    iget-object p1, p0, Lv6;->a:Landroid/hardware/SensorManager;

    .line 38
    .line 39
    if-eqz p1, :cond_1

    .line 40
    .line 41
    invoke-virtual {p1, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 42
    .line 43
    .line 44
    :cond_1
    iput-boolean v2, p0, Lv6;->c:Z

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_2
    iget-object p0, p0, Lbr0;->q:Lv6;

    .line 48
    .line 49
    if-eqz p0, :cond_7

    .line 50
    .line 51
    iget-object p1, p0, Lv6;->a:Landroid/hardware/SensorManager;

    .line 52
    .line 53
    iget-boolean v0, p0, Lv6;->c:Z

    .line 54
    .line 55
    if-eqz v0, :cond_3

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_3
    if-eqz p1, :cond_5

    .line 59
    .line 60
    const/4 v0, 0x5

    .line 61
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    if-nez v0, :cond_4

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_4
    const/4 v2, 0x3

    .line 69
    invoke-virtual {p1, p0, v0, v2}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    iput-boolean p1, p0, Lv6;->c:Z

    .line 74
    .line 75
    :cond_5
    :goto_0
    iput-object v1, p0, Lv6;->e:Ljava/lang/Boolean;

    .line 76
    .line 77
    iget-object p1, p0, Lv6;->d:Ljava/lang/Boolean;

    .line 78
    .line 79
    if-eqz p1, :cond_7

    .line 80
    .line 81
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    iget-object v1, p0, Lv6;->e:Ljava/lang/Boolean;

    .line 86
    .line 87
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v1

    .line 91
    if-eqz v1, :cond_6

    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_6
    iput-object p1, p0, Lv6;->e:Ljava/lang/Boolean;

    .line 95
    .line 96
    iget-object v1, p0, Lv6;->b:Luq0;

    .line 97
    .line 98
    new-instance v2, Lu6;

    .line 99
    .line 100
    invoke-direct {v2, p0, v0}, Lu6;-><init>(Lv6;Z)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v1, p1, v2}, Luq0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    :cond_7
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 107
    .line 108
    return-object p0

    .line 109
    :pswitch_0
    check-cast p1, Ljava/lang/Integer;

    .line 110
    .line 111
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 112
    .line 113
    .line 114
    move-result p1

    .line 115
    iget-object p0, p0, Lbr0;->o:Laf0;

    .line 116
    .line 117
    if-eqz p0, :cond_f

    .line 118
    .line 119
    iget-object v0, p0, Laj1;->h:Lbk1;

    .line 120
    .line 121
    check-cast v0, Ltf0;

    .line 122
    .line 123
    const/4 v4, -0x1

    .line 124
    invoke-interface {v0, v4}, Ltf0;->A(I)I

    .line 125
    .line 126
    .line 127
    move-result v0

    .line 128
    if-eq v0, v4, :cond_8

    .line 129
    .line 130
    if-eq v0, p1, :cond_e

    .line 131
    .line 132
    :cond_8
    iget-object v0, p0, Laj1;->f:Lbk1;

    .line 133
    .line 134
    invoke-virtual {p0, v0}, Laj1;->l(Lio;)Lak1;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    invoke-interface {v0}, Lak1;->B()Lbk1;

    .line 139
    .line 140
    .line 141
    move-result-object v2

    .line 142
    check-cast v2, Ltf0;

    .line 143
    .line 144
    invoke-interface {v2, v4}, Ltf0;->A(I)I

    .line 145
    .line 146
    .line 147
    move-result v5

    .line 148
    if-eq v5, v4, :cond_9

    .line 149
    .line 150
    if-eq v5, p1, :cond_a

    .line 151
    .line 152
    :cond_9
    move-object v6, v0

    .line 153
    check-cast v6, Lxe0;

    .line 154
    .line 155
    iget v7, v6, Lxe0;->V:I

    .line 156
    .line 157
    packed-switch v7, :pswitch_data_1

    .line 158
    .line 159
    .line 160
    iget-object v6, v6, Lxe0;->W:Lzr0;

    .line 161
    .line 162
    sget-object v7, Ltf0;->p:Lf7;

    .line 163
    .line 164
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 165
    .line 166
    .line 167
    move-result-object v8

    .line 168
    invoke-virtual {v6, v7, v8}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 169
    .line 170
    .line 171
    sget-object v7, Ltf0;->q:Lf7;

    .line 172
    .line 173
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 174
    .line 175
    .line 176
    move-result-object v8

    .line 177
    invoke-virtual {v6, v7, v8}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 178
    .line 179
    .line 180
    goto :goto_2

    .line 181
    :pswitch_1
    iget-object v6, v6, Lxe0;->W:Lzr0;

    .line 182
    .line 183
    sget-object v7, Ltf0;->p:Lf7;

    .line 184
    .line 185
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 186
    .line 187
    .line 188
    move-result-object v8

    .line 189
    invoke-virtual {v6, v7, v8}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 190
    .line 191
    .line 192
    goto :goto_2

    .line 193
    :pswitch_2
    iget-object v6, v6, Lxe0;->W:Lzr0;

    .line 194
    .line 195
    sget-object v7, Ltf0;->p:Lf7;

    .line 196
    .line 197
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 198
    .line 199
    .line 200
    move-result-object v8

    .line 201
    invoke-virtual {v6, v7, v8}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 202
    .line 203
    .line 204
    :cond_a
    :goto_2
    if-eq v5, v4, :cond_c

    .line 205
    .line 206
    if-eq p1, v4, :cond_c

    .line 207
    .line 208
    if-ne v5, p1, :cond_b

    .line 209
    .line 210
    goto :goto_3

    .line 211
    :cond_b
    invoke-static {v5}, Lrx1;->b(I)I

    .line 212
    .line 213
    .line 214
    move-result v4

    .line 215
    invoke-static {p1}, Lrx1;->b(I)I

    .line 216
    .line 217
    .line 218
    move-result p1

    .line 219
    sub-int/2addr p1, v4

    .line 220
    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    .line 221
    .line 222
    .line 223
    move-result p1

    .line 224
    rem-int/lit16 p1, p1, 0xb4

    .line 225
    .line 226
    const/16 v4, 0x5a

    .line 227
    .line 228
    if-ne p1, v4, :cond_c

    .line 229
    .line 230
    sget-object p1, Ltf0;->s:Lf7;

    .line 231
    .line 232
    invoke-interface {v2, p1, v1}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 233
    .line 234
    .line 235
    move-result-object p1

    .line 236
    check-cast p1, Landroid/util/Size;

    .line 237
    .line 238
    if-eqz p1, :cond_c

    .line 239
    .line 240
    move-object v1, v0

    .line 241
    check-cast v1, Lxe0;

    .line 242
    .line 243
    new-instance v2, Landroid/util/Size;

    .line 244
    .line 245
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    .line 246
    .line 247
    .line 248
    move-result v4

    .line 249
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    .line 250
    .line 251
    .line 252
    move-result p1

    .line 253
    invoke-direct {v2, v4, p1}, Landroid/util/Size;-><init>(II)V

    .line 254
    .line 255
    .line 256
    iget p1, v1, Lxe0;->V:I

    .line 257
    .line 258
    packed-switch p1, :pswitch_data_2

    .line 259
    .line 260
    .line 261
    iget-object p1, v1, Lxe0;->W:Lzr0;

    .line 262
    .line 263
    sget-object v1, Ltf0;->s:Lf7;

    .line 264
    .line 265
    invoke-virtual {p1, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 266
    .line 267
    .line 268
    goto :goto_3

    .line 269
    :pswitch_3
    iget-object p1, v1, Lxe0;->W:Lzr0;

    .line 270
    .line 271
    sget-object v1, Ltf0;->s:Lf7;

    .line 272
    .line 273
    invoke-virtual {p1, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 274
    .line 275
    .line 276
    goto :goto_3

    .line 277
    :pswitch_4
    iget-object p1, v1, Lxe0;->W:Lzr0;

    .line 278
    .line 279
    sget-object v1, Ltf0;->s:Lf7;

    .line 280
    .line 281
    invoke-virtual {p1, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 282
    .line 283
    .line 284
    :cond_c
    :goto_3
    invoke-interface {v0}, Lak1;->B()Lbk1;

    .line 285
    .line 286
    .line 287
    move-result-object p1

    .line 288
    iput-object p1, p0, Laj1;->f:Lbk1;

    .line 289
    .line 290
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 291
    .line 292
    .line 293
    move-result-object p1

    .line 294
    if-nez p1, :cond_d

    .line 295
    .line 296
    iget-object p1, p0, Laj1;->f:Lbk1;

    .line 297
    .line 298
    iput-object p1, p0, Laj1;->h:Lbk1;

    .line 299
    .line 300
    goto :goto_4

    .line 301
    :cond_d
    invoke-interface {p1}, Lvf;->k()Ltf;

    .line 302
    .line 303
    .line 304
    move-result-object p1

    .line 305
    iget-object v0, p0, Laj1;->e:Lbk1;

    .line 306
    .line 307
    iget-object v1, p0, Laj1;->j:Lbk1;

    .line 308
    .line 309
    invoke-virtual {p0, p1, v0, v1}, Laj1;->o(Ltf;Lbk1;Lbk1;)Lbk1;

    .line 310
    .line 311
    .line 312
    move-result-object p1

    .line 313
    iput-object p1, p0, Laj1;->h:Lbk1;

    .line 314
    .line 315
    :goto_4
    move v2, v3

    .line 316
    :cond_e
    if-eqz v2, :cond_f

    .line 317
    .line 318
    invoke-virtual {p0}, Laf0;->I()V

    .line 319
    .line 320
    .line 321
    :cond_f
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 322
    .line 323
    return-object p0

    .line 324
    nop

    .line 325
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch

    .line 326
    .line 327
    .line 328
    .line 329
    .line 330
    .line 331
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
    .end packed-switch

    .line 332
    .line 333
    .line 334
    .line 335
    .line 336
    .line 337
    .line 338
    .line 339
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method
