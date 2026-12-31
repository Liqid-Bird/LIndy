.class public final Lri;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lfd;


# instance fields
.field public final V:Lx1;

.field public final W:Lx1;

.field public final X:Lek1;

.field public final Y:Lrf;

.field public final Z:Ljava/util/ArrayList;

.field public final a0:Ljava/util/ArrayList;

.field public final b0:Lne;

.field public c0:Ljava/util/List;

.field public d0:Landroid/util/Range;

.field public final e0:Lce;

.field public final f0:Ljava/lang/Object;

.field public g0:Z

.field public h0:Lio;

.field public i0:Laj1;

.field public j0:Lqc1;

.field public final k0:Lao;

.field public final l0:Lao;

.field public final m0:Ldk0;

.field public final n0:Ldk0;


# direct methods
.method public constructor <init>(Lvf;Lvf;Lw1;Lw1;Lao;Lao;Lne;Ldk0;Lek1;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lri;->Z:Ljava/util/ArrayList;

    .line 10
    .line 11
    new-instance v0, Ljava/util/ArrayList;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 17
    .line 18
    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 19
    .line 20
    iput-object v0, p0, Lri;->c0:Ljava/util/List;

    .line 21
    .line 22
    sget-object v0, Lh8;->h:Landroid/util/Range;

    .line 23
    .line 24
    iput-object v0, p0, Lri;->d0:Landroid/util/Range;

    .line 25
    .line 26
    new-instance v0, Ljava/lang/Object;

    .line 27
    .line 28
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object v0, p0, Lri;->f0:Ljava/lang/Object;

    .line 32
    .line 33
    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lri;->g0:Z

    .line 35
    .line 36
    const/4 v0, 0x0

    .line 37
    iput-object v0, p0, Lri;->h0:Lio;

    .line 38
    .line 39
    new-instance v1, Ldk0;

    .line 40
    .line 41
    const/16 v2, 0x14

    .line 42
    .line 43
    invoke-direct {v1, v2}, Ldk0;-><init>(I)V

    .line 44
    .line 45
    .line 46
    iput-object v1, p0, Lri;->m0:Ldk0;

    .line 47
    .line 48
    iget-object v1, p3, Lw1;->X:Lce;

    .line 49
    .line 50
    iput-object v1, p0, Lri;->e0:Lce;

    .line 51
    .line 52
    new-instance v1, Lx1;

    .line 53
    .line 54
    invoke-direct {v1, p1, p3}, Lx1;-><init>(Lvf;Lw1;)V

    .line 55
    .line 56
    .line 57
    iput-object v1, p0, Lri;->V:Lx1;

    .line 58
    .line 59
    if-eqz p2, :cond_0

    .line 60
    .line 61
    if-eqz p4, :cond_0

    .line 62
    .line 63
    new-instance p1, Lx1;

    .line 64
    .line 65
    invoke-direct {p1, p2, p4}, Lx1;-><init>(Lvf;Lw1;)V

    .line 66
    .line 67
    .line 68
    iput-object p1, p0, Lri;->W:Lx1;

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_0
    iput-object v0, p0, Lri;->W:Lx1;

    .line 72
    .line 73
    :goto_0
    iput-object p5, p0, Lri;->k0:Lao;

    .line 74
    .line 75
    iput-object p6, p0, Lri;->l0:Lao;

    .line 76
    .line 77
    iput-object p7, p0, Lri;->b0:Lne;

    .line 78
    .line 79
    iput-object p9, p0, Lri;->X:Lek1;

    .line 80
    .line 81
    invoke-static {p3, p4}, Lmx1;->b(Lw1;Lw1;)Lrf;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    iput-object p1, p0, Lri;->Y:Lrf;

    .line 86
    .line 87
    iput-object p8, p0, Lri;->n0:Ldk0;

    .line 88
    .line 89
    return-void
.end method

.method public static B(Ljava/util/HashMap;)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Ljava/util/Map$Entry;

    .line 20
    .line 21
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    check-cast v1, Laj1;

    .line 26
    .line 27
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    check-cast v0, Ljava/util/Set;

    .line 32
    .line 33
    if-eqz v0, :cond_0

    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    new-instance v2, Ljava/util/HashSet;

    .line 39
    .line 40
    invoke-direct {v2, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_0
    const/4 v2, 0x0

    .line 45
    :goto_1
    iput-object v2, v1, Laj1;->g:Ljava/util/HashSet;

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_1
    return-void
.end method

.method public static C(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/ArrayList;
    .locals 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    const/4 v2, 0x0

    .line 11
    :goto_0
    if-ge v2, v1, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    add-int/lit8 v2, v2, 0x1

    .line 18
    .line 19
    check-cast v3, Laj1;

    .line 20
    .line 21
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v4

    .line 32
    if-nez v4, :cond_0

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    invoke-static {}, Lox0;->a()V

    .line 43
    .line 44
    .line 45
    const/4 p0, 0x0

    .line 46
    return-object p0

    .line 47
    :cond_1
    return-object v0
.end method

.method public static n(Ljava/util/LinkedHashSet;Lv21;)Ljava/util/HashMap;
    .locals 4

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_2

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Laj1;

    .line 21
    .line 22
    iget-object v2, v1, Laj1;->g:Ljava/util/HashSet;

    .line 23
    .line 24
    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    iget-object v3, p1, Lv21;->W:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v3, Ljava/util/LinkedHashSet;

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_0
    move-object v3, v2

    .line 36
    :goto_1
    if-eqz v3, :cond_1

    .line 37
    .line 38
    new-instance v2, Ljava/util/HashSet;

    .line 39
    .line 40
    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 41
    .line 42
    .line 43
    :cond_1
    iput-object v2, v1, Laj1;->g:Ljava/util/HashSet;

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    return-object v0
.end method

.method public static s(Landroid/graphics/Rect;Landroid/util/Size;)Landroid/graphics/Matrix;
    .locals 4

    .line 1
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-lez v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-lez v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 v0, 0x0

    .line 16
    :goto_0
    const-string v1, "Cannot compute viewport crop rects zero sized sensor rect."

    .line 17
    .line 18
    invoke-static {v1, v0}, Lng2;->a(Ljava/lang/String;Z)V

    .line 19
    .line 20
    .line 21
    new-instance v0, Landroid/graphics/RectF;

    .line 22
    .line 23
    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 24
    .line 25
    .line 26
    new-instance p0, Landroid/graphics/Matrix;

    .line 27
    .line 28
    invoke-direct {p0}, Landroid/graphics/Matrix;-><init>()V

    .line 29
    .line 30
    .line 31
    new-instance v1, Landroid/graphics/RectF;

    .line 32
    .line 33
    invoke-virtual {p1}, Landroid/util/Size;->getWidth()I

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    int-to-float v2, v2

    .line 38
    invoke-virtual {p1}, Landroid/util/Size;->getHeight()I

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    int-to-float p1, p1

    .line 43
    const/4 v3, 0x0

    .line 44
    invoke-direct {v1, v3, v3, v2, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 45
    .line 46
    .line 47
    sget-object p1, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    .line 48
    .line 49
    invoke-virtual {p0, v1, v0, p1}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0, p0}, Landroid/graphics/Matrix;->invert(Landroid/graphics/Matrix;)Z

    .line 53
    .line 54
    .line 55
    return-object p0
.end method

.method public static t()Llf0;
    .locals 10

    .line 1
    new-instance v0, Lxe0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lxe0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sget-object v2, Ljf1;->A:Lf7;

    .line 8
    .line 9
    iget-object v0, v0, Lxe0;->W:Lzr0;

    .line 10
    .line 11
    const-string v3, "ImageCapture-Extra"

    .line 12
    .line 13
    invoke-virtual {v0, v2, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    const/16 v2, 0x100

    .line 17
    .line 18
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    const/16 v3, 0x20

    .line 23
    .line 24
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    sget-object v4, Lmf0;->Y:Lf7;

    .line 29
    .line 30
    const/4 v5, 0x0

    .line 31
    invoke-virtual {v0, v4, v5}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v4

    .line 35
    check-cast v4, Ljava/lang/Integer;

    .line 36
    .line 37
    const/4 v6, 0x2

    .line 38
    const/4 v7, 0x3

    .line 39
    if-eqz v4, :cond_0

    .line 40
    .line 41
    sget-object v2, Lsf0;->l:Lf7;

    .line 42
    .line 43
    invoke-virtual {v0, v2, v4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_0
    sget-object v4, Llf0;->z:Ljf0;

    .line 48
    .line 49
    sget-object v4, Lmf0;->Z:Lf7;

    .line 50
    .line 51
    invoke-virtual {v0, v4, v5}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v8

    .line 55
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object v9

    .line 59
    invoke-static {v8, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    move-result v8

    .line 63
    if-eqz v8, :cond_1

    .line 64
    .line 65
    sget-object v2, Lsf0;->l:Lf7;

    .line 66
    .line 67
    invoke-virtual {v0, v2, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_1
    invoke-virtual {v0, v4, v5}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v8

    .line 75
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 76
    .line 77
    .line 78
    move-result-object v9

    .line 79
    invoke-static {v8, v9}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v8

    .line 83
    if-eqz v8, :cond_2

    .line 84
    .line 85
    sget-object v4, Lsf0;->l:Lf7;

    .line 86
    .line 87
    invoke-virtual {v0, v4, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    sget-object v3, Lsf0;->m:Lf7;

    .line 91
    .line 92
    invoke-virtual {v0, v3, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 93
    .line 94
    .line 95
    goto :goto_0

    .line 96
    :cond_2
    invoke-virtual {v0, v4, v5}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v3

    .line 100
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 101
    .line 102
    .line 103
    move-result-object v4

    .line 104
    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result v3

    .line 108
    if-eqz v3, :cond_3

    .line 109
    .line 110
    sget-object v2, Lsf0;->l:Lf7;

    .line 111
    .line 112
    const/16 v3, 0x1005

    .line 113
    .line 114
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 115
    .line 116
    .line 117
    move-result-object v3

    .line 118
    invoke-virtual {v0, v2, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 119
    .line 120
    .line 121
    sget-object v2, Lsf0;->n:Lf7;

    .line 122
    .line 123
    sget-object v3, Lay;->c:Lay;

    .line 124
    .line 125
    invoke-virtual {v0, v2, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 126
    .line 127
    .line 128
    goto :goto_0

    .line 129
    :cond_3
    sget-object v3, Lsf0;->l:Lf7;

    .line 130
    .line 131
    invoke-virtual {v0, v3, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 132
    .line 133
    .line 134
    :goto_0
    new-instance v2, Lmf0;

    .line 135
    .line 136
    invoke-static {v0}, Lhu0;->a(Lio;)Lhu0;

    .line 137
    .line 138
    .line 139
    move-result-object v3

    .line 140
    invoke-direct {v2, v3}, Lmf0;-><init>(Lhu0;)V

    .line 141
    .line 142
    .line 143
    invoke-static {v2}, Ltf0;->z(Ltf0;)V

    .line 144
    .line 145
    .line 146
    new-instance v3, Llf0;

    .line 147
    .line 148
    invoke-direct {v3, v2}, Llf0;-><init>(Lmf0;)V

    .line 149
    .line 150
    .line 151
    sget-object v2, Ltf0;->s:Lf7;

    .line 152
    .line 153
    invoke-virtual {v0, v2, v5}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object v2

    .line 157
    check-cast v2, Landroid/util/Size;

    .line 158
    .line 159
    if-eqz v2, :cond_4

    .line 160
    .line 161
    new-instance v4, Landroid/util/Rational;

    .line 162
    .line 163
    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    .line 164
    .line 165
    .line 166
    move-result v8

    .line 167
    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    .line 168
    .line 169
    .line 170
    move-result v2

    .line 171
    invoke-direct {v4, v8, v2}, Landroid/util/Rational;-><init>(II)V

    .line 172
    .line 173
    .line 174
    :cond_4
    sget-object v2, Lmi0;->z:Lf7;

    .line 175
    .line 176
    invoke-static {}, Lni0;->a()Ljava/util/concurrent/Executor;

    .line 177
    .line 178
    .line 179
    move-result-object v4

    .line 180
    invoke-virtual {v0, v2, v4}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v2

    .line 184
    check-cast v2, Ljava/util/concurrent/Executor;

    .line 185
    .line 186
    const-string v4, "The IO executor can\'t be null"

    .line 187
    .line 188
    invoke-static {v4, v2}, Lng2;->e(Ljava/lang/String;Ljava/lang/Object;)V

    .line 189
    .line 190
    .line 191
    sget-object v2, Lmf0;->X:Lf7;

    .line 192
    .line 193
    iget-object v4, v0, Lhu0;->V:Ljava/util/TreeMap;

    .line 194
    .line 195
    invoke-virtual {v4, v2}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    .line 196
    .line 197
    .line 198
    move-result v4

    .line 199
    if-eqz v4, :cond_8

    .line 200
    .line 201
    invoke-virtual {v0, v2}, Lhu0;->f(Lf7;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v2

    .line 205
    check-cast v2, Ljava/lang/Integer;

    .line 206
    .line 207
    if-eqz v2, :cond_7

    .line 208
    .line 209
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 210
    .line 211
    .line 212
    move-result v4

    .line 213
    if-eqz v4, :cond_5

    .line 214
    .line 215
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 216
    .line 217
    .line 218
    move-result v4

    .line 219
    if-eq v4, v1, :cond_5

    .line 220
    .line 221
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 222
    .line 223
    .line 224
    move-result v1

    .line 225
    if-eq v1, v7, :cond_5

    .line 226
    .line 227
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 228
    .line 229
    .line 230
    move-result v1

    .line 231
    if-ne v1, v6, :cond_7

    .line 232
    .line 233
    :cond_5
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 234
    .line 235
    .line 236
    move-result v1

    .line 237
    if-ne v1, v7, :cond_8

    .line 238
    .line 239
    sget-object v1, Lmf0;->d0:Lf7;

    .line 240
    .line 241
    invoke-virtual {v0, v1, v5}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 242
    .line 243
    .line 244
    move-result-object v0

    .line 245
    if-eqz v0, :cond_6

    .line 246
    .line 247
    goto :goto_1

    .line 248
    :cond_6
    const-string v0, "A ScreenFlash instance is required for FLASH_MODE_SCREEN but was not found. If value from PreviewView.getScreenFlash() is set to ImageCapture.setScreenFlash(), ensure PreviewView.setScreenFlashWindow() is invoked first."

    .line 249
    .line 250
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    return-object v5

    .line 254
    :cond_7
    const-string v0, "The flash mode is not allowed to set: "

    .line 255
    .line 256
    invoke-static {v0, v2}, Lb5;->o(Ljava/lang/String;Ljava/lang/Object;)V

    .line 257
    .line 258
    .line 259
    return-object v5

    .line 260
    :cond_8
    :goto_1
    return-object v3
.end method

.method public static w(Ljava/util/ArrayList;Lek1;Lek1;Landroid/util/Range;)Ljava/util/HashMap;
    .locals 9

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    const/4 v2, 0x0

    .line 11
    move v3, v2

    .line 12
    :goto_0
    if-ge v3, v1, :cond_4

    .line 13
    .line 14
    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    add-int/lit8 v3, v3, 0x1

    .line 19
    .line 20
    check-cast v4, Laj1;

    .line 21
    .line 22
    instance-of v5, v4, Lqc1;

    .line 23
    .line 24
    if-eqz v5, :cond_1

    .line 25
    .line 26
    move-object v5, v4

    .line 27
    check-cast v5, Lqc1;

    .line 28
    .line 29
    new-instance v6, Lxe0;

    .line 30
    .line 31
    const/4 v7, 0x2

    .line 32
    invoke-direct {v6, v7}, Lxe0;-><init>(I)V

    .line 33
    .line 34
    .line 35
    new-instance v7, Lkx0;

    .line 36
    .line 37
    iget-object v6, v6, Lxe0;->W:Lzr0;

    .line 38
    .line 39
    invoke-static {v6}, Lhu0;->a(Lio;)Lhu0;

    .line 40
    .line 41
    .line 42
    move-result-object v6

    .line 43
    invoke-direct {v7, v6}, Lkx0;-><init>(Lhu0;)V

    .line 44
    .line 45
    .line 46
    invoke-static {v7}, Ltf0;->z(Ltf0;)V

    .line 47
    .line 48
    .line 49
    new-instance v6, Ljx0;

    .line 50
    .line 51
    invoke-direct {v6, v7}, Laj1;-><init>(Lbk1;)V

    .line 52
    .line 53
    .line 54
    sget-object v7, Ljx0;->y:Ljava/util/concurrent/ScheduledExecutorService;

    .line 55
    .line 56
    iput-object v7, v6, Ljx0;->r:Ljava/util/concurrent/Executor;

    .line 57
    .line 58
    invoke-virtual {v6, v2, p1}, Ljx0;->g(ZLek1;)Lbk1;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    if-nez v6, :cond_0

    .line 63
    .line 64
    const/4 v5, 0x0

    .line 65
    goto :goto_1

    .line 66
    :cond_0
    invoke-static {v6}, Lzr0;->q(Lio;)Lzr0;

    .line 67
    .line 68
    .line 69
    move-result-object v6

    .line 70
    sget-object v7, Ljf1;->B:Lf7;

    .line 71
    .line 72
    invoke-virtual {v6, v7}, Lzr0;->v(Lf7;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v5, v6}, Lqc1;->l(Lio;)Lak1;

    .line 76
    .line 77
    .line 78
    move-result-object v5

    .line 79
    check-cast v5, Lmr1;

    .line 80
    .line 81
    invoke-virtual {v5}, Lmr1;->B()Lbk1;

    .line 82
    .line 83
    .line 84
    move-result-object v5

    .line 85
    goto :goto_1

    .line 86
    :cond_1
    invoke-virtual {v4, v2, p1}, Laj1;->g(ZLek1;)Lbk1;

    .line 87
    .line 88
    .line 89
    move-result-object v5

    .line 90
    :goto_1
    const/4 v6, 0x1

    .line 91
    invoke-virtual {v4, v6, p2}, Laj1;->g(ZLek1;)Lbk1;

    .line 92
    .line 93
    .line 94
    move-result-object v6

    .line 95
    if-eqz v6, :cond_2

    .line 96
    .line 97
    invoke-static {v6}, Lzr0;->q(Lio;)Lzr0;

    .line 98
    .line 99
    .line 100
    move-result-object v6

    .line 101
    goto :goto_2

    .line 102
    :cond_2
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 103
    .line 104
    .line 105
    move-result-object v6

    .line 106
    :goto_2
    sget-object v7, Lbk1;->I:Lf7;

    .line 107
    .line 108
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 109
    .line 110
    .line 111
    move-result-object v8

    .line 112
    invoke-virtual {v6, v7, v8}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 113
    .line 114
    .line 115
    sget-object v7, Lh8;->h:Landroid/util/Range;

    .line 116
    .line 117
    invoke-virtual {v7, p3}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    move-result v7

    .line 121
    if-nez v7, :cond_3

    .line 122
    .line 123
    sget-object v7, Lbk1;->J:Lf7;

    .line 124
    .line 125
    sget-object v8, Lho;->HIGH_PRIORITY_REQUIRED:Lho;

    .line 126
    .line 127
    invoke-virtual {v6, v7, v8, p3}, Lzr0;->r(Lf7;Lho;Ljava/lang/Object;)V

    .line 128
    .line 129
    .line 130
    sget-object v7, Lbk1;->K:Lf7;

    .line 131
    .line 132
    sget-object v8, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 133
    .line 134
    invoke-virtual {v6, v7, v8}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 135
    .line 136
    .line 137
    :cond_3
    invoke-virtual {v4, v6}, Laj1;->l(Lio;)Lak1;

    .line 138
    .line 139
    .line 140
    move-result-object v6

    .line 141
    invoke-interface {v6}, Lak1;->B()Lbk1;

    .line 142
    .line 143
    .line 144
    move-result-object v6

    .line 145
    new-instance v7, Lmi;

    .line 146
    .line 147
    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    .line 148
    .line 149
    .line 150
    iput-object v5, v7, Lmi;->a:Lbk1;

    .line 151
    .line 152
    iput-object v6, v7, Lmi;->b:Lbk1;

    .line 153
    .line 154
    invoke-virtual {v0, v4, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    goto/16 :goto_0

    .line 158
    .line 159
    :cond_4
    return-object v0
.end method


# virtual methods
.method public final A(Ljava/util/ArrayList;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lri;->f0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    const/4 v2, 0x0

    .line 9
    move v3, v2

    .line 10
    :goto_0
    if-ge v3, v1, :cond_0

    .line 11
    .line 12
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v4

    .line 16
    add-int/lit8 v3, v3, 0x1

    .line 17
    .line 18
    check-cast v4, Laj1;

    .line 19
    .line 20
    const/4 v5, 0x0

    .line 21
    iput-object v5, v4, Laj1;->g:Ljava/util/HashSet;

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v1, Ljava/util/LinkedHashSet;

    .line 25
    .line 26
    iget-object v3, p0, Lri;->Z:Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-direct {v1, v3}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 29
    .line 30
    .line 31
    invoke-interface {v1, p1}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 32
    .line 33
    .line 34
    iget-object p1, p0, Lri;->W:Lx1;

    .line 35
    .line 36
    if-eqz p1, :cond_1

    .line 37
    .line 38
    const/4 v2, 0x1

    .line 39
    :cond_1
    invoke-virtual {p0, v1, v2}, Lri;->r(Ljava/util/LinkedHashSet;Z)Lya;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    invoke-virtual {p0, p1}, Lri;->l(Lya;)V

    .line 44
    .line 45
    .line 46
    monitor-exit v0

    .line 47
    return-void

    .line 48
    :catchall_0
    move-exception p0

    .line 49
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    throw p0
.end method

.method public final a()Ltf;
    .locals 0

    .line 1
    iget-object p0, p0, Lri;->V:Lx1;

    .line 2
    .line 3
    iget-object p0, p0, Lx1;->W:Lw1;

    .line 4
    .line 5
    return-object p0
.end method

.method public final c(Ljava/util/Collection;Lv21;)V
    .locals 3

    .line 1
    const-string v0, "CameraUseCaseAdapter"

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    const-string v2, "addUseCases: appUseCasesToAdd = "

    .line 6
    .line 7
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v2, ", featureGroup = "

    .line 14
    .line 15
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    invoke-static {v0, v1}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Lri;->f0:Ljava/lang/Object;

    .line 29
    .line 30
    monitor-enter v0

    .line 31
    :try_start_0
    iget-object v1, p0, Lri;->V:Lx1;

    .line 32
    .line 33
    iget-object v2, p0, Lri;->e0:Lce;

    .line 34
    .line 35
    invoke-virtual {v1, v2}, Lx1;->q(Lce;)V

    .line 36
    .line 37
    .line 38
    iget-object v1, p0, Lri;->W:Lx1;

    .line 39
    .line 40
    if-eqz v1, :cond_0

    .line 41
    .line 42
    invoke-virtual {v1, v2}, Lx1;->q(Lce;)V

    .line 43
    .line 44
    .line 45
    :cond_0
    new-instance v1, Ljava/util/LinkedHashSet;

    .line 46
    .line 47
    iget-object v2, p0, Lri;->Z:Ljava/util/ArrayList;

    .line 48
    .line 49
    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 50
    .line 51
    .line 52
    invoke-interface {v1, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 53
    .line 54
    .line 55
    invoke-static {v1, p2}, Lri;->n(Ljava/util/LinkedHashSet;Lv21;)Ljava/util/HashMap;

    .line 56
    .line 57
    .line 58
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    :try_start_1
    iget-object p2, p0, Lri;->W:Lx1;

    .line 60
    .line 61
    if-eqz p2, :cond_1

    .line 62
    .line 63
    const/4 p2, 0x1

    .line 64
    goto :goto_0

    .line 65
    :cond_1
    const/4 p2, 0x0

    .line 66
    :goto_0
    invoke-virtual {p0, v1, p2}, Lri;->r(Ljava/util/LinkedHashSet;Z)Lya;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    invoke-virtual {p0, p2}, Lri;->l(Lya;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    .line 72
    .line 73
    :try_start_2
    monitor-exit v0

    .line 74
    return-void

    .line 75
    :catchall_0
    move-exception p0

    .line 76
    goto :goto_1

    .line 77
    :catch_0
    move-exception p0

    .line 78
    invoke-static {p1}, Lri;->B(Ljava/util/HashMap;)V

    .line 79
    .line 80
    .line 81
    new-instance p1, Lki;

    .line 82
    .line 83
    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 84
    .line 85
    .line 86
    throw p1

    .line 87
    :goto_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 88
    throw p0
.end method

.method public final l(Lya;)V
    .locals 10

    .line 1
    iget-object v0, p1, Lya;->i:Lsc1;

    .line 2
    .line 3
    iget-object v0, v0, Lsc1;->a:Ljava/util/Map;

    .line 4
    .line 5
    iget-object v1, p1, Lya;->b:Ljava/util/ArrayList;

    .line 6
    .line 7
    iget-object v2, p0, Lri;->f0:Ljava/lang/Object;

    .line 8
    .line 9
    monitor-enter v2

    .line 10
    :try_start_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 11
    .line 12
    .line 13
    move-result v3

    .line 14
    const/4 v4, 0x0

    .line 15
    move v5, v4

    .line 16
    :goto_0
    if-ge v5, v3, :cond_0

    .line 17
    .line 18
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    add-int/lit8 v5, v5, 0x1

    .line 23
    .line 24
    check-cast v6, Laj1;

    .line 25
    .line 26
    iget-object v7, p0, Lri;->V:Lx1;

    .line 27
    .line 28
    iget-object v7, v7, Lx1;->W:Lw1;

    .line 29
    .line 30
    iget-object v7, v7, Lp70;->V:Ltf;

    .line 31
    .line 32
    invoke-interface {v7}, Ltf;->y()Landroid/graphics/Rect;

    .line 33
    .line 34
    .line 35
    move-result-object v7

    .line 36
    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v8

    .line 40
    check-cast v8, Lh8;

    .line 41
    .line 42
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 43
    .line 44
    .line 45
    iget-object v8, v8, Lh8;->a:Landroid/util/Size;

    .line 46
    .line 47
    invoke-static {v7, v8}, Lri;->s(Landroid/graphics/Rect;Landroid/util/Size;)Landroid/graphics/Matrix;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    invoke-virtual {v6, v7}, Laj1;->A(Landroid/graphics/Matrix;)V

    .line 52
    .line 53
    .line 54
    goto :goto_0

    .line 55
    :catchall_0
    move-exception p0

    .line 56
    goto/16 :goto_7

    .line 57
    .line 58
    :cond_0
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    iget-object v0, p0, Lri;->c0:Ljava/util/List;

    .line 60
    .line 61
    iget-object v1, p1, Lya;->b:Ljava/util/ArrayList;

    .line 62
    .line 63
    iget-object v2, p1, Lya;->a:Ljava/util/LinkedHashSet;

    .line 64
    .line 65
    invoke-static {v1, v0}, Lri;->C(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/ArrayList;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    new-instance v3, Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 75
    .line 76
    .line 77
    invoke-static {v3, v0}, Lri;->C(Ljava/util/ArrayList;Ljava/util/List;)Ljava/util/ArrayList;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    if-nez v1, :cond_1

    .line 86
    .line 87
    const-string v1, "CameraUseCaseAdapter"

    .line 88
    .line 89
    new-instance v2, Ljava/lang/StringBuilder;

    .line 90
    .line 91
    const-string v3, "Unused effects: "

    .line 92
    .line 93
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-static {v1, v0}, Lnf2;->k(Ljava/lang/String;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    :cond_1
    iget-object v0, p1, Lya;->e:Ljava/util/ArrayList;

    .line 107
    .line 108
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 109
    .line 110
    .line 111
    move-result v1

    .line 112
    move v2, v4

    .line 113
    :goto_1
    if-ge v2, v1, :cond_2

    .line 114
    .line 115
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v3

    .line 119
    add-int/lit8 v2, v2, 0x1

    .line 120
    .line 121
    check-cast v3, Laj1;

    .line 122
    .line 123
    iget-object v5, p0, Lri;->V:Lx1;

    .line 124
    .line 125
    invoke-virtual {v3, v5}, Laj1;->C(Lvf;)V

    .line 126
    .line 127
    .line 128
    goto :goto_1

    .line 129
    :cond_2
    iget-object v0, p0, Lri;->V:Lx1;

    .line 130
    .line 131
    iget-object v1, p1, Lya;->e:Ljava/util/ArrayList;

    .line 132
    .line 133
    invoke-virtual {v0, v1}, Lx1;->f(Ljava/util/ArrayList;)V

    .line 134
    .line 135
    .line 136
    iget-object v0, p0, Lri;->W:Lx1;

    .line 137
    .line 138
    if-eqz v0, :cond_4

    .line 139
    .line 140
    iget-object v0, p1, Lya;->e:Ljava/util/ArrayList;

    .line 141
    .line 142
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 143
    .line 144
    .line 145
    move-result v1

    .line 146
    move v2, v4

    .line 147
    :goto_2
    if-ge v2, v1, :cond_3

    .line 148
    .line 149
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    add-int/lit8 v2, v2, 0x1

    .line 154
    .line 155
    check-cast v3, Laj1;

    .line 156
    .line 157
    iget-object v5, p0, Lri;->W:Lx1;

    .line 158
    .line 159
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    invoke-virtual {v3, v5}, Laj1;->C(Lvf;)V

    .line 163
    .line 164
    .line 165
    goto :goto_2

    .line 166
    :cond_3
    iget-object v0, p0, Lri;->W:Lx1;

    .line 167
    .line 168
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    iget-object v1, p1, Lya;->e:Ljava/util/ArrayList;

    .line 172
    .line 173
    invoke-virtual {v0, v1}, Lx1;->f(Ljava/util/ArrayList;)V

    .line 174
    .line 175
    .line 176
    :cond_4
    iget-object v0, p1, Lya;->e:Ljava/util/ArrayList;

    .line 177
    .line 178
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 179
    .line 180
    .line 181
    move-result v0

    .line 182
    if-eqz v0, :cond_9

    .line 183
    .line 184
    iget-object v0, p1, Lya;->d:Ljava/util/ArrayList;

    .line 185
    .line 186
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 187
    .line 188
    .line 189
    move-result v1

    .line 190
    move v2, v4

    .line 191
    :cond_5
    :goto_3
    if-ge v2, v1, :cond_9

    .line 192
    .line 193
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object v3

    .line 197
    add-int/lit8 v2, v2, 0x1

    .line 198
    .line 199
    check-cast v3, Laj1;

    .line 200
    .line 201
    iget-object v5, p1, Lya;->i:Lsc1;

    .line 202
    .line 203
    iget-object v5, v5, Lsc1;->a:Ljava/util/Map;

    .line 204
    .line 205
    invoke-interface {v5, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v6

    .line 209
    if-eqz v6, :cond_5

    .line 210
    .line 211
    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v5

    .line 215
    check-cast v5, Lh8;

    .line 216
    .line 217
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    .line 219
    .line 220
    iget-object v5, v5, Lh8;->f:Lio;

    .line 221
    .line 222
    if-eqz v5, :cond_5

    .line 223
    .line 224
    iget-object v6, v3, Laj1;->o:Lb61;

    .line 225
    .line 226
    iget-object v7, v6, Lb61;->g:Lkj;

    .line 227
    .line 228
    iget-object v7, v7, Lkj;->b:Lhu0;

    .line 229
    .line 230
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 231
    .line 232
    .line 233
    invoke-interface {v5}, Lio;->e()Ljava/util/Set;

    .line 234
    .line 235
    .line 236
    move-result-object v8

    .line 237
    invoke-interface {v8}, Ljava/util/Set;->size()I

    .line 238
    .line 239
    .line 240
    move-result v8

    .line 241
    iget-object v6, v6, Lb61;->g:Lkj;

    .line 242
    .line 243
    iget-object v6, v6, Lkj;->b:Lhu0;

    .line 244
    .line 245
    invoke-virtual {v6}, Lhu0;->e()Ljava/util/Set;

    .line 246
    .line 247
    .line 248
    move-result-object v6

    .line 249
    invoke-interface {v6}, Ljava/util/Set;->size()I

    .line 250
    .line 251
    .line 252
    move-result v6

    .line 253
    if-eq v8, v6, :cond_6

    .line 254
    .line 255
    goto :goto_4

    .line 256
    :cond_6
    invoke-interface {v5}, Lio;->e()Ljava/util/Set;

    .line 257
    .line 258
    .line 259
    move-result-object v6

    .line 260
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 261
    .line 262
    .line 263
    move-result-object v6

    .line 264
    :cond_7
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 265
    .line 266
    .line 267
    move-result v8

    .line 268
    if-eqz v8, :cond_5

    .line 269
    .line 270
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 271
    .line 272
    .line 273
    move-result-object v8

    .line 274
    check-cast v8, Lf7;

    .line 275
    .line 276
    iget-object v9, v7, Lhu0;->V:Ljava/util/TreeMap;

    .line 277
    .line 278
    invoke-virtual {v9, v8}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    .line 279
    .line 280
    .line 281
    move-result v9

    .line 282
    if-eqz v9, :cond_8

    .line 283
    .line 284
    invoke-virtual {v7, v8}, Lhu0;->f(Lf7;)Ljava/lang/Object;

    .line 285
    .line 286
    .line 287
    move-result-object v9

    .line 288
    invoke-interface {v5, v8}, Lio;->f(Lf7;)Ljava/lang/Object;

    .line 289
    .line 290
    .line 291
    move-result-object v8

    .line 292
    invoke-static {v9, v8}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 293
    .line 294
    .line 295
    move-result v8

    .line 296
    if-nez v8, :cond_7

    .line 297
    .line 298
    :cond_8
    :goto_4
    invoke-virtual {v3, v5}, Laj1;->x(Lio;)Lh8;

    .line 299
    .line 300
    .line 301
    move-result-object v5

    .line 302
    iput-object v5, v3, Laj1;->i:Lh8;

    .line 303
    .line 304
    iget-boolean v5, p0, Lri;->g0:Z

    .line 305
    .line 306
    if-eqz v5, :cond_5

    .line 307
    .line 308
    iget-object v5, p0, Lri;->V:Lx1;

    .line 309
    .line 310
    invoke-virtual {v5, v3}, Lx1;->p(Laj1;)V

    .line 311
    .line 312
    .line 313
    iget-object v5, p0, Lri;->W:Lx1;

    .line 314
    .line 315
    if-eqz v5, :cond_5

    .line 316
    .line 317
    invoke-virtual {v5, v3}, Lx1;->p(Laj1;)V

    .line 318
    .line 319
    .line 320
    goto/16 :goto_3

    .line 321
    .line 322
    :cond_9
    iget-object v0, p1, Lya;->c:Ljava/util/ArrayList;

    .line 323
    .line 324
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 325
    .line 326
    .line 327
    move-result v1

    .line 328
    move v2, v4

    .line 329
    :goto_5
    if-ge v2, v1, :cond_b

    .line 330
    .line 331
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object v3

    .line 335
    add-int/lit8 v2, v2, 0x1

    .line 336
    .line 337
    check-cast v3, Laj1;

    .line 338
    .line 339
    iget-object v5, p1, Lya;->h:Ljava/util/HashMap;

    .line 340
    .line 341
    invoke-virtual {v5, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    move-result-object v5

    .line 345
    check-cast v5, Lmi;

    .line 346
    .line 347
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 348
    .line 349
    .line 350
    iget-object v6, p0, Lri;->W:Lx1;

    .line 351
    .line 352
    iget-object v7, p0, Lri;->V:Lx1;

    .line 353
    .line 354
    iget-object v8, v5, Lmi;->a:Lbk1;

    .line 355
    .line 356
    if-eqz v6, :cond_a

    .line 357
    .line 358
    iget-object v5, v5, Lmi;->b:Lbk1;

    .line 359
    .line 360
    invoke-virtual {v3, v7, v6, v8, v5}, Laj1;->b(Lvf;Lvf;Lbk1;Lbk1;)V

    .line 361
    .line 362
    .line 363
    iget-object v5, p1, Lya;->i:Lsc1;

    .line 364
    .line 365
    iget-object v5, v5, Lsc1;->a:Ljava/util/Map;

    .line 366
    .line 367
    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    .line 369
    .line 370
    move-result-object v5

    .line 371
    check-cast v5, Lh8;

    .line 372
    .line 373
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 374
    .line 375
    .line 376
    iget-object v6, p1, Lya;->j:Lsc1;

    .line 377
    .line 378
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 379
    .line 380
    .line 381
    iget-object v6, v6, Lsc1;->a:Ljava/util/Map;

    .line 382
    .line 383
    invoke-interface {v6, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    .line 385
    .line 386
    move-result-object v6

    .line 387
    check-cast v6, Lh8;

    .line 388
    .line 389
    invoke-virtual {v3, v5, v6}, Laj1;->E(Lh8;Lh8;)V

    .line 390
    .line 391
    .line 392
    goto :goto_5

    .line 393
    :cond_a
    iget-object v5, v5, Lmi;->b:Lbk1;

    .line 394
    .line 395
    const/4 v6, 0x0

    .line 396
    invoke-virtual {v3, v7, v6, v8, v5}, Laj1;->b(Lvf;Lvf;Lbk1;Lbk1;)V

    .line 397
    .line 398
    .line 399
    iget-object v5, p1, Lya;->i:Lsc1;

    .line 400
    .line 401
    iget-object v5, v5, Lsc1;->a:Ljava/util/Map;

    .line 402
    .line 403
    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 404
    .line 405
    .line 406
    move-result-object v5

    .line 407
    check-cast v5, Lh8;

    .line 408
    .line 409
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 410
    .line 411
    .line 412
    invoke-virtual {v3, v5, v6}, Laj1;->E(Lh8;Lh8;)V

    .line 413
    .line 414
    .line 415
    goto :goto_5

    .line 416
    :cond_b
    iget-boolean v0, p0, Lri;->g0:Z

    .line 417
    .line 418
    if-eqz v0, :cond_c

    .line 419
    .line 420
    iget-object v0, p0, Lri;->V:Lx1;

    .line 421
    .line 422
    iget-object v1, p1, Lya;->c:Ljava/util/ArrayList;

    .line 423
    .line 424
    invoke-virtual {v0, v1}, Lx1;->g(Ljava/util/ArrayList;)V

    .line 425
    .line 426
    .line 427
    iget-object v0, p0, Lri;->W:Lx1;

    .line 428
    .line 429
    if-eqz v0, :cond_c

    .line 430
    .line 431
    iget-object v1, p1, Lya;->c:Ljava/util/ArrayList;

    .line 432
    .line 433
    invoke-virtual {v0, v1}, Lx1;->g(Ljava/util/ArrayList;)V

    .line 434
    .line 435
    .line 436
    :cond_c
    iget-object v0, p1, Lya;->c:Ljava/util/ArrayList;

    .line 437
    .line 438
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 439
    .line 440
    .line 441
    move-result v1

    .line 442
    :goto_6
    if-ge v4, v1, :cond_d

    .line 443
    .line 444
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 445
    .line 446
    .line 447
    move-result-object v2

    .line 448
    add-int/lit8 v4, v4, 0x1

    .line 449
    .line 450
    check-cast v2, Laj1;

    .line 451
    .line 452
    invoke-virtual {v2}, Laj1;->r()V

    .line 453
    .line 454
    .line 455
    goto :goto_6

    .line 456
    :cond_d
    iget-object v0, p0, Lri;->Z:Ljava/util/ArrayList;

    .line 457
    .line 458
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 459
    .line 460
    .line 461
    iget-object v0, p0, Lri;->Z:Ljava/util/ArrayList;

    .line 462
    .line 463
    iget-object v1, p1, Lya;->a:Ljava/util/LinkedHashSet;

    .line 464
    .line 465
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 466
    .line 467
    .line 468
    iget-object v0, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 469
    .line 470
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 471
    .line 472
    .line 473
    iget-object v0, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 474
    .line 475
    iget-object v1, p1, Lya;->b:Ljava/util/ArrayList;

    .line 476
    .line 477
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 478
    .line 479
    .line 480
    iget-object v0, p1, Lya;->g:Laj1;

    .line 481
    .line 482
    iput-object v0, p0, Lri;->i0:Laj1;

    .line 483
    .line 484
    iget-object p1, p1, Lya;->f:Lqc1;

    .line 485
    .line 486
    iput-object p1, p0, Lri;->j0:Lqc1;

    .line 487
    .line 488
    return-void

    .line 489
    :goto_7
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 490
    throw p0
.end method

.method public final p()V
    .locals 5

    .line 1
    iget-object v0, p0, Lri;->f0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-boolean v1, p0, Lri;->g0:Z

    .line 5
    .line 6
    if-nez v1, :cond_4

    .line 7
    .line 8
    iget-object v1, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-nez v1, :cond_0

    .line 15
    .line 16
    iget-object v1, p0, Lri;->V:Lx1;

    .line 17
    .line 18
    iget-object v2, p0, Lri;->e0:Lce;

    .line 19
    .line 20
    invoke-virtual {v1, v2}, Lx1;->q(Lce;)V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lri;->W:Lx1;

    .line 24
    .line 25
    if-eqz v1, :cond_0

    .line 26
    .line 27
    iget-object v2, p0, Lri;->e0:Lce;

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Lx1;->q(Lce;)V

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    goto :goto_5

    .line 35
    :cond_0
    :goto_0
    iget-object v1, p0, Lri;->V:Lx1;

    .line 36
    .line 37
    iget-object v2, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v1, v2}, Lx1;->g(Ljava/util/ArrayList;)V

    .line 40
    .line 41
    .line 42
    iget-object v1, p0, Lri;->W:Lx1;

    .line 43
    .line 44
    if-eqz v1, :cond_1

    .line 45
    .line 46
    iget-object v2, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 47
    .line 48
    invoke-virtual {v1, v2}, Lx1;->g(Ljava/util/ArrayList;)V

    .line 49
    .line 50
    .line 51
    :cond_1
    iget-object v1, p0, Lri;->f0:Ljava/lang/Object;

    .line 52
    .line 53
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    :try_start_1
    iget-object v2, p0, Lri;->h0:Lio;

    .line 55
    .line 56
    if-eqz v2, :cond_2

    .line 57
    .line 58
    iget-object v3, p0, Lri;->V:Lx1;

    .line 59
    .line 60
    iget-object v3, v3, Lx1;->X:Lv1;

    .line 61
    .line 62
    invoke-virtual {v3, v2}, Lo70;->e(Lio;)V

    .line 63
    .line 64
    .line 65
    goto :goto_1

    .line 66
    :catchall_1
    move-exception p0

    .line 67
    goto :goto_3

    .line 68
    :cond_2
    :goto_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 69
    :try_start_2
    iget-object v1, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 70
    .line 71
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    const/4 v3, 0x0

    .line 76
    :goto_2
    if-ge v3, v2, :cond_3

    .line 77
    .line 78
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v4

    .line 82
    add-int/lit8 v3, v3, 0x1

    .line 83
    .line 84
    check-cast v4, Laj1;

    .line 85
    .line 86
    invoke-virtual {v4}, Laj1;->r()V

    .line 87
    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_3
    const/4 v1, 0x1

    .line 91
    iput-boolean v1, p0, Lri;->g0:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 92
    .line 93
    goto :goto_4

    .line 94
    :goto_3
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 95
    :try_start_4
    throw p0

    .line 96
    :cond_4
    :goto_4
    monitor-exit v0

    .line 97
    return-void

    .line 98
    :goto_5
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 99
    throw p0
.end method

.method public final r(Ljava/util/LinkedHashSet;Z)Lya;
    .locals 19

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    invoke-virtual {v1}, Lri;->z()V

    .line 6
    .line 7
    .line 8
    iget-object v3, v1, Lri;->f0:Ljava/lang/Object;

    .line 9
    .line 10
    monitor-enter v3

    .line 11
    :try_start_0
    iget-object v0, v1, Lri;->c0:Ljava/util/List;

    .line 12
    .line 13
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const/4 v4, 0x2

    .line 18
    const/4 v6, 0x1

    .line 19
    if-nez v0, :cond_7

    .line 20
    .line 21
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 26
    .line 27
    .line 28
    move-result v7

    .line 29
    if-eqz v7, :cond_2

    .line 30
    .line 31
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v7

    .line 35
    check-cast v7, Laj1;

    .line 36
    .line 37
    instance-of v8, v7, Llf0;

    .line 38
    .line 39
    if-nez v8, :cond_1

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_1
    iget-object v7, v7, Laj1;->h:Lbk1;

    .line 43
    .line 44
    sget-object v8, Lmf0;->Z:Lf7;

    .line 45
    .line 46
    invoke-interface {v7, v8}, Ld01;->b(Lf7;)Z

    .line 47
    .line 48
    .line 49
    move-result v9

    .line 50
    if-eqz v9, :cond_0

    .line 51
    .line 52
    invoke-interface {v7, v8}, Ld01;->f(Lf7;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v7

    .line 56
    check-cast v7, Ljava/lang/Integer;

    .line 57
    .line 58
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 62
    .line 63
    .line 64
    move-result v7

    .line 65
    if-eq v7, v6, :cond_6

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_2
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 73
    .line 74
    .line 75
    move-result v7

    .line 76
    if-eqz v7, :cond_5

    .line 77
    .line 78
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v7

    .line 82
    check-cast v7, Laj1;

    .line 83
    .line 84
    instance-of v8, v7, Llf0;

    .line 85
    .line 86
    if-nez v8, :cond_4

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_4
    iget-object v7, v7, Laj1;->h:Lbk1;

    .line 90
    .line 91
    sget-object v8, Lmf0;->Z:Lf7;

    .line 92
    .line 93
    invoke-interface {v7, v8}, Ld01;->b(Lf7;)Z

    .line 94
    .line 95
    .line 96
    move-result v9

    .line 97
    if-eqz v9, :cond_3

    .line 98
    .line 99
    invoke-interface {v7, v8}, Ld01;->f(Lf7;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v7

    .line 103
    check-cast v7, Ljava/lang/Integer;

    .line 104
    .line 105
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 109
    .line 110
    .line 111
    move-result v7

    .line 112
    if-ne v7, v4, :cond_3

    .line 113
    .line 114
    move v0, v6

    .line 115
    goto :goto_2

    .line 116
    :cond_5
    const/4 v0, 0x0

    .line 117
    :goto_2
    if-nez v0, :cond_6

    .line 118
    .line 119
    goto :goto_3

    .line 120
    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 121
    .line 122
    const-string v1, "Ultra HDR image and Raw capture does not support for use with CameraEffect."

    .line 123
    .line 124
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 125
    .line 126
    .line 127
    throw v0

    .line 128
    :catchall_0
    move-exception v0

    .line 129
    goto/16 :goto_1b

    .line 130
    .line 131
    :cond_7
    :goto_3
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 132
    if-nez p2, :cond_11

    .line 133
    .line 134
    invoke-virtual {v1}, Lri;->z()V

    .line 135
    .line 136
    .line 137
    iget-object v0, v1, Lri;->m0:Ldk0;

    .line 138
    .line 139
    iget-object v3, v1, Lri;->V:Lx1;

    .line 140
    .line 141
    iget-object v3, v3, Lx1;->W:Lw1;

    .line 142
    .line 143
    iget-object v3, v3, Lp70;->V:Ltf;

    .line 144
    .line 145
    invoke-interface {v3}, Ltf;->f()Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v3

    .line 149
    iget-object v7, v0, Ldk0;->W:Ljava/lang/Object;

    .line 150
    .line 151
    check-cast v7, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;

    .line 152
    .line 153
    if-eqz v7, :cond_9

    .line 154
    .line 155
    const-string v0, "1"

    .line 156
    .line 157
    sget-object v7, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;->a:Ljava/util/HashSet;

    .line 158
    .line 159
    const-string v7, "oneplus"

    .line 160
    .line 161
    sget-object v8, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 162
    .line 163
    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 164
    .line 165
    .line 166
    move-result v7

    .line 167
    if-eqz v7, :cond_8

    .line 168
    .line 169
    const-string v7, "cph2583"

    .line 170
    .line 171
    sget-object v9, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 172
    .line 173
    invoke-virtual {v7, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 174
    .line 175
    .line 176
    move-result v7

    .line 177
    if-eqz v7, :cond_8

    .line 178
    .line 179
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    move-result v0

    .line 183
    if-eqz v0, :cond_11

    .line 184
    .line 185
    invoke-static {v2}, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;->b(Ljava/util/LinkedHashSet;)Z

    .line 186
    .line 187
    .line 188
    move-result v0

    .line 189
    if-eqz v0, :cond_11

    .line 190
    .line 191
    goto/16 :goto_6

    .line 192
    .line 193
    :cond_8
    const-string v7, "google"

    .line 194
    .line 195
    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 196
    .line 197
    .line 198
    move-result v7

    .line 199
    if-eqz v7, :cond_11

    .line 200
    .line 201
    sget-object v7, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;->a:Ljava/util/HashSet;

    .line 202
    .line 203
    sget-object v8, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 204
    .line 205
    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v8

    .line 209
    invoke-virtual {v7, v8}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 210
    .line 211
    .line 212
    move-result v7

    .line 213
    if-eqz v7, :cond_11

    .line 214
    .line 215
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 216
    .line 217
    .line 218
    move-result v0

    .line 219
    if-eqz v0, :cond_11

    .line 220
    .line 221
    invoke-static {v2}, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;->b(Ljava/util/LinkedHashSet;)Z

    .line 222
    .line 223
    .line 224
    move-result v0

    .line 225
    if-eqz v0, :cond_11

    .line 226
    .line 227
    goto/16 :goto_6

    .line 228
    .line 229
    :cond_9
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 230
    .line 231
    check-cast v0, Landroidx/camera/core/internal/compat/quirk/PreviewGreenTintQuirk;

    .line 232
    .line 233
    if-eqz v0, :cond_11

    .line 234
    .line 235
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    const-string v0, "motorola"

    .line 239
    .line 240
    sget-object v7, Landroid/os/Build;->BRAND:Ljava/lang/String;

    .line 241
    .line 242
    invoke-virtual {v0, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 243
    .line 244
    .line 245
    move-result v0

    .line 246
    if-eqz v0, :cond_11

    .line 247
    .line 248
    const-string v0, "moto e20"

    .line 249
    .line 250
    sget-object v7, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 251
    .line 252
    invoke-virtual {v0, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 253
    .line 254
    .line 255
    move-result v0

    .line 256
    if-eqz v0, :cond_11

    .line 257
    .line 258
    const-string v0, "0"

    .line 259
    .line 260
    invoke-virtual {v3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 261
    .line 262
    .line 263
    move-result v0

    .line 264
    if-eqz v0, :cond_11

    .line 265
    .line 266
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    .line 267
    .line 268
    .line 269
    move-result v0

    .line 270
    if-eq v0, v4, :cond_a

    .line 271
    .line 272
    goto :goto_7

    .line 273
    :cond_a
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    .line 274
    .line 275
    .line 276
    move-result v0

    .line 277
    if-eqz v0, :cond_c

    .line 278
    .line 279
    :cond_b
    const/4 v0, 0x0

    .line 280
    goto :goto_4

    .line 281
    :cond_c
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 282
    .line 283
    .line 284
    move-result-object v0

    .line 285
    :cond_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 286
    .line 287
    .line 288
    move-result v3

    .line 289
    if-eqz v3, :cond_b

    .line 290
    .line 291
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 292
    .line 293
    .line 294
    move-result-object v3

    .line 295
    check-cast v3, Laj1;

    .line 296
    .line 297
    instance-of v3, v3, Ljx0;

    .line 298
    .line 299
    if-eqz v3, :cond_d

    .line 300
    .line 301
    move v0, v6

    .line 302
    :goto_4
    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    .line 303
    .line 304
    .line 305
    move-result v3

    .line 306
    if-eqz v3, :cond_f

    .line 307
    .line 308
    :cond_e
    const/4 v3, 0x0

    .line 309
    goto :goto_5

    .line 310
    :cond_f
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 311
    .line 312
    .line 313
    move-result-object v3

    .line 314
    :cond_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 315
    .line 316
    .line 317
    move-result v7

    .line 318
    if-eqz v7, :cond_e

    .line 319
    .line 320
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 321
    .line 322
    .line 323
    move-result-object v7

    .line 324
    check-cast v7, Laj1;

    .line 325
    .line 326
    iget-object v8, v7, Laj1;->h:Lbk1;

    .line 327
    .line 328
    sget-object v9, Lbk1;->O:Lf7;

    .line 329
    .line 330
    invoke-interface {v8, v9}, Ld01;->b(Lf7;)Z

    .line 331
    .line 332
    .line 333
    move-result v8

    .line 334
    if-eqz v8, :cond_10

    .line 335
    .line 336
    iget-object v7, v7, Laj1;->h:Lbk1;

    .line 337
    .line 338
    invoke-interface {v7}, Lbk1;->k()Ldk1;

    .line 339
    .line 340
    .line 341
    move-result-object v7

    .line 342
    sget-object v8, Ldk1;->VIDEO_CAPTURE:Ldk1;

    .line 343
    .line 344
    if-ne v7, v8, :cond_10

    .line 345
    .line 346
    move v3, v6

    .line 347
    :goto_5
    if-eqz v0, :cond_11

    .line 348
    .line 349
    if-eqz v3, :cond_11

    .line 350
    .line 351
    :goto_6
    invoke-virtual {v1, v2, v6}, Lri;->r(Ljava/util/LinkedHashSet;Z)Lya;

    .line 352
    .line 353
    .line 354
    move-result-object v0

    .line 355
    return-object v0

    .line 356
    :cond_11
    :goto_7
    iget-object v7, v1, Lri;->f0:Ljava/lang/Object;

    .line 357
    .line 358
    monitor-enter v7

    .line 359
    :try_start_1
    invoke-virtual/range {p0 .. p2}, Lri;->x(Ljava/util/LinkedHashSet;Z)Ljava/util/HashSet;

    .line 360
    .line 361
    .line 362
    move-result-object v13

    .line 363
    invoke-virtual {v13}, Ljava/util/HashSet;->size()I

    .line 364
    .line 365
    .line 366
    move-result v0

    .line 367
    const/4 v3, 0x4

    .line 368
    if-ge v0, v4, :cond_12

    .line 369
    .line 370
    invoke-virtual {v1}, Lri;->z()V

    .line 371
    .line 372
    .line 373
    monitor-exit v7

    .line 374
    const/4 v0, 0x0

    .line 375
    :goto_8
    const/16 v17, 0x0

    .line 376
    .line 377
    goto/16 :goto_c

    .line 378
    .line 379
    :catchall_1
    move-exception v0

    .line 380
    goto/16 :goto_1a

    .line 381
    .line 382
    :cond_12
    iget-object v0, v1, Lri;->j0:Lqc1;

    .line 383
    .line 384
    if-eqz v0, :cond_14

    .line 385
    .line 386
    iget-object v0, v0, Lqc1;->r:Lfm1;

    .line 387
    .line 388
    iget-object v0, v0, Lfm1;->V:Ljava/util/HashSet;

    .line 389
    .line 390
    invoke-interface {v0, v13}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    .line 391
    .line 392
    .line 393
    move-result v0

    .line 394
    if-eqz v0, :cond_14

    .line 395
    .line 396
    iget-object v0, v1, Lri;->j0:Lqc1;

    .line 397
    .line 398
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 399
    .line 400
    .line 401
    invoke-virtual {v13}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 402
    .line 403
    .line 404
    move-result-object v8

    .line 405
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 406
    .line 407
    .line 408
    move-result-object v8

    .line 409
    check-cast v8, Laj1;

    .line 410
    .line 411
    iget-object v8, v8, Laj1;->g:Ljava/util/HashSet;

    .line 412
    .line 413
    if-eqz v8, :cond_13

    .line 414
    .line 415
    new-instance v9, Ljava/util/HashSet;

    .line 416
    .line 417
    invoke-direct {v9, v8}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 418
    .line 419
    .line 420
    goto :goto_9

    .line 421
    :cond_13
    const/4 v9, 0x0

    .line 422
    :goto_9
    iput-object v9, v0, Laj1;->g:Ljava/util/HashSet;

    .line 423
    .line 424
    iget-object v0, v1, Lri;->j0:Lqc1;

    .line 425
    .line 426
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    .line 428
    .line 429
    monitor-exit v7

    .line 430
    goto :goto_8

    .line 431
    :cond_14
    filled-new-array {v6, v4, v3}, [I

    .line 432
    .line 433
    .line 434
    move-result-object v0

    .line 435
    new-instance v8, Ljava/util/HashSet;

    .line 436
    .line 437
    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    .line 438
    .line 439
    .line 440
    invoke-virtual {v13}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 441
    .line 442
    .line 443
    move-result-object v9

    .line 444
    :cond_15
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 445
    .line 446
    .line 447
    move-result v10

    .line 448
    if-eqz v10, :cond_1a

    .line 449
    .line 450
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 451
    .line 452
    .line 453
    move-result-object v10

    .line 454
    check-cast v10, Laj1;

    .line 455
    .line 456
    const/4 v11, 0x0

    .line 457
    :goto_a
    const/4 v12, 0x3

    .line 458
    if-ge v11, v12, :cond_15

    .line 459
    .line 460
    aget v12, v0, v11

    .line 461
    .line 462
    invoke-virtual {v10}, Laj1;->k()Ljava/util/Set;

    .line 463
    .line 464
    .line 465
    move-result-object v14

    .line 466
    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 467
    .line 468
    .line 469
    move-result-object v14

    .line 470
    :cond_16
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    .line 471
    .line 472
    .line 473
    move-result v16

    .line 474
    if-eqz v16, :cond_17

    .line 475
    .line 476
    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 477
    .line 478
    .line 479
    move-result-object v16

    .line 480
    check-cast v16, Ljava/lang/Integer;

    .line 481
    .line 482
    const/16 v17, 0x0

    .line 483
    .line 484
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    .line 485
    .line 486
    .line 487
    move-result v5

    .line 488
    and-int v15, v12, v5

    .line 489
    .line 490
    if-ne v15, v5, :cond_16

    .line 491
    .line 492
    move v5, v6

    .line 493
    goto :goto_b

    .line 494
    :cond_17
    const/16 v17, 0x0

    .line 495
    .line 496
    move/from16 v5, v17

    .line 497
    .line 498
    :goto_b
    if-eqz v5, :cond_19

    .line 499
    .line 500
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 501
    .line 502
    .line 503
    move-result-object v5

    .line 504
    invoke-virtual {v8, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    .line 505
    .line 506
    .line 507
    move-result v5

    .line 508
    if-eqz v5, :cond_18

    .line 509
    .line 510
    monitor-exit v7

    .line 511
    const/4 v0, 0x0

    .line 512
    goto :goto_c

    .line 513
    :cond_18
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 514
    .line 515
    .line 516
    move-result-object v5

    .line 517
    invoke-virtual {v8, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 518
    .line 519
    .line 520
    :cond_19
    add-int/lit8 v11, v11, 0x1

    .line 521
    .line 522
    goto :goto_a

    .line 523
    :cond_1a
    const/16 v17, 0x0

    .line 524
    .line 525
    new-instance v8, Lqc1;

    .line 526
    .line 527
    iget-object v9, v1, Lri;->V:Lx1;

    .line 528
    .line 529
    iget-object v10, v1, Lri;->W:Lx1;

    .line 530
    .line 531
    iget-object v11, v1, Lri;->k0:Lao;

    .line 532
    .line 533
    iget-object v12, v1, Lri;->l0:Lao;

    .line 534
    .line 535
    iget-object v14, v1, Lri;->X:Lek1;

    .line 536
    .line 537
    invoke-direct/range {v8 .. v14}, Lqc1;-><init>(Lvf;Lvf;Lao;Lao;Ljava/util/HashSet;Lek1;)V

    .line 538
    .line 539
    .line 540
    monitor-exit v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 541
    move-object v0, v8

    .line 542
    :goto_c
    iget-object v5, v1, Lri;->f0:Ljava/lang/Object;

    .line 543
    .line 544
    monitor-enter v5

    .line 545
    :try_start_2
    new-instance v7, Ljava/util/ArrayList;

    .line 546
    .line 547
    invoke-direct {v7, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 548
    .line 549
    .line 550
    if-eqz v0, :cond_1b

    .line 551
    .line 552
    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 553
    .line 554
    .line 555
    iget-object v8, v0, Lqc1;->r:Lfm1;

    .line 556
    .line 557
    iget-object v8, v8, Lfm1;->V:Ljava/util/HashSet;

    .line 558
    .line 559
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 560
    .line 561
    .line 562
    goto :goto_d

    .line 563
    :catchall_2
    move-exception v0

    .line 564
    goto/16 :goto_19

    .line 565
    .line 566
    :cond_1b
    :goto_d
    iget-object v8, v1, Lri;->f0:Ljava/lang/Object;

    .line 567
    .line 568
    monitor-enter v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 569
    :try_start_3
    iget-object v9, v1, Lri;->e0:Lce;

    .line 570
    .line 571
    sget-object v10, Lce;->c:Lf7;

    .line 572
    .line 573
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 574
    .line 575
    .line 576
    move-result-object v11

    .line 577
    invoke-interface {v9, v10, v11}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 578
    .line 579
    .line 580
    move-result-object v9

    .line 581
    check-cast v9, Ljava/lang/Integer;

    .line 582
    .line 583
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 584
    .line 585
    .line 586
    move-result v9

    .line 587
    if-ne v9, v6, :cond_1c

    .line 588
    .line 589
    move v9, v6

    .line 590
    goto :goto_e

    .line 591
    :cond_1c
    move/from16 v9, v17

    .line 592
    .line 593
    :goto_e
    monitor-exit v8
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 594
    if-eqz v9, :cond_28

    .line 595
    .line 596
    :try_start_4
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 597
    .line 598
    .line 599
    move-result v8

    .line 600
    move/from16 v9, v17

    .line 601
    .line 602
    move v10, v9

    .line 603
    move v11, v10

    .line 604
    :cond_1d
    :goto_f
    if-ge v11, v8, :cond_20

    .line 605
    .line 606
    invoke-virtual {v7, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 607
    .line 608
    .line 609
    move-result-object v12

    .line 610
    add-int/lit8 v11, v11, 0x1

    .line 611
    .line 612
    check-cast v12, Laj1;

    .line 613
    .line 614
    instance-of v13, v12, Ljx0;

    .line 615
    .line 616
    if-nez v13, :cond_1f

    .line 617
    .line 618
    instance-of v13, v12, Lqc1;

    .line 619
    .line 620
    if-eqz v13, :cond_1e

    .line 621
    .line 622
    goto :goto_10

    .line 623
    :cond_1e
    instance-of v12, v12, Llf0;

    .line 624
    .line 625
    if-eqz v12, :cond_1d

    .line 626
    .line 627
    move v9, v6

    .line 628
    goto :goto_f

    .line 629
    :cond_1f
    :goto_10
    move v10, v6

    .line 630
    goto :goto_f

    .line 631
    :cond_20
    if-eqz v9, :cond_22

    .line 632
    .line 633
    if-nez v10, :cond_22

    .line 634
    .line 635
    iget-object v7, v1, Lri;->i0:Laj1;

    .line 636
    .line 637
    instance-of v8, v7, Ljx0;

    .line 638
    .line 639
    if-eqz v8, :cond_21

    .line 640
    .line 641
    goto/16 :goto_13

    .line 642
    .line 643
    :cond_21
    new-instance v7, Lxe0;

    .line 644
    .line 645
    invoke-direct {v7, v4}, Lxe0;-><init>(I)V

    .line 646
    .line 647
    .line 648
    const-string v8, "Preview-Extra"

    .line 649
    .line 650
    iget-object v9, v7, Lxe0;->W:Lzr0;

    .line 651
    .line 652
    sget-object v10, Ljf1;->A:Lf7;

    .line 653
    .line 654
    invoke-virtual {v9, v10, v8}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 655
    .line 656
    .line 657
    new-instance v8, Lkx0;

    .line 658
    .line 659
    iget-object v7, v7, Lxe0;->W:Lzr0;

    .line 660
    .line 661
    invoke-static {v7}, Lhu0;->a(Lio;)Lhu0;

    .line 662
    .line 663
    .line 664
    move-result-object v7

    .line 665
    invoke-direct {v8, v7}, Lkx0;-><init>(Lhu0;)V

    .line 666
    .line 667
    .line 668
    invoke-static {v8}, Ltf0;->z(Ltf0;)V

    .line 669
    .line 670
    .line 671
    new-instance v7, Ljx0;

    .line 672
    .line 673
    invoke-direct {v7, v8}, Laj1;-><init>(Lbk1;)V

    .line 674
    .line 675
    .line 676
    sget-object v8, Ljx0;->y:Ljava/util/concurrent/ScheduledExecutorService;

    .line 677
    .line 678
    iput-object v8, v7, Ljx0;->r:Ljava/util/concurrent/Executor;

    .line 679
    .line 680
    new-instance v8, Lb5;

    .line 681
    .line 682
    invoke-direct {v8, v3}, Lb5;-><init>(I)V

    .line 683
    .line 684
    .line 685
    invoke-virtual {v7, v8}, Ljx0;->G(Lix0;)V

    .line 686
    .line 687
    .line 688
    goto :goto_13

    .line 689
    :cond_22
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 690
    .line 691
    .line 692
    move-result v3

    .line 693
    move/from16 v8, v17

    .line 694
    .line 695
    move v9, v8

    .line 696
    move v10, v9

    .line 697
    :cond_23
    :goto_11
    if-ge v10, v3, :cond_26

    .line 698
    .line 699
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 700
    .line 701
    .line 702
    move-result-object v11

    .line 703
    add-int/lit8 v10, v10, 0x1

    .line 704
    .line 705
    check-cast v11, Laj1;

    .line 706
    .line 707
    instance-of v12, v11, Ljx0;

    .line 708
    .line 709
    if-nez v12, :cond_25

    .line 710
    .line 711
    instance-of v12, v11, Lqc1;

    .line 712
    .line 713
    if-eqz v12, :cond_24

    .line 714
    .line 715
    goto :goto_12

    .line 716
    :cond_24
    instance-of v11, v11, Llf0;

    .line 717
    .line 718
    if-eqz v11, :cond_23

    .line 719
    .line 720
    move v9, v6

    .line 721
    goto :goto_11

    .line 722
    :cond_25
    :goto_12
    move v8, v6

    .line 723
    goto :goto_11

    .line 724
    :cond_26
    if-eqz v8, :cond_28

    .line 725
    .line 726
    if-nez v9, :cond_28

    .line 727
    .line 728
    iget-object v7, v1, Lri;->i0:Laj1;

    .line 729
    .line 730
    instance-of v3, v7, Llf0;

    .line 731
    .line 732
    if-eqz v3, :cond_27

    .line 733
    .line 734
    goto :goto_13

    .line 735
    :cond_27
    invoke-static {}, Lri;->t()Llf0;

    .line 736
    .line 737
    .line 738
    move-result-object v7

    .line 739
    goto :goto_13

    .line 740
    :cond_28
    const/4 v7, 0x0

    .line 741
    :goto_13
    monitor-exit v5
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 742
    new-instance v3, Ljava/util/ArrayList;

    .line 743
    .line 744
    invoke-direct {v3, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 745
    .line 746
    .line 747
    if-eqz v7, :cond_29

    .line 748
    .line 749
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 750
    .line 751
    .line 752
    :cond_29
    if-eqz v0, :cond_2a

    .line 753
    .line 754
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 755
    .line 756
    .line 757
    iget-object v5, v0, Lqc1;->r:Lfm1;

    .line 758
    .line 759
    iget-object v5, v5, Lfm1;->V:Ljava/util/HashSet;

    .line 760
    .line 761
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 762
    .line 763
    .line 764
    :cond_2a
    new-instance v11, Ljava/util/ArrayList;

    .line 765
    .line 766
    invoke-direct {v11, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 767
    .line 768
    .line 769
    iget-object v5, v1, Lri;->a0:Ljava/util/ArrayList;

    .line 770
    .line 771
    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 772
    .line 773
    .line 774
    new-instance v12, Ljava/util/ArrayList;

    .line 775
    .line 776
    invoke-direct {v12, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 777
    .line 778
    .line 779
    iget-object v5, v1, Lri;->a0:Ljava/util/ArrayList;

    .line 780
    .line 781
    invoke-virtual {v12, v5}, Ljava/util/ArrayList;->retainAll(Ljava/util/Collection;)Z

    .line 782
    .line 783
    .line 784
    new-instance v5, Ljava/util/ArrayList;

    .line 785
    .line 786
    iget-object v8, v1, Lri;->a0:Ljava/util/ArrayList;

    .line 787
    .line 788
    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 789
    .line 790
    .line 791
    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    .line 792
    .line 793
    .line 794
    iget-object v8, v1, Lri;->e0:Lce;

    .line 795
    .line 796
    sget-object v9, Lce;->b:Lf7;

    .line 797
    .line 798
    sget-object v10, Lek1;->a:Lck1;

    .line 799
    .line 800
    invoke-interface {v8, v9, v10}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 801
    .line 802
    .line 803
    move-result-object v8

    .line 804
    check-cast v8, Lek1;

    .line 805
    .line 806
    iget-object v9, v1, Lri;->X:Lek1;

    .line 807
    .line 808
    iget-object v10, v1, Lri;->d0:Landroid/util/Range;

    .line 809
    .line 810
    invoke-static {v11, v8, v9, v10}, Lri;->w(Ljava/util/ArrayList;Lek1;Lek1;Landroid/util/Range;)Ljava/util/HashMap;

    .line 811
    .line 812
    .line 813
    move-result-object v18

    .line 814
    new-array v8, v4, [Ljava/util/List;

    .line 815
    .line 816
    aput-object v11, v8, v17

    .line 817
    .line 818
    aput-object v12, v8, v6

    .line 819
    .line 820
    move/from16 v9, v17

    .line 821
    .line 822
    :goto_14
    if-ge v9, v4, :cond_2d

    .line 823
    .line 824
    aget-object v10, v8, v9

    .line 825
    .line 826
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 827
    .line 828
    .line 829
    move-result-object v10

    .line 830
    :cond_2b
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    .line 831
    .line 832
    .line 833
    move-result v13

    .line 834
    if-eqz v13, :cond_2c

    .line 835
    .line 836
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 837
    .line 838
    .line 839
    move-result-object v13

    .line 840
    check-cast v13, Laj1;

    .line 841
    .line 842
    iget-object v13, v13, Laj1;->g:Ljava/util/HashSet;

    .line 843
    .line 844
    if-eqz v13, :cond_2b

    .line 845
    .line 846
    move/from16 v17, v6

    .line 847
    .line 848
    :cond_2c
    if-eqz v17, :cond_2e

    .line 849
    .line 850
    :cond_2d
    move/from16 v15, v17

    .line 851
    .line 852
    goto :goto_15

    .line 853
    :cond_2e
    add-int/lit8 v9, v9, 0x1

    .line 854
    .line 855
    goto :goto_14

    .line 856
    :goto_15
    :try_start_5
    iget-object v8, v1, Lri;->n0:Ldk0;

    .line 857
    .line 858
    invoke-virtual {v1}, Lri;->v()I

    .line 859
    .line 860
    .line 861
    move-result v9

    .line 862
    iget-object v4, v1, Lri;->V:Lx1;

    .line 863
    .line 864
    iget-object v10, v4, Lx1;->W:Lw1;

    .line 865
    .line 866
    iget-object v13, v1, Lri;->e0:Lce;

    .line 867
    .line 868
    iget-object v14, v1, Lri;->d0:Landroid/util/Range;

    .line 869
    .line 870
    invoke-virtual/range {v8 .. v15}, Ldk0;->j(ILtf;Ljava/util/ArrayList;Ljava/util/ArrayList;Lce;Landroid/util/Range;Z)Lsc1;

    .line 871
    .line 872
    .line 873
    move-result-object v4

    .line 874
    iget-object v8, v1, Lri;->W:Lx1;

    .line 875
    .line 876
    if-eqz v8, :cond_2f

    .line 877
    .line 878
    iget-object v8, v1, Lri;->n0:Ldk0;

    .line 879
    .line 880
    invoke-virtual {v1}, Lri;->v()I

    .line 881
    .line 882
    .line 883
    move-result v9

    .line 884
    iget-object v10, v1, Lri;->W:Lx1;

    .line 885
    .line 886
    invoke-static {v10}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 887
    .line 888
    .line 889
    iget-object v10, v10, Lx1;->W:Lw1;

    .line 890
    .line 891
    iget-object v13, v1, Lri;->e0:Lce;

    .line 892
    .line 893
    iget-object v14, v1, Lri;->d0:Landroid/util/Range;

    .line 894
    .line 895
    invoke-virtual/range {v8 .. v15}, Ldk0;->j(ILtf;Ljava/util/ArrayList;Ljava/util/ArrayList;Lce;Landroid/util/Range;Z)Lsc1;

    .line 896
    .line 897
    .line 898
    move-result-object v15
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_0

    .line 899
    move-object v10, v15

    .line 900
    :goto_16
    move-object v6, v0

    .line 901
    goto :goto_17

    .line 902
    :catch_0
    move-exception v0

    .line 903
    goto :goto_18

    .line 904
    :cond_2f
    const/4 v10, 0x0

    .line 905
    goto :goto_16

    .line 906
    :goto_17
    new-instance v0, Lya;

    .line 907
    .line 908
    move-object v1, v2

    .line 909
    move-object v2, v3

    .line 910
    move-object v9, v4

    .line 911
    move-object v3, v11

    .line 912
    move-object v4, v12

    .line 913
    move-object/from16 v8, v18

    .line 914
    .line 915
    invoke-direct/range {v0 .. v10}, Lya;-><init>(Ljava/util/LinkedHashSet;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;Lqc1;Laj1;Ljava/util/HashMap;Lsc1;Lsc1;)V

    .line 916
    .line 917
    .line 918
    return-object v0

    .line 919
    :goto_18
    if-nez p2, :cond_30

    .line 920
    .line 921
    invoke-virtual {v1}, Lri;->z()V

    .line 922
    .line 923
    .line 924
    iget-object v3, v1, Lri;->W:Lx1;

    .line 925
    .line 926
    if-nez v3, :cond_30

    .line 927
    .line 928
    invoke-virtual {v1, v2, v6}, Lri;->r(Ljava/util/LinkedHashSet;Z)Lya;

    .line 929
    .line 930
    .line 931
    move-result-object v0

    .line 932
    return-object v0

    .line 933
    :cond_30
    throw v0

    .line 934
    :catchall_3
    move-exception v0

    .line 935
    :try_start_6
    monitor-exit v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 936
    :try_start_7
    throw v0

    .line 937
    :goto_19
    monitor-exit v5
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 938
    throw v0

    .line 939
    :goto_1a
    :try_start_8
    monitor-exit v7
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 940
    throw v0

    .line 941
    :goto_1b
    :try_start_9
    monitor-exit v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    .line 942
    throw v0
.end method

.method public final u()V
    .locals 4

    .line 1
    iget-object v0, p0, Lri;->f0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-boolean v1, p0, Lri;->g0:Z

    .line 5
    .line 6
    if-eqz v1, :cond_1

    .line 7
    .line 8
    iget-object v1, p0, Lri;->V:Lx1;

    .line 9
    .line 10
    new-instance v2, Ljava/util/ArrayList;

    .line 11
    .line 12
    iget-object v3, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v1, v2}, Lx1;->f(Ljava/util/ArrayList;)V

    .line 18
    .line 19
    .line 20
    iget-object v1, p0, Lri;->W:Lx1;

    .line 21
    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    new-instance v2, Ljava/util/ArrayList;

    .line 25
    .line 26
    iget-object v3, p0, Lri;->a0:Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1, v2}, Lx1;->f(Ljava/util/ArrayList;)V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :catchall_0
    move-exception p0

    .line 36
    goto :goto_2

    .line 37
    :cond_0
    :goto_0
    iget-object v1, p0, Lri;->f0:Ljava/lang/Object;

    .line 38
    .line 39
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    :try_start_1
    iget-object v2, p0, Lri;->V:Lx1;

    .line 41
    .line 42
    iget-object v2, v2, Lx1;->X:Lv1;

    .line 43
    .line 44
    iget-object v3, v2, Lo70;->b:Lje;

    .line 45
    .line 46
    invoke-interface {v3}, Lje;->c()Lio;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    iput-object v3, p0, Lri;->h0:Lio;

    .line 51
    .line 52
    invoke-virtual {v2}, Lo70;->f()V

    .line 53
    .line 54
    .line 55
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 56
    const/4 v1, 0x0

    .line 57
    :try_start_2
    iput-boolean v1, p0, Lri;->g0:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :catchall_1
    move-exception p0

    .line 61
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 62
    :try_start_4
    throw p0

    .line 63
    :cond_1
    :goto_1
    monitor-exit v0

    .line 64
    return-void

    .line 65
    :goto_2
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 66
    throw p0
.end method

.method public final v()I
    .locals 2

    .line 1
    iget-object v0, p0, Lri;->f0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lri;->b0:Lne;

    .line 5
    .line 6
    iget-object v1, p0, Lne;->b:Ljava/lang/Object;

    .line 7
    .line 8
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    :try_start_1
    iget p0, p0, Lne;->e:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 10
    .line 11
    :try_start_2
    monitor-exit v1

    .line 12
    const/4 v1, 0x2

    .line 13
    if-ne p0, v1, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    monitor-exit v0

    .line 17
    return p0

    .line 18
    :catchall_0
    move-exception p0

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    monitor-exit v0

    .line 21
    const/4 p0, 0x0

    .line 22
    return p0

    .line 23
    :catchall_1
    move-exception p0

    .line 24
    monitor-exit v1

    .line 25
    throw p0

    .line 26
    :goto_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 27
    throw p0
.end method

.method public final x(Ljava/util/LinkedHashSet;Z)Ljava/util/HashSet;
    .locals 4

    .line 1
    new-instance v0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lri;->f0:Ljava/lang/Object;

    .line 7
    .line 8
    monitor-enter v1

    .line 9
    :try_start_0
    iget-object p0, p0, Lri;->c0:Ljava/util/List;

    .line 10
    .line 11
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-nez v2, :cond_4

    .line 20
    .line 21
    if-eqz p2, :cond_0

    .line 22
    .line 23
    const/4 p0, 0x3

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    const/4 p0, 0x0

    .line 26
    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    :cond_1
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    if-eqz p2, :cond_3

    .line 36
    .line 37
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object p2

    .line 41
    check-cast p2, Laj1;

    .line 42
    .line 43
    instance-of v1, p2, Lqc1;

    .line 44
    .line 45
    xor-int/lit8 v1, v1, 0x1

    .line 46
    .line 47
    const-string v2, "Only support one level of sharing for now."

    .line 48
    .line 49
    invoke-static {v2, v1}, Lng2;->a(Ljava/lang/String;Z)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p2}, Laj1;->k()Ljava/util/Set;

    .line 53
    .line 54
    .line 55
    move-result-object v1

    .line 56
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 61
    .line 62
    .line 63
    move-result v2

    .line 64
    if-eqz v2, :cond_1

    .line 65
    .line 66
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    check-cast v2, Ljava/lang/Integer;

    .line 71
    .line 72
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 73
    .line 74
    .line 75
    move-result v2

    .line 76
    and-int v3, p0, v2

    .line 77
    .line 78
    if-ne v3, v2, :cond_2

    .line 79
    .line 80
    invoke-virtual {v0, p2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_3
    return-object v0

    .line 85
    :catchall_0
    move-exception p0

    .line 86
    goto :goto_2

    .line 87
    :cond_4
    :try_start_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    if-nez p0, :cond_5

    .line 92
    .line 93
    const/4 p0, 0x0

    .line 94
    throw p0

    .line 95
    :cond_5
    new-instance p0, Ljava/lang/ClassCastException;

    .line 96
    .line 97
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 98
    .line 99
    .line 100
    throw p0

    .line 101
    :goto_2
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 102
    throw p0
.end method

.method public final y()Ljava/util/List;
    .locals 2

    .line 1
    iget-object v0, p0, Lri;->f0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    .line 5
    .line 6
    iget-object p0, p0, Lri;->Z:Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 9
    .line 10
    .line 11
    monitor-exit v0

    .line 12
    return-object v1

    .line 13
    :catchall_0
    move-exception p0

    .line 14
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    throw p0
.end method

.method public final z()V
    .locals 1

    .line 1
    iget-object v0, p0, Lri;->f0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lri;->e0:Lce;

    .line 5
    .line 6
    invoke-interface {p0}, Lce;->m()V

    .line 7
    .line 8
    .line 9
    monitor-exit v0

    .line 10
    return-void

    .line 11
    :catchall_0
    move-exception p0

    .line 12
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    throw p0
.end method
