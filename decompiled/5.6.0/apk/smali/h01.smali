.class public final Lh01;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lvl0;


# instance fields
.field public final synthetic V:I

.field public final W:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lh01;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Lh01;->W:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final n(Lyl0;Ljl0;)V
    .locals 10

    .line 1
    iget v0, p0, Lh01;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    const/4 v3, 0x0

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    sget-object v0, Ljl0;->ON_CREATE:Ljl0;

    .line 10
    .line 11
    if-ne p2, v0, :cond_2

    .line 12
    .line 13
    invoke-interface {p1}, Lyl0;->g()Lam0;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p1, p0}, Lam0;->b(Lxl0;)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lh01;->W:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lc41;

    .line 23
    .line 24
    iget-boolean p1, p0, Lc41;->b:Z

    .line 25
    .line 26
    if-nez p1, :cond_3

    .line 27
    .line 28
    iget-object p1, p0, Lc41;->a:Ld21;

    .line 29
    .line 30
    const-string p2, "androidx.lifecycle.internal.SavedStateHandlesProvider"

    .line 31
    .line 32
    invoke-virtual {p1, p2}, Ld21;->a(Ljava/lang/String;)Landroid/os/Bundle;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    new-instance p2, Landroid/os/Bundle;

    .line 37
    .line 38
    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 39
    .line 40
    .line 41
    iget-object v0, p0, Lc41;->c:Landroid/os/Bundle;

    .line 42
    .line 43
    if-eqz v0, :cond_0

    .line 44
    .line 45
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 46
    .line 47
    .line 48
    :cond_0
    if-eqz p1, :cond_1

    .line 49
    .line 50
    invoke-virtual {p2, p1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    .line 51
    .line 52
    .line 53
    :cond_1
    iput-object p2, p0, Lc41;->c:Landroid/os/Bundle;

    .line 54
    .line 55
    iput-boolean v2, p0, Lc41;->b:Z

    .line 56
    .line 57
    iget-object p0, p0, Lc41;->d:Lcf1;

    .line 58
    .line 59
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, Ld41;

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_2
    const-string p0, "Next event must be ON_CREATE, it was "

    .line 67
    .line 68
    invoke-static {p0, p2}, Lox0;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    :cond_3
    :goto_0
    return-void

    .line 72
    :pswitch_0
    new-instance p1, Ljava/util/HashMap;

    .line 73
    .line 74
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 75
    .line 76
    .line 77
    iget-object p0, p0, Lh01;->W:Ljava/lang/Object;

    .line 78
    .line 79
    check-cast p0, [Lva0;

    .line 80
    .line 81
    array-length p1, p0

    .line 82
    if-gtz p1, :cond_5

    .line 83
    .line 84
    array-length p1, p0

    .line 85
    if-gtz p1, :cond_4

    .line 86
    .line 87
    return-void

    .line 88
    :cond_4
    aget-object p0, p0, v1

    .line 89
    .line 90
    throw v3

    .line 91
    :cond_5
    aget-object p0, p0, v1

    .line 92
    .line 93
    throw v3

    .line 94
    :pswitch_1
    iget-object p1, p0, Lh01;->W:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast p1, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 97
    .line 98
    iget-object p2, p1, Lrn;->Z:Lzl1;

    .line 99
    .line 100
    if-nez p2, :cond_7

    .line 101
    .line 102
    invoke-virtual {p1}, Landroid/app/Activity;->getLastNonConfigurationInstance()Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object p2

    .line 106
    check-cast p2, Lnn;

    .line 107
    .line 108
    if-eqz p2, :cond_6

    .line 109
    .line 110
    iget-object p2, p2, Lnn;->a:Lzl1;

    .line 111
    .line 112
    iput-object p2, p1, Lrn;->Z:Lzl1;

    .line 113
    .line 114
    :cond_6
    iget-object p2, p1, Lrn;->Z:Lzl1;

    .line 115
    .line 116
    if-nez p2, :cond_7

    .line 117
    .line 118
    new-instance p2, Lzl1;

    .line 119
    .line 120
    invoke-direct {p2}, Lzl1;-><init>()V

    .line 121
    .line 122
    .line 123
    iput-object p2, p1, Lrn;->Z:Lzl1;

    .line 124
    .line 125
    :cond_7
    iget-object p1, p1, Lqn;->V:Lam0;

    .line 126
    .line 127
    invoke-virtual {p1, p0}, Lam0;->b(Lxl0;)V

    .line 128
    .line 129
    .line 130
    return-void

    .line 131
    :pswitch_2
    iget-object v0, p0, Lh01;->W:Ljava/lang/Object;

    .line 132
    .line 133
    check-cast v0, Lg41;

    .line 134
    .line 135
    sget-object v4, Ljl0;->ON_CREATE:Ljl0;

    .line 136
    .line 137
    if-ne p2, v4, :cond_e

    .line 138
    .line 139
    invoke-interface {p1}, Lyl0;->g()Lam0;

    .line 140
    .line 141
    .line 142
    move-result-object p1

    .line 143
    invoke-virtual {p1, p0}, Lam0;->b(Lxl0;)V

    .line 144
    .line 145
    .line 146
    invoke-interface {v0}, Lg41;->b()Ld21;

    .line 147
    .line 148
    .line 149
    move-result-object p0

    .line 150
    const-string p1, "androidx.savedstate.Restarter"

    .line 151
    .line 152
    invoke-virtual {p0, p1}, Ld21;->a(Ljava/lang/String;)Landroid/os/Bundle;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    if-nez p0, :cond_8

    .line 157
    .line 158
    goto/16 :goto_3

    .line 159
    .line 160
    :cond_8
    const-string p1, "classes_to_restore"

    .line 161
    .line 162
    invoke-virtual {p0, p1}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    if-eqz p0, :cond_c

    .line 167
    .line 168
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 169
    .line 170
    .line 171
    move-result p1

    .line 172
    move p2, v1

    .line 173
    :cond_9
    :goto_1
    if-ge p2, p1, :cond_d

    .line 174
    .line 175
    invoke-virtual {p0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 176
    .line 177
    .line 178
    move-result-object v4

    .line 179
    add-int/lit8 p2, p2, 0x1

    .line 180
    .line 181
    check-cast v4, Ljava/lang/String;

    .line 182
    .line 183
    const-string v5, "Class "

    .line 184
    .line 185
    :try_start_0
    const-class v6, Lh01;

    .line 186
    .line 187
    invoke-virtual {v6}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 188
    .line 189
    .line 190
    move-result-object v6

    .line 191
    invoke-static {v4, v1, v6}, Ljava/lang/Class;->forName(Ljava/lang/String;ZLjava/lang/ClassLoader;)Ljava/lang/Class;

    .line 192
    .line 193
    .line 194
    move-result-object v6

    .line 195
    const-class v7, Le41;

    .line 196
    .line 197
    invoke-virtual {v6, v7}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    .line 198
    .line 199
    .line 200
    move-result-object v6

    .line 201
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_2

    .line 202
    .line 203
    .line 204
    :try_start_1
    invoke-virtual {v6, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 205
    .line 206
    .line 207
    move-result-object v5
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_1

    .line 208
    invoke-virtual {v5, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 209
    .line 210
    .line 211
    :try_start_2
    invoke-virtual {v5, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v5

    .line 215
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 216
    .line 217
    .line 218
    check-cast v5, Le41;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 219
    .line 220
    instance-of v4, v0, Lam1;

    .line 221
    .line 222
    if-eqz v4, :cond_b

    .line 223
    .line 224
    move-object v4, v0

    .line 225
    check-cast v4, Lam1;

    .line 226
    .line 227
    invoke-interface {v4}, Lam1;->f()Lzl1;

    .line 228
    .line 229
    .line 230
    move-result-object v4

    .line 231
    invoke-interface {v0}, Lg41;->b()Ld21;

    .line 232
    .line 233
    .line 234
    move-result-object v5

    .line 235
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    iget-object v4, v4, Lzl1;->a:Ljava/util/LinkedHashMap;

    .line 239
    .line 240
    new-instance v6, Ljava/util/HashSet;

    .line 241
    .line 242
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 243
    .line 244
    .line 245
    move-result-object v7

    .line 246
    invoke-direct {v6, v7}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 247
    .line 248
    .line 249
    invoke-virtual {v6}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 250
    .line 251
    .line 252
    move-result-object v6

    .line 253
    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 254
    .line 255
    .line 256
    move-result v7

    .line 257
    if-eqz v7, :cond_a

    .line 258
    .line 259
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    move-result-object v7

    .line 263
    check-cast v7, Ljava/lang/String;

    .line 264
    .line 265
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 266
    .line 267
    .line 268
    invoke-virtual {v4, v7}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    .line 270
    .line 271
    move-result-object v7

    .line 272
    check-cast v7, Lxl1;

    .line 273
    .line 274
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 275
    .line 276
    .line 277
    invoke-interface {v0}, Lyl0;->g()Lam0;

    .line 278
    .line 279
    .line 280
    move-result-object v8

    .line 281
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 282
    .line 283
    .line 284
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 285
    .line 286
    .line 287
    const-string v8, "androidx.lifecycle.savedstate.vm.tag"

    .line 288
    .line 289
    iget-object v9, v7, Lxl1;->a:Ljava/util/HashMap;

    .line 290
    .line 291
    monitor-enter v9

    .line 292
    :try_start_3
    iget-object v7, v7, Lxl1;->a:Ljava/util/HashMap;

    .line 293
    .line 294
    invoke-virtual {v7, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    .line 296
    .line 297
    move-result-object v7

    .line 298
    monitor-exit v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 299
    check-cast v7, La41;

    .line 300
    .line 301
    goto :goto_2

    .line 302
    :catchall_0
    move-exception p0

    .line 303
    :try_start_4
    monitor-exit v9
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 304
    throw p0

    .line 305
    :cond_a
    new-instance v6, Ljava/util/HashSet;

    .line 306
    .line 307
    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 308
    .line 309
    .line 310
    move-result-object v4

    .line 311
    invoke-direct {v6, v4}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 312
    .line 313
    .line 314
    invoke-virtual {v6}, Ljava/util/HashSet;->isEmpty()Z

    .line 315
    .line 316
    .line 317
    move-result v4

    .line 318
    if-nez v4, :cond_9

    .line 319
    .line 320
    invoke-virtual {v5}, Ld21;->d()V

    .line 321
    .line 322
    .line 323
    goto/16 :goto_1

    .line 324
    .line 325
    :cond_b
    const-string p0, "Internal error: OnRecreation should be registered only on components that implement ViewModelStoreOwner"

    .line 326
    .line 327
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 328
    .line 329
    .line 330
    goto :goto_3

    .line 331
    :catch_0
    move-exception p0

    .line 332
    new-instance p1, Ljava/lang/RuntimeException;

    .line 333
    .line 334
    const-string p2, "Failed to instantiate "

    .line 335
    .line 336
    invoke-static {p2, v4}, Lgp;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 337
    .line 338
    .line 339
    move-result-object p2

    .line 340
    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 341
    .line 342
    .line 343
    throw p1

    .line 344
    :catch_1
    move-exception p0

    .line 345
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 346
    .line 347
    invoke-virtual {v6}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 348
    .line 349
    .line 350
    move-result-object p2

    .line 351
    new-instance v0, Ljava/lang/StringBuilder;

    .line 352
    .line 353
    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    .line 358
    .line 359
    const-string p2, " must have default constructor in order to be automatically recreated"

    .line 360
    .line 361
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 362
    .line 363
    .line 364
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object p2

    .line 368
    invoke-direct {p1, p2, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 369
    .line 370
    .line 371
    throw p1

    .line 372
    :catch_2
    move-exception p0

    .line 373
    new-instance p1, Ljava/lang/RuntimeException;

    .line 374
    .line 375
    const-string p2, " wasn\'t found"

    .line 376
    .line 377
    invoke-static {v5, v4, p2}, Lgp;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 378
    .line 379
    .line 380
    move-result-object p2

    .line 381
    invoke-direct {p1, p2, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 382
    .line 383
    .line 384
    throw p1

    .line 385
    :cond_c
    const-string p0, "Bundle with restored state for the component \"androidx.savedstate.Restarter\" must contain list of strings by the key \"classes_to_restore\""

    .line 386
    .line 387
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 388
    .line 389
    .line 390
    :cond_d
    :goto_3
    return-void

    .line 391
    :cond_e
    new-instance p0, Ljava/lang/AssertionError;

    .line 392
    .line 393
    const-string p1, "Next event must be ON_CREATE"

    .line 394
    .line 395
    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 396
    .line 397
    .line 398
    throw p0

    .line 399
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
