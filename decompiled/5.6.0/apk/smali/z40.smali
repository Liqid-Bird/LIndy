.class public abstract Lz40;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Ly40;

.field public static final b:Ly40;

.field public static final c:Ly40;

.field public static final d:Ly40;

.field public static final e:Ly40;

.field public static final f:Ly40;

.field public static final g:Ly40;

.field public static final h:Ly40;

.field public static final i:Ly40;

.field public static final j:Ly40;

.field public static final k:Ljava/util/List;

.field public static final l:Ljava/util/List;

.field public static final m:Lyx;

.field public static final n:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .locals 42

    .line 1
    new-instance v5, Ly40;

    .line 2
    .line 3
    const-string v0, "--aot-shared-library-name="

    .line 4
    .line 5
    const-string v1, "AOTSharedLibraryName"

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    invoke-direct {v5, v0, v1, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 9
    .line 10
    .line 11
    sput-object v5, Lz40;->a:Ly40;

    .line 12
    .line 13
    new-instance v1, Ly40;

    .line 14
    .line 15
    const-string v3, "aot-shared-library-name"

    .line 16
    .line 17
    const-string v4, "io.flutter.embedding.engine.loader.FlutterLoader."

    .line 18
    .line 19
    const/4 v6, 0x1

    .line 20
    invoke-direct {v1, v0, v3, v4, v6}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 21
    .line 22
    .line 23
    sput-object v1, Lz40;->b:Ly40;

    .line 24
    .line 25
    new-instance v0, Ly40;

    .line 26
    .line 27
    const-string v3, "FlutterAssetsDir"

    .line 28
    .line 29
    const-string v7, "--flutter-assets-dir="

    .line 30
    .line 31
    invoke-direct {v0, v7, v3, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 32
    .line 33
    .line 34
    sput-object v0, Lz40;->c:Ly40;

    .line 35
    .line 36
    new-instance v3, Ly40;

    .line 37
    .line 38
    const-string v8, "flutter-assets-dir"

    .line 39
    .line 40
    invoke-direct {v3, v7, v8, v4, v6}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 41
    .line 42
    .line 43
    sput-object v3, Lz40;->d:Ly40;

    .line 44
    .line 45
    new-instance v4, Ly40;

    .line 46
    .line 47
    const-string v6, "--old-gen-heap-size="

    .line 48
    .line 49
    const-string v7, "OldGenHeapSize"

    .line 50
    .line 51
    invoke-direct {v4, v6, v7, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 52
    .line 53
    .line 54
    sput-object v4, Lz40;->e:Ly40;

    .line 55
    .line 56
    new-instance v7, Ly40;

    .line 57
    .line 58
    const-string v6, "--enable-impeller="

    .line 59
    .line 60
    const-string v8, "EnableImpeller"

    .line 61
    .line 62
    invoke-direct {v7, v6, v8, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 63
    .line 64
    .line 65
    new-instance v8, Ly40;

    .line 66
    .line 67
    const-string v6, "--impeller-backend="

    .line 68
    .line 69
    const-string v9, "ImpellerBackend"

    .line 70
    .line 71
    invoke-direct {v8, v6, v9, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 72
    .line 73
    .line 74
    new-instance v14, Ly40;

    .line 75
    .line 76
    const-string v6, "--enable-dart-profiling"

    .line 77
    .line 78
    const-string v9, "EnableDartProfiling"

    .line 79
    .line 80
    invoke-direct {v14, v6, v9, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 81
    .line 82
    .line 83
    new-instance v15, Ly40;

    .line 84
    .line 85
    const-string v6, "--profile-startup"

    .line 86
    .line 87
    const-string v9, "ProfileStartup"

    .line 88
    .line 89
    invoke-direct {v15, v6, v9, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 90
    .line 91
    .line 92
    new-instance v6, Ly40;

    .line 93
    .line 94
    const-string v9, "--trace-startup"

    .line 95
    .line 96
    const-string v10, "TraceStartup"

    .line 97
    .line 98
    invoke-direct {v6, v9, v10, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 99
    .line 100
    .line 101
    new-instance v9, Ly40;

    .line 102
    .line 103
    const-string v10, "--merged-platform-ui-thread="

    .line 104
    .line 105
    const-string v11, "MergedPlatformUIThread"

    .line 106
    .line 107
    invoke-direct {v9, v10, v11, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 108
    .line 109
    .line 110
    new-instance v10, Ly40;

    .line 111
    .line 112
    const-string v11, "--vm-snapshot-data="

    .line 113
    .line 114
    const-string v12, "VmSnapshotData"

    .line 115
    .line 116
    invoke-direct {v10, v11, v12, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 117
    .line 118
    .line 119
    sput-object v10, Lz40;->f:Ly40;

    .line 120
    .line 121
    new-instance v11, Ly40;

    .line 122
    .line 123
    const-string v12, "--isolate-snapshot-data="

    .line 124
    .line 125
    const-string v13, "IsolateSnapshotData"

    .line 126
    .line 127
    invoke-direct {v11, v12, v13, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 128
    .line 129
    .line 130
    sput-object v11, Lz40;->g:Ly40;

    .line 131
    .line 132
    new-instance v12, Ly40;

    .line 133
    .line 134
    const-string v13, "--enable-hcpp-and-surface-control"

    .line 135
    .line 136
    move-object/from16 v16, v0

    .line 137
    .line 138
    const-string v0, "EnableHcpp"

    .line 139
    .line 140
    invoke-direct {v12, v13, v0, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 141
    .line 142
    .line 143
    new-instance v0, Ly40;

    .line 144
    .line 145
    const-string v13, "--enable-flutter-gpu"

    .line 146
    .line 147
    move-object/from16 v26, v1

    .line 148
    .line 149
    const-string v1, "EnableFlutterGPU"

    .line 150
    .line 151
    invoke-direct {v0, v13, v1, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 152
    .line 153
    .line 154
    new-instance v1, Ly40;

    .line 155
    .line 156
    const-string v13, "--impeller-lazy-shader-mode"

    .line 157
    .line 158
    move-object/from16 v36, v0

    .line 159
    .line 160
    const-string v0, "ImpellerLazyShaderInitialization"

    .line 161
    .line 162
    invoke-direct {v1, v13, v0, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 163
    .line 164
    .line 165
    new-instance v0, Ly40;

    .line 166
    .line 167
    const-string v13, "--test-flag"

    .line 168
    .line 169
    move-object/from16 v37, v1

    .line 170
    .line 171
    const-string v1, "TestFlag"

    .line 172
    .line 173
    invoke-direct {v0, v13, v1, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 174
    .line 175
    .line 176
    sput-object v0, Lz40;->h:Ly40;

    .line 177
    .line 178
    new-instance v1, Ly40;

    .line 179
    .line 180
    const-string v2, "--enable-opengl-gpu-tracing"

    .line 181
    .line 182
    const-string v13, "EnableOpenGLGPUTracing"

    .line 183
    .line 184
    invoke-direct {v1, v2, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 185
    .line 186
    .line 187
    new-instance v2, Ly40;

    .line 188
    .line 189
    const-string v13, "--enable-vulkan-gpu-tracing"

    .line 190
    .line 191
    move-object/from16 v35, v0

    .line 192
    .line 193
    const-string v0, "EnableVulkanGPUTracing"

    .line 194
    .line 195
    invoke-direct {v2, v13, v0}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    move-object/from16 v28, v4

    .line 199
    .line 200
    new-instance v4, Ly40;

    .line 201
    .line 202
    const-string v0, "--skia-deterministic-rendering"

    .line 203
    .line 204
    const-string v13, "SkiaDeterministicRendering"

    .line 205
    .line 206
    invoke-direct {v4, v0, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    move-object/from16 v27, v3

    .line 210
    .line 211
    new-instance v3, Ly40;

    .line 212
    .line 213
    const-string v0, "--enable-software-rendering"

    .line 214
    .line 215
    const-string v13, "EnableSoftwareRendering"

    .line 216
    .line 217
    invoke-direct {v3, v0, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 218
    .line 219
    .line 220
    sput-object v3, Lz40;->i:Ly40;

    .line 221
    .line 222
    move-object/from16 v39, v2

    .line 223
    .line 224
    new-instance v2, Ly40;

    .line 225
    .line 226
    const-string v0, "--use-test-fonts"

    .line 227
    .line 228
    const-string v13, "UseTestFonts"

    .line 229
    .line 230
    invoke-direct {v2, v0, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    move-object/from16 v38, v1

    .line 234
    .line 235
    new-instance v1, Ly40;

    .line 236
    .line 237
    const-string v0, "--vm-service-port="

    .line 238
    .line 239
    const-string v13, "VMServicePort"

    .line 240
    .line 241
    invoke-direct {v1, v0, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    move-object/from16 v24, v9

    .line 245
    .line 246
    new-instance v9, Ly40;

    .line 247
    .line 248
    const-string v0, "--enable-vulkan-validation"

    .line 249
    .line 250
    const-string v13, "EnableVulkanValidation"

    .line 251
    .line 252
    invoke-direct {v9, v0, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    new-instance v0, Ly40;

    .line 256
    .line 257
    const-string v13, "--leak-vm="

    .line 258
    .line 259
    move-object/from16 v17, v1

    .line 260
    .line 261
    const-string v1, "LeakVM"

    .line 262
    .line 263
    invoke-direct {v0, v13, v1}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 264
    .line 265
    .line 266
    sput-object v0, Lz40;->j:Ly40;

    .line 267
    .line 268
    move-object/from16 v29, v10

    .line 269
    .line 270
    new-instance v10, Ly40;

    .line 271
    .line 272
    const-string v1, "--start-paused"

    .line 273
    .line 274
    const-string v13, "StartPaused"

    .line 275
    .line 276
    invoke-direct {v10, v1, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    .line 278
    .line 279
    move-object/from16 v30, v11

    .line 280
    .line 281
    new-instance v11, Ly40;

    .line 282
    .line 283
    const-string v1, "--disable-service-auth-codes"

    .line 284
    .line 285
    const-string v13, "DisableServiceAuthCodes"

    .line 286
    .line 287
    invoke-direct {v11, v1, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    .line 289
    .line 290
    move-object/from16 v40, v12

    .line 291
    .line 292
    new-instance v12, Ly40;

    .line 293
    .line 294
    const-string v1, "--disable-service-origin-check"

    .line 295
    .line 296
    const-string v13, "DisableServiceOriginCheck"

    .line 297
    .line 298
    invoke-direct {v12, v1, v13}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 299
    .line 300
    .line 301
    new-instance v13, Ly40;

    .line 302
    .line 303
    const-string v1, "--endless-trace-buffer"

    .line 304
    .line 305
    move-object/from16 v34, v0

    .line 306
    .line 307
    const-string v0, "EndlessTraceBuffer"

    .line 308
    .line 309
    invoke-direct {v13, v1, v0}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    .line 311
    .line 312
    new-instance v0, Ly40;

    .line 313
    .line 314
    const-string v1, "--trace-skia"

    .line 315
    .line 316
    move-object/from16 v18, v2

    .line 317
    .line 318
    const-string v2, "TraceSkia"

    .line 319
    .line 320
    invoke-direct {v0, v1, v2}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    .line 322
    .line 323
    new-instance v1, Ly40;

    .line 324
    .line 325
    const-string v2, "--trace-skia-allowlist="

    .line 326
    .line 327
    move-object/from16 v19, v0

    .line 328
    .line 329
    const-string v0, "TraceSkiaAllowList"

    .line 330
    .line 331
    invoke-direct {v1, v2, v0}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    .line 333
    .line 334
    new-instance v0, Ly40;

    .line 335
    .line 336
    const-string v2, "--trace-systrace"

    .line 337
    .line 338
    move-object/from16 v20, v1

    .line 339
    .line 340
    const-string v1, "TraceSystrace"

    .line 341
    .line 342
    invoke-direct {v0, v2, v1}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 343
    .line 344
    .line 345
    new-instance v1, Ly40;

    .line 346
    .line 347
    const-string v2, "--trace-to-file="

    .line 348
    .line 349
    move-object/from16 v21, v0

    .line 350
    .line 351
    const-string v0, "TraceToFile"

    .line 352
    .line 353
    invoke-direct {v1, v2, v0}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    .line 355
    .line 356
    new-instance v0, Ly40;

    .line 357
    .line 358
    const-string v2, "--profile-microtasks"

    .line 359
    .line 360
    move-object/from16 v22, v1

    .line 361
    .line 362
    const-string v1, "ProfileMicrotasks"

    .line 363
    .line 364
    invoke-direct {v0, v2, v1}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 365
    .line 366
    .line 367
    new-instance v1, Ly40;

    .line 368
    .line 369
    const-string v2, "--dump-skp-on-shader-compilation"

    .line 370
    .line 371
    move-object/from16 v23, v0

    .line 372
    .line 373
    const-string v0, "DumpSkpOnShaderCompilation"

    .line 374
    .line 375
    invoke-direct {v1, v2, v0}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    .line 377
    .line 378
    new-instance v0, Ly40;

    .line 379
    .line 380
    const-string v2, "--cache-sksl"

    .line 381
    .line 382
    move-object/from16 v25, v1

    .line 383
    .line 384
    const-string v1, "CacheSksl"

    .line 385
    .line 386
    invoke-direct {v0, v2, v1}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 387
    .line 388
    .line 389
    new-instance v1, Ly40;

    .line 390
    .line 391
    const-string v2, "--purge-persistent-cache"

    .line 392
    .line 393
    move-object/from16 v31, v0

    .line 394
    .line 395
    const-string v0, "PurgePersistentCache"

    .line 396
    .line 397
    invoke-direct {v1, v2, v0}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    .line 399
    .line 400
    new-instance v0, Ly40;

    .line 401
    .line 402
    const-string v2, "--verbose-logging"

    .line 403
    .line 404
    move-object/from16 v32, v1

    .line 405
    .line 406
    const-string v1, "VerboseLogging"

    .line 407
    .line 408
    invoke-direct {v0, v2, v1}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 409
    .line 410
    .line 411
    new-instance v1, Ly40;

    .line 412
    .line 413
    const-string v2, "--dart-flags="

    .line 414
    .line 415
    move-object/from16 v33, v0

    .line 416
    .line 417
    const-string v0, "DartFlags"

    .line 418
    .line 419
    invoke-direct {v1, v2, v0}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    .line 421
    .line 422
    new-instance v0, Ly40;

    .line 423
    .line 424
    const-string v2, "--no-enable-merged-platform-ui-thread"

    .line 425
    .line 426
    move-object/from16 v41, v1

    .line 427
    .line 428
    const-string v1, "DisableMergedPlatformUIThread"

    .line 429
    .line 430
    invoke-direct {v0, v2, v1}, Ly40;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 431
    .line 432
    .line 433
    move-object/from16 v1, v33

    .line 434
    .line 435
    move-object/from16 v33, v6

    .line 436
    .line 437
    move-object/from16 v6, v16

    .line 438
    .line 439
    move-object/from16 v16, v19

    .line 440
    .line 441
    move-object/from16 v19, v22

    .line 442
    .line 443
    move-object/from16 v22, v1

    .line 444
    .line 445
    move-object/from16 v1, v17

    .line 446
    .line 447
    move-object/from16 v2, v18

    .line 448
    .line 449
    move-object/from16 v17, v20

    .line 450
    .line 451
    move-object/from16 v18, v21

    .line 452
    .line 453
    move-object/from16 v20, v23

    .line 454
    .line 455
    move-object/from16 v21, v25

    .line 456
    .line 457
    move-object/from16 v23, v41

    .line 458
    .line 459
    move-object/from16 v25, v0

    .line 460
    .line 461
    filled-new-array/range {v1 .. v40}, [Ly40;

    .line 462
    .line 463
    .line 464
    move-result-object v0

    .line 465
    move-object/from16 v1, v26

    .line 466
    .line 467
    move-object/from16 v2, v27

    .line 468
    .line 469
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 470
    .line 471
    .line 472
    move-result-object v0

    .line 473
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 474
    .line 475
    .line 476
    move-result-object v0

    .line 477
    sput-object v0, Lz40;->k:Ljava/util/List;

    .line 478
    .line 479
    filled-new-array/range {v25 .. v25}, [Ly40;

    .line 480
    .line 481
    .line 482
    move-result-object v3

    .line 483
    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 484
    .line 485
    .line 486
    move-result-object v3

    .line 487
    invoke-static {v3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 488
    .line 489
    .line 490
    move-result-object v3

    .line 491
    sput-object v3, Lz40;->l:Ljava/util/List;

    .line 492
    .line 493
    new-instance v3, Lyx;

    .line 494
    .line 495
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 496
    .line 497
    .line 498
    invoke-virtual {v3, v1, v5}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 499
    .line 500
    .line 501
    invoke-virtual {v3, v2, v6}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 502
    .line 503
    .line 504
    sput-object v3, Lz40;->m:Lyx;

    .line 505
    .line 506
    new-instance v1, Ljava/util/HashMap;

    .line 507
    .line 508
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 509
    .line 510
    .line 511
    move-result v2

    .line 512
    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    .line 513
    .line 514
    .line 515
    new-instance v2, Ljava/util/HashMap;

    .line 516
    .line 517
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 518
    .line 519
    .line 520
    move-result v3

    .line 521
    invoke-direct {v2, v3}, Ljava/util/HashMap;-><init>(I)V

    .line 522
    .line 523
    .line 524
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 525
    .line 526
    .line 527
    move-result-object v0

    .line 528
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 529
    .line 530
    .line 531
    move-result v3

    .line 532
    if-eqz v3, :cond_0

    .line 533
    .line 534
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 535
    .line 536
    .line 537
    move-result-object v3

    .line 538
    check-cast v3, Ly40;

    .line 539
    .line 540
    iget-object v4, v3, Ly40;->a:Ljava/lang/String;

    .line 541
    .line 542
    invoke-virtual {v1, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    .line 544
    .line 545
    iget-object v4, v3, Ly40;->b:Ljava/lang/String;

    .line 546
    .line 547
    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 548
    .line 549
    .line 550
    goto :goto_0

    .line 551
    :cond_0
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 552
    .line 553
    .line 554
    move-result-object v0

    .line 555
    sput-object v0, Lz40;->n:Ljava/util/Map;

    .line 556
    .line 557
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 558
    .line 559
    .line 560
    return-void
.end method

.method public static a(Ljava/lang/String;)Ly40;
    .locals 2

    .line 1
    const/16 v0, 0x3d

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, -0x1

    .line 8
    if-ne v0, v1, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    add-int/lit8 v0, v0, 0x1

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    :goto_0
    sget-object v0, Lz40;->n:Ljava/util/Map;

    .line 19
    .line 20
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    check-cast p0, Ly40;

    .line 25
    .line 26
    sget-object v0, Lz40;->m:Lyx;

    .line 27
    .line 28
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    check-cast v0, Ly40;

    .line 33
    .line 34
    if-eqz v0, :cond_1

    .line 35
    .line 36
    return-object v0

    .line 37
    :cond_1
    return-object p0
.end method
