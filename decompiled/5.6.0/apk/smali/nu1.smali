.class public abstract Lnu1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Ly10;

.field public static final b:Ly10;

.field public static final c:Ly10;

.field public static final d:Ly10;

.field public static final e:Ly10;

.field public static final f:[Ly10;


# direct methods
.method static constructor <clinit>()V
    .locals 31

    .line 1
    new-instance v0, Ly10;

    .line 2
    .line 3
    const/4 v5, 0x1

    .line 4
    const/4 v2, -0x1

    .line 5
    const-string v1, "auth_api_credentials_begin_sign_in"

    .line 6
    .line 7
    const-wide/16 v3, 0x9

    .line 8
    .line 9
    invoke-direct/range {v0 .. v5}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 10
    .line 11
    .line 12
    new-instance v1, Ly10;

    .line 13
    .line 14
    const/4 v6, 0x1

    .line 15
    const/4 v3, -0x1

    .line 16
    const-string v2, "auth_api_credentials_sign_out"

    .line 17
    .line 18
    const-wide/16 v4, 0x2

    .line 19
    .line 20
    invoke-direct/range {v1 .. v6}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 21
    .line 22
    .line 23
    sput-object v1, Lnu1;->a:Ly10;

    .line 24
    .line 25
    new-instance v2, Ly10;

    .line 26
    .line 27
    const/4 v7, 0x1

    .line 28
    const/4 v4, -0x1

    .line 29
    const-string v3, "auth_api_credentials_authorize"

    .line 30
    .line 31
    const-wide/16 v5, 0x1

    .line 32
    .line 33
    invoke-direct/range {v2 .. v7}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 34
    .line 35
    .line 36
    sput-object v2, Lnu1;->b:Ly10;

    .line 37
    .line 38
    new-instance v3, Ly10;

    .line 39
    .line 40
    const/4 v8, 0x1

    .line 41
    const/4 v5, -0x1

    .line 42
    const-string v4, "auth_api_credentials_revoke_access"

    .line 43
    .line 44
    const-wide/16 v6, 0x1

    .line 45
    .line 46
    invoke-direct/range {v3 .. v8}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 47
    .line 48
    .line 49
    sput-object v3, Lnu1;->c:Ly10;

    .line 50
    .line 51
    new-instance v4, Ly10;

    .line 52
    .line 53
    const/4 v9, 0x1

    .line 54
    const/4 v6, -0x1

    .line 55
    const-string v5, "auth_api_credentials_clear_token"

    .line 56
    .line 57
    const-wide/16 v7, 0x1

    .line 58
    .line 59
    invoke-direct/range {v4 .. v9}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 60
    .line 61
    .line 62
    sput-object v4, Lnu1;->d:Ly10;

    .line 63
    .line 64
    new-instance v5, Ly10;

    .line 65
    .line 66
    const/4 v10, 0x1

    .line 67
    const/4 v7, -0x1

    .line 68
    const-string v6, "auth_api_credentials_save_password"

    .line 69
    .line 70
    const-wide/16 v8, 0x4

    .line 71
    .line 72
    invoke-direct/range {v5 .. v10}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 73
    .line 74
    .line 75
    new-instance v6, Ly10;

    .line 76
    .line 77
    const/4 v11, 0x1

    .line 78
    const/4 v8, -0x1

    .line 79
    const-string v7, "auth_api_credentials_get_sign_in_intent"

    .line 80
    .line 81
    const-wide/16 v9, 0x6

    .line 82
    .line 83
    invoke-direct/range {v6 .. v11}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 84
    .line 85
    .line 86
    sput-object v6, Lnu1;->e:Ly10;

    .line 87
    .line 88
    new-instance v7, Ly10;

    .line 89
    .line 90
    const/4 v12, 0x1

    .line 91
    const/4 v9, -0x1

    .line 92
    const-string v8, "auth_api_credentials_save_account_linking_token"

    .line 93
    .line 94
    const-wide/16 v10, 0x3

    .line 95
    .line 96
    invoke-direct/range {v7 .. v12}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 97
    .line 98
    .line 99
    new-instance v8, Ly10;

    .line 100
    .line 101
    const/4 v13, 0x1

    .line 102
    const/4 v10, -0x1

    .line 103
    const-string v9, "auth_api_credentials_get_phone_number_hint_intent"

    .line 104
    .line 105
    const-wide/16 v11, 0x3

    .line 106
    .line 107
    invoke-direct/range {v8 .. v13}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 108
    .line 109
    .line 110
    new-instance v9, Ly10;

    .line 111
    .line 112
    const/4 v14, 0x1

    .line 113
    const/4 v11, -0x1

    .line 114
    const-string v10, "auth_api_credentials_verify_with_google"

    .line 115
    .line 116
    const-wide/16 v12, 0x1

    .line 117
    .line 118
    invoke-direct/range {v9 .. v14}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 119
    .line 120
    .line 121
    new-instance v10, Ly10;

    .line 122
    .line 123
    const/4 v15, 0x1

    .line 124
    const/4 v12, -0x1

    .line 125
    const-string v11, "auth_api_credentials_credential_provider"

    .line 126
    .line 127
    const-wide/16 v13, 0x1

    .line 128
    .line 129
    invoke-direct/range {v10 .. v15}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 130
    .line 131
    .line 132
    new-instance v11, Ly10;

    .line 133
    .line 134
    const/16 v16, 0x1

    .line 135
    .line 136
    const/4 v13, -0x1

    .line 137
    const-string v12, "auth_api_credentials_save_webauthn_credential_specifics"

    .line 138
    .line 139
    const-wide/16 v14, 0x1

    .line 140
    .line 141
    invoke-direct/range {v11 .. v16}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 142
    .line 143
    .line 144
    new-instance v12, Ly10;

    .line 145
    .line 146
    const/16 v17, 0x1

    .line 147
    .line 148
    const/4 v14, -0x1

    .line 149
    const-string v13, "auth_api_credentials_delete_webauthn_credential_specifics"

    .line 150
    .line 151
    const-wide/16 v15, 0x1

    .line 152
    .line 153
    invoke-direct/range {v12 .. v17}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 154
    .line 155
    .line 156
    new-instance v13, Ly10;

    .line 157
    .line 158
    const/16 v18, 0x1

    .line 159
    .line 160
    const/4 v15, -0x1

    .line 161
    const-string v14, "auth_api_credentials_delete_webauthn_credential_specifics_with_deletion_origin"

    .line 162
    .line 163
    const-wide/16 v16, 0x1

    .line 164
    .line 165
    invoke-direct/range {v13 .. v18}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 166
    .line 167
    .line 168
    new-instance v14, Ly10;

    .line 169
    .line 170
    const/16 v19, 0x1

    .line 171
    .line 172
    const/16 v16, -0x1

    .line 173
    .line 174
    const-string v15, "auth_api_credentials_list_webauthn_credential_specifics"

    .line 175
    .line 176
    const-wide/16 v17, 0x1

    .line 177
    .line 178
    invoke-direct/range {v14 .. v19}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 179
    .line 180
    .line 181
    new-instance v16, Ly10;

    .line 182
    .line 183
    const/16 v20, 0x1

    .line 184
    .line 185
    const/16 v17, -0x1

    .line 186
    .line 187
    move-object/from16 v15, v16

    .line 188
    .line 189
    const-string v16, "auth_api_credentials_get_google_passkey_for_export"

    .line 190
    .line 191
    const-wide/16 v18, 0x2

    .line 192
    .line 193
    invoke-direct/range {v15 .. v20}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 194
    .line 195
    .line 196
    new-instance v16, Ly10;

    .line 197
    .line 198
    const/16 v21, 0x1

    .line 199
    .line 200
    const/16 v18, -0x1

    .line 201
    .line 202
    const-string v17, "auth_api_credentials_get_authentication_intent"

    .line 203
    .line 204
    const-wide/16 v19, 0x1

    .line 205
    .line 206
    invoke-direct/range {v16 .. v21}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 207
    .line 208
    .line 209
    new-instance v17, Ly10;

    .line 210
    .line 211
    const/16 v22, 0x1

    .line 212
    .line 213
    const/16 v19, -0x1

    .line 214
    .line 215
    const-string v18, "auth_api_credentials_get_registration_intent"

    .line 216
    .line 217
    const-wide/16 v20, 0x1

    .line 218
    .line 219
    invoke-direct/range {v17 .. v22}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 220
    .line 221
    .line 222
    new-instance v18, Ly10;

    .line 223
    .line 224
    const/16 v23, 0x1

    .line 225
    .line 226
    const/16 v20, -0x1

    .line 227
    .line 228
    const-string v19, "auth_api_credentials_check_key_availability"

    .line 229
    .line 230
    const-wide/16 v21, 0x1

    .line 231
    .line 232
    invoke-direct/range {v18 .. v23}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 233
    .line 234
    .line 235
    new-instance v19, Ly10;

    .line 236
    .line 237
    const/16 v24, 0x1

    .line 238
    .line 239
    const/16 v21, -0x1

    .line 240
    .line 241
    const-string v20, "auth_api_credentials_has_discoverable_key"

    .line 242
    .line 243
    const-wide/16 v22, 0x1

    .line 244
    .line 245
    invoke-direct/range {v19 .. v24}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 246
    .line 247
    .line 248
    new-instance v20, Ly10;

    .line 249
    .line 250
    const/16 v25, 0x1

    .line 251
    .line 252
    const/16 v22, -0x1

    .line 253
    .line 254
    const-string v21, "auth_api_credentials_validate_calling_browser"

    .line 255
    .line 256
    const-wide/16 v23, 0x1

    .line 257
    .line 258
    invoke-direct/range {v20 .. v25}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 259
    .line 260
    .line 261
    new-instance v21, Ly10;

    .line 262
    .line 263
    const/16 v26, 0x1

    .line 264
    .line 265
    const/16 v23, -0x1

    .line 266
    .line 267
    const-string v22, "auth_api_credentials_validate_rp_id_and_calling_package"

    .line 268
    .line 269
    const-wide/16 v24, 0x1

    .line 270
    .line 271
    invoke-direct/range {v21 .. v26}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 272
    .line 273
    .line 274
    new-instance v22, Ly10;

    .line 275
    .line 276
    const/16 v27, 0x1

    .line 277
    .line 278
    const/16 v24, -0x1

    .line 279
    .line 280
    const-string v23, "auth_api_credentials_get_credential_list_for_browser"

    .line 281
    .line 282
    const-wide/16 v25, 0x1

    .line 283
    .line 284
    invoke-direct/range {v22 .. v27}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 285
    .line 286
    .line 287
    new-instance v23, Ly10;

    .line 288
    .line 289
    const/16 v28, 0x1

    .line 290
    .line 291
    const/16 v25, -0x1

    .line 292
    .line 293
    const-string v24, "auth_api_credentials_share_passwords_with_ai_agent"

    .line 294
    .line 295
    const-wide/16 v26, 0x1

    .line 296
    .line 297
    invoke-direct/range {v23 .. v28}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 298
    .line 299
    .line 300
    new-instance v24, Ly10;

    .line 301
    .line 302
    const/16 v29, 0x1

    .line 303
    .line 304
    const/16 v26, -0x1

    .line 305
    .line 306
    const-string v25, "auth_api_credentials_update_webauthn_credential_specifics"

    .line 307
    .line 308
    const-wide/16 v27, 0x1

    .line 309
    .line 310
    invoke-direct/range {v24 .. v29}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 311
    .line 312
    .line 313
    new-instance v25, Ly10;

    .line 314
    .line 315
    const/16 v30, 0x1

    .line 316
    .line 317
    const/16 v27, -0x1

    .line 318
    .line 319
    const-string v26, "auth_api_credentials_request_agent_password_sharing_intent"

    .line 320
    .line 321
    const-wide/16 v28, 0x1

    .line 322
    .line 323
    invoke-direct/range {v25 .. v30}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 324
    .line 325
    .line 326
    move-object/from16 v26, v25

    .line 327
    .line 328
    move-object/from16 v25, v24

    .line 329
    .line 330
    move-object/from16 v24, v23

    .line 331
    .line 332
    move-object/from16 v23, v22

    .line 333
    .line 334
    move-object/from16 v22, v21

    .line 335
    .line 336
    move-object/from16 v21, v20

    .line 337
    .line 338
    move-object/from16 v20, v19

    .line 339
    .line 340
    move-object/from16 v19, v18

    .line 341
    .line 342
    move-object/from16 v18, v17

    .line 343
    .line 344
    move-object/from16 v17, v16

    .line 345
    .line 346
    move-object/from16 v16, v15

    .line 347
    .line 348
    move-object v15, v14

    .line 349
    move-object v14, v13

    .line 350
    move-object v13, v12

    .line 351
    move-object v12, v11

    .line 352
    move-object v11, v10

    .line 353
    move-object v10, v9

    .line 354
    move-object v9, v8

    .line 355
    move-object v8, v7

    .line 356
    move-object v7, v6

    .line 357
    move-object v6, v5

    .line 358
    move-object v5, v4

    .line 359
    move-object v4, v3

    .line 360
    move-object v3, v2

    .line 361
    move-object v2, v1

    .line 362
    move-object v1, v0

    .line 363
    filled-new-array/range {v1 .. v26}, [Ly10;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    sput-object v0, Lnu1;->f:[Ly10;

    .line 368
    .line 369
    return-void
.end method
