.class public final Lrr1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# static fields
.field public static final b:Lrr1;


# instance fields
.field public final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lrr1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Lrr1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lrr1;->b:Lrr1;

    .line 8
    .line 9
    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lrr1;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 11

    .line 1
    iget p0, p0, Lrr1;->a:I

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    const/4 v1, 0x2

    .line 5
    const/4 v2, 0x1

    .line 6
    const/4 v3, 0x0

    .line 7
    packed-switch p0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    :goto_0
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-ge v0, p0, :cond_1

    .line 19
    .line 20
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    int-to-char v1, v0

    .line 25
    if-eq v1, v2, :cond_0

    .line 26
    .line 27
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    sget-object v1, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 32
    .line 33
    invoke-static {p1, v0, v1}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    move-object v3, v0

    .line 38
    check-cast v3, Landroid/app/PendingIntent;

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 42
    .line 43
    .line 44
    new-instance p0, Lfv0;

    .line 45
    .line 46
    invoke-direct {p0, v3}, Lfv0;-><init>(Landroid/app/PendingIntent;)V

    .line 47
    .line 48
    .line 49
    return-object p0

    .line 50
    :pswitch_0
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 51
    .line 52
    .line 53
    move-result p0

    .line 54
    :goto_1
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-ge v0, p0, :cond_3

    .line 59
    .line 60
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    int-to-char v1, v0

    .line 65
    if-eq v1, v2, :cond_2

    .line 66
    .line 67
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 68
    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_2
    sget-object v1, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 72
    .line 73
    invoke-static {p1, v0, v1}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    move-object v3, v0

    .line 78
    check-cast v3, Landroid/app/PendingIntent;

    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_3
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 82
    .line 83
    .line 84
    new-instance p0, Lev0;

    .line 85
    .line 86
    invoke-direct {p0, v3}, Lev0;-><init>(Landroid/app/PendingIntent;)V

    .line 87
    .line 88
    .line 89
    return-object p0

    .line 90
    :pswitch_1
    new-instance p0, Landroidx/versionedparcelable/ParcelImpl;

    .line 91
    .line 92
    invoke-direct {p0, p1}, Landroidx/versionedparcelable/ParcelImpl;-><init>(Landroid/os/Parcel;)V

    .line 93
    .line 94
    .line 95
    return-object p0

    .line 96
    :pswitch_2
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 97
    .line 98
    .line 99
    move-result p0

    .line 100
    :goto_2
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 101
    .line 102
    .line 103
    move-result v0

    .line 104
    if-ge v0, p0, :cond_5

    .line 105
    .line 106
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 107
    .line 108
    .line 109
    move-result v0

    .line 110
    int-to-char v1, v0

    .line 111
    if-eq v1, v2, :cond_4

    .line 112
    .line 113
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 114
    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_4
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 118
    .line 119
    .line 120
    move-result-object v3

    .line 121
    goto :goto_2

    .line 122
    :cond_5
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 123
    .line 124
    .line 125
    new-instance p0, Lyg0;

    .line 126
    .line 127
    invoke-direct {p0, v3}, Lyg0;-><init>(Landroid/os/Bundle;)V

    .line 128
    .line 129
    .line 130
    return-object p0

    .line 131
    :pswitch_3
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 132
    .line 133
    .line 134
    move-result p0

    .line 135
    :goto_3
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 136
    .line 137
    .line 138
    move-result v0

    .line 139
    if-ge v0, p0, :cond_7

    .line 140
    .line 141
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    int-to-char v1, v0

    .line 146
    if-eq v1, v2, :cond_6

    .line 147
    .line 148
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 149
    .line 150
    .line 151
    goto :goto_3

    .line 152
    :cond_6
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 153
    .line 154
    .line 155
    move-result-object v3

    .line 156
    goto :goto_3

    .line 157
    :cond_7
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 158
    .line 159
    .line 160
    new-instance p0, Lzb0;

    .line 161
    .line 162
    invoke-direct {p0, v3}, Lzb0;-><init>(Landroid/os/Bundle;)V

    .line 163
    .line 164
    .line 165
    return-object p0

    .line 166
    :pswitch_4
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 167
    .line 168
    .line 169
    move-result p0

    .line 170
    :goto_4
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 171
    .line 172
    .line 173
    move-result v0

    .line 174
    if-ge v0, p0, :cond_9

    .line 175
    .line 176
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 177
    .line 178
    .line 179
    move-result v0

    .line 180
    int-to-char v1, v0

    .line 181
    if-eq v1, v2, :cond_8

    .line 182
    .line 183
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 184
    .line 185
    .line 186
    goto :goto_4

    .line 187
    :cond_8
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 188
    .line 189
    .line 190
    move-result-object v3

    .line 191
    goto :goto_4

    .line 192
    :cond_9
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 193
    .line 194
    .line 195
    new-instance p0, Lyb0;

    .line 196
    .line 197
    invoke-direct {p0, v3}, Lyb0;-><init>(Landroid/os/Bundle;)V

    .line 198
    .line 199
    .line 200
    return-object p0

    .line 201
    :pswitch_5
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 202
    .line 203
    .line 204
    move-result p0

    .line 205
    :goto_5
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 206
    .line 207
    .line 208
    move-result v0

    .line 209
    if-ge v0, p0, :cond_b

    .line 210
    .line 211
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 212
    .line 213
    .line 214
    move-result v0

    .line 215
    int-to-char v1, v0

    .line 216
    if-eq v1, v2, :cond_a

    .line 217
    .line 218
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 219
    .line 220
    .line 221
    goto :goto_5

    .line 222
    :cond_a
    sget-object v1, Lgr;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 223
    .line 224
    invoke-static {p1, v0, v1}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 225
    .line 226
    .line 227
    move-result-object v0

    .line 228
    move-object v3, v0

    .line 229
    check-cast v3, Lgr;

    .line 230
    .line 231
    goto :goto_5

    .line 232
    :cond_b
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 233
    .line 234
    .line 235
    new-instance p0, Lob0;

    .line 236
    .line 237
    invoke-direct {p0, v3}, Lob0;-><init>(Lgr;)V

    .line 238
    .line 239
    .line 240
    return-object p0

    .line 241
    :pswitch_6
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 242
    .line 243
    .line 244
    move-result p0

    .line 245
    move-object v0, v3

    .line 246
    move-object v4, v0

    .line 247
    move-object v5, v4

    .line 248
    :goto_6
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 249
    .line 250
    .line 251
    move-result v6

    .line 252
    if-ge v6, p0, :cond_10

    .line 253
    .line 254
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 255
    .line 256
    .line 257
    move-result v6

    .line 258
    int-to-char v7, v6

    .line 259
    if-eq v7, v2, :cond_f

    .line 260
    .line 261
    if-eq v7, v1, :cond_e

    .line 262
    .line 263
    const/4 v8, 0x3

    .line 264
    if-eq v7, v8, :cond_d

    .line 265
    .line 266
    const/4 v8, 0x4

    .line 267
    if-eq v7, v8, :cond_c

    .line 268
    .line 269
    invoke-static {v6, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 270
    .line 271
    .line 272
    goto :goto_6

    .line 273
    :cond_c
    sget-object v5, Landroid/os/ResultReceiver;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 274
    .line 275
    invoke-static {p1, v6, v5}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 276
    .line 277
    .line 278
    move-result-object v5

    .line 279
    check-cast v5, Landroid/os/ResultReceiver;

    .line 280
    .line 281
    goto :goto_6

    .line 282
    :cond_d
    invoke-static {v6, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object v4

    .line 286
    goto :goto_6

    .line 287
    :cond_e
    invoke-static {v6, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 288
    .line 289
    .line 290
    move-result-object v0

    .line 291
    goto :goto_6

    .line 292
    :cond_f
    sget-object v3, Llr;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 293
    .line 294
    invoke-static {p1, v6, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 295
    .line 296
    .line 297
    move-result-object v3

    .line 298
    goto :goto_6

    .line 299
    :cond_10
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 300
    .line 301
    .line 302
    new-instance p0, Lcom/google/android/gms/identitycredentials/GetCredentialRequest;

    .line 303
    .line 304
    invoke-direct {p0, v3, v0, v4, v5}, Lcom/google/android/gms/identitycredentials/GetCredentialRequest;-><init>(Ljava/util/ArrayList;Landroid/os/Bundle;Ljava/lang/String;Landroid/os/ResultReceiver;)V

    .line 305
    .line 306
    .line 307
    return-object p0

    .line 308
    :pswitch_7
    new-instance p0, Lq80;

    .line 309
    .line 310
    invoke-direct {p0, p1}, Lq80;-><init>(Landroid/os/Parcel;)V

    .line 311
    .line 312
    .line 313
    return-object p0

    .line 314
    :pswitch_8
    new-instance p0, Ll80;

    .line 315
    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 317
    .line 318
    .line 319
    iput-object v3, p0, Ll80;->Z:Ljava/lang/String;

    .line 320
    .line 321
    new-instance v0, Ljava/util/ArrayList;

    .line 322
    .line 323
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 324
    .line 325
    .line 326
    iput-object v0, p0, Ll80;->a0:Ljava/util/ArrayList;

    .line 327
    .line 328
    new-instance v0, Ljava/util/ArrayList;

    .line 329
    .line 330
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 331
    .line 332
    .line 333
    iput-object v0, p0, Ll80;->b0:Ljava/util/ArrayList;

    .line 334
    .line 335
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 336
    .line 337
    .line 338
    move-result-object v0

    .line 339
    iput-object v0, p0, Ll80;->V:Ljava/util/ArrayList;

    .line 340
    .line 341
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 342
    .line 343
    .line 344
    move-result-object v0

    .line 345
    iput-object v0, p0, Ll80;->W:Ljava/util/ArrayList;

    .line 346
    .line 347
    sget-object v0, Lu8;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 348
    .line 349
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArray(Landroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 350
    .line 351
    .line 352
    move-result-object v0

    .line 353
    check-cast v0, [Lu8;

    .line 354
    .line 355
    iput-object v0, p0, Ll80;->X:[Lu8;

    .line 356
    .line 357
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 358
    .line 359
    .line 360
    move-result v0

    .line 361
    iput v0, p0, Ll80;->Y:I

    .line 362
    .line 363
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    iput-object v0, p0, Ll80;->Z:Ljava/lang/String;

    .line 368
    .line 369
    invoke-virtual {p1}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    .line 370
    .line 371
    .line 372
    move-result-object v0

    .line 373
    iput-object v0, p0, Ll80;->a0:Ljava/util/ArrayList;

    .line 374
    .line 375
    sget-object v0, Lv8;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 376
    .line 377
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 378
    .line 379
    .line 380
    move-result-object v0

    .line 381
    iput-object v0, p0, Ll80;->b0:Ljava/util/ArrayList;

    .line 382
    .line 383
    sget-object v0, Lg80;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 384
    .line 385
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 386
    .line 387
    .line 388
    move-result-object p1

    .line 389
    iput-object p1, p0, Ll80;->c0:Ljava/util/ArrayList;

    .line 390
    .line 391
    return-object p0

    .line 392
    :pswitch_9
    new-instance p0, Lg80;

    .line 393
    .line 394
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 395
    .line 396
    .line 397
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 398
    .line 399
    .line 400
    move-result-object v0

    .line 401
    iput-object v0, p0, Lg80;->V:Ljava/lang/String;

    .line 402
    .line 403
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 404
    .line 405
    .line 406
    move-result p1

    .line 407
    iput p1, p0, Lg80;->W:I

    .line 408
    .line 409
    return-object p0

    .line 410
    :pswitch_a
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 411
    .line 412
    .line 413
    move-result p0

    .line 414
    :goto_7
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 415
    .line 416
    .line 417
    move-result v0

    .line 418
    if-ge v0, p0, :cond_12

    .line 419
    .line 420
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 421
    .line 422
    .line 423
    move-result v0

    .line 424
    int-to-char v1, v0

    .line 425
    if-eq v1, v2, :cond_11

    .line 426
    .line 427
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 428
    .line 429
    .line 430
    goto :goto_7

    .line 431
    :cond_11
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 432
    .line 433
    .line 434
    move-result-object v3

    .line 435
    goto :goto_7

    .line 436
    :cond_12
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 437
    .line 438
    .line 439
    new-instance p0, Lb10;

    .line 440
    .line 441
    invoke-direct {p0, v3}, Lb10;-><init>(Landroid/os/Bundle;)V

    .line 442
    .line 443
    .line 444
    return-object p0

    .line 445
    :pswitch_b
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 446
    .line 447
    .line 448
    move-result p0

    .line 449
    :goto_8
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 450
    .line 451
    .line 452
    move-result v0

    .line 453
    if-ge v0, p0, :cond_14

    .line 454
    .line 455
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 456
    .line 457
    .line 458
    move-result v0

    .line 459
    int-to-char v1, v0

    .line 460
    if-eq v1, v2, :cond_13

    .line 461
    .line 462
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 463
    .line 464
    .line 465
    goto :goto_8

    .line 466
    :cond_13
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 467
    .line 468
    .line 469
    move-result-object v3

    .line 470
    goto :goto_8

    .line 471
    :cond_14
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 472
    .line 473
    .line 474
    new-instance p0, Lrs;

    .line 475
    .line 476
    invoke-direct {p0, v3}, Lrs;-><init>(Landroid/os/Bundle;)V

    .line 477
    .line 478
    .line 479
    return-object p0

    .line 480
    :pswitch_c
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 481
    .line 482
    .line 483
    move-result p0

    .line 484
    const-string v0, ""

    .line 485
    .line 486
    move-object v5, v0

    .line 487
    move-object v9, v5

    .line 488
    move-object v10, v9

    .line 489
    move-object v6, v3

    .line 490
    move-object v7, v6

    .line 491
    move-object v8, v7

    .line 492
    :goto_9
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 493
    .line 494
    .line 495
    move-result v0

    .line 496
    if-ge v0, p0, :cond_15

    .line 497
    .line 498
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 499
    .line 500
    .line 501
    move-result v0

    .line 502
    int-to-char v1, v0

    .line 503
    packed-switch v1, :pswitch_data_1

    .line 504
    .line 505
    .line 506
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 507
    .line 508
    .line 509
    goto :goto_9

    .line 510
    :pswitch_d
    invoke-static {v0, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 511
    .line 512
    .line 513
    move-result-object v10

    .line 514
    goto :goto_9

    .line 515
    :pswitch_e
    invoke-static {v0, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 516
    .line 517
    .line 518
    move-result-object v9

    .line 519
    goto :goto_9

    .line 520
    :pswitch_f
    invoke-static {v0, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 521
    .line 522
    .line 523
    move-result-object v8

    .line 524
    goto :goto_9

    .line 525
    :pswitch_10
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 526
    .line 527
    .line 528
    move-result-object v7

    .line 529
    goto :goto_9

    .line 530
    :pswitch_11
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 531
    .line 532
    .line 533
    move-result-object v6

    .line 534
    goto :goto_9

    .line 535
    :pswitch_12
    invoke-static {v0, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 536
    .line 537
    .line 538
    move-result-object v5

    .line 539
    goto :goto_9

    .line 540
    :cond_15
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 541
    .line 542
    .line 543
    new-instance v4, Llr;

    .line 544
    .line 545
    invoke-direct/range {v4 .. v10}, Llr;-><init>(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 546
    .line 547
    .line 548
    return-object v4

    .line 549
    :pswitch_13
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 550
    .line 551
    .line 552
    move-result p0

    .line 553
    move-object v0, v3

    .line 554
    :goto_a
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 555
    .line 556
    .line 557
    move-result v4

    .line 558
    if-ge v4, p0, :cond_18

    .line 559
    .line 560
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 561
    .line 562
    .line 563
    move-result v4

    .line 564
    int-to-char v5, v4

    .line 565
    if-eq v5, v2, :cond_17

    .line 566
    .line 567
    if-eq v5, v1, :cond_16

    .line 568
    .line 569
    invoke-static {v4, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 570
    .line 571
    .line 572
    goto :goto_a

    .line 573
    :cond_16
    invoke-static {v4, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 574
    .line 575
    .line 576
    move-result-object v0

    .line 577
    goto :goto_a

    .line 578
    :cond_17
    invoke-static {v4, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 579
    .line 580
    .line 581
    move-result-object v3

    .line 582
    goto :goto_a

    .line 583
    :cond_18
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 584
    .line 585
    .line 586
    new-instance p0, Lgr;

    .line 587
    .line 588
    invoke-direct {p0, v3, v0}, Lgr;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 589
    .line 590
    .line 591
    return-object p0

    .line 592
    :pswitch_14
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 593
    .line 594
    .line 595
    move-result p0

    .line 596
    :goto_b
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 597
    .line 598
    .line 599
    move-result v0

    .line 600
    if-ge v0, p0, :cond_1a

    .line 601
    .line 602
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 603
    .line 604
    .line 605
    move-result v0

    .line 606
    int-to-char v1, v0

    .line 607
    if-eq v1, v2, :cond_19

    .line 608
    .line 609
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 610
    .line 611
    .line 612
    goto :goto_b

    .line 613
    :cond_19
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 614
    .line 615
    .line 616
    move-result-object v3

    .line 617
    goto :goto_b

    .line 618
    :cond_1a
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 619
    .line 620
    .line 621
    new-instance p0, Lcr;

    .line 622
    .line 623
    invoke-direct {p0, v3}, Lcr;-><init>(Landroid/os/Bundle;)V

    .line 624
    .line 625
    .line 626
    return-object p0

    .line 627
    :pswitch_15
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 628
    .line 629
    .line 630
    move-result p0

    .line 631
    :goto_c
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 632
    .line 633
    .line 634
    move-result v0

    .line 635
    if-ge v0, p0, :cond_1c

    .line 636
    .line 637
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 638
    .line 639
    .line 640
    move-result v0

    .line 641
    int-to-char v1, v0

    .line 642
    if-eq v1, v2, :cond_1b

    .line 643
    .line 644
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 645
    .line 646
    .line 647
    goto :goto_c

    .line 648
    :cond_1b
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 649
    .line 650
    .line 651
    move-result-object v3

    .line 652
    goto :goto_c

    .line 653
    :cond_1c
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 654
    .line 655
    .line 656
    new-instance p0, Lar;

    .line 657
    .line 658
    invoke-direct {p0, v3}, Lar;-><init>(Landroid/os/Bundle;)V

    .line 659
    .line 660
    .line 661
    return-object p0

    .line 662
    :pswitch_16
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 663
    .line 664
    .line 665
    move-result p0

    .line 666
    move-object v0, v3

    .line 667
    :goto_d
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 668
    .line 669
    .line 670
    move-result v4

    .line 671
    if-ge v4, p0, :cond_1f

    .line 672
    .line 673
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 674
    .line 675
    .line 676
    move-result v4

    .line 677
    int-to-char v5, v4

    .line 678
    if-eq v5, v2, :cond_1e

    .line 679
    .line 680
    if-eq v5, v1, :cond_1d

    .line 681
    .line 682
    invoke-static {v4, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 683
    .line 684
    .line 685
    goto :goto_d

    .line 686
    :cond_1d
    invoke-static {v4, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 687
    .line 688
    .line 689
    move-result-object v0

    .line 690
    goto :goto_d

    .line 691
    :cond_1e
    invoke-static {v4, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 692
    .line 693
    .line 694
    move-result-object v3

    .line 695
    goto :goto_d

    .line 696
    :cond_1f
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 697
    .line 698
    .line 699
    new-instance p0, Lfq;

    .line 700
    .line 701
    invoke-direct {p0, v3, v0}, Lfq;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 702
    .line 703
    .line 704
    return-object p0

    .line 705
    :pswitch_17
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 706
    .line 707
    .line 708
    move-result p0

    .line 709
    move-object v5, v3

    .line 710
    move-object v6, v5

    .line 711
    move-object v7, v6

    .line 712
    move-object v8, v7

    .line 713
    move-object v9, v8

    .line 714
    move-object v10, v9

    .line 715
    :goto_e
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 716
    .line 717
    .line 718
    move-result v0

    .line 719
    if-ge v0, p0, :cond_20

    .line 720
    .line 721
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 722
    .line 723
    .line 724
    move-result v0

    .line 725
    int-to-char v1, v0

    .line 726
    packed-switch v1, :pswitch_data_2

    .line 727
    .line 728
    .line 729
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 730
    .line 731
    .line 732
    goto :goto_e

    .line 733
    :pswitch_18
    sget-object v1, Landroid/os/ResultReceiver;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 734
    .line 735
    invoke-static {p1, v0, v1}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 736
    .line 737
    .line 738
    move-result-object v0

    .line 739
    move-object v10, v0

    .line 740
    check-cast v10, Landroid/os/ResultReceiver;

    .line 741
    .line 742
    goto :goto_e

    .line 743
    :pswitch_19
    invoke-static {v0, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 744
    .line 745
    .line 746
    move-result-object v9

    .line 747
    goto :goto_e

    .line 748
    :pswitch_1a
    invoke-static {v0, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 749
    .line 750
    .line 751
    move-result-object v8

    .line 752
    goto :goto_e

    .line 753
    :pswitch_1b
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 754
    .line 755
    .line 756
    move-result-object v7

    .line 757
    goto :goto_e

    .line 758
    :pswitch_1c
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 759
    .line 760
    .line 761
    move-result-object v6

    .line 762
    goto :goto_e

    .line 763
    :pswitch_1d
    invoke-static {v0, p1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 764
    .line 765
    .line 766
    move-result-object v5

    .line 767
    goto :goto_e

    .line 768
    :cond_20
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 769
    .line 770
    .line 771
    new-instance v4, Ldq;

    .line 772
    .line 773
    invoke-direct/range {v4 .. v10}, Ldq;-><init>(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/String;Landroid/os/ResultReceiver;)V

    .line 774
    .line 775
    .line 776
    return-object v4

    .line 777
    :pswitch_1e
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 778
    .line 779
    .line 780
    move-result p0

    .line 781
    move-object v0, v3

    .line 782
    :goto_f
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 783
    .line 784
    .line 785
    move-result v4

    .line 786
    if-ge v4, p0, :cond_23

    .line 787
    .line 788
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 789
    .line 790
    .line 791
    move-result v4

    .line 792
    int-to-char v5, v4

    .line 793
    if-eq v5, v2, :cond_22

    .line 794
    .line 795
    if-eq v5, v1, :cond_21

    .line 796
    .line 797
    invoke-static {v4, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 798
    .line 799
    .line 800
    goto :goto_f

    .line 801
    :cond_21
    sget-object v0, Lfq;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 802
    .line 803
    invoke-static {p1, v4, v0}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 804
    .line 805
    .line 806
    move-result-object v0

    .line 807
    check-cast v0, Lfq;

    .line 808
    .line 809
    goto :goto_f

    .line 810
    :cond_22
    sget-object v3, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 811
    .line 812
    invoke-static {p1, v4, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 813
    .line 814
    .line 815
    move-result-object v3

    .line 816
    check-cast v3, Landroid/app/PendingIntent;

    .line 817
    .line 818
    goto :goto_f

    .line 819
    :cond_23
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 820
    .line 821
    .line 822
    new-instance p0, Lcq;

    .line 823
    .line 824
    invoke-direct {p0, v3, v0}, Lcq;-><init>(Landroid/app/PendingIntent;Lfq;)V

    .line 825
    .line 826
    .line 827
    return-object p0

    .line 828
    :pswitch_1f
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 829
    .line 830
    .line 831
    move-result p0

    .line 832
    :goto_10
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 833
    .line 834
    .line 835
    move-result v0

    .line 836
    if-ge v0, p0, :cond_25

    .line 837
    .line 838
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 839
    .line 840
    .line 841
    move-result v0

    .line 842
    int-to-char v1, v0

    .line 843
    if-eq v1, v2, :cond_24

    .line 844
    .line 845
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 846
    .line 847
    .line 848
    goto :goto_10

    .line 849
    :cond_24
    invoke-static {v0, p1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 850
    .line 851
    .line 852
    move-result-object v3

    .line 853
    goto :goto_10

    .line 854
    :cond_25
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 855
    .line 856
    .line 857
    new-instance p0, Lql;

    .line 858
    .line 859
    invoke-direct {p0, v3}, Lql;-><init>(Landroid/os/Bundle;)V

    .line 860
    .line 861
    .line 862
    return-object p0

    .line 863
    :pswitch_20
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 864
    .line 865
    .line 866
    move-result p0

    .line 867
    :goto_11
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 868
    .line 869
    .line 870
    move-result v1

    .line 871
    if-ge v1, p0, :cond_27

    .line 872
    .line 873
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 874
    .line 875
    .line 876
    move-result v1

    .line 877
    int-to-char v3, v1

    .line 878
    if-eq v3, v2, :cond_26

    .line 879
    .line 880
    invoke-static {v1, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 881
    .line 882
    .line 883
    goto :goto_11

    .line 884
    :cond_26
    invoke-static {v1, p1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 885
    .line 886
    .line 887
    move-result v0

    .line 888
    goto :goto_11

    .line 889
    :cond_27
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 890
    .line 891
    .line 892
    new-instance p0, Lpl;

    .line 893
    .line 894
    invoke-direct {p0, v0}, Lpl;-><init>(Z)V

    .line 895
    .line 896
    .line 897
    return-object p0

    .line 898
    :pswitch_21
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 899
    .line 900
    .line 901
    move-result p0

    .line 902
    :goto_12
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 903
    .line 904
    .line 905
    move-result v1

    .line 906
    if-ge v1, p0, :cond_29

    .line 907
    .line 908
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 909
    .line 910
    .line 911
    move-result v1

    .line 912
    int-to-char v3, v1

    .line 913
    if-eq v3, v2, :cond_28

    .line 914
    .line 915
    invoke-static {v1, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 916
    .line 917
    .line 918
    goto :goto_12

    .line 919
    :cond_28
    invoke-static {v1, p1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 920
    .line 921
    .line 922
    move-result v0

    .line 923
    goto :goto_12

    .line 924
    :cond_29
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 925
    .line 926
    .line 927
    new-instance p0, Lol;

    .line 928
    .line 929
    invoke-direct {p0, v0}, Lol;-><init>(Z)V

    .line 930
    .line 931
    .line 932
    return-object p0

    .line 933
    :pswitch_22
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 934
    .line 935
    .line 936
    move-result p0

    .line 937
    :goto_13
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 938
    .line 939
    .line 940
    move-result v0

    .line 941
    if-ge v0, p0, :cond_2a

    .line 942
    .line 943
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 944
    .line 945
    .line 946
    move-result v0

    .line 947
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 948
    .line 949
    .line 950
    goto :goto_13

    .line 951
    :cond_2a
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 952
    .line 953
    .line 954
    new-instance p0, Lnl;

    .line 955
    .line 956
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 957
    .line 958
    .line 959
    return-object p0

    .line 960
    :pswitch_23
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 961
    .line 962
    .line 963
    move-result p0

    .line 964
    :goto_14
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 965
    .line 966
    .line 967
    move-result v0

    .line 968
    if-ge v0, p0, :cond_2b

    .line 969
    .line 970
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 971
    .line 972
    .line 973
    move-result v0

    .line 974
    invoke-static {v0, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 975
    .line 976
    .line 977
    goto :goto_14

    .line 978
    :cond_2b
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 979
    .line 980
    .line 981
    new-instance p0, Lll;

    .line 982
    .line 983
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 984
    .line 985
    .line 986
    return-object p0

    .line 987
    :pswitch_24
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 988
    .line 989
    .line 990
    move-result p0

    .line 991
    :goto_15
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 992
    .line 993
    .line 994
    move-result v1

    .line 995
    if-ge v1, p0, :cond_2d

    .line 996
    .line 997
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 998
    .line 999
    .line 1000
    move-result v1

    .line 1001
    int-to-char v3, v1

    .line 1002
    if-eq v3, v2, :cond_2c

    .line 1003
    .line 1004
    invoke-static {v1, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1005
    .line 1006
    .line 1007
    goto :goto_15

    .line 1008
    :cond_2c
    invoke-static {v1, p1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1009
    .line 1010
    .line 1011
    move-result v0

    .line 1012
    goto :goto_15

    .line 1013
    :cond_2d
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1014
    .line 1015
    .line 1016
    new-instance p0, Ljl;

    .line 1017
    .line 1018
    invoke-direct {p0, v0}, Ljl;-><init>(Z)V

    .line 1019
    .line 1020
    .line 1021
    return-object p0

    .line 1022
    :pswitch_25
    new-instance p0, Lv8;

    .line 1023
    .line 1024
    invoke-direct {p0, p1}, Lv8;-><init>(Landroid/os/Parcel;)V

    .line 1025
    .line 1026
    .line 1027
    return-object p0

    .line 1028
    :pswitch_26
    new-instance p0, Lu8;

    .line 1029
    .line 1030
    invoke-direct {p0, p1}, Lu8;-><init>(Landroid/os/Parcel;)V

    .line 1031
    .line 1032
    .line 1033
    return-object p0

    .line 1034
    :pswitch_27
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1035
    .line 1036
    .line 1037
    new-instance p0, Lj1;

    .line 1038
    .line 1039
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 1040
    .line 1041
    .line 1042
    move-result v0

    .line 1043
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 1044
    .line 1045
    .line 1046
    move-result v1

    .line 1047
    if-nez v1, :cond_2e

    .line 1048
    .line 1049
    goto :goto_16

    .line 1050
    :cond_2e
    sget-object v1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1051
    .line 1052
    invoke-interface {v1, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 1053
    .line 1054
    .line 1055
    move-result-object p1

    .line 1056
    move-object v3, p1

    .line 1057
    check-cast v3, Landroid/content/Intent;

    .line 1058
    .line 1059
    :goto_16
    invoke-direct {p0, v3, v0}, Lj1;-><init>(Landroid/content/Intent;I)V

    .line 1060
    .line 1061
    .line 1062
    return-object p0

    .line 1063
    :pswitch_28
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 1064
    .line 1065
    .line 1066
    move-result p0

    .line 1067
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 1068
    .line 1069
    .line 1070
    move-result v4

    .line 1071
    const v5, -0xc2a5d3a

    .line 1072
    .line 1073
    .line 1074
    if-ne v4, v5, :cond_32

    .line 1075
    .line 1076
    invoke-static {p1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1077
    .line 1078
    .line 1079
    move-result p0

    .line 1080
    :goto_17
    invoke-virtual {p1}, Landroid/os/Parcel;->dataPosition()I

    .line 1081
    .line 1082
    .line 1083
    move-result v4

    .line 1084
    if-ge v4, p0, :cond_31

    .line 1085
    .line 1086
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 1087
    .line 1088
    .line 1089
    move-result v4

    .line 1090
    int-to-char v5, v4

    .line 1091
    if-eq v5, v2, :cond_30

    .line 1092
    .line 1093
    if-eq v5, v1, :cond_2f

    .line 1094
    .line 1095
    invoke-static {v4, p1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1096
    .line 1097
    .line 1098
    goto :goto_17

    .line 1099
    :cond_2f
    invoke-static {v4, p1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1100
    .line 1101
    .line 1102
    move-result v0

    .line 1103
    goto :goto_17

    .line 1104
    :cond_30
    sget-object v3, Len;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1105
    .line 1106
    invoke-static {p1, v4, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v3

    .line 1110
    check-cast v3, Len;

    .line 1111
    .line 1112
    goto :goto_17

    .line 1113
    :cond_31
    invoke-static {p0, p1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1114
    .line 1115
    .line 1116
    new-instance p0, Ly3;

    .line 1117
    .line 1118
    invoke-direct {p0, v3, v0}, Ly3;-><init>(Len;Z)V

    .line 1119
    .line 1120
    .line 1121
    goto :goto_18

    .line 1122
    :cond_32
    add-int/lit8 p0, p0, -0x4

    .line 1123
    .line 1124
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 1125
    .line 1126
    .line 1127
    sget-object p0, Ly3;->Y:Ly3;

    .line 1128
    .line 1129
    :goto_18
    return-object p0

    .line 1130
    nop

    .line 1131
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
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

    .line 1132
    .line 1133
    .line 1134
    .line 1135
    .line 1136
    .line 1137
    .line 1138
    .line 1139
    .line 1140
    .line 1141
    .line 1142
    .line 1143
    .line 1144
    .line 1145
    .line 1146
    .line 1147
    .line 1148
    .line 1149
    .line 1150
    .line 1151
    .line 1152
    .line 1153
    .line 1154
    .line 1155
    .line 1156
    .line 1157
    .line 1158
    .line 1159
    .line 1160
    .line 1161
    .line 1162
    .line 1163
    .line 1164
    .line 1165
    .line 1166
    .line 1167
    .line 1168
    .line 1169
    .line 1170
    .line 1171
    .line 1172
    .line 1173
    .line 1174
    .line 1175
    .line 1176
    .line 1177
    .line 1178
    .line 1179
    .line 1180
    .line 1181
    .line 1182
    .line 1183
    .line 1184
    .line 1185
    .line 1186
    .line 1187
    .line 1188
    .line 1189
    .line 1190
    .line 1191
    .line 1192
    .line 1193
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
    .end packed-switch

    .line 1194
    .line 1195
    .line 1196
    .line 1197
    .line 1198
    .line 1199
    .line 1200
    .line 1201
    .line 1202
    .line 1203
    .line 1204
    .line 1205
    .line 1206
    .line 1207
    .line 1208
    .line 1209
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
    .end packed-switch
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Lrr1;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Lfv0;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Lev0;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Landroidx/versionedparcelable/ParcelImpl;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_2
    new-array p0, p1, [Lyg0;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_3
    new-array p0, p1, [Lzb0;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_4
    new-array p0, p1, [Lyb0;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_5
    new-array p0, p1, [Lob0;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_6
    new-array p0, p1, [Lcom/google/android/gms/identitycredentials/GetCredentialRequest;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_7
    new-array p0, p1, [Lq80;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_8
    new-array p0, p1, [Ll80;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_9
    new-array p0, p1, [Lg80;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_a
    new-array p0, p1, [Lb10;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_b
    new-array p0, p1, [Lrs;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_c
    new-array p0, p1, [Llr;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_d
    new-array p0, p1, [Lgr;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_e
    new-array p0, p1, [Lcr;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_f
    new-array p0, p1, [Lar;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_10
    new-array p0, p1, [Lfq;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_11
    new-array p0, p1, [Ldq;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_12
    new-array p0, p1, [Lcq;

    .line 64
    .line 65
    return-object p0

    .line 66
    :pswitch_13
    new-array p0, p1, [Lql;

    .line 67
    .line 68
    return-object p0

    .line 69
    :pswitch_14
    new-array p0, p1, [Lpl;

    .line 70
    .line 71
    return-object p0

    .line 72
    :pswitch_15
    new-array p0, p1, [Lol;

    .line 73
    .line 74
    return-object p0

    .line 75
    :pswitch_16
    new-array p0, p1, [Lnl;

    .line 76
    .line 77
    return-object p0

    .line 78
    :pswitch_17
    new-array p0, p1, [Lll;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_18
    new-array p0, p1, [Ljl;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_19
    new-array p0, p1, [Lv8;

    .line 85
    .line 86
    return-object p0

    .line 87
    :pswitch_1a
    new-array p0, p1, [Lu8;

    .line 88
    .line 89
    return-object p0

    .line 90
    :pswitch_1b
    new-array p0, p1, [Lj1;

    .line 91
    .line 92
    return-object p0

    .line 93
    :pswitch_1c
    new-array p0, p1, [Ly3;

    .line 94
    .line 95
    return-object p0

    .line 96
    nop

    .line 97
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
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
