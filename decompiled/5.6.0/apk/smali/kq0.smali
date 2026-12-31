.class public final Lkq0;
.super Laj1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final q:Lig;

.field public final r:Lfx;

.field public final s:Landroid/util/Size;

.field public final t:Ljava/lang/Object;

.field public u:Lw51;

.field public v:Lxg0;


# direct methods
.method public constructor <init>(Lig;Ljq0;Lfx;)V
    .locals 9

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0, p2}, Laj1;-><init>(Lbk1;)V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lkq0;->q:Lig;

    .line 11
    .line 12
    iput-object p3, p0, Lkq0;->r:Lfx;

    .line 13
    .line 14
    sget-object p2, Llq0;->a:Landroid/util/Size;

    .line 15
    .line 16
    iget-object p1, p1, Lig;->b:Lcg;

    .line 17
    .line 18
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    check-cast p1, Lfc;

    .line 24
    .line 25
    invoke-virtual {p1, v0}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    check-cast p1, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 30
    .line 31
    const/4 v0, 0x0

    .line 32
    const-string v1, "CXCP"

    .line 33
    .line 34
    if-nez p1, :cond_1

    .line 35
    .line 36
    invoke-static {}, Lnf2;->f()Z

    .line 37
    .line 38
    .line 39
    move-result p1

    .line 40
    if-eqz p1, :cond_0

    .line 41
    .line 42
    const-string p1, "Can not retrieve SCALER_STREAM_CONFIGURATION_MAP."

    .line 43
    .line 44
    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    :cond_0
    move-object p1, v0

    .line 48
    goto :goto_0

    .line 49
    :cond_1
    const/16 v2, 0x22

    .line 50
    .line 51
    invoke-virtual {p1, v2}, Landroid/hardware/camera2/params/StreamConfigurationMap;->getOutputSizes(I)[Landroid/util/Size;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    :goto_0
    if-nez p1, :cond_2

    .line 56
    .line 57
    goto/16 :goto_6

    .line 58
    .line 59
    :cond_2
    array-length v2, p1

    .line 60
    if-nez v2, :cond_3

    .line 61
    .line 62
    goto/16 :goto_6

    .line 63
    .line 64
    :cond_3
    sget-object p2, Lrd1;->a:Landroid/util/Size;

    .line 65
    .line 66
    const-class p2, Landroidx/camera/camera2/compat/quirk/RepeatingStreamConstraintForVideoRecordingQuirk;

    .line 67
    .line 68
    invoke-static {}, Llw;->a()Lrz0;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    invoke-virtual {v2, p2}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 73
    .line 74
    .line 75
    move-result-object p2

    .line 76
    check-cast p2, Landroidx/camera/camera2/compat/quirk/RepeatingStreamConstraintForVideoRecordingQuirk;

    .line 77
    .line 78
    const/4 v2, 0x0

    .line 79
    if-nez p2, :cond_4

    .line 80
    .line 81
    move-object p2, p1

    .line 82
    goto :goto_2

    .line 83
    :cond_4
    new-instance p2, Ljava/util/ArrayList;

    .line 84
    .line 85
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 86
    .line 87
    .line 88
    array-length v3, p1

    .line 89
    move v4, v2

    .line 90
    :goto_1
    if-ge v4, v3, :cond_6

    .line 91
    .line 92
    aget-object v5, p1, v4

    .line 93
    .line 94
    sget-object v6, Lrd1;->b:Lym;

    .line 95
    .line 96
    sget-object v7, Lrd1;->a:Landroid/util/Size;

    .line 97
    .line 98
    invoke-virtual {v6, v5, v7}, Lym;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    .line 99
    .line 100
    .line 101
    move-result v6

    .line 102
    if-ltz v6, :cond_5

    .line 103
    .line 104
    invoke-virtual {p2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    :cond_5
    add-int/lit8 v4, v4, 0x1

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_6
    new-array v3, v2, [Landroid/util/Size;

    .line 111
    .line 112
    invoke-virtual {p2, v3}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object p2

    .line 116
    check-cast p2, [Landroid/util/Size;

    .line 117
    .line 118
    :goto_2
    array-length v3, p2

    .line 119
    if-nez v3, :cond_7

    .line 120
    .line 121
    invoke-static {}, Lnf2;->i()Z

    .line 122
    .line 123
    .line 124
    move-result p2

    .line 125
    if-eqz p2, :cond_8

    .line 126
    .line 127
    const-string p2, "No supported output size list, fallback to current list"

    .line 128
    .line 129
    invoke-static {v1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 130
    .line 131
    .line 132
    goto :goto_3

    .line 133
    :cond_7
    move-object p1, p2

    .line 134
    :cond_8
    :goto_3
    array-length p2, p1

    .line 135
    const/4 v1, 0x1

    .line 136
    if-le p2, v1, :cond_9

    .line 137
    .line 138
    new-instance p2, Lwo1;

    .line 139
    .line 140
    const/4 v3, 0x3

    .line 141
    invoke-direct {p2, v3}, Lwo1;-><init>(I)V

    .line 142
    .line 143
    .line 144
    array-length v3, p1

    .line 145
    if-le v3, v1, :cond_9

    .line 146
    .line 147
    invoke-static {p1, p2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 148
    .line 149
    .line 150
    :cond_9
    invoke-virtual {p3}, Lfx;->c()Landroid/util/Size;

    .line 151
    .line 152
    .line 153
    move-result-object p2

    .line 154
    invoke-virtual {p2}, Landroid/util/Size;->getWidth()I

    .line 155
    .line 156
    .line 157
    move-result p3

    .line 158
    int-to-long v3, p3

    .line 159
    invoke-virtual {p2}, Landroid/util/Size;->getHeight()I

    .line 160
    .line 161
    .line 162
    move-result p2

    .line 163
    int-to-long p2, p2

    .line 164
    mul-long/2addr v3, p2

    .line 165
    const-wide/32 p2, 0x4b000

    .line 166
    .line 167
    .line 168
    invoke-static {p2, p3, v3, v4}, Ljava/lang/Math;->min(JJ)J

    .line 169
    .line 170
    .line 171
    move-result-wide p2

    .line 172
    array-length v1, p1

    .line 173
    move v3, v2

    .line 174
    :goto_4
    if-ge v3, v1, :cond_d

    .line 175
    .line 176
    aget-object v4, p1, v3

    .line 177
    .line 178
    invoke-virtual {v4}, Landroid/util/Size;->getWidth()I

    .line 179
    .line 180
    .line 181
    move-result v5

    .line 182
    int-to-long v5, v5

    .line 183
    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    .line 184
    .line 185
    .line 186
    move-result v7

    .line 187
    int-to-long v7, v7

    .line 188
    mul-long/2addr v5, v7

    .line 189
    cmp-long v5, v5, p2

    .line 190
    .line 191
    if-nez v5, :cond_a

    .line 192
    .line 193
    move-object p2, v4

    .line 194
    goto :goto_6

    .line 195
    :cond_a
    if-lez v5, :cond_c

    .line 196
    .line 197
    if-nez v0, :cond_b

    .line 198
    .line 199
    goto :goto_5

    .line 200
    :cond_b
    move-object p2, v0

    .line 201
    goto :goto_6

    .line 202
    :cond_c
    add-int/lit8 v3, v3, 0x1

    .line 203
    .line 204
    move-object v0, v4

    .line 205
    goto :goto_4

    .line 206
    :cond_d
    :goto_5
    if-nez v0, :cond_b

    .line 207
    .line 208
    aget-object p2, p1, v2

    .line 209
    .line 210
    :goto_6
    iput-object p2, p0, Lkq0;->s:Landroid/util/Size;

    .line 211
    .line 212
    new-instance p1, Ljava/lang/Object;

    .line 213
    .line 214
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 215
    .line 216
    .line 217
    iput-object p1, p0, Lkq0;->t:Ljava/lang/Object;

    .line 218
    .line 219
    return-void
.end method


# virtual methods
.method public final F(Landroid/util/Size;)Lxg0;
    .locals 4

    .line 1
    new-instance v0, Landroid/graphics/SurfaceTexture;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, v1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    invoke-virtual {v0, v1, v2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 16
    .line 17
    .line 18
    new-instance v1, Landroid/view/Surface;

    .line 19
    .line 20
    invoke-direct {v1, v0}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 21
    .line 22
    .line 23
    iget-object v2, p0, Lkq0;->v:Lxg0;

    .line 24
    .line 25
    if-eqz v2, :cond_0

    .line 26
    .line 27
    invoke-virtual {v2}, Lnv;->a()V

    .line 28
    .line 29
    .line 30
    :cond_0
    new-instance v2, Lxg0;

    .line 31
    .line 32
    iget-object v3, p0, Laj1;->h:Lbk1;

    .line 33
    .line 34
    invoke-interface {v3}, Lsf0;->s()I

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    invoke-direct {v2, v1, p1, v3}, Lxg0;-><init>(Landroid/view/Surface;Landroid/util/Size;I)V

    .line 39
    .line 40
    .line 41
    iput-object v2, p0, Lkq0;->v:Lxg0;

    .line 42
    .line 43
    iget-object p0, v2, Lnv;->e:Lib;

    .line 44
    .line 45
    invoke-static {p0}, Lct1;->d(Lkn0;)Lkn0;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    new-instance p1, Lux;

    .line 50
    .line 51
    const/16 v3, 0x8

    .line 52
    .line 53
    invoke-direct {p1, v3, v1, v0}, Lux;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-static {}, Lxw;->a()Lxw;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-interface {p0, p1, v0}, Lkn0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 61
    .line 62
    .line 63
    return-object v2
.end method

.method public final G(Landroid/util/Size;)Lv51;
    .locals 4

    .line 1
    iget-object v0, p0, Lkq0;->t:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-virtual {p0, p1}, Lkq0;->F(Landroid/util/Size;)Lxg0;

    .line 5
    .line 6
    .line 7
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 8
    monitor-exit v0

    .line 9
    iget-object v0, p0, Lkq0;->u:Lw51;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {v0}, Lw51;->b()V

    .line 14
    .line 15
    .line 16
    :cond_0
    new-instance v0, Lw51;

    .line 17
    .line 18
    new-instance v2, Lve0;

    .line 19
    .line 20
    const/4 v3, 0x1

    .line 21
    invoke-direct {v2, p0, p1, v3}, Lve0;-><init>(Laj1;Ljava/lang/Object;I)V

    .line 22
    .line 23
    .line 24
    invoke-direct {v0, v2}, Lw51;-><init>(Lx51;)V

    .line 25
    .line 26
    .line 27
    iput-object v0, p0, Lkq0;->u:Lw51;

    .line 28
    .line 29
    new-instance p0, Ljq0;

    .line 30
    .line 31
    invoke-direct {p0}, Ljq0;-><init>()V

    .line 32
    .line 33
    .line 34
    invoke-static {p0, p1}, Lv51;->d(Lbk1;Landroid/util/Size;)Lv51;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    iget-object p1, p0, Lu51;->b:Ljj;

    .line 39
    .line 40
    iput v3, p1, Ljj;->X:I

    .line 41
    .line 42
    sget-object p1, Lay;->d:Lay;

    .line 43
    .line 44
    const/4 v2, -0x1

    .line 45
    invoke-virtual {p0, v1, p1, v2}, Lv51;->b(Lnv;Lay;I)V

    .line 46
    .line 47
    .line 48
    iput-object v0, p0, Lu51;->f:Lw51;

    .line 49
    .line 50
    return-object p0

    .line 51
    :catchall_0
    move-exception p0

    .line 52
    monitor-exit v0

    .line 53
    throw p0
.end method

.method public final g(ZLek1;)Lbk1;
    .locals 0

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lkq0;->q:Lig;

    .line 5
    .line 6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lkq0;->r:Lfx;

    .line 10
    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    new-instance p0, Ljq0;

    .line 15
    .line 16
    invoke-direct {p0}, Ljq0;-><init>()V

    .line 17
    .line 18
    .line 19
    return-object p0
.end method

.method public final l(Lio;)Lak1;
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance p1, Ls00;

    .line 5
    .line 6
    iget-object v0, p0, Lkq0;->q:Lig;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lkq0;->r:Lfx;

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    const/16 p0, 0xc

    .line 17
    .line 18
    invoke-direct {p1, p0}, Ls00;-><init>(I)V

    .line 19
    .line 20
    .line 21
    return-object p1
.end method

.method public final y(Lh8;Lh8;)Lh8;
    .locals 1

    .line 1
    iget-object p2, p0, Lkq0;->s:Landroid/util/Size;

    .line 2
    .line 3
    invoke-virtual {p0, p2}, Lkq0;->G(Landroid/util/Size;)Lv51;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Lv51;->c()Lb61;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {p0, v0}, Laj1;->D(Ljava/util/List;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p1}, Lh8;->b()Ldh1;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    iput-object p2, p0, Ldh1;->b:Ljava/lang/Object;

    .line 23
    .line 24
    invoke-virtual {p0}, Ldh1;->a()Lh8;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method public final z()V
    .locals 3

    .line 1
    iget-object v0, p0, Lkq0;->u:Lw51;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lw51;->b()V

    .line 6
    .line 7
    .line 8
    :cond_0
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lkq0;->u:Lw51;

    .line 10
    .line 11
    iget-object v1, p0, Lkq0;->t:Ljava/lang/Object;

    .line 12
    .line 13
    monitor-enter v1

    .line 14
    :try_start_0
    iget-object v2, p0, Lkq0;->v:Lxg0;

    .line 15
    .line 16
    if-eqz v2, :cond_1

    .line 17
    .line 18
    invoke-virtual {v2}, Lnv;->a()V

    .line 19
    .line 20
    .line 21
    goto :goto_0

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto :goto_1

    .line 24
    :cond_1
    :goto_0
    iput-object v0, p0, Lkq0;->v:Lxg0;

    .line 25
    .line 26
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    .line 28
    monitor-exit v1

    .line 29
    return-void

    .line 30
    :goto_1
    monitor-exit v1

    .line 31
    throw p0
.end method
