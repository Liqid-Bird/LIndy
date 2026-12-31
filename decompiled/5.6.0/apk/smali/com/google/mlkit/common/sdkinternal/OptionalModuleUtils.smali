.class public Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final BARCODE:Ljava/lang/String; = "barcode"

.field public static final BARCODE_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.vision.barcode"

.field public static final CUSTOM_ICA:Ljava/lang/String; = "custom_ica"

.field public static final CUSTOM_ICA_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.vision.custom.ica"

.field public static final DEPRECATED_DYNAMITE_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.vision.dynamite"

.field public static final DOCSCAN_CROP_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_docscan_crop"

.field public static final DOCSCAN_DETECT_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_docscan_detect"

.field public static final DOCSCAN_ENHANCE_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_docscan_enhance"

.field public static final DOCSCAN_SHADOW_REMOVAL_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_docscan_shadow"

.field public static final DOCSCAN_STAIN_REMOVAL_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_docscan_stain"

.field public static final EMPTY_FEATURES:[Ly10;

.field public static final FACE:Ljava/lang/String; = "face"

.field public static final FACE_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.vision.face"

.field public static final FEATURE_BARCODE:Ly10;

.field public static final FEATURE_CUSTOM_ICA:Ly10;

.field public static final FEATURE_DOCSCAN_CROP:Ly10;

.field public static final FEATURE_DOCSCAN_DETECT:Ly10;

.field public static final FEATURE_DOCSCAN_ENHANCE:Ly10;

.field public static final FEATURE_DOCSCAN_SHADOW_REMOVAL:Ly10;

.field public static final FEATURE_DOCSCAN_STAIN_REMOVAL:Ly10;

.field public static final FEATURE_DOCSCAN_UI:Ly10;

.field public static final FEATURE_FACE:Ly10;

.field public static final FEATURE_ICA:Ly10;

.field public static final FEATURE_IMAGE_CAPTION:Ly10;

.field public static final FEATURE_IMAGE_QUALITY_AESTHETIC:Ly10;

.field public static final FEATURE_IMAGE_QUALITY_TECHNICAL:Ly10;

.field public static final FEATURE_LANGID:Ly10;

.field public static final FEATURE_MLKIT_BARCODE_UI:Ly10;

.field public static final FEATURE_NLCLASSIFIER:Ly10;

.field public static final FEATURE_OCR:Ly10;

.field public static final FEATURE_OCR_CHINESE:Ly10;

.field public static final FEATURE_OCR_COMMON:Ly10;

.field public static final FEATURE_OCR_DEVANAGARI:Ly10;

.field public static final FEATURE_OCR_JAPANESE:Ly10;

.field public static final FEATURE_OCR_KOREAN:Ly10;

.field public static final FEATURE_SMART_REPLY:Ly10;

.field public static final FEATURE_SUBJECT_SEGMENTATION:Ly10;

.field public static final FEATURE_TFLITE_DYNAMITE:Ly10;

.field public static final ICA:Ljava/lang/String; = "ica"

.field public static final ICA_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.vision.ica"

.field public static final IMAGE_CAPTION_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_image_caption"

.field public static final IMAGE_QUALITY_AESTHETIC_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_quality_aesthetic"

.field public static final IMAGE_QUALITY_TECHNICAL_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_quality_technical"

.field public static final LANGID:Ljava/lang/String; = "langid"

.field public static final LANGID_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit.langid"

.field public static final MLKIT_BARCODE_UI:Ljava/lang/String; = "barcode_ui"

.field public static final NLCLASSIFIER:Ljava/lang/String; = "nlclassifier"

.field public static final NLCLASSIFIER_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit.nlclassifier"

.field public static final OCR:Ljava/lang/String; = "ocr"

.field public static final OCR_CHINESE_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_ocr_chinese"

.field public static final OCR_COMMON_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_ocr_common"

.field public static final OCR_DEVANAGARI_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_ocr_devanagari"

.field public static final OCR_JAPANESE_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_ocr_japanese"

.field public static final OCR_KOREAN_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_ocr_korean"

.field public static final OCR_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.vision.ocr"

.field public static final SMART_REPLY:Ljava/lang/String; = "smart_reply"

.field public static final SMART_REPLY_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_smartreply"

.field public static final SUBJECT_SEGMENTATION_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.mlkit_subject_segmentation"

.field public static final TFLITE_DYNAMITE:Ljava/lang/String; = "tflite_dynamite"

.field public static final TFLITE_DYNAMITE_MODULE_ID:Ljava/lang/String; = "com.google.android.gms.tflite_dynamite"

.field private static final zza:Lms1;

.field private static final zzb:Lms1;


# direct methods
.method static constructor <clinit>()V
    .locals 15

    .line 1
    const/4 v0, 0x0

    .line 2
    new-array v0, v0, [Ly10;

    .line 3
    .line 4
    sput-object v0, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->EMPTY_FEATURES:[Ly10;

    .line 5
    .line 6
    new-instance v0, Ly10;

    .line 7
    .line 8
    const-string v1, "vision.barcode"

    .line 9
    .line 10
    const-wide/16 v2, 0x1

    .line 11
    .line 12
    invoke-direct {v0, v1, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_BARCODE:Ly10;

    .line 16
    .line 17
    new-instance v1, Ly10;

    .line 18
    .line 19
    const-string v4, "vision.custom.ica"

    .line 20
    .line 21
    invoke-direct {v1, v4, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 22
    .line 23
    .line 24
    sput-object v1, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_CUSTOM_ICA:Ly10;

    .line 25
    .line 26
    new-instance v4, Ly10;

    .line 27
    .line 28
    const-string v5, "vision.face"

    .line 29
    .line 30
    invoke-direct {v4, v5, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 31
    .line 32
    .line 33
    sput-object v4, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_FACE:Ly10;

    .line 34
    .line 35
    new-instance v5, Ly10;

    .line 36
    .line 37
    const-string v6, "vision.ica"

    .line 38
    .line 39
    invoke-direct {v5, v6, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 40
    .line 41
    .line 42
    sput-object v5, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_ICA:Ly10;

    .line 43
    .line 44
    new-instance v6, Ly10;

    .line 45
    .line 46
    const-string v7, "vision.ocr"

    .line 47
    .line 48
    invoke-direct {v6, v7, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 49
    .line 50
    .line 51
    sput-object v6, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_OCR:Ly10;

    .line 52
    .line 53
    new-instance v7, Ly10;

    .line 54
    .line 55
    const-string v8, "mlkit.ocr.chinese"

    .line 56
    .line 57
    invoke-direct {v7, v8, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 58
    .line 59
    .line 60
    sput-object v7, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_OCR_CHINESE:Ly10;

    .line 61
    .line 62
    new-instance v7, Ly10;

    .line 63
    .line 64
    const-string v8, "mlkit.ocr.common"

    .line 65
    .line 66
    invoke-direct {v7, v8, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 67
    .line 68
    .line 69
    sput-object v7, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_OCR_COMMON:Ly10;

    .line 70
    .line 71
    new-instance v7, Ly10;

    .line 72
    .line 73
    const-string v8, "mlkit.ocr.devanagari"

    .line 74
    .line 75
    invoke-direct {v7, v8, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 76
    .line 77
    .line 78
    sput-object v7, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_OCR_DEVANAGARI:Ly10;

    .line 79
    .line 80
    new-instance v7, Ly10;

    .line 81
    .line 82
    const-string v8, "mlkit.ocr.japanese"

    .line 83
    .line 84
    invoke-direct {v7, v8, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 85
    .line 86
    .line 87
    sput-object v7, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_OCR_JAPANESE:Ly10;

    .line 88
    .line 89
    new-instance v7, Ly10;

    .line 90
    .line 91
    const-string v8, "mlkit.ocr.korean"

    .line 92
    .line 93
    invoke-direct {v7, v8, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 94
    .line 95
    .line 96
    sput-object v7, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_OCR_KOREAN:Ly10;

    .line 97
    .line 98
    new-instance v7, Ly10;

    .line 99
    .line 100
    const-string v8, "mlkit.langid"

    .line 101
    .line 102
    invoke-direct {v7, v8, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 103
    .line 104
    .line 105
    sput-object v7, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_LANGID:Ly10;

    .line 106
    .line 107
    new-instance v8, Ly10;

    .line 108
    .line 109
    const-string v9, "mlkit.nlclassifier"

    .line 110
    .line 111
    invoke-direct {v8, v9, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 112
    .line 113
    .line 114
    sput-object v8, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_NLCLASSIFIER:Ly10;

    .line 115
    .line 116
    new-instance v9, Ly10;

    .line 117
    .line 118
    const-string v10, "tflite_dynamite"

    .line 119
    .line 120
    invoke-direct {v9, v10, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 121
    .line 122
    .line 123
    sput-object v9, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_TFLITE_DYNAMITE:Ly10;

    .line 124
    .line 125
    new-instance v11, Ly10;

    .line 126
    .line 127
    const-string v12, "mlkit.barcode.ui"

    .line 128
    .line 129
    invoke-direct {v11, v12, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 130
    .line 131
    .line 132
    sput-object v11, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_MLKIT_BARCODE_UI:Ly10;

    .line 133
    .line 134
    new-instance v12, Ly10;

    .line 135
    .line 136
    const-string v13, "mlkit.smartreply"

    .line 137
    .line 138
    invoke-direct {v12, v13, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 139
    .line 140
    .line 141
    sput-object v12, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_SMART_REPLY:Ly10;

    .line 142
    .line 143
    new-instance v13, Ly10;

    .line 144
    .line 145
    const-string v14, "mlkit.image.caption"

    .line 146
    .line 147
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 148
    .line 149
    .line 150
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_IMAGE_CAPTION:Ly10;

    .line 151
    .line 152
    new-instance v13, Ly10;

    .line 153
    .line 154
    const-string v14, "mlkit.docscan.detect"

    .line 155
    .line 156
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 157
    .line 158
    .line 159
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_DOCSCAN_DETECT:Ly10;

    .line 160
    .line 161
    new-instance v13, Ly10;

    .line 162
    .line 163
    const-string v14, "mlkit.docscan.crop"

    .line 164
    .line 165
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 166
    .line 167
    .line 168
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_DOCSCAN_CROP:Ly10;

    .line 169
    .line 170
    new-instance v13, Ly10;

    .line 171
    .line 172
    const-string v14, "mlkit.docscan.enhance"

    .line 173
    .line 174
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 175
    .line 176
    .line 177
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_DOCSCAN_ENHANCE:Ly10;

    .line 178
    .line 179
    new-instance v13, Ly10;

    .line 180
    .line 181
    const-string v14, "mlkit.docscan.ui"

    .line 182
    .line 183
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 184
    .line 185
    .line 186
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_DOCSCAN_UI:Ly10;

    .line 187
    .line 188
    new-instance v13, Ly10;

    .line 189
    .line 190
    const-string v14, "mlkit.docscan.stain"

    .line 191
    .line 192
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 193
    .line 194
    .line 195
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_DOCSCAN_STAIN_REMOVAL:Ly10;

    .line 196
    .line 197
    new-instance v13, Ly10;

    .line 198
    .line 199
    const-string v14, "mlkit.docscan.shadow"

    .line 200
    .line 201
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 202
    .line 203
    .line 204
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_DOCSCAN_SHADOW_REMOVAL:Ly10;

    .line 205
    .line 206
    new-instance v13, Ly10;

    .line 207
    .line 208
    const-string v14, "mlkit.quality.aesthetic"

    .line 209
    .line 210
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 211
    .line 212
    .line 213
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_IMAGE_QUALITY_AESTHETIC:Ly10;

    .line 214
    .line 215
    new-instance v13, Ly10;

    .line 216
    .line 217
    const-string v14, "mlkit.quality.technical"

    .line 218
    .line 219
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 220
    .line 221
    .line 222
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_IMAGE_QUALITY_TECHNICAL:Ly10;

    .line 223
    .line 224
    new-instance v13, Ly10;

    .line 225
    .line 226
    const-string v14, "mlkit.segmentation.subject"

    .line 227
    .line 228
    invoke-direct {v13, v14, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 229
    .line 230
    .line 231
    sput-object v13, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->FEATURE_SUBJECT_SEGMENTATION:Ly10;

    .line 232
    .line 233
    new-instance v2, Lat;

    .line 234
    .line 235
    const/4 v3, 0x7

    .line 236
    invoke-direct {v2, v3}, Lat;-><init>(I)V

    .line 237
    .line 238
    .line 239
    const-string v13, "barcode"

    .line 240
    .line 241
    invoke-virtual {v2, v13, v0}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 242
    .line 243
    .line 244
    const-string v13, "custom_ica"

    .line 245
    .line 246
    invoke-virtual {v2, v13, v1}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 247
    .line 248
    .line 249
    const-string v13, "face"

    .line 250
    .line 251
    invoke-virtual {v2, v13, v4}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 252
    .line 253
    .line 254
    const-string v13, "ica"

    .line 255
    .line 256
    invoke-virtual {v2, v13, v5}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 257
    .line 258
    .line 259
    const-string v13, "ocr"

    .line 260
    .line 261
    invoke-virtual {v2, v13, v6}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 262
    .line 263
    .line 264
    const-string v13, "langid"

    .line 265
    .line 266
    invoke-virtual {v2, v13, v7}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 267
    .line 268
    .line 269
    const-string v13, "nlclassifier"

    .line 270
    .line 271
    invoke-virtual {v2, v13, v8}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 272
    .line 273
    .line 274
    invoke-virtual {v2, v10, v9}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 275
    .line 276
    .line 277
    const-string v10, "barcode_ui"

    .line 278
    .line 279
    invoke-virtual {v2, v10, v11}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 280
    .line 281
    .line 282
    const-string v10, "smart_reply"

    .line 283
    .line 284
    invoke-virtual {v2, v10, v12}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 285
    .line 286
    .line 287
    iget-object v10, v2, Lat;->Y:Ljava/lang/Object;

    .line 288
    .line 289
    check-cast v10, Lhs1;

    .line 290
    .line 291
    if-nez v10, :cond_3

    .line 292
    .line 293
    iget v10, v2, Lat;->W:I

    .line 294
    .line 295
    iget-object v11, v2, Lat;->X:Ljava/lang/Object;

    .line 296
    .line 297
    check-cast v11, [Ljava/lang/Object;

    .line 298
    .line 299
    invoke-static {v10, v11, v2}, Lat1;->a(I[Ljava/lang/Object;Lat;)Lat1;

    .line 300
    .line 301
    .line 302
    move-result-object v10

    .line 303
    iget-object v2, v2, Lat;->Y:Ljava/lang/Object;

    .line 304
    .line 305
    check-cast v2, Lhs1;

    .line 306
    .line 307
    if-nez v2, :cond_2

    .line 308
    .line 309
    sput-object v10, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->zza:Lms1;

    .line 310
    .line 311
    new-instance v2, Lat;

    .line 312
    .line 313
    invoke-direct {v2, v3}, Lat;-><init>(I)V

    .line 314
    .line 315
    .line 316
    const-string v3, "com.google.android.gms.vision.barcode"

    .line 317
    .line 318
    invoke-virtual {v2, v3, v0}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 319
    .line 320
    .line 321
    const-string v0, "com.google.android.gms.vision.custom.ica"

    .line 322
    .line 323
    invoke-virtual {v2, v0, v1}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 324
    .line 325
    .line 326
    const-string v0, "com.google.android.gms.vision.face"

    .line 327
    .line 328
    invoke-virtual {v2, v0, v4}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 329
    .line 330
    .line 331
    const-string v0, "com.google.android.gms.vision.ica"

    .line 332
    .line 333
    invoke-virtual {v2, v0, v5}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 334
    .line 335
    .line 336
    const-string v0, "com.google.android.gms.vision.ocr"

    .line 337
    .line 338
    invoke-virtual {v2, v0, v6}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 339
    .line 340
    .line 341
    const-string v0, "com.google.android.gms.mlkit.langid"

    .line 342
    .line 343
    invoke-virtual {v2, v0, v7}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 344
    .line 345
    .line 346
    const-string v0, "com.google.android.gms.mlkit.nlclassifier"

    .line 347
    .line 348
    invoke-virtual {v2, v0, v8}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 349
    .line 350
    .line 351
    const-string v0, "com.google.android.gms.tflite_dynamite"

    .line 352
    .line 353
    invoke-virtual {v2, v0, v9}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 354
    .line 355
    .line 356
    const-string v0, "com.google.android.gms.mlkit_smartreply"

    .line 357
    .line 358
    invoke-virtual {v2, v0, v12}, Lat;->c(Ljava/lang/String;Ly10;)V

    .line 359
    .line 360
    .line 361
    iget-object v0, v2, Lat;->Y:Ljava/lang/Object;

    .line 362
    .line 363
    check-cast v0, Lhs1;

    .line 364
    .line 365
    if-nez v0, :cond_1

    .line 366
    .line 367
    iget v0, v2, Lat;->W:I

    .line 368
    .line 369
    iget-object v1, v2, Lat;->X:Ljava/lang/Object;

    .line 370
    .line 371
    check-cast v1, [Ljava/lang/Object;

    .line 372
    .line 373
    invoke-static {v0, v1, v2}, Lat1;->a(I[Ljava/lang/Object;Lat;)Lat1;

    .line 374
    .line 375
    .line 376
    move-result-object v0

    .line 377
    iget-object v1, v2, Lat;->Y:Ljava/lang/Object;

    .line 378
    .line 379
    check-cast v1, Lhs1;

    .line 380
    .line 381
    if-nez v1, :cond_0

    .line 382
    .line 383
    sput-object v0, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->zzb:Lms1;

    .line 384
    .line 385
    return-void

    .line 386
    :cond_0
    invoke-virtual {v1}, Lhs1;->a()Ljava/lang/IllegalArgumentException;

    .line 387
    .line 388
    .line 389
    move-result-object v0

    .line 390
    throw v0

    .line 391
    :cond_1
    invoke-virtual {v0}, Lhs1;->a()Ljava/lang/IllegalArgumentException;

    .line 392
    .line 393
    .line 394
    move-result-object v0

    .line 395
    throw v0

    .line 396
    :cond_2
    invoke-virtual {v2}, Lhs1;->a()Ljava/lang/IllegalArgumentException;

    .line 397
    .line 398
    .line 399
    move-result-object v0

    .line 400
    throw v0

    .line 401
    :cond_3
    invoke-virtual {v10}, Lhs1;->a()Ljava/lang/IllegalArgumentException;

    .line 402
    .line 403
    .line 404
    move-result-object v0

    .line 405
    throw v0
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static areAllRequiredModulesAvailable(Landroid/content/Context;Ljava/util/List;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 60
    sget-object v0, Lic0;->b:Lic0;

    .line 61
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    invoke-static {p0}, Lnc0;->a(Landroid/content/Context;)I

    move-result v0

    const v1, 0xd33d260

    if-lt v0, v1, :cond_0

    .line 63
    sget-object v0, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->zzb:Lms1;

    .line 64
    invoke-static {v0, p1}, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->zza(Ljava/util/Map;Ljava/util/List;)[Ly10;

    move-result-object p1

    .line 65
    invoke-static {p0, p1}, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->areAllRequiredModulesAvailable(Landroid/content/Context;[Ly10;)Z

    move-result p0

    return p0

    .line 66
    :cond_0
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 67
    sget-object v1, Lmy;->b:Lo00;

    invoke-static {p0, v1, v0}, Lmy;->c(Landroid/content/Context;Lly;Ljava/lang/String;)Lmy;
    :try_end_0
    .catch Liy; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method public static areAllRequiredModulesAvailable(Landroid/content/Context;[Ly10;)Z
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    new-instance v1, Lvh0;

    .line 3
    .line 4
    sget-object v2, Lvh0;->n:Lao;

    .line 5
    .line 6
    sget-object v3, Lq3;->a:Lp3;

    .line 7
    .line 8
    sget-object v4, Lfc0;->c:Lfc0;

    .line 9
    .line 10
    invoke-direct {v1, p0, v2, v3, v4}, Lgc0;-><init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V

    .line 11
    .line 12
    .line 13
    new-instance p0, Lcom/google/mlkit/common/sdkinternal/zzq;

    .line 14
    .line 15
    invoke-direct {p0, p1}, Lcom/google/mlkit/common/sdkinternal/zzq;-><init>([Ly10;)V

    .line 16
    .line 17
    .line 18
    const/4 p1, 0x1

    .line 19
    new-array p1, p1, [Lfu0;

    .line 20
    .line 21
    aput-object p0, p1, v0

    .line 22
    .line 23
    invoke-virtual {v1, p1}, Lvh0;->c([Lfu0;)Lso2;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    new-instance p1, Lcom/google/mlkit/common/sdkinternal/zzr;

    .line 28
    .line 29
    invoke-direct {p1}, Lcom/google/mlkit/common/sdkinternal/zzr;-><init>()V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    sget-object v1, Lnf1;->a:Lni0;

    .line 36
    .line 37
    invoke-virtual {p0, v1, p1}, Lso2;->c(Ljava/util/concurrent/Executor;Lzt0;)Lso2;

    .line 38
    .line 39
    .line 40
    invoke-static {p0}, Lkh2;->a(Lso2;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    check-cast p0, Lpr0;

    .line 45
    .line 46
    iget-boolean p0, p0, Lpr0;->V:Z
    :try_end_0
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    .line 48
    return p0

    .line 49
    :catch_0
    move-exception p0

    .line 50
    goto :goto_0

    .line 51
    :catch_1
    move-exception p0

    .line 52
    :goto_0
    const-string p1, "OptionalModuleUtils"

    .line 53
    .line 54
    const-string v1, "Failed to complete the task of features availability check"

    .line 55
    .line 56
    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 57
    .line 58
    .line 59
    return v0
.end method

.method public static requestDownload(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 101
    sget-object v0, Lcs1;->Z:Lwr1;

    .line 102
    filled-new-array {p1}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lpj2;->a([Ljava/lang/Object;I)V

    .line 103
    invoke-static {p1, v0}, Lcs1;->j([Ljava/lang/Object;I)Lts1;

    move-result-object p1

    .line 104
    invoke-static {p0, p1}, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->requestDownload(Landroid/content/Context;Ljava/util/List;)V

    return-void
.end method

.method public static requestDownload(Landroid/content/Context;Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 105
    sget-object v0, Lic0;->b:Lic0;

    .line 106
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 107
    invoke-static {p0}, Lnc0;->a(Landroid/content/Context;)I

    move-result v0

    const v1, 0xd33d260

    if-lt v0, v1, :cond_0

    .line 108
    sget-object v0, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->zza:Lms1;

    .line 109
    invoke-static {v0, p1}, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->zza(Ljava/util/Map;Ljava/util/List;)[Ly10;

    move-result-object p1

    .line 110
    invoke-static {p0, p1}, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->requestDownload(Landroid/content/Context;[Ly10;)V

    return-void

    :cond_0
    new-instance v0, Landroid/content/Intent;

    .line 111
    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.google.android.gms"

    const-string v2, "com.google.android.gms.vision.DependencyBroadcastReceiverProxy"

    .line 112
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.google.android.gms.vision.DEPENDENCY"

    .line 113
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, ","

    .line 114
    invoke-static {v1, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.google.android.gms.vision.DEPENDENCIES"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    iget-object p1, p1, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const-string v1, "requester_app_package"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 116
    invoke-virtual {p0, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public static requestDownload(Landroid/content/Context;[Ly10;)V
    .locals 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lcom/google/mlkit/common/sdkinternal/zzo;

    .line 7
    .line 8
    invoke-direct {v1, p1}, Lcom/google/mlkit/common/sdkinternal/zzo;-><init>([Ly10;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    const/4 v1, 0x1

    .line 19
    xor-int/2addr p1, v1

    .line 20
    const-string v2, "APIs must not be empty."

    .line 21
    .line 22
    invoke-static {v2, p1}, Lkg2;->a(Ljava/lang/String;Z)V

    .line 23
    .line 24
    .line 25
    new-instance p1, Lvh0;

    .line 26
    .line 27
    sget-object v2, Lvh0;->n:Lao;

    .line 28
    .line 29
    sget-object v3, Lq3;->a:Lp3;

    .line 30
    .line 31
    sget-object v4, Lfc0;->c:Lfc0;

    .line 32
    .line 33
    invoke-direct {p1, p0, v2, v3, v4}, Lgc0;-><init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V

    .line 34
    .line 35
    .line 36
    invoke-static {v0, v1}, Lw3;->b(Ljava/util/List;Z)Lw3;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    iget-object v0, p0, Lw3;->V:Ljava/util/List;

    .line 41
    .line 42
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    const/4 v2, 0x0

    .line 47
    if-eqz v0, :cond_0

    .line 48
    .line 49
    new-instance p0, Lrr0;

    .line 50
    .line 51
    invoke-direct {p0, v2, v2}, Lrr0;-><init>(IZ)V

    .line 52
    .line 53
    .line 54
    invoke-static {p0}, Lkh2;->c(Ljava/lang/Object;)Lso2;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    goto :goto_0

    .line 59
    :cond_0
    invoke-static {}, Lek0;->b()Lek0;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    sget-object v3, Lmu1;->a:Ly10;

    .line 64
    .line 65
    filled-new-array {v3}, [Ly10;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    iput-object v3, v0, Lek0;->d:Ljava/lang/Object;

    .line 70
    .line 71
    iput-boolean v1, v0, Lek0;->a:Z

    .line 72
    .line 73
    const/16 v1, 0x6aa8

    .line 74
    .line 75
    iput v1, v0, Lek0;->b:I

    .line 76
    .line 77
    new-instance v1, Lte1;

    .line 78
    .line 79
    invoke-direct {v1, p1, p0}, Lte1;-><init>(Lvh0;Lw3;)V

    .line 80
    .line 81
    .line 82
    iput-object v1, v0, Lek0;->c:Ljava/lang/Object;

    .line 83
    .line 84
    invoke-virtual {v0}, Lek0;->a()Lek0;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-virtual {p1, v2, p0}, Lgc0;->b(ILek0;)Lso2;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    :goto_0
    new-instance p1, Lcom/google/mlkit/common/sdkinternal/zzp;

    .line 93
    .line 94
    invoke-direct {p1}, Lcom/google/mlkit/common/sdkinternal/zzp;-><init>()V

    .line 95
    .line 96
    .line 97
    invoke-virtual {p0, p1}, Lso2;->h(Lzt0;)Lso2;

    .line 98
    .line 99
    .line 100
    return-void
.end method

.method private static zza(Ljava/util/Map;Ljava/util/List;)[Ly10;
    .locals 3

    .line 1
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-array v0, v0, [Ly10;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-ge v1, v2, :cond_0

    .line 13
    .line 14
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    check-cast v2, Ly10;

    .line 23
    .line 24
    invoke-static {v2}, Lkg2;->f(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    aput-object v2, v0, v1

    .line 28
    .line 29
    add-int/lit8 v1, v1, 0x1

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    return-object v0
.end method
