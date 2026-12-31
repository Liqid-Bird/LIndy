.class public final Lkw0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Liw0;


# instance fields
.field public V:Lw40;

.field public W:Lm40;

.field public X:Lt60;

.field public Y:Lio/flutter/embedding/engine/FlutterJNI;

.field public Z:Lyc0;

.field public final a0:Ls0;

.field public final b0:Landroid/util/SparseArray;

.field public final c0:Landroid/util/SparseArray;

.field public final d0:Ldk0;

.field public final e0:Ljava/util/ArrayList;

.field public final f0:Ljava/lang/Object;

.field public final g0:Ljava/util/ArrayList;

.field public h0:Landroid/view/SurfaceControl$Transaction;

.field public i0:Landroid/view/SurfaceControl$Transaction;

.field public j0:Landroid/view/Surface;

.field public k0:Landroid/view/SurfaceControl;

.field public final l0:Ljava/util/HashSet;

.field public final m0:Ld50;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-object v0, p0, Lkw0;->Y:Lio/flutter/embedding/engine/FlutterJNI;

    .line 6
    .line 7
    new-instance v1, Ljava/lang/Object;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v1, p0, Lkw0;->f0:Ljava/lang/Object;

    .line 13
    .line 14
    iput-object v0, p0, Lkw0;->j0:Landroid/view/Surface;

    .line 15
    .line 16
    iput-object v0, p0, Lkw0;->k0:Landroid/view/SurfaceControl;

    .line 17
    .line 18
    new-instance v0, Ljava/util/HashSet;

    .line 19
    .line 20
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lkw0;->l0:Ljava/util/HashSet;

    .line 24
    .line 25
    new-instance v0, Ld50;

    .line 26
    .line 27
    const/16 v1, 0x16

    .line 28
    .line 29
    invoke-direct {v0, v1, p0}, Ld50;-><init>(ILjava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lkw0;->m0:Ld50;

    .line 33
    .line 34
    new-instance v0, Ls0;

    .line 35
    .line 36
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    iput-object v0, p0, Lkw0;->a0:Ls0;

    .line 40
    .line 41
    new-instance v0, Landroid/util/SparseArray;

    .line 42
    .line 43
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object v0, p0, Lkw0;->b0:Landroid/util/SparseArray;

    .line 47
    .line 48
    new-instance v0, Landroid/util/SparseArray;

    .line 49
    .line 50
    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    .line 51
    .line 52
    .line 53
    iput-object v0, p0, Lkw0;->c0:Landroid/util/SparseArray;

    .line 54
    .line 55
    new-instance v0, Ljava/util/ArrayList;

    .line 56
    .line 57
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 58
    .line 59
    .line 60
    iput-object v0, p0, Lkw0;->e0:Ljava/util/ArrayList;

    .line 61
    .line 62
    new-instance v0, Ljava/util/ArrayList;

    .line 63
    .line 64
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 65
    .line 66
    .line 67
    iput-object v0, p0, Lkw0;->g0:Ljava/util/ArrayList;

    .line 68
    .line 69
    sget-object v0, Ldk0;->Y:Ldk0;

    .line 70
    .line 71
    if-nez v0, :cond_0

    .line 72
    .line 73
    new-instance v0, Ldk0;

    .line 74
    .line 75
    const/16 v1, 0x9

    .line 76
    .line 77
    invoke-direct {v0, v1}, Ldk0;-><init>(I)V

    .line 78
    .line 79
    .line 80
    sput-object v0, Ldk0;->Y:Ldk0;

    .line 81
    .line 82
    :cond_0
    iput-object v0, p0, Lkw0;->d0:Ldk0;

    .line 83
    .line 84
    return-void
.end method


# virtual methods
.method public final a()Lio/flutter/embedding/engine/FlutterOverlaySurface;
    .locals 4

    .line 1
    iget-object v0, p0, Lkw0;->j0:Landroid/view/Surface;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Landroid/view/SurfaceControl$Builder;

    .line 7
    .line 8
    invoke-direct {v0}, Landroid/view/SurfaceControl$Builder;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v2, p0, Lkw0;->X:Lt60;

    .line 12
    .line 13
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    iget-object v3, p0, Lkw0;->X:Lt60;

    .line 18
    .line 19
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    invoke-virtual {v0, v2, v3}, Landroid/view/SurfaceControl$Builder;->setBufferSize(II)Landroid/view/SurfaceControl$Builder;

    .line 24
    .line 25
    .line 26
    const/4 v2, 0x1

    .line 27
    invoke-virtual {v0, v2}, Landroid/view/SurfaceControl$Builder;->setFormat(I)Landroid/view/SurfaceControl$Builder;

    .line 28
    .line 29
    .line 30
    const-string v2, "Flutter Overlay Surface"

    .line 31
    .line 32
    invoke-virtual {v0, v2}, Landroid/view/SurfaceControl$Builder;->setName(Ljava/lang/String;)Landroid/view/SurfaceControl$Builder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Landroid/view/SurfaceControl$Builder;->setOpaque(Z)Landroid/view/SurfaceControl$Builder;

    .line 36
    .line 37
    .line 38
    invoke-static {v0}, Ll1;->s(Landroid/view/SurfaceControl$Builder;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Builder;->build()Landroid/view/SurfaceControl;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    iget-object v2, p0, Lkw0;->X:Lt60;

    .line 46
    .line 47
    invoke-static {v2}, Lk0;->j(Lt60;)Landroid/view/AttachedSurfaceControl;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-static {v2, v0}, Lk0;->m(Landroid/view/AttachedSurfaceControl;Landroid/view/SurfaceControl;)Landroid/view/SurfaceControl$Transaction;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    const/16 v3, 0x3e8

    .line 56
    .line 57
    invoke-virtual {v2, v0, v3}, Landroid/view/SurfaceControl$Transaction;->setLayer(Landroid/view/SurfaceControl;I)Landroid/view/SurfaceControl$Transaction;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->apply()V

    .line 61
    .line 62
    .line 63
    new-instance v2, Landroid/view/Surface;

    .line 64
    .line 65
    invoke-direct {v2, v0}, Landroid/view/Surface;-><init>(Landroid/view/SurfaceControl;)V

    .line 66
    .line 67
    .line 68
    iput-object v2, p0, Lkw0;->j0:Landroid/view/Surface;

    .line 69
    .line 70
    iput-object v0, p0, Lkw0;->k0:Landroid/view/SurfaceControl;

    .line 71
    .line 72
    move-object v0, v2

    .line 73
    :cond_0
    new-instance p0, Lio/flutter/embedding/engine/FlutterOverlaySurface;

    .line 74
    .line 75
    invoke-direct {p0, v1, v0}, Lio/flutter/embedding/engine/FlutterOverlaySurface;-><init>(ILandroid/view/Surface;)V

    .line 76
    .line 77
    .line 78
    return-object p0
.end method

.method public final b(Lio/flutter/view/e;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lkw0;->a0:Ls0;

    .line 2
    .line 3
    iput-object p1, p0, Ls0;->a:Lio/flutter/view/e;

    .line 4
    .line 5
    return-void
.end method

.method public final c(I)Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final d(I)V
    .locals 0

    .line 1
    iget-object p0, p0, Lkw0;->b0:Landroid/util/SparseArray;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    invoke-static {}, Lox0;->a()V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final e()V
    .locals 1

    .line 1
    iget-object p0, p0, Lkw0;->a0:Ls0;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    iput-object v0, p0, Ls0;->a:Lio/flutter/view/e;

    .line 5
    .line 6
    return-void
.end method

.method public final f()V
    .locals 6

    .line 1
    iget-object v0, p0, Lkw0;->i0:Landroid/view/SurfaceControl$Transaction;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iput-object v1, p0, Lkw0;->i0:Landroid/view/SurfaceControl$Transaction;

    .line 5
    .line 6
    invoke-static {}, Lt3;->h()Landroid/view/SurfaceControl$Transaction;

    .line 7
    .line 8
    .line 9
    move-result-object v2

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v2, v0}, Landroid/view/SurfaceControl$Transaction;->merge(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-virtual {v0}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 17
    .line 18
    .line 19
    :cond_0
    iget-object v0, p0, Lkw0;->g0:Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    const/4 v4, 0x0

    .line 26
    :goto_0
    if-ge v4, v3, :cond_1

    .line 27
    .line 28
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    add-int/lit8 v4, v4, 0x1

    .line 33
    .line 34
    check-cast v5, Landroid/view/SurfaceControl$Transaction;

    .line 35
    .line 36
    invoke-virtual {v2, v5}, Landroid/view/SurfaceControl$Transaction;->merge(Landroid/view/SurfaceControl$Transaction;)Landroid/view/SurfaceControl$Transaction;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    goto :goto_0

    .line 41
    :cond_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 42
    .line 43
    .line 44
    iget-object v0, p0, Lkw0;->X:Lt60;

    .line 45
    .line 46
    if-nez v0, :cond_2

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_2
    invoke-static {v0}, Lk0;->j(Lt60;)Landroid/view/AttachedSurfaceControl;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    :goto_1
    if-nez v1, :cond_3

    .line 54
    .line 55
    invoke-virtual {v2}, Landroid/view/SurfaceControl$Transaction;->close()V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_3
    iget-object p0, p0, Lkw0;->X:Lt60;

    .line 60
    .line 61
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 62
    .line 63
    .line 64
    invoke-static {v1, v2}, Lk0;->v(Landroid/view/AttachedSurfaceControl;Landroid/view/SurfaceControl$Transaction;)V

    .line 65
    .line 66
    .line 67
    return-void
.end method
