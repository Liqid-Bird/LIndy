.class public final Lke1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:I

.field public final b:Landroid/graphics/Matrix;

.field public final c:Z

.field public final d:Landroid/graphics/Rect;

.field public final e:Z

.field public final f:I

.field public final g:Lh8;

.field public h:I

.field public i:I

.field public j:Z

.field public k:Lve1;

.field public l:Lje1;

.field public final m:Ljava/util/HashSet;

.field public n:Z

.field public final o:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(IILh8;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lke1;->j:Z

    .line 6
    .line 7
    new-instance v1, Ljava/util/HashSet;

    .line 8
    .line 9
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v1, p0, Lke1;->m:Ljava/util/HashSet;

    .line 13
    .line 14
    iput-boolean v0, p0, Lke1;->n:Z

    .line 15
    .line 16
    new-instance v0, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lke1;->o:Ljava/util/ArrayList;

    .line 22
    .line 23
    iput p1, p0, Lke1;->f:I

    .line 24
    .line 25
    iput p2, p0, Lke1;->a:I

    .line 26
    .line 27
    iput-object p3, p0, Lke1;->g:Lh8;

    .line 28
    .line 29
    iput-object p4, p0, Lke1;->b:Landroid/graphics/Matrix;

    .line 30
    .line 31
    iput-boolean p5, p0, Lke1;->c:Z

    .line 32
    .line 33
    iput-object p6, p0, Lke1;->d:Landroid/graphics/Rect;

    .line 34
    .line 35
    iput p7, p0, Lke1;->i:I

    .line 36
    .line 37
    iput p8, p0, Lke1;->h:I

    .line 38
    .line 39
    iput-boolean p9, p0, Lke1;->e:Z

    .line 40
    .line 41
    new-instance p1, Lje1;

    .line 42
    .line 43
    iget-object p3, p3, Lh8;->a:Landroid/util/Size;

    .line 44
    .line 45
    invoke-direct {p1, p2, p3}, Lje1;-><init>(ILandroid/util/Size;)V

    .line 46
    .line 47
    .line 48
    iput-object p1, p0, Lke1;->l:Lje1;

    .line 49
    .line 50
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    iget-boolean p0, p0, Lke1;->n:Z

    .line 2
    .line 3
    xor-int/lit8 p0, p0, 0x1

    .line 4
    .line 5
    const-string v0, "Edge is already closed."

    .line 6
    .line 7
    invoke-static {v0, p0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final b()V
    .locals 1

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lke1;->l:Lje1;

    .line 5
    .line 6
    invoke-virtual {v0}, Lje1;->a()V

    .line 7
    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lke1;->n:Z

    .line 11
    .line 12
    iget-object v0, p0, Lke1;->o:Ljava/util/ArrayList;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 15
    .line 16
    .line 17
    iget-object p0, p0, Lke1;->m:Ljava/util/HashSet;

    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/util/HashSet;->clear()V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public final c(Z)Lve1;
    .locals 5

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lke1;->a()V

    .line 5
    .line 6
    .line 7
    new-instance v0, Lve1;

    .line 8
    .line 9
    iget-object v1, p0, Lke1;->g:Lh8;

    .line 10
    .line 11
    iget-object v2, v1, Lh8;->a:Landroid/util/Size;

    .line 12
    .line 13
    iget-object v1, v1, Lh8;->c:Lay;

    .line 14
    .line 15
    new-instance v3, Lfe1;

    .line 16
    .line 17
    const/4 v4, 0x0

    .line 18
    invoke-direct {v3, p0, v4}, Lfe1;-><init>(Lke1;I)V

    .line 19
    .line 20
    .line 21
    invoke-direct {v0, v2, p1, v1, v3}, Lve1;-><init>(Landroid/util/Size;ZLay;Lfe1;)V

    .line 22
    .line 23
    .line 24
    :try_start_0
    iget-object p1, v0, Lve1;->j:Lxg0;

    .line 25
    .line 26
    iget-object v1, p0, Lke1;->l:Lje1;

    .line 27
    .line 28
    new-instance v2, Lee1;

    .line 29
    .line 30
    invoke-direct {v2, v1, v4}, Lee1;-><init>(Lje1;I)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, p1, v2}, Lje1;->g(Lnv;Ljava/lang/Runnable;)Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-eqz v2, :cond_0

    .line 38
    .line 39
    iget-object v1, v1, Lnv;->e:Lib;

    .line 40
    .line 41
    invoke-static {v1}, Lct1;->d(Lkn0;)Lkn0;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    new-instance v2, Lge1;

    .line 46
    .line 47
    invoke-direct {v2, p1, v4}, Lge1;-><init>(Lnv;I)V

    .line 48
    .line 49
    .line 50
    invoke-static {}, Lxw;->a()Lxw;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-interface {v1, v2, p1}, Lkn0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V
    :try_end_0
    .catch Lmv; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 55
    .line 56
    .line 57
    goto :goto_0

    .line 58
    :catch_0
    move-exception p0

    .line 59
    goto :goto_1

    .line 60
    :cond_0
    :goto_0
    iput-object v0, p0, Lke1;->k:Lve1;

    .line 61
    .line 62
    invoke-virtual {p0}, Lke1;->e()V

    .line 63
    .line 64
    .line 65
    return-object v0

    .line 66
    :goto_1
    invoke-virtual {v0}, Lve1;->b()V

    .line 67
    .line 68
    .line 69
    throw p0

    .line 70
    :catch_1
    move-exception p0

    .line 71
    new-instance p1, Ljava/lang/AssertionError;

    .line 72
    .line 73
    const-string v0, "Surface is somehow already closed"

    .line 74
    .line 75
    invoke-direct {p1, v0, p0}, Ljava/lang/AssertionError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 76
    .line 77
    .line 78
    throw p1
.end method

.method public final d()V
    .locals 3

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lke1;->a()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lke1;->l:Lje1;

    .line 8
    .line 9
    invoke-static {}, Lnh2;->a()V

    .line 10
    .line 11
    .line 12
    iget-object v1, v0, Lje1;->p:Lnv;

    .line 13
    .line 14
    if-nez v1, :cond_0

    .line 15
    .line 16
    iget-object v1, v0, Lnv;->a:Ljava/lang/Object;

    .line 17
    .line 18
    monitor-enter v1

    .line 19
    :try_start_0
    iget-boolean v0, v0, Lnv;->c:Z

    .line 20
    .line 21
    monitor-exit v1

    .line 22
    if-nez v0, :cond_0

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :catchall_0
    move-exception p0

    .line 26
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    throw p0

    .line 28
    :cond_0
    const/4 v0, 0x0

    .line 29
    iput-boolean v0, p0, Lke1;->j:Z

    .line 30
    .line 31
    iget-object v0, p0, Lke1;->l:Lje1;

    .line 32
    .line 33
    invoke-virtual {v0}, Lje1;->a()V

    .line 34
    .line 35
    .line 36
    new-instance v0, Lje1;

    .line 37
    .line 38
    iget-object v1, p0, Lke1;->g:Lh8;

    .line 39
    .line 40
    iget-object v1, v1, Lh8;->a:Landroid/util/Size;

    .line 41
    .line 42
    iget v2, p0, Lke1;->a:I

    .line 43
    .line 44
    invoke-direct {v0, v2, v1}, Lje1;-><init>(ILandroid/util/Size;)V

    .line 45
    .line 46
    .line 47
    iput-object v0, p0, Lke1;->l:Lje1;

    .line 48
    .line 49
    iget-object p0, p0, Lke1;->m:Ljava/util/HashSet;

    .line 50
    .line 51
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-eqz v0, :cond_1

    .line 60
    .line 61
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    check-cast v0, Ljava/lang/Runnable;

    .line 66
    .line 67
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 68
    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_1
    :goto_1
    return-void
.end method

.method public final e()V
    .locals 7

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    iget-object v1, p0, Lke1;->d:Landroid/graphics/Rect;

    .line 5
    .line 6
    iget v2, p0, Lke1;->i:I

    .line 7
    .line 8
    iget v3, p0, Lke1;->h:I

    .line 9
    .line 10
    iget-boolean v4, p0, Lke1;->c:Z

    .line 11
    .line 12
    iget-object v5, p0, Lke1;->b:Landroid/graphics/Matrix;

    .line 13
    .line 14
    iget-boolean v6, p0, Lke1;->e:Z

    .line 15
    .line 16
    new-instance v0, Ll8;

    .line 17
    .line 18
    invoke-direct/range {v0 .. v6}, Ll8;-><init>(Landroid/graphics/Rect;IIZLandroid/graphics/Matrix;Z)V

    .line 19
    .line 20
    .line 21
    iget-object v1, p0, Lke1;->k:Lve1;

    .line 22
    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    iget-object v2, v1, Lve1;->a:Ljava/lang/Object;

    .line 26
    .line 27
    monitor-enter v2

    .line 28
    :try_start_0
    iput-object v0, v1, Lve1;->k:Ll8;

    .line 29
    .line 30
    iget-object v3, v1, Lve1;->l:Lwj;

    .line 31
    .line 32
    iget-object v1, v1, Lve1;->m:Lfe0;

    .line 33
    .line 34
    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    if-eqz v3, :cond_0

    .line 36
    .line 37
    if-eqz v1, :cond_0

    .line 38
    .line 39
    new-instance v2, Lre1;

    .line 40
    .line 41
    const/4 v4, 0x1

    .line 42
    invoke-direct {v2, v3, v0, v4}, Lre1;-><init>(Lwj;Ll8;I)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v1, v2}, Lfe0;->execute(Ljava/lang/Runnable;)V

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :catchall_0
    move-exception v0

    .line 50
    move-object p0, v0

    .line 51
    :try_start_1
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 52
    throw p0

    .line 53
    :cond_0
    :goto_0
    iget-object p0, p0, Lke1;->o:Ljava/util/ArrayList;

    .line 54
    .line 55
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    const/4 v2, 0x0

    .line 60
    :goto_1
    if-ge v2, v1, :cond_1

    .line 61
    .line 62
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    add-int/lit8 v2, v2, 0x1

    .line 67
    .line 68
    check-cast v3, Lpo;

    .line 69
    .line 70
    invoke-interface {v3, v0}, Lpo;->accept(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_1
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "SurfaceEdge{targets="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget v1, p0, Lke1;->f:I

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", format="

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget v1, p0, Lke1;->a:I

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, ", resolution="

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lke1;->g:Lh8;

    .line 29
    .line 30
    iget-object v1, v1, Lh8;->a:Landroid/util/Size;

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string v1, ", cropRect="

    .line 36
    .line 37
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    iget-object v1, p0, Lke1;->d:Landroid/graphics/Rect;

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string v1, ", rotationDegrees="

    .line 46
    .line 47
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    iget v1, p0, Lke1;->i:I

    .line 51
    .line 52
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 53
    .line 54
    .line 55
    const-string v1, ", mirroring="

    .line 56
    .line 57
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    iget-boolean v1, p0, Lke1;->e:Z

    .line 61
    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string v1, ", sensorToBufferTransform= "

    .line 66
    .line 67
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    iget-object v1, p0, Lke1;->b:Landroid/graphics/Matrix;

    .line 71
    .line 72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    const-string v2, ", rotationInTransform= "

    .line 76
    .line 77
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-static {v1}, Lih1;->b(Landroid/graphics/Matrix;)I

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    const-string v2, ", isMirrorInTransform= "

    .line 88
    .line 89
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-static {v1}, Lih1;->e(Landroid/graphics/Matrix;)Z

    .line 93
    .line 94
    .line 95
    move-result v1

    .line 96
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 97
    .line 98
    .line 99
    const-string v1, ", isClosed="

    .line 100
    .line 101
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    iget-boolean p0, p0, Lke1;->n:Z

    .line 105
    .line 106
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 107
    .line 108
    .line 109
    const/16 p0, 0x7d

    .line 110
    .line 111
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    return-object p0
.end method
