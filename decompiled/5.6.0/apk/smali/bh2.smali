.class public abstract Lbh2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(FFFFF)Landroid/graphics/Path;
    .locals 37

    .line 1
    move/from16 v2, p1

    .line 2
    .line 3
    sub-float v0, p2, p0

    .line 4
    .line 5
    sub-float v1, p3, v2

    .line 6
    .line 7
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/high16 v1, 0x40000000    # 2.0f

    .line 12
    .line 13
    div-float/2addr v0, v1

    .line 14
    const v1, 0x3fc3ab4a

    .line 15
    .line 16
    .line 17
    div-float/2addr v0, v1

    .line 18
    move/from16 v3, p4

    .line 19
    .line 20
    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    const/4 v3, 0x0

    .line 25
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    .line 26
    .line 27
    .line 28
    move-result v7

    .line 29
    new-instance v0, Landroid/graphics/Path;

    .line 30
    .line 31
    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 32
    .line 33
    .line 34
    mul-float v15, v7, v1

    .line 35
    .line 36
    add-float v8, p0, v15

    .line 37
    .line 38
    invoke-virtual {v0, v8, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 39
    .line 40
    .line 41
    sub-float v9, p2, v15

    .line 42
    .line 43
    invoke-virtual {v0, v9, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 44
    .line 45
    .line 46
    const v1, 0x3f8b53bf

    .line 47
    .line 48
    .line 49
    mul-float v16, v7, v1

    .line 50
    .line 51
    sub-float v1, p2, v16

    .line 52
    .line 53
    const v3, 0x3f5e4fea

    .line 54
    .line 55
    .line 56
    mul-float v17, v7, v3

    .line 57
    .line 58
    sub-float v3, p2, v17

    .line 59
    .line 60
    const v4, 0x3ca92e67

    .line 61
    .line 62
    .line 63
    mul-float v18, v7, v4

    .line 64
    .line 65
    add-float v4, v2, v18

    .line 66
    .line 67
    const v5, 0x3f21a997

    .line 68
    .line 69
    .line 70
    mul-float v19, v7, v5

    .line 71
    .line 72
    sub-float v13, p2, v19

    .line 73
    .line 74
    const v5, 0x3d996af0

    .line 75
    .line 76
    .line 77
    mul-float v20, v7, v5

    .line 78
    .line 79
    add-float v14, v2, v20

    .line 80
    .line 81
    move v5, v13

    .line 82
    move v6, v14

    .line 83
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 84
    .line 85
    .line 86
    move/from16 v21, v1

    .line 87
    .line 88
    move/from16 v22, v3

    .line 89
    .line 90
    move/from16 v23, v4

    .line 91
    .line 92
    move/from16 v24, v5

    .line 93
    .line 94
    move/from16 v25, v6

    .line 95
    .line 96
    const v1, 0x3ebee2c7

    .line 97
    .line 98
    .line 99
    mul-float v26, v7, v1

    .line 100
    .line 101
    sub-float v11, p2, v26

    .line 102
    .line 103
    const v1, 0x3e2b838d

    .line 104
    .line 105
    .line 106
    mul-float/2addr v7, v1

    .line 107
    add-float v12, p1, v7

    .line 108
    .line 109
    move v5, v9

    .line 110
    move v9, v11

    .line 111
    sub-float v11, p2, v7

    .line 112
    .line 113
    add-float v10, p1, v26

    .line 114
    .line 115
    sub-float v13, p2, v20

    .line 116
    .line 117
    add-float v14, p1, v19

    .line 118
    .line 119
    move/from16 v27, v12

    .line 120
    .line 121
    move v12, v10

    .line 122
    move/from16 v10, v27

    .line 123
    .line 124
    move/from16 v27, v5

    .line 125
    .line 126
    move v5, v8

    .line 127
    move-object v8, v0

    .line 128
    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 129
    .line 130
    .line 131
    move/from16 v28, v10

    .line 132
    .line 133
    move/from16 v29, v12

    .line 134
    .line 135
    move/from16 v30, v14

    .line 136
    .line 137
    sub-float v1, p2, v18

    .line 138
    .line 139
    add-float v2, p1, v17

    .line 140
    .line 141
    add-float v4, p1, v16

    .line 142
    .line 143
    add-float v6, p1, v15

    .line 144
    .line 145
    move v3, v5

    .line 146
    move/from16 v5, p2

    .line 147
    .line 148
    move v8, v3

    .line 149
    move/from16 v3, p2

    .line 150
    .line 151
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 152
    .line 153
    .line 154
    move v10, v3

    .line 155
    move v3, v1

    .line 156
    move v1, v10

    .line 157
    move/from16 v31, v2

    .line 158
    .line 159
    move/from16 v32, v4

    .line 160
    .line 161
    move v10, v6

    .line 162
    sub-float v15, p3, v15

    .line 163
    .line 164
    invoke-virtual {v0, v1, v15}, Landroid/graphics/Path;->lineTo(FF)V

    .line 165
    .line 166
    .line 167
    sub-float v2, p3, v16

    .line 168
    .line 169
    sub-float v4, p3, v17

    .line 170
    .line 171
    sub-float v14, p3, v19

    .line 172
    .line 173
    move v5, v13

    .line 174
    move v6, v14

    .line 175
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 176
    .line 177
    .line 178
    move/from16 v33, v2

    .line 179
    .line 180
    move/from16 v34, v4

    .line 181
    .line 182
    move/from16 v35, v6

    .line 183
    .line 184
    sub-float v12, p3, v26

    .line 185
    .line 186
    move v6, v10

    .line 187
    move v10, v12

    .line 188
    sub-float v12, p3, v7

    .line 189
    .line 190
    sub-float v14, p3, v20

    .line 191
    .line 192
    move v5, v11

    .line 193
    move v11, v9

    .line 194
    move v9, v5

    .line 195
    move v5, v8

    .line 196
    move/from16 v13, v24

    .line 197
    .line 198
    move-object v8, v0

    .line 199
    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 200
    .line 201
    .line 202
    sub-float v2, p3, v18

    .line 203
    .line 204
    move v1, v6

    .line 205
    move/from16 v6, p3

    .line 206
    .line 207
    move/from16 v4, p3

    .line 208
    .line 209
    move v9, v1

    .line 210
    move v8, v5

    .line 211
    move/from16 v3, v21

    .line 212
    .line 213
    move/from16 v1, v22

    .line 214
    .line 215
    move/from16 v5, v27

    .line 216
    .line 217
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 218
    .line 219
    .line 220
    move/from16 v36, v4

    .line 221
    .line 222
    move v4, v2

    .line 223
    move/from16 v2, v36

    .line 224
    .line 225
    invoke-virtual {v0, v8, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 226
    .line 227
    .line 228
    add-float v1, p0, v16

    .line 229
    .line 230
    add-float v3, p0, v17

    .line 231
    .line 232
    add-float v13, p0, v19

    .line 233
    .line 234
    move v5, v13

    .line 235
    move v6, v14

    .line 236
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 237
    .line 238
    .line 239
    move/from16 v16, v1

    .line 240
    .line 241
    move/from16 v17, v3

    .line 242
    .line 243
    move/from16 v19, v5

    .line 244
    .line 245
    add-float v11, p0, v26

    .line 246
    .line 247
    add-float v1, p0, v7

    .line 248
    .line 249
    add-float v13, p0, v20

    .line 250
    .line 251
    move v6, v12

    .line 252
    move v12, v10

    .line 253
    move v10, v6

    .line 254
    move v7, v8

    .line 255
    move v6, v9

    .line 256
    move v9, v11

    .line 257
    move/from16 v14, v35

    .line 258
    .line 259
    move-object v8, v0

    .line 260
    move v11, v1

    .line 261
    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 262
    .line 263
    .line 264
    move v0, v11

    .line 265
    move v11, v9

    .line 266
    move v9, v0

    .line 267
    move-object v0, v8

    .line 268
    add-float v1, p0, v18

    .line 269
    .line 270
    move/from16 v5, p0

    .line 271
    .line 272
    move/from16 v3, p0

    .line 273
    .line 274
    move v10, v6

    .line 275
    move v6, v15

    .line 276
    move/from16 v4, v33

    .line 277
    .line 278
    move/from16 v2, v34

    .line 279
    .line 280
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 281
    .line 282
    .line 283
    move/from16 v36, v3

    .line 284
    .line 285
    move v3, v1

    .line 286
    move/from16 v1, v36

    .line 287
    .line 288
    invoke-virtual {v0, v1, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 289
    .line 290
    .line 291
    move v5, v13

    .line 292
    move/from16 v6, v30

    .line 293
    .line 294
    move/from16 v4, v31

    .line 295
    .line 296
    move/from16 v2, v32

    .line 297
    .line 298
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 299
    .line 300
    .line 301
    move/from16 v13, v19

    .line 302
    .line 303
    move/from16 v14, v25

    .line 304
    .line 305
    move/from16 v12, v28

    .line 306
    .line 307
    move/from16 v10, v29

    .line 308
    .line 309
    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 310
    .line 311
    .line 312
    move/from16 v6, p1

    .line 313
    .line 314
    move/from16 v4, p1

    .line 315
    .line 316
    move v5, v7

    .line 317
    move/from16 v3, v16

    .line 318
    .line 319
    move/from16 v1, v17

    .line 320
    .line 321
    move/from16 v2, v23

    .line 322
    .line 323
    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 324
    .line 325
    .line 326
    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 327
    .line 328
    .line 329
    return-object v0
.end method
