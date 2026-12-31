.class public final Lut1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lut1;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static a(Lac0;Landroid/os/Parcel;I)V
    .locals 4

    .line 1
    const/16 v0, 0x4f45

    .line 2
    .line 3
    invoke-static {v0, p1}, Lxg2;->k(ILandroid/os/Parcel;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget v1, p0, Lac0;->V:I

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    const/4 v3, 0x4

    .line 11
    invoke-static {p1, v2, v3}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 15
    .line 16
    .line 17
    iget v1, p0, Lac0;->W:I

    .line 18
    .line 19
    const/4 v2, 0x2

    .line 20
    invoke-static {p1, v2, v3}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 24
    .line 25
    .line 26
    iget v1, p0, Lac0;->X:I

    .line 27
    .line 28
    const/4 v2, 0x3

    .line 29
    invoke-static {p1, v2, v3}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 33
    .line 34
    .line 35
    iget-object v1, p0, Lac0;->Y:Ljava/lang/String;

    .line 36
    .line 37
    invoke-static {p1, v3, v1}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 38
    .line 39
    .line 40
    iget-object v1, p0, Lac0;->Z:Landroid/os/IBinder;

    .line 41
    .line 42
    if-nez v1, :cond_0

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_0
    const/4 v2, 0x5

    .line 46
    invoke-static {v2, p1}, Lxg2;->k(ILandroid/os/Parcel;)I

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 51
    .line 52
    .line 53
    invoke-static {v2, p1}, Lxg2;->l(ILandroid/os/Parcel;)V

    .line 54
    .line 55
    .line 56
    :goto_0
    const/4 v1, 0x6

    .line 57
    iget-object v2, p0, Lac0;->a0:[Lcom/google/android/gms/common/api/Scope;

    .line 58
    .line 59
    invoke-static {p1, v1, v2, p2}, Lxg2;->h(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    .line 60
    .line 61
    .line 62
    const/4 v1, 0x7

    .line 63
    iget-object v2, p0, Lac0;->b0:Landroid/os/Bundle;

    .line 64
    .line 65
    invoke-static {p1, v1, v2}, Lxg2;->a(Landroid/os/Parcel;ILandroid/os/Bundle;)V

    .line 66
    .line 67
    .line 68
    const/16 v1, 0x8

    .line 69
    .line 70
    iget-object v2, p0, Lac0;->c0:Landroid/accounts/Account;

    .line 71
    .line 72
    invoke-static {p1, v1, v2, p2}, Lxg2;->d(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 73
    .line 74
    .line 75
    const/16 v1, 0xa

    .line 76
    .line 77
    iget-object v2, p0, Lac0;->d0:[Ly10;

    .line 78
    .line 79
    invoke-static {p1, v1, v2, p2}, Lxg2;->h(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    .line 80
    .line 81
    .line 82
    const/16 v1, 0xb

    .line 83
    .line 84
    iget-object v2, p0, Lac0;->e0:[Ly10;

    .line 85
    .line 86
    invoke-static {p1, v1, v2, p2}, Lxg2;->h(Landroid/os/Parcel;I[Landroid/os/Parcelable;I)V

    .line 87
    .line 88
    .line 89
    iget-boolean p2, p0, Lac0;->f0:Z

    .line 90
    .line 91
    const/16 v1, 0xc

    .line 92
    .line 93
    invoke-static {p1, v1, v3}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 97
    .line 98
    .line 99
    iget p2, p0, Lac0;->g0:I

    .line 100
    .line 101
    const/16 v1, 0xd

    .line 102
    .line 103
    invoke-static {p1, v1, v3}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    .line 108
    .line 109
    iget-boolean p2, p0, Lac0;->h0:Z

    .line 110
    .line 111
    const/16 v1, 0xe

    .line 112
    .line 113
    invoke-static {p1, v1, v3}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 117
    .line 118
    .line 119
    const/16 p2, 0xf

    .line 120
    .line 121
    iget-object p0, p0, Lac0;->i0:Ljava/lang/String;

    .line 122
    .line 123
    invoke-static {p1, p2, p0}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-static {v0, p1}, Lxg2;->l(ILandroid/os/Parcel;)V

    .line 127
    .line 128
    .line 129
    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget v0, v0, Lut1;->a:I

    .line 6
    .line 7
    const/4 v2, 0x5

    .line 8
    const/4 v3, 0x4

    .line 9
    const/4 v4, 0x3

    .line 10
    const/4 v5, 0x0

    .line 11
    const/4 v6, 0x2

    .line 12
    const/4 v7, 0x1

    .line 13
    const/4 v8, 0x0

    .line 14
    packed-switch v0, :pswitch_data_0

    .line 15
    .line 16
    .line 17
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-ge v2, v0, :cond_1

    .line 26
    .line 27
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    int-to-char v3, v2

    .line 32
    if-eq v3, v6, :cond_0

    .line 33
    .line 34
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v8

    .line 42
    goto :goto_0

    .line 43
    :cond_1
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 44
    .line 45
    .line 46
    new-instance v0, Lh20;

    .line 47
    .line 48
    invoke-direct {v0, v8}, Lh20;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-object v0

    .line 52
    :pswitch_0
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    :try_start_0
    invoke-static {v0}, Lxz;->b(I)Lxz;

    .line 57
    .line 58
    .line 59
    move-result-object v0
    :try_end_0
    .catch Lwz; {:try_start_0 .. :try_end_0} :catch_0

    .line 60
    return-object v0

    .line 61
    :catch_0
    move-exception v0

    .line 62
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 63
    .line 64
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/Throwable;)V

    .line 65
    .line 66
    .line 67
    throw v1

    .line 68
    :pswitch_1
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 69
    .line 70
    .line 71
    move-result v0

    .line 72
    :goto_1
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    if-ge v2, v0, :cond_3

    .line 77
    .line 78
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    int-to-char v3, v2

    .line 83
    if-eq v3, v7, :cond_2

    .line 84
    .line 85
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 86
    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_2
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 90
    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_3
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 94
    .line 95
    .line 96
    new-instance v0, Lpo2;

    .line 97
    .line 98
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 99
    .line 100
    .line 101
    return-object v0

    .line 102
    :pswitch_2
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    :goto_2
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 107
    .line 108
    .line 109
    move-result v2

    .line 110
    if-ge v2, v0, :cond_5

    .line 111
    .line 112
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    int-to-char v3, v2

    .line 117
    if-eq v3, v7, :cond_4

    .line 118
    .line 119
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 120
    .line 121
    .line 122
    goto :goto_2

    .line 123
    :cond_4
    sget-object v3, Lkm2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 124
    .line 125
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 126
    .line 127
    .line 128
    move-result-object v8

    .line 129
    goto :goto_2

    .line 130
    :cond_5
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 131
    .line 132
    .line 133
    new-instance v0, Lfo2;

    .line 134
    .line 135
    invoke-direct {v0, v8}, Lfo2;-><init>(Ljava/util/ArrayList;)V

    .line 136
    .line 137
    .line 138
    return-object v0

    .line 139
    :pswitch_3
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 140
    .line 141
    .line 142
    move-result v0

    .line 143
    const-wide/16 v9, 0x0

    .line 144
    .line 145
    move-object v14, v8

    .line 146
    move-object v15, v14

    .line 147
    move-object/from16 v16, v15

    .line 148
    .line 149
    move-wide v12, v9

    .line 150
    :goto_3
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 151
    .line 152
    .line 153
    move-result v2

    .line 154
    if-ge v2, v0, :cond_a

    .line 155
    .line 156
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 157
    .line 158
    .line 159
    move-result v2

    .line 160
    int-to-char v5, v2

    .line 161
    if-eq v5, v7, :cond_9

    .line 162
    .line 163
    if-eq v5, v6, :cond_8

    .line 164
    .line 165
    if-eq v5, v4, :cond_7

    .line 166
    .line 167
    if-eq v5, v3, :cond_6

    .line 168
    .line 169
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 170
    .line 171
    .line 172
    goto :goto_3

    .line 173
    :cond_6
    invoke-static {v2, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 174
    .line 175
    .line 176
    move-result-object v2

    .line 177
    move-object/from16 v16, v2

    .line 178
    .line 179
    goto :goto_3

    .line 180
    :cond_7
    invoke-static {v2, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 181
    .line 182
    .line 183
    move-result-object v2

    .line 184
    move-object v15, v2

    .line 185
    goto :goto_3

    .line 186
    :cond_8
    invoke-static {v2, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 187
    .line 188
    .line 189
    move-result-object v2

    .line 190
    move-object v14, v2

    .line 191
    goto :goto_3

    .line 192
    :cond_9
    invoke-static {v2, v1}, Lwg2;->m(ILandroid/os/Parcel;)J

    .line 193
    .line 194
    .line 195
    move-result-wide v8

    .line 196
    move-wide v12, v8

    .line 197
    goto :goto_3

    .line 198
    :cond_a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 199
    .line 200
    .line 201
    new-instance v11, Lkm2;

    .line 202
    .line 203
    invoke-direct/range {v11 .. v16}, Lkm2;-><init>(J[B[B[B)V

    .line 204
    .line 205
    .line 206
    return-object v11

    .line 207
    :pswitch_4
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 208
    .line 209
    .line 210
    move-result v0

    .line 211
    :try_start_1
    invoke-static {v0}, Lta;->a(I)Lta;

    .line 212
    .line 213
    .line 214
    move-result-object v8
    :try_end_1
    .catch Lsa; {:try_start_1 .. :try_end_1} :catch_1

    .line 215
    goto :goto_4

    .line 216
    :catch_1
    move-exception v0

    .line 217
    invoke-static {v0}, Lox0;->h(Ljava/lang/Throwable;)V

    .line 218
    .line 219
    .line 220
    :goto_4
    return-object v8

    .line 221
    :pswitch_5
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 222
    .line 223
    .line 224
    move-result v0

    .line 225
    move-object v9, v8

    .line 226
    move-object v10, v9

    .line 227
    move-object v11, v10

    .line 228
    move-object v12, v11

    .line 229
    :goto_5
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 230
    .line 231
    .line 232
    move-result v13

    .line 233
    if-ge v13, v0, :cond_11

    .line 234
    .line 235
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 236
    .line 237
    .line 238
    move-result v13

    .line 239
    int-to-char v14, v13

    .line 240
    if-eq v14, v6, :cond_10

    .line 241
    .line 242
    if-eq v14, v4, :cond_d

    .line 243
    .line 244
    if-eq v14, v3, :cond_c

    .line 245
    .line 246
    if-eq v14, v2, :cond_b

    .line 247
    .line 248
    invoke-static {v13, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 249
    .line 250
    .line 251
    goto :goto_5

    .line 252
    :cond_b
    invoke-static {v13, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v12

    .line 256
    goto :goto_5

    .line 257
    :cond_c
    invoke-static {v13, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v11

    .line 261
    goto :goto_5

    .line 262
    :cond_d
    invoke-static {v13, v1}, Lwg2;->n(ILandroid/os/Parcel;)I

    .line 263
    .line 264
    .line 265
    move-result v10

    .line 266
    if-nez v10, :cond_e

    .line 267
    .line 268
    move-object v10, v8

    .line 269
    goto :goto_5

    .line 270
    :cond_e
    invoke-static {v1, v10, v3}, Lwg2;->r(Landroid/os/Parcel;II)V

    .line 271
    .line 272
    .line 273
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 274
    .line 275
    .line 276
    move-result v10

    .line 277
    if-eqz v10, :cond_f

    .line 278
    .line 279
    move v10, v7

    .line 280
    goto :goto_6

    .line 281
    :cond_f
    move v10, v5

    .line 282
    :goto_6
    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 283
    .line 284
    .line 285
    move-result-object v10

    .line 286
    goto :goto_5

    .line 287
    :cond_10
    invoke-static {v13, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v9

    .line 291
    goto :goto_5

    .line 292
    :cond_11
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 293
    .line 294
    .line 295
    new-instance v0, Lh6;

    .line 296
    .line 297
    invoke-direct {v0, v9, v10, v11, v12}, Lh6;-><init>(Ljava/lang/String;Ljava/lang/Boolean;Ljava/lang/String;Ljava/lang/String;)V

    .line 298
    .line 299
    .line 300
    return-object v0

    .line 301
    :pswitch_6
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 302
    .line 303
    .line 304
    move-result v0

    .line 305
    new-instance v2, Landroid/os/Bundle;

    .line 306
    .line 307
    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 308
    .line 309
    .line 310
    sget-object v3, Lac0;->j0:[Lcom/google/android/gms/common/api/Scope;

    .line 311
    .line 312
    sget-object v4, Lac0;->k0:[Ly10;

    .line 313
    .line 314
    move-object/from16 v16, v2

    .line 315
    .line 316
    move-object v15, v3

    .line 317
    move-object/from16 v18, v4

    .line 318
    .line 319
    move-object/from16 v19, v18

    .line 320
    .line 321
    move v10, v5

    .line 322
    move v11, v10

    .line 323
    move v12, v11

    .line 324
    move/from16 v20, v12

    .line 325
    .line 326
    move/from16 v21, v20

    .line 327
    .line 328
    move/from16 v22, v21

    .line 329
    .line 330
    move-object v13, v8

    .line 331
    move-object v14, v13

    .line 332
    move-object/from16 v17, v14

    .line 333
    .line 334
    move-object/from16 v23, v17

    .line 335
    .line 336
    :goto_7
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 337
    .line 338
    .line 339
    move-result v2

    .line 340
    if-ge v2, v0, :cond_13

    .line 341
    .line 342
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 343
    .line 344
    .line 345
    move-result v2

    .line 346
    int-to-char v3, v2

    .line 347
    packed-switch v3, :pswitch_data_1

    .line 348
    .line 349
    .line 350
    :pswitch_7
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 351
    .line 352
    .line 353
    goto :goto_7

    .line 354
    :pswitch_8
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 355
    .line 356
    .line 357
    move-result-object v23

    .line 358
    goto :goto_7

    .line 359
    :pswitch_9
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 360
    .line 361
    .line 362
    move-result v22

    .line 363
    goto :goto_7

    .line 364
    :pswitch_a
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 365
    .line 366
    .line 367
    move-result v21

    .line 368
    goto :goto_7

    .line 369
    :pswitch_b
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 370
    .line 371
    .line 372
    move-result v20

    .line 373
    goto :goto_7

    .line 374
    :pswitch_c
    sget-object v3, Ly10;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 375
    .line 376
    invoke-static {v1, v2, v3}, Lwg2;->g(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 377
    .line 378
    .line 379
    move-result-object v2

    .line 380
    move-object/from16 v19, v2

    .line 381
    .line 382
    check-cast v19, [Ly10;

    .line 383
    .line 384
    goto :goto_7

    .line 385
    :pswitch_d
    sget-object v3, Ly10;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 386
    .line 387
    invoke-static {v1, v2, v3}, Lwg2;->g(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 388
    .line 389
    .line 390
    move-result-object v2

    .line 391
    move-object/from16 v18, v2

    .line 392
    .line 393
    check-cast v18, [Ly10;

    .line 394
    .line 395
    goto :goto_7

    .line 396
    :pswitch_e
    sget-object v3, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 397
    .line 398
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 399
    .line 400
    .line 401
    move-result-object v2

    .line 402
    move-object/from16 v17, v2

    .line 403
    .line 404
    check-cast v17, Landroid/accounts/Account;

    .line 405
    .line 406
    goto :goto_7

    .line 407
    :pswitch_f
    invoke-static {v2, v1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 408
    .line 409
    .line 410
    move-result-object v16

    .line 411
    goto :goto_7

    .line 412
    :pswitch_10
    sget-object v3, Lcom/google/android/gms/common/api/Scope;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 413
    .line 414
    invoke-static {v1, v2, v3}, Lwg2;->g(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 415
    .line 416
    .line 417
    move-result-object v2

    .line 418
    move-object v15, v2

    .line 419
    check-cast v15, [Lcom/google/android/gms/common/api/Scope;

    .line 420
    .line 421
    goto :goto_7

    .line 422
    :pswitch_11
    invoke-static {v2, v1}, Lwg2;->n(ILandroid/os/Parcel;)I

    .line 423
    .line 424
    .line 425
    move-result v2

    .line 426
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 427
    .line 428
    .line 429
    move-result v3

    .line 430
    if-nez v2, :cond_12

    .line 431
    .line 432
    move-object v14, v8

    .line 433
    goto :goto_7

    .line 434
    :cond_12
    invoke-virtual {v1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    .line 435
    .line 436
    .line 437
    move-result-object v4

    .line 438
    add-int/2addr v3, v2

    .line 439
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 440
    .line 441
    .line 442
    move-object v14, v4

    .line 443
    goto :goto_7

    .line 444
    :pswitch_12
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 445
    .line 446
    .line 447
    move-result-object v13

    .line 448
    goto :goto_7

    .line 449
    :pswitch_13
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 450
    .line 451
    .line 452
    move-result v12

    .line 453
    goto :goto_7

    .line 454
    :pswitch_14
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 455
    .line 456
    .line 457
    move-result v11

    .line 458
    goto :goto_7

    .line 459
    :pswitch_15
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 460
    .line 461
    .line 462
    move-result v10

    .line 463
    goto :goto_7

    .line 464
    :cond_13
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 465
    .line 466
    .line 467
    new-instance v9, Lac0;

    .line 468
    .line 469
    invoke-direct/range {v9 .. v23}, Lac0;-><init>(IIILjava/lang/String;Landroid/os/IBinder;[Lcom/google/android/gms/common/api/Scope;Landroid/os/Bundle;Landroid/accounts/Account;[Ly10;[Ly10;ZIZLjava/lang/String;)V

    .line 470
    .line 471
    .line 472
    return-object v9

    .line 473
    :pswitch_16
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 474
    .line 475
    .line 476
    move-result v0

    .line 477
    move v11, v5

    .line 478
    move v12, v11

    .line 479
    move v14, v12

    .line 480
    move-object v10, v8

    .line 481
    move-object v13, v10

    .line 482
    move-object v15, v13

    .line 483
    :goto_8
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 484
    .line 485
    .line 486
    move-result v2

    .line 487
    if-ge v2, v0, :cond_16

    .line 488
    .line 489
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 490
    .line 491
    .line 492
    move-result v2

    .line 493
    int-to-char v3, v2

    .line 494
    packed-switch v3, :pswitch_data_2

    .line 495
    .line 496
    .line 497
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 498
    .line 499
    .line 500
    goto :goto_8

    .line 501
    :pswitch_17
    invoke-static {v2, v1}, Lwg2;->n(ILandroid/os/Parcel;)I

    .line 502
    .line 503
    .line 504
    move-result v2

    .line 505
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 506
    .line 507
    .line 508
    move-result v3

    .line 509
    if-nez v2, :cond_14

    .line 510
    .line 511
    move-object v15, v8

    .line 512
    goto :goto_8

    .line 513
    :cond_14
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    .line 514
    .line 515
    .line 516
    move-result-object v4

    .line 517
    add-int/2addr v3, v2

    .line 518
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 519
    .line 520
    .line 521
    move-object v15, v4

    .line 522
    goto :goto_8

    .line 523
    :pswitch_18
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 524
    .line 525
    .line 526
    move-result v14

    .line 527
    goto :goto_8

    .line 528
    :pswitch_19
    invoke-static {v2, v1}, Lwg2;->n(ILandroid/os/Parcel;)I

    .line 529
    .line 530
    .line 531
    move-result v2

    .line 532
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 533
    .line 534
    .line 535
    move-result v3

    .line 536
    if-nez v2, :cond_15

    .line 537
    .line 538
    move-object v13, v8

    .line 539
    goto :goto_8

    .line 540
    :cond_15
    invoke-virtual {v1}, Landroid/os/Parcel;->createIntArray()[I

    .line 541
    .line 542
    .line 543
    move-result-object v4

    .line 544
    add-int/2addr v3, v2

    .line 545
    invoke-virtual {v1, v3}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 546
    .line 547
    .line 548
    move-object v13, v4

    .line 549
    goto :goto_8

    .line 550
    :pswitch_1a
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 551
    .line 552
    .line 553
    move-result v12

    .line 554
    goto :goto_8

    .line 555
    :pswitch_1b
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 556
    .line 557
    .line 558
    move-result v11

    .line 559
    goto :goto_8

    .line 560
    :pswitch_1c
    sget-object v3, Lw21;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 561
    .line 562
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 563
    .line 564
    .line 565
    move-result-object v2

    .line 566
    move-object v10, v2

    .line 567
    check-cast v10, Lw21;

    .line 568
    .line 569
    goto :goto_8

    .line 570
    :cond_16
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 571
    .line 572
    .line 573
    new-instance v9, Lno;

    .line 574
    .line 575
    invoke-direct/range {v9 .. v15}, Lno;-><init>(Lw21;ZZ[II[I)V

    .line 576
    .line 577
    .line 578
    return-object v9

    .line 579
    :pswitch_1d
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 580
    .line 581
    .line 582
    move-result v0

    .line 583
    move v2, v5

    .line 584
    :goto_9
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 585
    .line 586
    .line 587
    move-result v7

    .line 588
    if-ge v7, v0, :cond_1a

    .line 589
    .line 590
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 591
    .line 592
    .line 593
    move-result v7

    .line 594
    int-to-char v9, v7

    .line 595
    if-eq v9, v6, :cond_19

    .line 596
    .line 597
    if-eq v9, v4, :cond_18

    .line 598
    .line 599
    if-eq v9, v3, :cond_17

    .line 600
    .line 601
    invoke-static {v7, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 602
    .line 603
    .line 604
    goto :goto_9

    .line 605
    :cond_17
    invoke-static {v7, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 606
    .line 607
    .line 608
    move-result v2

    .line 609
    goto :goto_9

    .line 610
    :cond_18
    invoke-static {v7, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 611
    .line 612
    .line 613
    move-result-object v8

    .line 614
    goto :goto_9

    .line 615
    :cond_19
    invoke-static {v7, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 616
    .line 617
    .line 618
    move-result v5

    .line 619
    goto :goto_9

    .line 620
    :cond_1a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 621
    .line 622
    .line 623
    new-instance v0, Lf6;

    .line 624
    .line 625
    invoke-direct {v0, v5, v2, v8}, Lf6;-><init>(IILjava/lang/String;)V

    .line 626
    .line 627
    .line 628
    return-object v0

    .line 629
    :pswitch_1e
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 630
    .line 631
    .line 632
    move-result v0

    .line 633
    move-object v5, v8

    .line 634
    move-object v7, v5

    .line 635
    move-object v9, v7

    .line 636
    :goto_a
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 637
    .line 638
    .line 639
    move-result v10

    .line 640
    if-ge v10, v0, :cond_1f

    .line 641
    .line 642
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 643
    .line 644
    .line 645
    move-result v10

    .line 646
    int-to-char v11, v10

    .line 647
    if-eq v11, v6, :cond_1e

    .line 648
    .line 649
    if-eq v11, v4, :cond_1d

    .line 650
    .line 651
    if-eq v11, v3, :cond_1c

    .line 652
    .line 653
    if-eq v11, v2, :cond_1b

    .line 654
    .line 655
    invoke-static {v10, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 656
    .line 657
    .line 658
    goto :goto_a

    .line 659
    :cond_1b
    invoke-static {v10, v1}, Lwg2;->e(ILandroid/os/Parcel;)[Ljava/lang/String;

    .line 660
    .line 661
    .line 662
    move-result-object v9

    .line 663
    goto :goto_a

    .line 664
    :cond_1c
    invoke-static {v10, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 665
    .line 666
    .line 667
    move-result-object v7

    .line 668
    goto :goto_a

    .line 669
    :cond_1d
    invoke-static {v10, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 670
    .line 671
    .line 672
    move-result-object v5

    .line 673
    goto :goto_a

    .line 674
    :cond_1e
    invoke-static {v10, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 675
    .line 676
    .line 677
    move-result-object v8

    .line 678
    goto :goto_a

    .line 679
    :cond_1f
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 680
    .line 681
    .line 682
    new-instance v0, Le6;

    .line 683
    .line 684
    invoke-direct {v0, v8, v5, v7, v9}, Le6;-><init>([B[B[B[Ljava/lang/String;)V

    .line 685
    .line 686
    .line 687
    return-object v0

    .line 688
    :pswitch_1f
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 689
    .line 690
    .line 691
    move-result v0

    .line 692
    move-object v2, v8

    .line 693
    move-object v9, v2

    .line 694
    :goto_b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 695
    .line 696
    .line 697
    move-result v10

    .line 698
    if-ge v10, v0, :cond_24

    .line 699
    .line 700
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 701
    .line 702
    .line 703
    move-result v10

    .line 704
    int-to-char v11, v10

    .line 705
    if-eq v11, v7, :cond_23

    .line 706
    .line 707
    if-eq v11, v6, :cond_22

    .line 708
    .line 709
    if-eq v11, v4, :cond_21

    .line 710
    .line 711
    if-eq v11, v3, :cond_20

    .line 712
    .line 713
    invoke-static {v10, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 714
    .line 715
    .line 716
    goto :goto_b

    .line 717
    :cond_20
    sget-object v9, Lno;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 718
    .line 719
    invoke-static {v1, v10, v9}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 720
    .line 721
    .line 722
    move-result-object v9

    .line 723
    check-cast v9, Lno;

    .line 724
    .line 725
    goto :goto_b

    .line 726
    :cond_21
    invoke-static {v10, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 727
    .line 728
    .line 729
    move-result v5

    .line 730
    goto :goto_b

    .line 731
    :cond_22
    sget-object v2, Ly10;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 732
    .line 733
    invoke-static {v1, v10, v2}, Lwg2;->g(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)[Ljava/lang/Object;

    .line 734
    .line 735
    .line 736
    move-result-object v2

    .line 737
    check-cast v2, [Ly10;

    .line 738
    .line 739
    goto :goto_b

    .line 740
    :cond_23
    invoke-static {v10, v1}, Lwg2;->a(ILandroid/os/Parcel;)Landroid/os/Bundle;

    .line 741
    .line 742
    .line 743
    move-result-object v8

    .line 744
    goto :goto_b

    .line 745
    :cond_24
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 746
    .line 747
    .line 748
    new-instance v0, Lgc2;

    .line 749
    .line 750
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 751
    .line 752
    .line 753
    iput-object v8, v0, Lgc2;->V:Landroid/os/Bundle;

    .line 754
    .line 755
    iput-object v2, v0, Lgc2;->W:[Ly10;

    .line 756
    .line 757
    iput v5, v0, Lgc2;->X:I

    .line 758
    .line 759
    iput-object v9, v0, Lgc2;->Y:Lno;

    .line 760
    .line 761
    return-object v0

    .line 762
    :pswitch_20
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 763
    .line 764
    .line 765
    move-result v0

    .line 766
    move-object v10, v8

    .line 767
    move-object v11, v10

    .line 768
    move-object v12, v11

    .line 769
    move-object v13, v12

    .line 770
    move-object v14, v13

    .line 771
    :goto_c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 772
    .line 773
    .line 774
    move-result v5

    .line 775
    if-ge v5, v0, :cond_2a

    .line 776
    .line 777
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 778
    .line 779
    .line 780
    move-result v5

    .line 781
    int-to-char v7, v5

    .line 782
    if-eq v7, v6, :cond_29

    .line 783
    .line 784
    if-eq v7, v4, :cond_28

    .line 785
    .line 786
    if-eq v7, v3, :cond_27

    .line 787
    .line 788
    if-eq v7, v2, :cond_26

    .line 789
    .line 790
    const/4 v8, 0x6

    .line 791
    if-eq v7, v8, :cond_25

    .line 792
    .line 793
    invoke-static {v5, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 794
    .line 795
    .line 796
    goto :goto_c

    .line 797
    :cond_25
    invoke-static {v5, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 798
    .line 799
    .line 800
    move-result-object v14

    .line 801
    goto :goto_c

    .line 802
    :cond_26
    invoke-static {v5, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 803
    .line 804
    .line 805
    move-result-object v13

    .line 806
    goto :goto_c

    .line 807
    :cond_27
    invoke-static {v5, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 808
    .line 809
    .line 810
    move-result-object v12

    .line 811
    goto :goto_c

    .line 812
    :cond_28
    invoke-static {v5, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 813
    .line 814
    .line 815
    move-result-object v11

    .line 816
    goto :goto_c

    .line 817
    :cond_29
    invoke-static {v5, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 818
    .line 819
    .line 820
    move-result-object v10

    .line 821
    goto :goto_c

    .line 822
    :cond_2a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 823
    .line 824
    .line 825
    new-instance v9, Ld6;

    .line 826
    .line 827
    invoke-direct/range {v9 .. v14}, Ld6;-><init>([B[B[B[B[B)V

    .line 828
    .line 829
    .line 830
    return-object v9

    .line 831
    :pswitch_21
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 832
    .line 833
    .line 834
    move-result v0

    .line 835
    move-object v2, v8

    .line 836
    :goto_d
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 837
    .line 838
    .line 839
    move-result v3

    .line 840
    if-ge v3, v0, :cond_2d

    .line 841
    .line 842
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 843
    .line 844
    .line 845
    move-result v3

    .line 846
    int-to-char v4, v3

    .line 847
    if-eq v4, v7, :cond_2c

    .line 848
    .line 849
    if-eq v4, v6, :cond_2b

    .line 850
    .line 851
    invoke-static {v3, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 852
    .line 853
    .line 854
    goto :goto_d

    .line 855
    :cond_2b
    invoke-static {v3, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 856
    .line 857
    .line 858
    move-result-object v2

    .line 859
    goto :goto_d

    .line 860
    :cond_2c
    invoke-static {v3, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 861
    .line 862
    .line 863
    move-result v5

    .line 864
    goto :goto_d

    .line 865
    :cond_2d
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 866
    .line 867
    .line 868
    new-instance v0, Lt72;

    .line 869
    .line 870
    if-nez v2, :cond_2e

    .line 871
    .line 872
    goto :goto_e

    .line 873
    :cond_2e
    array-length v1, v2

    .line 874
    invoke-static {v2, v1}, Li72;->h([BI)Li72;

    .line 875
    .line 876
    .line 877
    move-result-object v8

    .line 878
    :goto_e
    invoke-direct {v0, v5, v8}, Lt72;-><init>(ZLi72;)V

    .line 879
    .line 880
    .line 881
    return-object v0

    .line 882
    :pswitch_22
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 883
    .line 884
    .line 885
    move-result v0

    .line 886
    move-object v2, v8

    .line 887
    move-object v3, v2

    .line 888
    :goto_f
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 889
    .line 890
    .line 891
    move-result v4

    .line 892
    if-ge v4, v0, :cond_31

    .line 893
    .line 894
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 895
    .line 896
    .line 897
    move-result v4

    .line 898
    int-to-char v5, v4

    .line 899
    if-eq v5, v7, :cond_30

    .line 900
    .line 901
    if-eq v5, v6, :cond_2f

    .line 902
    .line 903
    invoke-static {v4, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 904
    .line 905
    .line 906
    goto :goto_f

    .line 907
    :cond_2f
    invoke-static {v4, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 908
    .line 909
    .line 910
    move-result-object v3

    .line 911
    goto :goto_f

    .line 912
    :cond_30
    invoke-static {v4, v1}, Lwg2;->b(ILandroid/os/Parcel;)[B

    .line 913
    .line 914
    .line 915
    move-result-object v2

    .line 916
    goto :goto_f

    .line 917
    :cond_31
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 918
    .line 919
    .line 920
    new-instance v0, Lz22;

    .line 921
    .line 922
    if-nez v2, :cond_32

    .line 923
    .line 924
    move-object v1, v8

    .line 925
    goto :goto_10

    .line 926
    :cond_32
    array-length v1, v2

    .line 927
    invoke-static {v2, v1}, Li72;->h([BI)Li72;

    .line 928
    .line 929
    .line 930
    move-result-object v1

    .line 931
    :goto_10
    if-nez v3, :cond_33

    .line 932
    .line 933
    goto :goto_11

    .line 934
    :cond_33
    array-length v2, v3

    .line 935
    invoke-static {v3, v2}, Li72;->h([BI)Li72;

    .line 936
    .line 937
    .line 938
    move-result-object v8

    .line 939
    :goto_11
    invoke-direct {v0, v1, v8}, Lz22;-><init>(Li72;Li72;)V

    .line 940
    .line 941
    .line 942
    return-object v0

    .line 943
    :pswitch_23
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 944
    .line 945
    .line 946
    move-result v0

    .line 947
    :goto_12
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 948
    .line 949
    .line 950
    move-result v2

    .line 951
    if-ge v2, v0, :cond_35

    .line 952
    .line 953
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 954
    .line 955
    .line 956
    move-result v2

    .line 957
    int-to-char v3, v2

    .line 958
    if-eq v3, v7, :cond_34

    .line 959
    .line 960
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 961
    .line 962
    .line 963
    goto :goto_12

    .line 964
    :cond_34
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 965
    .line 966
    .line 967
    move-result v5

    .line 968
    goto :goto_12

    .line 969
    :cond_35
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 970
    .line 971
    .line 972
    new-instance v0, Lc6;

    .line 973
    .line 974
    invoke-direct {v0, v5}, Lc6;-><init>(Z)V

    .line 975
    .line 976
    .line 977
    return-object v0

    .line 978
    :pswitch_24
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 979
    .line 980
    .line 981
    move-result v0

    .line 982
    move-object v2, v8

    .line 983
    move-object v9, v2

    .line 984
    :goto_13
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 985
    .line 986
    .line 987
    move-result v10

    .line 988
    if-ge v10, v0, :cond_3a

    .line 989
    .line 990
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 991
    .line 992
    .line 993
    move-result v10

    .line 994
    int-to-char v11, v10

    .line 995
    if-eq v11, v7, :cond_39

    .line 996
    .line 997
    if-eq v11, v6, :cond_38

    .line 998
    .line 999
    if-eq v11, v4, :cond_37

    .line 1000
    .line 1001
    if-eq v11, v3, :cond_36

    .line 1002
    .line 1003
    invoke-static {v10, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1004
    .line 1005
    .line 1006
    goto :goto_13

    .line 1007
    :cond_36
    sget-object v9, Lmo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1008
    .line 1009
    invoke-static {v1, v10, v9}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1010
    .line 1011
    .line 1012
    move-result-object v9

    .line 1013
    check-cast v9, Lmo;

    .line 1014
    .line 1015
    goto :goto_13

    .line 1016
    :cond_37
    sget-object v2, Landroid/app/PendingIntent;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1017
    .line 1018
    invoke-static {v1, v10, v2}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v2

    .line 1022
    check-cast v2, Landroid/app/PendingIntent;

    .line 1023
    .line 1024
    goto :goto_13

    .line 1025
    :cond_38
    invoke-static {v10, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1026
    .line 1027
    .line 1028
    move-result-object v8

    .line 1029
    goto :goto_13

    .line 1030
    :cond_39
    invoke-static {v10, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1031
    .line 1032
    .line 1033
    move-result v5

    .line 1034
    goto :goto_13

    .line 1035
    :cond_3a
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1036
    .line 1037
    .line 1038
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 1039
    .line 1040
    invoke-direct {v0, v5, v8, v2, v9}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 1041
    .line 1042
    .line 1043
    return-object v0

    .line 1044
    :pswitch_25
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1045
    .line 1046
    .line 1047
    move-result v0

    .line 1048
    move-object v10, v8

    .line 1049
    move-object v11, v10

    .line 1050
    move-object v12, v11

    .line 1051
    move-object v13, v12

    .line 1052
    move-object v14, v13

    .line 1053
    move-object v15, v14

    .line 1054
    move-object/from16 v16, v15

    .line 1055
    .line 1056
    move-object/from16 v17, v16

    .line 1057
    .line 1058
    move-object/from16 v18, v17

    .line 1059
    .line 1060
    move-object/from16 v19, v18

    .line 1061
    .line 1062
    move-object/from16 v20, v19

    .line 1063
    .line 1064
    move-object/from16 v21, v20

    .line 1065
    .line 1066
    :goto_14
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1067
    .line 1068
    .line 1069
    move-result v2

    .line 1070
    if-ge v2, v0, :cond_3b

    .line 1071
    .line 1072
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1073
    .line 1074
    .line 1075
    move-result v2

    .line 1076
    int-to-char v3, v2

    .line 1077
    packed-switch v3, :pswitch_data_3

    .line 1078
    .line 1079
    .line 1080
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1081
    .line 1082
    .line 1083
    goto :goto_14

    .line 1084
    :pswitch_26
    sget-object v3, Los1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1085
    .line 1086
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1087
    .line 1088
    .line 1089
    move-result-object v2

    .line 1090
    move-object/from16 v21, v2

    .line 1091
    .line 1092
    check-cast v21, Los1;

    .line 1093
    .line 1094
    goto :goto_14

    .line 1095
    :pswitch_27
    sget-object v3, Lkt1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1096
    .line 1097
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1098
    .line 1099
    .line 1100
    move-result-object v2

    .line 1101
    move-object/from16 v20, v2

    .line 1102
    .line 1103
    check-cast v20, Lkt1;

    .line 1104
    .line 1105
    goto :goto_14

    .line 1106
    :pswitch_28
    sget-object v3, Lss1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1107
    .line 1108
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1109
    .line 1110
    .line 1111
    move-result-object v2

    .line 1112
    move-object/from16 v19, v2

    .line 1113
    .line 1114
    check-cast v19, Lss1;

    .line 1115
    .line 1116
    goto :goto_14

    .line 1117
    :pswitch_29
    sget-object v3, Lzc0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1118
    .line 1119
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1120
    .line 1121
    .line 1122
    move-result-object v2

    .line 1123
    move-object/from16 v18, v2

    .line 1124
    .line 1125
    check-cast v18, Lzc0;

    .line 1126
    .line 1127
    goto :goto_14

    .line 1128
    :pswitch_2a
    sget-object v3, Lfs1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1129
    .line 1130
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1131
    .line 1132
    .line 1133
    move-result-object v2

    .line 1134
    move-object/from16 v17, v2

    .line 1135
    .line 1136
    check-cast v17, Lfs1;

    .line 1137
    .line 1138
    goto :goto_14

    .line 1139
    :pswitch_2b
    sget-object v3, Lpo2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1140
    .line 1141
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1142
    .line 1143
    .line 1144
    move-result-object v2

    .line 1145
    move-object/from16 v16, v2

    .line 1146
    .line 1147
    check-cast v16, Lpo2;

    .line 1148
    .line 1149
    goto :goto_14

    .line 1150
    :pswitch_2c
    sget-object v3, Lyr1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1151
    .line 1152
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1153
    .line 1154
    .line 1155
    move-result-object v2

    .line 1156
    move-object v15, v2

    .line 1157
    check-cast v15, Lyr1;

    .line 1158
    .line 1159
    goto :goto_14

    .line 1160
    :pswitch_2d
    sget-object v3, Lvr1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1161
    .line 1162
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1163
    .line 1164
    .line 1165
    move-result-object v2

    .line 1166
    move-object v14, v2

    .line 1167
    check-cast v14, Lvr1;

    .line 1168
    .line 1169
    goto :goto_14

    .line 1170
    :pswitch_2e
    sget-object v3, Lwo2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1171
    .line 1172
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1173
    .line 1174
    .line 1175
    move-result-object v2

    .line 1176
    move-object v13, v2

    .line 1177
    check-cast v13, Lwo2;

    .line 1178
    .line 1179
    goto :goto_14

    .line 1180
    :pswitch_2f
    sget-object v3, Ltk1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1181
    .line 1182
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1183
    .line 1184
    .line 1185
    move-result-object v2

    .line 1186
    move-object v12, v2

    .line 1187
    check-cast v12, Ltk1;

    .line 1188
    .line 1189
    goto :goto_14

    .line 1190
    :pswitch_30
    sget-object v3, Lfo2;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1191
    .line 1192
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1193
    .line 1194
    .line 1195
    move-result-object v2

    .line 1196
    move-object v11, v2

    .line 1197
    check-cast v11, Lfo2;

    .line 1198
    .line 1199
    goto/16 :goto_14

    .line 1200
    .line 1201
    :pswitch_31
    sget-object v3, Lh20;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1202
    .line 1203
    invoke-static {v1, v2, v3}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1204
    .line 1205
    .line 1206
    move-result-object v2

    .line 1207
    move-object v10, v2

    .line 1208
    check-cast v10, Lh20;

    .line 1209
    .line 1210
    goto/16 :goto_14

    .line 1211
    .line 1212
    :cond_3b
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1213
    .line 1214
    .line 1215
    new-instance v9, La6;

    .line 1216
    .line 1217
    invoke-direct/range {v9 .. v21}, La6;-><init>(Lh20;Lfo2;Ltk1;Lwo2;Lvr1;Lyr1;Lpo2;Lfs1;Lzc0;Lss1;Lkt1;Los1;)V

    .line 1218
    .line 1219
    .line 1220
    return-object v9

    .line 1221
    :pswitch_32
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1222
    .line 1223
    .line 1224
    move-result v0

    .line 1225
    :goto_15
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1226
    .line 1227
    .line 1228
    move-result v2

    .line 1229
    if-ge v2, v0, :cond_3e

    .line 1230
    .line 1231
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1232
    .line 1233
    .line 1234
    move-result v2

    .line 1235
    int-to-char v3, v2

    .line 1236
    if-eq v3, v7, :cond_3d

    .line 1237
    .line 1238
    if-eq v3, v6, :cond_3c

    .line 1239
    .line 1240
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1241
    .line 1242
    .line 1243
    goto :goto_15

    .line 1244
    :cond_3c
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1245
    .line 1246
    .line 1247
    move-result-object v8

    .line 1248
    goto :goto_15

    .line 1249
    :cond_3d
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1250
    .line 1251
    .line 1252
    move-result v5

    .line 1253
    goto :goto_15

    .line 1254
    :cond_3e
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1255
    .line 1256
    .line 1257
    new-instance v0, Lcom/google/android/gms/common/api/Scope;

    .line 1258
    .line 1259
    invoke-direct {v0, v5, v8}, Lcom/google/android/gms/common/api/Scope;-><init>(ILjava/lang/String;)V

    .line 1260
    .line 1261
    .line 1262
    return-object v0

    .line 1263
    :pswitch_33
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1264
    .line 1265
    .line 1266
    move-result v0

    .line 1267
    move v2, v5

    .line 1268
    move v8, v2

    .line 1269
    move v9, v7

    .line 1270
    :goto_16
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1271
    .line 1272
    .line 1273
    move-result v10

    .line 1274
    if-ge v10, v0, :cond_43

    .line 1275
    .line 1276
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1277
    .line 1278
    .line 1279
    move-result v10

    .line 1280
    int-to-char v11, v10

    .line 1281
    if-eq v11, v7, :cond_42

    .line 1282
    .line 1283
    if-eq v11, v6, :cond_41

    .line 1284
    .line 1285
    if-eq v11, v4, :cond_40

    .line 1286
    .line 1287
    if-eq v11, v3, :cond_3f

    .line 1288
    .line 1289
    invoke-static {v10, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1290
    .line 1291
    .line 1292
    goto :goto_16

    .line 1293
    :cond_3f
    invoke-static {v10, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1294
    .line 1295
    .line 1296
    move-result v9

    .line 1297
    goto :goto_16

    .line 1298
    :cond_40
    invoke-static {v10, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1299
    .line 1300
    .line 1301
    move-result v8

    .line 1302
    goto :goto_16

    .line 1303
    :cond_41
    invoke-static {v10, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1304
    .line 1305
    .line 1306
    move-result v2

    .line 1307
    goto :goto_16

    .line 1308
    :cond_42
    invoke-static {v10, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1309
    .line 1310
    .line 1311
    move-result v5

    .line 1312
    goto :goto_16

    .line 1313
    :cond_43
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1314
    .line 1315
    .line 1316
    new-instance v0, Len;

    .line 1317
    .line 1318
    invoke-direct {v0, v5, v2, v8, v9}, Len;-><init>(IIIZ)V

    .line 1319
    .line 1320
    .line 1321
    return-object v0

    .line 1322
    :pswitch_34
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1323
    .line 1324
    .line 1325
    move-result v0

    .line 1326
    move-object v10, v8

    .line 1327
    move-object v11, v10

    .line 1328
    move-object v12, v11

    .line 1329
    move-object v13, v12

    .line 1330
    move-object v14, v13

    .line 1331
    :goto_17
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1332
    .line 1333
    .line 1334
    move-result v5

    .line 1335
    if-ge v5, v0, :cond_49

    .line 1336
    .line 1337
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1338
    .line 1339
    .line 1340
    move-result v5

    .line 1341
    int-to-char v8, v5

    .line 1342
    if-eq v8, v7, :cond_48

    .line 1343
    .line 1344
    if-eq v8, v6, :cond_47

    .line 1345
    .line 1346
    if-eq v8, v4, :cond_46

    .line 1347
    .line 1348
    if-eq v8, v3, :cond_45

    .line 1349
    .line 1350
    if-eq v8, v2, :cond_44

    .line 1351
    .line 1352
    invoke-static {v5, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1353
    .line 1354
    .line 1355
    goto :goto_17

    .line 1356
    :cond_44
    invoke-static {v5, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1357
    .line 1358
    .line 1359
    move-result-object v14

    .line 1360
    goto :goto_17

    .line 1361
    :cond_45
    sget-object v8, Lt72;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1362
    .line 1363
    invoke-static {v1, v5, v8}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1364
    .line 1365
    .line 1366
    move-result-object v5

    .line 1367
    move-object v13, v5

    .line 1368
    check-cast v13, Lt72;

    .line 1369
    .line 1370
    goto :goto_17

    .line 1371
    :cond_46
    sget-object v8, Lc6;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1372
    .line 1373
    invoke-static {v1, v5, v8}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1374
    .line 1375
    .line 1376
    move-result-object v5

    .line 1377
    move-object v12, v5

    .line 1378
    check-cast v12, Lc6;

    .line 1379
    .line 1380
    goto :goto_17

    .line 1381
    :cond_47
    sget-object v8, Lz22;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1382
    .line 1383
    invoke-static {v1, v5, v8}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1384
    .line 1385
    .line 1386
    move-result-object v5

    .line 1387
    move-object v11, v5

    .line 1388
    check-cast v11, Lz22;

    .line 1389
    .line 1390
    goto :goto_17

    .line 1391
    :cond_48
    sget-object v8, Lyk1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1392
    .line 1393
    invoke-static {v1, v5, v8}, Lwg2;->c(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    .line 1394
    .line 1395
    .line 1396
    move-result-object v5

    .line 1397
    move-object v10, v5

    .line 1398
    check-cast v10, Lyk1;

    .line 1399
    .line 1400
    goto :goto_17

    .line 1401
    :cond_49
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1402
    .line 1403
    .line 1404
    new-instance v9, Lb6;

    .line 1405
    .line 1406
    invoke-direct/range {v9 .. v14}, Lb6;-><init>(Lyk1;Lz22;Lc6;Lt72;Ljava/lang/String;)V

    .line 1407
    .line 1408
    .line 1409
    return-object v9

    .line 1410
    :pswitch_35
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1411
    .line 1412
    .line 1413
    move-result v0

    .line 1414
    move v2, v5

    .line 1415
    move v8, v2

    .line 1416
    :goto_18
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1417
    .line 1418
    .line 1419
    move-result v9

    .line 1420
    if-ge v9, v0, :cond_4d

    .line 1421
    .line 1422
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1423
    .line 1424
    .line 1425
    move-result v9

    .line 1426
    int-to-char v10, v9

    .line 1427
    if-eq v10, v7, :cond_4c

    .line 1428
    .line 1429
    if-eq v10, v6, :cond_4b

    .line 1430
    .line 1431
    if-eq v10, v4, :cond_4a

    .line 1432
    .line 1433
    invoke-static {v9, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1434
    .line 1435
    .line 1436
    goto :goto_18

    .line 1437
    :cond_4a
    invoke-static {v1, v9, v3}, Lwg2;->q(Landroid/os/Parcel;II)V

    .line 1438
    .line 1439
    .line 1440
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1441
    .line 1442
    .line 1443
    move-result v8

    .line 1444
    int-to-short v8, v8

    .line 1445
    goto :goto_18

    .line 1446
    :cond_4b
    invoke-static {v1, v9, v3}, Lwg2;->q(Landroid/os/Parcel;II)V

    .line 1447
    .line 1448
    .line 1449
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1450
    .line 1451
    .line 1452
    move-result v2

    .line 1453
    int-to-short v2, v2

    .line 1454
    goto :goto_18

    .line 1455
    :cond_4c
    invoke-static {v9, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1456
    .line 1457
    .line 1458
    move-result v5

    .line 1459
    goto :goto_18

    .line 1460
    :cond_4d
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1461
    .line 1462
    .line 1463
    new-instance v0, Lzk1;

    .line 1464
    .line 1465
    invoke-direct {v0, v5, v2, v8}, Lzk1;-><init>(ISS)V

    .line 1466
    .line 1467
    .line 1468
    return-object v0

    .line 1469
    :pswitch_36
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1470
    .line 1471
    .line 1472
    move-result v0

    .line 1473
    :goto_19
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1474
    .line 1475
    .line 1476
    move-result v2

    .line 1477
    if-ge v2, v0, :cond_4f

    .line 1478
    .line 1479
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1480
    .line 1481
    .line 1482
    move-result v2

    .line 1483
    int-to-char v3, v2

    .line 1484
    if-eq v3, v7, :cond_4e

    .line 1485
    .line 1486
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1487
    .line 1488
    .line 1489
    goto :goto_19

    .line 1490
    :cond_4e
    sget-object v3, Lzk1;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 1491
    .line 1492
    invoke-static {v1, v2, v3}, Lwg2;->h(Landroid/os/Parcel;ILandroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    .line 1493
    .line 1494
    .line 1495
    move-result-object v8

    .line 1496
    goto :goto_19

    .line 1497
    :cond_4f
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1498
    .line 1499
    .line 1500
    new-instance v0, Lyk1;

    .line 1501
    .line 1502
    invoke-direct {v0, v8}, Lyk1;-><init>(Ljava/util/ArrayList;)V

    .line 1503
    .line 1504
    .line 1505
    return-object v0

    .line 1506
    :pswitch_37
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1507
    .line 1508
    .line 1509
    move-result-object v0

    .line 1510
    :try_start_2
    invoke-static {v0}, Luk1;->a(Ljava/lang/String;)Luk1;

    .line 1511
    .line 1512
    .line 1513
    move-result-object v8
    :try_end_2
    .catch Lcu1; {:try_start_2 .. :try_end_2} :catch_2

    .line 1514
    goto :goto_1a

    .line 1515
    :catch_2
    move-exception v0

    .line 1516
    invoke-static {v0}, Lox0;->h(Ljava/lang/Throwable;)V

    .line 1517
    .line 1518
    .line 1519
    :goto_1a
    return-object v8

    .line 1520
    :pswitch_38
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1521
    .line 1522
    .line 1523
    move-result v0

    .line 1524
    :goto_1b
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1525
    .line 1526
    .line 1527
    move-result v2

    .line 1528
    if-ge v2, v0, :cond_51

    .line 1529
    .line 1530
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1531
    .line 1532
    .line 1533
    move-result v2

    .line 1534
    int-to-char v3, v2

    .line 1535
    if-eq v3, v7, :cond_50

    .line 1536
    .line 1537
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1538
    .line 1539
    .line 1540
    goto :goto_1b

    .line 1541
    :cond_50
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1542
    .line 1543
    .line 1544
    move-result v5

    .line 1545
    goto :goto_1b

    .line 1546
    :cond_51
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1547
    .line 1548
    .line 1549
    new-instance v0, Ltk1;

    .line 1550
    .line 1551
    invoke-direct {v0, v5}, Ltk1;-><init>(Z)V

    .line 1552
    .line 1553
    .line 1554
    return-object v0

    .line 1555
    :pswitch_39
    invoke-static {v1}, Lwg2;->p(Landroid/os/Parcel;)I

    .line 1556
    .line 1557
    .line 1558
    move-result v0

    .line 1559
    const-wide/16 v9, -0x1

    .line 1560
    .line 1561
    move v13, v5

    .line 1562
    move/from16 v16, v13

    .line 1563
    .line 1564
    move-object v12, v8

    .line 1565
    move-wide v14, v9

    .line 1566
    :goto_1c
    invoke-virtual {v1}, Landroid/os/Parcel;->dataPosition()I

    .line 1567
    .line 1568
    .line 1569
    move-result v2

    .line 1570
    if-ge v2, v0, :cond_56

    .line 1571
    .line 1572
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    .line 1573
    .line 1574
    .line 1575
    move-result v2

    .line 1576
    int-to-char v5, v2

    .line 1577
    if-eq v5, v7, :cond_55

    .line 1578
    .line 1579
    if-eq v5, v6, :cond_54

    .line 1580
    .line 1581
    if-eq v5, v4, :cond_53

    .line 1582
    .line 1583
    if-eq v5, v3, :cond_52

    .line 1584
    .line 1585
    invoke-static {v2, v1}, Lwg2;->o(ILandroid/os/Parcel;)V

    .line 1586
    .line 1587
    .line 1588
    goto :goto_1c

    .line 1589
    :cond_52
    invoke-static {v2, v1}, Lwg2;->j(ILandroid/os/Parcel;)Z

    .line 1590
    .line 1591
    .line 1592
    move-result v2

    .line 1593
    move/from16 v16, v2

    .line 1594
    .line 1595
    goto :goto_1c

    .line 1596
    :cond_53
    invoke-static {v2, v1}, Lwg2;->m(ILandroid/os/Parcel;)J

    .line 1597
    .line 1598
    .line 1599
    move-result-wide v8

    .line 1600
    move-wide v14, v8

    .line 1601
    goto :goto_1c

    .line 1602
    :cond_54
    invoke-static {v2, v1}, Lwg2;->k(ILandroid/os/Parcel;)I

    .line 1603
    .line 1604
    .line 1605
    move-result v2

    .line 1606
    move v13, v2

    .line 1607
    goto :goto_1c

    .line 1608
    :cond_55
    invoke-static {v2, v1}, Lwg2;->d(ILandroid/os/Parcel;)Ljava/lang/String;

    .line 1609
    .line 1610
    .line 1611
    move-result-object v2

    .line 1612
    move-object v12, v2

    .line 1613
    goto :goto_1c

    .line 1614
    :cond_56
    invoke-static {v0, v1}, Lwg2;->i(ILandroid/os/Parcel;)V

    .line 1615
    .line 1616
    .line 1617
    new-instance v11, Ly10;

    .line 1618
    .line 1619
    invoke-direct/range {v11 .. v16}, Ly10;-><init>(Ljava/lang/String;IJZ)V

    .line 1620
    .line 1621
    .line 1622
    return-object v11

    .line 1623
    :pswitch_3a
    invoke-virtual {v1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 1624
    .line 1625
    .line 1626
    move-result-object v0

    .line 1627
    :try_start_3
    invoke-static {v0}, Lq5;->a(Ljava/lang/String;)Lq5;

    .line 1628
    .line 1629
    .line 1630
    move-result-object v8
    :try_end_3
    .catch Lp5; {:try_start_3 .. :try_end_3} :catch_3

    .line 1631
    goto :goto_1d

    .line 1632
    :catch_3
    move-exception v0

    .line 1633
    invoke-static {v0}, Lox0;->h(Ljava/lang/Throwable;)V

    .line 1634
    .line 1635
    .line 1636
    :goto_1d
    return-object v8

    .line 1637
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_16
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 1638
    .line 1639
    .line 1640
    .line 1641
    .line 1642
    .line 1643
    .line 1644
    .line 1645
    .line 1646
    .line 1647
    .line 1648
    .line 1649
    .line 1650
    .line 1651
    .line 1652
    .line 1653
    .line 1654
    .line 1655
    .line 1656
    .line 1657
    .line 1658
    .line 1659
    .line 1660
    .line 1661
    .line 1662
    .line 1663
    .line 1664
    .line 1665
    .line 1666
    .line 1667
    .line 1668
    .line 1669
    .line 1670
    .line 1671
    .line 1672
    .line 1673
    .line 1674
    .line 1675
    .line 1676
    .line 1677
    .line 1678
    .line 1679
    .line 1680
    .line 1681
    .line 1682
    .line 1683
    .line 1684
    .line 1685
    .line 1686
    .line 1687
    .line 1688
    .line 1689
    .line 1690
    .line 1691
    .line 1692
    .line 1693
    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_7
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
    .end packed-switch

    .line 1694
    .line 1695
    .line 1696
    .line 1697
    .line 1698
    .line 1699
    .line 1700
    .line 1701
    .line 1702
    .line 1703
    .line 1704
    .line 1705
    .line 1706
    .line 1707
    .line 1708
    .line 1709
    .line 1710
    .line 1711
    .line 1712
    .line 1713
    .line 1714
    .line 1715
    .line 1716
    .line 1717
    .line 1718
    .line 1719
    .line 1720
    .line 1721
    .line 1722
    .line 1723
    .line 1724
    .line 1725
    .line 1726
    .line 1727
    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
    .end packed-switch

    .line 1728
    .line 1729
    .line 1730
    .line 1731
    .line 1732
    .line 1733
    .line 1734
    .line 1735
    .line 1736
    .line 1737
    .line 1738
    .line 1739
    .line 1740
    .line 1741
    .line 1742
    .line 1743
    :pswitch_data_3
    .packed-switch 0x2
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
    .end packed-switch
.end method

.method public final synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    iget p0, p0, Lut1;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-array p0, p1, [Lh20;

    .line 7
    .line 8
    return-object p0

    .line 9
    :pswitch_0
    new-array p0, p1, [Lxz;

    .line 10
    .line 11
    return-object p0

    .line 12
    :pswitch_1
    new-array p0, p1, [Lpo2;

    .line 13
    .line 14
    return-object p0

    .line 15
    :pswitch_2
    new-array p0, p1, [Lfo2;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_3
    new-array p0, p1, [Lkm2;

    .line 19
    .line 20
    return-object p0

    .line 21
    :pswitch_4
    new-array p0, p1, [Lta;

    .line 22
    .line 23
    return-object p0

    .line 24
    :pswitch_5
    new-array p0, p1, [Lh6;

    .line 25
    .line 26
    return-object p0

    .line 27
    :pswitch_6
    new-array p0, p1, [Lac0;

    .line 28
    .line 29
    return-object p0

    .line 30
    :pswitch_7
    new-array p0, p1, [Lno;

    .line 31
    .line 32
    return-object p0

    .line 33
    :pswitch_8
    new-array p0, p1, [Lf6;

    .line 34
    .line 35
    return-object p0

    .line 36
    :pswitch_9
    new-array p0, p1, [Le6;

    .line 37
    .line 38
    return-object p0

    .line 39
    :pswitch_a
    new-array p0, p1, [Lgc2;

    .line 40
    .line 41
    return-object p0

    .line 42
    :pswitch_b
    new-array p0, p1, [Ld6;

    .line 43
    .line 44
    return-object p0

    .line 45
    :pswitch_c
    new-array p0, p1, [Lt72;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_d
    new-array p0, p1, [Lz22;

    .line 49
    .line 50
    return-object p0

    .line 51
    :pswitch_e
    new-array p0, p1, [Lc6;

    .line 52
    .line 53
    return-object p0

    .line 54
    :pswitch_f
    new-array p0, p1, [Lcom/google/android/gms/common/api/Status;

    .line 55
    .line 56
    return-object p0

    .line 57
    :pswitch_10
    new-array p0, p1, [La6;

    .line 58
    .line 59
    return-object p0

    .line 60
    :pswitch_11
    new-array p0, p1, [Lcom/google/android/gms/common/api/Scope;

    .line 61
    .line 62
    return-object p0

    .line 63
    :pswitch_12
    new-array p0, p1, [Len;

    .line 64
    .line 65
    return-object p0

    .line 66
    :pswitch_13
    new-array p0, p1, [Lb6;

    .line 67
    .line 68
    return-object p0

    .line 69
    :pswitch_14
    new-array p0, p1, [Lzk1;

    .line 70
    .line 71
    return-object p0

    .line 72
    :pswitch_15
    new-array p0, p1, [Lyk1;

    .line 73
    .line 74
    return-object p0

    .line 75
    :pswitch_16
    new-array p0, p1, [Luk1;

    .line 76
    .line 77
    return-object p0

    .line 78
    :pswitch_17
    new-array p0, p1, [Ltk1;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_18
    new-array p0, p1, [Ly10;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_19
    new-array p0, p1, [Lq5;

    .line 85
    .line 86
    return-object p0

    .line 87
    :pswitch_data_0
    .packed-switch 0x0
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
