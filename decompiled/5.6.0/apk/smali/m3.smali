.class public final synthetic Lm3;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:I

.field public final synthetic X:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Runnable;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lm3;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput p1, p0, Lm3;->W:I

    .line 8
    .line 9
    iput-object p2, p0, Lm3;->X:Ljava/lang/Object;

    .line 10
    .line 11
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;II)V
    .locals 0

    .line 12
    iput p3, p0, Lm3;->V:I

    iput-object p1, p0, Lm3;->X:Ljava/lang/Object;

    iput p2, p0, Lm3;->W:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 13

    .line 1
    iget v0, p0, Lm3;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget v2, p0, Lm3;->W:I

    .line 5
    .line 6
    iget-object p0, p0, Lm3;->X:Ljava/lang/Object;

    .line 7
    .line 8
    packed-switch v0, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    check-cast p0, Lyv0;

    .line 12
    .line 13
    and-int/lit8 v0, v2, 0x4

    .line 14
    .line 15
    iget-object p0, p0, Lyv0;->b:Lbs0;

    .line 16
    .line 17
    iget-object p0, p0, Lbs0;->d:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p0, Ldk0;

    .line 20
    .line 21
    const-string v2, "SystemChrome.systemUIChange"

    .line 22
    .line 23
    if-nez v0, :cond_0

    .line 24
    .line 25
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast p0, Lx0;

    .line 28
    .line 29
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 30
    .line 31
    filled-new-array {v0}, [Ljava/lang/Boolean;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {p0, v2, v0, v1}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast p0, Lx0;

    .line 46
    .line 47
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 48
    .line 49
    filled-new-array {v0}, [Ljava/lang/Boolean;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {p0, v2, v0, v1}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 58
    .line 59
    .line 60
    :goto_0
    return-void

    .line 61
    :pswitch_0
    check-cast p0, Lat/noah/mindy_glass/MainActivity;

    .line 62
    .line 63
    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 72
    .line 73
    const/16 v5, 0x1e

    .line 74
    .line 75
    if-lt v4, v5, :cond_1

    .line 76
    .line 77
    invoke-static {p0}, Lkm0;->c(Lat/noah/mindy_glass/MainActivity;)Landroid/view/Display;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    goto :goto_1

    .line 82
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    :goto_1
    const/4 v4, 0x0

    .line 91
    const/4 v5, 0x0

    .line 92
    if-nez p0, :cond_2

    .line 93
    .line 94
    iput v5, v3, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 95
    .line 96
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    .line 97
    .line 98
    goto/16 :goto_7

    .line 99
    .line 100
    :cond_2
    invoke-virtual {p0}, Landroid/view/Display;->getMode()Landroid/view/Display$Mode;

    .line 101
    .line 102
    .line 103
    move-result-object v6

    .line 104
    invoke-virtual {p0}, Landroid/view/Display;->getSupportedModes()[Landroid/view/Display$Mode;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 109
    .line 110
    .line 111
    new-instance v7, Ljava/util/ArrayList;

    .line 112
    .line 113
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 114
    .line 115
    .line 116
    array-length v8, p0

    .line 117
    move v9, v5

    .line 118
    :goto_2
    if-ge v9, v8, :cond_4

    .line 119
    .line 120
    aget-object v10, p0, v9

    .line 121
    .line 122
    invoke-virtual {v10}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    .line 123
    .line 124
    .line 125
    move-result v11

    .line 126
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getPhysicalWidth()I

    .line 127
    .line 128
    .line 129
    move-result v12

    .line 130
    if-ne v11, v12, :cond_3

    .line 131
    .line 132
    invoke-virtual {v10}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    .line 133
    .line 134
    .line 135
    move-result v11

    .line 136
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getPhysicalHeight()I

    .line 137
    .line 138
    .line 139
    move-result v12

    .line 140
    if-ne v11, v12, :cond_3

    .line 141
    .line 142
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 143
    .line 144
    .line 145
    :cond_3
    add-int/lit8 v9, v9, 0x1

    .line 146
    .line 147
    goto :goto_2

    .line 148
    :cond_4
    if-gtz v2, :cond_9

    .line 149
    .line 150
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 151
    .line 152
    .line 153
    move-result-object p0

    .line 154
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 155
    .line 156
    .line 157
    move-result v6

    .line 158
    if-nez v6, :cond_5

    .line 159
    .line 160
    goto :goto_3

    .line 161
    :cond_5
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 166
    .line 167
    .line 168
    move-result v6

    .line 169
    if-nez v6, :cond_6

    .line 170
    .line 171
    goto :goto_3

    .line 172
    :cond_6
    move-object v6, v1

    .line 173
    check-cast v6, Landroid/view/Display$Mode;

    .line 174
    .line 175
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    .line 176
    .line 177
    .line 178
    move-result v6

    .line 179
    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v7

    .line 183
    move-object v8, v7

    .line 184
    check-cast v8, Landroid/view/Display$Mode;

    .line 185
    .line 186
    invoke-virtual {v8}, Landroid/view/Display$Mode;->getRefreshRate()F

    .line 187
    .line 188
    .line 189
    move-result v8

    .line 190
    invoke-static {v6, v8}, Ljava/lang/Float;->compare(FF)I

    .line 191
    .line 192
    .line 193
    move-result v9

    .line 194
    if-gez v9, :cond_8

    .line 195
    .line 196
    move-object v1, v7

    .line 197
    move v6, v8

    .line 198
    :cond_8
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 199
    .line 200
    .line 201
    move-result v7

    .line 202
    if-nez v7, :cond_7

    .line 203
    .line 204
    :goto_3
    check-cast v1, Landroid/view/Display$Mode;

    .line 205
    .line 206
    goto :goto_5

    .line 207
    :cond_9
    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 208
    .line 209
    .line 210
    move-result-object p0

    .line 211
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 212
    .line 213
    .line 214
    move-result v6

    .line 215
    if-nez v6, :cond_a

    .line 216
    .line 217
    goto :goto_4

    .line 218
    :cond_a
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v1

    .line 222
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 223
    .line 224
    .line 225
    move-result v6

    .line 226
    if-nez v6, :cond_b

    .line 227
    .line 228
    goto :goto_4

    .line 229
    :cond_b
    move-object v6, v1

    .line 230
    check-cast v6, Landroid/view/Display$Mode;

    .line 231
    .line 232
    invoke-virtual {v6}, Landroid/view/Display$Mode;->getRefreshRate()F

    .line 233
    .line 234
    .line 235
    move-result v6

    .line 236
    int-to-float v7, v2

    .line 237
    sub-float/2addr v6, v7

    .line 238
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    .line 239
    .line 240
    .line 241
    move-result v6

    .line 242
    :cond_c
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    move-result-object v8

    .line 246
    move-object v9, v8

    .line 247
    check-cast v9, Landroid/view/Display$Mode;

    .line 248
    .line 249
    invoke-virtual {v9}, Landroid/view/Display$Mode;->getRefreshRate()F

    .line 250
    .line 251
    .line 252
    move-result v9

    .line 253
    sub-float/2addr v9, v7

    .line 254
    invoke-static {v9}, Ljava/lang/Math;->abs(F)F

    .line 255
    .line 256
    .line 257
    move-result v9

    .line 258
    invoke-static {v6, v9}, Ljava/lang/Float;->compare(FF)I

    .line 259
    .line 260
    .line 261
    move-result v10

    .line 262
    if-lez v10, :cond_d

    .line 263
    .line 264
    move-object v1, v8

    .line 265
    move v6, v9

    .line 266
    :cond_d
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 267
    .line 268
    .line 269
    move-result v8

    .line 270
    if-nez v8, :cond_c

    .line 271
    .line 272
    :goto_4
    check-cast v1, Landroid/view/Display$Mode;

    .line 273
    .line 274
    :goto_5
    if-eqz v1, :cond_e

    .line 275
    .line 276
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    .line 277
    .line 278
    .line 279
    move-result p0

    .line 280
    goto :goto_6

    .line 281
    :cond_e
    move p0, v5

    .line 282
    :goto_6
    iput p0, v3, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 283
    .line 284
    if-eqz v1, :cond_f

    .line 285
    .line 286
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getRefreshRate()F

    .line 287
    .line 288
    .line 289
    move-result v4

    .line 290
    :cond_f
    iput v4, v3, Landroid/view/WindowManager$LayoutParams;->preferredRefreshRate:F

    .line 291
    .line 292
    :goto_7
    invoke-virtual {v0, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 293
    .line 294
    .line 295
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 296
    .line 297
    const/16 v1, 0x23

    .line 298
    .line 299
    if-lt p0, v1, :cond_11

    .line 300
    .line 301
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 302
    .line 303
    .line 304
    move-result-object p0

    .line 305
    const-string v1, "setFrameRatePowerSavingsBalanced"

    .line 306
    .line 307
    const/4 v3, 0x1

    .line 308
    new-array v4, v3, [Ljava/lang/Class;

    .line 309
    .line 310
    sget-object v6, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    .line 311
    .line 312
    aput-object v6, v4, v5

    .line 313
    .line 314
    invoke-virtual {p0, v1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 315
    .line 316
    .line 317
    move-result-object p0

    .line 318
    new-array v1, v3, [Ljava/lang/Object;

    .line 319
    .line 320
    if-gt v3, v2, :cond_10

    .line 321
    .line 322
    const/16 v4, 0x3d

    .line 323
    .line 324
    if-ge v2, v4, :cond_10

    .line 325
    .line 326
    goto :goto_8

    .line 327
    :cond_10
    move v3, v5

    .line 328
    :goto_8
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 329
    .line 330
    .line 331
    move-result-object v2

    .line 332
    aput-object v2, v1, v5

    .line 333
    .line 334
    invoke-virtual {p0, v0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 335
    .line 336
    .line 337
    :catch_0
    :cond_11
    return-void

    .line 338
    :pswitch_1
    check-cast p0, Lqd;

    .line 339
    .line 340
    invoke-virtual {p0, v2}, Lqd;->a(I)V

    .line 341
    .line 342
    .line 343
    return-void

    .line 344
    :pswitch_2
    check-cast p0, Ljava/lang/Runnable;

    .line 345
    .line 346
    invoke-static {v2}, Landroid/os/Process;->setThreadPriority(I)V

    .line 347
    .line 348
    .line 349
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 350
    .line 351
    .line 352
    return-void

    .line 353
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
