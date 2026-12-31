.class public final Loq1;
.super Lap1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic b:I

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/auth/api/signin/RevocationBoundService;)V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, Loq1;->b:I

    .line 25
    const-string v0, "com.google.android.gms.auth.api.signin.internal.IRevocationService"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lap1;-><init>(Ljava/lang/String;I)V

    .line 26
    iput-object p1, p0, Loq1;->c:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lnq1;Lmf1;)V
    .locals 0

    const/4 p1, 0x2

    iput p1, p0, Loq1;->b:I

    .line 23
    iput-object p2, p0, Loq1;->c:Ljava/lang/Object;

    .line 24
    const-string p1, "com.google.android.gms.auth.api.identity.internal.IAuthorizationCallback"

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lap1;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public constructor <init>(Lnq1;Lmf1;I)V
    .locals 0

    .line 1
    iput p3, p0, Loq1;->b:I

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    packed-switch p3, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    iput-object p2, p0, Loq1;->c:Ljava/lang/Object;

    .line 8
    .line 9
    const-string p2, "com.google.android.gms.auth.api.identity.internal.IBeginSignInCallback"

    .line 10
    .line 11
    invoke-direct {p0, p2, p1}, Lap1;-><init>(Ljava/lang/String;I)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :pswitch_0
    iput-object p2, p0, Loq1;->c:Ljava/lang/Object;

    .line 16
    .line 17
    const-string p2, "com.google.android.gms.auth.api.identity.internal.IGetSignInIntentCallback"

    .line 18
    .line 19
    invoke-direct {p0, p2, p1}, Lap1;-><init>(Ljava/lang/String;I)V

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final h(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 6

    .line 1
    iget p3, p0, Loq1;->b:I

    .line 2
    .line 3
    iget-object v0, p0, Loq1;->c:Ljava/lang/Object;

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    packed-switch p3, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast v0, Lcom/google/android/gms/auth/api/signin/RevocationBoundService;

    .line 11
    .line 12
    if-eq p1, v1, :cond_1

    .line 13
    .line 14
    const/4 p2, 0x2

    .line 15
    if-eq p1, p2, :cond_0

    .line 16
    .line 17
    move v1, v2

    .line 18
    goto/16 :goto_5

    .line 19
    .line 20
    :cond_0
    invoke-virtual {p0}, Loq1;->j()V

    .line 21
    .line 22
    .line 23
    invoke-static {v0}, Lmr1;->H(Landroid/content/Context;)Lmr1;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-virtual {p0}, Lmr1;->I()V

    .line 28
    .line 29
    .line 30
    goto/16 :goto_5

    .line 31
    .line 32
    :cond_1
    invoke-virtual {p0}, Loq1;->j()V

    .line 33
    .line 34
    .line 35
    invoke-static {v0}, Lcc1;->a(Landroid/content/Context;)Lcc1;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0}, Lcc1;->b()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    sget-object p2, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->f0:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    .line 44
    .line 45
    const/4 p3, 0x0

    .line 46
    if-eqz p1, :cond_4

    .line 47
    .line 48
    const-string p2, "defaultGoogleSignInAccount"

    .line 49
    .line 50
    invoke-virtual {p0, p2}, Lcc1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    if-eqz v3, :cond_2

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_2
    const-string v3, "googleSignInOptions"

    .line 62
    .line 63
    invoke-static {v3, p2}, Lcc1;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-virtual {p0, p2}, Lcc1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    if-eqz p0, :cond_3

    .line 72
    .line 73
    :try_start_0
    invoke-static {p0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->b(Ljava/lang/String;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    .line 74
    .line 75
    .line 76
    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 77
    move-object p2, p0

    .line 78
    goto :goto_1

    .line 79
    :catch_0
    :cond_3
    :goto_0
    move-object p2, p3

    .line 80
    :cond_4
    :goto_1
    new-instance p0, Lvh0;

    .line 81
    .line 82
    invoke-static {p2}, Lkg2;->f(Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    new-instance v3, Lbj2;

    .line 86
    .line 87
    const/16 v4, 0x13

    .line 88
    .line 89
    invoke-direct {v3, v4}, Lbj2;-><init>(I)V

    .line 90
    .line 91
    .line 92
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 93
    .line 94
    .line 95
    move-result-object v4

    .line 96
    new-instance v5, Lfc0;

    .line 97
    .line 98
    invoke-direct {v5, v3, v4}, Lfc0;-><init>(Lbj2;Landroid/os/Looper;)V

    .line 99
    .line 100
    .line 101
    sget-object v3, Lz5;->a:Lao;

    .line 102
    .line 103
    invoke-direct {p0, v0, v3, p2, v5}, Lgc0;-><init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V

    .line 104
    .line 105
    .line 106
    const/16 p2, 0x1a

    .line 107
    .line 108
    const/4 v0, 0x3

    .line 109
    iget-object v3, p0, Lgc0;->a:Landroid/content/Context;

    .line 110
    .line 111
    iget-object v4, p0, Lgc0;->h:Lfp1;

    .line 112
    .line 113
    if-eqz p1, :cond_9

    .line 114
    .line 115
    invoke-virtual {p0}, Lvh0;->f()I

    .line 116
    .line 117
    .line 118
    move-result p0

    .line 119
    if-ne p0, v0, :cond_5

    .line 120
    .line 121
    move v2, v1

    .line 122
    :cond_5
    sget-object p0, Llr1;->a:Lat;

    .line 123
    .line 124
    iget p1, p0, Lat;->W:I

    .line 125
    .line 126
    if-gt p1, v0, :cond_6

    .line 127
    .line 128
    iget-object p1, p0, Lat;->X:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast p1, Ljava/lang/String;

    .line 131
    .line 132
    iget-object p0, p0, Lat;->Y:Ljava/lang/Object;

    .line 133
    .line 134
    check-cast p0, Ljava/lang/String;

    .line 135
    .line 136
    const-string v0, "Revoking access"

    .line 137
    .line 138
    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object p0

    .line 142
    invoke-static {p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    :cond_6
    invoke-static {v3}, Lcc1;->a(Landroid/content/Context;)Lcc1;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    const-string p1, "refreshToken"

    .line 150
    .line 151
    invoke-virtual {p0, p1}, Lcc1;->d(Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object p0

    .line 155
    invoke-static {v3}, Llr1;->a(Landroid/content/Context;)V

    .line 156
    .line 157
    .line 158
    if-eqz v2, :cond_8

    .line 159
    .line 160
    if-nez p0, :cond_7

    .line 161
    .line 162
    sget-object p0, Ltq1;->X:Lat;

    .line 163
    .line 164
    new-instance p0, Lcom/google/android/gms/common/api/Status;

    .line 165
    .line 166
    const/4 p1, 0x4

    .line 167
    invoke-direct {p0, p1, p3, p3, p3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 168
    .line 169
    .line 170
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/Status;->b()Z

    .line 171
    .line 172
    .line 173
    move-result p1

    .line 174
    xor-int/2addr p1, v1

    .line 175
    const-string p3, "Status code must not be SUCCESS"

    .line 176
    .line 177
    invoke-static {p3, p1}, Lkg2;->a(Ljava/lang/String;Z)V

    .line 178
    .line 179
    .line 180
    new-instance p1, Lzp1;

    .line 181
    .line 182
    invoke-direct {p1, p0}, Lzp1;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {p1, p0}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->e(Ll21;)V

    .line 186
    .line 187
    .line 188
    goto :goto_2

    .line 189
    :cond_7
    new-instance p1, Ltq1;

    .line 190
    .line 191
    invoke-direct {p1, p0}, Ltq1;-><init>(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    new-instance p0, Ljava/lang/Thread;

    .line 195
    .line 196
    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 200
    .line 201
    .line 202
    iget-object p1, p1, Ltq1;->W:Lxb1;

    .line 203
    .line 204
    goto :goto_2

    .line 205
    :cond_8
    new-instance p1, Lhr1;

    .line 206
    .line 207
    invoke-direct {p1, v4, v1}, Lhr1;-><init>(Lfp1;I)V

    .line 208
    .line 209
    .line 210
    invoke-virtual {v4, p1}, Lfp1;->a(Lhr1;)Lhr1;

    .line 211
    .line 212
    .line 213
    :goto_2
    new-instance p0, Ls00;

    .line 214
    .line 215
    invoke-direct {p0, p2}, Ls00;-><init>(I)V

    .line 216
    .line 217
    .line 218
    new-instance p2, Lmf1;

    .line 219
    .line 220
    invoke-direct {p2}, Lmf1;-><init>()V

    .line 221
    .line 222
    .line 223
    new-instance p3, Lxo1;

    .line 224
    .line 225
    invoke-direct {p3, p1, p2, p0}, Lxo1;-><init>(Lcom/google/android/gms/common/api/internal/BasePendingResult;Lmf1;Ls00;)V

    .line 226
    .line 227
    .line 228
    invoke-virtual {p1, p3}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->a(Lxo1;)V

    .line 229
    .line 230
    .line 231
    goto :goto_5

    .line 232
    :cond_9
    invoke-virtual {p0}, Lvh0;->f()I

    .line 233
    .line 234
    .line 235
    move-result p0

    .line 236
    if-ne p0, v0, :cond_a

    .line 237
    .line 238
    move p0, v1

    .line 239
    goto :goto_3

    .line 240
    :cond_a
    move p0, v2

    .line 241
    :goto_3
    sget-object p1, Llr1;->a:Lat;

    .line 242
    .line 243
    iget p3, p1, Lat;->W:I

    .line 244
    .line 245
    if-gt p3, v0, :cond_b

    .line 246
    .line 247
    iget-object p3, p1, Lat;->X:Ljava/lang/Object;

    .line 248
    .line 249
    check-cast p3, Ljava/lang/String;

    .line 250
    .line 251
    iget-object p1, p1, Lat;->Y:Ljava/lang/Object;

    .line 252
    .line 253
    check-cast p1, Ljava/lang/String;

    .line 254
    .line 255
    const-string v0, "Signing out"

    .line 256
    .line 257
    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object p1

    .line 261
    invoke-static {p3, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 262
    .line 263
    .line 264
    :cond_b
    invoke-static {v3}, Llr1;->a(Landroid/content/Context;)V

    .line 265
    .line 266
    .line 267
    if-eqz p0, :cond_c

    .line 268
    .line 269
    new-instance p0, Lxb1;

    .line 270
    .line 271
    invoke-direct {p0, v4}, Lcom/google/android/gms/common/api/internal/BasePendingResult;-><init>(Lfp1;)V

    .line 272
    .line 273
    .line 274
    sget-object p1, Lcom/google/android/gms/common/api/Status;->Z:Lcom/google/android/gms/common/api/Status;

    .line 275
    .line 276
    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->e(Ll21;)V

    .line 277
    .line 278
    .line 279
    goto :goto_4

    .line 280
    :cond_c
    new-instance p0, Lhr1;

    .line 281
    .line 282
    invoke-direct {p0, v4, v2}, Lhr1;-><init>(Lfp1;I)V

    .line 283
    .line 284
    .line 285
    invoke-virtual {v4, p0}, Lfp1;->a(Lhr1;)Lhr1;

    .line 286
    .line 287
    .line 288
    :goto_4
    new-instance p1, Ls00;

    .line 289
    .line 290
    invoke-direct {p1, p2}, Ls00;-><init>(I)V

    .line 291
    .line 292
    .line 293
    new-instance p2, Lmf1;

    .line 294
    .line 295
    invoke-direct {p2}, Lmf1;-><init>()V

    .line 296
    .line 297
    .line 298
    new-instance p3, Lxo1;

    .line 299
    .line 300
    invoke-direct {p3, p0, p2, p1}, Lxo1;-><init>(Lcom/google/android/gms/common/api/internal/BasePendingResult;Lmf1;Ls00;)V

    .line 301
    .line 302
    .line 303
    invoke-virtual {p0, p3}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->a(Lxo1;)V

    .line 304
    .line 305
    .line 306
    :goto_5
    return v1

    .line 307
    :pswitch_0
    if-ne p1, v1, :cond_e

    .line 308
    .line 309
    sget-object p0, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 310
    .line 311
    invoke-static {p2, p0}, Lbr1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 312
    .line 313
    .line 314
    move-result-object p0

    .line 315
    check-cast p0, Lcom/google/android/gms/common/api/Status;

    .line 316
    .line 317
    sget-object p1, Lj6;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 318
    .line 319
    invoke-static {p2, p1}, Lbr1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 320
    .line 321
    .line 322
    move-result-object p1

    .line 323
    check-cast p1, Lj6;

    .line 324
    .line 325
    invoke-static {p2}, Lbr1;->c(Landroid/os/Parcel;)V

    .line 326
    .line 327
    .line 328
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/Status;->b()Z

    .line 329
    .line 330
    .line 331
    move-result p2

    .line 332
    check-cast v0, Lmf1;

    .line 333
    .line 334
    if-eqz p2, :cond_d

    .line 335
    .line 336
    invoke-virtual {v0, p1}, Lmf1;->b(Ljava/lang/Object;)V

    .line 337
    .line 338
    .line 339
    goto :goto_6

    .line 340
    :cond_d
    invoke-static {p0}, Lfv1;->a(Lcom/google/android/gms/common/api/Status;)Lv3;

    .line 341
    .line 342
    .line 343
    move-result-object p0

    .line 344
    invoke-virtual {v0, p0}, Lmf1;->a(Ljava/lang/Exception;)V

    .line 345
    .line 346
    .line 347
    goto :goto_6

    .line 348
    :cond_e
    move v1, v2

    .line 349
    :goto_6
    return v1

    .line 350
    :pswitch_1
    if-ne p1, v1, :cond_f

    .line 351
    .line 352
    sget-object p0, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 353
    .line 354
    invoke-static {p2, p0}, Lbr1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 355
    .line 356
    .line 357
    move-result-object p0

    .line 358
    check-cast p0, Lcom/google/android/gms/common/api/Status;

    .line 359
    .line 360
    sget-object p1, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 361
    .line 362
    invoke-static {p2, p1}, Lbr1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 363
    .line 364
    .line 365
    move-result-object p1

    .line 366
    check-cast p1, Landroid/app/PendingIntent;

    .line 367
    .line 368
    invoke-static {p2}, Lbr1;->c(Landroid/os/Parcel;)V

    .line 369
    .line 370
    .line 371
    check-cast v0, Lmf1;

    .line 372
    .line 373
    invoke-static {p0, p1, v0}, Ljh2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lmf1;)V

    .line 374
    .line 375
    .line 376
    goto :goto_7

    .line 377
    :cond_f
    move v1, v2

    .line 378
    :goto_7
    return v1

    .line 379
    :pswitch_2
    if-ne p1, v1, :cond_10

    .line 380
    .line 381
    sget-object p0, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 382
    .line 383
    invoke-static {p2, p0}, Lbr1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 384
    .line 385
    .line 386
    move-result-object p0

    .line 387
    check-cast p0, Lcom/google/android/gms/common/api/Status;

    .line 388
    .line 389
    sget-object p1, Lr9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 390
    .line 391
    invoke-static {p2, p1}, Lbr1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 392
    .line 393
    .line 394
    move-result-object p1

    .line 395
    check-cast p1, Lr9;

    .line 396
    .line 397
    invoke-static {p2}, Lbr1;->c(Landroid/os/Parcel;)V

    .line 398
    .line 399
    .line 400
    check-cast v0, Lmf1;

    .line 401
    .line 402
    invoke-static {p0, p1, v0}, Ljh2;->a(Lcom/google/android/gms/common/api/Status;Ljava/lang/Object;Lmf1;)V

    .line 403
    .line 404
    .line 405
    goto :goto_8

    .line 406
    :cond_10
    move v1, v2

    .line 407
    :goto_8
    return v1

    .line 408
    nop

    .line 409
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public j()V
    .locals 7

    .line 1
    iget-object p0, p0, Loq1;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lcom/google/android/gms/auth/api/signin/RevocationBoundService;

    .line 4
    .line 5
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const-string v1, "com.google.android.gms"

    .line 10
    .line 11
    invoke-static {p0}, Lho1;->a(Landroid/content/Context;)Lht;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    :try_start_0
    iget-object v2, v2, Lht;->a:Landroid/content/Context;

    .line 16
    .line 17
    const-string v3, "appops"

    .line 18
    .line 19
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    check-cast v2, Landroid/app/AppOpsManager;

    .line 24
    .line 25
    if-eqz v2, :cond_6

    .line 26
    .line 27
    invoke-virtual {v2, v0, v1}, Landroid/app/AppOpsManager;->checkPackage(ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    const/16 v2, 0x40

    .line 35
    .line 36
    :try_start_1
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 37
    .line 38
    .line 39
    move-result-object v0
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_1

    .line 40
    invoke-static {p0}, Lyc0;->u(Landroid/content/Context;)Lyc0;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    if-eqz v0, :cond_7

    .line 45
    .line 46
    const/4 v3, 0x0

    .line 47
    invoke-static {v0, v3}, Lyc0;->O(Landroid/content/pm/PackageInfo;Z)Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-eqz v4, :cond_0

    .line 52
    .line 53
    goto/16 :goto_4

    .line 54
    .line 55
    :cond_0
    const/4 v4, 0x1

    .line 56
    invoke-static {v0, v4}, Lyc0;->O(Landroid/content/pm/PackageInfo;Z)Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_7

    .line 61
    .line 62
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast p0, Landroid/content/Context;

    .line 65
    .line 66
    sget-boolean v0, Lnc0;->c:Z

    .line 67
    .line 68
    if-nez v0, :cond_3

    .line 69
    .line 70
    :try_start_2
    invoke-static {p0}, Lho1;->a(Landroid/content/Context;)Lht;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 75
    .line 76
    const/16 v6, 0x1c

    .line 77
    .line 78
    if-lt v5, v6, :cond_1

    .line 79
    .line 80
    const v2, 0x8000040

    .line 81
    .line 82
    .line 83
    :cond_1
    iget-object v0, v0, Lht;->a:Landroid/content/Context;

    .line 84
    .line 85
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    invoke-static {p0}, Lyc0;->u(Landroid/content/Context;)Lyc0;

    .line 94
    .line 95
    .line 96
    if-eqz v0, :cond_2

    .line 97
    .line 98
    invoke-static {v0, v3}, Lyc0;->O(Landroid/content/pm/PackageInfo;Z)Z

    .line 99
    .line 100
    .line 101
    move-result p0

    .line 102
    if-nez p0, :cond_2

    .line 103
    .line 104
    invoke-static {v0, v4}, Lyc0;->O(Landroid/content/pm/PackageInfo;Z)Z

    .line 105
    .line 106
    .line 107
    move-result p0

    .line 108
    if-eqz p0, :cond_2

    .line 109
    .line 110
    sput-boolean v4, Lnc0;->b:Z

    .line 111
    .line 112
    goto :goto_0

    .line 113
    :catchall_0
    move-exception p0

    .line 114
    goto :goto_2

    .line 115
    :catch_0
    move-exception p0

    .line 116
    goto :goto_1

    .line 117
    :cond_2
    sput-boolean v3, Lnc0;->b:Z
    :try_end_2
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 118
    .line 119
    :goto_0
    sput-boolean v4, Lnc0;->c:Z

    .line 120
    .line 121
    goto :goto_3

    .line 122
    :goto_1
    :try_start_3
    const-string v0, "GooglePlayServicesUtil"

    .line 123
    .line 124
    const-string v1, "Cannot find Google Play services package name."

    .line 125
    .line 126
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 127
    .line 128
    .line 129
    sput-boolean v4, Lnc0;->c:Z

    .line 130
    .line 131
    goto :goto_3

    .line 132
    :goto_2
    sput-boolean v4, Lnc0;->c:Z

    .line 133
    .line 134
    throw p0

    .line 135
    :cond_3
    :goto_3
    sget-boolean p0, Lnc0;->b:Z

    .line 136
    .line 137
    if-nez p0, :cond_5

    .line 138
    .line 139
    const-string p0, "user"

    .line 140
    .line 141
    sget-object v0, Landroid/os/Build;->TYPE:Ljava/lang/String;

    .line 142
    .line 143
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    move-result p0

    .line 147
    if-nez p0, :cond_4

    .line 148
    .line 149
    goto :goto_4

    .line 150
    :cond_4
    const-string p0, "GoogleSignatureVerifier"

    .line 151
    .line 152
    const-string v0, "Test-keys aren\'t accepted on this build."

    .line 153
    .line 154
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    .line 156
    .line 157
    goto :goto_5

    .line 158
    :cond_5
    :goto_4
    return-void

    .line 159
    :catch_1
    const/4 p0, 0x3

    .line 160
    const-string v0, "UidVerifier"

    .line 161
    .line 162
    invoke-static {v0, p0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 163
    .line 164
    .line 165
    move-result p0

    .line 166
    if-eqz p0, :cond_7

    .line 167
    .line 168
    const-string p0, "Package manager can\'t find google play services package, defaulting to false"

    .line 169
    .line 170
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 171
    .line 172
    .line 173
    goto :goto_5

    .line 174
    :cond_6
    :try_start_4
    new-instance p0, Ljava/lang/NullPointerException;

    .line 175
    .line 176
    const-string v0, "context.getSystemService(Context.APP_OPS_SERVICE) is null"

    .line 177
    .line 178
    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    throw p0
    :try_end_4
    .catch Ljava/lang/SecurityException; {:try_start_4 .. :try_end_4} :catch_2

    .line 182
    :catch_2
    :cond_7
    :goto_5
    new-instance p0, Ljava/lang/SecurityException;

    .line 183
    .line 184
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 185
    .line 186
    .line 187
    move-result v0

    .line 188
    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v1

    .line 192
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 193
    .line 194
    .line 195
    move-result v1

    .line 196
    add-int/lit8 v1, v1, 0x29

    .line 197
    .line 198
    new-instance v2, Ljava/lang/StringBuilder;

    .line 199
    .line 200
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 201
    .line 202
    .line 203
    const-string v1, "Calling UID "

    .line 204
    .line 205
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    .line 207
    .line 208
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 209
    .line 210
    .line 211
    const-string v0, " is not Google Play services."

    .line 212
    .line 213
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 214
    .line 215
    .line 216
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    invoke-direct {p0, v0}, Ljava/lang/SecurityException;-><init>(Ljava/lang/String;)V

    .line 221
    .line 222
    .line 223
    throw p0
.end method
