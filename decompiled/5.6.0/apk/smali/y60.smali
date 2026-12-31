.class public final Ly60;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ldj1;
.implements Lhk1;


# instance fields
.field public final a:Lig;

.field public final b:Lbj2;

.field public final c:Lpb1;

.field public final d:Lnk1;

.field public final e:Lko1;

.field public f:Lkj1;

.field public g:Landroid/util/Rational;

.field public final h:Ljava/lang/Integer;

.field public final i:Ljava/lang/Integer;

.field public final j:Ljava/lang/Integer;

.field public final k:Z

.field public final l:Ljava/util/ArrayList;

.field public final m:Ljava/util/ArrayList;

.field public n:Lzm;

.field public o:Lzm;

.field public p:Lib1;

.field public q:Lib1;


# direct methods
.method public constructor <init>(Lig;Lbj2;Lpb1;Lnk1;Lko1;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Ly60;->a:Lig;

    .line 14
    .line 15
    iput-object p2, p0, Ly60;->b:Lbj2;

    .line 16
    .line 17
    iput-object p3, p0, Ly60;->c:Lpb1;

    .line 18
    .line 19
    iput-object p4, p0, Ly60;->d:Lnk1;

    .line 20
    .line 21
    iput-object p5, p0, Ly60;->e:Lko1;

    .line 22
    .line 23
    iget-object p1, p1, Lig;->b:Lcg;

    .line 24
    .line 25
    sget-object p2, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AF:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 26
    .line 27
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    const/4 p3, 0x0

    .line 31
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object p4

    .line 35
    move-object p5, p1

    .line 36
    check-cast p5, Lfc;

    .line 37
    .line 38
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p5, p2}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    if-nez p2, :cond_0

    .line 46
    .line 47
    move-object p2, p4

    .line 48
    :cond_0
    check-cast p2, Ljava/lang/Integer;

    .line 49
    .line 50
    iput-object p2, p0, Ly60;->h:Ljava/lang/Integer;

    .line 51
    .line 52
    sget-object p2, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 53
    .line 54
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    invoke-virtual {p5, p2}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object p2

    .line 64
    if-nez p2, :cond_1

    .line 65
    .line 66
    move-object p2, p4

    .line 67
    :cond_1
    check-cast p2, Ljava/lang/Integer;

    .line 68
    .line 69
    iput-object p2, p0, Ly60;->i:Ljava/lang/Integer;

    .line 70
    .line 71
    sget-object p2, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_MAX_REGIONS_AWB:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 72
    .line 73
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p5, p2}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p2

    .line 83
    if-nez p2, :cond_2

    .line 84
    .line 85
    goto :goto_0

    .line 86
    :cond_2
    move-object p4, p2

    .line 87
    :goto_0
    check-cast p4, Ljava/lang/Integer;

    .line 88
    .line 89
    iput-object p4, p0, Ly60;->j:Ljava/lang/Integer;

    .line 90
    .line 91
    sget-object p2, Lcg;->g:Lbg;

    .line 92
    .line 93
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    .line 95
    .line 96
    invoke-static {p1}, Lbg;->a(Lcg;)Z

    .line 97
    .line 98
    .line 99
    move-result p2

    .line 100
    iput-boolean p2, p0, Ly60;->k:Z

    .line 101
    .line 102
    sget-object p2, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 103
    .line 104
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    check-cast p1, Lfc;

    .line 108
    .line 109
    invoke-virtual {p1, p2}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object p1

    .line 113
    check-cast p1, [I

    .line 114
    .line 115
    const/4 p2, 0x0

    .line 116
    if-eqz p1, :cond_3

    .line 117
    .line 118
    new-instance p4, Ljava/util/ArrayList;

    .line 119
    .line 120
    array-length p5, p1

    .line 121
    invoke-direct {p4, p5}, Ljava/util/ArrayList;-><init>(I)V

    .line 122
    .line 123
    .line 124
    array-length p5, p1

    .line 125
    move v0, p3

    .line 126
    :goto_1
    if-ge v0, p5, :cond_4

    .line 127
    .line 128
    aget v1, p1, v0

    .line 129
    .line 130
    sget-object v2, Lz1;->b:Ljava/util/List;

    .line 131
    .line 132
    invoke-static {v1}, Lcv1;->a(I)Lz1;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    add-int/lit8 v0, v0, 0x1

    .line 140
    .line 141
    goto :goto_1

    .line 142
    :cond_3
    move-object p4, p2

    .line 143
    :cond_4
    iput-object p4, p0, Ly60;->l:Ljava/util/ArrayList;

    .line 144
    .line 145
    iget-object p1, p0, Ly60;->a:Lig;

    .line 146
    .line 147
    iget-object p1, p1, Lig;->b:Lcg;

    .line 148
    .line 149
    sget-object p4, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AF_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 150
    .line 151
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 152
    .line 153
    .line 154
    check-cast p1, Lfc;

    .line 155
    .line 156
    invoke-virtual {p1, p4}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object p1

    .line 160
    check-cast p1, [I

    .line 161
    .line 162
    if-eqz p1, :cond_8

    .line 163
    .line 164
    new-instance p4, Ljava/util/ArrayList;

    .line 165
    .line 166
    array-length p5, p1

    .line 167
    invoke-direct {p4, p5}, Ljava/util/ArrayList;-><init>(I)V

    .line 168
    .line 169
    .line 170
    array-length p5, p1

    .line 171
    :goto_2
    if-ge p3, p5, :cond_7

    .line 172
    .line 173
    aget v0, p1, p3

    .line 174
    .line 175
    sget-object v1, La2;->b:Ljava/util/List;

    .line 176
    .line 177
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 178
    .line 179
    .line 180
    move-result-object v1

    .line 181
    :cond_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 182
    .line 183
    .line 184
    move-result v2

    .line 185
    if-eqz v2, :cond_6

    .line 186
    .line 187
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v2

    .line 191
    move-object v3, v2

    .line 192
    check-cast v3, La2;

    .line 193
    .line 194
    iget v3, v3, La2;->a:I

    .line 195
    .line 196
    if-ne v3, v0, :cond_5

    .line 197
    .line 198
    goto :goto_3

    .line 199
    :cond_6
    move-object v2, p2

    .line 200
    :goto_3
    check-cast v2, La2;

    .line 201
    .line 202
    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    add-int/lit8 p3, p3, 0x1

    .line 206
    .line 207
    goto :goto_2

    .line 208
    :cond_7
    move-object p2, p4

    .line 209
    :cond_8
    iput-object p2, p0, Ly60;->m:Ljava/util/ArrayList;

    .line 210
    .line 211
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/LinkedHashSet;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Ly60;->g:Landroid/util/Rational;

    .line 3
    .line 4
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    check-cast v0, Laj1;

    .line 19
    .line 20
    instance-of v1, v0, Ljx0;

    .line 21
    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    check-cast v0, Ljx0;

    .line 25
    .line 26
    invoke-virtual {v0}, Laj1;->c()Landroid/util/Size;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    new-instance v1, Landroid/util/Rational;

    .line 33
    .line 34
    invoke-virtual {v0}, Landroid/util/Size;->getWidth()I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    invoke-virtual {v0}, Landroid/util/Size;->getHeight()I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    invoke-direct {v1, v2, v0}, Landroid/util/Rational;-><init>(II)V

    .line 43
    .line 44
    .line 45
    iput-object v1, p0, Ly60;->g:Landroid/util/Rational;

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_1
    return-void
.end method

.method public final b(Lkj1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ly60;->f:Lkj1;

    .line 2
    .line 3
    return-void
.end method

.method public final c()Landroid/util/Rational;
    .locals 2

    .line 1
    iget-object v0, p0, Ly60;->g:Landroid/util/Rational;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Landroid/util/Rational;

    .line 6
    .line 7
    iget-object p0, p0, Ly60;->e:Lko1;

    .line 8
    .line 9
    invoke-interface {p0}, Lko1;->f()Landroid/graphics/Rect;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    invoke-interface {p0}, Lko1;->f()Landroid/graphics/Rect;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    .line 22
    .line 23
    .line 24
    move-result p0

    .line 25
    invoke-direct {v0, v1, p0}, Landroid/util/Rational;-><init>(II)V

    .line 26
    .line 27
    .line 28
    :cond_0
    return-object v0
.end method

.method public final reset()V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Ly60;->g:Landroid/util/Rational;

    .line 3
    .line 4
    new-instance v1, Lzm;

    .line 5
    .line 6
    invoke-direct {v1}, Lzm;-><init>()V

    .line 7
    .line 8
    .line 9
    iget-object v2, p0, Ly60;->f:Lkj1;

    .line 10
    .line 11
    if-eqz v2, :cond_4

    .line 12
    .line 13
    iget-object v3, p0, Ly60;->p:Lib1;

    .line 14
    .line 15
    if-eqz v3, :cond_0

    .line 16
    .line 17
    invoke-virtual {v3, v0}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    iget-object v3, p0, Ly60;->q:Lib1;

    .line 21
    .line 22
    if-eqz v3, :cond_1

    .line 23
    .line 24
    invoke-virtual {v3, v0}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 25
    .line 26
    .line 27
    :cond_1
    iget-object v3, p0, Ly60;->o:Lzm;

    .line 28
    .line 29
    if-eqz v3, :cond_2

    .line 30
    .line 31
    const-string v4, "Cancelled by another cancelFocusAndMetering()"

    .line 32
    .line 33
    invoke-static {v3, v4}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    :cond_2
    iput-object v1, p0, Ly60;->o:Lzm;

    .line 37
    .line 38
    iget-object v3, p0, Ly60;->n:Lzm;

    .line 39
    .line 40
    if-eqz v3, :cond_3

    .line 41
    .line 42
    const-string v4, "Cancelled by cancelFocusAndMetering()"

    .line 43
    .line 44
    invoke-static {v3, v4}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    :cond_3
    iget-object p0, p0, Ly60;->c:Lpb1;

    .line 48
    .line 49
    iget-object v3, p0, Lpb1;->d:Ljava/lang/Object;

    .line 50
    .line 51
    monitor-enter v3

    .line 52
    :try_start_0
    iput-object v0, p0, Lpb1;->l:Ljava/lang/Integer;

    .line 53
    .line 54
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 55
    .line 56
    monitor-exit v3

    .line 57
    invoke-virtual {p0}, Lpb1;->f()Lzm;

    .line 58
    .line 59
    .line 60
    invoke-interface {v2}, Lkj1;->i()Lov;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-static {p0, v1}, Lh92;->b(Lov;Lzm;)V

    .line 65
    .line 66
    .line 67
    return-void

    .line 68
    :catchall_0
    move-exception p0

    .line 69
    monitor-exit v3

    .line 70
    throw p0

    .line 71
    :cond_4
    const-string p0, "Camera is not active."

    .line 72
    .line 73
    invoke-static {v1, p0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    return-void
.end method
