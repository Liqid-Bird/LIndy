.class public final Lat/noah/mindy_glass/LindyLessonWidget;
.super Ldm0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:Ljava/lang/String;

.field public final f:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ldm0;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "lindy_w_lesson"

    .line 5
    .line 6
    iput-object v0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->b:Ljava/lang/String;

    .line 7
    .line 8
    const/16 v0, 0x96

    .line 9
    .line 10
    iput v0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->c:I

    .line 11
    .line 12
    iput v0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->d:I

    .line 13
    .line 14
    const-string v0, "tab:untis"

    .line 15
    .line 16
    iput-object v0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->e:Ljava/lang/String;

    .line 17
    .line 18
    const/16 v0, 0x2d

    .line 19
    .line 20
    iput v0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->f:I

    .line 21
    .line 22
    return-void
.end method

.method public static k(JJ)Z
    .locals 1

    .line 1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0, p2, p3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x1

    .line 16
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    invoke-virtual {p0, p1}, Ljava/util/Calendar;->get(I)I

    .line 21
    .line 22
    .line 23
    move-result p3

    .line 24
    if-ne p2, p3, :cond_0

    .line 25
    .line 26
    const/4 p2, 0x6

    .line 27
    invoke-virtual {v0, p2}, Ljava/util/Calendar;->get(I)I

    .line 28
    .line 29
    .line 30
    move-result p3

    .line 31
    invoke-virtual {p0, p2}, Ljava/util/Calendar;->get(I)I

    .line 32
    .line 33
    .line 34
    move-result p0

    .line 35
    if-ne p3, p0, :cond_0

    .line 36
    .line 37
    return p1

    .line 38
    :cond_0
    const/4 p0, 0x0

    .line 39
    return p0
.end method


