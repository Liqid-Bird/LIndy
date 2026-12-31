.class public final Lcp;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final f:Ljava/util/List;

.field public static final g:Ljava/util/List;

.field public static final h:Ljava/util/List;

.field public static final i:Ljava/util/List;

.field public static final j:Ljava/util/List;

.field public static final k:Ljava/util/List;

.field public static final l:Ljava/util/Map;

.field public static final m:Ljava/util/Map;

.field public static final n:Lzm;

.field public static final o:Ljava/util/List;

.field public static final p:Ljava/util/List;

.field public static final q:Ljava/util/List;


# instance fields
.field public final a:Lnd0;

.field public final b:Lcg;

.field public final c:Lvd0;

.field public final d:Lmn0;

.field public e:Lzm;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    const/4 v1, 0x4

    .line 7
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    const/4 v3, 0x3

    .line 12
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 13
    .line 14
    .line 15
    move-result-object v3

    .line 16
    filled-new-array {v0, v2, v3}, [Ljava/lang/Integer;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    invoke-static {v4}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 21
    .line 22
    .line 23
    move-result-object v4

    .line 24
    sput-object v4, Lcp;->f:Ljava/util/List;

    .line 25
    .line 26
    filled-new-array {v0, v3}, [Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-static {v4}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 31
    .line 32
    .line 33
    move-result-object v4

    .line 34
    sput-object v4, Lcp;->g:Ljava/util/List;

    .line 35
    .line 36
    const/4 v4, 0x6

    .line 37
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    const/4 v5, 0x5

    .line 42
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    filled-new-array {v0, v4, v2, v5}, [Ljava/lang/Integer;

    .line 47
    .line 48
    .line 49
    move-result-object v6

    .line 50
    invoke-static {v6}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    sput-object v6, Lcp;->h:Ljava/util/List;

    .line 55
    .line 56
    invoke-static {v3}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 57
    .line 58
    .line 59
    move-result-object v6

    .line 60
    sput-object v6, Lcp;->i:Ljava/util/List;

    .line 61
    .line 62
    invoke-static {v3}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 63
    .line 64
    .line 65
    move-result-object v6

    .line 66
    sput-object v6, Lcp;->j:Ljava/util/List;

    .line 67
    .line 68
    filled-new-array {v2, v5}, [Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object v5

    .line 72
    invoke-static {v5}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    sput-object v5, Lcp;->k:Ljava/util/List;

    .line 77
    .line 78
    filled-new-array {v0, v2, v3}, [Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v5

    .line 82
    invoke-static {v5}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 83
    .line 84
    .line 85
    filled-new-array {v0, v3}, [Ljava/lang/Integer;

    .line 86
    .line 87
    .line 88
    move-result-object v5

    .line 89
    invoke-static {v5}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 90
    .line 91
    .line 92
    sget-object v5, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 93
    .line 94
    const/4 v6, 0x1

    .line 95
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 96
    .line 97
    .line 98
    move-result-object v6

    .line 99
    invoke-static {v5, v6}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 100
    .line 101
    .line 102
    move-result-object v7

    .line 103
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    sput-object v7, Lcp;->l:Ljava/util/Map;

    .line 107
    .line 108
    invoke-static {v5, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 109
    .line 110
    .line 111
    move-result-object v7

    .line 112
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    .line 114
    .line 115
    sput-object v7, Lcp;->m:Ljava/util/Map;

    .line 116
    .line 117
    sget-object v7, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_PRECAPTURE_TRIGGER:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 118
    .line 119
    invoke-static {v7, v6}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 120
    .line 121
    .line 122
    move-result-object v8

    .line 123
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 124
    .line 125
    .line 126
    new-instance v8, Lbv0;

    .line 127
    .line 128
    invoke-direct {v8, v5, v6}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 129
    .line 130
    .line 131
    new-instance v9, Lbv0;

    .line 132
    .line 133
    invoke-direct {v9, v7, v6}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 134
    .line 135
    .line 136
    filled-new-array {v8, v9}, [Lbv0;

    .line 137
    .line 138
    .line 139
    move-result-object v8

    .line 140
    invoke-static {v8}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 141
    .line 142
    .line 143
    new-instance v8, Lj21;

    .line 144
    .line 145
    const/4 v9, 0x0

    .line 146
    invoke-direct {v8, v1, v9}, Lj21;-><init>(ILy2;)V

    .line 147
    .line 148
    .line 149
    invoke-static {v8}, Lt82;->a(Ljava/lang/Object;)Lzm;

    .line 150
    .line 151
    .line 152
    move-result-object v1

    .line 153
    sput-object v1, Lcp;->n:Lzm;

    .line 154
    .line 155
    const/4 v1, 0x0

    .line 156
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 157
    .line 158
    .line 159
    move-result-object v1

    .line 160
    filled-new-array {v1, v6, v0, v2}, [Ljava/lang/Integer;

    .line 161
    .line 162
    .line 163
    move-result-object v2

    .line 164
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 165
    .line 166
    .line 167
    move-result-object v2

    .line 168
    sput-object v2, Lcp;->o:Ljava/util/List;

    .line 169
    .line 170
    filled-new-array {v1, v3, v6, v0, v4}, [Ljava/lang/Integer;

    .line 171
    .line 172
    .line 173
    move-result-object v2

    .line 174
    invoke-static {v2}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 175
    .line 176
    .line 177
    move-result-object v2

    .line 178
    sput-object v2, Lcp;->p:Ljava/util/List;

    .line 179
    .line 180
    filled-new-array {v1, v6, v0}, [Ljava/lang/Integer;

    .line 181
    .line 182
    .line 183
    move-result-object v1

    .line 184
    invoke-static {v1}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 185
    .line 186
    .line 187
    move-result-object v1

    .line 188
    sput-object v1, Lcp;->q:Ljava/util/List;

    .line 189
    .line 190
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 191
    .line 192
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 193
    .line 194
    invoke-static {v1, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 195
    .line 196
    .line 197
    move-result-object v4

    .line 198
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 199
    .line 200
    .line 201
    new-instance v4, Lbv0;

    .line 202
    .line 203
    invoke-direct {v4, v5, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 204
    .line 205
    .line 206
    new-instance v6, Lbv0;

    .line 207
    .line 208
    invoke-direct {v6, v1, v3}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 209
    .line 210
    .line 211
    filled-new-array {v4, v6}, [Lbv0;

    .line 212
    .line 213
    .line 214
    move-result-object v3

    .line 215
    invoke-static {v3}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 216
    .line 217
    .line 218
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 219
    .line 220
    invoke-static {v1, v3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 221
    .line 222
    .line 223
    move-result-object v1

    .line 224
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 225
    .line 226
    .line 227
    invoke-static {v7, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 228
    .line 229
    .line 230
    move-result-object v1

    .line 231
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 232
    .line 233
    .line 234
    new-instance v1, Lbv0;

    .line 235
    .line 236
    invoke-direct {v1, v5, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 237
    .line 238
    .line 239
    new-instance v3, Lbv0;

    .line 240
    .line 241
    invoke-direct {v3, v7, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 242
    .line 243
    .line 244
    filled-new-array {v1, v3}, [Lbv0;

    .line 245
    .line 246
    .line 247
    move-result-object v0

    .line 248
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 249
    .line 250
    .line 251
    sget-object v0, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 252
    .line 253
    invoke-static {v0, v2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 254
    .line 255
    .line 256
    move-result-object v0

    .line 257
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 258
    .line 259
    .line 260
    new-instance v1, Lh;

    .line 261
    .line 262
    const/16 v2, 0x15

    .line 263
    .line 264
    invoke-direct {v1, v2, v0}, Lh;-><init>(ILjava/lang/Object;)V

    .line 265
    .line 266
    .line 267
    return-void
.end method

.method public constructor <init>(Lnd0;Lcg;Lvd0;Lmn0;)V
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
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p1, p0, Lcp;->a:Lnd0;

    .line 17
    .line 18
    iput-object p2, p0, Lcp;->b:Lcg;

    .line 19
    .line 20
    iput-object p3, p0, Lcp;->c:Lvd0;

    .line 21
    .line 22
    iput-object p4, p0, Lcp;->d:Lmn0;

    .line 23
    .line 24
    return-void
.end method

.method public static b(Lcp;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lzm;
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    and-int/lit8 v0, p8, 0x2

    .line 4
    .line 5
    const/4 v14, 0x0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    move-object v4, v14

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    move-object/from16 v4, p2

    .line 11
    .line 12
    :goto_0
    and-int/lit8 v0, p8, 0x4

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    move-object v5, v14

    .line 17
    goto :goto_1

    .line 18
    :cond_1
    move-object/from16 v5, p3

    .line 19
    .line 20
    :goto_1
    and-int/lit8 v0, p8, 0x8

    .line 21
    .line 22
    if-eqz v0, :cond_2

    .line 23
    .line 24
    move-object v6, v14

    .line 25
    goto :goto_2

    .line 26
    :cond_2
    move-object/from16 v6, p4

    .line 27
    .line 28
    :goto_2
    and-int/lit8 v0, p8, 0x10

    .line 29
    .line 30
    if-eqz v0, :cond_3

    .line 31
    .line 32
    move-object v7, v14

    .line 33
    goto :goto_3

    .line 34
    :cond_3
    move-object/from16 v7, p5

    .line 35
    .line 36
    :goto_3
    and-int/lit8 v0, p8, 0x20

    .line 37
    .line 38
    if-eqz v0, :cond_4

    .line 39
    .line 40
    move-object v8, v14

    .line 41
    goto :goto_4

    .line 42
    :cond_4
    move-object/from16 v8, p6

    .line 43
    .line 44
    :goto_4
    and-int/lit8 v0, p8, 0x40

    .line 45
    .line 46
    if-eqz v0, :cond_5

    .line 47
    .line 48
    move-object v9, v14

    .line 49
    goto :goto_5

    .line 50
    :cond_5
    move-object/from16 v9, p7

    .line 51
    .line 52
    :goto_5
    const-string v0, "Controller3A#update3A: cancelling previous request "

    .line 53
    .line 54
    iget-object v2, v1, Lcp;->a:Lnd0;

    .line 55
    .line 56
    iget-object v2, v2, Lnd0;->b:Lmd0;

    .line 57
    .line 58
    invoke-virtual {v2}, Lmd0;->d()Le11;

    .line 59
    .line 60
    .line 61
    move-result-object v2

    .line 62
    if-nez v2, :cond_6

    .line 63
    .line 64
    iget-object v2, v1, Lcp;->c:Lvd0;

    .line 65
    .line 66
    const/4 v12, 0x0

    .line 67
    const/16 v13, 0x380

    .line 68
    .line 69
    const/4 v10, 0x0

    .line 70
    const/4 v11, 0x0

    .line 71
    move-object/from16 v3, p1

    .line 72
    .line 73
    invoke-static/range {v2 .. v13}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 74
    .line 75
    .line 76
    iget-object v0, v1, Lcp;->a:Lnd0;

    .line 77
    .line 78
    iget-object v1, v1, Lcp;->c:Lvd0;

    .line 79
    .line 80
    invoke-virtual {v1}, Lvd0;->a()Ljava/util/LinkedHashMap;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    invoke-virtual {v0, v1}, Lnd0;->f(Ljava/util/LinkedHashMap;)V

    .line 85
    .line 86
    .line 87
    sget-object v0, Lcp;->n:Lzm;

    .line 88
    .line 89
    return-object v0

    .line 90
    :cond_6
    move-object/from16 v3, p1

    .line 91
    .line 92
    new-instance v2, Ljava/util/LinkedHashMap;

    .line 93
    .line 94
    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 95
    .line 96
    .line 97
    if-eqz v3, :cond_7

    .line 98
    .line 99
    iget v10, v3, Lz1;->a:I

    .line 100
    .line 101
    sget-object v11, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 102
    .line 103
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 107
    .line 108
    .line 109
    move-result-object v10

    .line 110
    invoke-static {v10}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 111
    .line 112
    .line 113
    move-result-object v10

    .line 114
    invoke-interface {v2, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v10

    .line 118
    check-cast v10, Ljava/util/List;

    .line 119
    .line 120
    :cond_7
    if-eqz v4, :cond_8

    .line 121
    .line 122
    iget v10, v4, La2;->a:I

    .line 123
    .line 124
    sget-object v11, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 125
    .line 126
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 127
    .line 128
    .line 129
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 130
    .line 131
    .line 132
    move-result-object v10

    .line 133
    invoke-static {v10}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 134
    .line 135
    .line 136
    move-result-object v10

    .line 137
    invoke-interface {v2, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v10

    .line 141
    check-cast v10, Ljava/util/List;

    .line 142
    .line 143
    :cond_8
    if-eqz v5, :cond_9

    .line 144
    .line 145
    iget v10, v5, Lr8;->a:I

    .line 146
    .line 147
    sget-object v11, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 148
    .line 149
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 150
    .line 151
    .line 152
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 153
    .line 154
    .line 155
    move-result-object v10

    .line 156
    invoke-static {v10}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 157
    .line 158
    .line 159
    move-result-object v10

    .line 160
    invoke-interface {v2, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v10

    .line 164
    check-cast v10, Ljava/util/List;

    .line 165
    .line 166
    :cond_9
    if-eqz v6, :cond_a

    .line 167
    .line 168
    iget v10, v6, Lp30;->a:I

    .line 169
    .line 170
    sget-object v11, Landroid/hardware/camera2/CaptureResult;->FLASH_MODE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 171
    .line 172
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 173
    .line 174
    .line 175
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 176
    .line 177
    .line 178
    move-result-object v10

    .line 179
    invoke-static {v10}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 180
    .line 181
    .line 182
    move-result-object v10

    .line 183
    invoke-interface {v2, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    move-result-object v10

    .line 187
    check-cast v10, Ljava/util/List;

    .line 188
    .line 189
    :cond_a
    new-instance v15, Lk21;

    .line 190
    .line 191
    invoke-static {v2}, Lbp0;->f(Ljava/util/LinkedHashMap;)Ljava/util/Map;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    new-instance v10, Lh;

    .line 196
    .line 197
    const/16 v11, 0x15

    .line 198
    .line 199
    invoke-direct {v10, v11, v2}, Lh;-><init>(ILjava/lang/Object;)V

    .line 200
    .line 201
    .line 202
    invoke-direct {v15, v10, v14, v14}, Lk21;-><init>(Ll90;Ljava/lang/Integer;Ljava/lang/Long;)V

    .line 203
    .line 204
    .line 205
    iget-object v2, v1, Lcp;->d:Lmn0;

    .line 206
    .line 207
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 208
    .line 209
    .line 210
    iget-object v2, v2, Lmn0;->V:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 211
    .line 212
    invoke-virtual {v2, v15}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 213
    .line 214
    .line 215
    iget-object v2, v1, Lcp;->c:Lvd0;

    .line 216
    .line 217
    const/4 v12, 0x0

    .line 218
    const/16 v13, 0x380

    .line 219
    .line 220
    const/4 v10, 0x0

    .line 221
    const/4 v11, 0x0

    .line 222
    invoke-static/range {v2 .. v13}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 223
    .line 224
    .line 225
    iget-object v2, v1, Lcp;->a:Lnd0;

    .line 226
    .line 227
    iget-object v3, v1, Lcp;->c:Lvd0;

    .line 228
    .line 229
    invoke-virtual {v3}, Lvd0;->a()Ljava/util/LinkedHashMap;

    .line 230
    .line 231
    .line 232
    move-result-object v3

    .line 233
    invoke-virtual {v2, v3}, Lnd0;->f(Ljava/util/LinkedHashMap;)V

    .line 234
    .line 235
    .line 236
    iget-object v2, v15, Lk21;->Y:Lzm;

    .line 237
    .line 238
    monitor-enter p0

    .line 239
    :try_start_0
    const-string v3, "CXCP"

    .line 240
    .line 241
    new-instance v4, Ljava/lang/StringBuilder;

    .line 242
    .line 243
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 244
    .line 245
    .line 246
    iget-object v0, v1, Lcp;->e:Lzm;

    .line 247
    .line 248
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 249
    .line 250
    .line 251
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v0

    .line 255
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 256
    .line 257
    .line 258
    iget-object v0, v1, Lcp;->e:Lzm;

    .line 259
    .line 260
    if-eqz v0, :cond_b

    .line 261
    .line 262
    const-string v3, "A newer call for 3A state update initiated."

    .line 263
    .line 264
    new-instance v4, Ljava/util/concurrent/CancellationException;

    .line 265
    .line 266
    invoke-direct {v4, v3}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 267
    .line 268
    .line 269
    invoke-virtual {v4, v14}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    .line 270
    .line 271
    .line 272
    invoke-virtual {v0, v4}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 273
    .line 274
    .line 275
    goto :goto_6

    .line 276
    :catchall_0
    move-exception v0

    .line 277
    goto :goto_7

    .line 278
    :cond_b
    :goto_6
    iput-object v2, v1, Lcp;->e:Lzm;

    .line 279
    .line 280
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 281
    .line 282
    monitor-exit p0

    .line 283
    return-object v2

    .line 284
    :goto_7
    monitor-exit p0

    .line 285
    throw v0
.end method


# virtual methods
.method public final a(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lxn0;Lxn0;Lz1;Ll90;ILjava/lang/Long;Ljava/lang/Long;Lap;)Ljava/lang/Object;
    .locals 44

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object/from16 v2, p6

    move/from16 v3, p9

    move-object/from16 v4, p12

    iget-object v5, v0, Lcp;->d:Lmn0;

    sget-object v6, Lkz;->V:Lkz;

    sget-object v7, Lcp;->n:Lzm;

    iget-object v8, v0, Lcp;->c:Lvd0;

    iget-object v9, v0, Lcp;->a:Lnd0;

    instance-of v10, v4, Lbp;

    if-eqz v10, :cond_0

    move-object v10, v4

    check-cast v10, Lbp;

    iget v11, v10, Lbp;->h0:I

    const/high16 v12, -0x80000000

    and-int v13, v11, v12

    if-eqz v13, :cond_0

    sub-int/2addr v11, v12

    iput v11, v10, Lbp;->h0:I

    goto :goto_0

    :cond_0
    new-instance v10, Lbp;

    invoke-direct {v10, v0, v4}, Lbp;-><init>(Lcp;Lap;)V

    :goto_0
    iget-object v4, v10, Lbp;->f0:Ljava/lang/Object;

    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v11

    .line 1
    iget v12, v10, Lbp;->h0:I

    const/4 v15, 0x1

    const-string v13, "CXCP"

    const/4 v14, 0x0

    if-eqz v12, :cond_2

    if-ne v12, v15, :cond_1

    iget v1, v10, Lbp;->e0:I

    iget-object v2, v10, Lbp;->d0:Lk21;

    iget-object v3, v10, Lbp;->c0:Lm01;

    iget-object v11, v10, Lbp;->b0:Ljava/lang/Long;

    iget-object v12, v10, Lbp;->a0:Lz1;

    iget-object v15, v10, Lbp;->Z:Lxn0;

    iget-object v10, v10, Lbp;->Y:Lxn0;

    invoke-static {v4}, Lkotlin/a;->b(Ljava/lang/Object;)V

    move-object/from16 v18, v6

    move-object/from16 v31, v7

    move-object v7, v12

    move-object v12, v2

    move-object v6, v4

    move-object v2, v15

    const/4 v15, 0x1

    move-object v4, v3

    move v3, v1

    goto/16 :goto_18

    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    return-object v14

    :cond_2
    invoke-static {v4}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 2
    new-instance v4, Lm01;

    .line 3
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    move-object/from16 v12, p5

    .line 4
    iput-object v12, v4, Lm01;->V:Ljava/lang/Object;

    .line 5
    sget-object v12, Lcg;->g:Lbg;

    iget-object v15, v0, Lcp;->b:Lcg;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v15}, Lbg;->a(Lcg;)Z

    move-result v12

    if-nez v12, :cond_3

    .line 6
    iput-object v14, v4, Lm01;->V:Ljava/lang/Object;

    :cond_3
    if-nez v1, :cond_4

    .line 7
    iget-object v12, v4, Lm01;->V:Ljava/lang/Object;

    if-nez v12, :cond_4

    if-nez v2, :cond_4

    .line 8
    new-instance v0, Lj21;

    const/4 v12, 0x0

    .line 9
    invoke-direct {v0, v12, v14}, Lj21;-><init>(ILy2;)V

    .line 10
    invoke-static {v0}, Lt82;->a(Ljava/lang/Object;)Lzm;

    move-result-object v0

    return-object v0

    :cond_4
    const/4 v12, 0x0

    .line 11
    iget-object v15, v0, Lcp;->c:Lvd0;

    const/16 v27, 0x0

    const/16 v28, 0x38f

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v22, p1

    move-object/from16 v23, p2

    move-object/from16 v24, p3

    move-object/from16 v17, v15

    invoke-static/range {v17 .. v28}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 12
    invoke-virtual {v8}, Lvd0;->a()Ljava/util/LinkedHashMap;

    move-result-object v15

    invoke-virtual {v9, v15}, Lnd0;->f(Ljava/util/LinkedHashMap;)V

    .line 13
    iget-object v15, v9, Lnd0;->b:Lmd0;

    .line 14
    invoke-virtual {v15}, Lmd0;->d()Le11;

    move-result-object v15

    if-nez v15, :cond_5

    :goto_1
    move-object/from16 v31, v7

    goto/16 :goto_25

    .line 15
    :cond_5
    iget-object v15, v4, Lm01;->V:Ljava/lang/Object;

    check-cast v15, Lxn0;

    const/4 v12, 0x3

    if-nez v15, :cond_6

    goto :goto_2

    .line 16
    :cond_6
    iget v15, v15, Lxn0;->a:I

    if-ne v15, v12, :cond_7

    .line 17
    const-string v15, "lock3A - sending a request to unlock af first."

    .line 18
    invoke-static {v13, v15}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    sget-object v15, Lcp;->m:Ljava/util/Map;

    invoke-virtual {v9, v15}, Lnd0;->e(Ljava/util/Map;)Z

    move-result v15

    if-nez v15, :cond_7

    goto :goto_1

    :cond_7
    :goto_2
    if-eqz v1, :cond_8

    .line 20
    iget v15, v1, Lxn0;->a:I

    const/4 v14, 0x1

    if-ne v15, v14, :cond_b

    goto :goto_3

    :cond_8
    const/4 v14, 0x1

    .line 21
    :goto_3
    iget-object v15, v4, Lm01;->V:Ljava/lang/Object;

    check-cast v15, Lxn0;

    if-eqz v15, :cond_9

    .line 22
    iget v15, v15, Lxn0;->a:I

    if-ne v15, v14, :cond_b

    :cond_9
    if-eqz v2, :cond_a

    .line 23
    iget v15, v2, Lxn0;->a:I

    if-ne v15, v14, :cond_b

    :cond_a
    move-object/from16 v18, v6

    move-object/from16 v31, v7

    move v15, v14

    move-object/from16 v7, p7

    move-object/from16 v14, p11

    goto/16 :goto_1b

    :cond_b
    if-nez p8, :cond_16

    if-eqz v1, :cond_d

    .line 24
    iget v15, v1, Lxn0;->a:I

    if-ne v15, v14, :cond_c

    goto :goto_4

    :cond_c
    move v15, v14

    goto :goto_5

    :cond_d
    :goto_4
    const/4 v15, 0x0

    .line 25
    :goto_5
    iget-object v12, v4, Lm01;->V:Ljava/lang/Object;

    check-cast v12, Lxn0;

    if-eqz v12, :cond_f

    .line 26
    iget v12, v12, Lxn0;->a:I

    if-ne v12, v14, :cond_e

    goto :goto_6

    :cond_e
    move v12, v14

    goto :goto_7

    :cond_f
    :goto_6
    const/4 v12, 0x0

    :goto_7
    move-object/from16 v18, v6

    if-eqz v2, :cond_11

    .line 27
    iget v6, v2, Lxn0;->a:I

    if-ne v6, v14, :cond_10

    goto :goto_8

    :cond_10
    const/4 v6, 0x1

    goto :goto_9

    :cond_11
    :goto_8
    const/4 v6, 0x0

    :goto_9
    if-nez v15, :cond_12

    if-nez v12, :cond_12

    if-nez v6, :cond_12

    move-object/from16 v14, v18

    goto :goto_b

    .line 28
    :cond_12
    new-instance v14, Ljava/util/LinkedHashMap;

    invoke-direct {v14}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz v15, :cond_13

    .line 29
    sget-object v15, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    move/from16 p2, v6

    sget-object v6, Lcp;->f:Ljava/util/List;

    invoke-interface {v14, v15, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_13
    move/from16 p2, v6

    :goto_a
    if-eqz p2, :cond_14

    .line 30
    sget-object v6, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    sget-object v15, Lcp;->g:Ljava/util/List;

    invoke-interface {v14, v6, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_14
    if-eqz v12, :cond_15

    .line 31
    sget-object v6, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    sget-object v12, Lcp;->h:Ljava/util/List;

    invoke-interface {v14, v6, v12}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    :cond_15
    :goto_b
    new-instance v6, Lh;

    const/16 v12, 0x15

    invoke-direct {v6, v12, v14}, Lh;-><init>(ILjava/lang/Object;)V

    goto :goto_c

    :cond_16
    move-object/from16 v18, v6

    move-object/from16 v6, p8

    .line 33
    :goto_c
    new-instance v12, Lk21;

    .line 34
    new-instance v14, Ljava/lang/Integer;

    invoke-direct {v14, v3}, Ljava/lang/Integer;-><init>(I)V

    move-object/from16 v15, p10

    .line 35
    invoke-direct {v12, v6, v14, v15}, Lk21;-><init>(Ll90;Ljava/lang/Integer;Ljava/lang/Long;)V

    .line 36
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    iget-object v6, v5, Lmn0;->V:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v6, v12}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    if-nez v1, :cond_17

    const/4 v14, 0x3

    goto :goto_d

    .line 38
    :cond_17
    iget v6, v1, Lxn0;->a:I

    const/4 v14, 0x3

    if-ne v6, v14, :cond_18

    .line 39
    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_e

    :cond_18
    :goto_d
    const/4 v6, 0x0

    :goto_e
    if-nez v2, :cond_19

    goto :goto_f

    .line 40
    :cond_19
    iget v15, v2, Lxn0;->a:I

    if-ne v15, v14, :cond_1a

    .line 41
    sget-object v14, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    goto :goto_10

    :cond_1a
    :goto_f
    const/4 v14, 0x0

    :goto_10
    if-nez v6, :cond_1c

    if-eqz v14, :cond_1b

    goto :goto_11

    :cond_1b
    move-object/from16 v31, v7

    goto :goto_12

    .line 42
    :cond_1c
    :goto_11
    new-instance v15, Ljava/lang/StringBuilder;

    move-object/from16 v31, v7

    const-string v7, "lock3A - setting aeLock="

    invoke-direct {v15, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, ", awbLock="

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 43
    invoke-static {v13, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 44
    iget-object v7, v0, Lcp;->c:Lvd0;

    const/16 v28, 0x0

    const/16 v30, 0x17f

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v27, v6

    move-object/from16 v19, v7

    move-object/from16 v29, v14

    invoke-static/range {v19 .. v30}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 45
    :goto_12
    invoke-virtual {v8}, Lvd0;->a()Ljava/util/LinkedHashMap;

    move-result-object v6

    invoke-virtual {v9, v6}, Lnd0;->f(Ljava/util/LinkedHashMap;)V

    .line 46
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "lock3A - waiting for"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 47
    const-string v7, ""

    if-eqz v1, :cond_1e

    .line 48
    iget v14, v1, Lxn0;->a:I

    const/4 v15, 0x1

    if-ne v14, v15, :cond_1d

    goto :goto_13

    .line 49
    :cond_1d
    const-string v14, " ae"

    goto :goto_14

    :cond_1e
    const/4 v15, 0x1

    :goto_13
    move-object v14, v7

    .line 50
    :goto_14
    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    iget-object v14, v4, Lm01;->V:Ljava/lang/Object;

    check-cast v14, Lxn0;

    if-eqz v14, :cond_20

    .line 52
    iget v14, v14, Lxn0;->a:I

    if-ne v14, v15, :cond_1f

    goto :goto_15

    .line 53
    :cond_1f
    const-string v14, " af"

    goto :goto_16

    :cond_20
    :goto_15
    move-object v14, v7

    .line 54
    :goto_16
    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v2, :cond_22

    .line 55
    iget v14, v2, Lxn0;->a:I

    if-ne v14, v15, :cond_21

    goto :goto_17

    .line 56
    :cond_21
    const-string v7, " awb"

    .line 57
    :cond_22
    :goto_17
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    const-string v7, " to converge before locking them."

    .line 59
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 60
    invoke-static {v13, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 61
    iget-object v6, v12, Lk21;->Y:Lzm;

    .line 62
    iput-object v1, v10, Lbp;->Y:Lxn0;

    iput-object v2, v10, Lbp;->Z:Lxn0;

    move-object/from16 v7, p7

    iput-object v7, v10, Lbp;->a0:Lz1;

    move-object/from16 v14, p11

    iput-object v14, v10, Lbp;->b0:Ljava/lang/Long;

    iput-object v4, v10, Lbp;->c0:Lm01;

    iput-object v12, v10, Lbp;->d0:Lk21;

    iput v3, v10, Lbp;->e0:I

    const/4 v15, 0x1

    iput v15, v10, Lbp;->h0:I

    invoke-virtual {v6, v10}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v6

    if-ne v6, v11, :cond_23

    return-object v11

    :cond_23
    move-object v10, v1

    move-object v11, v14

    .line 63
    :goto_18
    check-cast v6, Lj21;

    .line 64
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v14, "lock3A - converged at frame number="

    invoke-direct {v1, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    iget-object v14, v6, Lj21;->b:Ly2;

    if-eqz v14, :cond_24

    .line 66
    iget-object v14, v14, Ly2;->V:Landroid/hardware/camera2/CaptureResult;

    move-object/from16 p1, v2

    move/from16 p2, v3

    invoke-virtual {v14}, Landroid/hardware/camera2/CaptureResult;->getFrameNumber()J

    move-result-wide v2

    .line 67
    new-instance v14, Ljava/lang/Long;

    invoke-direct {v14, v2, v3}, Ljava/lang/Long;-><init>(J)V

    goto :goto_19

    :cond_24
    move-object/from16 p1, v2

    move/from16 p2, v3

    const/4 v14, 0x0

    .line 68
    :goto_19
    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", status="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    iget v2, v6, Lj21;->a:I

    .line 70
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v14, "Status(value="

    invoke-direct {v3, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x29

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 71
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 72
    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 73
    iget v1, v6, Lj21;->a:I

    if-nez v1, :cond_25

    move-object/from16 v2, p1

    move/from16 v3, p2

    :goto_1a
    move-object/from16 v20, v7

    goto :goto_1c

    .line 74
    :cond_25
    iget-object v0, v12, Lk21;->Y:Lzm;

    return-object v0

    :goto_1b
    move-object v10, v1

    move-object v11, v14

    goto :goto_1a

    .line 75
    :goto_1c
    iget-object v1, v4, Lm01;->V:Ljava/lang/Object;

    check-cast v1, Lxn0;

    .line 76
    new-instance v4, Ljava/lang/Integer;

    invoke-direct {v4, v3}, Ljava/lang/Integer;-><init>(I)V

    if-nez v10, :cond_26

    const/16 v40, 0x0

    goto :goto_1d

    .line 77
    :cond_26
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move-object/from16 v40, v3

    :goto_1d
    if-nez v2, :cond_27

    const/16 v42, 0x0

    goto :goto_1e

    .line 78
    :cond_27
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    move-object/from16 v42, v2

    :goto_1e
    if-eqz v40, :cond_28

    move v14, v15

    goto :goto_1f

    :cond_28
    const/4 v14, 0x0

    :goto_1f
    if-eqz v1, :cond_29

    move v2, v15

    goto :goto_20

    :cond_29
    const/4 v2, 0x0

    :goto_20
    if-eqz v42, :cond_2a

    goto :goto_21

    :cond_2a
    const/4 v15, 0x0

    :goto_21
    if-nez v14, :cond_2b

    if-nez v2, :cond_2b

    if-nez v15, :cond_2b

    move-object/from16 v6, v18

    goto :goto_22

    .line 79
    :cond_2b
    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz v14, :cond_2c

    .line 80
    sget-object v3, Landroid/hardware/camera2/CaptureResult;->CONTROL_AE_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    sget-object v7, Lcp;->i:Ljava/util/List;

    invoke-interface {v6, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2c
    if-eqz v2, :cond_2d

    .line 81
    sget-object v2, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    sget-object v3, Lcp;->k:Ljava/util/List;

    invoke-interface {v6, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2d
    if-eqz v15, :cond_2e

    .line 82
    sget-object v2, Landroid/hardware/camera2/CaptureResult;->CONTROL_AWB_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    sget-object v3, Lcp;->j:Ljava/util/List;

    invoke-interface {v6, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    :cond_2e
    :goto_22
    invoke-interface {v6}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2f

    .line 84
    new-instance v2, Lh;

    const/16 v12, 0x15

    invoke-direct {v2, v12, v6}, Lh;-><init>(ILjava/lang/Object;)V

    .line 85
    new-instance v3, Lk21;

    invoke-direct {v3, v2, v4, v11}, Lk21;-><init>(Ll90;Ljava/lang/Integer;Ljava/lang/Long;)V

    .line 86
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    iget-object v2, v5, Lmn0;->V:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object v2, v0, Lcp;->c:Lvd0;

    const/16 v41, 0x0

    const/16 v43, 0x17f

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    move-object/from16 v32, v2

    invoke-static/range {v32 .. v43}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    move-object/from16 v2, v40

    move-object/from16 v4, v42

    .line 89
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "lock3A - submitting request with aeLock="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " , awbLock="

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 90
    invoke-static {v13, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    invoke-virtual {v8}, Lvd0;->a()Ljava/util/LinkedHashMap;

    move-result-object v2

    invoke-virtual {v9, v2}, Lnd0;->f(Ljava/util/LinkedHashMap;)V

    .line 92
    iget-object v2, v3, Lk21;->Y:Lzm;

    goto :goto_23

    :cond_2f
    const/4 v2, 0x0

    :goto_23
    if-nez v1, :cond_30

    .line 93
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v2

    :cond_30
    if-eqz v20, :cond_31

    .line 94
    iget-object v1, v8, Lvd0;->a:Lm5;

    .line 95
    iget-object v1, v1, Lm5;->a:Ljava/lang/Object;

    .line 96
    check-cast v1, Lob1;

    .line 97
    iget-object v14, v1, Lob1;->a:Lz1;

    .line 98
    iget-object v1, v0, Lcp;->c:Lvd0;

    const/16 v29, 0x0

    const/16 v30, 0x3fe

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    move-object/from16 v19, v1

    invoke-static/range {v19 .. v30}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 99
    invoke-virtual {v8}, Lvd0;->a()Ljava/util/LinkedHashMap;

    move-result-object v1

    invoke-virtual {v9, v1}, Lnd0;->f(Ljava/util/LinkedHashMap;)V

    goto :goto_24

    :cond_31
    const/4 v14, 0x0

    .line 100
    :goto_24
    const-string v1, "lock3A - submitting a request to lock af."

    .line 101
    invoke-static {v13, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    sget-object v1, Lcp;->l:Ljava/util/Map;

    invoke-virtual {v9, v1}, Lnd0;->e(Ljava/util/Map;)Z

    move-result v1

    if-nez v1, :cond_32

    :goto_25
    return-object v31

    .line 103
    :cond_32
    iget-object v1, v0, Lcp;->c:Lvd0;

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v4, 0x0

    const/16 v5, 0x2ff

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    move-object/from16 p1, v1

    move-object/from16 p10, v3

    move-object/from16 p11, v4

    move/from16 p12, v5

    move-object/from16 p2, v6

    move-object/from16 p3, v7

    move-object/from16 p4, v10

    move-object/from16 p5, v11

    move-object/from16 p6, v12

    move-object/from16 p7, v13

    move-object/from16 p8, v15

    move-object/from16 p9, v16

    invoke-static/range {p1 .. p12}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    if-eqz v14, :cond_33

    .line 104
    iget-object v0, v0, Lcp;->c:Lvd0;

    const/4 v1, 0x0

    const/16 v3, 0x3fe

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object/from16 p0, v0

    move-object/from16 p10, v1

    move/from16 p11, v3

    move-object/from16 p2, v4

    move-object/from16 p3, v5

    move-object/from16 p4, v6

    move-object/from16 p5, v7

    move-object/from16 p6, v10

    move-object/from16 p7, v11

    move-object/from16 p8, v12

    move-object/from16 p9, v13

    move-object/from16 p1, v14

    invoke-static/range {p0 .. p11}, Lvd0;->b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V

    .line 105
    invoke-virtual {v8}, Lvd0;->a()Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-virtual {v9, v0}, Lnd0;->f(Ljava/util/LinkedHashMap;)V

    .line 106
    :cond_33
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v2
.end method
