.class public final Ltc;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lly0;

.field public final b:Log1;

.field public final c:Lyc;

.field public final d:Lly0;

.field public final e:Lwo;

.field public final f:Ljava/lang/Object;

.field public g:Ljava/util/ArrayList;

.field public final h:Ljava/util/LinkedHashMap;

.field public final i:Ljava/util/LinkedHashMap;

.field public final j:I

.field public final k:Le01;

.field public final l:Lcf1;


# direct methods
.method public constructor <init>(Lly0;Log1;Landroid/content/Context;Landroid/content/pm/PackageManager;Lyc;Lly0;Lpg;Lsi0;)V
    .locals 6

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Ltc;->a:Lly0;

    .line 26
    .line 27
    iput-object p2, p0, Ltc;->b:Log1;

    .line 28
    .line 29
    iput-object p5, p0, Ltc;->c:Lyc;

    .line 30
    .line 31
    iput-object p6, p0, Ltc;->d:Lly0;

    .line 32
    .line 33
    new-instance p1, Lod1;

    .line 34
    .line 35
    invoke-direct {p1, p8}, Lui0;-><init>(Lsi0;)V

    .line 36
    .line 37
    .line 38
    iget-object p2, p2, Log1;->f:Lr00;

    .line 39
    .line 40
    invoke-static {p1, p2}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    new-instance p2, Lpp;

    .line 45
    .line 46
    const-string p3, "Camera2DeviceCache"

    .line 47
    .line 48
    invoke-direct {p2, p3}, Lpp;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    invoke-interface {p1, p2}, Lkp;->l(Lkp;)Lkp;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-static {p1}, Lu92;->a(Lkp;)Lwo;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    iput-object p1, p0, Ltc;->e:Lwo;

    .line 60
    .line 61
    new-instance p2, Ljava/lang/Object;

    .line 62
    .line 63
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 64
    .line 65
    .line 66
    iput-object p2, p0, Ltc;->f:Ljava/lang/Object;

    .line 67
    .line 68
    new-instance p2, Ljava/util/LinkedHashMap;

    .line 69
    .line 70
    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 71
    .line 72
    .line 73
    iput-object p2, p0, Ltc;->h:Ljava/util/LinkedHashMap;

    .line 74
    .line 75
    new-instance p2, Ljava/util/LinkedHashMap;

    .line 76
    .line 77
    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 78
    .line 79
    .line 80
    iput-object p2, p0, Ltc;->i:Ljava/util/LinkedHashMap;

    .line 81
    .line 82
    const-string p2, "android.hardware.camera"

    .line 83
    .line 84
    invoke-virtual {p4, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 85
    .line 86
    .line 87
    move-result p2

    .line 88
    const-string p3, "android.hardware.camera.front"

    .line 89
    .line 90
    invoke-virtual {p4, p3}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 91
    .line 92
    .line 93
    move-result p3

    .line 94
    if-eqz p3, :cond_0

    .line 95
    .line 96
    add-int/lit8 p2, p2, 0x1

    .line 97
    .line 98
    :cond_0
    iput p2, p0, Ltc;->j:I

    .line 99
    .line 100
    new-instance p3, Ljava/lang/StringBuilder;

    .line 101
    .line 102
    const-string p4, "Camera2DeviceCache: Expected minimum camera count = "

    .line 103
    .line 104
    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 108
    .line 109
    .line 110
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p2

    .line 114
    const-string p3, "CXCP"

    .line 115
    .line 116
    invoke-static {p3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    .line 118
    .line 119
    sget-object p2, Lmg;->SCOPE:Lmg;

    .line 120
    .line 121
    new-instance p3, Ls5;

    .line 122
    .line 123
    const/4 p4, 0x1

    .line 124
    invoke-direct {p3, p4, p0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {p7, p2, p3}, Lpg;->a(Lmg;Ljava/lang/Runnable;)V

    .line 128
    .line 129
    .line 130
    new-instance p2, Leb;

    .line 131
    .line 132
    const/4 p3, 0x3

    .line 133
    const/4 v4, 0x0

    .line 134
    invoke-direct {p2, p0, v4, p3}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 135
    .line 136
    .line 137
    new-instance p3, Lcb;

    .line 138
    .line 139
    sget-object p5, Ly9;->SUSPEND:Ly9;

    .line 140
    .line 141
    sget-object p6, Lhz;->V:Lhz;

    .line 142
    .line 143
    const/4 p7, -0x2

    .line 144
    invoke-direct {p3, p2, p6, p7, p5}, Lcb;-><init>(Lz90;Lkp;ILy9;)V

    .line 145
    .line 146
    .line 147
    invoke-static {p3}, Lbt1;->a(Lq30;)Lq30;

    .line 148
    .line 149
    .line 150
    move-result-object p2

    .line 151
    new-instance v1, Lnb1;

    .line 152
    .line 153
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 154
    .line 155
    .line 156
    sget-object p3, Llk;->h:Lkk;

    .line 157
    .line 158
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 159
    .line 160
    .line 161
    sget p3, Lkk;->b:I

    .line 162
    .line 163
    if-ge p4, p3, :cond_1

    .line 164
    .line 165
    goto :goto_0

    .line 166
    :cond_1
    move p3, p4

    .line 167
    :goto_0
    sub-int/2addr p3, p4

    .line 168
    instance-of p8, p2, Lmk;

    .line 169
    .line 170
    if-eqz p8, :cond_5

    .line 171
    .line 172
    move-object p8, p2

    .line 173
    check-cast p8, Lmk;

    .line 174
    .line 175
    iget-object v0, p8, Lmk;->X:Ly9;

    .line 176
    .line 177
    invoke-virtual {p8}, Lmk;->c()Lq30;

    .line 178
    .line 179
    .line 180
    move-result-object v2

    .line 181
    if-eqz v2, :cond_5

    .line 182
    .line 183
    new-instance p2, Lct;

    .line 184
    .line 185
    iget p6, p8, Lmk;->W:I

    .line 186
    .line 187
    const/4 v3, -0x3

    .line 188
    if-eq p6, v3, :cond_2

    .line 189
    .line 190
    if-eq p6, p7, :cond_2

    .line 191
    .line 192
    if-eqz p6, :cond_2

    .line 193
    .line 194
    move p3, p6

    .line 195
    goto :goto_1

    .line 196
    :cond_2
    const/4 p7, 0x0

    .line 197
    if-ne v0, p5, :cond_3

    .line 198
    .line 199
    if-nez p6, :cond_4

    .line 200
    .line 201
    :cond_3
    move p3, p7

    .line 202
    :cond_4
    :goto_1
    iget-object p5, p8, Lmk;->V:Lkp;

    .line 203
    .line 204
    invoke-direct {p2, p3, v0, p5, v2}, Lct;-><init>(ILy9;Lkp;Lq30;)V

    .line 205
    .line 206
    .line 207
    goto :goto_2

    .line 208
    :cond_5
    new-instance p7, Lct;

    .line 209
    .line 210
    invoke-direct {p7, p3, p5, p6, p2}, Lct;-><init>(ILy9;Lkp;Lq30;)V

    .line 211
    .line 212
    .line 213
    move-object p2, p7

    .line 214
    :goto_2
    iget-object p3, p2, Lct;->X:Ljava/lang/Object;

    .line 215
    .line 216
    check-cast p3, Ly9;

    .line 217
    .line 218
    iget p5, p2, Lct;->V:I

    .line 219
    .line 220
    invoke-static {p4, p5, p3}, Lfu1;->a(IILy9;)Lv61;

    .line 221
    .line 222
    .line 223
    move-result-object v3

    .line 224
    iget-object p3, p2, Lct;->Y:Ljava/lang/Object;

    .line 225
    .line 226
    check-cast p3, Lkp;

    .line 227
    .line 228
    iget-object p2, p2, Lct;->W:Ljava/lang/Object;

    .line 229
    .line 230
    move-object v2, p2

    .line 231
    check-cast v2, Lq30;

    .line 232
    .line 233
    sget-object p2, Lf91;->a:Lo00;

    .line 234
    .line 235
    invoke-virtual {v1, p2}, Lnb1;->equals(Ljava/lang/Object;)Z

    .line 236
    .line 237
    .line 238
    move-result p2

    .line 239
    if-eqz p2, :cond_6

    .line 240
    .line 241
    sget-object p2, Lxp;->DEFAULT:Lxp;

    .line 242
    .line 243
    goto :goto_3

    .line 244
    :cond_6
    sget-object p2, Lxp;->UNDISPATCHED:Lxp;

    .line 245
    .line 246
    :goto_3
    new-instance v0, Llb;

    .line 247
    .line 248
    const/16 v5, 0xa

    .line 249
    .line 250
    invoke-direct/range {v0 .. v5}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 251
    .line 252
    .line 253
    invoke-static {p1, p3}, Lm92;->b(Lup;Lkp;)Lkp;

    .line 254
    .line 255
    .line 256
    move-result-object p1

    .line 257
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 258
    .line 259
    .line 260
    sget-object p3, Lxp;->LAZY:Lxp;

    .line 261
    .line 262
    if-ne p2, p3, :cond_7

    .line 263
    .line 264
    new-instance p3, Ltk0;

    .line 265
    .line 266
    invoke-direct {p3, p1, v0}, Ltk0;-><init>(Lkp;Lz90;)V

    .line 267
    .line 268
    .line 269
    goto :goto_4

    .line 270
    :cond_7
    new-instance p3, Lib1;

    .line 271
    .line 272
    invoke-direct {p3, p1, p4}, Lj;-><init>(Lkp;Z)V

    .line 273
    .line 274
    .line 275
    :goto_4
    invoke-virtual {p3, p2, p3, v0}, Lj;->h0(Lxp;Lj;Lz90;)V

    .line 276
    .line 277
    .line 278
    new-instance p1, Le01;

    .line 279
    .line 280
    invoke-direct {p1, v3, p3}, Le01;-><init>(Lv61;Lib1;)V

    .line 281
    .line 282
    .line 283
    iput-object p1, p0, Ltc;->k:Le01;

    .line 284
    .line 285
    new-instance p1, Ly1;

    .line 286
    .line 287
    const/4 p2, 0x2

    .line 288
    invoke-direct {p1, p2, p0}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 289
    .line 290
    .line 291
    new-instance p2, Lcf1;

    .line 292
    .line 293
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 294
    .line 295
    .line 296
    iput-object p2, p0, Ltc;->l:Lcf1;

    .line 297
    .line 298
    return-void
.end method

.method public static e(Lzx0;Ljava/util/ArrayList;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "Emitting camera ID list: "

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    const-string v1, "CXCP"

    .line 16
    .line 17
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    invoke-static {p0, p1}, Lny1;->a(Lm51;Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    instance-of p0, p0, Lvk;

    .line 25
    .line 26
    if-eqz p0, :cond_0

    .line 27
    .line 28
    new-instance p0, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    const-string v0, "Failed to send camera ID list: "

    .line 31
    .line 32
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    const/16 p1, 0x21

    .line 39
    .line 40
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Lap;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p2, Lqc;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lqc;

    .line 7
    .line 8
    iget v1, v0, Lqc;->c0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lqc;->c0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lqc;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lqc;-><init>(Ltc;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lqc;->a0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lqc;->c0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x1

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    if-ne v2, v4, :cond_1

    .line 38
    .line 39
    iget-object p1, v0, Lqc;->Z:Lov;

    .line 40
    .line 41
    iget-object v0, v0, Lqc;->Y:Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    move-object v2, p1

    .line 47
    move-object p1, v0

    .line 48
    goto :goto_2

    .line 49
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-object v3

    .line 55
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 59
    .line 60
    const/16 v2, 0x23

    .line 61
    .line 62
    if-ge p2, v2, :cond_3

    .line 63
    .line 64
    return-object v3

    .line 65
    :cond_3
    iget-object p2, p0, Ltc;->f:Ljava/lang/Object;

    .line 66
    .line 67
    monitor-enter p2

    .line 68
    :try_start_0
    iget-object v2, p0, Ltc;->h:Ljava/util/LinkedHashMap;

    .line 69
    .line 70
    new-instance v5, Lqf;

    .line 71
    .line 72
    invoke-direct {v5, p1}, Lqf;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v2, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v6

    .line 79
    if-nez v6, :cond_4

    .line 80
    .line 81
    iget-object v6, p0, Ltc;->e:Lwo;

    .line 82
    .line 83
    iget-object v7, p0, Ltc;->b:Log1;

    .line 84
    .line 85
    iget-object v7, v7, Log1;->d:Lr00;

    .line 86
    .line 87
    new-instance v8, Lrc;

    .line 88
    .line 89
    const/4 v9, 0x0

    .line 90
    invoke-direct {v8, p1, p0, v3, v9}, Lrc;-><init>(Ljava/lang/String;Ltc;Lkotlin/coroutines/Continuation;I)V

    .line 91
    .line 92
    .line 93
    const/4 v9, 0x2

    .line 94
    invoke-static {v6, v7, v3, v8, v9}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 95
    .line 96
    .line 97
    move-result-object v6

    .line 98
    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    goto :goto_1

    .line 102
    :catchall_0
    move-exception p0

    .line 103
    goto :goto_3

    .line 104
    :cond_4
    :goto_1
    move-object v2, v6

    .line 105
    check-cast v2, Lov;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 106
    .line 107
    monitor-exit p2

    .line 108
    iput-object p1, v0, Lqc;->Y:Ljava/lang/String;

    .line 109
    .line 110
    iput-object v2, v0, Lqc;->Z:Lov;

    .line 111
    .line 112
    iput v4, v0, Lqc;->c0:I

    .line 113
    .line 114
    invoke-interface {v2, v0}, Lov;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p2

    .line 118
    if-ne p2, v1, :cond_5

    .line 119
    .line 120
    return-object v1

    .line 121
    :cond_5
    :goto_2
    check-cast p2, Lb2;

    .line 122
    .line 123
    if-nez p2, :cond_6

    .line 124
    .line 125
    const-string v0, "CXCP"

    .line 126
    .line 127
    new-instance v1, Ljava/lang/StringBuilder;

    .line 128
    .line 129
    const-string v3, "Removing null CameraDeviceSetupCompat from cache for "

    .line 130
    .line 131
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    invoke-static {p1}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object v3

    .line 138
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 146
    .line 147
    .line 148
    iget-object v0, p0, Ltc;->f:Ljava/lang/Object;

    .line 149
    .line 150
    monitor-enter v0

    .line 151
    :try_start_1
    iget-object p0, p0, Ltc;->h:Ljava/util/LinkedHashMap;

    .line 152
    .line 153
    new-instance v1, Lqf;

    .line 154
    .line 155
    invoke-direct {v1, p1}, Lqf;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    invoke-interface {p0, v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 159
    .line 160
    .line 161
    monitor-exit v0

    .line 162
    return-object p2

    .line 163
    :catchall_1
    move-exception p0

    .line 164
    monitor-exit v0

    .line 165
    throw p0

    .line 166
    :cond_6
    return-object p2

    .line 167
    :goto_3
    monitor-exit p2

    .line 168
    throw p0
.end method

.method public final b(Ljava/lang/String;Lap;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p2, Lsc;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lsc;

    .line 7
    .line 8
    iget v1, v0, Lsc;->c0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lsc;->c0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lsc;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lsc;-><init>(Ltc;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lsc;->a0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lsc;->c0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x1

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    if-ne v2, v4, :cond_1

    .line 38
    .line 39
    iget-object p1, v0, Lsc;->Z:Lov;

    .line 40
    .line 41
    iget-object v0, v0, Lsc;->Y:Ljava/lang/String;

    .line 42
    .line 43
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    move-object v2, p1

    .line 47
    move-object p1, v0

    .line 48
    goto :goto_2

    .line 49
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-object v3

    .line 55
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    iget-object p2, p0, Ltc;->f:Ljava/lang/Object;

    .line 59
    .line 60
    monitor-enter p2

    .line 61
    :try_start_0
    iget-object v2, p0, Ltc;->i:Ljava/util/LinkedHashMap;

    .line 62
    .line 63
    new-instance v5, Lqf;

    .line 64
    .line 65
    invoke-direct {v5, p1}, Lqf;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v2, v5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    if-nez v6, :cond_3

    .line 73
    .line 74
    iget-object v6, p0, Ltc;->e:Lwo;

    .line 75
    .line 76
    iget-object v7, p0, Ltc;->b:Log1;

    .line 77
    .line 78
    iget-object v7, v7, Log1;->d:Lr00;

    .line 79
    .line 80
    new-instance v8, Lrc;

    .line 81
    .line 82
    invoke-direct {v8, p1, p0, v3, v4}, Lrc;-><init>(Ljava/lang/String;Ltc;Lkotlin/coroutines/Continuation;I)V

    .line 83
    .line 84
    .line 85
    const/4 v9, 0x2

    .line 86
    invoke-static {v6, v7, v3, v8, v9}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 87
    .line 88
    .line 89
    move-result-object v6

    .line 90
    invoke-interface {v2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    goto :goto_1

    .line 94
    :catchall_0
    move-exception p0

    .line 95
    goto :goto_3

    .line 96
    :cond_3
    :goto_1
    move-object v2, v6

    .line 97
    check-cast v2, Lov;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 98
    .line 99
    monitor-exit p2

    .line 100
    iput-object p1, v0, Lsc;->Y:Ljava/lang/String;

    .line 101
    .line 102
    iput-object v2, v0, Lsc;->Z:Lov;

    .line 103
    .line 104
    iput v4, v0, Lsc;->c0:I

    .line 105
    .line 106
    invoke-interface {v2, v0}, Lov;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    if-ne p2, v1, :cond_4

    .line 111
    .line 112
    return-object v1

    .line 113
    :cond_4
    :goto_2
    check-cast p2, Lxc;

    .line 114
    .line 115
    if-nez p2, :cond_5

    .line 116
    .line 117
    const-string v0, "CXCP"

    .line 118
    .line 119
    new-instance v1, Ljava/lang/StringBuilder;

    .line 120
    .line 121
    const-string v3, "Removing null camera2DeviceSetupWrapper from cache for "

    .line 122
    .line 123
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    invoke-static {p1}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v3

    .line 130
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v1

    .line 137
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    .line 139
    .line 140
    iget-object v0, p0, Ltc;->f:Ljava/lang/Object;

    .line 141
    .line 142
    monitor-enter v0

    .line 143
    :try_start_1
    iget-object p0, p0, Ltc;->i:Ljava/util/LinkedHashMap;

    .line 144
    .line 145
    new-instance v1, Lqf;

    .line 146
    .line 147
    invoke-direct {v1, p1}, Lqf;-><init>(Ljava/lang/String;)V

    .line 148
    .line 149
    .line 150
    invoke-interface {p0, v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 151
    .line 152
    .line 153
    monitor-exit v0

    .line 154
    return-object p2

    .line 155
    :catchall_1
    move-exception p0

    .line 156
    monitor-exit v0

    .line 157
    throw p0

    .line 158
    :cond_5
    return-object p2

    .line 159
    :goto_3
    monitor-exit p2

    .line 160
    throw p0
.end method

.method public final c(Lzx0;Ljava/lang/String;Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Ltc;->f:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Ltc;->g:Ljava/util/ArrayList;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    .line 6
    monitor-exit v0

    .line 7
    const/4 v0, 0x0

    .line 8
    const/4 v2, 0x1

    .line 9
    const/4 v3, 0x0

    .line 10
    if-ne p3, v2, :cond_3

    .line 11
    .line 12
    if-eqz v1, :cond_2

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result p3

    .line 18
    if-eqz p3, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 22
    .line 23
    .line 24
    move-result p3

    .line 25
    :cond_1
    if-ge v0, p3, :cond_2

    .line 26
    .line 27
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    add-int/lit8 v0, v0, 0x1

    .line 32
    .line 33
    check-cast v2, Lqf;

    .line 34
    .line 35
    iget-object v2, v2, Lqf;->a:Ljava/lang/String;

    .line 36
    .line 37
    invoke-static {v2, p2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-eqz v2, :cond_1

    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_2
    :goto_0
    const-string p3, "CXCP"

    .line 45
    .line 46
    new-instance v0, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    const-string v2, "New camera "

    .line 49
    .line 50
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string p2, " detected"

    .line 57
    .line 58
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p2

    .line 65
    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    .line 67
    .line 68
    invoke-virtual {p0}, Ltc;->d()Ljava/util/ArrayList;

    .line 69
    .line 70
    .line 71
    move-result-object v3

    .line 72
    goto :goto_1

    .line 73
    :cond_3
    if-nez p3, :cond_b

    .line 74
    .line 75
    if-eqz v1, :cond_6

    .line 76
    .line 77
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 78
    .line 79
    .line 80
    move-result p3

    .line 81
    if-eqz p3, :cond_4

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_4
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 85
    .line 86
    .line 87
    move-result p3

    .line 88
    :cond_5
    if-ge v0, p3, :cond_7

    .line 89
    .line 90
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v2

    .line 94
    add-int/lit8 v0, v0, 0x1

    .line 95
    .line 96
    check-cast v2, Lqf;

    .line 97
    .line 98
    iget-object v2, v2, Lqf;->a:Ljava/lang/String;

    .line 99
    .line 100
    invoke-static {v2, p2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v2

    .line 104
    if-eqz v2, :cond_5

    .line 105
    .line 106
    :cond_6
    const-string p3, "CXCP"

    .line 107
    .line 108
    new-instance v0, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    const-string v2, "Unavailable camera "

    .line 111
    .line 112
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    const-string p2, " detected"

    .line 119
    .line 120
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object p2

    .line 127
    invoke-static {p3, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0}, Ltc;->d()Ljava/util/ArrayList;

    .line 131
    .line 132
    .line 133
    move-result-object v3

    .line 134
    :cond_7
    :goto_1
    if-eqz v3, :cond_9

    .line 135
    .line 136
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 137
    .line 138
    .line 139
    move-result p2

    .line 140
    iget p0, p0, Ltc;->j:I

    .line 141
    .line 142
    if-lt p2, p0, :cond_8

    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_8
    if-nez v1, :cond_9

    .line 146
    .line 147
    :goto_2
    move-object v1, v3

    .line 148
    :cond_9
    if-eqz v1, :cond_a

    .line 149
    .line 150
    invoke-static {p1, v1}, Ltc;->e(Lzx0;Ljava/util/ArrayList;)V

    .line 151
    .line 152
    .line 153
    :cond_a
    return-void

    .line 154
    :cond_b
    invoke-static {}, Lb5;->m()V

    .line 155
    .line 156
    .line 157
    return-void

    .line 158
    :catchall_0
    move-exception p0

    .line 159
    monitor-exit v0

    .line 160
    throw p0
.end method

.method public final d()Ljava/util/ArrayList;
    .locals 6

    .line 1
    iget-object v0, p0, Ltc;->a:Lly0;

    .line 2
    .line 3
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    :try_start_0
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Landroid/hardware/camera2/CameraAccessException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    .line 15
    .line 16
    .line 17
    new-instance v1, Ljava/util/ArrayList;

    .line 18
    .line 19
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 20
    .line 21
    .line 22
    array-length v2, v0

    .line 23
    const/4 v3, 0x0

    .line 24
    :goto_0
    if-ge v3, v2, :cond_0

    .line 25
    .line 26
    aget-object v4, v0, v3

    .line 27
    .line 28
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    invoke-static {v4}, Lqf;->a(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    new-instance v5, Lqf;

    .line 35
    .line 36
    invoke-direct {v5, v4}, Lqf;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    add-int/lit8 v3, v3, 0x1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    iget v2, p0, Ltc;->j:I

    .line 50
    .line 51
    if-lt v0, v2, :cond_1

    .line 52
    .line 53
    iget-object v0, p0, Ltc;->f:Ljava/lang/Object;

    .line 54
    .line 55
    monitor-enter v0

    .line 56
    :try_start_1
    iput-object v1, p0, Ltc;->g:Ljava/util/ArrayList;

    .line 57
    .line 58
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    .line 60
    monitor-exit v0

    .line 61
    const-string p0, "CXCP"

    .line 62
    .line 63
    new-instance v0, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    const-string v2, "Loaded CameraIdList "

    .line 66
    .line 67
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object v0

    .line 77
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    return-object v1

    .line 81
    :catchall_0
    move-exception p0

    .line 82
    monitor-exit v0

    .line 83
    throw p0

    .line 84
    :cond_1
    const-string p0, "CXCP"

    .line 85
    .line 86
    new-instance v0, Ljava/lang/StringBuilder;

    .line 87
    .line 88
    const-string v2, "Failed to query camera ID list: Invalid list returned: "

    .line 89
    .line 90
    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    const/16 v2, 0x2e

    .line 97
    .line 98
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    return-object v1

    .line 109
    :catch_0
    move-exception p0

    .line 110
    goto :goto_1

    .line 111
    :catch_1
    move-exception p0

    .line 112
    goto :goto_2

    .line 113
    :catch_2
    move-exception p0

    .line 114
    goto :goto_3

    .line 115
    :goto_1
    const-string v0, "CXCP"

    .line 116
    .line 117
    const-string v2, "Failed to query CameraManager#getCameraIdList!Null was returned by framework."

    .line 118
    .line 119
    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 120
    .line 121
    .line 122
    return-object v1

    .line 123
    :goto_2
    const-string v0, "CXCP"

    .line 124
    .line 125
    const-string v2, "Failed to query CameraManager#getCameraIdList!Unexpected ArrayIndexOutOfBoundsException thrown by framework."

    .line 126
    .line 127
    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 128
    .line 129
    .line 130
    return-object v1

    .line 131
    :goto_3
    const-string v0, "CXCP"

    .line 132
    .line 133
    const-string v2, "Failed to query CameraManager#getCameraIdList!"

    .line 134
    .line 135
    invoke-static {v0, v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 136
    .line 137
    .line 138
    return-object v1
.end method
