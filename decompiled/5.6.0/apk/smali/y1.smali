.class public final synthetic Ly1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lj90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 11
    iput p1, p0, Ly1;->V:I

    iput-object p2, p0, Ly1;->W:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcg;Landroidx/camera/camera2/compat/quirk/AeFpsRangeLegacyQuirk;)V
    .locals 0

    .line 12
    const/4 p2, 0x0

    iput p2, p0, Ly1;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ly1;->W:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lff;Lpg;)V
    .locals 0

    .line 1
    const/16 p1, 0x13

    .line 2
    .line 3
    iput p1, p0, Ly1;->V:I

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p2, p0, Ly1;->W:Ljava/lang/Object;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 14

    .line 1
    iget v0, p0, Ly1;->V:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x0

    .line 6
    iget-object p0, p0, Ly1;->W:Ljava/lang/Object;

    .line 7
    .line 8
    packed-switch v0, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    check-cast p0, Lro1;

    .line 12
    .line 13
    iget-object p0, p0, Lro1;->a:Lcg;

    .line 14
    .line 15
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    check-cast p0, Lfc;

    .line 21
    .line 22
    invoke-virtual {p0, v0}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    if-eqz p0, :cond_0

    .line 27
    .line 28
    move-object v3, p0

    .line 29
    check-cast v3, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const-string p0, "Required value was null."

    .line 33
    .line 34
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    :goto_0
    return-object v3

    .line 38
    :pswitch_0
    check-cast p0, Lgo1;

    .line 39
    .line 40
    iget-boolean v0, p0, Lgo1;->n:Z

    .line 41
    .line 42
    if-eqz v0, :cond_1

    .line 43
    .line 44
    iget-object p0, p0, Lgo1;->e:Lnw0;

    .line 45
    .line 46
    if-eqz p0, :cond_1

    .line 47
    .line 48
    invoke-interface {p0}, Lnw0;->start()V

    .line 49
    .line 50
    .line 51
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_1
    check-cast p0, Lmr1;

    .line 55
    .line 56
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast p0, Lbh;

    .line 59
    .line 60
    invoke-virtual {p0}, Lbh;->a()Lrz0;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    const-class v0, Landroidx/camera/camera2/compat/quirk/UltraWideFlashCaptureUnderexposureQuirk;

    .line 65
    .line 66
    invoke-virtual {p0, v0}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 67
    .line 68
    .line 69
    move-result p0

    .line 70
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    return-object p0

    .line 75
    :pswitch_2
    check-cast p0, Ld1;

    .line 76
    .line 77
    invoke-virtual {p0}, Ld1;->a()Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    check-cast p0, Ljava/util/concurrent/Executor;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_3
    check-cast p0, Lj90;

    .line 85
    .line 86
    invoke-interface {p0}, Lj90;->a()Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    check-cast p0, Landroid/os/Handler;

    .line 91
    .line 92
    return-object p0

    .line 93
    :pswitch_4
    check-cast p0, Lpg;

    .line 94
    .line 95
    new-instance v0, Landroid/os/HandlerThread;

    .line 96
    .line 97
    const-string v1, "CXCP-Camera-H"

    .line 98
    .line 99
    const/4 v3, -0x3

    .line 100
    invoke-direct {v0, v1, v3}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 104
    .line 105
    .line 106
    sget-object v1, Lmg;->THREAD:Lmg;

    .line 107
    .line 108
    new-instance v3, Lkg1;

    .line 109
    .line 110
    invoke-direct {v3, v2, v0}, Lkg1;-><init>(ILjava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, v1, v3}, Lpg;->a(Lmg;Ljava/lang/Runnable;)V

    .line 114
    .line 115
    .line 116
    new-instance p0, Landroid/os/Handler;

    .line 117
    .line 118
    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-direct {p0, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 123
    .line 124
    .line 125
    return-object p0

    .line 126
    :pswitch_5
    check-cast p0, Ldh1;

    .line 127
    .line 128
    iget-object v0, p0, Ldh1;->c:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v0, Lm40;

    .line 131
    .line 132
    if-eqz v0, :cond_2

    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_2
    iget-object p0, p0, Ldh1;->b:Ljava/lang/Object;

    .line 136
    .line 137
    move-object v0, p0

    .line 138
    check-cast v0, Landroid/content/Context;

    .line 139
    .line 140
    :goto_1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    new-instance v0, Ljava/lang/StringBuilder;

    .line 145
    .line 146
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    const-string p0, ".flutter.share_provider"

    .line 153
    .line 154
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 158
    .line 159
    .line 160
    move-result-object p0

    .line 161
    return-object p0

    .line 162
    :pswitch_6
    check-cast p0, Lwi;

    .line 163
    .line 164
    invoke-virtual {p0}, Lwi;->a()Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object p0

    .line 168
    check-cast p0, Ljava/io/File;

    .line 169
    .line 170
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 175
    .line 176
    .line 177
    const-string v2, ""

    .line 178
    .line 179
    const/16 v4, 0x2e

    .line 180
    .line 181
    invoke-static {v0, v4}, Lgd1;->g(Ljava/lang/String;C)I

    .line 182
    .line 183
    .line 184
    move-result v4

    .line 185
    const/4 v5, -0x1

    .line 186
    if-ne v4, v5, :cond_3

    .line 187
    .line 188
    goto :goto_2

    .line 189
    :cond_3
    add-int/2addr v4, v1

    .line 190
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 191
    .line 192
    .line 193
    move-result v1

    .line 194
    invoke-virtual {v0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v2

    .line 198
    :goto_2
    const-string v0, "preferences_pb"

    .line 199
    .line 200
    invoke-virtual {v2, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    move-result v0

    .line 204
    if-eqz v0, :cond_4

    .line 205
    .line 206
    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    .line 207
    .line 208
    .line 209
    move-result-object v3

    .line 210
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 211
    .line 212
    .line 213
    goto :goto_3

    .line 214
    :cond_4
    const-string v0, "File extension for file: "

    .line 215
    .line 216
    const-string v1, " does not match required extension for Preferences file: preferences_pb"

    .line 217
    .line 218
    invoke-static {v0, p0, v1}, Lb5;->p(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 219
    .line 220
    .line 221
    :goto_3
    return-object v3

    .line 222
    :pswitch_7
    check-cast p0, Lut0;

    .line 223
    .line 224
    new-instance v0, Lst0;

    .line 225
    .line 226
    invoke-direct {v0, p0}, Lst0;-><init>(Lut0;)V

    .line 227
    .line 228
    .line 229
    return-object v0

    .line 230
    :pswitch_8
    check-cast p0, Lgr0;

    .line 231
    .line 232
    iget-object p0, p0, Lgr0;->V:Lm40;

    .line 233
    .line 234
    const-string v0, "camera"

    .line 235
    .line 236
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 237
    .line 238
    .line 239
    move-result-object p0

    .line 240
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 241
    .line 242
    .line 243
    check-cast p0, Landroid/hardware/camera2/CameraManager;

    .line 244
    .line 245
    return-object p0

    .line 246
    :pswitch_9
    check-cast p0, Lat/noah/mindy_glass/MainActivity;

    .line 247
    .line 248
    sget v0, Lat/noah/mindy_glass/MainActivity;->c0:I

    .line 249
    .line 250
    new-instance v0, Lwm0;

    .line 251
    .line 252
    invoke-direct {v0, p0}, Lwm0;-><init>(Landroid/app/Activity;)V

    .line 253
    .line 254
    .line 255
    return-object v0

    .line 256
    :pswitch_a
    check-cast p0, Ldl0;

    .line 257
    .line 258
    iget-object p0, p0, Ldl0;->W:Landroid/content/Context;

    .line 259
    .line 260
    if-eqz p0, :cond_5

    .line 261
    .line 262
    const-string v0, "FlutterSharedPreferences"

    .line 263
    .line 264
    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 265
    .line 266
    .line 267
    move-result-object p0

    .line 268
    return-object p0

    .line 269
    :cond_5
    const-string p0, "context"

    .line 270
    .line 271
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 272
    .line 273
    .line 274
    throw v3

    .line 275
    :pswitch_b
    check-cast p0, Ljava/io/File;

    .line 276
    .line 277
    sget-object v0, Le30;->d:Ljava/lang/Object;

    .line 278
    .line 279
    monitor-enter v0

    .line 280
    :try_start_0
    sget-object v1, Le30;->c:Ljava/util/LinkedHashSet;

    .line 281
    .line 282
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 283
    .line 284
    .line 285
    move-result-object p0

    .line 286
    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 287
    .line 288
    .line 289
    monitor-exit v0

    .line 290
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 291
    .line 292
    return-object p0

    .line 293
    :catchall_0
    move-exception p0

    .line 294
    monitor-exit v0

    .line 295
    throw p0

    .line 296
    :pswitch_c
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;

    .line 297
    .line 298
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;->$r8$lambda$0CceaXcXO808hVbG1PFwXNfQChw(Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;)Lkotlin/Unit;

    .line 299
    .line 300
    .line 301
    move-result-object p0

    .line 302
    return-object p0

    .line 303
    :pswitch_d
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/createpublickeycredential/CredentialProviderCreatePublicKeyCredentialController;

    .line 304
    .line 305
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identityauth/createpublickeycredential/CredentialProviderCreatePublicKeyCredentialController;->$r8$lambda$GvK00uElfYLpBvi_bqSrzcaE3Io(Landroidx/credentials/playservices/controllers/identityauth/createpublickeycredential/CredentialProviderCreatePublicKeyCredentialController;)Lkotlin/Unit;

    .line 306
    .line 307
    .line 308
    move-result-object p0

    .line 309
    return-object p0

    .line 310
    :pswitch_e
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;

    .line 311
    .line 312
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;->$r8$lambda$GFlJXL-70gAT0nTUSI_7R5m2R5o(Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;)Lkotlin/Unit;

    .line 313
    .line 314
    .line 315
    move-result-object p0

    .line 316
    return-object p0

    .line 317
    :pswitch_f
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;

    .line 318
    .line 319
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;->$r8$lambda$OYhwB46TeeE95vp-UZIRG4p_SnE(Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;)Lkotlin/Unit;

    .line 320
    .line 321
    .line 322
    move-result-object p0

    .line 323
    return-object p0

    .line 324
    :pswitch_10
    check-cast p0, Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;

    .line 325
    .line 326
    invoke-static {p0}, Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;->$r8$lambda$oEITb7BsTfA8aCvvb7LhtES9DOA(Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;)Lkotlin/Unit;

    .line 327
    .line 328
    .line 329
    move-result-object p0

    .line 330
    return-object p0

    .line 331
    :pswitch_11
    check-cast p0, Lvj;

    .line 332
    .line 333
    iget-object p0, p0, Lvj;->a:Lly0;

    .line 334
    .line 335
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 336
    .line 337
    .line 338
    move-result-object p0

    .line 339
    check-cast p0, Luj;

    .line 340
    .line 341
    return-object p0

    .line 342
    :pswitch_12
    check-cast p0, Luj;

    .line 343
    .line 344
    iget-object p0, p0, Luj;->a:Lly0;

    .line 345
    .line 346
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object p0

    .line 350
    check-cast p0, Lyj1;

    .line 351
    .line 352
    return-object p0

    .line 353
    :pswitch_13
    check-cast p0, Lbh;

    .line 354
    .line 355
    const-string v0, "Motorola"

    .line 356
    .line 357
    const-string v4, "CXCP"

    .line 358
    .line 359
    const-string v5, "Huawei"

    .line 360
    .line 361
    const-string v6, "Samsung"

    .line 362
    .line 363
    sget-object v7, Lpz0;->c:Lpz0;

    .line 364
    .line 365
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 366
    .line 367
    .line 368
    :try_start_1
    iget-object v7, v7, Lpz0;->a:Lbs0;
    :try_end_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    .line 369
    .line 370
    :try_start_2
    iget-object v7, v7, Lbs0;->d:Ljava/lang/Object;

    .line 371
    .line 372
    check-cast v7, Ljava/util/concurrent/atomic/AtomicReference;

    .line 373
    .line 374
    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 375
    .line 376
    .line 377
    move-result-object v7

    .line 378
    instance-of v8, v7, Lg8;

    .line 379
    .line 380
    if-eqz v8, :cond_6

    .line 381
    .line 382
    new-instance v7, Lwg0;

    .line 383
    .line 384
    invoke-direct {v7, v1, v3}, Lwg0;-><init>(ILjava/lang/Object;)V

    .line 385
    .line 386
    .line 387
    goto :goto_4

    .line 388
    :cond_6
    invoke-static {v7}, Lct1;->c(Ljava/lang/Object;)Lwg0;

    .line 389
    .line 390
    .line 391
    move-result-object v7
    :try_end_2
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 392
    :goto_4
    :try_start_3
    invoke-interface {v7}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 393
    .line 394
    .line 395
    move-result-object v3

    .line 396
    check-cast v3, Loz0;
    :try_end_3
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_3 .. :try_end_3} :catch_1

    .line 397
    .line 398
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 399
    .line 400
    .line 401
    new-instance v7, Ljava/util/ArrayList;

    .line 402
    .line 403
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 404
    .line 405
    .line 406
    iget-object v8, p0, Lbh;->a:Lcg;

    .line 407
    .line 408
    if-nez v8, :cond_8

    .line 409
    .line 410
    invoke-static {}, Lnf2;->f()Z

    .line 411
    .line 412
    .line 413
    move-result p0

    .line 414
    if-eqz p0, :cond_7

    .line 415
    .line 416
    const-string p0, "Failed to enable quirks: camera metadata injection failed"

    .line 417
    .line 418
    invoke-static {v4, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 419
    .line 420
    .line 421
    :cond_7
    new-instance p0, Lrz0;

    .line 422
    .line 423
    invoke-direct {p0, v7}, Lrz0;-><init>(Ljava/util/ArrayList;)V

    .line 424
    .line 425
    .line 426
    goto/16 :goto_28

    .line 427
    .line 428
    :cond_8
    const-class v4, Landroidx/camera/camera2/compat/quirk/AeFpsRangeLegacyQuirk;

    .line 429
    .line 430
    sget-object v9, Lcg;->g:Lbg;

    .line 431
    .line 432
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 433
    .line 434
    .line 435
    invoke-static {v8}, Lbg;->c(Lcg;)Z

    .line 436
    .line 437
    .line 438
    move-result v9

    .line 439
    invoke-virtual {v3, v4, v9}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 440
    .line 441
    .line 442
    move-result v4

    .line 443
    if-eqz v4, :cond_9

    .line 444
    .line 445
    new-instance v4, Landroidx/camera/camera2/compat/quirk/AeFpsRangeLegacyQuirk;

    .line 446
    .line 447
    invoke-direct {v4, v8}, Landroidx/camera/camera2/compat/quirk/AeFpsRangeLegacyQuirk;-><init>(Lcg;)V

    .line 448
    .line 449
    .line 450
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 451
    .line 452
    .line 453
    :cond_9
    const-class v4, Landroidx/camera/camera2/compat/quirk/AfRegionFlipHorizontallyQuirk;

    .line 454
    .line 455
    sget-object v9, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 456
    .line 457
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 458
    .line 459
    .line 460
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 461
    .line 462
    .line 463
    move-result v9

    .line 464
    if-nez v9, :cond_a

    .line 465
    .line 466
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 467
    .line 468
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 469
    .line 470
    .line 471
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 472
    .line 473
    .line 474
    move-result v9

    .line 475
    if-eqz v9, :cond_c

    .line 476
    .line 477
    :cond_a
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 478
    .line 479
    const/16 v10, 0x21

    .line 480
    .line 481
    if-ge v9, v10, :cond_c

    .line 482
    .line 483
    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 484
    .line 485
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 486
    .line 487
    .line 488
    move-object v10, v8

    .line 489
    check-cast v10, Lfc;

    .line 490
    .line 491
    invoke-virtual {v10, v9}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 492
    .line 493
    .line 494
    move-result-object v9

    .line 495
    check-cast v9, Ljava/lang/Integer;

    .line 496
    .line 497
    if-nez v9, :cond_b

    .line 498
    .line 499
    goto :goto_5

    .line 500
    :cond_b
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 501
    .line 502
    .line 503
    move-result v9

    .line 504
    if-nez v9, :cond_c

    .line 505
    .line 506
    move v9, v1

    .line 507
    goto :goto_6

    .line 508
    :cond_c
    :goto_5
    move v9, v2

    .line 509
    :goto_6
    invoke-virtual {v3, v4, v9}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 510
    .line 511
    .line 512
    move-result v4

    .line 513
    if-eqz v4, :cond_d

    .line 514
    .line 515
    new-instance v4, Landroidx/camera/camera2/compat/quirk/AfRegionFlipHorizontallyQuirk;

    .line 516
    .line 517
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 518
    .line 519
    .line 520
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 521
    .line 522
    .line 523
    :cond_d
    const-class v4, Landroidx/camera/camera2/compat/quirk/AspectRatioLegacyApi21Quirk;

    .line 524
    .line 525
    invoke-static {v8}, Lbg;->c(Lcg;)Z

    .line 526
    .line 527
    .line 528
    invoke-virtual {v3, v4, v2}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 529
    .line 530
    .line 531
    move-result v4

    .line 532
    if-eqz v4, :cond_e

    .line 533
    .line 534
    new-instance v4, Landroidx/camera/camera2/compat/quirk/AspectRatioLegacyApi21Quirk;

    .line 535
    .line 536
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 537
    .line 538
    .line 539
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 540
    .line 541
    .line 542
    :cond_e
    const-class v4, Landroidx/camera/camera2/compat/quirk/CamcorderProfileResolutionQuirk;

    .line 543
    .line 544
    invoke-static {v8}, Lbg;->c(Lcg;)Z

    .line 545
    .line 546
    .line 547
    move-result v9

    .line 548
    invoke-virtual {v3, v4, v9}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 549
    .line 550
    .line 551
    move-result v4

    .line 552
    if-eqz v4, :cond_f

    .line 553
    .line 554
    new-instance v4, Landroidx/camera/camera2/compat/quirk/CamcorderProfileResolutionQuirk;

    .line 555
    .line 556
    iget-object p0, p0, Lbh;->b:Lhc1;

    .line 557
    .line 558
    invoke-direct {v4, p0}, Landroidx/camera/camera2/compat/quirk/CamcorderProfileResolutionQuirk;-><init>(Lhc1;)V

    .line 559
    .line 560
    .line 561
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 562
    .line 563
    .line 564
    :cond_f
    const-class p0, Landroidx/camera/camera2/compat/quirk/CameraNoResponseWhenEnablingFlashQuirk;

    .line 565
    .line 566
    sget-object v4, Landroidx/camera/camera2/compat/quirk/CameraNoResponseWhenEnablingFlashQuirk;->a:Ljava/util/List;

    .line 567
    .line 568
    sget-object v9, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 569
    .line 570
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 571
    .line 572
    .line 573
    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 574
    .line 575
    invoke-virtual {v9, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 576
    .line 577
    .line 578
    move-result-object v9

    .line 579
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 580
    .line 581
    .line 582
    invoke-interface {v4, v9}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 583
    .line 584
    .line 585
    move-result v4

    .line 586
    if-eqz v4, :cond_11

    .line 587
    .line 588
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 589
    .line 590
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 591
    .line 592
    .line 593
    move-object v9, v8

    .line 594
    check-cast v9, Lfc;

    .line 595
    .line 596
    invoke-virtual {v9, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 597
    .line 598
    .line 599
    move-result-object v4

    .line 600
    check-cast v4, Ljava/lang/Integer;

    .line 601
    .line 602
    if-nez v4, :cond_10

    .line 603
    .line 604
    goto :goto_7

    .line 605
    :cond_10
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 606
    .line 607
    .line 608
    move-result v4

    .line 609
    if-ne v4, v1, :cond_11

    .line 610
    .line 611
    move v4, v1

    .line 612
    goto :goto_8

    .line 613
    :cond_11
    :goto_7
    move v4, v2

    .line 614
    :goto_8
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 615
    .line 616
    .line 617
    move-result p0

    .line 618
    if-eqz p0, :cond_12

    .line 619
    .line 620
    new-instance p0, Landroidx/camera/camera2/compat/quirk/CameraNoResponseWhenEnablingFlashQuirk;

    .line 621
    .line 622
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 623
    .line 624
    .line 625
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 626
    .line 627
    .line 628
    :cond_12
    const-class p0, Landroidx/camera/camera2/compat/quirk/CaptureSessionStuckQuirk;

    .line 629
    .line 630
    invoke-virtual {v3, p0, v2}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 631
    .line 632
    .line 633
    move-result p0

    .line 634
    if-eqz p0, :cond_13

    .line 635
    .line 636
    new-instance p0, Landroidx/camera/camera2/compat/quirk/CaptureSessionStuckQuirk;

    .line 637
    .line 638
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 639
    .line 640
    .line 641
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 642
    .line 643
    .line 644
    :cond_13
    const-class p0, Landroidx/camera/camera2/compat/quirk/CloseCaptureSessionOnVideoQuirk;

    .line 645
    .line 646
    invoke-virtual {v3, p0, v1}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 647
    .line 648
    .line 649
    move-result p0

    .line 650
    if-eqz p0, :cond_14

    .line 651
    .line 652
    new-instance p0, Landroidx/camera/camera2/compat/quirk/CloseCaptureSessionOnVideoQuirk;

    .line 653
    .line 654
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 655
    .line 656
    .line 657
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 658
    .line 659
    .line 660
    :cond_14
    const-class p0, Landroidx/camera/camera2/compat/quirk/ConfigureSurfaceToSecondarySessionFailQuirk;

    .line 661
    .line 662
    invoke-static {v8}, Lbg;->c(Lcg;)Z

    .line 663
    .line 664
    .line 665
    move-result v4

    .line 666
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 667
    .line 668
    .line 669
    move-result p0

    .line 670
    if-eqz p0, :cond_15

    .line 671
    .line 672
    new-instance p0, Landroidx/camera/camera2/compat/quirk/ConfigureSurfaceToSecondarySessionFailQuirk;

    .line 673
    .line 674
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 675
    .line 676
    .line 677
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 678
    .line 679
    .line 680
    :cond_15
    const-class p0, Landroidx/camera/camera2/compat/quirk/FinalizeSessionOnCloseQuirk;

    .line 681
    .line 682
    invoke-virtual {v3, p0, v1}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 683
    .line 684
    .line 685
    move-result p0

    .line 686
    if-eqz p0, :cond_16

    .line 687
    .line 688
    new-instance p0, Landroidx/camera/camera2/compat/quirk/FinalizeSessionOnCloseQuirk;

    .line 689
    .line 690
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 691
    .line 692
    .line 693
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 694
    .line 695
    .line 696
    :cond_16
    const-class p0, Landroidx/camera/camera2/compat/quirk/FlashTooSlowQuirk;

    .line 697
    .line 698
    sget-object v4, Landroidx/camera/camera2/compat/quirk/FlashTooSlowQuirk;->a:Ljava/util/List;

    .line 699
    .line 700
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 701
    .line 702
    .line 703
    move-result-object v4

    .line 704
    :cond_17
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 705
    .line 706
    .line 707
    move-result v9

    .line 708
    if-eqz v9, :cond_19

    .line 709
    .line 710
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 711
    .line 712
    .line 713
    move-result-object v9

    .line 714
    check-cast v9, Ljava/lang/String;

    .line 715
    .line 716
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 717
    .line 718
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 719
    .line 720
    .line 721
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 722
    .line 723
    invoke-virtual {v10, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 724
    .line 725
    .line 726
    move-result-object v10

    .line 727
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 728
    .line 729
    .line 730
    invoke-static {v10, v9, v2}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 731
    .line 732
    .line 733
    move-result v9

    .line 734
    if-eqz v9, :cond_17

    .line 735
    .line 736
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 737
    .line 738
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 739
    .line 740
    .line 741
    move-object v9, v8

    .line 742
    check-cast v9, Lfc;

    .line 743
    .line 744
    invoke-virtual {v9, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 745
    .line 746
    .line 747
    move-result-object v4

    .line 748
    check-cast v4, Ljava/lang/Integer;

    .line 749
    .line 750
    if-nez v4, :cond_18

    .line 751
    .line 752
    goto :goto_9

    .line 753
    :cond_18
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 754
    .line 755
    .line 756
    move-result v4

    .line 757
    if-ne v4, v1, :cond_19

    .line 758
    .line 759
    move v4, v1

    .line 760
    goto :goto_a

    .line 761
    :cond_19
    :goto_9
    move v4, v2

    .line 762
    :goto_a
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 763
    .line 764
    .line 765
    move-result p0

    .line 766
    if-eqz p0, :cond_1a

    .line 767
    .line 768
    new-instance p0, Landroidx/camera/camera2/compat/quirk/FlashTooSlowQuirk;

    .line 769
    .line 770
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 771
    .line 772
    .line 773
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 774
    .line 775
    .line 776
    :cond_1a
    const-class p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailWithAutoFlashQuirk;

    .line 777
    .line 778
    sget-object v4, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailWithAutoFlashQuirk;->a:Ljava/util/List;

    .line 779
    .line 780
    sget-object v9, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 781
    .line 782
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 783
    .line 784
    .line 785
    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 786
    .line 787
    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 788
    .line 789
    .line 790
    move-result-object v11

    .line 791
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 792
    .line 793
    .line 794
    invoke-interface {v4, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 795
    .line 796
    .line 797
    move-result v4

    .line 798
    if-eqz v4, :cond_1c

    .line 799
    .line 800
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 801
    .line 802
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 803
    .line 804
    .line 805
    move-object v11, v8

    .line 806
    check-cast v11, Lfc;

    .line 807
    .line 808
    invoke-virtual {v11, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 809
    .line 810
    .line 811
    move-result-object v4

    .line 812
    check-cast v4, Ljava/lang/Integer;

    .line 813
    .line 814
    if-nez v4, :cond_1b

    .line 815
    .line 816
    goto :goto_b

    .line 817
    :cond_1b
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 818
    .line 819
    .line 820
    move-result v4

    .line 821
    if-nez v4, :cond_1c

    .line 822
    .line 823
    move v4, v1

    .line 824
    goto :goto_c

    .line 825
    :cond_1c
    :goto_b
    move v4, v2

    .line 826
    :goto_c
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 827
    .line 828
    .line 829
    move-result p0

    .line 830
    if-eqz p0, :cond_1d

    .line 831
    .line 832
    new-instance p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailWithAutoFlashQuirk;

    .line 833
    .line 834
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 835
    .line 836
    .line 837
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 838
    .line 839
    .line 840
    :cond_1d
    const-class p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFlashNotFireQuirk;

    .line 841
    .line 842
    sget-object v4, Landroidx/camera/camera2/compat/quirk/ImageCaptureFlashNotFireQuirk;->b:Ljava/util/List;

    .line 843
    .line 844
    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 845
    .line 846
    .line 847
    move-result-object v11

    .line 848
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 849
    .line 850
    .line 851
    invoke-interface {v4, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 852
    .line 853
    .line 854
    move-result v4

    .line 855
    if-eqz v4, :cond_1f

    .line 856
    .line 857
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 858
    .line 859
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 860
    .line 861
    .line 862
    move-object v11, v8

    .line 863
    check-cast v11, Lfc;

    .line 864
    .line 865
    invoke-virtual {v11, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 866
    .line 867
    .line 868
    move-result-object v4

    .line 869
    check-cast v4, Ljava/lang/Integer;

    .line 870
    .line 871
    if-nez v4, :cond_1e

    .line 872
    .line 873
    goto :goto_d

    .line 874
    :cond_1e
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 875
    .line 876
    .line 877
    move-result v4

    .line 878
    if-nez v4, :cond_1f

    .line 879
    .line 880
    move v4, v1

    .line 881
    goto :goto_e

    .line 882
    :cond_1f
    :goto_d
    move v4, v2

    .line 883
    :goto_e
    sget-object v11, Landroidx/camera/camera2/compat/quirk/ImageCaptureFlashNotFireQuirk;->a:Ljava/util/List;

    .line 884
    .line 885
    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 886
    .line 887
    .line 888
    move-result-object v12

    .line 889
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 890
    .line 891
    .line 892
    invoke-interface {v11, v12}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 893
    .line 894
    .line 895
    move-result v11

    .line 896
    if-nez v4, :cond_21

    .line 897
    .line 898
    if-eqz v11, :cond_20

    .line 899
    .line 900
    goto :goto_f

    .line 901
    :cond_20
    move v4, v2

    .line 902
    goto :goto_10

    .line 903
    :cond_21
    :goto_f
    move v4, v1

    .line 904
    :goto_10
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 905
    .line 906
    .line 907
    move-result p0

    .line 908
    if-eqz p0, :cond_22

    .line 909
    .line 910
    new-instance p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFlashNotFireQuirk;

    .line 911
    .line 912
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 913
    .line 914
    .line 915
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 916
    .line 917
    .line 918
    :cond_22
    const-class p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureWashedOutImageQuirk;

    .line 919
    .line 920
    sget-object v4, Landroidx/camera/camera2/compat/quirk/ImageCaptureWashedOutImageQuirk;->a:Ljava/util/List;

    .line 921
    .line 922
    invoke-virtual {v9, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 923
    .line 924
    .line 925
    move-result-object v11

    .line 926
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 927
    .line 928
    .line 929
    invoke-interface {v4, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 930
    .line 931
    .line 932
    move-result v4

    .line 933
    if-eqz v4, :cond_24

    .line 934
    .line 935
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 936
    .line 937
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 938
    .line 939
    .line 940
    move-object v11, v8

    .line 941
    check-cast v11, Lfc;

    .line 942
    .line 943
    invoke-virtual {v11, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 944
    .line 945
    .line 946
    move-result-object v4

    .line 947
    check-cast v4, Ljava/lang/Integer;

    .line 948
    .line 949
    if-nez v4, :cond_23

    .line 950
    .line 951
    goto :goto_11

    .line 952
    :cond_23
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 953
    .line 954
    .line 955
    move-result v4

    .line 956
    if-ne v4, v1, :cond_24

    .line 957
    .line 958
    move v4, v1

    .line 959
    goto :goto_12

    .line 960
    :cond_24
    :goto_11
    move v4, v2

    .line 961
    :goto_12
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 962
    .line 963
    .line 964
    move-result p0

    .line 965
    if-eqz p0, :cond_25

    .line 966
    .line 967
    new-instance p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureWashedOutImageQuirk;

    .line 968
    .line 969
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 970
    .line 971
    .line 972
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 973
    .line 974
    .line 975
    :cond_25
    const-class p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureWithFlashUnderexposureQuirk;

    .line 976
    .line 977
    sget-object v4, Landroidx/camera/camera2/compat/quirk/ImageCaptureWithFlashUnderexposureQuirk;->a:Ljava/util/List;

    .line 978
    .line 979
    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 980
    .line 981
    .line 982
    move-result-object v11

    .line 983
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 984
    .line 985
    .line 986
    invoke-interface {v4, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 987
    .line 988
    .line 989
    move-result v4

    .line 990
    if-eqz v4, :cond_27

    .line 991
    .line 992
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 993
    .line 994
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 995
    .line 996
    .line 997
    move-object v11, v8

    .line 998
    check-cast v11, Lfc;

    .line 999
    .line 1000
    invoke-virtual {v11, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 1001
    .line 1002
    .line 1003
    move-result-object v4

    .line 1004
    check-cast v4, Ljava/lang/Integer;

    .line 1005
    .line 1006
    if-nez v4, :cond_26

    .line 1007
    .line 1008
    goto :goto_13

    .line 1009
    :cond_26
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 1010
    .line 1011
    .line 1012
    move-result v4

    .line 1013
    if-ne v4, v1, :cond_27

    .line 1014
    .line 1015
    move v4, v1

    .line 1016
    goto :goto_14

    .line 1017
    :cond_27
    :goto_13
    move v4, v2

    .line 1018
    :goto_14
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1019
    .line 1020
    .line 1021
    move-result p0

    .line 1022
    if-eqz p0, :cond_28

    .line 1023
    .line 1024
    new-instance p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureWithFlashUnderexposureQuirk;

    .line 1025
    .line 1026
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1027
    .line 1028
    .line 1029
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1030
    .line 1031
    .line 1032
    :cond_28
    const-class p0, Landroidx/camera/camera2/compat/quirk/JpegHalCorruptImageQuirk;

    .line 1033
    .line 1034
    sget-object v4, Landroidx/camera/camera2/compat/quirk/JpegHalCorruptImageQuirk;->a:Ljava/util/List;

    .line 1035
    .line 1036
    sget-object v11, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 1037
    .line 1038
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1039
    .line 1040
    .line 1041
    invoke-virtual {v11, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1042
    .line 1043
    .line 1044
    move-result-object v11

    .line 1045
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1046
    .line 1047
    .line 1048
    invoke-interface {v4, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 1049
    .line 1050
    .line 1051
    move-result v4

    .line 1052
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1053
    .line 1054
    .line 1055
    move-result p0

    .line 1056
    if-eqz p0, :cond_29

    .line 1057
    .line 1058
    new-instance p0, Landroidx/camera/camera2/compat/quirk/JpegHalCorruptImageQuirk;

    .line 1059
    .line 1060
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1061
    .line 1062
    .line 1063
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1064
    .line 1065
    .line 1066
    :cond_29
    const-class p0, Landroidx/camera/camera2/compat/quirk/JpegCaptureDownsizingQuirk;

    .line 1067
    .line 1068
    sget-object v4, Landroidx/camera/camera2/compat/quirk/JpegCaptureDownsizingQuirk;->a:Landroidx/camera/camera2/compat/quirk/JpegCaptureDownsizingQuirk;

    .line 1069
    .line 1070
    sget-object v11, Landroidx/camera/camera2/compat/quirk/JpegCaptureDownsizingQuirk;->b:Ljava/util/Set;

    .line 1071
    .line 1072
    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1073
    .line 1074
    .line 1075
    move-result-object v9

    .line 1076
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1077
    .line 1078
    .line 1079
    invoke-interface {v11, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 1080
    .line 1081
    .line 1082
    move-result v9

    .line 1083
    if-eqz v9, :cond_2b

    .line 1084
    .line 1085
    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1086
    .line 1087
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1088
    .line 1089
    .line 1090
    move-object v10, v8

    .line 1091
    check-cast v10, Lfc;

    .line 1092
    .line 1093
    invoke-virtual {v10, v9}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 1094
    .line 1095
    .line 1096
    move-result-object v9

    .line 1097
    check-cast v9, Ljava/lang/Integer;

    .line 1098
    .line 1099
    if-nez v9, :cond_2a

    .line 1100
    .line 1101
    goto :goto_15

    .line 1102
    :cond_2a
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 1103
    .line 1104
    .line 1105
    move-result v9

    .line 1106
    if-nez v9, :cond_2b

    .line 1107
    .line 1108
    move v9, v1

    .line 1109
    goto :goto_16

    .line 1110
    :cond_2b
    :goto_15
    move v9, v2

    .line 1111
    :goto_16
    invoke-virtual {v3, p0, v9}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1112
    .line 1113
    .line 1114
    move-result p0

    .line 1115
    if-eqz p0, :cond_2c

    .line 1116
    .line 1117
    invoke-virtual {v7, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1118
    .line 1119
    .line 1120
    :cond_2c
    const-class p0, Landroidx/camera/camera2/compat/quirk/PreviewOrientationIncorrectQuirk;

    .line 1121
    .line 1122
    sget-object v4, Lcg;->g:Lbg;

    .line 1123
    .line 1124
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1125
    .line 1126
    .line 1127
    invoke-static {v8}, Lbg;->c(Lcg;)Z

    .line 1128
    .line 1129
    .line 1130
    move-result v4

    .line 1131
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1132
    .line 1133
    .line 1134
    move-result p0

    .line 1135
    if-eqz p0, :cond_2d

    .line 1136
    .line 1137
    new-instance p0, Landroidx/camera/camera2/compat/quirk/PreviewOrientationIncorrectQuirk;

    .line 1138
    .line 1139
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1140
    .line 1141
    .line 1142
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1143
    .line 1144
    .line 1145
    :cond_2d
    const-class p0, Landroidx/camera/camera2/compat/quirk/TextureViewIsClosedQuirk;

    .line 1146
    .line 1147
    invoke-virtual {v3, p0, v2}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1148
    .line 1149
    .line 1150
    move-result p0

    .line 1151
    if-eqz p0, :cond_2e

    .line 1152
    .line 1153
    new-instance p0, Landroidx/camera/camera2/compat/quirk/TextureViewIsClosedQuirk;

    .line 1154
    .line 1155
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1156
    .line 1157
    .line 1158
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1159
    .line 1160
    .line 1161
    :cond_2e
    const-class p0, Landroidx/camera/camera2/compat/quirk/TorchFlashRequiredFor3aUpdateQuirk;

    .line 1162
    .line 1163
    sget-object v4, Landroidx/camera/camera2/compat/quirk/TorchFlashRequiredFor3aUpdateQuirk;->a:Ljava/util/ArrayList;

    .line 1164
    .line 1165
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1166
    .line 1167
    .line 1168
    move-result v9

    .line 1169
    move v10, v2

    .line 1170
    :cond_2f
    if-ge v10, v9, :cond_31

    .line 1171
    .line 1172
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1173
    .line 1174
    .line 1175
    move-result-object v11

    .line 1176
    add-int/lit8 v10, v10, 0x1

    .line 1177
    .line 1178
    check-cast v11, Ljava/lang/String;

    .line 1179
    .line 1180
    sget-object v12, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1181
    .line 1182
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1183
    .line 1184
    .line 1185
    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 1186
    .line 1187
    invoke-virtual {v12, v13}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1188
    .line 1189
    .line 1190
    move-result-object v12

    .line 1191
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1192
    .line 1193
    .line 1194
    invoke-virtual {v12, v11}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1195
    .line 1196
    .line 1197
    move-result v11

    .line 1198
    if-eqz v11, :cond_2f

    .line 1199
    .line 1200
    sget-object v4, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1201
    .line 1202
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1203
    .line 1204
    .line 1205
    move-object v9, v8

    .line 1206
    check-cast v9, Lfc;

    .line 1207
    .line 1208
    invoke-virtual {v9, v4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 1209
    .line 1210
    .line 1211
    move-result-object v4

    .line 1212
    check-cast v4, Ljava/lang/Integer;

    .line 1213
    .line 1214
    if-nez v4, :cond_30

    .line 1215
    .line 1216
    goto :goto_17

    .line 1217
    :cond_30
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 1218
    .line 1219
    .line 1220
    move-result v4

    .line 1221
    if-nez v4, :cond_31

    .line 1222
    .line 1223
    move v4, v1

    .line 1224
    goto :goto_18

    .line 1225
    :cond_31
    :goto_17
    move v4, v2

    .line 1226
    :goto_18
    invoke-virtual {v3, p0, v4}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1227
    .line 1228
    .line 1229
    move-result p0

    .line 1230
    if-eqz p0, :cond_32

    .line 1231
    .line 1232
    new-instance p0, Landroidx/camera/camera2/compat/quirk/TorchFlashRequiredFor3aUpdateQuirk;

    .line 1233
    .line 1234
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1235
    .line 1236
    .line 1237
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1238
    .line 1239
    .line 1240
    :cond_32
    const-class p0, Landroidx/camera/camera2/compat/quirk/YuvImageOnePixelShiftQuirk;

    .line 1241
    .line 1242
    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 1243
    .line 1244
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1245
    .line 1246
    .line 1247
    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1248
    .line 1249
    .line 1250
    move-result v9

    .line 1251
    if-nez v9, :cond_33

    .line 1252
    .line 1253
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1254
    .line 1255
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1256
    .line 1257
    .line 1258
    invoke-virtual {v9, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1259
    .line 1260
    .line 1261
    move-result v9

    .line 1262
    if-eqz v9, :cond_34

    .line 1263
    .line 1264
    :cond_33
    const-string v9, "MotoG3"

    .line 1265
    .line 1266
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1267
    .line 1268
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1269
    .line 1270
    .line 1271
    move-result v9

    .line 1272
    if-eqz v9, :cond_34

    .line 1273
    .line 1274
    goto/16 :goto_19

    .line 1275
    .line 1276
    :cond_34
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1277
    .line 1278
    .line 1279
    move-result v9

    .line 1280
    if-nez v9, :cond_35

    .line 1281
    .line 1282
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1283
    .line 1284
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1285
    .line 1286
    .line 1287
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1288
    .line 1289
    .line 1290
    move-result v9

    .line 1291
    if-eqz v9, :cond_36

    .line 1292
    .line 1293
    :cond_35
    const-string v9, "SM-G532F"

    .line 1294
    .line 1295
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1296
    .line 1297
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1298
    .line 1299
    .line 1300
    move-result v9

    .line 1301
    if-eqz v9, :cond_36

    .line 1302
    .line 1303
    goto/16 :goto_19

    .line 1304
    .line 1305
    :cond_36
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1306
    .line 1307
    .line 1308
    move-result v9

    .line 1309
    if-nez v9, :cond_37

    .line 1310
    .line 1311
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1312
    .line 1313
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1314
    .line 1315
    .line 1316
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1317
    .line 1318
    .line 1319
    move-result v9

    .line 1320
    if-eqz v9, :cond_38

    .line 1321
    .line 1322
    :cond_37
    const-string v9, "SM-J700F"

    .line 1323
    .line 1324
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1325
    .line 1326
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1327
    .line 1328
    .line 1329
    move-result v9

    .line 1330
    if-eqz v9, :cond_38

    .line 1331
    .line 1332
    goto :goto_19

    .line 1333
    :cond_38
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1334
    .line 1335
    .line 1336
    move-result v9

    .line 1337
    if-nez v9, :cond_39

    .line 1338
    .line 1339
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1340
    .line 1341
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1342
    .line 1343
    .line 1344
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1345
    .line 1346
    .line 1347
    move-result v9

    .line 1348
    if-eqz v9, :cond_3a

    .line 1349
    .line 1350
    :cond_39
    const-string v9, "SM-A920F"

    .line 1351
    .line 1352
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1353
    .line 1354
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1355
    .line 1356
    .line 1357
    move-result v9

    .line 1358
    if-eqz v9, :cond_3a

    .line 1359
    .line 1360
    goto :goto_19

    .line 1361
    :cond_3a
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1362
    .line 1363
    .line 1364
    move-result v9

    .line 1365
    if-nez v9, :cond_3b

    .line 1366
    .line 1367
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1368
    .line 1369
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1370
    .line 1371
    .line 1372
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1373
    .line 1374
    .line 1375
    move-result v9

    .line 1376
    if-eqz v9, :cond_3c

    .line 1377
    .line 1378
    :cond_3b
    const-string v9, "SM-J415F"

    .line 1379
    .line 1380
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1381
    .line 1382
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1383
    .line 1384
    .line 1385
    move-result v9

    .line 1386
    if-eqz v9, :cond_3c

    .line 1387
    .line 1388
    goto :goto_19

    .line 1389
    :cond_3c
    const-string v9, "Xiaomi"

    .line 1390
    .line 1391
    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1392
    .line 1393
    .line 1394
    move-result v10

    .line 1395
    if-nez v10, :cond_3d

    .line 1396
    .line 1397
    sget-object v10, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1398
    .line 1399
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1400
    .line 1401
    .line 1402
    invoke-virtual {v10, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1403
    .line 1404
    .line 1405
    move-result v9

    .line 1406
    if-eqz v9, :cond_3e

    .line 1407
    .line 1408
    :cond_3d
    const-string v9, "Mi A1"

    .line 1409
    .line 1410
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1411
    .line 1412
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1413
    .line 1414
    .line 1415
    move-result v9

    .line 1416
    if-eqz v9, :cond_3e

    .line 1417
    .line 1418
    :goto_19
    move v9, v1

    .line 1419
    goto :goto_1a

    .line 1420
    :cond_3e
    move v9, v2

    .line 1421
    :goto_1a
    invoke-virtual {v3, p0, v9}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1422
    .line 1423
    .line 1424
    move-result p0

    .line 1425
    if-eqz p0, :cond_3f

    .line 1426
    .line 1427
    new-instance p0, Landroidx/camera/camera2/compat/quirk/YuvImageOnePixelShiftQuirk;

    .line 1428
    .line 1429
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1430
    .line 1431
    .line 1432
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1433
    .line 1434
    .line 1435
    :cond_3f
    const-class p0, Landroidx/camera/camera2/compat/quirk/PreviewStretchWhenVideoCaptureIsBoundQuirk;

    .line 1436
    .line 1437
    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1438
    .line 1439
    .line 1440
    move-result v9

    .line 1441
    if-nez v9, :cond_40

    .line 1442
    .line 1443
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1444
    .line 1445
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1446
    .line 1447
    .line 1448
    invoke-virtual {v9, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1449
    .line 1450
    .line 1451
    move-result v9

    .line 1452
    if-eqz v9, :cond_41

    .line 1453
    .line 1454
    :cond_40
    const-string v9, "HUAWEI ALE-L04"

    .line 1455
    .line 1456
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1457
    .line 1458
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1459
    .line 1460
    .line 1461
    move-result v9

    .line 1462
    if-eqz v9, :cond_41

    .line 1463
    .line 1464
    goto/16 :goto_1b

    .line 1465
    .line 1466
    :cond_41
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1467
    .line 1468
    .line 1469
    move-result v9

    .line 1470
    if-nez v9, :cond_42

    .line 1471
    .line 1472
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1473
    .line 1474
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1475
    .line 1476
    .line 1477
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1478
    .line 1479
    .line 1480
    move-result v9

    .line 1481
    if-eqz v9, :cond_43

    .line 1482
    .line 1483
    :cond_42
    const-string v9, "sm-j320f"

    .line 1484
    .line 1485
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1486
    .line 1487
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1488
    .line 1489
    .line 1490
    move-result v9

    .line 1491
    if-eqz v9, :cond_43

    .line 1492
    .line 1493
    goto/16 :goto_1b

    .line 1494
    .line 1495
    :cond_43
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1496
    .line 1497
    .line 1498
    move-result v9

    .line 1499
    if-nez v9, :cond_44

    .line 1500
    .line 1501
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1502
    .line 1503
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1504
    .line 1505
    .line 1506
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1507
    .line 1508
    .line 1509
    move-result v9

    .line 1510
    if-eqz v9, :cond_45

    .line 1511
    .line 1512
    :cond_44
    const-string v9, "sm-j700f"

    .line 1513
    .line 1514
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1515
    .line 1516
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1517
    .line 1518
    .line 1519
    move-result v9

    .line 1520
    if-eqz v9, :cond_45

    .line 1521
    .line 1522
    goto :goto_1b

    .line 1523
    :cond_45
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1524
    .line 1525
    .line 1526
    move-result v9

    .line 1527
    if-nez v9, :cond_46

    .line 1528
    .line 1529
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1530
    .line 1531
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1532
    .line 1533
    .line 1534
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1535
    .line 1536
    .line 1537
    move-result v9

    .line 1538
    if-eqz v9, :cond_47

    .line 1539
    .line 1540
    :cond_46
    const-string v9, "sm-j111f"

    .line 1541
    .line 1542
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1543
    .line 1544
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1545
    .line 1546
    .line 1547
    move-result v9

    .line 1548
    if-eqz v9, :cond_47

    .line 1549
    .line 1550
    goto :goto_1b

    .line 1551
    :cond_47
    const-string v9, "Oppo"

    .line 1552
    .line 1553
    invoke-virtual {v4, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1554
    .line 1555
    .line 1556
    move-result v10

    .line 1557
    if-nez v10, :cond_48

    .line 1558
    .line 1559
    sget-object v10, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1560
    .line 1561
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1562
    .line 1563
    .line 1564
    invoke-virtual {v10, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1565
    .line 1566
    .line 1567
    move-result v9

    .line 1568
    if-eqz v9, :cond_49

    .line 1569
    .line 1570
    :cond_48
    const-string v9, "A37F"

    .line 1571
    .line 1572
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1573
    .line 1574
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1575
    .line 1576
    .line 1577
    move-result v9

    .line 1578
    if-eqz v9, :cond_49

    .line 1579
    .line 1580
    goto :goto_1b

    .line 1581
    :cond_49
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1582
    .line 1583
    .line 1584
    move-result v9

    .line 1585
    if-nez v9, :cond_4a

    .line 1586
    .line 1587
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1588
    .line 1589
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1590
    .line 1591
    .line 1592
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1593
    .line 1594
    .line 1595
    move-result v9

    .line 1596
    if-eqz v9, :cond_4b

    .line 1597
    .line 1598
    :cond_4a
    const-string v9, "sm-j510fn"

    .line 1599
    .line 1600
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1601
    .line 1602
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1603
    .line 1604
    .line 1605
    move-result v9

    .line 1606
    if-eqz v9, :cond_4b

    .line 1607
    .line 1608
    :goto_1b
    move v9, v1

    .line 1609
    goto :goto_1c

    .line 1610
    :cond_4b
    move v9, v2

    .line 1611
    :goto_1c
    invoke-virtual {v3, p0, v9}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1612
    .line 1613
    .line 1614
    move-result p0

    .line 1615
    if-eqz p0, :cond_4c

    .line 1616
    .line 1617
    new-instance p0, Landroidx/camera/camera2/compat/quirk/PreviewStretchWhenVideoCaptureIsBoundQuirk;

    .line 1618
    .line 1619
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1620
    .line 1621
    .line 1622
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1623
    .line 1624
    .line 1625
    :cond_4c
    const-class p0, Landroidx/camera/camera2/compat/quirk/PreviewDelayWhenVideoCaptureIsBoundQuirk;

    .line 1626
    .line 1627
    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1628
    .line 1629
    .line 1630
    move-result v9

    .line 1631
    if-nez v9, :cond_4e

    .line 1632
    .line 1633
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1634
    .line 1635
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1636
    .line 1637
    .line 1638
    invoke-virtual {v9, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1639
    .line 1640
    .line 1641
    move-result v9

    .line 1642
    if-eqz v9, :cond_4d

    .line 1643
    .line 1644
    goto :goto_1d

    .line 1645
    :cond_4d
    move v9, v2

    .line 1646
    goto :goto_1e

    .line 1647
    :cond_4e
    :goto_1d
    move v9, v1

    .line 1648
    :goto_1e
    invoke-virtual {v3, p0, v9}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1649
    .line 1650
    .line 1651
    move-result p0

    .line 1652
    if-eqz p0, :cond_4f

    .line 1653
    .line 1654
    new-instance p0, Landroidx/camera/camera2/compat/quirk/PreviewDelayWhenVideoCaptureIsBoundQuirk;

    .line 1655
    .line 1656
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1657
    .line 1658
    .line 1659
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1660
    .line 1661
    .line 1662
    :cond_4f
    const-class p0, Landroidx/camera/camera2/compat/quirk/QuickSuccessiveImageCaptureFailsRepeatingRequestQuirk;

    .line 1663
    .line 1664
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1665
    .line 1666
    .line 1667
    move-result v9

    .line 1668
    if-nez v9, :cond_50

    .line 1669
    .line 1670
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1671
    .line 1672
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1673
    .line 1674
    .line 1675
    invoke-virtual {v9, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1676
    .line 1677
    .line 1678
    move-result v9

    .line 1679
    if-eqz v9, :cond_51

    .line 1680
    .line 1681
    :cond_50
    sget-object v9, Lcg;->g:Lbg;

    .line 1682
    .line 1683
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1684
    .line 1685
    .line 1686
    invoke-static {v8}, Lbg;->c(Lcg;)Z

    .line 1687
    .line 1688
    .line 1689
    move-result v9

    .line 1690
    if-eqz v9, :cond_51

    .line 1691
    .line 1692
    move v9, v1

    .line 1693
    goto :goto_1f

    .line 1694
    :cond_51
    move v9, v2

    .line 1695
    :goto_1f
    invoke-virtual {v3, p0, v9}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1696
    .line 1697
    .line 1698
    move-result p0

    .line 1699
    if-eqz p0, :cond_52

    .line 1700
    .line 1701
    new-instance p0, Landroidx/camera/camera2/compat/quirk/QuickSuccessiveImageCaptureFailsRepeatingRequestQuirk;

    .line 1702
    .line 1703
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1704
    .line 1705
    .line 1706
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1707
    .line 1708
    .line 1709
    :cond_52
    const-class p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailedWhenVideoCaptureIsBoundQuirk;

    .line 1710
    .line 1711
    invoke-static {}, Lae2;->a()Z

    .line 1712
    .line 1713
    .line 1714
    move-result v9

    .line 1715
    if-nez v9, :cond_5b

    .line 1716
    .line 1717
    invoke-static {}, Lae2;->b()Z

    .line 1718
    .line 1719
    .line 1720
    move-result v9

    .line 1721
    if-nez v9, :cond_5b

    .line 1722
    .line 1723
    invoke-static {}, Lae2;->d()Z

    .line 1724
    .line 1725
    .line 1726
    move-result v9

    .line 1727
    if-nez v9, :cond_5b

    .line 1728
    .line 1729
    invoke-static {}, Lae2;->c()Z

    .line 1730
    .line 1731
    .line 1732
    move-result v9

    .line 1733
    if-nez v9, :cond_5b

    .line 1734
    .line 1735
    const-string v9, "pixel 4 xl"

    .line 1736
    .line 1737
    sget-object v10, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1738
    .line 1739
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1740
    .line 1741
    .line 1742
    move-result v9

    .line 1743
    if-eqz v9, :cond_53

    .line 1744
    .line 1745
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1746
    .line 1747
    const/16 v11, 0x1d

    .line 1748
    .line 1749
    if-ne v9, v11, :cond_53

    .line 1750
    .line 1751
    goto :goto_20

    .line 1752
    :cond_53
    invoke-virtual {v4, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1753
    .line 1754
    .line 1755
    move-result v9

    .line 1756
    if-nez v9, :cond_54

    .line 1757
    .line 1758
    sget-object v9, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1759
    .line 1760
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1761
    .line 1762
    .line 1763
    invoke-virtual {v9, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1764
    .line 1765
    .line 1766
    move-result v0

    .line 1767
    if-eqz v0, :cond_55

    .line 1768
    .line 1769
    :cond_54
    const-string v0, "moto e13"

    .line 1770
    .line 1771
    invoke-virtual {v0, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1772
    .line 1773
    .line 1774
    move-result v0

    .line 1775
    if-eqz v0, :cond_55

    .line 1776
    .line 1777
    goto :goto_20

    .line 1778
    :cond_55
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1779
    .line 1780
    .line 1781
    move-result v0

    .line 1782
    if-nez v0, :cond_56

    .line 1783
    .line 1784
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1785
    .line 1786
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1787
    .line 1788
    .line 1789
    invoke-virtual {v0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1790
    .line 1791
    .line 1792
    move-result v0

    .line 1793
    if-eqz v0, :cond_57

    .line 1794
    .line 1795
    :cond_56
    const-string v0, "gta8"

    .line 1796
    .line 1797
    sget-object v9, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    .line 1798
    .line 1799
    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1800
    .line 1801
    .line 1802
    move-result v0

    .line 1803
    if-nez v0, :cond_5b

    .line 1804
    .line 1805
    const-string v0, "gta8wifi"

    .line 1806
    .line 1807
    invoke-virtual {v0, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1808
    .line 1809
    .line 1810
    move-result v0

    .line 1811
    if-eqz v0, :cond_57

    .line 1812
    .line 1813
    goto :goto_20

    .line 1814
    :cond_57
    invoke-virtual {v4, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1815
    .line 1816
    .line 1817
    move-result v0

    .line 1818
    if-nez v0, :cond_58

    .line 1819
    .line 1820
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1821
    .line 1822
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1823
    .line 1824
    .line 1825
    invoke-virtual {v0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1826
    .line 1827
    .line 1828
    move-result v0

    .line 1829
    if-eqz v0, :cond_59

    .line 1830
    .line 1831
    :cond_58
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1832
    .line 1833
    .line 1834
    const-string v0, "SM-A536"

    .line 1835
    .line 1836
    invoke-static {v10, v0, v2}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 1837
    .line 1838
    .line 1839
    move-result v0

    .line 1840
    if-eqz v0, :cond_59

    .line 1841
    .line 1842
    goto :goto_20

    .line 1843
    :cond_59
    invoke-static {}, Lqa2;->b()Z

    .line 1844
    .line 1845
    .line 1846
    move-result v0

    .line 1847
    if-eqz v0, :cond_5a

    .line 1848
    .line 1849
    goto :goto_20

    .line 1850
    :cond_5a
    move v0, v2

    .line 1851
    goto :goto_21

    .line 1852
    :cond_5b
    :goto_20
    move v0, v1

    .line 1853
    :goto_21
    invoke-virtual {v3, p0, v0}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1854
    .line 1855
    .line 1856
    move-result p0

    .line 1857
    if-eqz p0, :cond_5c

    .line 1858
    .line 1859
    new-instance p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailedWhenVideoCaptureIsBoundQuirk;

    .line 1860
    .line 1861
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1862
    .line 1863
    .line 1864
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1865
    .line 1866
    .line 1867
    :cond_5c
    const-class p0, Landroidx/camera/camera2/compat/quirk/TemporalNoiseQuirk;

    .line 1868
    .line 1869
    const-string v0, "Pixel 8"

    .line 1870
    .line 1871
    sget-object v6, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 1872
    .line 1873
    invoke-virtual {v0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1874
    .line 1875
    .line 1876
    move-result v0

    .line 1877
    if-eqz v0, :cond_5e

    .line 1878
    .line 1879
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 1880
    .line 1881
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1882
    .line 1883
    .line 1884
    move-object v9, v8

    .line 1885
    check-cast v9, Lfc;

    .line 1886
    .line 1887
    invoke-virtual {v9, v0}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 1888
    .line 1889
    .line 1890
    move-result-object v0

    .line 1891
    check-cast v0, Ljava/lang/Integer;

    .line 1892
    .line 1893
    if-nez v0, :cond_5d

    .line 1894
    .line 1895
    goto :goto_22

    .line 1896
    :cond_5d
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 1897
    .line 1898
    .line 1899
    move-result v0

    .line 1900
    if-nez v0, :cond_5e

    .line 1901
    .line 1902
    move v0, v1

    .line 1903
    goto :goto_23

    .line 1904
    :cond_5e
    :goto_22
    move v0, v2

    .line 1905
    :goto_23
    invoke-virtual {v3, p0, v0}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1906
    .line 1907
    .line 1908
    move-result p0

    .line 1909
    if-eqz p0, :cond_5f

    .line 1910
    .line 1911
    new-instance p0, Landroidx/camera/camera2/compat/quirk/TemporalNoiseQuirk;

    .line 1912
    .line 1913
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1914
    .line 1915
    .line 1916
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1917
    .line 1918
    .line 1919
    :cond_5f
    const-class p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailedForVideoSnapshotQuirk;

    .line 1920
    .line 1921
    sget-object v0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailedForVideoSnapshotQuirk;->a:Ljava/util/Set;

    .line 1922
    .line 1923
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1924
    .line 1925
    .line 1926
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 1927
    .line 1928
    invoke-virtual {v6, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 1929
    .line 1930
    .line 1931
    move-result-object v9

    .line 1932
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1933
    .line 1934
    .line 1935
    invoke-interface {v0, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 1936
    .line 1937
    .line 1938
    move-result v0

    .line 1939
    if-nez v0, :cond_62

    .line 1940
    .line 1941
    invoke-static {}, Lqa2;->b()Z

    .line 1942
    .line 1943
    .line 1944
    move-result v0

    .line 1945
    if-nez v0, :cond_62

    .line 1946
    .line 1947
    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1948
    .line 1949
    .line 1950
    move-result v0

    .line 1951
    if-nez v0, :cond_60

    .line 1952
    .line 1953
    sget-object v0, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 1954
    .line 1955
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1956
    .line 1957
    .line 1958
    invoke-virtual {v0, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1959
    .line 1960
    .line 1961
    move-result v0

    .line 1962
    if-eqz v0, :cond_61

    .line 1963
    .line 1964
    :cond_60
    const-string v0, "FIG-LX1"

    .line 1965
    .line 1966
    invoke-virtual {v0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 1967
    .line 1968
    .line 1969
    move-result v0

    .line 1970
    if-eqz v0, :cond_61

    .line 1971
    .line 1972
    goto :goto_24

    .line 1973
    :cond_61
    move v0, v2

    .line 1974
    goto :goto_25

    .line 1975
    :cond_62
    :goto_24
    move v0, v1

    .line 1976
    :goto_25
    invoke-virtual {v3, p0, v0}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1977
    .line 1978
    .line 1979
    move-result p0

    .line 1980
    if-eqz p0, :cond_63

    .line 1981
    .line 1982
    new-instance p0, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailedForVideoSnapshotQuirk;

    .line 1983
    .line 1984
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1985
    .line 1986
    .line 1987
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1988
    .line 1989
    .line 1990
    :cond_63
    const-class p0, Landroidx/camera/camera2/compat/quirk/AbnormalStreamWhenImageAnalysisBindWithTemplateRecordQuirk;

    .line 1991
    .line 1992
    invoke-static {}, Luu1;->a()Z

    .line 1993
    .line 1994
    .line 1995
    move-result v0

    .line 1996
    invoke-virtual {v3, p0, v0}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 1997
    .line 1998
    .line 1999
    move-result p0

    .line 2000
    if-eqz p0, :cond_64

    .line 2001
    .line 2002
    new-instance p0, Landroidx/camera/camera2/compat/quirk/AbnormalStreamWhenImageAnalysisBindWithTemplateRecordQuirk;

    .line 2003
    .line 2004
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2005
    .line 2006
    .line 2007
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2008
    .line 2009
    .line 2010
    :cond_64
    const-class p0, Landroidx/camera/camera2/compat/quirk/UltraWideFlashCaptureUnderexposureQuirk;

    .line 2011
    .line 2012
    sget-object v0, Landroidx/camera/camera2/compat/quirk/UltraWideFlashCaptureUnderexposureQuirk;->a:Ljava/util/List;

    .line 2013
    .line 2014
    if-eqz v0, :cond_65

    .line 2015
    .line 2016
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 2017
    .line 2018
    .line 2019
    move-result v4

    .line 2020
    if-eqz v4, :cond_65

    .line 2021
    .line 2022
    goto :goto_26

    .line 2023
    :cond_65
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 2024
    .line 2025
    .line 2026
    move-result-object v0

    .line 2027
    :cond_66
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 2028
    .line 2029
    .line 2030
    move-result v4

    .line 2031
    if-eqz v4, :cond_68

    .line 2032
    .line 2033
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 2034
    .line 2035
    .line 2036
    move-result-object v4

    .line 2037
    check-cast v4, Ljava/lang/String;

    .line 2038
    .line 2039
    sget-object v5, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 2040
    .line 2041
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2042
    .line 2043
    .line 2044
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 2045
    .line 2046
    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 2047
    .line 2048
    .line 2049
    move-result-object v5

    .line 2050
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2051
    .line 2052
    .line 2053
    invoke-static {v5, v4, v2}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 2054
    .line 2055
    .line 2056
    move-result v4

    .line 2057
    if-eqz v4, :cond_66

    .line 2058
    .line 2059
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 2060
    .line 2061
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2062
    .line 2063
    .line 2064
    check-cast v8, Lfc;

    .line 2065
    .line 2066
    invoke-virtual {v8, v0}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 2067
    .line 2068
    .line 2069
    move-result-object v0

    .line 2070
    check-cast v0, Ljava/lang/Integer;

    .line 2071
    .line 2072
    if-nez v0, :cond_67

    .line 2073
    .line 2074
    goto :goto_26

    .line 2075
    :cond_67
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 2076
    .line 2077
    .line 2078
    move-result v0

    .line 2079
    if-ne v0, v1, :cond_68

    .line 2080
    .line 2081
    goto :goto_27

    .line 2082
    :cond_68
    :goto_26
    move v1, v2

    .line 2083
    :goto_27
    invoke-virtual {v3, p0, v1}, Loz0;->a(Ljava/lang/Class;Z)Z

    .line 2084
    .line 2085
    .line 2086
    move-result p0

    .line 2087
    if-eqz p0, :cond_69

    .line 2088
    .line 2089
    new-instance p0, Landroidx/camera/camera2/compat/quirk/UltraWideFlashCaptureUnderexposureQuirk;

    .line 2090
    .line 2091
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2092
    .line 2093
    .line 2094
    invoke-virtual {v7, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2095
    .line 2096
    .line 2097
    :cond_69
    new-instance p0, Lrz0;

    .line 2098
    .line 2099
    invoke-direct {p0, v7}, Lrz0;-><init>(Ljava/util/ArrayList;)V

    .line 2100
    .line 2101
    .line 2102
    const-string v0, "CameraQuirks"

    .line 2103
    .line 2104
    invoke-static {p0}, Lrz0;->d(Lrz0;)Ljava/lang/String;

    .line 2105
    .line 2106
    .line 2107
    move-result-object v1

    .line 2108
    const-string v2, "camera2 CameraQuirks = "

    .line 2109
    .line 2110
    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 2111
    .line 2112
    .line 2113
    move-result-object v1

    .line 2114
    invoke-static {v0, v1}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 2115
    .line 2116
    .line 2117
    :goto_28
    return-object p0

    .line 2118
    :catch_0
    move-exception p0

    .line 2119
    goto :goto_29

    .line 2120
    :catch_1
    move-exception p0

    .line 2121
    :goto_29
    new-instance v0, Ljava/lang/AssertionError;

    .line 2122
    .line 2123
    const-string v1, "Unexpected error in QuirkSettings StateObservable"

    .line 2124
    .line 2125
    invoke-direct {v0, v1, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 2126
    .line 2127
    .line 2128
    throw v0

    .line 2129
    :pswitch_14
    check-cast p0, Lsf;

    .line 2130
    .line 2131
    iget-object p0, p0, Lsf;->V:Lig;

    .line 2132
    .line 2133
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2134
    .line 2135
    .line 2136
    new-instance v0, Ldc;

    .line 2137
    .line 2138
    invoke-direct {v0, p0}, Ldc;-><init>(Lig;)V

    .line 2139
    .line 2140
    .line 2141
    return-object v0

    .line 2142
    :pswitch_15
    check-cast p0, Ltc;

    .line 2143
    .line 2144
    iget-object p0, p0, Ltc;->d:Lly0;

    .line 2145
    .line 2146
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 2147
    .line 2148
    .line 2149
    move-result-object p0

    .line 2150
    check-cast p0, Lpe;

    .line 2151
    .line 2152
    return-object p0

    .line 2153
    :pswitch_16
    check-cast p0, Landroidx/camera/camera2/compat/quirk/CamcorderProfileResolutionQuirk;

    .line 2154
    .line 2155
    const-string v0, "CXCP"

    .line 2156
    .line 2157
    iget-object p0, p0, Landroidx/camera/camera2/compat/quirk/CamcorderProfileResolutionQuirk;->a:Lhc1;

    .line 2158
    .line 2159
    const/16 v1, 0x22

    .line 2160
    .line 2161
    invoke-virtual {p0, v1}, Lhc1;->a(I)[Landroid/util/Size;

    .line 2162
    .line 2163
    .line 2164
    move-result-object p0

    .line 2165
    if-eqz p0, :cond_6a

    .line 2166
    .line 2167
    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 2168
    .line 2169
    .line 2170
    move-result-object p0

    .line 2171
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2172
    .line 2173
    .line 2174
    goto :goto_2a

    .line 2175
    :cond_6a
    sget-object p0, Ljz;->V:Ljz;

    .line 2176
    .line 2177
    :goto_2a
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 2178
    .line 2179
    .line 2180
    move-result v1

    .line 2181
    if-eqz v1, :cond_6b

    .line 2182
    .line 2183
    new-instance v1, Ljava/lang/StringBuilder;

    .line 2184
    .line 2185
    const-string v2, "supportedResolutions = "

    .line 2186
    .line 2187
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2188
    .line 2189
    .line 2190
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 2191
    .line 2192
    .line 2193
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2194
    .line 2195
    .line 2196
    move-result-object v1

    .line 2197
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2198
    .line 2199
    .line 2200
    :cond_6b
    return-object p0

    .line 2201
    :pswitch_17
    check-cast p0, Lcg;

    .line 2202
    .line 2203
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_TARGET_FPS_RANGES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 2204
    .line 2205
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2206
    .line 2207
    .line 2208
    check-cast p0, Lfc;

    .line 2209
    .line 2210
    invoke-virtual {p0, v0}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 2211
    .line 2212
    .line 2213
    move-result-object p0

    .line 2214
    check-cast p0, [Landroid/util/Range;

    .line 2215
    .line 2216
    if-eqz p0, :cond_73

    .line 2217
    .line 2218
    array-length v0, p0

    .line 2219
    if-nez v0, :cond_6c

    .line 2220
    .line 2221
    goto/16 :goto_2e

    .line 2222
    .line 2223
    :cond_6c
    array-length v0, p0

    .line 2224
    :goto_2b
    if-ge v2, v0, :cond_73

    .line 2225
    .line 2226
    aget-object v1, p0, v2

    .line 2227
    .line 2228
    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 2229
    .line 2230
    .line 2231
    move-result-object v4

    .line 2232
    check-cast v4, Ljava/lang/Integer;

    .line 2233
    .line 2234
    invoke-virtual {v1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 2235
    .line 2236
    .line 2237
    move-result-object v5

    .line 2238
    check-cast v5, Ljava/lang/Integer;

    .line 2239
    .line 2240
    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 2241
    .line 2242
    .line 2243
    move-result-object v6

    .line 2244
    check-cast v6, Ljava/lang/Number;

    .line 2245
    .line 2246
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    .line 2247
    .line 2248
    .line 2249
    move-result v6

    .line 2250
    const/16 v7, 0x3e8

    .line 2251
    .line 2252
    if-lt v6, v7, :cond_6d

    .line 2253
    .line 2254
    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 2255
    .line 2256
    .line 2257
    move-result-object v4

    .line 2258
    check-cast v4, Ljava/lang/Number;

    .line 2259
    .line 2260
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 2261
    .line 2262
    .line 2263
    move-result v4

    .line 2264
    div-int/2addr v4, v7

    .line 2265
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2266
    .line 2267
    .line 2268
    move-result-object v4

    .line 2269
    :cond_6d
    invoke-virtual {v1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 2270
    .line 2271
    .line 2272
    move-result-object v6

    .line 2273
    check-cast v6, Ljava/lang/Number;

    .line 2274
    .line 2275
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    .line 2276
    .line 2277
    .line 2278
    move-result v6

    .line 2279
    if-lt v6, v7, :cond_6e

    .line 2280
    .line 2281
    invoke-virtual {v1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 2282
    .line 2283
    .line 2284
    move-result-object v1

    .line 2285
    check-cast v1, Ljava/lang/Number;

    .line 2286
    .line 2287
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    .line 2288
    .line 2289
    .line 2290
    move-result v1

    .line 2291
    div-int/2addr v1, v7

    .line 2292
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2293
    .line 2294
    .line 2295
    move-result-object v5

    .line 2296
    :cond_6e
    new-instance v1, Landroid/util/Range;

    .line 2297
    .line 2298
    invoke-direct {v1, v5, v4}, Landroid/util/Range;-><init>(Ljava/lang/Comparable;Ljava/lang/Comparable;)V

    .line 2299
    .line 2300
    .line 2301
    invoke-virtual {v1}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 2302
    .line 2303
    .line 2304
    move-result-object v4

    .line 2305
    check-cast v4, Ljava/lang/Integer;

    .line 2306
    .line 2307
    if-nez v4, :cond_6f

    .line 2308
    .line 2309
    goto :goto_2d

    .line 2310
    :cond_6f
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 2311
    .line 2312
    .line 2313
    move-result v4

    .line 2314
    const/16 v5, 0x1e

    .line 2315
    .line 2316
    if-eq v4, v5, :cond_70

    .line 2317
    .line 2318
    goto :goto_2d

    .line 2319
    :cond_70
    if-nez v3, :cond_71

    .line 2320
    .line 2321
    goto :goto_2c

    .line 2322
    :cond_71
    invoke-virtual {v1}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 2323
    .line 2324
    .line 2325
    move-result-object v4

    .line 2326
    check-cast v4, Ljava/lang/Number;

    .line 2327
    .line 2328
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 2329
    .line 2330
    .line 2331
    move-result v4

    .line 2332
    invoke-virtual {v3}, Landroid/util/Range;->getLower()Ljava/lang/Comparable;

    .line 2333
    .line 2334
    .line 2335
    move-result-object v5

    .line 2336
    check-cast v5, Ljava/lang/Number;

    .line 2337
    .line 2338
    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    .line 2339
    .line 2340
    .line 2341
    move-result v5

    .line 2342
    if-ge v4, v5, :cond_72

    .line 2343
    .line 2344
    :goto_2c
    move-object v3, v1

    .line 2345
    :cond_72
    :goto_2d
    add-int/lit8 v2, v2, 0x1

    .line 2346
    .line 2347
    goto :goto_2b

    .line 2348
    :cond_73
    :goto_2e
    return-object v3

    :pswitch_data_0
    .packed-switch 0x0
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
