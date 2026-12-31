.class public abstract Lkr0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Lcom/google/mlkit/vision/barcode/common/Barcode$Email;)Ljava/util/Map;
    .locals 5

    .line 1
    invoke-virtual {p0}, Lcom/google/mlkit/vision/barcode/common/Barcode$Email;->getAddress()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lbv0;

    .line 6
    .line 7
    const-string v2, "address"

    .line 8
    .line 9
    invoke-direct {v1, v2, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/google/mlkit/vision/barcode/common/Barcode$Email;->getBody()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    new-instance v2, Lbv0;

    .line 17
    .line 18
    const-string v3, "body"

    .line 19
    .line 20
    invoke-direct {v2, v3, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0}, Lcom/google/mlkit/vision/barcode/common/Barcode$Email;->getSubject()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    new-instance v3, Lbv0;

    .line 28
    .line 29
    const-string v4, "subject"

    .line 30
    .line 31
    invoke-direct {v3, v4, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0}, Lcom/google/mlkit/vision/barcode/common/Barcode$Email;->getType()I

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    new-instance v0, Lbv0;

    .line 43
    .line 44
    const-string v4, "type"

    .line 45
    .line 46
    invoke-direct {v0, v4, p0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    filled-new-array {v1, v2, v3, v0}, [Lbv0;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-static {p0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    return-object p0
.end method

.method public static final b(Lcom/google/mlkit/vision/barcode/common/Barcode$Phone;)Ljava/util/Map;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/google/mlkit/vision/barcode/common/Barcode$Phone;->getNumber()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lbv0;

    .line 6
    .line 7
    const-string v2, "number"

    .line 8
    .line 9
    invoke-direct {v1, v2, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0}, Lcom/google/mlkit/vision/barcode/common/Barcode$Phone;->getType()I

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    new-instance v0, Lbv0;

    .line 21
    .line 22
    const-string v2, "type"

    .line 23
    .line 24
    invoke-direct {v0, v2, p0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    filled-new-array {v1, v0}, [Lbv0;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-static {p0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0
.end method

.method public static final c(Lcom/google/mlkit/vision/barcode/common/Barcode;)Ljava/util/Map;
    .locals 33

    .line 1
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getCalendarEvent()Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarEvent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_2

    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarEvent;->getDescription()Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    new-instance v3, Lbv0;

    .line 12
    .line 13
    const-string v4, "description"

    .line 14
    .line 15
    invoke-direct {v3, v4, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarEvent;->getEnd()Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarDateTime;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    if-eqz v2, :cond_0

    .line 23
    .line 24
    invoke-virtual {v2}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarDateTime;->getRawValue()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    const/4 v2, 0x0

    .line 30
    :goto_0
    new-instance v4, Lbv0;

    .line 31
    .line 32
    const-string v5, "end"

    .line 33
    .line 34
    invoke-direct {v4, v5, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarEvent;->getLocation()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    new-instance v5, Lbv0;

    .line 42
    .line 43
    const-string v6, "location"

    .line 44
    .line 45
    invoke-direct {v5, v6, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarEvent;->getOrganizer()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    new-instance v6, Lbv0;

    .line 53
    .line 54
    const-string v7, "organizer"

    .line 55
    .line 56
    invoke-direct {v6, v7, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarEvent;->getStart()Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarDateTime;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    if-eqz v2, :cond_1

    .line 64
    .line 65
    invoke-virtual {v2}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarDateTime;->getRawValue()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    goto :goto_1

    .line 70
    :cond_1
    const/4 v2, 0x0

    .line 71
    :goto_1
    new-instance v7, Lbv0;

    .line 72
    .line 73
    const-string v8, "start"

    .line 74
    .line 75
    invoke-direct {v7, v8, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarEvent;->getStatus()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    new-instance v8, Lbv0;

    .line 83
    .line 84
    const-string v9, "status"

    .line 85
    .line 86
    invoke-direct {v8, v9, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$CalendarEvent;->getSummary()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    new-instance v9, Lbv0;

    .line 94
    .line 95
    const-string v2, "summary"

    .line 96
    .line 97
    invoke-direct {v9, v2, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    filled-new-array/range {v3 .. v9}, [Lbv0;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    goto :goto_2

    .line 109
    :cond_2
    const/4 v0, 0x0

    .line 110
    :goto_2
    new-instance v2, Lbv0;

    .line 111
    .line 112
    const-string v3, "calendarEvent"

    .line 113
    .line 114
    invoke-direct {v2, v3, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getContactInfo()Lcom/google/mlkit/vision/barcode/common/Barcode$ContactInfo;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    const-string v3, "title"

    .line 122
    .line 123
    const-string v4, "type"

    .line 124
    .line 125
    const/4 v5, 0x0

    .line 126
    if-eqz v0, :cond_8

    .line 127
    .line 128
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$ContactInfo;->getAddresses()Ljava/util/List;

    .line 129
    .line 130
    .line 131
    move-result-object v6

    .line 132
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 133
    .line 134
    .line 135
    new-instance v7, Ljava/util/ArrayList;

    .line 136
    .line 137
    invoke-static {v6}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 138
    .line 139
    .line 140
    move-result v8

    .line 141
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 142
    .line 143
    .line 144
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 145
    .line 146
    .line 147
    move-result-object v6

    .line 148
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 149
    .line 150
    .line 151
    move-result v8

    .line 152
    if-eqz v8, :cond_4

    .line 153
    .line 154
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v8

    .line 158
    check-cast v8, Lcom/google/mlkit/vision/barcode/common/Barcode$Address;

    .line 159
    .line 160
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    invoke-virtual {v8}, Lcom/google/mlkit/vision/barcode/common/Barcode$Address;->getAddressLines()[Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object v9

    .line 167
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 168
    .line 169
    .line 170
    new-instance v10, Ljava/util/ArrayList;

    .line 171
    .line 172
    array-length v11, v9

    .line 173
    invoke-direct {v10, v11}, Ljava/util/ArrayList;-><init>(I)V

    .line 174
    .line 175
    .line 176
    array-length v11, v9

    .line 177
    move v12, v5

    .line 178
    :goto_4
    if-ge v12, v11, :cond_3

    .line 179
    .line 180
    aget-object v13, v9, v12

    .line 181
    .line 182
    invoke-virtual {v13}, Ljava/lang/String;->toString()Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v13

    .line 186
    invoke-virtual {v10, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    add-int/lit8 v12, v12, 0x1

    .line 190
    .line 191
    goto :goto_4

    .line 192
    :cond_3
    new-instance v9, Lbv0;

    .line 193
    .line 194
    const-string v11, "addressLines"

    .line 195
    .line 196
    invoke-direct {v9, v11, v10}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {v8}, Lcom/google/mlkit/vision/barcode/common/Barcode$Address;->getType()I

    .line 200
    .line 201
    .line 202
    move-result v8

    .line 203
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 204
    .line 205
    .line 206
    move-result-object v8

    .line 207
    new-instance v10, Lbv0;

    .line 208
    .line 209
    invoke-direct {v10, v4, v8}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 210
    .line 211
    .line 212
    filled-new-array {v9, v10}, [Lbv0;

    .line 213
    .line 214
    .line 215
    move-result-object v8

    .line 216
    invoke-static {v8}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 217
    .line 218
    .line 219
    move-result-object v8

    .line 220
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 221
    .line 222
    .line 223
    goto :goto_3

    .line 224
    :cond_4
    new-instance v9, Lbv0;

    .line 225
    .line 226
    const-string v6, "addresses"

    .line 227
    .line 228
    invoke-direct {v9, v6, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$ContactInfo;->getEmails()Ljava/util/List;

    .line 232
    .line 233
    .line 234
    move-result-object v6

    .line 235
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    new-instance v7, Ljava/util/ArrayList;

    .line 239
    .line 240
    invoke-static {v6}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 241
    .line 242
    .line 243
    move-result v8

    .line 244
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 245
    .line 246
    .line 247
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 248
    .line 249
    .line 250
    move-result-object v6

    .line 251
    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 252
    .line 253
    .line 254
    move-result v8

    .line 255
    if-eqz v8, :cond_5

    .line 256
    .line 257
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 258
    .line 259
    .line 260
    move-result-object v8

    .line 261
    check-cast v8, Lcom/google/mlkit/vision/barcode/common/Barcode$Email;

    .line 262
    .line 263
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 264
    .line 265
    .line 266
    invoke-static {v8}, Lkr0;->a(Lcom/google/mlkit/vision/barcode/common/Barcode$Email;)Ljava/util/Map;

    .line 267
    .line 268
    .line 269
    move-result-object v8

    .line 270
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 271
    .line 272
    .line 273
    goto :goto_5

    .line 274
    :cond_5
    new-instance v10, Lbv0;

    .line 275
    .line 276
    const-string v6, "emails"

    .line 277
    .line 278
    invoke-direct {v10, v6, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$ContactInfo;->getName()Lcom/google/mlkit/vision/barcode/common/Barcode$PersonName;

    .line 282
    .line 283
    .line 284
    move-result-object v6

    .line 285
    if-eqz v6, :cond_6

    .line 286
    .line 287
    invoke-virtual {v6}, Lcom/google/mlkit/vision/barcode/common/Barcode$PersonName;->getFirst()Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v7

    .line 291
    new-instance v11, Lbv0;

    .line 292
    .line 293
    const-string v8, "first"

    .line 294
    .line 295
    invoke-direct {v11, v8, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 296
    .line 297
    .line 298
    invoke-virtual {v6}, Lcom/google/mlkit/vision/barcode/common/Barcode$PersonName;->getFormattedName()Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object v7

    .line 302
    new-instance v12, Lbv0;

    .line 303
    .line 304
    const-string v8, "formattedName"

    .line 305
    .line 306
    invoke-direct {v12, v8, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 307
    .line 308
    .line 309
    invoke-virtual {v6}, Lcom/google/mlkit/vision/barcode/common/Barcode$PersonName;->getLast()Ljava/lang/String;

    .line 310
    .line 311
    .line 312
    move-result-object v7

    .line 313
    new-instance v13, Lbv0;

    .line 314
    .line 315
    const-string v8, "last"

    .line 316
    .line 317
    invoke-direct {v13, v8, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 318
    .line 319
    .line 320
    invoke-virtual {v6}, Lcom/google/mlkit/vision/barcode/common/Barcode$PersonName;->getMiddle()Ljava/lang/String;

    .line 321
    .line 322
    .line 323
    move-result-object v7

    .line 324
    new-instance v14, Lbv0;

    .line 325
    .line 326
    const-string v8, "middle"

    .line 327
    .line 328
    invoke-direct {v14, v8, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {v6}, Lcom/google/mlkit/vision/barcode/common/Barcode$PersonName;->getPrefix()Ljava/lang/String;

    .line 332
    .line 333
    .line 334
    move-result-object v7

    .line 335
    new-instance v15, Lbv0;

    .line 336
    .line 337
    const-string v8, "prefix"

    .line 338
    .line 339
    invoke-direct {v15, v8, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 340
    .line 341
    .line 342
    invoke-virtual {v6}, Lcom/google/mlkit/vision/barcode/common/Barcode$PersonName;->getPronunciation()Ljava/lang/String;

    .line 343
    .line 344
    .line 345
    move-result-object v7

    .line 346
    new-instance v8, Lbv0;

    .line 347
    .line 348
    const-string v1, "pronunciation"

    .line 349
    .line 350
    invoke-direct {v8, v1, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 351
    .line 352
    .line 353
    invoke-virtual {v6}, Lcom/google/mlkit/vision/barcode/common/Barcode$PersonName;->getSuffix()Ljava/lang/String;

    .line 354
    .line 355
    .line 356
    move-result-object v1

    .line 357
    new-instance v6, Lbv0;

    .line 358
    .line 359
    const-string v7, "suffix"

    .line 360
    .line 361
    invoke-direct {v6, v7, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 362
    .line 363
    .line 364
    move-object/from16 v17, v6

    .line 365
    .line 366
    move-object/from16 v16, v8

    .line 367
    .line 368
    filled-new-array/range {v11 .. v17}, [Lbv0;

    .line 369
    .line 370
    .line 371
    move-result-object v1

    .line 372
    invoke-static {v1}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 373
    .line 374
    .line 375
    move-result-object v1

    .line 376
    goto :goto_6

    .line 377
    :cond_6
    const/4 v1, 0x0

    .line 378
    :goto_6
    new-instance v11, Lbv0;

    .line 379
    .line 380
    const-string v6, "name"

    .line 381
    .line 382
    invoke-direct {v11, v6, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 383
    .line 384
    .line 385
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$ContactInfo;->getOrganization()Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object v1

    .line 389
    new-instance v12, Lbv0;

    .line 390
    .line 391
    const-string v6, "organization"

    .line 392
    .line 393
    invoke-direct {v12, v6, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 394
    .line 395
    .line 396
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$ContactInfo;->getPhones()Ljava/util/List;

    .line 397
    .line 398
    .line 399
    move-result-object v1

    .line 400
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 401
    .line 402
    .line 403
    new-instance v6, Ljava/util/ArrayList;

    .line 404
    .line 405
    invoke-static {v1}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 406
    .line 407
    .line 408
    move-result v7

    .line 409
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 410
    .line 411
    .line 412
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 413
    .line 414
    .line 415
    move-result-object v1

    .line 416
    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 417
    .line 418
    .line 419
    move-result v7

    .line 420
    if-eqz v7, :cond_7

    .line 421
    .line 422
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 423
    .line 424
    .line 425
    move-result-object v7

    .line 426
    check-cast v7, Lcom/google/mlkit/vision/barcode/common/Barcode$Phone;

    .line 427
    .line 428
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 429
    .line 430
    .line 431
    invoke-static {v7}, Lkr0;->b(Lcom/google/mlkit/vision/barcode/common/Barcode$Phone;)Ljava/util/Map;

    .line 432
    .line 433
    .line 434
    move-result-object v7

    .line 435
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 436
    .line 437
    .line 438
    goto :goto_7

    .line 439
    :cond_7
    new-instance v13, Lbv0;

    .line 440
    .line 441
    const-string v1, "phones"

    .line 442
    .line 443
    invoke-direct {v13, v1, v6}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 444
    .line 445
    .line 446
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$ContactInfo;->getTitle()Ljava/lang/String;

    .line 447
    .line 448
    .line 449
    move-result-object v1

    .line 450
    new-instance v14, Lbv0;

    .line 451
    .line 452
    invoke-direct {v14, v3, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 453
    .line 454
    .line 455
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$ContactInfo;->getUrls()Ljava/util/List;

    .line 456
    .line 457
    .line 458
    move-result-object v0

    .line 459
    new-instance v15, Lbv0;

    .line 460
    .line 461
    const-string v1, "urls"

    .line 462
    .line 463
    invoke-direct {v15, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 464
    .line 465
    .line 466
    filled-new-array/range {v9 .. v15}, [Lbv0;

    .line 467
    .line 468
    .line 469
    move-result-object v0

    .line 470
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 471
    .line 472
    .line 473
    move-result-object v0

    .line 474
    goto :goto_8

    .line 475
    :cond_8
    const/4 v0, 0x0

    .line 476
    :goto_8
    new-instance v1, Lbv0;

    .line 477
    .line 478
    const-string v6, "contactInfo"

    .line 479
    .line 480
    invoke-direct {v1, v6, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 481
    .line 482
    .line 483
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getCornerPoints()[Landroid/graphics/Point;

    .line 484
    .line 485
    .line 486
    move-result-object v0

    .line 487
    if-eqz v0, :cond_9

    .line 488
    .line 489
    new-instance v6, Ljava/util/ArrayList;

    .line 490
    .line 491
    array-length v7, v0

    .line 492
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 493
    .line 494
    .line 495
    array-length v7, v0

    .line 496
    :goto_9
    if-ge v5, v7, :cond_a

    .line 497
    .line 498
    aget-object v8, v0, v5

    .line 499
    .line 500
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 501
    .line 502
    .line 503
    iget v9, v8, Landroid/graphics/Point;->x:I

    .line 504
    .line 505
    int-to-double v9, v9

    .line 506
    invoke-static {v9, v10}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 507
    .line 508
    .line 509
    move-result-object v9

    .line 510
    new-instance v10, Lbv0;

    .line 511
    .line 512
    const-string v11, "x"

    .line 513
    .line 514
    invoke-direct {v10, v11, v9}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 515
    .line 516
    .line 517
    iget v8, v8, Landroid/graphics/Point;->y:I

    .line 518
    .line 519
    int-to-double v8, v8

    .line 520
    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 521
    .line 522
    .line 523
    move-result-object v8

    .line 524
    new-instance v9, Lbv0;

    .line 525
    .line 526
    const-string v11, "y"

    .line 527
    .line 528
    invoke-direct {v9, v11, v8}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 529
    .line 530
    .line 531
    filled-new-array {v10, v9}, [Lbv0;

    .line 532
    .line 533
    .line 534
    move-result-object v8

    .line 535
    invoke-static {v8}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 536
    .line 537
    .line 538
    move-result-object v8

    .line 539
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 540
    .line 541
    .line 542
    add-int/lit8 v5, v5, 0x1

    .line 543
    .line 544
    goto :goto_9

    .line 545
    :cond_9
    const/4 v6, 0x0

    .line 546
    :cond_a
    new-instance v0, Lbv0;

    .line 547
    .line 548
    const-string v5, "corners"

    .line 549
    .line 550
    invoke-direct {v0, v5, v6}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 551
    .line 552
    .line 553
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getDisplayValue()Ljava/lang/String;

    .line 554
    .line 555
    .line 556
    move-result-object v5

    .line 557
    new-instance v6, Lbv0;

    .line 558
    .line 559
    const-string v7, "displayValue"

    .line 560
    .line 561
    invoke-direct {v6, v7, v5}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 562
    .line 563
    .line 564
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getDriverLicense()Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;

    .line 565
    .line 566
    .line 567
    move-result-object v5

    .line 568
    if-eqz v5, :cond_b

    .line 569
    .line 570
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getAddressCity()Ljava/lang/String;

    .line 571
    .line 572
    .line 573
    move-result-object v7

    .line 574
    new-instance v8, Lbv0;

    .line 575
    .line 576
    const-string v9, "addressCity"

    .line 577
    .line 578
    invoke-direct {v8, v9, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 579
    .line 580
    .line 581
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getAddressState()Ljava/lang/String;

    .line 582
    .line 583
    .line 584
    move-result-object v7

    .line 585
    new-instance v9, Lbv0;

    .line 586
    .line 587
    const-string v10, "addressState"

    .line 588
    .line 589
    invoke-direct {v9, v10, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 590
    .line 591
    .line 592
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getAddressStreet()Ljava/lang/String;

    .line 593
    .line 594
    .line 595
    move-result-object v7

    .line 596
    new-instance v10, Lbv0;

    .line 597
    .line 598
    const-string v11, "addressStreet"

    .line 599
    .line 600
    invoke-direct {v10, v11, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 601
    .line 602
    .line 603
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getAddressZip()Ljava/lang/String;

    .line 604
    .line 605
    .line 606
    move-result-object v7

    .line 607
    new-instance v11, Lbv0;

    .line 608
    .line 609
    const-string v12, "addressZip"

    .line 610
    .line 611
    invoke-direct {v11, v12, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 612
    .line 613
    .line 614
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getBirthDate()Ljava/lang/String;

    .line 615
    .line 616
    .line 617
    move-result-object v7

    .line 618
    new-instance v12, Lbv0;

    .line 619
    .line 620
    const-string v13, "birthDate"

    .line 621
    .line 622
    invoke-direct {v12, v13, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 623
    .line 624
    .line 625
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getDocumentType()Ljava/lang/String;

    .line 626
    .line 627
    .line 628
    move-result-object v7

    .line 629
    new-instance v13, Lbv0;

    .line 630
    .line 631
    const-string v14, "documentType"

    .line 632
    .line 633
    invoke-direct {v13, v14, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 634
    .line 635
    .line 636
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getExpiryDate()Ljava/lang/String;

    .line 637
    .line 638
    .line 639
    move-result-object v7

    .line 640
    new-instance v14, Lbv0;

    .line 641
    .line 642
    const-string v15, "expiryDate"

    .line 643
    .line 644
    invoke-direct {v14, v15, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 645
    .line 646
    .line 647
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getFirstName()Ljava/lang/String;

    .line 648
    .line 649
    .line 650
    move-result-object v7

    .line 651
    new-instance v15, Lbv0;

    .line 652
    .line 653
    move-object/from16 v16, v0

    .line 654
    .line 655
    const-string v0, "firstName"

    .line 656
    .line 657
    invoke-direct {v15, v0, v7}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 658
    .line 659
    .line 660
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getGender()Ljava/lang/String;

    .line 661
    .line 662
    .line 663
    move-result-object v0

    .line 664
    new-instance v7, Lbv0;

    .line 665
    .line 666
    move-object/from16 v17, v1

    .line 667
    .line 668
    const-string v1, "gender"

    .line 669
    .line 670
    invoke-direct {v7, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 671
    .line 672
    .line 673
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getIssueDate()Ljava/lang/String;

    .line 674
    .line 675
    .line 676
    move-result-object v0

    .line 677
    new-instance v1, Lbv0;

    .line 678
    .line 679
    move-object/from16 v32, v2

    .line 680
    .line 681
    const-string v2, "issueDate"

    .line 682
    .line 683
    invoke-direct {v1, v2, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 684
    .line 685
    .line 686
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getIssuingCountry()Ljava/lang/String;

    .line 687
    .line 688
    .line 689
    move-result-object v0

    .line 690
    new-instance v2, Lbv0;

    .line 691
    .line 692
    move-object/from16 v27, v1

    .line 693
    .line 694
    const-string v1, "issuingCountry"

    .line 695
    .line 696
    invoke-direct {v2, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 697
    .line 698
    .line 699
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getLastName()Ljava/lang/String;

    .line 700
    .line 701
    .line 702
    move-result-object v0

    .line 703
    new-instance v1, Lbv0;

    .line 704
    .line 705
    move-object/from16 v28, v2

    .line 706
    .line 707
    const-string v2, "lastName"

    .line 708
    .line 709
    invoke-direct {v1, v2, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 710
    .line 711
    .line 712
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getLicenseNumber()Ljava/lang/String;

    .line 713
    .line 714
    .line 715
    move-result-object v0

    .line 716
    new-instance v2, Lbv0;

    .line 717
    .line 718
    move-object/from16 v29, v1

    .line 719
    .line 720
    const-string v1, "licenseNumber"

    .line 721
    .line 722
    invoke-direct {v2, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 723
    .line 724
    .line 725
    invoke-virtual {v5}, Lcom/google/mlkit/vision/barcode/common/Barcode$DriverLicense;->getMiddleName()Ljava/lang/String;

    .line 726
    .line 727
    .line 728
    move-result-object v0

    .line 729
    new-instance v1, Lbv0;

    .line 730
    .line 731
    const-string v5, "middleName"

    .line 732
    .line 733
    invoke-direct {v1, v5, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 734
    .line 735
    .line 736
    move-object/from16 v31, v1

    .line 737
    .line 738
    move-object/from16 v30, v2

    .line 739
    .line 740
    move-object/from16 v26, v7

    .line 741
    .line 742
    move-object/from16 v18, v8

    .line 743
    .line 744
    move-object/from16 v19, v9

    .line 745
    .line 746
    move-object/from16 v20, v10

    .line 747
    .line 748
    move-object/from16 v21, v11

    .line 749
    .line 750
    move-object/from16 v22, v12

    .line 751
    .line 752
    move-object/from16 v23, v13

    .line 753
    .line 754
    move-object/from16 v24, v14

    .line 755
    .line 756
    move-object/from16 v25, v15

    .line 757
    .line 758
    filled-new-array/range {v18 .. v31}, [Lbv0;

    .line 759
    .line 760
    .line 761
    move-result-object v0

    .line 762
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 763
    .line 764
    .line 765
    move-result-object v0

    .line 766
    :goto_a
    move-object v5, v6

    .line 767
    goto :goto_b

    .line 768
    :cond_b
    move-object/from16 v16, v0

    .line 769
    .line 770
    move-object/from16 v17, v1

    .line 771
    .line 772
    move-object/from16 v32, v2

    .line 773
    .line 774
    const/4 v0, 0x0

    .line 775
    goto :goto_a

    .line 776
    :goto_b
    new-instance v6, Lbv0;

    .line 777
    .line 778
    const-string v1, "driverLicense"

    .line 779
    .line 780
    invoke-direct {v6, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 781
    .line 782
    .line 783
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getEmail()Lcom/google/mlkit/vision/barcode/common/Barcode$Email;

    .line 784
    .line 785
    .line 786
    move-result-object v0

    .line 787
    if-eqz v0, :cond_c

    .line 788
    .line 789
    invoke-static {v0}, Lkr0;->a(Lcom/google/mlkit/vision/barcode/common/Barcode$Email;)Ljava/util/Map;

    .line 790
    .line 791
    .line 792
    move-result-object v0

    .line 793
    goto :goto_c

    .line 794
    :cond_c
    const/4 v0, 0x0

    .line 795
    :goto_c
    new-instance v7, Lbv0;

    .line 796
    .line 797
    const-string v1, "email"

    .line 798
    .line 799
    invoke-direct {v7, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 800
    .line 801
    .line 802
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getFormat()I

    .line 803
    .line 804
    .line 805
    move-result v0

    .line 806
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 807
    .line 808
    .line 809
    move-result-object v0

    .line 810
    new-instance v8, Lbv0;

    .line 811
    .line 812
    const-string v1, "format"

    .line 813
    .line 814
    invoke-direct {v8, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 815
    .line 816
    .line 817
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getGeoPoint()Lcom/google/mlkit/vision/barcode/common/Barcode$GeoPoint;

    .line 818
    .line 819
    .line 820
    move-result-object v0

    .line 821
    if-eqz v0, :cond_d

    .line 822
    .line 823
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$GeoPoint;->getLat()D

    .line 824
    .line 825
    .line 826
    move-result-wide v1

    .line 827
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 828
    .line 829
    .line 830
    move-result-object v1

    .line 831
    new-instance v2, Lbv0;

    .line 832
    .line 833
    const-string v9, "latitude"

    .line 834
    .line 835
    invoke-direct {v2, v9, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 836
    .line 837
    .line 838
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$GeoPoint;->getLng()D

    .line 839
    .line 840
    .line 841
    move-result-wide v0

    .line 842
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 843
    .line 844
    .line 845
    move-result-object v0

    .line 846
    new-instance v1, Lbv0;

    .line 847
    .line 848
    const-string v9, "longitude"

    .line 849
    .line 850
    invoke-direct {v1, v9, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 851
    .line 852
    .line 853
    filled-new-array {v2, v1}, [Lbv0;

    .line 854
    .line 855
    .line 856
    move-result-object v0

    .line 857
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 858
    .line 859
    .line 860
    move-result-object v0

    .line 861
    goto :goto_d

    .line 862
    :cond_d
    const/4 v0, 0x0

    .line 863
    :goto_d
    new-instance v9, Lbv0;

    .line 864
    .line 865
    const-string v1, "geoPoint"

    .line 866
    .line 867
    invoke-direct {v9, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 868
    .line 869
    .line 870
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getPhone()Lcom/google/mlkit/vision/barcode/common/Barcode$Phone;

    .line 871
    .line 872
    .line 873
    move-result-object v0

    .line 874
    if-eqz v0, :cond_e

    .line 875
    .line 876
    invoke-static {v0}, Lkr0;->b(Lcom/google/mlkit/vision/barcode/common/Barcode$Phone;)Ljava/util/Map;

    .line 877
    .line 878
    .line 879
    move-result-object v0

    .line 880
    goto :goto_e

    .line 881
    :cond_e
    const/4 v0, 0x0

    .line 882
    :goto_e
    new-instance v10, Lbv0;

    .line 883
    .line 884
    const-string v1, "phone"

    .line 885
    .line 886
    invoke-direct {v10, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 887
    .line 888
    .line 889
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getRawBytes()[B

    .line 890
    .line 891
    .line 892
    move-result-object v0

    .line 893
    new-instance v11, Lbv0;

    .line 894
    .line 895
    const-string v1, "rawBytes"

    .line 896
    .line 897
    invoke-direct {v11, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 898
    .line 899
    .line 900
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getRawValue()Ljava/lang/String;

    .line 901
    .line 902
    .line 903
    move-result-object v0

    .line 904
    new-instance v12, Lbv0;

    .line 905
    .line 906
    const-string v1, "rawValue"

    .line 907
    .line 908
    invoke-direct {v12, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 909
    .line 910
    .line 911
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getBoundingBox()Landroid/graphics/Rect;

    .line 912
    .line 913
    .line 914
    move-result-object v0

    .line 915
    if-eqz v0, :cond_10

    .line 916
    .line 917
    iget v1, v0, Landroid/graphics/Rect;->left:I

    .line 918
    .line 919
    iget v2, v0, Landroid/graphics/Rect;->right:I

    .line 920
    .line 921
    if-gt v1, v2, :cond_f

    .line 922
    .line 923
    iget v1, v0, Landroid/graphics/Rect;->top:I

    .line 924
    .line 925
    iget v2, v0, Landroid/graphics/Rect;->bottom:I

    .line 926
    .line 927
    if-gt v1, v2, :cond_f

    .line 928
    .line 929
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 930
    .line 931
    .line 932
    move-result v1

    .line 933
    int-to-double v1, v1

    .line 934
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 935
    .line 936
    .line 937
    move-result-object v1

    .line 938
    new-instance v2, Lbv0;

    .line 939
    .line 940
    const-string v13, "width"

    .line 941
    .line 942
    invoke-direct {v2, v13, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 943
    .line 944
    .line 945
    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    .line 946
    .line 947
    .line 948
    move-result v0

    .line 949
    int-to-double v0, v0

    .line 950
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 951
    .line 952
    .line 953
    move-result-object v0

    .line 954
    new-instance v1, Lbv0;

    .line 955
    .line 956
    const-string v13, "height"

    .line 957
    .line 958
    invoke-direct {v1, v13, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 959
    .line 960
    .line 961
    filled-new-array {v2, v1}, [Lbv0;

    .line 962
    .line 963
    .line 964
    move-result-object v0

    .line 965
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 966
    .line 967
    .line 968
    move-result-object v0

    .line 969
    goto :goto_f

    .line 970
    :cond_f
    sget-object v0, Lkz;->V:Lkz;

    .line 971
    .line 972
    goto :goto_f

    .line 973
    :cond_10
    const/4 v0, 0x0

    .line 974
    :goto_f
    new-instance v13, Lbv0;

    .line 975
    .line 976
    const-string v1, "size"

    .line 977
    .line 978
    invoke-direct {v13, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 979
    .line 980
    .line 981
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getSms()Lcom/google/mlkit/vision/barcode/common/Barcode$Sms;

    .line 982
    .line 983
    .line 984
    move-result-object v0

    .line 985
    if-eqz v0, :cond_11

    .line 986
    .line 987
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$Sms;->getMessage()Ljava/lang/String;

    .line 988
    .line 989
    .line 990
    move-result-object v1

    .line 991
    new-instance v2, Lbv0;

    .line 992
    .line 993
    const-string v14, "message"

    .line 994
    .line 995
    invoke-direct {v2, v14, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 996
    .line 997
    .line 998
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$Sms;->getPhoneNumber()Ljava/lang/String;

    .line 999
    .line 1000
    .line 1001
    move-result-object v0

    .line 1002
    new-instance v1, Lbv0;

    .line 1003
    .line 1004
    const-string v14, "phoneNumber"

    .line 1005
    .line 1006
    invoke-direct {v1, v14, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1007
    .line 1008
    .line 1009
    filled-new-array {v2, v1}, [Lbv0;

    .line 1010
    .line 1011
    .line 1012
    move-result-object v0

    .line 1013
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 1014
    .line 1015
    .line 1016
    move-result-object v0

    .line 1017
    goto :goto_10

    .line 1018
    :cond_11
    const/4 v0, 0x0

    .line 1019
    :goto_10
    new-instance v14, Lbv0;

    .line 1020
    .line 1021
    const-string v1, "sms"

    .line 1022
    .line 1023
    invoke-direct {v14, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1024
    .line 1025
    .line 1026
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getValueType()I

    .line 1027
    .line 1028
    .line 1029
    move-result v0

    .line 1030
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1031
    .line 1032
    .line 1033
    move-result-object v0

    .line 1034
    new-instance v15, Lbv0;

    .line 1035
    .line 1036
    invoke-direct {v15, v4, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1037
    .line 1038
    .line 1039
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getUrl()Lcom/google/mlkit/vision/barcode/common/Barcode$UrlBookmark;

    .line 1040
    .line 1041
    .line 1042
    move-result-object v0

    .line 1043
    const-string v1, "url"

    .line 1044
    .line 1045
    if-eqz v0, :cond_12

    .line 1046
    .line 1047
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$UrlBookmark;->getTitle()Ljava/lang/String;

    .line 1048
    .line 1049
    .line 1050
    move-result-object v2

    .line 1051
    new-instance v4, Lbv0;

    .line 1052
    .line 1053
    invoke-direct {v4, v3, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1054
    .line 1055
    .line 1056
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$UrlBookmark;->getUrl()Ljava/lang/String;

    .line 1057
    .line 1058
    .line 1059
    move-result-object v0

    .line 1060
    new-instance v2, Lbv0;

    .line 1061
    .line 1062
    invoke-direct {v2, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1063
    .line 1064
    .line 1065
    filled-new-array {v4, v2}, [Lbv0;

    .line 1066
    .line 1067
    .line 1068
    move-result-object v0

    .line 1069
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 1070
    .line 1071
    .line 1072
    move-result-object v0

    .line 1073
    goto :goto_11

    .line 1074
    :cond_12
    const/4 v0, 0x0

    .line 1075
    :goto_11
    new-instance v2, Lbv0;

    .line 1076
    .line 1077
    invoke-direct {v2, v1, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1078
    .line 1079
    .line 1080
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getWifi()Lcom/google/mlkit/vision/barcode/common/Barcode$WiFi;

    .line 1081
    .line 1082
    .line 1083
    move-result-object v0

    .line 1084
    if-eqz v0, :cond_13

    .line 1085
    .line 1086
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$WiFi;->getEncryptionType()I

    .line 1087
    .line 1088
    .line 1089
    move-result v1

    .line 1090
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1091
    .line 1092
    .line 1093
    move-result-object v1

    .line 1094
    new-instance v3, Lbv0;

    .line 1095
    .line 1096
    const-string v4, "encryptionType"

    .line 1097
    .line 1098
    invoke-direct {v3, v4, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1099
    .line 1100
    .line 1101
    invoke-virtual {v0}, Lcom/google/mlkit/vision/barcode/common/Barcode$WiFi;->getPassword()Ljava/lang/String;

    .line 1102
    .line 1103
    .line 1104
    move-result-object v1

    .line 1105
    new-instance v4, Lbv0;

    .line 1106
    .line 1107
    move-object/from16 p0, v0

    .line 1108
    .line 1109
    const-string v0, "password"

    .line 1110
    .line 1111
    invoke-direct {v4, v0, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1112
    .line 1113
    .line 1114
    invoke-virtual/range {p0 .. p0}, Lcom/google/mlkit/vision/barcode/common/Barcode$WiFi;->getSsid()Ljava/lang/String;

    .line 1115
    .line 1116
    .line 1117
    move-result-object v0

    .line 1118
    new-instance v1, Lbv0;

    .line 1119
    .line 1120
    move-object/from16 v18, v2

    .line 1121
    .line 1122
    const-string v2, "ssid"

    .line 1123
    .line 1124
    invoke-direct {v1, v2, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1125
    .line 1126
    .line 1127
    filled-new-array {v3, v4, v1}, [Lbv0;

    .line 1128
    .line 1129
    .line 1130
    move-result-object v0

    .line 1131
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 1132
    .line 1133
    .line 1134
    move-result-object v1

    .line 1135
    goto :goto_12

    .line 1136
    :cond_13
    move-object/from16 v18, v2

    .line 1137
    .line 1138
    const/4 v1, 0x0

    .line 1139
    :goto_12
    new-instance v0, Lbv0;

    .line 1140
    .line 1141
    const-string v2, "wifi"

    .line 1142
    .line 1143
    invoke-direct {v0, v2, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 1144
    .line 1145
    .line 1146
    move-object/from16 v4, v16

    .line 1147
    .line 1148
    move-object/from16 v3, v17

    .line 1149
    .line 1150
    move-object/from16 v16, v18

    .line 1151
    .line 1152
    move-object/from16 v2, v32

    .line 1153
    .line 1154
    move-object/from16 v17, v0

    .line 1155
    .line 1156
    filled-new-array/range {v2 .. v17}, [Lbv0;

    .line 1157
    .line 1158
    .line 1159
    move-result-object v0

    .line 1160
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v0

    .line 1164
    return-object v0
.end method