# virtual methods
.method public final b(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;I)V
    .locals 22

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    const-string v2, "lessons"

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 14
    .line 15
    .line 16
    move-result-wide v4

    .line 17
    const-string v6, "e"

    .line 18
    .line 19
    const-string v7, "s"

    .line 20
    .line 21
    if-eqz v2, :cond_6

    .line 22
    .line 23
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    .line 24
    .line 25
    .line 26
    move-result v12

    .line 27
    const-wide v9, 0x7fffffffffffffffL

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    const/4 v13, 0x0

    .line 33
    const/4 v14, 0x0

    .line 34
    const/4 v15, 0x0

    .line 35
    const-wide v16, 0x7fffffffffffffffL

    .line 36
    .line 37
    .line 38
    .line 39
    .line 40
    :goto_0
    if-ge v13, v12, :cond_5

    .line 41
    .line 42
    invoke-virtual {v2, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 43
    .line 44
    .line 45
    move-result-object v11

    .line 46
    if-nez v11, :cond_0

    .line 47
    .line 48
    move-object/from16 v20, v2

    .line 49
    .line 50
    goto :goto_2

    .line 51
    :cond_0
    move-wide/from16 v18, v9

    .line 52
    .line 53
    const-wide/16 v8, 0x0

    .line 54
    .line 55
    move-object v10, v2

    .line 56
    invoke-virtual {v11, v7, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 57
    .line 58
    .line 59
    move-result-wide v2

    .line 60
    invoke-virtual {v11, v6, v8, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 61
    .line 62
    .line 63
    move-result-wide v8

    .line 64
    cmp-long v20, v2, v4

    .line 65
    .line 66
    if-gtz v20, :cond_1

    .line 67
    .line 68
    cmp-long v21, v4, v8

    .line 69
    .line 70
    if-gez v21, :cond_1

    .line 71
    .line 72
    if-nez v14, :cond_1

    .line 73
    .line 74
    move-object v14, v11

    .line 75
    :cond_1
    if-lez v20, :cond_2

    .line 76
    .line 77
    if-nez v15, :cond_2

    .line 78
    .line 79
    move-object v15, v11

    .line 80
    :cond_2
    if-lez v20, :cond_3

    .line 81
    .line 82
    move-object/from16 v20, v10

    .line 83
    .line 84
    move-wide/from16 v10, v18

    .line 85
    .line 86
    invoke-static {v10, v11, v2, v3}, Ljava/lang/Math;->min(JJ)J

    .line 87
    .line 88
    .line 89
    move-result-wide v2

    .line 90
    goto :goto_1

    .line 91
    :cond_3
    move-object/from16 v20, v10

    .line 92
    .line 93
    move-wide/from16 v10, v18

    .line 94
    .line 95
    move-wide v2, v10

    .line 96
    :goto_1
    cmp-long v10, v8, v4

    .line 97
    .line 98
    if-lez v10, :cond_4

    .line 99
    .line 100
    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->min(JJ)J

    .line 101
    .line 102
    .line 103
    move-result-wide v9

    .line 104
    goto :goto_2

    .line 105
    :cond_4
    move-wide v9, v2

    .line 106
    :goto_2
    add-int/lit8 v13, v13, 0x1

    .line 107
    .line 108
    move-object/from16 v3, p3

    .line 109
    .line 110
    move-object/from16 v2, v20

    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_5
    move-wide v10, v9

    .line 114
    move-wide v9, v10

    .line 115
    :goto_3
    move-object/from16 v20, v2

    .line 116
    .line 117
    goto :goto_4

    .line 118
    :cond_6
    const-wide v16, 0x7fffffffffffffffL

    .line 119
    .line 120
    .line 121
    .line 122
    .line 123
    move-wide/from16 v9, v16

    .line 124
    .line 125
    const/4 v14, 0x0

    .line 126
    const/4 v15, 0x0

    .line 127
    goto :goto_3

    .line 128
    :goto_4
    cmp-long v2, v9, v16

    .line 129
    .line 130
    const/4 v8, 0x1

    .line 131
    if-eqz v2, :cond_a

    .line 132
    .line 133
    const-class v2, Landroid/app/AlarmManager;

    .line 134
    .line 135
    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v2

    .line 139
    check-cast v2, Landroid/app/AlarmManager;

    .line 140
    .line 141
    if-nez v2, :cond_7

    .line 142
    .line 143
    goto :goto_6

    .line 144
    :cond_7
    new-instance v3, Landroid/content/Intent;

    .line 145
    .line 146
    const-class v11, Lat/noah/mindy_glass/LindyBriefReceiver;

    .line 147
    .line 148
    invoke-direct {v3, v0, v11}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 149
    .line 150
    .line 151
    const-string v11, "at.noah.mindy_glass.LESSONW"

    .line 152
    .line 153
    invoke-virtual {v3, v11}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 154
    .line 155
    .line 156
    move-result-object v3

    .line 157
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    .line 159
    .line 160
    const/16 v11, 0xfa3

    .line 161
    .line 162
    const/high16 v12, 0xc000000

    .line 163
    .line 164
    invoke-static {v0, v11, v3, v12}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 165
    .line 166
    .line 167
    move-result-object v3

    .line 168
    const-wide/16 v11, 0x1f4

    .line 169
    .line 170
    add-long/2addr v9, v11

    .line 171
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 172
    .line 173
    const/16 v12, 0x1f

    .line 174
    .line 175
    if-lt v11, v12, :cond_9

    .line 176
    .line 177
    invoke-static {v2}, Lk0;->w(Landroid/app/AlarmManager;)Z

    .line 178
    .line 179
    .line 180
    move-result v11

    .line 181
    if-eqz v11, :cond_8

    .line 182
    .line 183
    goto :goto_5

    .line 184
    :cond_8
    invoke-virtual {v2, v8, v9, v10, v3}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 185
    .line 186
    .line 187
    goto :goto_6

    .line 188
    :cond_9
    :goto_5
    invoke-virtual {v2, v8, v9, v10, v3}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 189
    .line 190
    .line 191
    :cond_a
    :goto_6
    if-nez v14, :cond_b

    .line 192
    .line 193
    move-object v2, v15

    .line 194
    goto :goto_7

    .line 195
    :cond_b
    move-object v2, v14

    .line 196
    :goto_7
    if-nez v2, :cond_d

    .line 197
    .line 198
    if-nez v20, :cond_c

    .line 199
    .line 200
    const-string v2, "LUntis in LIndy verbinden"

    .line 201
    .line 202
    goto :goto_8

    .line 203
    :cond_c
    const-string v2, "Keine Stunden in den n\u00e4chsten Tagen"

    .line 204
    .line 205
    :goto_8
    invoke-static {v0, v1, v2}, Ldm0;->h(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    return-void

    .line 209
    :cond_d
    if-eqz v14, :cond_e

    .line 210
    .line 211
    move v9, v8

    .line 212
    goto :goto_9

    .line 213
    :cond_e
    const/4 v9, 0x0

    .line 214
    :goto_9
    if-eqz v9, :cond_f

    .line 215
    .line 216
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 217
    .line 218
    .line 219
    move-result-wide v6

    .line 220
    goto :goto_a

    .line 221
    :cond_f
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 222
    .line 223
    .line 224
    move-result-wide v6

    .line 225
    :goto_a
    const-string v3, "title"

    .line 226
    .line 227
    invoke-static {v0, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 228
    .line 229
    .line 230
    move-result v3

    .line 231
    if-eqz v9, :cond_10

    .line 232
    .line 233
    const-string v10, "Jetzt"

    .line 234
    .line 235
    goto :goto_c

    .line 236
    :cond_10
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 237
    .line 238
    .line 239
    move-result-object v10

    .line 240
    invoke-virtual {v10, v4, v5}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 241
    .line 242
    .line 243
    const/4 v11, 0x6

    .line 244
    invoke-virtual {v10, v11, v8}, Ljava/util/Calendar;->add(II)V

    .line 245
    .line 246
    .line 247
    invoke-virtual {v10}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 248
    .line 249
    .line 250
    move-result-wide v10

    .line 251
    invoke-static {v6, v7, v10, v11}, Lat/noah/mindy_glass/LindyLessonWidget;->k(JJ)Z

    .line 252
    .line 253
    .line 254
    move-result v10

    .line 255
    if-eqz v10, :cond_11

    .line 256
    .line 257
    const-string v10, "Morgen"

    .line 258
    .line 259
    goto :goto_b

    .line 260
    :cond_11
    new-instance v10, Ljava/text/SimpleDateFormat;

    .line 261
    .line 262
    const-string v11, "EE d.M."

    .line 263
    .line 264
    sget-object v12, Ljava/util/Locale;->GERMANY:Ljava/util/Locale;

    .line 265
    .line 266
    invoke-direct {v10, v11, v12}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 267
    .line 268
    .line 269
    new-instance v11, Ljava/util/Date;

    .line 270
    .line 271
    invoke-direct {v11, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 272
    .line 273
    .line 274
    invoke-virtual {v10, v11}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object v10

    .line 278
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 279
    .line 280
    .line 281
    :goto_b
    const-string v11, "N\u00e4chste Stunde \u00b7 "

    .line 282
    .line 283
    invoke-virtual {v11, v10}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 284
    .line 285
    .line 286
    move-result-object v10

    .line 287
    :goto_c
    invoke-virtual {v1, v3, v10}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 288
    .line 289
    .line 290
    const-string v3, "tk"

    .line 291
    .line 292
    invoke-static {v0, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 293
    .line 294
    .line 295
    move-result v3

    .line 296
    const-string v10, "n"

    .line 297
    .line 298
    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object v11

    .line 302
    invoke-virtual {v1, v3, v11}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 303
    .line 304
    .line 305
    const-string v3, "r"

    .line 306
    .line 307
    const-string v11, ""

    .line 308
    .line 309
    invoke-virtual {v2, v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v2

    .line 313
    const-string v3, "tn"

    .line 314
    .line 315
    invoke-static {v0, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 316
    .line 317
    .line 318
    move-result v12

    .line 319
    invoke-virtual {v1, v12, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 320
    .line 321
    .line 322
    invoke-static {v0, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 323
    .line 324
    .line 325
    move-result v3

    .line 326
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 327
    .line 328
    .line 329
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 330
    .line 331
    .line 332
    move-result v2

    .line 333
    const/16 v12, 0x8

    .line 334
    .line 335
    if-nez v2, :cond_12

    .line 336
    .line 337
    move v2, v12

    .line 338
    goto :goto_d

    .line 339
    :cond_12
    const/4 v2, 0x0

    .line 340
    :goto_d
    invoke-virtual {v1, v3, v2}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 341
    .line 342
    .line 343
    invoke-static/range {p3 .. p3}, Lhf2;->a(Lorg/json/JSONObject;)I

    .line 344
    .line 345
    .line 346
    move-result v2

    .line 347
    invoke-static {v2}, Lhf2;->c(I)I

    .line 348
    .line 349
    .line 350
    move-result v13

    .line 351
    const-string v3, "tcb"

    .line 352
    .line 353
    invoke-static {v0, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 354
    .line 355
    .line 356
    move-result v14

    .line 357
    const-string v8, "setColorFilter"

    .line 358
    .line 359
    invoke-virtual {v1, v14, v8, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 360
    .line 361
    .line 362
    invoke-static {v0, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 363
    .line 364
    .line 365
    move-result v2

    .line 366
    const/16 v3, 0x30

    .line 367
    .line 368
    invoke-static {v0, v3}, Lhf2;->d(Landroid/content/Context;I)Landroid/app/PendingIntent;

    .line 369
    .line 370
    .line 371
    move-result-object v3

    .line 372
    invoke-virtual {v1, v2, v3}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 373
    .line 374
    .line 375
    invoke-static {v6, v7, v4, v5}, Lat/noah/mindy_glass/LindyLessonWidget;->k(JJ)Z

    .line 376
    .line 377
    .line 378
    move-result v2

    .line 379
    const-string v3, "tch"

    .line 380
    .line 381
    const-string v8, "tc"

    .line 382
    .line 383
    if-eqz v2, :cond_14

    .line 384
    .line 385
    invoke-static {v0, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 386
    .line 387
    .line 388
    move-result v2

    .line 389
    invoke-static {v0, v8}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 390
    .line 391
    .line 392
    move-result v3

    .line 393
    invoke-virtual {v1, v3, v12}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 394
    .line 395
    .line 396
    const/4 v3, 0x0

    .line 397
    invoke-virtual {v1, v2, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 398
    .line 399
    .line 400
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 401
    .line 402
    .line 403
    move-result-wide v18

    .line 404
    sub-long/2addr v6, v4

    .line 405
    add-long v3, v6, v18

    .line 406
    .line 407
    if-eqz v9, :cond_13

    .line 408
    .line 409
    const-string v5, "noch %s"

    .line 410
    .line 411
    goto :goto_e

    .line 412
    :cond_13
    const-string v5, "in %s"

    .line 413
    .line 414
    :goto_e
    const/4 v6, 0x1

    .line 415
    invoke-virtual/range {v1 .. v6}, Landroid/widget/RemoteViews;->setChronometer(IJLjava/lang/String;Z)V

    .line 416
    .line 417
    .line 418
    const/4 v3, 0x1

    .line 419
    invoke-virtual {v1, v2, v3}, Landroid/widget/RemoteViews;->setChronometerCountDown(IZ)V

    .line 420
    .line 421
    .line 422
    invoke-virtual {v1, v2, v13}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 423
    .line 424
    .line 425
    const/4 v3, 0x0

    .line 426
    goto :goto_f

    .line 427
    :cond_14
    invoke-static {v0, v3}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 428
    .line 429
    .line 430
    move-result v2

    .line 431
    invoke-virtual {v1, v2, v12}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 432
    .line 433
    .line 434
    invoke-static {v0, v8}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 435
    .line 436
    .line 437
    move-result v2

    .line 438
    const/4 v3, 0x0

    .line 439
    invoke-virtual {v1, v2, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 440
    .line 441
    .line 442
    invoke-static {v0, v8}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 443
    .line 444
    .line 445
    move-result v2

    .line 446
    new-instance v4, Ljava/text/SimpleDateFormat;

    .line 447
    .line 448
    const-string v5, "HH:mm"

    .line 449
    .line 450
    sget-object v14, Ljava/util/Locale;->GERMANY:Ljava/util/Locale;

    .line 451
    .line 452
    invoke-direct {v4, v5, v14}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 453
    .line 454
    .line 455
    new-instance v5, Ljava/util/Date;

    .line 456
    .line 457
    invoke-direct {v5, v6, v7}, Ljava/util/Date;-><init>(J)V

    .line 458
    .line 459
    .line 460
    invoke-virtual {v4, v5}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 461
    .line 462
    .line 463
    move-result-object v4

    .line 464
    new-instance v5, Ljava/lang/StringBuilder;

    .line 465
    .line 466
    const-string v6, "ab "

    .line 467
    .line 468
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 469
    .line 470
    .line 471
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 472
    .line 473
    .line 474
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 475
    .line 476
    .line 477
    move-result-object v4

    .line 478
    invoke-virtual {v1, v2, v4}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 479
    .line 480
    .line 481
    invoke-static {v0, v8}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 482
    .line 483
    .line 484
    move-result v2

    .line 485
    invoke-virtual {v1, v2, v13}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 486
    .line 487
    .line 488
    :goto_f
    if-eqz v9, :cond_15

    .line 489
    .line 490
    move-object v9, v15

    .line 491
    goto :goto_10

    .line 492
    :cond_15
    const/4 v9, 0x0

    .line 493
    :goto_10
    const-string v2, "t2"

    .line 494
    .line 495
    invoke-static {v0, v2}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 496
    .line 497
    .line 498
    move-result v4

    .line 499
    if-eqz v9, :cond_16

    .line 500
    .line 501
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 502
    .line 503
    .line 504
    move-result-object v5

    .line 505
    const-string v6, "Danach: "

    .line 506
    .line 507
    invoke-static {v6, v5}, Lgp;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 508
    .line 509
    .line 510
    move-result-object v11

    .line 511
    :cond_16
    invoke-virtual {v1, v4, v11}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 512
    .line 513
    .line 514
    invoke-static {v0, v2}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 515
    .line 516
    .line 517
    move-result v0

    .line 518
    if-eqz v9, :cond_17

    .line 519
    .line 520
    const/16 v2, 0x82

    .line 521
    .line 522
    move/from16 v4, p4

    .line 523
    .line 524
    if-lt v4, v2, :cond_17

    .line 525
    .line 526
    move v8, v3

    .line 527
    goto :goto_11

    .line 528
    :cond_17
    move v8, v12

    .line 529
    :goto_11
    invoke-virtual {v1, v0, v8}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 530
    .line 531
    .line 532
    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->e:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->d:I

    .line 2
    .line 3
    return p0
.end method

.method public final e()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->c:I

    .line 2
    .line 3
    return p0
.end method

.method public final f()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->b:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final g()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyLessonWidget;->f:I

    .line 2
    .line 3
    return p0
.end method
