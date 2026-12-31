.class public final synthetic Lf;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;

.field public final synthetic Y:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 18
    iput p4, p0, Lf;->V:I

    iput-object p1, p0, Lf;->W:Ljava/lang/Object;

    iput-object p2, p0, Lf;->X:Ljava/lang/Object;

    iput-object p3, p0, Lf;->Y:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljv;Lay;Lfb;)V
    .locals 1

    .line 1
    const/4 v0, 0x5

    .line 2
    iput v0, p0, Lf;->V:I

    .line 3
    .line 4
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Lf;->W:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p2, p0, Lf;->X:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object p3, p0, Lf;->Y:Ljava/lang/Object;

    .line 14
    .line 15
    return-void
.end method

.method public synthetic constructor <init>(Lqd;Lpd;Lk11;Ljava/lang/Object;I)V
    .locals 0

    .line 16
    iput p5, p0, Lf;->V:I

    iput-object p1, p0, Lf;->W:Ljava/lang/Object;

    iput-object p3, p0, Lf;->X:Ljava/lang/Object;

    iput-object p4, p0, Lf;->Y:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lwx;Lay;Lfb;)V
    .locals 1

    .line 17
    const/4 v0, 0x6

    iput v0, p0, Lf;->V:I

    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lf;->W:Ljava/lang/Object;

    iput-object p2, p0, Lf;->X:Ljava/lang/Object;

    iput-object p3, p0, Lf;->Y:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    .line 1
    iget v0, p0, Lf;->V:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x0

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Le31;

    .line 12
    .line 13
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Lke1;

    .line 16
    .line 17
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast p0, Ljava/util/Map$Entry;

    .line 20
    .line 21
    invoke-virtual {v0, v1, p0}, Le31;->b(Lke1;Ljava/util/Map$Entry;)V

    .line 22
    .line 23
    .line 24
    return-void

    .line 25
    :pswitch_0
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v0, Ljava/lang/String;

    .line 28
    .line 29
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v1, Landroid/nfc/NfcAdapter;

    .line 32
    .line 33
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 34
    .line 35
    check-cast p0, Lat/noah/mindy_glass/MainActivity;

    .line 36
    .line 37
    sget-object v2, Lum0;->h:Lg60;

    .line 38
    .line 39
    if-eqz v2, :cond_0

    .line 40
    .line 41
    new-instance v2, Lux;

    .line 42
    .line 43
    const/4 v4, 0x6

    .line 44
    invoke-direct {v2, v4, v1, p0}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    sget-object p0, Lum0;->i:Landroid/os/Handler;

    .line 48
    .line 49
    const-wide/16 v4, 0x1770

    .line 50
    .line 51
    invoke-virtual {p0, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 52
    .line 53
    .line 54
    sput-object v2, Lum0;->g:Lux;

    .line 55
    .line 56
    sget-object p0, Lum0;->h:Lg60;

    .line 57
    .line 58
    sput-object v3, Lum0;->h:Lg60;

    .line 59
    .line 60
    if-eqz p0, :cond_0

    .line 61
    .line 62
    invoke-virtual {p0, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    :cond_0
    return-void

    .line 66
    :pswitch_1
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 69
    .line 70
    iget-object v3, p0, Lf;->X:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v3, Lg60;

    .line 73
    .line 74
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast p0, Ljava/util/List;

    .line 77
    .line 78
    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-eqz v0, :cond_1

    .line 83
    .line 84
    invoke-virtual {v3, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    :cond_1
    return-void

    .line 88
    :pswitch_2
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 89
    .line 90
    check-cast v0, Landroid/content/Context;

    .line 91
    .line 92
    iget-object v3, p0, Lf;->X:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v3, Ljava/lang/String;

    .line 95
    .line 96
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 97
    .line 98
    check-cast p0, Lg60;

    .line 99
    .line 100
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 101
    .line 102
    .line 103
    :try_start_0
    new-instance v4, Ljava/io/File;

    .line 104
    .line 105
    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    if-nez v3, :cond_2

    .line 113
    .line 114
    const-string v0, "Datei fehlt"

    .line 115
    .line 116
    goto/16 :goto_3

    .line 117
    .line 118
    :catch_0
    move-exception v0

    .line 119
    goto/16 :goto_2

    .line 120
    .line 121
    :cond_2
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 122
    .line 123
    .line 124
    move-result-object v3

    .line 125
    invoke-virtual {v3}, Landroid/content/pm/PackageManager;->getPackageInstaller()Landroid/content/pm/PackageInstaller;

    .line 126
    .line 127
    .line 128
    move-result-object v3

    .line 129
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    .line 131
    .line 132
    new-instance v5, Landroid/content/pm/PackageInstaller$SessionParams;

    .line 133
    .line 134
    invoke-direct {v5, v1}, Landroid/content/pm/PackageInstaller$SessionParams;-><init>(I)V

    .line 135
    .line 136
    .line 137
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v1

    .line 141
    invoke-virtual {v5, v1}, Landroid/content/pm/PackageInstaller$SessionParams;->setAppPackageName(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v3, v5}, Landroid/content/pm/PackageInstaller;->createSession(Landroid/content/pm/PackageInstaller$SessionParams;)I

    .line 145
    .line 146
    .line 147
    move-result v1

    .line 148
    invoke-virtual {v3, v1}, Landroid/content/pm/PackageInstaller;->openSession(I)Landroid/content/pm/PackageInstaller$Session;

    .line 149
    .line 150
    .line 151
    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 152
    :try_start_1
    const-string v6, "lindy.apk"

    .line 153
    .line 154
    invoke-virtual {v4}, Ljava/io/File;->length()J

    .line 155
    .line 156
    .line 157
    move-result-wide v9

    .line 158
    const-wide/16 v7, 0x0

    .line 159
    .line 160
    invoke-virtual/range {v5 .. v10}, Landroid/content/pm/PackageInstaller$Session;->openWrite(Ljava/lang/String;JJ)Ljava/io/OutputStream;

    .line 161
    .line 162
    .line 163
    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 164
    :try_start_2
    new-instance v6, Ljava/io/FileInputStream;

    .line 165
    .line 166
    invoke-direct {v6, v4}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 167
    .line 168
    .line 169
    :try_start_3
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 170
    .line 171
    .line 172
    invoke-static {v6, v3}, Lqw1;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 173
    .line 174
    .line 175
    :try_start_4
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v5, v3}, Landroid/content/pm/PackageInstaller$Session;->fsync(Ljava/io/OutputStream;)V

    .line 179
    .line 180
    .line 181
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 182
    .line 183
    :try_start_5
    invoke-interface {v3}, Ljava/io/Closeable;->close()V

    .line 184
    .line 185
    .line 186
    new-instance v3, Landroid/content/Intent;

    .line 187
    .line 188
    const-class v4, Lat/noah/mindy_glass/LindyInstallReceiver;

    .line 189
    .line 190
    invoke-direct {v3, v0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 191
    .line 192
    .line 193
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 194
    .line 195
    const/16 v6, 0x1f

    .line 196
    .line 197
    if-lt v4, v6, :cond_3

    .line 198
    .line 199
    const/high16 v2, 0x2000000

    .line 200
    .line 201
    :cond_3
    const/high16 v4, 0x8000000

    .line 202
    .line 203
    or-int/2addr v2, v4

    .line 204
    invoke-static {v0, v1, v3, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-virtual {v0}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    .line 209
    .line 210
    .line 211
    move-result-object v0

    .line 212
    invoke-virtual {v5, v0}, Landroid/content/pm/PackageInstaller$Session;->commit(Landroid/content/IntentSender;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 213
    .line 214
    .line 215
    :try_start_6
    invoke-interface {v5}, Ljava/io/Closeable;->close()V

    .line 216
    .line 217
    .line 218
    const-string v0, "ok"
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    .line 219
    .line 220
    goto :goto_3

    .line 221
    :catchall_0
    move-exception v0

    .line 222
    move-object v1, v0

    .line 223
    goto :goto_1

    .line 224
    :catchall_1
    move-exception v0

    .line 225
    move-object v1, v0

    .line 226
    goto :goto_0

    .line 227
    :catchall_2
    move-exception v0

    .line 228
    move-object v1, v0

    .line 229
    :try_start_7
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 230
    :catchall_3
    move-exception v0

    .line 231
    :try_start_8
    invoke-static {v6, v1}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 232
    .line 233
    .line 234
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 235
    :goto_0
    :try_start_9
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 236
    :catchall_4
    move-exception v0

    .line 237
    :try_start_a
    invoke-static {v3, v1}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 238
    .line 239
    .line 240
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 241
    :goto_1
    :try_start_b
    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 242
    :catchall_5
    move-exception v0

    .line 243
    :try_start_c
    invoke-static {v5, v1}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 244
    .line 245
    .line 246
    throw v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    .line 247
    :goto_2
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 248
    .line 249
    .line 250
    move-result-object v0

    .line 251
    if-nez v0, :cond_4

    .line 252
    .line 253
    const-string v0, "Fehler"

    .line 254
    .line 255
    :cond_4
    :goto_3
    new-instance v1, Landroid/os/Handler;

    .line 256
    .line 257
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 258
    .line 259
    .line 260
    move-result-object v2

    .line 261
    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 262
    .line 263
    .line 264
    new-instance v2, Lux;

    .line 265
    .line 266
    const/4 v3, 0x5

    .line 267
    invoke-direct {v2, v3, p0, v0}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 271
    .line 272
    .line 273
    return-void

    .line 274
    :pswitch_3
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 275
    .line 276
    check-cast v0, Lkr;

    .line 277
    .line 278
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 279
    .line 280
    check-cast v1, Lib2;

    .line 281
    .line 282
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 283
    .line 284
    check-cast p0, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 285
    .line 286
    :try_start_d
    iget-object v0, v0, Lkr;->a:Landroid/content/Context;

    .line 287
    .line 288
    invoke-static {v0}, Lja2;->a(Landroid/content/Context;)Lf70;

    .line 289
    .line 290
    .line 291
    move-result-object v0

    .line 292
    if-eqz v0, :cond_5

    .line 293
    .line 294
    iget-object v2, v0, Lf70;->a:Luy;

    .line 295
    .line 296
    check-cast v2, Le70;

    .line 297
    .line 298
    iget-object v3, v2, Le70;->c:Ljava/lang/Object;

    .line 299
    .line 300
    monitor-enter v3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 301
    :try_start_e
    iput-object p0, v2, Le70;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 302
    .line 303
    monitor-exit v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 304
    :try_start_f
    iget-object v0, v0, Lf70;->a:Luy;

    .line 305
    .line 306
    new-instance v2, Lxy;

    .line 307
    .line 308
    invoke-direct {v2, v1, p0}, Lxy;-><init>(Lib2;Ljava/util/concurrent/ThreadPoolExecutor;)V

    .line 309
    .line 310
    .line 311
    invoke-interface {v0, v2}, Luy;->a(Lib2;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 312
    .line 313
    .line 314
    goto :goto_5

    .line 315
    :catchall_6
    move-exception v0

    .line 316
    goto :goto_4

    .line 317
    :catchall_7
    move-exception v0

    .line 318
    :try_start_10
    monitor-exit v3
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 319
    :try_start_11
    throw v0

    .line 320
    :cond_5
    new-instance v0, Ljava/lang/RuntimeException;

    .line 321
    .line 322
    const-string v2, "EmojiCompat font provider not available on this device."

    .line 323
    .line 324
    invoke-direct {v0, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 325
    .line 326
    .line 327
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    .line 328
    :goto_4
    invoke-virtual {v1, v0}, Lib2;->a(Ljava/lang/Throwable;)V

    .line 329
    .line 330
    .line 331
    invoke-virtual {p0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V

    .line 332
    .line 333
    .line 334
    :goto_5
    return-void

    .line 335
    :pswitch_4
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 336
    .line 337
    check-cast v0, Lwx;

    .line 338
    .line 339
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 340
    .line 341
    check-cast v1, Ljava/lang/Runnable;

    .line 342
    .line 343
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 344
    .line 345
    check-cast p0, Ljava/lang/Runnable;

    .line 346
    .line 347
    iget-boolean v0, v0, Lwx;->f:Z

    .line 348
    .line 349
    if-eqz v0, :cond_6

    .line 350
    .line 351
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 352
    .line 353
    .line 354
    goto :goto_6

    .line 355
    :cond_6
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 356
    .line 357
    .line 358
    :goto_6
    return-void

    .line 359
    :pswitch_5
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 360
    .line 361
    check-cast v0, Lwx;

    .line 362
    .line 363
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 364
    .line 365
    check-cast v1, Lay;

    .line 366
    .line 367
    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 368
    .line 369
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 370
    .line 371
    check-cast p0, Lfb;

    .line 372
    .line 373
    :try_start_12
    iget-object v0, v0, Lwx;->a:Ltx;

    .line 374
    .line 375
    invoke-virtual {v0, v1}, Ltx;->e(Lay;)Lq7;

    .line 376
    .line 377
    .line 378
    invoke-virtual {p0, v3}, Lfb;->a(Ljava/lang/Object;)Z
    :try_end_12
    .catch Ljava/lang/RuntimeException; {:try_start_12 .. :try_end_12} :catch_1

    .line 379
    .line 380
    .line 381
    goto :goto_7

    .line 382
    :catch_1
    move-exception v0

    .line 383
    invoke-virtual {p0, v0}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 384
    .line 385
    .line 386
    :goto_7
    return-void

    .line 387
    :pswitch_6
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 388
    .line 389
    check-cast v0, Ljv;

    .line 390
    .line 391
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 392
    .line 393
    check-cast v1, Lay;

    .line 394
    .line 395
    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 396
    .line 397
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 398
    .line 399
    check-cast p0, Lfb;

    .line 400
    .line 401
    :try_start_13
    iget-object v0, v0, Ljv;->a:Ldu0;

    .line 402
    .line 403
    invoke-virtual {v0, v1}, Ldu0;->e(Lay;)Lq7;

    .line 404
    .line 405
    .line 406
    invoke-virtual {p0, v3}, Lfb;->a(Ljava/lang/Object;)Z
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_13} :catch_2

    .line 407
    .line 408
    .line 409
    goto :goto_8

    .line 410
    :catch_2
    move-exception v0

    .line 411
    invoke-virtual {p0, v0}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 412
    .line 413
    .line 414
    :goto_8
    return-void

    .line 415
    :pswitch_7
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 416
    .line 417
    check-cast v0, Ljv;

    .line 418
    .line 419
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 420
    .line 421
    check-cast v1, Ljava/lang/Runnable;

    .line 422
    .line 423
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 424
    .line 425
    check-cast p0, Ljava/lang/Runnable;

    .line 426
    .line 427
    iget-boolean v0, v0, Ljv;->j:Z

    .line 428
    .line 429
    if-eqz v0, :cond_7

    .line 430
    .line 431
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 432
    .line 433
    .line 434
    goto :goto_9

    .line 435
    :cond_7
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 436
    .line 437
    .line 438
    :goto_9
    return-void

    .line 439
    :pswitch_8
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 440
    .line 441
    check-cast v0, Ljava/util/ArrayList;

    .line 442
    .line 443
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 444
    .line 445
    check-cast v1, Lmt0;

    .line 446
    .line 447
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 448
    .line 449
    check-cast p0, Ljava/lang/String;

    .line 450
    .line 451
    :try_start_14
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 452
    .line 453
    .line 454
    move-result v4

    .line 455
    :cond_8
    if-ge v2, v4, :cond_9

    .line 456
    .line 457
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 458
    .line 459
    .line 460
    move-result-object v5

    .line 461
    add-int/lit8 v2, v2, 0x1

    .line 462
    .line 463
    move-object v6, v5

    .line 464
    check-cast v6, Ltf;

    .line 465
    .line 466
    invoke-interface {v6}, Ltf;->f()Ljava/lang/String;

    .line 467
    .line 468
    .line 469
    move-result-object v6

    .line 470
    invoke-static {v6, p0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 471
    .line 472
    .line 473
    move-result v6

    .line 474
    if-eqz v6, :cond_8

    .line 475
    .line 476
    move-object v3, v5

    .line 477
    :cond_9
    check-cast v3, Ltf;

    .line 478
    .line 479
    if-eqz v3, :cond_a

    .line 480
    .line 481
    invoke-interface {v3}, Ltf;->G()Lyr0;

    .line 482
    .line 483
    .line 484
    move-result-object p0

    .line 485
    if-eqz p0, :cond_a

    .line 486
    .line 487
    invoke-virtual {p0, v1}, Lyr0;->j(Lmt0;)V
    :try_end_14
    .catch Ljava/lang/IllegalArgumentException; {:try_start_14 .. :try_end_14} :catch_3

    .line 488
    .line 489
    .line 490
    :catch_3
    :cond_a
    return-void

    .line 491
    :pswitch_9
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 492
    .line 493
    check-cast v0, Lqd;

    .line 494
    .line 495
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 496
    .line 497
    check-cast v1, Lk11;

    .line 498
    .line 499
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 500
    .line 501
    check-cast p0, Lbj2;

    .line 502
    .line 503
    invoke-static {v1}, Lpd;->c(Lk11;)I

    .line 504
    .line 505
    .line 506
    move-result v1

    .line 507
    invoke-virtual {v0, v1, p0}, Lqd;->c(ILbj2;)V

    .line 508
    .line 509
    .line 510
    return-void

    .line 511
    :pswitch_a
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 512
    .line 513
    check-cast v0, Lqd;

    .line 514
    .line 515
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 516
    .line 517
    check-cast v1, Lk11;

    .line 518
    .line 519
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 520
    .line 521
    check-cast p0, Lx2;

    .line 522
    .line 523
    invoke-static {v1}, Lpd;->c(Lk11;)I

    .line 524
    .line 525
    .line 526
    move-result v1

    .line 527
    invoke-virtual {v0, v1, p0}, Lqd;->b(ILxd;)V

    .line 528
    .line 529
    .line 530
    return-void

    .line 531
    :pswitch_b
    iget-object v0, p0, Lf;->W:Ljava/lang/Object;

    .line 532
    .line 533
    check-cast v0, Ljava/lang/Throwable;

    .line 534
    .line 535
    iget-object v1, p0, Lf;->X:Ljava/lang/Object;

    .line 536
    .line 537
    check-cast v1, Lg;

    .line 538
    .line 539
    iget-object p0, p0, Lf;->Y:Ljava/lang/Object;

    .line 540
    .line 541
    check-cast p0, Ljava/util/List;

    .line 542
    .line 543
    if-eqz v0, :cond_b

    .line 544
    .line 545
    iget-object p0, v1, Lg;->b:Llt0;

    .line 546
    .line 547
    invoke-interface {p0, v0}, Llt0;->onError(Ljava/lang/Throwable;)V

    .line 548
    .line 549
    .line 550
    goto :goto_a

    .line 551
    :cond_b
    iget-object v0, v1, Lg;->b:Llt0;

    .line 552
    .line 553
    invoke-interface {v0, p0}, Llt0;->p(Ljava/lang/Object;)V

    .line 554
    .line 555
    .line 556
    :goto_a
    return-void

    .line 557
    :pswitch_data_0
    .packed-switch 0x0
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
