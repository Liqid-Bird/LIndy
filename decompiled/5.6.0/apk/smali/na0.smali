.class public final Lna0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public W:Ljava/lang/Object;

.field public final X:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lna0;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Lna0;->W:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Lna0;->X:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V
    .locals 0

    .line 11
    iput p3, p0, Lna0;->V:I

    iput-object p1, p0, Lna0;->X:Ljava/lang/Object;

    iput-object p2, p0, Lna0;->W:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final a()V
    .locals 2

    .line 1
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, La32;

    .line 4
    .line 5
    iget-object v0, v0, La32;->X:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    :try_start_0
    iget-object v1, p0, Lna0;->X:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, La32;

    .line 11
    .line 12
    iget-object v1, v1, La32;->Y:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lzt0;

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Llf1;

    .line 21
    .line 22
    invoke-virtual {p0}, Llf1;->e()Ljava/lang/Exception;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-static {p0}, Lkg2;->f(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    invoke-interface {v1, p0}, Lzt0;->onFailure(Ljava/lang/Exception;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    goto :goto_1

    .line 35
    :cond_0
    :goto_0
    monitor-exit v0

    .line 36
    return-void

    .line 37
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    throw p0
.end method

.method private final b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, La32;

    .line 4
    .line 5
    iget-object v0, v0, La32;->X:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    :try_start_0
    iget-object v1, p0, Lna0;->X:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v1, La32;

    .line 11
    .line 12
    iget-object v1, v1, La32;->Y:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lbu0;

    .line 15
    .line 16
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast p0, Llf1;

    .line 19
    .line 20
    invoke-virtual {p0}, Llf1;->f()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-interface {v1, p0}, Lbu0;->a(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    monitor-exit v0

    .line 28
    return-void

    .line 29
    :catchall_0
    move-exception p0

    .line 30
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    throw p0
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget v0, p0, Lna0;->V:I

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
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, La32;

    .line 12
    .line 13
    iget-object v1, v0, La32;->Y:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Lso2;

    .line 16
    .line 17
    :try_start_0
    iget-object v2, v0, La32;->X:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v2, Ljd1;

    .line 20
    .line 21
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p0, Llf1;

    .line 24
    .line 25
    invoke-virtual {p0}, Llf1;->f()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-interface {v2, p0}, Ljd1;->then(Ljava/lang/Object;)Llf1;

    .line 30
    .line 31
    .line 32
    move-result-object p0
    :try_end_0
    .catch Lc31; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    if-nez p0, :cond_0

    .line 34
    .line 35
    new-instance p0, Ljava/lang/NullPointerException;

    .line 36
    .line 37
    const-string v0, "Continuation returned null"

    .line 38
    .line 39
    invoke-direct {p0, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1, p0}, Lso2;->j(Ljava/lang/Exception;)V

    .line 43
    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_0
    sget-object v1, Lnf1;->b:Lxw;

    .line 47
    .line 48
    invoke-virtual {p0, v1, v0}, Llf1;->d(Ljava/util/concurrent/Executor;Lbu0;)Lso2;

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0, v1, v0}, Llf1;->c(Ljava/util/concurrent/Executor;Lzt0;)Lso2;

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0, v1, v0}, Llf1;->a(Ljava/util/concurrent/Executor;Lwt0;)Lso2;

    .line 55
    .line 56
    .line 57
    goto :goto_2

    .line 58
    :catch_0
    move-exception p0

    .line 59
    goto :goto_0

    .line 60
    :catch_1
    move-exception p0

    .line 61
    goto :goto_1

    .line 62
    :goto_0
    invoke-virtual {v1, p0}, Lso2;->j(Ljava/lang/Exception;)V

    .line 63
    .line 64
    .line 65
    goto :goto_2

    .line 66
    :catch_2
    invoke-virtual {v0}, La32;->b()V

    .line 67
    .line 68
    .line 69
    goto :goto_2

    .line 70
    :goto_1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    instance-of v2, v2, Ljava/lang/Exception;

    .line 75
    .line 76
    if-eqz v2, :cond_1

    .line 77
    .line 78
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    check-cast p0, Ljava/lang/Exception;

    .line 83
    .line 84
    invoke-virtual {v0, p0}, La32;->onFailure(Ljava/lang/Exception;)V

    .line 85
    .line 86
    .line 87
    goto :goto_2

    .line 88
    :cond_1
    invoke-virtual {v1, p0}, Lso2;->j(Ljava/lang/Exception;)V

    .line 89
    .line 90
    .line 91
    :goto_2
    return-void

    .line 92
    :pswitch_0
    invoke-direct {p0}, Lna0;->b()V

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :pswitch_1
    invoke-direct {p0}, Lna0;->a()V

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :pswitch_2
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast v0, La32;

    .line 103
    .line 104
    iget-object v0, v0, La32;->X:Ljava/lang/Object;

    .line 105
    .line 106
    monitor-enter v0

    .line 107
    :try_start_1
    iget-object v1, p0, Lna0;->X:Ljava/lang/Object;

    .line 108
    .line 109
    check-cast v1, La32;

    .line 110
    .line 111
    iget-object v1, v1, La32;->Y:Ljava/lang/Object;

    .line 112
    .line 113
    check-cast v1, Lxt0;

    .line 114
    .line 115
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast p0, Llf1;

    .line 118
    .line 119
    invoke-interface {v1, p0}, Lxt0;->onComplete(Llf1;)V

    .line 120
    .line 121
    .line 122
    monitor-exit v0

    .line 123
    return-void

    .line 124
    :catchall_0
    move-exception p0

    .line 125
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 126
    throw p0

    .line 127
    :pswitch_3
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 128
    .line 129
    check-cast v0, La32;

    .line 130
    .line 131
    iget-object v1, v0, La32;->Y:Ljava/lang/Object;

    .line 132
    .line 133
    check-cast v1, Lso2;

    .line 134
    .line 135
    :try_start_2
    iget-object v2, v0, La32;->X:Ljava/lang/Object;

    .line 136
    .line 137
    check-cast v2, Lcom/google/mlkit/common/sdkinternal/zzg;

    .line 138
    .line 139
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 140
    .line 141
    check-cast p0, Llf1;

    .line 142
    .line 143
    invoke-virtual {v2, p0}, Lcom/google/mlkit/common/sdkinternal/zzg;->then(Llf1;)Ljava/lang/Object;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    check-cast p0, Llf1;
    :try_end_2
    .catch Lc31; {:try_start_2 .. :try_end_2} :catch_4
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    .line 148
    .line 149
    if-nez p0, :cond_2

    .line 150
    .line 151
    new-instance p0, Ljava/lang/NullPointerException;

    .line 152
    .line 153
    const-string v1, "Continuation returned null"

    .line 154
    .line 155
    invoke-direct {p0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    invoke-virtual {v0, p0}, La32;->onFailure(Ljava/lang/Exception;)V

    .line 159
    .line 160
    .line 161
    goto :goto_5

    .line 162
    :cond_2
    sget-object v1, Lnf1;->b:Lxw;

    .line 163
    .line 164
    invoke-virtual {p0, v1, v0}, Llf1;->d(Ljava/util/concurrent/Executor;Lbu0;)Lso2;

    .line 165
    .line 166
    .line 167
    invoke-virtual {p0, v1, v0}, Llf1;->c(Ljava/util/concurrent/Executor;Lzt0;)Lso2;

    .line 168
    .line 169
    .line 170
    invoke-virtual {p0, v1, v0}, Llf1;->a(Ljava/util/concurrent/Executor;Lwt0;)Lso2;

    .line 171
    .line 172
    .line 173
    goto :goto_5

    .line 174
    :catch_3
    move-exception p0

    .line 175
    goto :goto_3

    .line 176
    :catch_4
    move-exception p0

    .line 177
    goto :goto_4

    .line 178
    :goto_3
    invoke-virtual {v1, p0}, Lso2;->j(Ljava/lang/Exception;)V

    .line 179
    .line 180
    .line 181
    goto :goto_5

    .line 182
    :goto_4
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    instance-of v0, v0, Ljava/lang/Exception;

    .line 187
    .line 188
    if-eqz v0, :cond_3

    .line 189
    .line 190
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    check-cast p0, Ljava/lang/Exception;

    .line 195
    .line 196
    invoke-virtual {v1, p0}, Lso2;->j(Ljava/lang/Exception;)V

    .line 197
    .line 198
    .line 199
    goto :goto_5

    .line 200
    :cond_3
    invoke-virtual {v1, p0}, Lso2;->j(Ljava/lang/Exception;)V

    .line 201
    .line 202
    .line 203
    :goto_5
    return-void

    .line 204
    :pswitch_4
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 205
    .line 206
    check-cast v0, Lop1;

    .line 207
    .line 208
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 209
    .line 210
    check-cast p0, Leq1;

    .line 211
    .line 212
    iget-object v1, p0, Leq1;->W:Lmo;

    .line 213
    .line 214
    iget v2, v1, Lmo;->W:I

    .line 215
    .line 216
    if-nez v2, :cond_9

    .line 217
    .line 218
    iget-object p0, p0, Leq1;->X:Lkq1;

    .line 219
    .line 220
    invoke-static {p0}, Lkg2;->f(Ljava/lang/Object;)V

    .line 221
    .line 222
    .line 223
    iget-object v1, p0, Lkq1;->X:Lmo;

    .line 224
    .line 225
    iget v2, v1, Lmo;->W:I

    .line 226
    .line 227
    if-nez v2, :cond_8

    .line 228
    .line 229
    iget-object v1, v0, Lop1;->h:Lep1;

    .line 230
    .line 231
    iget-object p0, p0, Lkq1;->W:Landroid/os/IBinder;

    .line 232
    .line 233
    if-nez p0, :cond_4

    .line 234
    .line 235
    move-object v4, v3

    .line 236
    goto :goto_6

    .line 237
    :cond_4
    sget v2, Lb1;->b:I

    .line 238
    .line 239
    const-string v2, "com.google.android.gms.common.internal.IAccountAccessor"

    .line 240
    .line 241
    invoke-interface {p0, v2}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    .line 242
    .line 243
    .line 244
    move-result-object v4

    .line 245
    instance-of v5, v4, Lle0;

    .line 246
    .line 247
    if-eqz v5, :cond_5

    .line 248
    .line 249
    check-cast v4, Lle0;

    .line 250
    .line 251
    goto :goto_6

    .line 252
    :cond_5
    new-instance v4, Lno2;

    .line 253
    .line 254
    const/4 v5, 0x2

    .line 255
    invoke-direct {v4, p0, v2, v5}, Luo1;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 256
    .line 257
    .line 258
    :goto_6
    iget-object p0, v0, Lop1;->e:Ljava/util/Set;

    .line 259
    .line 260
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 261
    .line 262
    .line 263
    if-eqz v4, :cond_7

    .line 264
    .line 265
    if-nez p0, :cond_6

    .line 266
    .line 267
    goto :goto_7

    .line 268
    :cond_6
    iput-object v4, v1, Lep1;->X:Lle0;

    .line 269
    .line 270
    iput-object p0, v1, Lep1;->Y:Ljava/util/Set;

    .line 271
    .line 272
    iget-boolean v2, v1, Lep1;->Z:Z

    .line 273
    .line 274
    if-eqz v2, :cond_a

    .line 275
    .line 276
    iget-object v1, v1, Lep1;->V:Lr3;

    .line 277
    .line 278
    invoke-interface {v1, v4, p0}, Lr3;->k(Lle0;Ljava/util/Set;)V

    .line 279
    .line 280
    .line 281
    goto :goto_8

    .line 282
    :cond_7
    :goto_7
    new-instance p0, Ljava/lang/Exception;

    .line 283
    .line 284
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 285
    .line 286
    .line 287
    const-string v2, "GoogleApiManager"

    .line 288
    .line 289
    const-string v4, "Received null response from onSignInSuccess"

    .line 290
    .line 291
    invoke-static {v2, v4, p0}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 292
    .line 293
    .line 294
    new-instance p0, Lmo;

    .line 295
    .line 296
    const/4 v2, 0x4

    .line 297
    invoke-direct {p0, v2, v3, v3}, Lmo;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    invoke-virtual {v1, p0}, Lep1;->a(Lmo;)V

    .line 301
    .line 302
    .line 303
    goto :goto_8

    .line 304
    :cond_8
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 305
    .line 306
    .line 307
    move-result-object p0

    .line 308
    new-instance v2, Ljava/lang/Exception;

    .line 309
    .line 310
    invoke-direct {v2}, Ljava/lang/Exception;-><init>()V

    .line 311
    .line 312
    .line 313
    const-string v3, "Sign-in succeeded with resolve account failure: "

    .line 314
    .line 315
    const-string v4, "SignInCoordinator"

    .line 316
    .line 317
    invoke-virtual {v3, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 318
    .line 319
    .line 320
    move-result-object p0

    .line 321
    invoke-static {v4, p0, v2}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 322
    .line 323
    .line 324
    iget-object p0, v0, Lop1;->h:Lep1;

    .line 325
    .line 326
    invoke-virtual {p0, v1}, Lep1;->a(Lmo;)V

    .line 327
    .line 328
    .line 329
    iget-object p0, v0, Lop1;->g:Lr91;

    .line 330
    .line 331
    invoke-virtual {p0}, Lcom/google/android/gms/common/internal/a;->m()V

    .line 332
    .line 333
    .line 334
    goto :goto_9

    .line 335
    :cond_9
    iget-object p0, v0, Lop1;->h:Lep1;

    .line 336
    .line 337
    invoke-virtual {p0, v1}, Lep1;->a(Lmo;)V

    .line 338
    .line 339
    .line 340
    :cond_a
    :goto_8
    iget-object p0, v0, Lop1;->g:Lr91;

    .line 341
    .line 342
    invoke-virtual {p0}, Lcom/google/android/gms/common/internal/a;->m()V

    .line 343
    .line 344
    .line 345
    :goto_9
    return-void

    .line 346
    :pswitch_5
    iget-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 347
    .line 348
    check-cast v0, Lmo;

    .line 349
    .line 350
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 351
    .line 352
    check-cast p0, Lep1;

    .line 353
    .line 354
    iget-object v2, p0, Lep1;->V:Lr3;

    .line 355
    .line 356
    iget-object v4, p0, Lep1;->a0:Llc0;

    .line 357
    .line 358
    iget-object v4, v4, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 359
    .line 360
    iget-object v5, p0, Lep1;->W:Lx3;

    .line 361
    .line 362
    invoke-virtual {v4, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    .line 364
    .line 365
    move-result-object v4

    .line 366
    check-cast v4, Lcp1;

    .line 367
    .line 368
    if-nez v4, :cond_b

    .line 369
    .line 370
    goto :goto_a

    .line 371
    :cond_b
    iget v5, v0, Lmo;->W:I

    .line 372
    .line 373
    if-nez v5, :cond_d

    .line 374
    .line 375
    iput-boolean v1, p0, Lep1;->Z:Z

    .line 376
    .line 377
    invoke-interface {v2}, Lr3;->j()Z

    .line 378
    .line 379
    .line 380
    move-result v0

    .line 381
    if-eqz v0, :cond_c

    .line 382
    .line 383
    iget-boolean v0, p0, Lep1;->Z:Z

    .line 384
    .line 385
    if-eqz v0, :cond_e

    .line 386
    .line 387
    iget-object v0, p0, Lep1;->X:Lle0;

    .line 388
    .line 389
    if-eqz v0, :cond_e

    .line 390
    .line 391
    iget-object p0, p0, Lep1;->Y:Ljava/util/Set;

    .line 392
    .line 393
    invoke-interface {v2, v0, p0}, Lr3;->k(Lle0;Ljava/util/Set;)V

    .line 394
    .line 395
    .line 396
    goto :goto_a

    .line 397
    :cond_c
    :try_start_3
    invoke-interface {v2}, Lr3;->a()Ljava/util/Set;

    .line 398
    .line 399
    .line 400
    move-result-object p0

    .line 401
    invoke-interface {v2, v3, p0}, Lr3;->k(Lle0;Ljava/util/Set;)V
    :try_end_3
    .catch Ljava/lang/SecurityException; {:try_start_3 .. :try_end_3} :catch_5

    .line 402
    .line 403
    .line 404
    goto :goto_a

    .line 405
    :catch_5
    move-exception p0

    .line 406
    const-string v0, "GoogleApiManager"

    .line 407
    .line 408
    const-string v1, "Failed to get service from broker. "

    .line 409
    .line 410
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 411
    .line 412
    .line 413
    const-string p0, "Failed to get service from broker."

    .line 414
    .line 415
    invoke-interface {v2, p0}, Lr3;->b(Ljava/lang/String;)V

    .line 416
    .line 417
    .line 418
    new-instance p0, Lmo;

    .line 419
    .line 420
    const/16 v0, 0xa

    .line 421
    .line 422
    invoke-direct {p0, v0, v3, v3}, Lmo;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 423
    .line 424
    .line 425
    invoke-virtual {v4, p0, v3}, Lcp1;->o(Lmo;Ljava/lang/RuntimeException;)V

    .line 426
    .line 427
    .line 428
    goto :goto_a

    .line 429
    :cond_d
    invoke-virtual {v4, v0, v3}, Lcp1;->o(Lmo;Ljava/lang/RuntimeException;)V

    .line 430
    .line 431
    .line 432
    :cond_e
    :goto_a
    return-void

    .line 433
    :pswitch_6
    iget-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 434
    .line 435
    check-cast v0, Lkn0;

    .line 436
    .line 437
    invoke-interface {v0}, Ljava/util/concurrent/Future;->isCancelled()Z

    .line 438
    .line 439
    .line 440
    move-result v1

    .line 441
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 442
    .line 443
    check-cast p0, Lfj;

    .line 444
    .line 445
    if-eqz v1, :cond_f

    .line 446
    .line 447
    invoke-virtual {p0, v3}, Lfj;->n(Ljava/lang/Throwable;)Z

    .line 448
    .line 449
    .line 450
    goto :goto_b

    .line 451
    :cond_f
    :try_start_4
    invoke-static {v0}, Lb0;->f(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 452
    .line 453
    .line 454
    move-result-object v0

    .line 455
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    .line 457
    .line 458
    move-result-object v0

    .line 459
    invoke-virtual {p0, v0}, Lfj;->resumeWith(Ljava/lang/Object;)V
    :try_end_4
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_4 .. :try_end_4} :catch_6

    .line 460
    .line 461
    .line 462
    goto :goto_b

    .line 463
    :catch_6
    move-exception v0

    .line 464
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 465
    .line 466
    .line 467
    move-result-object v0

    .line 468
    if-eqz v0, :cond_10

    .line 469
    .line 470
    new-instance v1, Lkotlin/Result$Failure;

    .line 471
    .line 472
    invoke-direct {v1, v0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 473
    .line 474
    .line 475
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 476
    .line 477
    .line 478
    move-result-object v0

    .line 479
    invoke-virtual {p0, v0}, Lfj;->resumeWith(Ljava/lang/Object;)V

    .line 480
    .line 481
    .line 482
    :goto_b
    return-void

    .line 483
    :cond_10
    new-instance p0, Lmk0;

    .line 484
    .line 485
    invoke-direct {p0}, Ljava/lang/NullPointerException;-><init>()V

    .line 486
    .line 487
    .line 488
    const-class v0, Lyh0;

    .line 489
    .line 490
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 491
    .line 492
    .line 493
    move-result-object v0

    .line 494
    invoke-static {p0, v0}, Lyh0;->b(Ljava/lang/RuntimeException;Ljava/lang/String;)V

    .line 495
    .line 496
    .line 497
    throw p0

    .line 498
    :pswitch_7
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 499
    .line 500
    check-cast v0, Lfj;

    .line 501
    .line 502
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 503
    .line 504
    check-cast p0, Lr00;

    .line 505
    .line 506
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 507
    .line 508
    invoke-virtual {v0, p0, v1}, Lfj;->C(Lnp;Lkotlin/Unit;)V

    .line 509
    .line 510
    .line 511
    return-void

    .line 512
    :pswitch_8
    iget-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 513
    .line 514
    check-cast v0, Loy;

    .line 515
    .line 516
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 517
    .line 518
    invoke-virtual {v0, p0}, Loy;->accept(Ljava/lang/Object;)V

    .line 519
    .line 520
    .line 521
    return-void

    .line 522
    :pswitch_9
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 523
    .line 524
    check-cast v0, Li5;

    .line 525
    .line 526
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 527
    .line 528
    iget-object v1, v0, Li5;->X:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 529
    .line 530
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 531
    .line 532
    .line 533
    move-result v1

    .line 534
    iget-object v2, v0, Li5;->Z:Lar1;

    .line 535
    .line 536
    if-eqz v1, :cond_11

    .line 537
    .line 538
    iget-object p0, v2, Lar1;->h:Li5;

    .line 539
    .line 540
    if-ne p0, v0, :cond_15

    .line 541
    .line 542
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 543
    .line 544
    .line 545
    iput-object v3, v2, Lar1;->h:Li5;

    .line 546
    .line 547
    invoke-virtual {v2}, Lar1;->a()V

    .line 548
    .line 549
    .line 550
    goto :goto_c

    .line 551
    :cond_11
    iget-object v1, v2, Lar1;->g:Li5;

    .line 552
    .line 553
    if-eq v1, v0, :cond_12

    .line 554
    .line 555
    iget-object p0, v2, Lar1;->h:Li5;

    .line 556
    .line 557
    if-ne p0, v0, :cond_15

    .line 558
    .line 559
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 560
    .line 561
    .line 562
    iput-object v3, v2, Lar1;->h:Li5;

    .line 563
    .line 564
    invoke-virtual {v2}, Lar1;->a()V

    .line 565
    .line 566
    .line 567
    goto :goto_c

    .line 568
    :cond_12
    iget-boolean v1, v2, Lar1;->c:Z

    .line 569
    .line 570
    if-eqz v1, :cond_13

    .line 571
    .line 572
    goto :goto_c

    .line 573
    :cond_13
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 574
    .line 575
    .line 576
    iput-object v3, v2, Lar1;->g:Li5;

    .line 577
    .line 578
    iget-object v1, v2, Lar1;->a:Lrn0;

    .line 579
    .line 580
    if-eqz v1, :cond_15

    .line 581
    .line 582
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 583
    .line 584
    .line 585
    move-result-object v2

    .line 586
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 587
    .line 588
    .line 589
    move-result-object v3

    .line 590
    if-ne v2, v3, :cond_14

    .line 591
    .line 592
    invoke-virtual {v1, p0}, Lyr0;->l(Ljava/lang/Object;)V

    .line 593
    .line 594
    .line 595
    goto :goto_c

    .line 596
    :cond_14
    invoke-virtual {v1, p0}, Lyr0;->i(Ljava/lang/Object;)V

    .line 597
    .line 598
    .line 599
    :cond_15
    :goto_c
    sget-object p0, Lnr0;->FINISHED:Lnr0;

    .line 600
    .line 601
    iput-object p0, v0, Li5;->W:Lnr0;

    .line 602
    .line 603
    return-void

    .line 604
    :cond_16
    :pswitch_a
    :try_start_5
    iget-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 605
    .line 606
    check-cast v0, Ljava/lang/Runnable;

    .line 607
    .line 608
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 609
    .line 610
    .line 611
    goto :goto_d

    .line 612
    :catchall_1
    move-exception v0

    .line 613
    :try_start_6
    sget-object v3, Lhz;->V:Lhz;

    .line 614
    .line 615
    invoke-static {v3, v0}, Ls92;->a(Lkp;Ljava/lang/Throwable;)V

    .line 616
    .line 617
    .line 618
    :goto_d
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 619
    .line 620
    check-cast v0, Lcm0;

    .line 621
    .line 622
    invoke-virtual {v0}, Lcm0;->A()Ljava/lang/Runnable;

    .line 623
    .line 624
    .line 625
    move-result-object v0

    .line 626
    if-nez v0, :cond_17

    .line 627
    .line 628
    goto :goto_e

    .line 629
    :cond_17
    iput-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 630
    .line 631
    add-int/2addr v2, v1

    .line 632
    const/16 v0, 0x10

    .line 633
    .line 634
    if-lt v2, v0, :cond_16

    .line 635
    .line 636
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 637
    .line 638
    check-cast v0, Lcm0;

    .line 639
    .line 640
    iget-object v3, v0, Lcm0;->Y:Lnp;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 641
    .line 642
    :try_start_7
    invoke-virtual {v3, v0}, Lnp;->y(Lkp;)Z

    .line 643
    .line 644
    .line 645
    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 646
    if-eqz v0, :cond_16

    .line 647
    .line 648
    :try_start_8
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 649
    .line 650
    check-cast v0, Lcm0;

    .line 651
    .line 652
    iget-object v1, v0, Lcm0;->Y:Lnp;

    .line 653
    .line 654
    invoke-static {v1, v0, p0}, Lth1;->e(Lnp;Lkp;Ljava/lang/Runnable;)V

    .line 655
    .line 656
    .line 657
    :goto_e
    return-void

    .line 658
    :catchall_2
    move-exception v0

    .line 659
    goto :goto_f

    .line 660
    :catchall_3
    move-exception v1

    .line 661
    new-instance v2, Lzw;

    .line 662
    .line 663
    invoke-direct {v2, v1, v3, v0}, Lzw;-><init>(Ljava/lang/Throwable;Lnp;Lkp;)V

    .line 664
    .line 665
    .line 666
    throw v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 667
    :goto_f
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 668
    .line 669
    check-cast p0, Lcm0;

    .line 670
    .line 671
    iget-object v1, p0, Lcm0;->b0:Ljava/lang/Object;

    .line 672
    .line 673
    monitor-enter v1

    .line 674
    :try_start_9
    sget-object v2, Lcm0;->c0:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 675
    .line 676
    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 677
    .line 678
    .line 679
    monitor-exit v1

    .line 680
    throw v0

    .line 681
    :catchall_4
    move-exception p0

    .line 682
    monitor-exit v1

    .line 683
    throw p0

    .line 684
    :pswitch_b
    iget-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 685
    .line 686
    check-cast v0, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/JobInfoSchedulerService;

    .line 687
    .line 688
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 689
    .line 690
    check-cast p0, Landroid/app/job/JobParameters;

    .line 691
    .line 692
    sget v1, Lcom/google/android/datatransport/runtime/scheduling/jobscheduling/JobInfoSchedulerService;->V:I

    .line 693
    .line 694
    invoke-virtual {v0, p0, v2}, Landroid/app/job/JobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    .line 695
    .line 696
    .line 697
    return-void

    .line 698
    :pswitch_c
    iget-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 699
    .line 700
    check-cast v0, Lsk0;

    .line 701
    .line 702
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 703
    .line 704
    check-cast p0, Lmy0;

    .line 705
    .line 706
    monitor-enter v0

    .line 707
    :try_start_a
    iget-object v1, v0, Lsk0;->b:Ljava/util/Set;

    .line 708
    .line 709
    if-nez v1, :cond_18

    .line 710
    .line 711
    iget-object v1, v0, Lsk0;->a:Ljava/util/Set;

    .line 712
    .line 713
    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 714
    .line 715
    .line 716
    goto :goto_10

    .line 717
    :catchall_5
    move-exception p0

    .line 718
    goto :goto_11

    .line 719
    :cond_18
    iget-object v1, v0, Lsk0;->b:Ljava/util/Set;

    .line 720
    .line 721
    invoke-interface {p0}, Lmy0;->get()Ljava/lang/Object;

    .line 722
    .line 723
    .line 724
    move-result-object p0

    .line 725
    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 726
    .line 727
    .line 728
    :goto_10
    monitor-exit v0

    .line 729
    return-void

    .line 730
    :goto_11
    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 731
    throw p0

    .line 732
    :pswitch_d
    iget-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 733
    .line 734
    check-cast v0, Lgu0;

    .line 735
    .line 736
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 737
    .line 738
    check-cast p0, Lmy0;

    .line 739
    .line 740
    iget-object v1, v0, Lgu0;->b:Lmy0;

    .line 741
    .line 742
    sget-object v2, Lyn;->c:Lyn;

    .line 743
    .line 744
    if-ne v1, v2, :cond_19

    .line 745
    .line 746
    monitor-enter v0

    .line 747
    :try_start_c
    iget-object v1, v0, Lgu0;->a:Lbj2;

    .line 748
    .line 749
    iput-object v3, v0, Lgu0;->a:Lbj2;

    .line 750
    .line 751
    iput-object p0, v0, Lgu0;->b:Lmy0;

    .line 752
    .line 753
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 754
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 755
    .line 756
    .line 757
    goto :goto_12

    .line 758
    :catchall_6
    move-exception p0

    .line 759
    :try_start_d
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 760
    throw p0

    .line 761
    :cond_19
    const-string p0, "provide() can be called only once."

    .line 762
    .line 763
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 764
    .line 765
    .line 766
    :goto_12
    return-void

    .line 767
    :pswitch_e
    :try_start_e
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 768
    .line 769
    check-cast v0, Ljk;

    .line 770
    .line 771
    iget-object v1, p0, Lna0;->W:Ljava/lang/Object;

    .line 772
    .line 773
    check-cast v1, Lkn0;

    .line 774
    .line 775
    invoke-static {v1}, Lct1;->b(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 776
    .line 777
    .line 778
    move-result-object v1

    .line 779
    iget-object v0, v0, Lma0;->W:Lfb;

    .line 780
    .line 781
    if-eqz v0, :cond_1a

    .line 782
    .line 783
    invoke-virtual {v0, v1}, Lfb;->a(Ljava/lang/Object;)Z
    :try_end_e
    .catch Ljava/util/concurrent/CancellationException; {:try_start_e .. :try_end_e} :catch_8
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_e .. :try_end_e} :catch_7
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 784
    .line 785
    .line 786
    :cond_1a
    :goto_13
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 787
    .line 788
    check-cast p0, Ljk;

    .line 789
    .line 790
    iput-object v3, p0, Ljk;->b0:Lkn0;

    .line 791
    .line 792
    goto :goto_14

    .line 793
    :catchall_7
    move-exception v0

    .line 794
    goto :goto_15

    .line 795
    :catch_7
    move-exception v0

    .line 796
    :try_start_f
    iget-object v1, p0, Lna0;->X:Ljava/lang/Object;

    .line 797
    .line 798
    check-cast v1, Ljk;

    .line 799
    .line 800
    invoke-virtual {v0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 801
    .line 802
    .line 803
    move-result-object v0

    .line 804
    iget-object v1, v1, Lma0;->W:Lfb;

    .line 805
    .line 806
    if-eqz v1, :cond_1a

    .line 807
    .line 808
    invoke-virtual {v1, v0}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 809
    .line 810
    .line 811
    goto :goto_13

    .line 812
    :catch_8
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 813
    .line 814
    check-cast v0, Ljk;

    .line 815
    .line 816
    invoke-virtual {v0, v2}, Ljk;->cancel(Z)Z
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    .line 817
    .line 818
    .line 819
    goto :goto_13

    .line 820
    :goto_14
    return-void

    .line 821
    :goto_15
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 822
    .line 823
    check-cast p0, Ljk;

    .line 824
    .line 825
    iput-object v3, p0, Ljk;->b0:Lkn0;

    .line 826
    .line 827
    throw v0

    .line 828
    :pswitch_f
    iget-object v0, p0, Lna0;->W:Ljava/lang/Object;

    .line 829
    .line 830
    check-cast v0, Luh1;

    .line 831
    .line 832
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 833
    .line 834
    check-cast p0, Landroid/graphics/Typeface;

    .line 835
    .line 836
    iget-object v0, v0, Luh1;->V:Ljava/lang/Object;

    .line 837
    .line 838
    check-cast v0, Ld4;

    .line 839
    .line 840
    invoke-virtual {v0, p0}, Ld4;->b(Landroid/graphics/Typeface;)V

    .line 841
    .line 842
    .line 843
    return-void

    .line 844
    :pswitch_10
    iget-object v0, p0, Lna0;->X:Ljava/lang/Object;

    .line 845
    .line 846
    check-cast v0, Lla0;

    .line 847
    .line 848
    :try_start_10
    iget-object p0, p0, Lna0;->W:Ljava/lang/Object;

    .line 849
    .line 850
    check-cast p0, Ljava/util/concurrent/Future;

    .line 851
    .line 852
    invoke-static {p0}, Lct1;->a(Ljava/util/concurrent/Future;)Ljava/lang/Object;

    .line 853
    .line 854
    .line 855
    move-result-object p0
    :try_end_10
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_10 .. :try_end_10} :catch_b
    .catch Ljava/lang/RuntimeException; {:try_start_10 .. :try_end_10} :catch_a
    .catch Ljava/lang/Error; {:try_start_10 .. :try_end_10} :catch_9

    .line 856
    invoke-interface {v0, p0}, Lla0;->a(Ljava/lang/Object;)V

    .line 857
    .line 858
    .line 859
    goto :goto_18

    .line 860
    :catch_9
    move-exception p0

    .line 861
    goto :goto_16

    .line 862
    :catch_a
    move-exception p0

    .line 863
    goto :goto_16

    .line 864
    :catch_b
    move-exception p0

    .line 865
    goto :goto_17

    .line 866
    :goto_16
    invoke-interface {v0, p0}, Lla0;->t(Ljava/lang/Throwable;)V

    .line 867
    .line 868
    .line 869
    goto :goto_18

    .line 870
    :goto_17
    invoke-virtual {p0}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    .line 871
    .line 872
    .line 873
    move-result-object v1

    .line 874
    if-nez v1, :cond_1b

    .line 875
    .line 876
    invoke-interface {v0, p0}, Lla0;->t(Ljava/lang/Throwable;)V

    .line 877
    .line 878
    .line 879
    goto :goto_18

    .line 880
    :cond_1b
    invoke-interface {v0, v1}, Lla0;->t(Ljava/lang/Throwable;)V

    .line 881
    .line 882
    .line 883
    :goto_18
    return-void

    .line 884
    nop

    .line 885
    :pswitch_data_0
    .packed-switch 0x0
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

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, Lna0;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-class v1, Lna0;

    .line 14
    .line 15
    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    const-string v1, ","

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lna0;->X:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast p0, Lla0;

    .line 30
    .line 31
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
