.class public final Lfh1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ldj1;


# instance fields
.field public final a:Lpb1;

.field public b:Lkj1;

.field public final c:Z

.field public d:Leh1;

.field public final e:Lyr0;

.field public final f:Z

.field public final g:I

.field public final h:Lyr0;

.field public i:Lzm;

.field public j:Lzm;


# direct methods
.method public constructor <init>(Lig;Lpb1;Lnk1;)V
    .locals 4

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
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p2, p0, Lfh1;->a:Lpb1;

    .line 14
    .line 15
    invoke-static {p1}, Lsc2;->a(Lig;)Z

    .line 16
    .line 17
    .line 18
    move-result p2

    .line 19
    iput-boolean p2, p0, Lfh1;->c:Z

    .line 20
    .line 21
    new-instance p2, Lyr0;

    .line 22
    .line 23
    const/4 p3, 0x0

    .line 24
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-direct {p2, v0}, Lyr0;-><init>(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    iput-object p2, p0, Lfh1;->e:Lyr0;

    .line 32
    .line 33
    sget-object p2, Lcg;->g:Lbg;

    .line 34
    .line 35
    iget-object p1, p1, Lig;->b:Lcg;

    .line 36
    .line 37
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 44
    .line 45
    const/4 v0, 0x1

    .line 46
    const/16 v1, 0x23

    .line 47
    .line 48
    if-lt p2, v1, :cond_0

    .line 49
    .line 50
    invoke-static {}, Lu3;->q()Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 51
    .line 52
    .line 53
    move-result-object v2

    .line 54
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    move-object v3, p1

    .line 58
    check-cast v3, Lfc;

    .line 59
    .line 60
    invoke-virtual {v3, v2}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v2

    .line 64
    check-cast v2, Ljava/lang/Integer;

    .line 65
    .line 66
    if-eqz v2, :cond_0

    .line 67
    .line 68
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 69
    .line 70
    .line 71
    move-result v2

    .line 72
    if-le v2, v0, :cond_0

    .line 73
    .line 74
    move p3, v0

    .line 75
    :cond_0
    iput-boolean p3, p0, Lfh1;->f:Z

    .line 76
    .line 77
    if-lt p2, v1, :cond_1

    .line 78
    .line 79
    invoke-static {}, Lu3;->b()Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 80
    .line 81
    .line 82
    move-result-object p3

    .line 83
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 84
    .line 85
    .line 86
    move-object v2, p1

    .line 87
    check-cast v2, Lfc;

    .line 88
    .line 89
    invoke-virtual {v2, p3}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p3

    .line 93
    check-cast p3, Ljava/lang/Integer;

    .line 94
    .line 95
    if-eqz p3, :cond_1

    .line 96
    .line 97
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 98
    .line 99
    .line 100
    move-result v0

    .line 101
    :cond_1
    iput v0, p0, Lfh1;->g:I

    .line 102
    .line 103
    if-lt p2, v1, :cond_2

    .line 104
    .line 105
    invoke-static {}, Lu3;->q()Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 106
    .line 107
    .line 108
    move-result-object p2

    .line 109
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 110
    .line 111
    .line 112
    check-cast p1, Lfc;

    .line 113
    .line 114
    invoke-virtual {p1, p2}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    check-cast p1, Ljava/lang/Integer;

    .line 119
    .line 120
    :cond_2
    new-instance p1, Lyr0;

    .line 121
    .line 122
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 123
    .line 124
    .line 125
    move-result-object p2

    .line 126
    invoke-direct {p1, p2}, Lyr0;-><init>(Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    iput-object p1, p0, Lfh1;->h:Lyr0;

    .line 130
    .line 131
    return-void
.end method

.method public static a(Lfh1;ZI)Lzm;
    .locals 8

    .line 1
    and-int/lit8 p2, p2, 0x2

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    const/4 v1, 0x0

    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    move p2, v0

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    move p2, v1

    .line 10
    :goto_0
    iget-object v2, p0, Lfh1;->a:Lpb1;

    .line 11
    .line 12
    const-string v3, "CXCP"

    .line 13
    .line 14
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    if-eqz v4, :cond_1

    .line 19
    .line 20
    new-instance v4, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    const-string v5, "TorchControl#setTorchAsync: torch mode = "

    .line 23
    .line 24
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    new-instance v5, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const-string v6, "TorchMode(value="

    .line 30
    .line 31
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    const/16 v6, 0x29

    .line 38
    .line 39
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    :cond_1
    new-instance v4, Lzm;

    .line 57
    .line 58
    invoke-direct {v4}, Lzm;-><init>()V

    .line 59
    .line 60
    .line 61
    iget-boolean v5, p0, Lfh1;->c:Z

    .line 62
    .line 63
    if-nez v5, :cond_2

    .line 64
    .line 65
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 66
    .line 67
    const-string p1, "No flash unit"

    .line 68
    .line 69
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v4, p0}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 73
    .line 74
    .line 75
    goto/16 :goto_5

    .line 76
    .line 77
    :cond_2
    iget-object v5, p0, Lfh1;->b:Lkj1;

    .line 78
    .line 79
    if-eqz v5, :cond_c

    .line 80
    .line 81
    invoke-virtual {p0, p1}, Lfh1;->c(I)V

    .line 82
    .line 83
    .line 84
    iget-object v6, p0, Lfh1;->i:Lzm;

    .line 85
    .line 86
    const/4 v7, 0x0

    .line 87
    if-eqz p2, :cond_4

    .line 88
    .line 89
    if-eqz v6, :cond_3

    .line 90
    .line 91
    const-string p2, "There is a new enableTorch being set"

    .line 92
    .line 93
    invoke-static {v6, p2}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    :cond_3
    iput-object v7, p0, Lfh1;->i:Lzm;

    .line 97
    .line 98
    goto :goto_1

    .line 99
    :cond_4
    if-eqz v6, :cond_5

    .line 100
    .line 101
    invoke-static {v4, v6}, Lh92;->b(Lov;Lzm;)V

    .line 102
    .line 103
    .line 104
    :cond_5
    :goto_1
    iput-object v4, p0, Lfh1;->i:Lzm;

    .line 105
    .line 106
    if-eqz p1, :cond_6

    .line 107
    .line 108
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v7

    .line 112
    :cond_6
    iget-object p2, v2, Lpb1;->d:Ljava/lang/Object;

    .line 113
    .line 114
    monitor-enter p2

    .line 115
    :try_start_0
    iput-object v7, v2, Lpb1;->k:Ljava/lang/Integer;

    .line 116
    .line 117
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    .line 119
    monitor-exit p2

    .line 120
    invoke-virtual {v2}, Lpb1;->f()Lzm;

    .line 121
    .line 122
    .line 123
    sget-object p2, Lz1;->b:Ljava/util/List;

    .line 124
    .line 125
    invoke-virtual {v2}, Lpb1;->e()I

    .line 126
    .line 127
    .line 128
    move-result p2

    .line 129
    invoke-static {p2}, Lcv1;->a(I)Lz1;

    .line 130
    .line 131
    .line 132
    move-result-object p2

    .line 133
    if-eqz p2, :cond_7

    .line 134
    .line 135
    iget p2, p2, Lz1;->a:I

    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_7
    invoke-static {}, Lnf2;->i()Z

    .line 139
    .line 140
    .line 141
    move-result p2

    .line 142
    if-eqz p2, :cond_8

    .line 143
    .line 144
    new-instance p2, Ljava/lang/StringBuilder;

    .line 145
    .line 146
    const-string v6, "TorchControl#setTorchAsync: Failed to convert ae mode of value "

    .line 147
    .line 148
    invoke-direct {p2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v2}, Lpb1;->e()I

    .line 152
    .line 153
    .line 154
    move-result v2

    .line 155
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 156
    .line 157
    .line 158
    const-string v2, " with AeMode.fromIntOrNull, fallback to AeMode.ON"

    .line 159
    .line 160
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object p2

    .line 167
    invoke-static {v3, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    .line 169
    .line 170
    :cond_8
    move p2, v0

    .line 171
    :goto_2
    if-eqz p1, :cond_b

    .line 172
    .line 173
    if-ne p1, v0, :cond_9

    .line 174
    .line 175
    iget-object p1, p0, Lfh1;->h:Lyr0;

    .line 176
    .line 177
    invoke-virtual {p1}, Lyr0;->d()Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object p1

    .line 181
    check-cast p1, Ljava/lang/Integer;

    .line 182
    .line 183
    if-eqz p1, :cond_a

    .line 184
    .line 185
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 186
    .line 187
    .line 188
    move-result p1

    .line 189
    invoke-virtual {p0, p1}, Lfh1;->d(I)V

    .line 190
    .line 191
    .line 192
    goto :goto_3

    .line 193
    :cond_9
    iget p1, p0, Lfh1;->g:I

    .line 194
    .line 195
    invoke-virtual {p0, p1}, Lfh1;->d(I)V

    .line 196
    .line 197
    .line 198
    :cond_a
    :goto_3
    invoke-interface {v5}, Lkj1;->d()Lov;

    .line 199
    .line 200
    .line 201
    move-result-object p0

    .line 202
    goto :goto_4

    .line 203
    :cond_b
    invoke-interface {v5, p2}, Lkj1;->k(I)Lov;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    :goto_4
    new-instance p1, Llp;

    .line 208
    .line 209
    const/16 p2, 0xa

    .line 210
    .line 211
    invoke-direct {p1, p2}, Llp;-><init>(I)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 215
    .line 216
    .line 217
    new-instance p2, Lhp;

    .line 218
    .line 219
    invoke-direct {p2, p0, v4, p1, v1}, Lhp;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 220
    .line 221
    .line 222
    check-cast p0, Lej0;

    .line 223
    .line 224
    invoke-virtual {p0, p2}, Lej0;->t(Ll90;)Ljx;

    .line 225
    .line 226
    .line 227
    goto :goto_5

    .line 228
    :catchall_0
    move-exception p0

    .line 229
    monitor-exit p2

    .line 230
    throw p0

    .line 231
    :cond_c
    const-string p0, "Camera is not active."

    .line 232
    .line 233
    invoke-static {v4, p0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 234
    .line 235
    .line 236
    :goto_5
    return-object v4
.end method


# virtual methods
.method public final b(Lkj1;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lfh1;->b:Lkj1;

    .line 2
    .line 3
    iget-object p1, p0, Lfh1;->d:Leh1;

    .line 4
    .line 5
    if-eqz p1, :cond_2

    .line 6
    .line 7
    iget-object p1, p0, Lfh1;->e:Lyr0;

    .line 8
    .line 9
    invoke-virtual {p1}, Lyr0;->d()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    check-cast p1, Ljava/lang/Integer;

    .line 14
    .line 15
    if-nez p1, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    const/4 v0, 0x1

    .line 23
    if-ne p1, v0, :cond_1

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_1
    :goto_0
    const/4 v0, 0x0

    .line 27
    :goto_1
    const/4 p1, 0x4

    .line 28
    invoke-static {p0, v0, p1}, Lfh1;->a(Lfh1;ZI)Lzm;

    .line 29
    .line 30
    .line 31
    :cond_2
    return-void
.end method

.method public final c(I)V
    .locals 1

    .line 1
    new-instance v0, Leh1;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Leh1;-><init>(I)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Lfh1;->d:Leh1;

    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    if-ne p1, v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v0, 0x0

    .line 13
    :goto_0
    invoke-static {}, Lnh2;->b()Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    iget-object p0, p0, Lfh1;->e:Lyr0;

    .line 18
    .line 19
    if-eqz p1, :cond_1

    .line 20
    .line 21
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {p0, p1}, Lyr0;->l(Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :cond_1
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-virtual {p0, p1}, Lyr0;->i(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public final d(I)V
    .locals 3

    .line 1
    new-instance v0, Lzm;

    .line 2
    .line 3
    invoke-direct {v0}, Lzm;-><init>()V

    .line 4
    .line 5
    .line 6
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 7
    .line 8
    const/16 v2, 0x23

    .line 9
    .line 10
    if-lt v1, v2, :cond_3

    .line 11
    .line 12
    iget-boolean v1, p0, Lfh1;->f:Z

    .line 13
    .line 14
    if-eqz v1, :cond_3

    .line 15
    .line 16
    iget-object v1, p0, Lfh1;->j:Lzm;

    .line 17
    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    if-eqz v1, :cond_0

    .line 21
    .line 22
    const-string v2, "There is a new torch strength being set"

    .line 23
    .line 24
    invoke-static {v1, v2}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    :cond_0
    const/4 v1, 0x0

    .line 28
    iput-object v1, p0, Lfh1;->j:Lzm;

    .line 29
    .line 30
    :cond_1
    iput-object v0, p0, Lfh1;->j:Lzm;

    .line 31
    .line 32
    new-instance v1, Lh;

    .line 33
    .line 34
    const/16 v2, 0x17

    .line 35
    .line 36
    invoke-direct {v1, v2, p0}, Lh;-><init>(ILjava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, v1}, Lej0;->t(Ll90;)Ljx;

    .line 40
    .line 41
    .line 42
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 43
    .line 44
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 45
    .line 46
    .line 47
    invoke-static {}, Lu3;->e()Landroid/hardware/camera2/CaptureRequest$Key;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-interface {v1, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    iget-object p0, p0, Lfh1;->b:Lkj1;

    .line 59
    .line 60
    if-eqz p0, :cond_2

    .line 61
    .line 62
    invoke-static {p0, v1}, Lkj1;->f(Lkj1;Ljava/util/Map;)Lov;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    if-eqz p0, :cond_2

    .line 67
    .line 68
    invoke-static {p0, v0}, Lh92;->b(Lov;Lzm;)V

    .line 69
    .line 70
    .line 71
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 72
    .line 73
    return-void

    .line 74
    :cond_2
    const-string p0, "Camera is not active."

    .line 75
    .line 76
    invoke-static {v0, p0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 77
    .line 78
    .line 79
    return-void

    .line 80
    :cond_3
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 81
    .line 82
    const-string p1, "Configuring torch strength is not supported on the device."

    .line 83
    .line 84
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0, p0}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 88
    .line 89
    .line 90
    return-void
.end method

.method public final reset()V
    .locals 3

    .line 1
    iget-object v0, p0, Lfh1;->i:Lzm;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-string v1, "There is a new enableTorch being set"

    .line 6
    .line 7
    invoke-static {v0, v1}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lfh1;->i:Lzm;

    .line 12
    .line 13
    iget-object v1, p0, Lfh1;->j:Lzm;

    .line 14
    .line 15
    if-eqz v1, :cond_1

    .line 16
    .line 17
    const-string v2, "There is a new torch strength being set"

    .line 18
    .line 19
    invoke-static {v1, v2}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    :cond_1
    iput-object v0, p0, Lfh1;->j:Lzm;

    .line 23
    .line 24
    iget-object v1, p0, Lfh1;->d:Leh1;

    .line 25
    .line 26
    if-eqz v1, :cond_2

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    invoke-virtual {p0, v1}, Lfh1;->c(I)V

    .line 30
    .line 31
    .line 32
    const/4 v2, 0x6

    .line 33
    invoke-static {p0, v1, v2}, Lfh1;->a(Lfh1;ZI)Lzm;

    .line 34
    .line 35
    .line 36
    iput-object v0, p0, Lfh1;->d:Leh1;

    .line 37
    .line 38
    :cond_2
    return-void
.end method
