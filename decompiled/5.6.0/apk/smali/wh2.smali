.class public abstract Lwh2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Landroid/content/Context;Lf60;)Z
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string p0, ".FlutterSecureStoragePluginKeyOAEP"

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Lf60;->d()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    :try_start_0
    const-string p1, "AndroidKeyStore"

    .line 30
    .line 31
    invoke-static {p1}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    const/4 v0, 0x0

    .line 36
    invoke-virtual {p1, v0}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p1, p0}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 40
    .line 41
    .line 42
    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    return p0

    .line 44
    :catch_0
    const/4 p0, 0x0

    .line 45
    return p0
.end method

.method public static b(Landroid/content/Context;Lf60;)Ljava/util/HashMap;
    .locals 14

    .line 1
    new-instance v0, Ldk0;

    .line 2
    .line 3
    invoke-virtual {p1}, Lf60;->b()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    iget-boolean v2, p1, Lf60;->d:Z

    .line 8
    .line 9
    invoke-direct {v0, p0, v1}, Ldk0;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    const-string v1, "FlutterSecureStorageLegacyDataDiscarded"

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ldk0;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    const/4 v4, 0x0

    .line 19
    if-eqz v3, :cond_0

    .line 20
    .line 21
    iget-object p0, v0, Ldk0;->W:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p0, Landroid/content/SharedPreferences;

    .line 24
    .line 25
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-interface {p0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 34
    .line 35
    .line 36
    const-string p0, "legacyDataDiscarded"

    .line 37
    .line 38
    const-string p1, "Unreadable data was deleted by an earlier storage access."

    .line 39
    .line 40
    invoke-static {p0, v3, v4, v4, p1}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0

    .line 45
    :cond_0
    invoke-virtual {p1}, Lf60;->b()Ljava/lang/String;

    .line 46
    .line 47
    .line 48
    move-result-object v3

    .line 49
    invoke-virtual {p0, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 50
    .line 51
    .line 52
    move-result-object v3

    .line 53
    iget-object v5, p1, Lf60;->c:Ljava/lang/String;

    .line 54
    .line 55
    invoke-interface {v3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 56
    .line 57
    .line 58
    move-result-object v6

    .line 59
    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 60
    .line 61
    .line 62
    move-result-object v6

    .line 63
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    const/4 v7, 0x0

    .line 68
    move v8, v4

    .line 69
    move-object v9, v7

    .line 70
    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 71
    .line 72
    .line 73
    move-result v10

    .line 74
    if-eqz v10, :cond_3

    .line 75
    .line 76
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v10

    .line 80
    check-cast v10, Ljava/util/Map$Entry;

    .line 81
    .line 82
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v11

    .line 86
    check-cast v11, Ljava/lang/String;

    .line 87
    .line 88
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v12

    .line 92
    instance-of v12, v12, Ljava/lang/String;

    .line 93
    .line 94
    if-eqz v12, :cond_1

    .line 95
    .line 96
    invoke-virtual {v11, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 97
    .line 98
    .line 99
    move-result v12

    .line 100
    if-eqz v12, :cond_1

    .line 101
    .line 102
    const-string v12, "_BACKUP"

    .line 103
    .line 104
    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 105
    .line 106
    .line 107
    move-result v11

    .line 108
    if-eqz v11, :cond_2

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_2
    add-int/lit8 v8, v8, 0x1

    .line 112
    .line 113
    if-nez v9, :cond_1

    .line 114
    .line 115
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v9

    .line 119
    check-cast v9, Ljava/lang/String;

    .line 120
    .line 121
    goto :goto_0

    .line 122
    :cond_3
    const-string v5, "none"

    .line 123
    .line 124
    const-string v6, "ok"

    .line 125
    .line 126
    const-string v10, "legacyDataUnreadable"

    .line 127
    .line 128
    if-nez v8, :cond_9

    .line 129
    .line 130
    invoke-interface {v3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    const-string p1, "__androidx_security_crypto_encrypted_prefs_key_keyset__"

    .line 135
    .line 136
    invoke-interface {p0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    move-result v0

    .line 140
    const-string v2, "__androidx_security_crypto_encrypted_prefs_value_keyset__"

    .line 141
    .line 142
    if-nez v0, :cond_4

    .line 143
    .line 144
    invoke-interface {p0, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 145
    .line 146
    .line 147
    move-result v0

    .line 148
    if-nez v0, :cond_4

    .line 149
    .line 150
    move v0, v4

    .line 151
    goto :goto_2

    .line 152
    :cond_4
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 157
    .line 158
    .line 159
    move-result-object p0

    .line 160
    move v0, v4

    .line 161
    :cond_5
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 162
    .line 163
    .line 164
    move-result v3

    .line 165
    if-eqz v3, :cond_7

    .line 166
    .line 167
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    move-result-object v3

    .line 171
    check-cast v3, Ljava/util/Map$Entry;

    .line 172
    .line 173
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v7

    .line 177
    check-cast v7, Ljava/lang/String;

    .line 178
    .line 179
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v3

    .line 183
    instance-of v3, v3, Ljava/lang/String;

    .line 184
    .line 185
    if-eqz v3, :cond_5

    .line 186
    .line 187
    invoke-virtual {v7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    move-result v3

    .line 191
    if-nez v3, :cond_5

    .line 192
    .line 193
    invoke-virtual {v7, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 194
    .line 195
    .line 196
    move-result v3

    .line 197
    if-nez v3, :cond_5

    .line 198
    .line 199
    const-string v3, "FlutterSecureSAlgorithm"

    .line 200
    .line 201
    invoke-virtual {v7, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 202
    .line 203
    .line 204
    move-result v3

    .line 205
    if-nez v3, :cond_5

    .line 206
    .line 207
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 208
    .line 209
    .line 210
    move-result v3

    .line 211
    if-eqz v3, :cond_6

    .line 212
    .line 213
    goto :goto_1

    .line 214
    :cond_6
    add-int/lit8 v0, v0, 0x1

    .line 215
    .line 216
    goto :goto_1

    .line 217
    :cond_7
    :goto_2
    if-lez v0, :cond_8

    .line 218
    .line 219
    const-string p0, "legacyBackendPresent"

    .line 220
    .line 221
    const-string p1, "Data is in the EncryptedSharedPreferences (Tink) store, whose backend v11 removed. Upgrading to v10 before v11 would have migrated it."

    .line 222
    .line 223
    invoke-static {v10, p0, v0, v4, p1}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 224
    .line 225
    .line 226
    move-result-object p0

    .line 227
    return-object p0

    .line 228
    :cond_8
    const-string p0, "No stored data."

    .line 229
    .line 230
    invoke-static {v6, v5, v4, v4, p0}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 231
    .line 232
    .line 233
    move-result-object p0

    .line 234
    return-object p0

    .line 235
    :cond_9
    sget-object v1, Lec1;->f:Ltj0;

    .line 236
    .line 237
    const-string v1, "FlutterSecureSAlgorithmKey"

    .line 238
    .line 239
    invoke-virtual {v0, v1}, Ldk0;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v1

    .line 243
    const-string v3, "FlutterSecureSAlgorithmStorage"

    .line 244
    .line 245
    invoke-virtual {v0, v3}, Ldk0;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v3

    .line 249
    if-eqz v1, :cond_13

    .line 250
    .line 251
    if-nez v3, :cond_a

    .line 252
    .line 253
    goto/16 :goto_6

    .line 254
    .line 255
    :cond_a
    const-string v11, "RSA_ECB_PKCS1Padding"

    .line 256
    .line 257
    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 258
    .line 259
    .line 260
    move-result v11

    .line 261
    const-string v12, "/"

    .line 262
    .line 263
    const-string v13, "removedCipher"

    .line 264
    .line 265
    if-nez v11, :cond_12

    .line 266
    .line 267
    const-string v11, "AES_CBC_PKCS7Padding"

    .line 268
    .line 269
    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 270
    .line 271
    .line 272
    move-result v11

    .line 273
    if-eqz v11, :cond_b

    .line 274
    .line 275
    goto/16 :goto_5

    .line 276
    .line 277
    :cond_b
    :try_start_0
    invoke-static {v1}, Ltj0;->a(Ljava/lang/String;)Ltj0;

    .line 278
    .line 279
    .line 280
    move-result-object v11

    .line 281
    invoke-static {v3}, Ldc1;->a(Ljava/lang/String;)Ldc1;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 282
    .line 283
    .line 284
    sget-object v12, Ltj0;->AES_GCM_NoPadding:Ltj0;

    .line 285
    .line 286
    if-ne v11, v12, :cond_c

    .line 287
    .line 288
    const-string p0, "authenticationRequired"

    .line 289
    .line 290
    const-string p1, "Stored data is behind user authentication, so it was not read."

    .line 291
    .line 292
    const-string v0, "unknown"

    .line 293
    .line 294
    invoke-static {v0, p0, v8, v4, p1}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 295
    .line 296
    .line 297
    move-result-object p0

    .line 298
    return-object p0

    .line 299
    :cond_c
    invoke-virtual {p1}, Lf60;->c()Ljava/lang/String;

    .line 300
    .line 301
    .line 302
    move-result-object v11

    .line 303
    invoke-virtual {p0, v11, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 304
    .line 305
    .line 306
    move-result-object v11

    .line 307
    invoke-static {p0, p1}, Lwh2;->a(Landroid/content/Context;Lf60;)Z

    .line 308
    .line 309
    .line 310
    move-result v12

    .line 311
    const-string v13, "AESVGhpcyBpcyB0aGUga2V5IGZvciBhIHNlY3VyZSBzdG9yYWdlIEFFUyBLZXkK"

    .line 312
    .line 313
    if-eqz v12, :cond_f

    .line 314
    .line 315
    invoke-interface {v11, v13, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 316
    .line 317
    .line 318
    move-result-object v11

    .line 319
    if-nez v11, :cond_d

    .line 320
    .line 321
    goto :goto_3

    .line 322
    :cond_d
    :try_start_1
    new-instance v11, Lec1;

    .line 323
    .line 324
    invoke-direct {v11, v0, v1, v3, p1}, Lec1;-><init>(Ldk0;Ljava/lang/String;Ljava/lang/String;Lf60;)V

    .line 325
    .line 326
    .line 327
    invoke-virtual {v11, p0, v7}, Lec1;->f(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 328
    .line 329
    .line 330
    move-result-object p0

    .line 331
    invoke-static {v9, v4}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 332
    .line 333
    .line 334
    move-result-object p1

    .line 335
    invoke-virtual {p0, p1}, Lgc1;->a([B)[B

    .line 336
    .line 337
    .line 338
    const-string p0, "Stored data is readable."

    .line 339
    .line 340
    invoke-static {v6, v5, v8, v4, p0}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 341
    .line 342
    .line 343
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 344
    return-object p0

    .line 345
    :catchall_0
    move-exception p0

    .line 346
    instance-of p1, p0, Ljava/lang/VirtualMachineError;

    .line 347
    .line 348
    if-nez p1, :cond_e

    .line 349
    .line 350
    const-string p1, "UpgradeInspector"

    .line 351
    .line 352
    const-string v0, "Trial decryption of stored data failed"

    .line 353
    .line 354
    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 355
    .line 356
    .line 357
    new-instance p1, Ljava/lang/StringBuilder;

    .line 358
    .line 359
    const-string v0, "Stored data could not be decrypted: "

    .line 360
    .line 361
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 362
    .line 363
    .line 364
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object p0

    .line 368
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    .line 370
    .line 371
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 372
    .line 373
    .line 374
    move-result-object p0

    .line 375
    const-string p1, "decryptFailed"

    .line 376
    .line 377
    invoke-static {v10, p1, v8, v2, p0}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 378
    .line 379
    .line 380
    move-result-object p0

    .line 381
    return-object p0

    .line 382
    :cond_e
    check-cast p0, Ljava/lang/VirtualMachineError;

    .line 383
    .line 384
    throw p0

    .line 385
    :cond_f
    :goto_3
    invoke-virtual {p1}, Lf60;->b()Ljava/lang/String;

    .line 386
    .line 387
    .line 388
    move-result-object v0

    .line 389
    invoke-virtual {p1}, Lf60;->f()Z

    .line 390
    .line 391
    .line 392
    move-result v1

    .line 393
    if-eqz v1, :cond_10

    .line 394
    .line 395
    invoke-virtual {p1}, Lf60;->h()Lf60;

    .line 396
    .line 397
    .line 398
    move-result-object p1

    .line 399
    goto :goto_4

    .line 400
    :cond_10
    invoke-virtual {p1, v0}, Lf60;->g(Ljava/lang/String;)Lf60;

    .line 401
    .line 402
    .line 403
    move-result-object p1

    .line 404
    :goto_4
    invoke-virtual {p1}, Lf60;->c()Ljava/lang/String;

    .line 405
    .line 406
    .line 407
    move-result-object v0

    .line 408
    invoke-virtual {p0, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 409
    .line 410
    .line 411
    move-result-object v0

    .line 412
    invoke-static {p0, p1}, Lwh2;->a(Landroid/content/Context;Lf60;)Z

    .line 413
    .line 414
    .line 415
    move-result p0

    .line 416
    if-eqz p0, :cond_11

    .line 417
    .line 418
    invoke-interface {v0, v13, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 419
    .line 420
    .line 421
    move-result-object p0

    .line 422
    if-eqz p0, :cond_11

    .line 423
    .line 424
    const-string p0, "pendingNamespaceRecovery"

    .line 425
    .line 426
    const-string p1, "Key material is at the pre-namespace-switch location; the next initialize() call will relocate it automatically."

    .line 427
    .line 428
    invoke-static {v6, p0, v8, v4, p1}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 429
    .line 430
    .line 431
    move-result-object p0

    .line 432
    return-object p0

    .line 433
    :cond_11
    const-string p0, "missingKeyMaterial"

    .line 434
    .line 435
    const-string p1, "Stored data is orphaned: the key needed to decrypt it is gone."

    .line 436
    .line 437
    invoke-static {v10, p0, v8, v2, p1}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 438
    .line 439
    .line 440
    move-result-object p0

    .line 441
    return-object p0

    .line 442
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    .line 443
    .line 444
    const-string p1, "Data was encrypted with unrecognised algorithm markers "

    .line 445
    .line 446
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 447
    .line 448
    .line 449
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 450
    .line 451
    .line 452
    invoke-virtual {p0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 453
    .line 454
    .line 455
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 456
    .line 457
    .line 458
    const-string p1, "."

    .line 459
    .line 460
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 461
    .line 462
    .line 463
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 464
    .line 465
    .line 466
    move-result-object p0

    .line 467
    invoke-static {v10, v13, v8, v2, p0}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 468
    .line 469
    .line 470
    move-result-object p0

    .line 471
    return-object p0

    .line 472
    :cond_12
    :goto_5
    new-instance p0, Ljava/lang/StringBuilder;

    .line 473
    .line 474
    const-string p1, "Data was encrypted with "

    .line 475
    .line 476
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 477
    .line 478
    .line 479
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 480
    .line 481
    .line 482
    invoke-virtual {p0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 483
    .line 484
    .line 485
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 486
    .line 487
    .line 488
    const-string p1, ", removed in v11. Upgrading to v10 before v11 would have migrated it."

    .line 489
    .line 490
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 491
    .line 492
    .line 493
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 494
    .line 495
    .line 496
    move-result-object p0

    .line 497
    invoke-static {v10, v13, v8, v2, p0}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 498
    .line 499
    .line 500
    move-result-object p0

    .line 501
    return-object p0

    .line 502
    :cond_13
    :goto_6
    const-string p0, "missingAlgorithmMarkers"

    .line 503
    .line 504
    const-string p1, "Data carries no algorithm markers, so it was written by v9 or earlier. Upgrading to v10 before v11 would have migrated it."

    .line 505
    .line 506
    invoke-static {v10, p0, v8, v2, p1}, Lwh2;->c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;

    .line 507
    .line 508
    .line 509
    move-result-object p0

    .line 510
    return-object p0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;IZLjava/lang/String;)Ljava/util/HashMap;
    .locals 2

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "state"

    .line 7
    .line 8
    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    const-string p0, "reason"

    .line 12
    .line 13
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    const-string p0, "entryCount"

    .line 17
    .line 18
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    const-string p0, "willDiscardOnNextAccess"

    .line 26
    .line 27
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    const-string p0, "details"

    .line 35
    .line 36
    invoke-virtual {v0, p0, p4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    return-object v0
.end method
