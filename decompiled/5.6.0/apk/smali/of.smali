.class public final Lof;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lme;
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public final V:Lgs0;

.field public final W:Lnd0;

.field public final X:Lcp;

.field public final Y:Lmf;

.field public final Z:Lnf;

.field public final a0:I


# direct methods
.method public constructor <init>(Lgs0;Lnd0;Lcp;Lx80;Lmf;Lnf;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Lof;->V:Lgs0;

    .line 23
    .line 24
    iput-object p2, p0, Lof;->W:Lnd0;

    .line 25
    .line 26
    iput-object p3, p0, Lof;->X:Lcp;

    .line 27
    .line 28
    iput-object p5, p0, Lof;->Y:Lmf;

    .line 29
    .line 30
    iput-object p6, p0, Lof;->Z:Lnf;

    .line 31
    .line 32
    sget-object p1, Lpf;->a:Lk5;

    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    sget-object p2, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 38
    .line 39
    invoke-virtual {p2, p1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    iput p1, p0, Lof;->a0:I

    .line 44
    .line 45
    return-void
.end method

.method public static d(Lof;JI)Lzm;
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 4
    .line 5
    and-int/lit8 v2, p3, 0x1

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    if-eqz v2, :cond_0

    .line 9
    .line 10
    move-object v2, v3

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    move-object v2, v1

    .line 13
    :goto_0
    and-int/lit8 v4, p3, 0x4

    .line 14
    .line 15
    if-eqz v4, :cond_1

    .line 16
    .line 17
    move-object v4, v3

    .line 18
    goto :goto_1

    .line 19
    :cond_1
    move-object v4, v1

    .line 20
    :goto_1
    and-int/lit8 v5, p3, 0x20

    .line 21
    .line 22
    if-eqz v5, :cond_2

    .line 23
    .line 24
    const-wide v5, 0xb2d05e00L

    .line 25
    .line 26
    .line 27
    .line 28
    .line 29
    goto :goto_2

    .line 30
    :cond_2
    move-wide/from16 v5, p1

    .line 31
    .line 32
    :goto_2
    iget-object v7, v0, Lof;->V:Lgs0;

    .line 33
    .line 34
    invoke-virtual {v7}, Lgs0;->a()Z

    .line 35
    .line 36
    .line 37
    move-result v7

    .line 38
    if-nez v7, :cond_10

    .line 39
    .line 40
    iget-object v0, v0, Lof;->X:Lcp;

    .line 41
    .line 42
    new-instance v7, Ljava/lang/Long;

    .line 43
    .line 44
    invoke-direct {v7, v5, v6}, Ljava/lang/Long;-><init>(J)V

    .line 45
    .line 46
    .line 47
    sget-object v5, Lcp;->n:Lzm;

    .line 48
    .line 49
    iget-object v6, v0, Lcp;->a:Lnd0;

    .line 50
    .line 51
    sget-object v8, Lcg;->g:Lbg;

    .line 52
    .line 53
    iget-object v9, v0, Lcp;->b:Lcg;

    .line 54
    .line 55
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    invoke-static {v9}, Lbg;->a(Lcg;)Z

    .line 59
    .line 60
    .line 61
    move-result v8

    .line 62
    if-nez v8, :cond_3

    .line 63
    .line 64
    move-object v8, v3

    .line 65
    goto :goto_3

    .line 66
    :cond_3
    move-object v8, v1

    .line 67
    :goto_3
    invoke-static {v2, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v9

    .line 71
    if-nez v9, :cond_4

    .line 72
    .line 73
    invoke-static {v8, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v9

    .line 77
    if-nez v9, :cond_4

    .line 78
    .line 79
    invoke-static {v4, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v9

    .line 83
    if-nez v9, :cond_4

    .line 84
    .line 85
    new-instance v0, Lj21;

    .line 86
    .line 87
    const/4 v1, 0x0

    .line 88
    invoke-direct {v0, v1, v3}, Lj21;-><init>(ILy2;)V

    .line 89
    .line 90
    .line 91
    invoke-static {v0}, Lt82;->a(Ljava/lang/Object;)Lzm;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    return-object v0

    .line 96
    :cond_4
    iget-object v9, v6, Lnd0;->b:Lmd0;

    .line 97
    .line 98
    invoke-virtual {v9}, Lmd0;->d()Le11;

    .line 99
    .line 100
    .line 101
    move-result-object v9

    .line 102
    if-nez v9, :cond_5

    .line 103
    .line 104
    return-object v5

    .line 105
    :cond_5
    invoke-static {v8, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    move-result v9

    .line 109
    const-string v10, "CXCP"

    .line 110
    .line 111
    if-eqz v9, :cond_7

    .line 112
    .line 113
    const-string v9, "unlock3A - sending a request to unlock af first."

    .line 114
    .line 115
    invoke-static {v10, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    .line 117
    .line 118
    sget-object v9, Lcp;->m:Ljava/util/Map;

    .line 119
    .line 120
    invoke-virtual {v6, v9}, Lnd0;->e(Ljava/util/Map;)Z

    .line 121
    .line 122
    .line 123
    move-result v9

    .line 124
    if-nez v9, :cond_6

    .line 125
    .line 126
    const-string v0, "unlock3A - failed to send a request to unlock af first."

    .line 127
    .line 128
    invoke-static {v10, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    .line 130
    .line 131
    return-object v5

    .line 132
    :cond_6
    iget-object v11, v0, Lcp;->c:Lvd0;

    .line 133
    .line 134
    sget-object v20, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 135
    .line 136
    const/16 v21, 0x0

    .line 137
    .line 138
    const/16 v22, 0x2ff

    .line 139
    .line 140
    const/4 v12, 0x0

    .line 141
    const/4 v13, 0x0

    .line 142
    const/4 v14, 0x0

    .line 143
    const/4 v15, 0x0

    .line 144
    const/16 v16, 0x0

    .line 145
    .line 146
    const/16 v17, 0x0

    .line 147
    .line 148
    const/16 v18, 0x0

    .line 149
    .line 150
    const/16 v19, 0x0

    .line 151
    .line 152
    invoke-static/range {v11 .. v22}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 153
    .line 154
    .line 155
    :cond_7
    invoke-static {v2, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 156
    .line 157
    .line 158
    move-result v5

    .line 159
    invoke-static {v8, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 160
    .line 161
    .line 162
    move-result v8

    .line 163
    invoke-static {v4, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 164
    .line 165
    .line 166
    move-result v9

    .line 167
    if-nez v5, :cond_8

    .line 168
    .line 169
    if-nez v8, :cond_8

    .line 170
    .line 171
    if-nez v9, :cond_8

    .line 172
    .line 173
    sget-object v5, Lkz;->V:Lkz;

    .line 174
    .line 175
    goto :goto_4

    .line 176
    :cond_8
    new-instance v11, Ljava/util/LinkedHashMap;

    .line 177
    .line 178
    invoke-direct {v11}, Ljava/util/LinkedHashMap;-><init>()V

    .line 179
    .line 180
    .line 181
    if-eqz v5, :cond_9

    .line 182
    .line 183
    sget-object v5, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 184
    .line 185
    sget-object v12, Lcp;->o:Ljava/util/List;

    .line 186
    .line 187
    invoke-interface {v11, v5, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    :cond_9
    if-eqz v8, :cond_a

    .line 191
    .line 192
    sget-object v5, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 193
    .line 194
    sget-object v8, Lcp;->p:Ljava/util/List;

    .line 195
    .line 196
    invoke-interface {v11, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    .line 198
    .line 199
    :cond_a
    if-eqz v9, :cond_b

    .line 200
    .line 201
    sget-object v5, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 202
    .line 203
    sget-object v8, Lcp;->q:Ljava/util/List;

    .line 204
    .line 205
    invoke-interface {v11, v5, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 206
    .line 207
    .line 208
    :cond_b
    move-object v5, v11

    .line 209
    :goto_4
    new-instance v8, Lh;

    .line 210
    .line 211
    const/16 v9, 0x15

    .line 212
    .line 213
    invoke-direct {v8, v9, v5}, Lh;-><init>(ILjava/lang/Object;)V

    .line 214
    .line 215
    .line 216
    new-instance v5, Lk21;

    .line 217
    .line 218
    const/16 v9, 0x3c

    .line 219
    .line 220
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 221
    .line 222
    .line 223
    move-result-object v9

    .line 224
    invoke-direct {v5, v8, v9, v7}, Lk21;-><init>(Ll90;Ljava/lang/Integer;Ljava/lang/Long;)V

    .line 225
    .line 226
    .line 227
    iget-object v7, v0, Lcp;->d:Lmn0;

    .line 228
    .line 229
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 230
    .line 231
    .line 232
    iget-object v7, v7, Lmn0;->V:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 233
    .line 234
    invoke-virtual {v7, v5}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 235
    .line 236
    .line 237
    invoke-static {v2, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 238
    .line 239
    .line 240
    move-result v2

    .line 241
    if-eqz v2, :cond_c

    .line 242
    .line 243
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 244
    .line 245
    goto :goto_5

    .line 246
    :cond_c
    move-object v2, v3

    .line 247
    :goto_5
    invoke-static {v4, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 248
    .line 249
    .line 250
    move-result v1

    .line 251
    if-eqz v1, :cond_d

    .line 252
    .line 253
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 254
    .line 255
    :cond_d
    if-nez v2, :cond_e

    .line 256
    .line 257
    if-eqz v3, :cond_f

    .line 258
    .line 259
    :cond_e
    new-instance v1, Ljava/lang/StringBuilder;

    .line 260
    .line 261
    const-string v4, "unlock3A - updating graph state, aeLock="

    .line 262
    .line 263
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 264
    .line 265
    .line 266
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 267
    .line 268
    .line 269
    const-string v4, ", awbLock="

    .line 270
    .line 271
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 272
    .line 273
    .line 274
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 275
    .line 276
    .line 277
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 278
    .line 279
    .line 280
    move-result-object v1

    .line 281
    invoke-static {v10, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    .line 283
    .line 284
    iget-object v11, v0, Lcp;->c:Lvd0;

    .line 285
    .line 286
    const/16 v20, 0x0

    .line 287
    .line 288
    const/16 v22, 0x17f

    .line 289
    .line 290
    const/4 v12, 0x0

    .line 291
    const/4 v13, 0x0

    .line 292
    const/4 v14, 0x0

    .line 293
    const/4 v15, 0x0

    .line 294
    const/16 v16, 0x0

    .line 295
    .line 296
    const/16 v17, 0x0

    .line 297
    .line 298
    const/16 v18, 0x0

    .line 299
    .line 300
    move-object/from16 v19, v2

    .line 301
    .line 302
    move-object/from16 v21, v3

    .line 303
    .line 304
    invoke-static/range {v11 .. v22}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 305
    .line 306
    .line 307
    :cond_f
    iget-object v0, v0, Lcp;->c:Lvd0;

    .line 308
    .line 309
    invoke-virtual {v0}, Lvd0;->a()Ljava/util/LinkedHashMap;

    .line 310
    .line 311
    .line 312
    move-result-object v0

    .line 313
    invoke-virtual {v6, v0}, Lnd0;->f(Ljava/util/LinkedHashMap;)V

    .line 314
    .line 315
    .line 316
    iget-object v0, v5, Lk21;->Y:Lzm;

    .line 317
    .line 318
    return-object v0

    .line 319
    :cond_10
    const-string v1, "Cannot call unlock3A on "

    .line 320
    .line 321
    const-string v2, " after close."

    .line 322
    .line 323
    invoke-static {v1, v0, v2}, Lb5;->p(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 324
    .line 325
    .line 326
    return-object v3
.end method


# virtual methods
.method public final b()Lzm;
    .locals 11

    .line 1
    iget-object v0, p0, Lof;->V:Lgs0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lgs0;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-nez v0, :cond_4

    .line 9
    .line 10
    iget-object v2, p0, Lof;->X:Lcp;

    .line 11
    .line 12
    iget-object p0, v2, Lcp;->c:Lvd0;

    .line 13
    .line 14
    iget-object p0, p0, Lvd0;->a:Lm5;

    .line 15
    .line 16
    iget-object p0, p0, Lm5;->a:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast p0, Lob1;

    .line 19
    .line 20
    iget-object p0, p0, Lob1;->a:Lz1;

    .line 21
    .line 22
    sget-object v0, Lz1;->b:Ljava/util/List;

    .line 23
    .line 24
    const/4 v0, 0x1

    .line 25
    if-nez p0, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    iget v3, p0, Lz1;->a:I

    .line 29
    .line 30
    if-ne v3, v0, :cond_1

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_1
    :goto_0
    if-nez p0, :cond_2

    .line 34
    .line 35
    goto :goto_2

    .line 36
    :cond_2
    iget p0, p0, Lz1;->a:I

    .line 37
    .line 38
    if-nez p0, :cond_3

    .line 39
    .line 40
    :goto_1
    move-object v3, v1

    .line 41
    goto :goto_3

    .line 42
    :cond_3
    :goto_2
    new-instance v1, Lz1;

    .line 43
    .line 44
    invoke-direct {v1, v0}, Lz1;-><init>(I)V

    .line 45
    .line 46
    .line 47
    goto :goto_1

    .line 48
    :goto_3
    new-instance v6, Lp30;

    .line 49
    .line 50
    const/4 p0, 0x2

    .line 51
    invoke-direct {v6, p0}, Lp30;-><init>(I)V

    .line 52
    .line 53
    .line 54
    const/4 v9, 0x0

    .line 55
    const/16 v10, 0x76

    .line 56
    .line 57
    const/4 v4, 0x0

    .line 58
    const/4 v5, 0x0

    .line 59
    const/4 v7, 0x0

    .line 60
    const/4 v8, 0x0

    .line 61
    invoke-static/range {v2 .. v10}, Lcp;->b(Lcp;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lzm;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    return-object p0

    .line 66
    :cond_4
    const-string v0, "Cannot call setTorchOn on "

    .line 67
    .line 68
    const-string v2, " after close."

    .line 69
    .line 70
    invoke-static {v0, p0, v2}, Lb5;->p(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    return-object v1
.end method

.method public final close()V
    .locals 1

    .line 1
    iget-object v0, p0, Lof;->Y:Lmf;

    .line 2
    .line 3
    iget-object v0, v0, Lmf;->a:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    monitor-exit v0

    .line 7
    iget-object v0, p0, Lof;->Z:Lnf;

    .line 8
    .line 9
    iget-object v0, v0, Lnf;->a:Ljava/lang/Object;

    .line 10
    .line 11
    monitor-enter v0

    .line 12
    monitor-exit v0

    .line 13
    iget-object p0, p0, Lof;->V:Lgs0;

    .line 14
    .line 15
    invoke-virtual {p0}, Lgs0;->b()Z

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "CameraGraph.Session-"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget p0, p0, Lof;->a0:I

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method
