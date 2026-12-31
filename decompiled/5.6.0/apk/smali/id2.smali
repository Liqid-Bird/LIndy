.class public abstract Lid2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Ljava/util/List;ILandroid/graphics/Rect;Landroid/util/Rational;ILbj2;)Ljava/util/List;
    .locals 20

    .line 1
    move/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    invoke-virtual/range {p0 .. p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v3

    .line 17
    if-nez v3, :cond_7

    .line 18
    .line 19
    if-nez v0, :cond_0

    .line 20
    .line 21
    goto/16 :goto_5

    .line 22
    .line 23
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 26
    .line 27
    .line 28
    new-instance v4, Landroid/util/Rational;

    .line 29
    .line 30
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    .line 35
    .line 36
    .line 37
    move-result v6

    .line 38
    invoke-direct {v4, v5, v6}, Landroid/util/Rational;-><init>(II)V

    .line 39
    .line 40
    .line 41
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 42
    .line 43
    .line 44
    move-result-object v5

    .line 45
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 46
    .line 47
    .line 48
    move-result v6

    .line 49
    if-eqz v6, :cond_6

    .line 50
    .line 51
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v6

    .line 55
    check-cast v6, Liq0;

    .line 56
    .line 57
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 58
    .line 59
    .line 60
    move-result v7

    .line 61
    if-lt v7, v0, :cond_1

    .line 62
    .line 63
    goto/16 :goto_4

    .line 64
    .line 65
    :cond_1
    iget v7, v6, Liq0;->a:F

    .line 66
    .line 67
    const/4 v8, 0x0

    .line 68
    cmpl-float v9, v7, v8

    .line 69
    .line 70
    if-ltz v9, :cond_5

    .line 71
    .line 72
    const/high16 v9, 0x3f800000    # 1.0f

    .line 73
    .line 74
    cmpg-float v7, v7, v9

    .line 75
    .line 76
    if-gtz v7, :cond_5

    .line 77
    .line 78
    iget v7, v6, Liq0;->b:F

    .line 79
    .line 80
    cmpl-float v8, v7, v8

    .line 81
    .line 82
    if-ltz v8, :cond_5

    .line 83
    .line 84
    cmpg-float v7, v7, v9

    .line 85
    .line 86
    if-gtz v7, :cond_5

    .line 87
    .line 88
    move-object/from16 v7, p5

    .line 89
    .line 90
    iget v8, v7, Lbj2;->V:I

    .line 91
    .line 92
    packed-switch v8, :pswitch_data_0

    .line 93
    .line 94
    .line 95
    new-instance v8, Landroid/graphics/PointF;

    .line 96
    .line 97
    iget v10, v6, Liq0;->a:F

    .line 98
    .line 99
    iget v6, v6, Liq0;->b:F

    .line 100
    .line 101
    invoke-direct {v8, v10, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 102
    .line 103
    .line 104
    move/from16 v11, p4

    .line 105
    .line 106
    goto :goto_2

    .line 107
    :pswitch_0
    iget v8, v6, Liq0;->b:F

    .line 108
    .line 109
    iget v6, v6, Liq0;->a:F

    .line 110
    .line 111
    const/4 v10, 0x1

    .line 112
    move/from16 v11, p4

    .line 113
    .line 114
    if-ne v11, v10, :cond_2

    .line 115
    .line 116
    new-instance v10, Landroid/graphics/PointF;

    .line 117
    .line 118
    sub-float v6, v9, v6

    .line 119
    .line 120
    invoke-direct {v10, v6, v8}, Landroid/graphics/PointF;-><init>(FF)V

    .line 121
    .line 122
    .line 123
    :goto_1
    move-object v8, v10

    .line 124
    goto :goto_2

    .line 125
    :cond_2
    new-instance v10, Landroid/graphics/PointF;

    .line 126
    .line 127
    invoke-direct {v10, v6, v8}, Landroid/graphics/PointF;-><init>(FF)V

    .line 128
    .line 129
    .line 130
    goto :goto_1

    .line 131
    :goto_2
    invoke-static {v2, v4}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result v6

    .line 135
    if-nez v6, :cond_4

    .line 136
    .line 137
    invoke-virtual {v2, v4}, Landroid/util/Rational;->compareTo(Landroid/util/Rational;)I

    .line 138
    .line 139
    .line 140
    move-result v6

    .line 141
    const-wide/high16 v12, 0x4000000000000000L    # 2.0

    .line 142
    .line 143
    const-wide/high16 v14, 0x3ff0000000000000L    # 1.0

    .line 144
    .line 145
    if-lez v6, :cond_3

    .line 146
    .line 147
    new-instance v6, Landroid/graphics/PointF;

    .line 148
    .line 149
    iget v10, v8, Landroid/graphics/PointF;->x:F

    .line 150
    .line 151
    iget v8, v8, Landroid/graphics/PointF;->y:F

    .line 152
    .line 153
    invoke-direct {v6, v10, v8}, Landroid/graphics/PointF;-><init>(FF)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v2}, Landroid/util/Rational;->doubleValue()D

    .line 157
    .line 158
    .line 159
    move-result-wide v16

    .line 160
    invoke-virtual {v4}, Landroid/util/Rational;->doubleValue()D

    .line 161
    .line 162
    .line 163
    move-result-wide v18

    .line 164
    move/from16 p0, v9

    .line 165
    .line 166
    div-double v9, v16, v18

    .line 167
    .line 168
    double-to-float v8, v9

    .line 169
    float-to-double v9, v8

    .line 170
    sub-double/2addr v9, v14

    .line 171
    div-double/2addr v9, v12

    .line 172
    double-to-float v9, v9

    .line 173
    iget v10, v6, Landroid/graphics/PointF;->y:F

    .line 174
    .line 175
    add-float/2addr v9, v10

    .line 176
    div-float v8, p0, v8

    .line 177
    .line 178
    mul-float/2addr v8, v9

    .line 179
    iput v8, v6, Landroid/graphics/PointF;->y:F

    .line 180
    .line 181
    goto :goto_3

    .line 182
    :cond_3
    move/from16 p0, v9

    .line 183
    .line 184
    new-instance v6, Landroid/graphics/PointF;

    .line 185
    .line 186
    iget v9, v8, Landroid/graphics/PointF;->x:F

    .line 187
    .line 188
    iget v8, v8, Landroid/graphics/PointF;->y:F

    .line 189
    .line 190
    invoke-direct {v6, v9, v8}, Landroid/graphics/PointF;-><init>(FF)V

    .line 191
    .line 192
    .line 193
    invoke-virtual {v4}, Landroid/util/Rational;->doubleValue()D

    .line 194
    .line 195
    .line 196
    move-result-wide v8

    .line 197
    invoke-virtual {v2}, Landroid/util/Rational;->doubleValue()D

    .line 198
    .line 199
    .line 200
    move-result-wide v16

    .line 201
    div-double v8, v8, v16

    .line 202
    .line 203
    double-to-float v8, v8

    .line 204
    float-to-double v9, v8

    .line 205
    sub-double/2addr v9, v14

    .line 206
    div-double/2addr v9, v12

    .line 207
    double-to-float v9, v9

    .line 208
    iget v10, v6, Landroid/graphics/PointF;->x:F

    .line 209
    .line 210
    add-float/2addr v9, v10

    .line 211
    div-float v8, p0, v8

    .line 212
    .line 213
    mul-float/2addr v8, v9

    .line 214
    iput v8, v6, Landroid/graphics/PointF;->x:F

    .line 215
    .line 216
    goto :goto_3

    .line 217
    :cond_4
    new-instance v6, Landroid/graphics/PointF;

    .line 218
    .line 219
    iget v9, v8, Landroid/graphics/PointF;->x:F

    .line 220
    .line 221
    iget v8, v8, Landroid/graphics/PointF;->y:F

    .line 222
    .line 223
    invoke-direct {v6, v9, v8}, Landroid/graphics/PointF;-><init>(FF)V

    .line 224
    .line 225
    .line 226
    :goto_3
    iget v8, v1, Landroid/graphics/Rect;->left:I

    .line 227
    .line 228
    int-to-float v8, v8

    .line 229
    iget v9, v6, Landroid/graphics/PointF;->x:F

    .line 230
    .line 231
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    .line 232
    .line 233
    .line 234
    move-result v10

    .line 235
    int-to-float v10, v10

    .line 236
    mul-float/2addr v9, v10

    .line 237
    add-float/2addr v9, v8

    .line 238
    float-to-int v8, v9

    .line 239
    iget v9, v1, Landroid/graphics/Rect;->top:I

    .line 240
    .line 241
    int-to-float v9, v9

    .line 242
    iget v6, v6, Landroid/graphics/PointF;->y:F

    .line 243
    .line 244
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    .line 245
    .line 246
    .line 247
    move-result v10

    .line 248
    int-to-float v10, v10

    .line 249
    mul-float/2addr v6, v10

    .line 250
    add-float/2addr v6, v9

    .line 251
    float-to-int v6, v6

    .line 252
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    .line 253
    .line 254
    .line 255
    move-result v9

    .line 256
    int-to-float v9, v9

    .line 257
    const v10, 0x3e19999a    # 0.15f

    .line 258
    .line 259
    .line 260
    mul-float/2addr v9, v10

    .line 261
    float-to-int v9, v9

    .line 262
    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    .line 263
    .line 264
    .line 265
    move-result v12

    .line 266
    int-to-float v12, v12

    .line 267
    mul-float/2addr v10, v12

    .line 268
    float-to-int v10, v10

    .line 269
    new-instance v12, Landroid/graphics/Rect;

    .line 270
    .line 271
    div-int/lit8 v9, v9, 0x2

    .line 272
    .line 273
    sub-int v13, v8, v9

    .line 274
    .line 275
    div-int/lit8 v10, v10, 0x2

    .line 276
    .line 277
    sub-int v14, v6, v10

    .line 278
    .line 279
    add-int/2addr v8, v9

    .line 280
    add-int/2addr v6, v10

    .line 281
    invoke-direct {v12, v13, v14, v8, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 282
    .line 283
    .line 284
    iget v6, v12, Landroid/graphics/Rect;->left:I

    .line 285
    .line 286
    iget v8, v1, Landroid/graphics/Rect;->left:I

    .line 287
    .line 288
    iget v9, v1, Landroid/graphics/Rect;->right:I

    .line 289
    .line 290
    invoke-static {v6, v8, v9}, Lrg2;->a(III)I

    .line 291
    .line 292
    .line 293
    move-result v6

    .line 294
    iput v6, v12, Landroid/graphics/Rect;->left:I

    .line 295
    .line 296
    iget v6, v12, Landroid/graphics/Rect;->right:I

    .line 297
    .line 298
    iget v8, v1, Landroid/graphics/Rect;->left:I

    .line 299
    .line 300
    iget v9, v1, Landroid/graphics/Rect;->right:I

    .line 301
    .line 302
    invoke-static {v6, v8, v9}, Lrg2;->a(III)I

    .line 303
    .line 304
    .line 305
    move-result v6

    .line 306
    iput v6, v12, Landroid/graphics/Rect;->right:I

    .line 307
    .line 308
    iget v6, v12, Landroid/graphics/Rect;->top:I

    .line 309
    .line 310
    iget v8, v1, Landroid/graphics/Rect;->top:I

    .line 311
    .line 312
    iget v9, v1, Landroid/graphics/Rect;->bottom:I

    .line 313
    .line 314
    invoke-static {v6, v8, v9}, Lrg2;->a(III)I

    .line 315
    .line 316
    .line 317
    move-result v6

    .line 318
    iput v6, v12, Landroid/graphics/Rect;->top:I

    .line 319
    .line 320
    iget v6, v12, Landroid/graphics/Rect;->bottom:I

    .line 321
    .line 322
    iget v8, v1, Landroid/graphics/Rect;->top:I

    .line 323
    .line 324
    iget v9, v1, Landroid/graphics/Rect;->bottom:I

    .line 325
    .line 326
    invoke-static {v6, v8, v9}, Lrg2;->a(III)I

    .line 327
    .line 328
    .line 329
    move-result v6

    .line 330
    iput v6, v12, Landroid/graphics/Rect;->bottom:I

    .line 331
    .line 332
    new-instance v6, Landroid/hardware/camera2/params/MeteringRectangle;

    .line 333
    .line 334
    const/16 v8, 0x3e8

    .line 335
    .line 336
    invoke-direct {v6, v12, v8}, Landroid/hardware/camera2/params/MeteringRectangle;-><init>(Landroid/graphics/Rect;I)V

    .line 337
    .line 338
    .line 339
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 340
    .line 341
    .line 342
    goto/16 :goto_0

    .line 343
    .line 344
    :cond_5
    move/from16 v11, p4

    .line 345
    .line 346
    move-object/from16 v7, p5

    .line 347
    .line 348
    goto/16 :goto_0

    .line 349
    .line 350
    :cond_6
    :goto_4
    return-object v3

    .line 351
    :cond_7
    :goto_5
    sget-object v0, Ljz;->V:Ljz;

    .line 352
    .line 353
    return-object v0

    .line 354
    nop

    .line 355
    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method
