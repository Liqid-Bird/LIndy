.class public final Lqc1;
.super Laj1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public A:Lv51;

.field public B:Lv51;

.field public C:Lw51;

.field public final q:Lrc1;

.field public final r:Lfm1;

.field public final s:Lao;

.field public final t:Lao;

.field public u:Le31;

.field public v:Le8;

.field public w:Lke1;

.field public x:Lke1;

.field public y:Lke1;

.field public z:Lke1;


# direct methods
.method public constructor <init>(Lvf;Lvf;Lao;Lao;Ljava/util/HashSet;Lek1;)V
    .locals 1

    .line 1
    invoke-static {p5}, Lqc1;->J(Ljava/util/HashSet;)Lrc1;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-direct {p0, v0}, Laj1;-><init>(Lbk1;)V

    .line 6
    .line 7
    .line 8
    invoke-static {p5}, Lqc1;->J(Ljava/util/HashSet;)Lrc1;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iput-object v0, p0, Lqc1;->q:Lrc1;

    .line 13
    .line 14
    iput-object p3, p0, Lqc1;->s:Lao;

    .line 15
    .line 16
    iput-object p4, p0, Lqc1;->t:Lao;

    .line 17
    .line 18
    move-object p3, p2

    .line 19
    move-object p2, p1

    .line 20
    new-instance p1, Lfm1;

    .line 21
    .line 22
    move-object p4, p5

    .line 23
    move-object p5, p6

    .line 24
    new-instance p6, Lox0;

    .line 25
    .line 26
    invoke-direct {p6}, Ljava/lang/Object;-><init>()V

    .line 27
    .line 28
    .line 29
    invoke-direct/range {p1 .. p6}, Lfm1;-><init>(Lvf;Lvf;Ljava/util/HashSet;Lek1;Lox0;)V

    .line 30
    .line 31
    .line 32
    iput-object p1, p0, Lqc1;->r:Lfm1;

    .line 33
    .line 34
    invoke-virtual {p4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    check-cast p1, Laj1;

    .line 43
    .line 44
    iget-object p1, p1, Laj1;->g:Ljava/util/HashSet;

    .line 45
    .line 46
    if-eqz p1, :cond_0

    .line 47
    .line 48
    new-instance p2, Ljava/util/HashSet;

    .line 49
    .line 50
    invoke-direct {p2, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_0
    const/4 p2, 0x0

    .line 55
    :goto_0
    iput-object p2, p0, Laj1;->g:Ljava/util/HashSet;

    .line 56
    .line 57
    return-void
.end method

.method public static J(Ljava/util/HashSet;)Lrc1;
    .locals 5

    .line 1
    new-instance v0, Lmr1;

    .line 2
    .line 3
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {v0, v1}, Lmr1;-><init>(Lzr0;)V

    .line 8
    .line 9
    .line 10
    sget-object v0, Lsf0;->l:Lf7;

    .line 11
    .line 12
    const/16 v2, 0x22

    .line 13
    .line 14
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v1, v0, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    new-instance v0, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 31
    .line 32
    .line 33
    move-result v2

    .line 34
    if-eqz v2, :cond_1

    .line 35
    .line 36
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v2

    .line 40
    check-cast v2, Laj1;

    .line 41
    .line 42
    iget-object v3, v2, Laj1;->h:Lbk1;

    .line 43
    .line 44
    sget-object v4, Lbk1;->O:Lf7;

    .line 45
    .line 46
    invoke-interface {v3, v4}, Ld01;->b(Lf7;)Z

    .line 47
    .line 48
    .line 49
    move-result v3

    .line 50
    if-eqz v3, :cond_0

    .line 51
    .line 52
    iget-object v2, v2, Laj1;->h:Lbk1;

    .line 53
    .line 54
    invoke-interface {v2}, Lbk1;->k()Ldk1;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_0
    const-string v2, "StreamSharing"

    .line 63
    .line 64
    const-string v3, "A child does not have capture type."

    .line 65
    .line 66
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 67
    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_1
    sget-object p0, Lrc1;->W:Lf7;

    .line 71
    .line 72
    invoke-virtual {v1, p0, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    sget-object p0, Ltf0;->r:Lf7;

    .line 76
    .line 77
    const/4 v0, 0x2

    .line 78
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    invoke-virtual {v1, p0, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    sget-object p0, Lbk1;->T:Lf7;

    .line 86
    .line 87
    sget-object v0, Ltc1;->PREVIEW_VIDEO_STILL:Ltc1;

    .line 88
    .line 89
    invoke-virtual {v1, p0, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    new-instance p0, Lrc1;

    .line 93
    .line 94
    invoke-static {v1}, Lhu0;->a(Lio;)Lhu0;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    invoke-direct {p0, v0}, Lrc1;-><init>(Lhu0;)V

    .line 99
    .line 100
    .line 101
    return-object p0
.end method


# virtual methods
.method public final F()V
    .locals 4

    .line 1
    iget-object v0, p0, Lqc1;->C:Lw51;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    invoke-virtual {v0}, Lw51;->b()V

    .line 7
    .line 8
    .line 9
    iput-object v1, p0, Lqc1;->C:Lw51;

    .line 10
    .line 11
    :cond_0
    iget-object v0, p0, Lqc1;->w:Lke1;

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-virtual {v0}, Lke1;->b()V

    .line 16
    .line 17
    .line 18
    iput-object v1, p0, Lqc1;->w:Lke1;

    .line 19
    .line 20
    :cond_1
    iget-object v0, p0, Lqc1;->x:Lke1;

    .line 21
    .line 22
    if-eqz v0, :cond_2

    .line 23
    .line 24
    invoke-virtual {v0}, Lke1;->b()V

    .line 25
    .line 26
    .line 27
    iput-object v1, p0, Lqc1;->x:Lke1;

    .line 28
    .line 29
    :cond_2
    iget-object v0, p0, Lqc1;->y:Lke1;

    .line 30
    .line 31
    if-eqz v0, :cond_3

    .line 32
    .line 33
    invoke-virtual {v0}, Lke1;->b()V

    .line 34
    .line 35
    .line 36
    iput-object v1, p0, Lqc1;->y:Lke1;

    .line 37
    .line 38
    :cond_3
    iget-object v0, p0, Lqc1;->z:Lke1;

    .line 39
    .line 40
    if-eqz v0, :cond_4

    .line 41
    .line 42
    invoke-virtual {v0}, Lke1;->b()V

    .line 43
    .line 44
    .line 45
    iput-object v1, p0, Lqc1;->z:Lke1;

    .line 46
    .line 47
    :cond_4
    iget-object v0, p0, Lqc1;->u:Le31;

    .line 48
    .line 49
    if-eqz v0, :cond_5

    .line 50
    .line 51
    iget-object v2, v0, Le31;->W:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast v2, Ljv;

    .line 54
    .line 55
    invoke-virtual {v2}, Ljv;->f()V

    .line 56
    .line 57
    .line 58
    new-instance v2, Ls5;

    .line 59
    .line 60
    const/16 v3, 0x1b

    .line 61
    .line 62
    invoke-direct {v2, v3, v0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    invoke-static {v2}, Lnh2;->c(Ljava/lang/Runnable;)V

    .line 66
    .line 67
    .line 68
    iput-object v1, p0, Lqc1;->u:Le31;

    .line 69
    .line 70
    :cond_5
    iget-object v0, p0, Lqc1;->v:Le8;

    .line 71
    .line 72
    if-eqz v0, :cond_6

    .line 73
    .line 74
    iget-object v2, v0, Le8;->V:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v2, Lwx;

    .line 77
    .line 78
    invoke-virtual {v2}, Lwx;->d()V

    .line 79
    .line 80
    .line 81
    new-instance v2, Ls5;

    .line 82
    .line 83
    const/16 v3, 0xf

    .line 84
    .line 85
    invoke-direct {v2, v3, v0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    invoke-static {v2}, Lnh2;->c(Ljava/lang/Runnable;)V

    .line 89
    .line 90
    .line 91
    iput-object v1, p0, Lqc1;->v:Le8;

    .line 92
    .line 93
    :cond_6
    return-void
.end method

.method public final G(Ljava/lang/String;Ljava/lang/String;Lbk1;Lh8;Lh8;)Ljava/util/List;
    .locals 38

    move-object/from16 v0, p0

    move-object/from16 v4, p4

    move-object/from16 v3, p5

    .line 1
    iget-object v10, v4, Lh8;->c:Lay;

    invoke-static {}, Lnh2;->a()V

    .line 2
    const-string v12, "   outputConfig = "

    const-string v13, "SurfaceProcessorNode"

    iget-object v6, v0, Lqc1;->r:Lfm1;

    const/4 v15, 0x0

    if-nez v3, :cond_9

    const/4 v5, 0x0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 3
    invoke-virtual/range {v0 .. v5}, Lqc1;->H(Ljava/lang/String;Ljava/lang/String;Lbk1;Lh8;Lh8;)Lke1;

    move-result-object v4

    move-object v7, v0

    .line 4
    invoke-virtual {v7}, Laj1;->d()Lvf;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    new-instance v8, Le31;

    .line 6
    new-instance v1, Ljv;

    invoke-direct {v1, v10}, Ljv;-><init>(Lay;)V

    .line 7
    invoke-direct {v8, v0, v1}, Le31;-><init>(Lvf;Ljv;)V

    .line 8
    iput-object v8, v7, Lqc1;->u:Le31;

    .line 9
    iget-object v0, v7, Laj1;->k:Landroid/graphics/Rect;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v15

    .line 10
    :goto_0
    iget-object v1, v7, Laj1;->h:Lbk1;

    check-cast v1, Ltf0;

    invoke-interface {v1, v15}, Ltf0;->A(I)I

    move-result v5

    .line 11
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    new-instance v9, Ljava/util/HashMap;

    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 13
    iget-object v1, v6, Lfm1;->V:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Laj1;

    .line 14
    iget-object v2, v6, Lfm1;->f0:Lu11;

    iget-object v3, v6, Lfm1;->a0:Lvf;

    move-object/from16 v37, v6

    move v6, v0

    move-object/from16 v0, v37

    invoke-virtual/range {v0 .. v6}, Lfm1;->r(Laj1;Lu11;Lvf;Lke1;IZ)Ly7;

    move-result-object v2

    .line 15
    iget-object v3, v0, Lfm1;->a0:Lvf;

    .line 16
    iget-object v11, v1, Laj1;->h:Lbk1;

    .line 17
    check-cast v11, Ltf0;

    .line 18
    invoke-interface {v11, v15}, Ltf0;->A(I)I

    move-result v11

    .line 19
    invoke-interface {v3}, Lvf;->a()Ltf;

    move-result-object v3

    invoke-interface {v3, v11}, Ltf;->h(I)I

    move-result v3

    .line 20
    iget-object v11, v0, Lfm1;->X:Ljava/util/HashMap;

    invoke-virtual {v11, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lem1;

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    iget-object v11, v11, Lem1;->W:Lim1;

    .line 22
    iput v3, v11, Lim1;->X:I

    .line 23
    invoke-virtual {v9, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v37, v6

    move-object v6, v0

    move/from16 v0, v37

    goto :goto_1

    :cond_1
    move-object/from16 v37, v6

    move v6, v0

    move-object/from16 v0, v37

    .line 24
    new-instance v1, Ljava/util/ArrayList;

    .line 25
    invoke-virtual {v9}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    if-eqz v4, :cond_8

    .line 26
    iget-object v2, v8, Le31;->W:Ljava/lang/Object;

    check-cast v2, Ljv;

    invoke-static {}, Lnh2;->a()V

    .line 27
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "[StreamSharing] SurfaceProcessorNode Transform (Processor="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "\n   inputEdge = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 29
    invoke-static {v13, v3}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 30
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v5, v15

    :goto_2
    if-ge v5, v3, :cond_2

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v5, v5, 0x1

    check-cast v10, Ly7;

    .line 31
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v13, v10}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 32
    :cond_2
    new-instance v3, Lyx;

    .line 33
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 34
    iput-object v3, v8, Le31;->X:Ljava/lang/Object;

    .line 35
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    move v5, v15

    :goto_3
    if-ge v5, v3, :cond_4

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v5, v5, 0x1

    check-cast v10, Ly7;

    .line 36
    iget-object v11, v8, Le31;->X:Ljava/lang/Object;

    check-cast v11, Lyx;

    .line 37
    iget-object v12, v10, Ly7;->d:Landroid/graphics/Rect;

    .line 38
    iget v13, v10, Ly7;->f:I

    .line 39
    iget-boolean v14, v10, Ly7;->g:Z

    .line 40
    new-instance v15, Landroid/graphics/Matrix;

    move-object/from16 p1, v1

    .line 41
    iget-object v1, v4, Lke1;->b:Landroid/graphics/Matrix;

    .line 42
    invoke-direct {v15, v1}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 43
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v12}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move/from16 p2, v3

    .line 44
    iget-object v3, v10, Ly7;->e:Landroid/util/Size;

    move/from16 p3, v5

    .line 45
    invoke-static {v3}, Lih1;->h(Landroid/util/Size;)Landroid/graphics/RectF;

    move-result-object v5

    .line 46
    invoke-static {v1, v5, v13, v14}, Lih1;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;IZ)Landroid/graphics/Matrix;

    move-result-object v1

    .line 47
    invoke-virtual {v15, v1}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 48
    invoke-static {v12}, Lih1;->f(Landroid/graphics/Rect;)Landroid/util/Size;

    move-result-object v1

    invoke-static {v13, v1}, Lih1;->g(ILandroid/util/Size;)Landroid/util/Size;

    move-result-object v1

    .line 49
    invoke-static {v1, v3}, Lih1;->d(Landroid/util/Size;Landroid/util/Size;)Z

    move-result v1

    invoke-static {v1}, Lng2;->b(Z)V

    .line 50
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    move-result v5

    invoke-virtual {v3}, Landroid/util/Size;->getHeight()I

    move-result v12

    move-object/from16 p4, v9

    const/4 v9, 0x0

    invoke-direct {v1, v9, v9, v5, v12}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 51
    iget-object v5, v4, Lke1;->g:Lh8;

    .line 52
    invoke-virtual {v5}, Lh8;->b()Ldh1;

    move-result-object v5

    .line 53
    iput-object v3, v5, Ldh1;->b:Ljava/lang/Object;

    .line 54
    invoke-virtual {v5}, Ldh1;->a()Lh8;

    move-result-object v19

    .line 55
    new-instance v16, Lke1;

    .line 56
    iget v3, v10, Ly7;->b:I

    .line 57
    iget v5, v10, Ly7;->c:I

    .line 58
    iget v9, v4, Lke1;->i:I

    sub-int v23, v9, v13

    .line 59
    iget-boolean v9, v4, Lke1;->e:Z

    if-eq v9, v14, :cond_3

    const/16 v25, 0x1

    goto :goto_4

    :cond_3
    const/16 v25, 0x0

    :goto_4
    const/16 v21, 0x0

    const/16 v24, -0x1

    move-object/from16 v22, v1

    move/from16 v17, v3

    move/from16 v18, v5

    move-object/from16 v20, v15

    .line 60
    invoke-direct/range {v16 .. v25}, Lke1;-><init>(IILh8;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V

    move-object/from16 v1, v16

    .line 61
    invoke-virtual {v11, v10, v1}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v1, p1

    move/from16 v3, p2

    move/from16 v5, p3

    move-object/from16 v9, p4

    const/4 v15, 0x0

    goto/16 :goto_3

    :cond_4
    move-object/from16 p4, v9

    const/4 v1, 0x1

    .line 62
    invoke-virtual {v4, v1}, Lke1;->c(Z)Lve1;

    move-result-object v3

    .line 63
    iget-object v1, v2, Ljv;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 64
    invoke-virtual {v3}, Lve1;->b()V

    goto :goto_5

    .line 65
    :cond_5
    new-instance v1, Lc3;

    const/16 v5, 0x1b

    invoke-direct {v1, v5, v2, v3}, Lc3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 66
    new-instance v5, Lhv;

    const/4 v9, 0x0

    invoke-direct {v5, v3, v9}, Lhv;-><init>(Lve1;I)V

    .line 67
    invoke-virtual {v2, v1, v5}, Ljv;->b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 68
    :goto_5
    iget-object v1, v8, Le31;->X:Ljava/lang/Object;

    check-cast v1, Lyx;

    .line 69
    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 70
    invoke-virtual {v8, v4, v2}, Le31;->b(Lke1;Ljava/util/Map$Entry;)V

    .line 71
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lke1;

    new-instance v5, Lf;

    const/16 v9, 0xc

    invoke-direct {v5, v8, v4, v2, v9}, Lf;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    invoke-static {}, Lnh2;->a()V

    .line 73
    invoke-virtual {v3}, Lke1;->a()V

    .line 74
    iget-object v2, v3, Lke1;->m:Ljava/util/HashSet;

    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 75
    :cond_6
    iget-object v1, v8, Le31;->X:Ljava/lang/Object;

    check-cast v1, Lyx;

    .line 76
    new-instance v2, Lp60;

    const/4 v3, 0x2

    invoke-direct {v2, v3, v1}, Lp60;-><init>(ILjava/lang/Object;)V

    .line 77
    iget-object v1, v4, Lke1;->o:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 78
    iget-object v1, v8, Le31;->X:Ljava/lang/Object;

    check-cast v1, Lyx;

    .line 79
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 80
    invoke-virtual/range {p4 .. p4}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 81
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Laj1;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/util/AbstractMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lke1;

    invoke-virtual {v2, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 82
    :cond_7
    invoke-virtual {v0, v4, v6}, Lfm1;->u(Lke1;Z)Ljava/util/HashMap;

    move-result-object v1

    .line 83
    invoke-virtual {v0, v2, v1}, Lfm1;->w(Ljava/util/HashMap;Ljava/util/HashMap;)V

    .line 84
    iget-object v0, v7, Lqc1;->A:Lv51;

    invoke-virtual {v0}, Lv51;->c()Lb61;

    move-result-object v0

    .line 85
    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    .line 86
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/16 v26, 0x0

    aget-object v0, v0, v26

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 87
    :cond_8
    const-string v0, "Null surfaceEdge"

    invoke-static {v0}, Lox0;->e(Ljava/lang/String;)V

    const/4 v0, 0x0

    return-object v0

    :cond_9
    move-object v7, v0

    move-object v0, v6

    .line 88
    invoke-virtual/range {p0 .. p5}, Lqc1;->H(Ljava/lang/String;Ljava/lang/String;Lbk1;Lh8;Lh8;)Lke1;

    move-result-object v11

    move-object v1, v0

    .line 89
    new-instance v0, Lke1;

    .line 90
    iget-object v4, v7, Laj1;->l:Landroid/graphics/Matrix;

    .line 91
    invoke-virtual {v7}, Laj1;->j()Lvf;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v2}, Lvf;->i()Z

    move-result v5

    .line 92
    iget-object v2, v3, Lh8;->a:Landroid/util/Size;

    .line 93
    iget-object v6, v7, Laj1;->k:Landroid/graphics/Rect;

    if-eqz v6, :cond_a

    const/4 v9, 0x0

    goto :goto_8

    .line 94
    :cond_a
    new-instance v6, Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/util/Size;->getWidth()I

    move-result v8

    invoke-virtual {v2}, Landroid/util/Size;->getHeight()I

    move-result v2

    const/4 v9, 0x0

    invoke-direct {v6, v9, v9, v8, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 95
    :goto_8
    invoke-virtual {v7}, Laj1;->j()Lvf;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    invoke-virtual {v7, v2, v9}, Laj1;->i(Lvf;Z)I

    move-result v2

    .line 97
    invoke-virtual {v7}, Laj1;->j()Lvf;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v7, v8}, Laj1;->n(Lvf;)Z

    move-result v9

    move-object v8, v1

    const/4 v1, 0x3

    move v7, v2

    const/16 v2, 0x22

    move-object v14, v8

    const/4 v8, -0x1

    move-object v15, v14

    move-object/from16 v14, p0

    invoke-direct/range {v0 .. v9}, Lke1;-><init>(IILh8;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V

    iput-object v0, v14, Lqc1;->x:Lke1;

    .line 98
    invoke-virtual {v14}, Laj1;->j()Lvf;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 99
    iput-object v0, v14, Lqc1;->z:Lke1;

    .line 100
    iget-object v0, v14, Lqc1;->x:Lke1;

    move-object/from16 v4, p3

    invoke-virtual {v14, v0, v4, v3}, Lqc1;->I(Lke1;Lbk1;Lh8;)Lv51;

    move-result-object v7

    iput-object v7, v14, Lqc1;->B:Lv51;

    .line 101
    iget-object v0, v14, Lqc1;->C:Lw51;

    if-eqz v0, :cond_b

    .line 102
    invoke-virtual {v0}, Lw51;->b()V

    .line 103
    :cond_b
    new-instance v8, Lw51;

    new-instance v0, Lpc1;

    move-object/from16 v2, p1

    move-object/from16 v5, p4

    move-object v6, v3

    move-object v1, v14

    move-object/from16 v3, p2

    invoke-direct/range {v0 .. v6}, Lpc1;-><init>(Lqc1;Ljava/lang/String;Ljava/lang/String;Lbk1;Lh8;Lh8;)V

    invoke-direct {v8, v0}, Lw51;-><init>(Lx51;)V

    iput-object v8, v14, Lqc1;->C:Lw51;

    .line 104
    iput-object v8, v7, Lu51;->f:Lw51;

    .line 105
    iget-object v7, v14, Lqc1;->z:Lke1;

    .line 106
    invoke-virtual {v14}, Laj1;->d()Lvf;

    move-result-object v0

    .line 107
    invoke-virtual {v14}, Laj1;->j()Lvf;

    move-result-object v1

    .line 108
    new-instance v2, Le8;

    .line 109
    new-instance v3, Lwx;

    iget-object v4, v14, Lqc1;->s:Lao;

    iget-object v5, v14, Lqc1;->t:Lao;

    invoke-direct {v3, v10, v4, v5}, Lwx;-><init>(Lay;Lao;Lao;)V

    .line 110
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 111
    iput-object v0, v2, Le8;->W:Ljava/lang/Object;

    .line 112
    iput-object v1, v2, Le8;->X:Ljava/lang/Object;

    .line 113
    iput-object v3, v2, Le8;->V:Ljava/lang/Object;

    .line 114
    iput-object v2, v14, Lqc1;->v:Le8;

    .line 115
    iget-object v0, v14, Laj1;->k:Landroid/graphics/Rect;

    if-eqz v0, :cond_c

    const/4 v6, 0x1

    goto :goto_9

    :cond_c
    const/4 v6, 0x0

    .line 116
    :goto_9
    iget-object v0, v14, Laj1;->h:Lbk1;

    check-cast v0, Ltf0;

    const/4 v9, 0x0

    invoke-interface {v0, v9}, Ltf0;->A(I)I

    move-result v5

    .line 117
    invoke-virtual {v15}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 119
    iget-object v0, v15, Lfm1;->V:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_a
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Laj1;

    .line 120
    iget-object v2, v15, Lfm1;->f0:Lu11;

    iget-object v3, v15, Lfm1;->a0:Lvf;

    move-object v4, v11

    move-object v0, v15

    invoke-virtual/range {v0 .. v6}, Lfm1;->r(Laj1;Lu11;Lvf;Lke1;IZ)Ly7;

    move-result-object v10

    .line 121
    iget-object v2, v0, Lfm1;->g0:Lu11;

    .line 122
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v0, Lfm1;->b0:Lvf;

    .line 123
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v4, v7

    .line 124
    invoke-virtual/range {v0 .. v6}, Lfm1;->r(Laj1;Lu11;Lvf;Lke1;IZ)Ly7;

    move-result-object v2

    .line 125
    iget-object v3, v0, Lfm1;->a0:Lvf;

    .line 126
    iget-object v7, v1, Laj1;->h:Lbk1;

    .line 127
    check-cast v7, Ltf0;

    const/4 v15, 0x0

    .line 128
    invoke-interface {v7, v15}, Ltf0;->A(I)I

    move-result v7

    .line 129
    invoke-interface {v3}, Lvf;->a()Ltf;

    move-result-object v3

    invoke-interface {v3, v7}, Ltf;->h(I)I

    move-result v3

    .line 130
    iget-object v7, v0, Lfm1;->X:Ljava/util/HashMap;

    invoke-virtual {v7, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lem1;

    invoke-static {v7}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 131
    iget-object v7, v7, Lem1;->W:Lim1;

    .line 132
    iput v3, v7, Lim1;->X:I

    .line 133
    new-instance v3, Li7;

    invoke-direct {v3, v10, v2}, Li7;-><init>(Ly7;Ly7;)V

    .line 134
    invoke-virtual {v8, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v15, v0

    move-object v7, v4

    goto :goto_a

    :cond_d
    move-object v4, v7

    move-object v0, v15

    .line 135
    iget-object v1, v14, Lqc1;->v:Le8;

    new-instance v2, Ljava/util/ArrayList;

    .line 136
    invoke-virtual {v8}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 137
    new-instance v3, Lj7;

    invoke-direct {v3, v11, v4, v2}, Lj7;-><init>(Lke1;Lke1;Ljava/util/ArrayList;)V

    .line 138
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 139
    invoke-static {}, Lnh2;->a()V

    .line 140
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "[StreamSharing] DualSurfaceProcessorNode Transform Processor = "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Le8;->V:Ljava/lang/Object;

    check-cast v7, Lwx;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "\n   primary input = "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 141
    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v9, "\n   secondary input = "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 142
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 143
    const-string v5, "DualSurfaceProcessorNode"

    invoke-static {v5, v4}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 144
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_b
    if-ge v5, v4, :cond_e

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v5, v5, 0x1

    check-cast v9, Li7;

    .line 145
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v13, v9}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_b

    .line 146
    :cond_e
    iput-object v3, v1, Le8;->Z:Ljava/lang/Object;

    .line 147
    new-instance v2, Lyx;

    .line 148
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 149
    iput-object v2, v1, Le8;->Y:Ljava/lang/Object;

    .line 150
    iget-object v2, v1, Le8;->Z:Ljava/lang/Object;

    check-cast v2, Lj7;

    .line 151
    iget-object v3, v2, Lj7;->a:Lke1;

    .line 152
    iget-object v4, v2, Lj7;->b:Lke1;

    .line 153
    iget-object v2, v2, Lj7;->c:Ljava/util/ArrayList;

    .line 154
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v9, 0x0

    :goto_c
    if-ge v9, v5, :cond_10

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Li7;

    .line 155
    iget-object v12, v1, Le8;->Y:Ljava/lang/Object;

    check-cast v12, Lyx;

    .line 156
    iget-object v13, v10, Li7;->a:Ly7;

    .line 157
    iget-object v15, v13, Ly7;->d:Landroid/graphics/Rect;

    move-object/from16 v16, v2

    .line 158
    iget v2, v13, Ly7;->f:I

    move/from16 p1, v5

    .line 159
    iget-boolean v5, v13, Ly7;->g:Z

    move-object/from16 p2, v8

    .line 160
    new-instance v8, Landroid/graphics/Matrix;

    move/from16 p3, v9

    .line 161
    iget-object v9, v3, Lke1;->b:Landroid/graphics/Matrix;

    .line 162
    invoke-direct {v8, v9}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    .line 163
    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9, v15}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    move-object/from16 v17, v15

    .line 164
    iget-object v15, v13, Ly7;->e:Landroid/util/Size;

    .line 165
    invoke-static {v15}, Lih1;->h(Landroid/util/Size;)Landroid/graphics/RectF;

    move-result-object v14

    .line 166
    invoke-static {v9, v14, v2, v5}, Lih1;->a(Landroid/graphics/RectF;Landroid/graphics/RectF;IZ)Landroid/graphics/Matrix;

    move-result-object v9

    .line 167
    invoke-virtual {v8, v9}, Landroid/graphics/Matrix;->postConcat(Landroid/graphics/Matrix;)Z

    .line 168
    invoke-static/range {v17 .. v17}, Lih1;->f(Landroid/graphics/Rect;)Landroid/util/Size;

    move-result-object v9

    invoke-static {v2, v9}, Lih1;->g(ILandroid/util/Size;)Landroid/util/Size;

    move-result-object v9

    .line 169
    invoke-static {v9, v15}, Lih1;->d(Landroid/util/Size;Landroid/util/Size;)Z

    move-result v9

    invoke-static {v9}, Lng2;->b(Z)V

    .line 170
    new-instance v9, Landroid/graphics/Rect;

    invoke-virtual {v15}, Landroid/util/Size;->getWidth()I

    move-result v14

    move/from16 v17, v2

    invoke-virtual {v15}, Landroid/util/Size;->getHeight()I

    move-result v2

    move-object/from16 v31, v8

    const/4 v8, 0x0

    invoke-direct {v9, v8, v8, v14, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 171
    iget-object v2, v3, Lke1;->g:Lh8;

    .line 172
    invoke-virtual {v2}, Lh8;->b()Ldh1;

    move-result-object v2

    .line 173
    iput-object v15, v2, Ldh1;->b:Ljava/lang/Object;

    .line 174
    invoke-virtual {v2}, Ldh1;->a()Lh8;

    move-result-object v30

    .line 175
    new-instance v27, Lke1;

    .line 176
    iget v2, v13, Ly7;->b:I

    .line 177
    iget v8, v13, Ly7;->c:I

    .line 178
    iget v13, v3, Lke1;->i:I

    sub-int v34, v13, v17

    .line 179
    iget-boolean v13, v3, Lke1;->e:Z

    if-eq v13, v5, :cond_f

    const/16 v36, 0x1

    goto :goto_d

    :cond_f
    const/16 v36, 0x0

    :goto_d
    const/16 v32, 0x0

    const/16 v35, -0x1

    move/from16 v28, v2

    move/from16 v29, v8

    move-object/from16 v33, v9

    .line 180
    invoke-direct/range {v27 .. v36}, Lke1;-><init>(IILh8;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V

    move-object/from16 v2, v27

    .line 181
    invoke-virtual {v12, v10, v2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object/from16 v14, p0

    move/from16 v5, p1

    move-object/from16 v8, p2

    move/from16 v9, p3

    move-object/from16 v2, v16

    goto/16 :goto_c

    :cond_10
    move-object/from16 p2, v8

    const/4 v2, 0x1

    .line 182
    invoke-virtual {v3, v2}, Lke1;->c(Z)Lve1;

    move-result-object v2

    .line 183
    invoke-virtual {v7, v2}, Lwx;->c(Lve1;)V

    const/4 v9, 0x0

    .line 184
    invoke-virtual {v4, v9}, Lke1;->c(Z)Lve1;

    move-result-object v2

    .line 185
    invoke-virtual {v7, v2}, Lwx;->c(Lve1;)V

    .line 186
    iget-object v2, v1, Le8;->W:Ljava/lang/Object;

    move-object/from16 v17, v2

    check-cast v17, Lvf;

    iget-object v2, v1, Le8;->X:Ljava/lang/Object;

    move-object/from16 v18, v2

    check-cast v18, Lvf;

    iget-object v2, v1, Le8;->Y:Ljava/lang/Object;

    check-cast v2, Lyx;

    .line 187
    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object/from16 v21, v5

    check-cast v21, Ljava/util/Map$Entry;

    move-object/from16 v16, v1

    move-object/from16 v19, v3

    move-object/from16 v20, v4

    .line 188
    invoke-virtual/range {v16 .. v21}, Le8;->d(Lvf;Lvf;Lke1;Lke1;Ljava/util/Map$Entry;)V

    .line 189
    invoke-interface/range {v21 .. v21}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lke1;

    move-object/from16 v22, v21

    move-object/from16 v21, v20

    move-object/from16 v20, v19

    move-object/from16 v19, v18

    move-object/from16 v18, v17

    move-object/from16 v17, v16

    new-instance v16, Lxx;

    invoke-direct/range {v16 .. v22}, Lxx;-><init>(Le8;Lvf;Lvf;Lke1;Lke1;Ljava/util/Map$Entry;)V

    move-object/from16 v4, v16

    move-object/from16 v3, v17

    move-object/from16 v17, v18

    move-object/from16 v18, v19

    move-object/from16 v19, v20

    move-object/from16 v20, v21

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 190
    invoke-static {}, Lnh2;->a()V

    .line 191
    invoke-virtual {v1}, Lke1;->a()V

    .line 192
    iget-object v1, v1, Lke1;->m:Ljava/util/HashSet;

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-object v1, v3

    move-object/from16 v3, v19

    move-object/from16 v4, v20

    goto :goto_e

    :cond_11
    move-object v3, v1

    .line 193
    iget-object v1, v3, Le8;->Y:Ljava/lang/Object;

    check-cast v1, Lyx;

    .line 194
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 195
    invoke-virtual/range {p2 .. p2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 196
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Laj1;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/AbstractMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lke1;

    invoke-virtual {v2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    .line 197
    :cond_12
    invoke-virtual {v0, v11, v6}, Lfm1;->u(Lke1;Z)Ljava/util/HashMap;

    move-result-object v1

    .line 198
    invoke-virtual {v0, v2, v1}, Lfm1;->w(Ljava/util/HashMap;Ljava/util/HashMap;)V

    move-object/from16 v14, p0

    .line 199
    iget-object v0, v14, Lqc1;->A:Lv51;

    invoke-virtual {v0}, Lv51;->c()Lb61;

    move-result-object v0

    iget-object v1, v14, Lqc1;->B:Lv51;

    .line 200
    invoke-virtual {v1}, Lv51;->c()Lb61;

    move-result-object v1

    .line 201
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    .line 202
    new-instance v1, Ljava/util/ArrayList;

    const/4 v3, 0x2

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v15, v9

    :goto_10
    if-ge v15, v3, :cond_13

    aget-object v2, v0, v15

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v15, v15, 0x1

    goto :goto_10

    :cond_13
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public final H(Ljava/lang/String;Ljava/lang/String;Lbk1;Lh8;Lh8;)Lke1;
    .locals 10

    .line 1
    new-instance v0, Lke1;

    .line 2
    .line 3
    iget-object v4, p0, Laj1;->l:Landroid/graphics/Matrix;

    .line 4
    .line 5
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    invoke-interface {v1}, Lvf;->i()Z

    .line 13
    .line 14
    .line 15
    move-result v5

    .line 16
    iget-object v1, p4, Lh8;->a:Landroid/util/Size;

    .line 17
    .line 18
    iget-object v2, p0, Laj1;->k:Landroid/graphics/Rect;

    .line 19
    .line 20
    const/4 v6, 0x0

    .line 21
    if-eqz v2, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, Landroid/graphics/Rect;

    .line 25
    .line 26
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    .line 27
    .line 28
    .line 29
    move-result v7

    .line 30
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    invoke-direct {v2, v6, v6, v7, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 35
    .line 36
    .line 37
    :goto_0
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0, v1, v6}, Laj1;->i(Lvf;Z)I

    .line 45
    .line 46
    .line 47
    move-result v7

    .line 48
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 49
    .line 50
    .line 51
    move-result-object v1

    .line 52
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    invoke-virtual {p0, v1}, Laj1;->n(Lvf;)Z

    .line 56
    .line 57
    .line 58
    move-result v9

    .line 59
    const/4 v1, 0x3

    .line 60
    move-object v6, v2

    .line 61
    const/16 v2, 0x22

    .line 62
    .line 63
    const/4 v8, -0x1

    .line 64
    move-object v3, p4

    .line 65
    invoke-direct/range {v0 .. v9}, Lke1;-><init>(IILh8;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V

    .line 66
    .line 67
    .line 68
    iput-object v0, p0, Lqc1;->w:Lke1;

    .line 69
    .line 70
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 71
    .line 72
    .line 73
    move-result-object v1

    .line 74
    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    iput-object v0, p0, Lqc1;->y:Lke1;

    .line 78
    .line 79
    iget-object v0, p0, Lqc1;->w:Lke1;

    .line 80
    .line 81
    invoke-virtual {p0, v0, p3, p4}, Lqc1;->I(Lke1;Lbk1;Lh8;)Lv51;

    .line 82
    .line 83
    .line 84
    move-result-object v7

    .line 85
    iput-object v7, p0, Lqc1;->A:Lv51;

    .line 86
    .line 87
    iget-object v0, p0, Lqc1;->C:Lw51;

    .line 88
    .line 89
    if-eqz v0, :cond_1

    .line 90
    .line 91
    invoke-virtual {v0}, Lw51;->b()V

    .line 92
    .line 93
    .line 94
    :cond_1
    new-instance v8, Lw51;

    .line 95
    .line 96
    new-instance v0, Lpc1;

    .line 97
    .line 98
    move-object v1, p0

    .line 99
    move-object v2, p1

    .line 100
    move-object v3, p2

    .line 101
    move-object v4, p3

    .line 102
    move-object v5, p4

    .line 103
    move-object v6, p5

    .line 104
    invoke-direct/range {v0 .. v6}, Lpc1;-><init>(Lqc1;Ljava/lang/String;Ljava/lang/String;Lbk1;Lh8;Lh8;)V

    .line 105
    .line 106
    .line 107
    invoke-direct {v8, v0}, Lw51;-><init>(Lx51;)V

    .line 108
    .line 109
    .line 110
    iput-object v8, p0, Lqc1;->C:Lw51;

    .line 111
    .line 112
    iput-object v8, v7, Lu51;->f:Lw51;

    .line 113
    .line 114
    iget-object p0, p0, Lqc1;->y:Lke1;

    .line 115
    .line 116
    return-object p0
.end method

.method public final I(Lke1;Lbk1;Lh8;)Lv51;
    .locals 11

    .line 1
    iget-object v0, p3, Lh8;->a:Landroid/util/Size;

    .line 2
    .line 3
    invoke-static {p2, v0}, Lv51;->d(Lbk1;Landroid/util/Size;)Lv51;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    iget-object v0, p2, Lu51;->b:Ljj;

    .line 8
    .line 9
    iget-object v1, p0, Lqc1;->r:Lfm1;

    .line 10
    .line 11
    iget-object v2, v1, Lfm1;->V:Ljava/util/HashSet;

    .line 12
    .line 13
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    const/4 v3, -0x1

    .line 18
    move v4, v3

    .line 19
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result v5

    .line 23
    if-eqz v5, :cond_1

    .line 24
    .line 25
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v5

    .line 29
    check-cast v5, Laj1;

    .line 30
    .line 31
    iget-object v5, v5, Laj1;->h:Lbk1;

    .line 32
    .line 33
    sget-object v6, Lbk1;->D:Lf7;

    .line 34
    .line 35
    invoke-interface {v5, v6}, Ld01;->f(Lf7;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v5

    .line 39
    check-cast v5, Lb61;

    .line 40
    .line 41
    iget-object v5, v5, Lb61;->g:Lkj;

    .line 42
    .line 43
    iget v5, v5, Lkj;->c:I

    .line 44
    .line 45
    sget-object v6, Lb61;->j:Ljava/util/List;

    .line 46
    .line 47
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    invoke-interface {v6, v7}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 52
    .line 53
    .line 54
    move-result v7

    .line 55
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object v8

    .line 59
    invoke-interface {v6, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 60
    .line 61
    .line 62
    move-result v6

    .line 63
    if-lt v7, v6, :cond_0

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_0
    move v4, v5

    .line 67
    goto :goto_0

    .line 68
    :cond_1
    if-eq v4, v3, :cond_2

    .line 69
    .line 70
    iput v4, v0, Ljj;->X:I

    .line 71
    .line 72
    :cond_2
    iget-object v2, p3, Lh8;->a:Landroid/util/Size;

    .line 73
    .line 74
    iget-object v4, v1, Lfm1;->V:Ljava/util/HashSet;

    .line 75
    .line 76
    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 77
    .line 78
    .line 79
    move-result-object v4

    .line 80
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 81
    .line 82
    .line 83
    move-result v5

    .line 84
    if-eqz v5, :cond_9

    .line 85
    .line 86
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object v5

    .line 90
    check-cast v5, Laj1;

    .line 91
    .line 92
    iget-object v5, v5, Laj1;->h:Lbk1;

    .line 93
    .line 94
    invoke-static {v5, v2}, Lv51;->d(Lbk1;Landroid/util/Size;)Lv51;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    invoke-virtual {v5}, Lv51;->c()Lb61;

    .line 99
    .line 100
    .line 101
    move-result-object v5

    .line 102
    iget-object v6, v5, Lb61;->g:Lkj;

    .line 103
    .line 104
    iget-object v7, v6, Lkj;->d:Ljava/util/List;

    .line 105
    .line 106
    invoke-virtual {v0, v7}, Ljj;->c(Ljava/util/Collection;)V

    .line 107
    .line 108
    .line 109
    iget-object v7, v5, Lb61;->e:Ljava/util/List;

    .line 110
    .line 111
    iget-object v8, p2, Lu51;->e:Ljava/util/ArrayList;

    .line 112
    .line 113
    invoke-interface {v7}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 114
    .line 115
    .line 116
    move-result-object v7

    .line 117
    :cond_3
    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 118
    .line 119
    .line 120
    move-result v9

    .line 121
    if-eqz v9, :cond_4

    .line 122
    .line 123
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object v9

    .line 127
    check-cast v9, Lqd;

    .line 128
    .line 129
    invoke-virtual {v0, v9}, Ljj;->d(Lqd;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result v10

    .line 136
    if-nez v10, :cond_3

    .line 137
    .line 138
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    goto :goto_2

    .line 142
    :cond_4
    iget-object v7, v5, Lb61;->d:Ljava/util/List;

    .line 143
    .line 144
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 145
    .line 146
    .line 147
    move-result-object v7

    .line 148
    :goto_3
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 149
    .line 150
    .line 151
    move-result v8

    .line 152
    if-eqz v8, :cond_6

    .line 153
    .line 154
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v8

    .line 158
    check-cast v8, Landroid/hardware/camera2/CameraCaptureSession$StateCallback;

    .line 159
    .line 160
    iget-object v9, p2, Lu51;->d:Ljava/util/ArrayList;

    .line 161
    .line 162
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 163
    .line 164
    .line 165
    move-result v10

    .line 166
    if-eqz v10, :cond_5

    .line 167
    .line 168
    goto :goto_3

    .line 169
    :cond_5
    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 170
    .line 171
    .line 172
    goto :goto_3

    .line 173
    :cond_6
    iget-object v5, v5, Lb61;->c:Ljava/util/List;

    .line 174
    .line 175
    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 176
    .line 177
    .line 178
    move-result-object v5

    .line 179
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 180
    .line 181
    .line 182
    move-result v7

    .line 183
    if-eqz v7, :cond_8

    .line 184
    .line 185
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 186
    .line 187
    .line 188
    move-result-object v7

    .line 189
    check-cast v7, Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 190
    .line 191
    iget-object v8, p2, Lu51;->c:Ljava/util/ArrayList;

    .line 192
    .line 193
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 194
    .line 195
    .line 196
    move-result v9

    .line 197
    if-eqz v9, :cond_7

    .line 198
    .line 199
    goto :goto_4

    .line 200
    :cond_7
    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    goto :goto_4

    .line 204
    :cond_8
    iget-object v5, v6, Lkj;->b:Lhu0;

    .line 205
    .line 206
    invoke-virtual {v0, v5}, Ljj;->e(Lio;)V

    .line 207
    .line 208
    .line 209
    goto/16 :goto_1

    .line 210
    .line 211
    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 212
    .line 213
    .line 214
    invoke-static {}, Lnh2;->a()V

    .line 215
    .line 216
    .line 217
    invoke-virtual {p1}, Lke1;->a()V

    .line 218
    .line 219
    .line 220
    iget-boolean v2, p1, Lke1;->j:Z

    .line 221
    .line 222
    const/4 v4, 0x1

    .line 223
    xor-int/2addr v2, v4

    .line 224
    const-string v5, "Consumer can only be linked once."

    .line 225
    .line 226
    invoke-static {v5, v2}, Lng2;->f(Ljava/lang/String;Z)V

    .line 227
    .line 228
    .line 229
    iput-boolean v4, p1, Lke1;->j:Z

    .line 230
    .line 231
    iget-object p1, p1, Lke1;->l:Lje1;

    .line 232
    .line 233
    iget-object v2, p3, Lh8;->c:Lay;

    .line 234
    .line 235
    invoke-virtual {p2, p1, v2, v3}, Lv51;->b(Lnv;Lay;I)V

    .line 236
    .line 237
    .line 238
    iget-object p1, v1, Lfm1;->c0:Lrd;

    .line 239
    .line 240
    invoke-virtual {v0, p1}, Ljj;->d(Lqd;)V

    .line 241
    .line 242
    .line 243
    iget-object p1, p3, Lh8;->f:Lio;

    .line 244
    .line 245
    if-eqz p1, :cond_a

    .line 246
    .line 247
    invoke-virtual {v0, p1}, Ljj;->e(Lio;)V

    .line 248
    .line 249
    .line 250
    :cond_a
    iget p1, p3, Lh8;->d:I

    .line 251
    .line 252
    iput p1, p2, Lu51;->h:I

    .line 253
    .line 254
    invoke-virtual {p0, p2, p3}, Laj1;->a(Lv51;Lh8;)V

    .line 255
    .line 256
    .line 257
    return-object p2
.end method

.method public final g(ZLek1;)Lbk1;
    .locals 3

    .line 1
    iget-object v0, p0, Lqc1;->q:Lrc1;

    .line 2
    .line 3
    invoke-interface {v0}, Lbk1;->k()Ldk1;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    const/4 v2, 0x1

    .line 8
    invoke-interface {p2, v1, v2}, Lek1;->a(Ldk1;I)Lio;

    .line 9
    .line 10
    .line 11
    move-result-object p2

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    iget-object p1, v0, Lrc1;->V:Lhu0;

    .line 15
    .line 16
    invoke-static {p2, p1}, Lio;->C(Lio;Lio;)Lhu0;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    :cond_0
    if-nez p2, :cond_1

    .line 21
    .line 22
    const/4 p0, 0x0

    .line 23
    return-object p0

    .line 24
    :cond_1
    invoke-virtual {p0, p2}, Lqc1;->l(Lio;)Lak1;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    check-cast p0, Lmr1;

    .line 29
    .line 30
    invoke-virtual {p0}, Lmr1;->B()Lbk1;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method

.method public final k()Ljava/util/Set;
    .locals 1

    .line 1
    new-instance p0, Ljava/util/HashSet;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x3

    .line 7
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {p0, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    return-object p0
.end method

.method public final l(Lio;)Lak1;
    .locals 0

    .line 1
    new-instance p0, Lmr1;

    .line 2
    .line 3
    invoke-static {p1}, Lzr0;->q(Lio;)Lzr0;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-direct {p0, p1}, Lmr1;-><init>(Lzr0;)V

    .line 8
    .line 9
    .line 10
    return-object p0
.end method

.method public final s()V
    .locals 5

    .line 1
    iget-object p0, p0, Lqc1;->r:Lfm1;

    .line 2
    .line 3
    iget-object v0, p0, Lfm1;->V:Ljava/util/HashSet;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    check-cast v1, Laj1;

    .line 20
    .line 21
    iget-object v2, p0, Lfm1;->X:Ljava/util/HashMap;

    .line 22
    .line 23
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    check-cast v2, Lem1;

    .line 28
    .line 29
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    const/4 v3, 0x1

    .line 33
    iget-object v4, p0, Lfm1;->Z:Lek1;

    .line 34
    .line 35
    invoke-virtual {v1, v3, v4}, Laj1;->g(ZLek1;)Lbk1;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    const/4 v4, 0x0

    .line 40
    invoke-virtual {v1, v2, v4, v4, v3}, Laj1;->b(Lvf;Lvf;Lbk1;Lbk1;)V

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    return-void
.end method

.method public final t()V
    .locals 1

    .line 1
    iget-object p0, p0, Lqc1;->r:Lfm1;

    .line 2
    .line 3
    iget-object p0, p0, Lfm1;->V:Ljava/util/HashSet;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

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
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Laj1;

    .line 20
    .line 21
    invoke-virtual {v0}, Laj1;->t()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    return-void
.end method

.method public final u(Ltf;Lak1;)Lbk1;
    .locals 17

    .line 1
    invoke-interface/range {p2 .. p2}, Lc10;->x()Lzr0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    move-object/from16 v1, p0

    .line 6
    .line 7
    iget-object v1, v1, Lqc1;->r:Lfm1;

    .line 8
    .line 9
    iget-object v2, v1, Lfm1;->d0:Ljava/util/HashSet;

    .line 10
    .line 11
    iget-object v3, v1, Lfm1;->f0:Lu11;

    .line 12
    .line 13
    iget-object v4, v3, Lu11;->f:Ltf;

    .line 14
    .line 15
    const/16 v5, 0x22

    .line 16
    .line 17
    invoke-interface {v4, v5}, Ltf;->w(I)Ljava/util/List;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    const/4 v6, 0x0

    .line 22
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v7

    .line 26
    iget-object v8, v3, Lu11;->d:Ljava/util/HashSet;

    .line 27
    .line 28
    invoke-virtual {v8}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 29
    .line 30
    .line 31
    move-result-object v9

    .line 32
    :cond_0
    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 33
    .line 34
    .line 35
    move-result v10

    .line 36
    const/4 v11, 0x0

    .line 37
    if-eqz v10, :cond_2

    .line 38
    .line 39
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v10

    .line 43
    check-cast v10, Lbk1;

    .line 44
    .line 45
    sget-object v12, Lbk1;->N:Lf7;

    .line 46
    .line 47
    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 48
    .line 49
    invoke-interface {v10, v12, v13}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v12

    .line 53
    check-cast v12, Ljava/lang/Boolean;

    .line 54
    .line 55
    invoke-virtual {v12}, Ljava/lang/Boolean;->booleanValue()Z

    .line 56
    .line 57
    .line 58
    move-result v12

    .line 59
    if-eqz v12, :cond_1

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    instance-of v12, v10, Ltf0;

    .line 63
    .line 64
    if-eqz v12, :cond_0

    .line 65
    .line 66
    check-cast v10, Ltf0;

    .line 67
    .line 68
    sget-object v12, Ltf0;->w:Lf7;

    .line 69
    .line 70
    invoke-interface {v10, v12, v11}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v10

    .line 74
    check-cast v10, Lr11;

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_2
    sget-object v9, Ltf0;->v:Lf7;

    .line 78
    .line 79
    invoke-virtual {v0, v9, v11}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v9

    .line 83
    check-cast v9, Ljava/util/List;

    .line 84
    .line 85
    if-eqz v9, :cond_5

    .line 86
    .line 87
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 92
    .line 93
    .line 94
    move-result v9

    .line 95
    if-eqz v9, :cond_4

    .line 96
    .line 97
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v9

    .line 101
    check-cast v9, Landroid/util/Pair;

    .line 102
    .line 103
    iget-object v10, v9, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 104
    .line 105
    check-cast v10, Ljava/lang/Integer;

    .line 106
    .line 107
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 108
    .line 109
    .line 110
    move-result-object v12

    .line 111
    invoke-virtual {v10, v12}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v10

    .line 115
    if-eqz v10, :cond_3

    .line 116
    .line 117
    iget-object v4, v9, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast v4, [Landroid/util/Size;

    .line 120
    .line 121
    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 122
    .line 123
    .line 124
    move-result-object v4

    .line 125
    goto :goto_1

    .line 126
    :cond_4
    new-instance v4, Ljava/util/ArrayList;

    .line 127
    .line 128
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 129
    .line 130
    .line 131
    :cond_5
    :goto_1
    iget-object v5, v3, Lu11;->c:Landroid/util/Rational;

    .line 132
    .line 133
    new-instance v9, Ljava/util/ArrayList;

    .line 134
    .line 135
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 136
    .line 137
    .line 138
    new-instance v10, Ljava/util/HashSet;

    .line 139
    .line 140
    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    .line 141
    .line 142
    .line 143
    invoke-virtual {v8}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 144
    .line 145
    .line 146
    move-result-object v12

    .line 147
    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 148
    .line 149
    .line 150
    move-result v13

    .line 151
    if-eqz v13, :cond_6

    .line 152
    .line 153
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object v13

    .line 157
    check-cast v13, Lbk1;

    .line 158
    .line 159
    invoke-virtual {v3, v13}, Lu11;->c(Lbk1;)Ljava/util/List;

    .line 160
    .line 161
    .line 162
    move-result-object v13

    .line 163
    invoke-interface {v10, v13}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 164
    .line 165
    .line 166
    goto :goto_2

    .line 167
    :cond_6
    invoke-virtual {v10}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 168
    .line 169
    .line 170
    move-result-object v10

    .line 171
    :cond_7
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    .line 172
    .line 173
    .line 174
    move-result v12

    .line 175
    if-eqz v12, :cond_8

    .line 176
    .line 177
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    move-result-object v12

    .line 181
    check-cast v12, Landroid/util/Size;

    .line 182
    .line 183
    invoke-static {v5, v12}, Lg5;->a(Landroid/util/Rational;Landroid/util/Size;)Z

    .line 184
    .line 185
    .line 186
    move-result v12

    .line 187
    if-nez v12, :cond_7

    .line 188
    .line 189
    iget-object v10, v3, Lu11;->b:Landroid/util/Rational;

    .line 190
    .line 191
    invoke-virtual {v3, v10, v4, v6}, Lu11;->g(Landroid/util/Rational;Ljava/util/List;Z)Ljava/util/ArrayList;

    .line 192
    .line 193
    .line 194
    move-result-object v10

    .line 195
    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 196
    .line 197
    .line 198
    :cond_8
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 199
    .line 200
    .line 201
    move-result v10

    .line 202
    invoke-virtual {v8}, Ljava/util/HashSet;->isEmpty()Z

    .line 203
    .line 204
    .line 205
    move-result v12

    .line 206
    const/4 v13, 0x1

    .line 207
    if-eqz v12, :cond_9

    .line 208
    .line 209
    move-object/from16 p0, v11

    .line 210
    .line 211
    goto :goto_5

    .line 212
    :cond_9
    invoke-virtual {v8}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 213
    .line 214
    .line 215
    move-result-object v8

    .line 216
    :goto_3
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    .line 217
    .line 218
    .line 219
    move-result v12

    .line 220
    if-eqz v12, :cond_f

    .line 221
    .line 222
    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 223
    .line 224
    .line 225
    move-result-object v12

    .line 226
    check-cast v12, Lbk1;

    .line 227
    .line 228
    invoke-virtual {v3, v12}, Lu11;->c(Lbk1;)Ljava/util/List;

    .line 229
    .line 230
    .line 231
    move-result-object v12

    .line 232
    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 233
    .line 234
    .line 235
    move-result-object v12

    .line 236
    move v14, v6

    .line 237
    move v15, v14

    .line 238
    :goto_4
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    .line 239
    .line 240
    .line 241
    move-result v16

    .line 242
    if-eqz v16, :cond_d

    .line 243
    .line 244
    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 245
    .line 246
    .line 247
    move-result-object v16

    .line 248
    move-object/from16 p0, v11

    .line 249
    .line 250
    move-object/from16 v11, v16

    .line 251
    .line 252
    check-cast v11, Landroid/util/Size;

    .line 253
    .line 254
    invoke-static {v5, v11}, Lg5;->a(Landroid/util/Rational;Landroid/util/Size;)Z

    .line 255
    .line 256
    .line 257
    move-result v11

    .line 258
    if-eqz v11, :cond_a

    .line 259
    .line 260
    move v14, v13

    .line 261
    :cond_a
    if-eqz v15, :cond_b

    .line 262
    .line 263
    if-eqz v11, :cond_b

    .line 264
    .line 265
    goto :goto_5

    .line 266
    :cond_b
    if-nez v11, :cond_c

    .line 267
    .line 268
    move v15, v13

    .line 269
    :cond_c
    move-object/from16 v11, p0

    .line 270
    .line 271
    goto :goto_4

    .line 272
    :cond_d
    move-object/from16 p0, v11

    .line 273
    .line 274
    if-nez v14, :cond_e

    .line 275
    .line 276
    goto :goto_5

    .line 277
    :cond_e
    move-object/from16 v11, p0

    .line 278
    .line 279
    goto :goto_3

    .line 280
    :cond_f
    move-object/from16 p0, v11

    .line 281
    .line 282
    move v10, v6

    .line 283
    :goto_5
    invoke-virtual {v3, v5, v4, v6}, Lu11;->g(Landroid/util/Rational;Ljava/util/List;Z)Ljava/util/ArrayList;

    .line 284
    .line 285
    .line 286
    move-result-object v5

    .line 287
    invoke-virtual {v9, v10, v5}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    .line 288
    .line 289
    .line 290
    invoke-virtual {v3, v4, v6}, Lu11;->f(Ljava/util/List;Z)Ljava/util/ArrayList;

    .line 291
    .line 292
    .line 293
    move-result-object v5

    .line 294
    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 295
    .line 296
    .line 297
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    .line 298
    .line 299
    .line 300
    move-result v5

    .line 301
    const-string v8, "ResolutionsMerger"

    .line 302
    .line 303
    if-eqz v5, :cond_10

    .line 304
    .line 305
    const-string v5, "Failed to find a parent resolution that does not result in double-cropping, this might due to camera not supporting 4:3 and 16:9resolutions or a strict ResolutionSelector settings. Starting resolution selection process with resolutions that might have a smaller FOV."

    .line 306
    .line 307
    invoke-static {v8, v5}, Lnf2;->k(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    .line 309
    .line 310
    invoke-virtual {v3, v4, v13}, Lu11;->f(Ljava/util/List;Z)Ljava/util/ArrayList;

    .line 311
    .line 312
    .line 313
    move-result-object v3

    .line 314
    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 315
    .line 316
    .line 317
    :cond_10
    new-instance v3, Ljava/lang/StringBuilder;

    .line 318
    .line 319
    const-string v4, "Parent resolutions: "

    .line 320
    .line 321
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 322
    .line 323
    .line 324
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 325
    .line 326
    .line 327
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v3

    .line 331
    invoke-static {v8, v3}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    .line 333
    .line 334
    sget-object v3, Ltf0;->x:Lf7;

    .line 335
    .line 336
    invoke-virtual {v0, v3, v9}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 337
    .line 338
    .line 339
    sget-object v3, Lbk1;->H:Lf7;

    .line 340
    .line 341
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 342
    .line 343
    .line 344
    move-result-object v4

    .line 345
    move v5, v6

    .line 346
    :goto_6
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 347
    .line 348
    .line 349
    move-result v8

    .line 350
    if-eqz v8, :cond_11

    .line 351
    .line 352
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 353
    .line 354
    .line 355
    move-result-object v8

    .line 356
    check-cast v8, Lbk1;

    .line 357
    .line 358
    sget-object v9, Lbk1;->H:Lf7;

    .line 359
    .line 360
    invoke-interface {v8, v9, v7}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    .line 362
    .line 363
    move-result-object v8

    .line 364
    check-cast v8, Ljava/lang/Integer;

    .line 365
    .line 366
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 367
    .line 368
    .line 369
    move-result v8

    .line 370
    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    .line 371
    .line 372
    .line 373
    move-result v5

    .line 374
    goto :goto_6

    .line 375
    :cond_11
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 376
    .line 377
    .line 378
    move-result-object v4

    .line 379
    invoke-virtual {v0, v3, v4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 380
    .line 381
    .line 382
    new-instance v3, Ljava/util/ArrayList;

    .line 383
    .line 384
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 385
    .line 386
    .line 387
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 388
    .line 389
    .line 390
    move-result-object v4

    .line 391
    :goto_7
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 392
    .line 393
    .line 394
    move-result v5

    .line 395
    if-eqz v5, :cond_12

    .line 396
    .line 397
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 398
    .line 399
    .line 400
    move-result-object v5

    .line 401
    check-cast v5, Lbk1;

    .line 402
    .line 403
    sget-object v8, Lsf0;->n:Lf7;

    .line 404
    .line 405
    sget-object v9, Lay;->c:Lay;

    .line 406
    .line 407
    invoke-interface {v5, v8, v9}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 408
    .line 409
    .line 410
    move-result-object v5

    .line 411
    check-cast v5, Lay;

    .line 412
    .line 413
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 414
    .line 415
    .line 416
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 417
    .line 418
    .line 419
    goto :goto_7

    .line 420
    :cond_12
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 421
    .line 422
    .line 423
    move-result v4

    .line 424
    if-eqz v4, :cond_13

    .line 425
    .line 426
    goto/16 :goto_c

    .line 427
    .line 428
    :cond_13
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v4

    .line 432
    check-cast v4, Lay;

    .line 433
    .line 434
    iget v5, v4, Lay;->a:I

    .line 435
    .line 436
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 437
    .line 438
    .line 439
    move-result-object v5

    .line 440
    iget v4, v4, Lay;->b:I

    .line 441
    .line 442
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 443
    .line 444
    .line 445
    move-result-object v4

    .line 446
    move v6, v13

    .line 447
    :goto_8
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 448
    .line 449
    .line 450
    move-result v8

    .line 451
    if-ge v6, v8, :cond_1e

    .line 452
    .line 453
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 454
    .line 455
    .line 456
    move-result-object v8

    .line 457
    check-cast v8, Lay;

    .line 458
    .line 459
    iget v9, v8, Lay;->a:I

    .line 460
    .line 461
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 462
    .line 463
    .line 464
    move-result-object v9

    .line 465
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 466
    .line 467
    .line 468
    move-result-object v10

    .line 469
    const/4 v11, 0x2

    .line 470
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 471
    .line 472
    .line 473
    move-result-object v11

    .line 474
    invoke-virtual {v5, v7}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 475
    .line 476
    .line 477
    move-result v12

    .line 478
    if-eqz v12, :cond_14

    .line 479
    .line 480
    :goto_9
    move-object v5, v9

    .line 481
    goto :goto_a

    .line 482
    :cond_14
    invoke-virtual {v9, v7}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 483
    .line 484
    .line 485
    move-result v12

    .line 486
    if-eqz v12, :cond_15

    .line 487
    .line 488
    goto :goto_a

    .line 489
    :cond_15
    invoke-virtual {v5, v11}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 490
    .line 491
    .line 492
    move-result v12

    .line 493
    if-eqz v12, :cond_16

    .line 494
    .line 495
    invoke-virtual {v9, v10}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 496
    .line 497
    .line 498
    move-result v12

    .line 499
    if-nez v12, :cond_16

    .line 500
    .line 501
    goto :goto_9

    .line 502
    :cond_16
    invoke-virtual {v9, v11}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 503
    .line 504
    .line 505
    move-result v11

    .line 506
    if-eqz v11, :cond_17

    .line 507
    .line 508
    invoke-virtual {v5, v10}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 509
    .line 510
    .line 511
    move-result v10

    .line 512
    if-nez v10, :cond_17

    .line 513
    .line 514
    goto :goto_a

    .line 515
    :cond_17
    invoke-virtual {v5, v9}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 516
    .line 517
    .line 518
    move-result v9

    .line 519
    if-eqz v9, :cond_18

    .line 520
    .line 521
    goto :goto_a

    .line 522
    :cond_18
    move-object/from16 v5, p0

    .line 523
    .line 524
    :goto_a
    iget v8, v8, Lay;->b:I

    .line 525
    .line 526
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 527
    .line 528
    .line 529
    move-result-object v8

    .line 530
    invoke-virtual {v4, v7}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 531
    .line 532
    .line 533
    move-result v9

    .line 534
    if-eqz v9, :cond_19

    .line 535
    .line 536
    move-object v4, v8

    .line 537
    goto :goto_b

    .line 538
    :cond_19
    invoke-virtual {v8, v7}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 539
    .line 540
    .line 541
    move-result v9

    .line 542
    if-eqz v9, :cond_1a

    .line 543
    .line 544
    goto :goto_b

    .line 545
    :cond_1a
    invoke-virtual {v4, v8}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    .line 546
    .line 547
    .line 548
    move-result v8

    .line 549
    if-eqz v8, :cond_1b

    .line 550
    .line 551
    goto :goto_b

    .line 552
    :cond_1b
    move-object/from16 v4, p0

    .line 553
    .line 554
    :goto_b
    if-eqz v5, :cond_1d

    .line 555
    .line 556
    if-nez v4, :cond_1c

    .line 557
    .line 558
    goto :goto_c

    .line 559
    :cond_1c
    add-int/lit8 v6, v6, 0x1

    .line 560
    .line 561
    goto :goto_8

    .line 562
    :cond_1d
    :goto_c
    move-object/from16 v3, p0

    .line 563
    .line 564
    goto :goto_d

    .line 565
    :cond_1e
    new-instance v3, Lay;

    .line 566
    .line 567
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 568
    .line 569
    .line 570
    move-result v5

    .line 571
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 572
    .line 573
    .line 574
    move-result v4

    .line 575
    invoke-direct {v3, v5, v4}, Lay;-><init>(II)V

    .line 576
    .line 577
    .line 578
    :goto_d
    if-eqz v3, :cond_24

    .line 579
    .line 580
    sget-object v4, Lsf0;->n:Lf7;

    .line 581
    .line 582
    invoke-virtual {v0, v4, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 583
    .line 584
    .line 585
    sget-object v3, Lbk1;->J:Lf7;

    .line 586
    .line 587
    sget-object v4, Lh8;->h:Landroid/util/Range;

    .line 588
    .line 589
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 590
    .line 591
    .line 592
    move-result-object v2

    .line 593
    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 594
    .line 595
    .line 596
    move-result v5

    .line 597
    if-eqz v5, :cond_20

    .line 598
    .line 599
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 600
    .line 601
    .line 602
    move-result-object v5

    .line 603
    check-cast v5, Lbk1;

    .line 604
    .line 605
    sget-object v6, Lbk1;->J:Lf7;

    .line 606
    .line 607
    invoke-interface {v5, v6, v4}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 608
    .line 609
    .line 610
    move-result-object v5

    .line 611
    check-cast v5, Landroid/util/Range;

    .line 612
    .line 613
    invoke-static {v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 614
    .line 615
    .line 616
    sget-object v6, Lh8;->h:Landroid/util/Range;

    .line 617
    .line 618
    invoke-virtual {v6, v4}, Landroid/util/Range;->equals(Ljava/lang/Object;)Z

    .line 619
    .line 620
    .line 621
    move-result v6

    .line 622
    if-eqz v6, :cond_1f

    .line 623
    .line 624
    move-object v4, v5

    .line 625
    goto :goto_e

    .line 626
    :cond_1f
    :try_start_0
    invoke-virtual {v4, v5}, Landroid/util/Range;->intersect(Landroid/util/Range;)Landroid/util/Range;

    .line 627
    .line 628
    .line 629
    move-result-object v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 630
    goto :goto_e

    .line 631
    :catch_0
    new-instance v2, Ljava/lang/StringBuilder;

    .line 632
    .line 633
    const-string v6, "No intersected frame rate can be found from the target frame rate settings of the UseCases! Resolved: "

    .line 634
    .line 635
    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 636
    .line 637
    .line 638
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 639
    .line 640
    .line 641
    const-string v6, " <<>> "

    .line 642
    .line 643
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 644
    .line 645
    .line 646
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 647
    .line 648
    .line 649
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 650
    .line 651
    .line 652
    move-result-object v2

    .line 653
    const-string v6, "VirtualCameraAdapter"

    .line 654
    .line 655
    invoke-static {v6, v2}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 656
    .line 657
    .line 658
    invoke-virtual {v4, v5}, Landroid/util/Range;->extend(Landroid/util/Range;)Landroid/util/Range;

    .line 659
    .line 660
    .line 661
    move-result-object v4

    .line 662
    :cond_20
    invoke-virtual {v0, v3, v4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 663
    .line 664
    .line 665
    iget-object v2, v1, Lfm1;->V:Ljava/util/HashSet;

    .line 666
    .line 667
    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 668
    .line 669
    .line 670
    move-result-object v2

    .line 671
    :cond_21
    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 672
    .line 673
    .line 674
    move-result v3

    .line 675
    if-eqz v3, :cond_23

    .line 676
    .line 677
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 678
    .line 679
    .line 680
    move-result-object v3

    .line 681
    check-cast v3, Laj1;

    .line 682
    .line 683
    iget-object v4, v1, Lfm1;->e0:Ljava/util/HashMap;

    .line 684
    .line 685
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 686
    .line 687
    .line 688
    move-result-object v3

    .line 689
    check-cast v3, Lbk1;

    .line 690
    .line 691
    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 692
    .line 693
    .line 694
    invoke-interface {v3}, Lbk1;->l()I

    .line 695
    .line 696
    .line 697
    move-result v4

    .line 698
    if-eqz v4, :cond_22

    .line 699
    .line 700
    sget-object v4, Lbk1;->Q:Lf7;

    .line 701
    .line 702
    invoke-interface {v3}, Lbk1;->l()I

    .line 703
    .line 704
    .line 705
    move-result v5

    .line 706
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 707
    .line 708
    .line 709
    move-result-object v5

    .line 710
    invoke-virtual {v0, v4, v5}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 711
    .line 712
    .line 713
    :cond_22
    invoke-interface {v3}, Lbk1;->u()I

    .line 714
    .line 715
    .line 716
    move-result v4

    .line 717
    if-eqz v4, :cond_21

    .line 718
    .line 719
    sget-object v4, Lbk1;->P:Lf7;

    .line 720
    .line 721
    invoke-interface {v3}, Lbk1;->u()I

    .line 722
    .line 723
    .line 724
    move-result v3

    .line 725
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 726
    .line 727
    .line 728
    move-result-object v3

    .line 729
    invoke-virtual {v0, v4, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 730
    .line 731
    .line 732
    goto :goto_f

    .line 733
    :cond_23
    invoke-interface/range {p2 .. p2}, Lak1;->B()Lbk1;

    .line 734
    .line 735
    .line 736
    move-result-object v0

    .line 737
    return-object v0

    .line 738
    :cond_24
    const-string v0, "Failed to merge child dynamic ranges, can not find a dynamic range that satisfies all children."

    .line 739
    .line 740
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 741
    .line 742
    .line 743
    return-object p0
.end method

.method public final v()V
    .locals 1

    .line 1
    iget-object p0, p0, Lqc1;->r:Lfm1;

    .line 2
    .line 3
    iget-object p0, p0, Lfm1;->V:Ljava/util/HashSet;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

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
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Laj1;

    .line 20
    .line 21
    invoke-virtual {v0}, Laj1;->v()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    return-void
.end method

.method public final w()V
    .locals 1

    .line 1
    iget-object p0, p0, Lqc1;->r:Lfm1;

    .line 2
    .line 3
    iget-object p0, p0, Lfm1;->V:Ljava/util/HashSet;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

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
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    check-cast v0, Laj1;

    .line 20
    .line 21
    invoke-virtual {v0}, Laj1;->w()V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    return-void
.end method

.method public final x(Lio;)Lh8;
    .locals 3

    .line 1
    iget-object v0, p0, Lqc1;->A:Lv51;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lv51;->a(Lio;)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lqc1;->A:Lv51;

    .line 7
    .line 8
    invoke-virtual {v0}, Lv51;->c()Lb61;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    new-instance v1, Ljava/util/ArrayList;

    .line 17
    .line 18
    const/4 v2, 0x1

    .line 19
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 20
    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    aget-object v0, v0, v2

    .line 24
    .line 25
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {p0, v0}, Laj1;->D(Ljava/util/List;)V

    .line 36
    .line 37
    .line 38
    iget-object p0, p0, Laj1;->i:Lh8;

    .line 39
    .line 40
    invoke-virtual {p0}, Lh8;->b()Ldh1;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    iput-object p1, p0, Ldh1;->g:Ljava/lang/Object;

    .line 45
    .line 46
    invoke-virtual {p0}, Ldh1;->a()Lh8;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    return-object p0
.end method

.method public final y(Lh8;Lh8;)Lh8;
    .locals 8

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "onSuggestedStreamSpecUpdated: primaryStreamSpec = "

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
    const-string v1, ", secondaryStreamSpec "

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "StreamSharing"

    .line 24
    .line 25
    invoke-static {v1, v0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Laj1;->f()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-virtual {p0}, Laj1;->j()Lvf;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    if-nez v0, :cond_0

    .line 37
    .line 38
    const/4 v0, 0x0

    .line 39
    :goto_0
    move-object v4, v0

    .line 40
    goto :goto_1

    .line 41
    :cond_0
    invoke-virtual {p0}, Laj1;->j()Lvf;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-interface {v0}, Lvf;->k()Ltf;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    invoke-interface {v0}, Ltf;->f()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    goto :goto_0

    .line 54
    :goto_1
    iget-object v5, p0, Laj1;->h:Lbk1;

    .line 55
    .line 56
    move-object v2, p0

    .line 57
    move-object v6, p1

    .line 58
    move-object v7, p2

    .line 59
    invoke-virtual/range {v2 .. v7}, Lqc1;->G(Ljava/lang/String;Ljava/lang/String;Lbk1;Lh8;Lh8;)Ljava/util/List;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-virtual {v2, p0}, Laj1;->D(Ljava/util/List;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v2}, Laj1;->p()V

    .line 67
    .line 68
    .line 69
    return-object v6
.end method

.method public final z()V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lqc1;->F()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lqc1;->r:Lfm1;

    .line 5
    .line 6
    iget-object v0, p0, Lfm1;->V:Ljava/util/HashSet;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Laj1;

    .line 23
    .line 24
    iget-object v2, p0, Lfm1;->X:Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    check-cast v2, Lem1;

    .line 31
    .line 32
    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1, v2}, Laj1;->C(Lvf;)V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    return-void
.end method
