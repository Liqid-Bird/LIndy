.class public final Lmd0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final V:Ljf;

.field public final W:Ljava/util/Map;

.field public final X:Ljava/util/Map;

.field public final Y:Ljava/util/ArrayList;

.field public final Z:Lup;

.field public final a0:Lwo;

.field public final b0:Le8;

.field public final c0:Ljava/lang/Object;

.field public volatile d0:Z

.field public e0:Ljj;

.field public f0:Le11;

.field public final g0:Ljava/util/Map;

.field public final h0:Lj5;

.field public i0:Le11;

.field public j0:Ljava/util/Map;

.field public k0:Ljava/util/Map;

.field public l0:Ljava/util/Map;

.field public final m0:Ljava/util/List;

.field public n0:Ljj;


# direct methods
.method public constructor <init>(Ljf;Ljava/util/Map;Ljava/util/Map;Ljava/util/ArrayList;Ljava/util/ArrayList;Lup;Lr00;)V
    .locals 11

    .line 1
    invoke-virtual/range {p6 .. p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lmd0;->V:Ljf;

    .line 8
    .line 9
    iput-object p2, p0, Lmd0;->W:Ljava/util/Map;

    .line 10
    .line 11
    iput-object p3, p0, Lmd0;->X:Ljava/util/Map;

    .line 12
    .line 13
    move-object/from16 v0, p5

    .line 14
    .line 15
    iput-object v0, p0, Lmd0;->Y:Ljava/util/ArrayList;

    .line 16
    .line 17
    move-object/from16 v0, p6

    .line 18
    .line 19
    iput-object v0, p0, Lmd0;->Z:Lup;

    .line 20
    .line 21
    new-instance v0, Lpp;

    .line 22
    .line 23
    const-string v1, "CXCP-GraphLoop"

    .line 24
    .line 25
    invoke-direct {v0, v1}, Lpp;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    move-object/from16 v1, p7

    .line 29
    .line 30
    invoke-static {v1, v0}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-static {v0}, Lu92;->a(Lkp;)Lwo;

    .line 35
    .line 36
    .line 37
    move-result-object v8

    .line 38
    iput-object v8, p0, Lmd0;->a0:Lwo;

    .line 39
    .line 40
    new-instance v9, Le8;

    .line 41
    .line 42
    new-instance v0, Lvc0;

    .line 43
    .line 44
    const/4 v6, 0x0

    .line 45
    const/4 v7, 0x1

    .line 46
    const/4 v1, 0x1

    .line 47
    const-class v3, Lmd0;

    .line 48
    .line 49
    const-string v4, "finalizeUnprocessedCommands"

    .line 50
    .line 51
    const-string v5, "finalizeUnprocessedCommands(Ljava/util/List;)V"

    .line 52
    .line 53
    move-object v2, p0

    .line 54
    invoke-direct/range {v0 .. v7}, Lvc0;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    .line 55
    .line 56
    .line 57
    move-object v10, v0

    .line 58
    new-instance v0, Lx5;

    .line 59
    .line 60
    const/4 v7, 0x2

    .line 61
    const/4 v1, 0x2

    .line 62
    const-string v4, "process"

    .line 63
    .line 64
    const-string v5, "process(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;"

    .line 65
    .line 66
    invoke-direct/range {v0 .. v7}, Lx5;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    .line 67
    .line 68
    .line 69
    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    .line 70
    .line 71
    .line 72
    iput-object v10, v9, Le8;->V:Ljava/lang/Object;

    .line 73
    .line 74
    iput-object v0, v9, Le8;->W:Ljava/lang/Object;

    .line 75
    .line 76
    const/4 v0, 0x0

    .line 77
    invoke-static {v0}, Lmv1;->a(Z)Lj5;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    iput-object v0, v9, Le8;->X:Ljava/lang/Object;

    .line 82
    .line 83
    new-instance v0, Lh;

    .line 84
    .line 85
    const/16 v1, 0x10

    .line 86
    .line 87
    invoke-direct {v0, v1, v9}, Lh;-><init>(ILjava/lang/Object;)V

    .line 88
    .line 89
    .line 90
    const v1, 0x7fffffff

    .line 91
    .line 92
    .line 93
    const/4 v3, 0x0

    .line 94
    const/4 v4, 0x2

    .line 95
    invoke-static {v1, v3, v0, v4}, Lky1;->a(ILy9;Ll90;I)Lga;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    iput-object v0, v9, Le8;->Y:Ljava/lang/Object;

    .line 100
    .line 101
    new-instance v0, Ls4;

    .line 102
    .line 103
    invoke-direct {v0}, Ls4;-><init>()V

    .line 104
    .line 105
    .line 106
    iput-object v0, v9, Le8;->Z:Ljava/lang/Object;

    .line 107
    .line 108
    iget-object v0, v9, Le8;->X:Ljava/lang/Object;

    .line 109
    .line 110
    check-cast v0, Lj5;

    .line 111
    .line 112
    invoke-virtual {v0}, Lj5;->a()Z

    .line 113
    .line 114
    .line 115
    move-result v0

    .line 116
    if-eqz v0, :cond_1

    .line 117
    .line 118
    new-instance v0, Lf1;

    .line 119
    .line 120
    const/4 v1, 0x7

    .line 121
    invoke-direct {v0, v9, v3, v1}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 122
    .line 123
    .line 124
    const/4 v1, 0x3

    .line 125
    invoke-static {v8, v3, v3, v0, v1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    invoke-virtual {v0}, Lej0;->isCancelled()Z

    .line 130
    .line 131
    .line 132
    move-result v0

    .line 133
    if-eqz v0, :cond_0

    .line 134
    .line 135
    invoke-virtual {v9, v3}, Le8;->f(Ljava/lang/Throwable;)V

    .line 136
    .line 137
    .line 138
    :cond_0
    iput-object v9, p0, Lmd0;->b0:Le8;

    .line 139
    .line 140
    new-instance v0, Ljava/lang/Object;

    .line 141
    .line 142
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 143
    .line 144
    .line 145
    iput-object v0, p0, Lmd0;->c0:Ljava/lang/Object;

    .line 146
    .line 147
    sget-object v0, Lkz;->V:Lkz;

    .line 148
    .line 149
    iput-object v0, p0, Lmd0;->g0:Ljava/util/Map;

    .line 150
    .line 151
    const/4 v1, 0x1

    .line 152
    invoke-static {v1}, Lmv1;->a(Z)Lj5;

    .line 153
    .line 154
    .line 155
    move-result-object v1

    .line 156
    iput-object v1, p0, Lmd0;->h0:Lj5;

    .line 157
    .line 158
    iput-object v0, p0, Lmd0;->j0:Ljava/util/Map;

    .line 159
    .line 160
    iput-object v0, p0, Lmd0;->k0:Ljava/util/Map;

    .line 161
    .line 162
    iput-object p3, p0, Lmd0;->l0:Ljava/util/Map;

    .line 163
    .line 164
    move-object v0, p4

    .line 165
    iput-object v0, p0, Lmd0;->m0:Ljava/util/List;

    .line 166
    .line 167
    return-void

    .line 168
    :cond_1
    const-string v0, "ProcessingQueue cannot be re-started!"

    .line 169
    .line 170
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    throw v3
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;)V
    .locals 8

    .line 1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    move v2, v1

    .line 7
    :goto_0
    if-ge v2, v0, :cond_1

    .line 8
    .line 9
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    check-cast v3, Le11;

    .line 14
    .line 15
    iget-object v4, p0, Lmd0;->m0:Ljava/util/List;

    .line 16
    .line 17
    invoke-interface {v4}, Ljava/util/Collection;->size()I

    .line 18
    .line 19
    .line 20
    move-result v5

    .line 21
    move v6, v1

    .line 22
    :goto_1
    if-ge v6, v5, :cond_0

    .line 23
    .line 24
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v7

    .line 28
    check-cast v7, Ld11;

    .line 29
    .line 30
    invoke-interface {v7, v3}, Ld11;->t(Le11;)V

    .line 31
    .line 32
    .line 33
    add-int/lit8 v6, v6, 0x1

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 40
    .line 41
    .line 42
    move-result p0

    .line 43
    move v0, v1

    .line 44
    :goto_2
    if-ge v0, p0, :cond_3

    .line 45
    .line 46
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    check-cast v2, Le11;

    .line 51
    .line 52
    iget-object v3, v2, Le11;->d:Ljava/util/List;

    .line 53
    .line 54
    invoke-interface {v3}, Ljava/util/Collection;->size()I

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    move v4, v1

    .line 59
    :goto_3
    if-ge v4, v3, :cond_2

    .line 60
    .line 61
    iget-object v5, v2, Le11;->d:Ljava/util/List;

    .line 62
    .line 63
    invoke-interface {v5, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    check-cast v5, Ld11;

    .line 68
    .line 69
    invoke-interface {v5, v2}, Ld11;->t(Le11;)V

    .line 70
    .line 71
    .line 72
    add-int/lit8 v4, v4, 0x1

    .line 73
    .line 74
    goto :goto_3

    .line 75
    :cond_2
    add-int/lit8 v0, v0, 0x1

    .line 76
    .line 77
    goto :goto_2

    .line 78
    :cond_3
    return-void
.end method

.method public final b(ZLjava/util/List;Ljava/util/Map;)Z
    .locals 7

    .line 1
    iget-object v0, p0, Lmd0;->n0:Ljj;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x0

    .line 6
    return p0

    .line 7
    :cond_0
    iget-object v4, p0, Lmd0;->j0:Ljava/util/Map;

    .line 8
    .line 9
    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_1

    .line 14
    .line 15
    iget-object v1, p0, Lmd0;->l0:Ljava/util/Map;

    .line 16
    .line 17
    :goto_0
    move-object v5, v1

    .line 18
    goto :goto_1

    .line 19
    :cond_1
    new-instance v1, Luo0;

    .line 20
    .line 21
    invoke-direct {v1}, Luo0;-><init>()V

    .line 22
    .line 23
    .line 24
    iget-object v2, p0, Lmd0;->k0:Ljava/util/Map;

    .line 25
    .line 26
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1, v2}, Luo0;->putAll(Ljava/util/Map;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1, p3}, Luo0;->putAll(Ljava/util/Map;)V

    .line 33
    .line 34
    .line 35
    iget-object v2, p0, Lmd0;->X:Ljava/util/Map;

    .line 36
    .line 37
    invoke-virtual {v1, v2}, Luo0;->putAll(Ljava/util/Map;)V

    .line 38
    .line 39
    .line 40
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 41
    .line 42
    invoke-virtual {v1}, Luo0;->b()Luo0;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    goto :goto_0

    .line 47
    :goto_1
    iget-object v6, p0, Lmd0;->m0:Ljava/util/List;

    .line 48
    .line 49
    iget-object v3, p0, Lmd0;->W:Ljava/util/Map;

    .line 50
    .line 51
    move v1, p1

    .line 52
    move-object v2, p2

    .line 53
    invoke-virtual/range {v0 .. v6}, Ljj;->j(ZLjava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Z

    .line 54
    .line 55
    .line 56
    move-result p0

    .line 57
    if-nez p0, :cond_4

    .line 58
    .line 59
    const-string p1, "CXCP"

    .line 60
    .line 61
    if-eqz v1, :cond_2

    .line 62
    .line 63
    new-instance p2, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    const-string p3, "Failed to repeat with "

    .line 66
    .line 67
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-static {v2}, Lfm;->w(Ljava/util/List;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object p3

    .line 74
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p2

    .line 81
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 82
    .line 83
    .line 84
    return p0

    .line 85
    :cond_2
    invoke-interface {p3}, Ljava/util/Map;->isEmpty()Z

    .line 86
    .line 87
    .line 88
    move-result p2

    .line 89
    if-eqz p2, :cond_3

    .line 90
    .line 91
    new-instance p2, Ljava/lang/StringBuilder;

    .line 92
    .line 93
    const-string p3, "Failed to submit capture with "

    .line 94
    .line 95
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p2

    .line 105
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    return p0

    .line 109
    :cond_3
    new-instance p2, Ljava/lang/StringBuilder;

    .line 110
    .line 111
    const-string v0, "Failed to trigger with "

    .line 112
    .line 113
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 114
    .line 115
    .line 116
    invoke-static {v2}, Lfm;->w(Ljava/util/List;)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    const-string v0, " and "

    .line 124
    .line 125
    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object p2

    .line 135
    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .line 137
    .line 138
    :cond_4
    return p0
.end method

.method public final close()V
    .locals 6

    .line 1
    iget-object v0, p0, Lmd0;->c0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-boolean v1, p0, Lmd0;->d0:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    monitor-exit v0

    .line 9
    return-void

    .line 10
    :cond_0
    const/4 v1, 0x1

    .line 11
    :try_start_1
    iput-boolean v1, p0, Lmd0;->d0:Z

    .line 12
    .line 13
    iget-object v1, p0, Lmd0;->e0:Ljj;

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    const/4 v3, 0x0

    .line 17
    if-eqz v1, :cond_1

    .line 18
    .line 19
    iget-object v4, p0, Lmd0;->Z:Lup;

    .line 20
    .line 21
    new-instance v5, Ljd0;

    .line 22
    .line 23
    invoke-direct {v5, v1, v3, v2}, Ljd0;-><init>(Ljj;Lkotlin/coroutines/Continuation;I)V

    .line 24
    .line 25
    .line 26
    const/4 v1, 0x3

    .line 27
    invoke-static {v4, v3, v3, v5, v1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :catchall_0
    move-exception p0

    .line 32
    goto :goto_2

    .line 33
    :cond_1
    :goto_0
    iput-object v3, p0, Lmd0;->e0:Ljj;

    .line 34
    .line 35
    iget-object v1, p0, Lmd0;->b0:Le8;

    .line 36
    .line 37
    sget-object v3, Lad0;->c:Lad0;

    .line 38
    .line 39
    invoke-virtual {v1, v3}, Le8;->g(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    .line 41
    .line 42
    monitor-exit v0

    .line 43
    iget-object v0, p0, Lmd0;->Y:Ljava/util/ArrayList;

    .line 44
    .line 45
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    :goto_1
    if-ge v2, v0, :cond_2

    .line 50
    .line 51
    iget-object v1, p0, Lmd0;->Y:Ljava/util/ArrayList;

    .line 52
    .line 53
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    check-cast v1, Lid0;

    .line 58
    .line 59
    invoke-interface {v1}, Lid0;->c()V

    .line 60
    .line 61
    .line 62
    add-int/lit8 v2, v2, 0x1

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_2
    return-void

    .line 66
    :goto_2
    monitor-exit v0

    .line 67
    throw p0
.end method

.method public final d()Le11;
    .locals 1

    .line 1
    iget-object v0, p0, Lmd0;->c0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Lmd0;->f0:Le11;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    .line 6
    monitor-exit v0

    .line 7
    return-object p0

    .line 8
    :catchall_0
    move-exception p0

    .line 9
    monitor-exit v0

    .line 10
    throw p0
.end method

.method public final e(Ljava/util/List;ILbd0;Z)V
    .locals 2

    .line 1
    iget-object p3, p0, Lmd0;->h0:Lj5;

    .line 2
    .line 3
    invoke-virtual {p3}, Lj5;->b()Z

    .line 4
    .line 5
    .line 6
    move-result p3

    .line 7
    const/4 v0, 0x0

    .line 8
    if-eqz p3, :cond_0

    .line 9
    .line 10
    const/4 p3, 0x0

    .line 11
    sget-object v1, Lkz;->V:Lkz;

    .line 12
    .line 13
    invoke-virtual {p0, v0, p3, v1}, Lmd0;->b(ZLjava/util/List;Ljava/util/Map;)Z

    .line 14
    .line 15
    .line 16
    move-result p3

    .line 17
    if-eqz p3, :cond_0

    .line 18
    .line 19
    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    if-eqz p4, :cond_2

    .line 24
    .line 25
    if-lez p2, :cond_2

    .line 26
    .line 27
    add-int/lit8 p2, p2, -0x1

    .line 28
    .line 29
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p3

    .line 33
    check-cast p3, Lhd0;

    .line 34
    .line 35
    instance-of p3, p3, Led0;

    .line 36
    .line 37
    if-eqz p3, :cond_1

    .line 38
    .line 39
    invoke-virtual {p0, p1, p2, v0}, Lmd0;->g(Ljava/util/List;IZ)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :cond_1
    const-string p0, "Check failed."

    .line 44
    .line 45
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    :cond_2
    return-void
.end method

.method public final g(Ljava/util/List;IZ)V
    .locals 6

    .line 1
    move v0, p2

    .line 2
    :goto_0
    const/4 v1, 0x1

    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v3, -0x1

    .line 5
    if-ge v3, v0, :cond_2

    .line 6
    .line 7
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    check-cast v3, Lhd0;

    .line 12
    .line 13
    instance-of v4, v3, Led0;

    .line 14
    .line 15
    if-eqz v4, :cond_1

    .line 16
    .line 17
    check-cast v3, Led0;

    .line 18
    .line 19
    iget-object v3, v3, Led0;->a:Le11;

    .line 20
    .line 21
    invoke-static {v3}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    sget-object v5, Lkz;->V:Lkz;

    .line 26
    .line 27
    invoke-virtual {p0, v1, v4, v5}, Lmd0;->b(ZLjava/util/List;Ljava/util/Map;)Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-eqz v1, :cond_1

    .line 32
    .line 33
    iput-object v3, p0, Lmd0;->i0:Le11;

    .line 34
    .line 35
    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    :goto_1
    if-ge v2, v0, :cond_4

    .line 39
    .line 40
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    check-cast p0, Lhd0;

    .line 45
    .line 46
    instance-of p0, p0, Led0;

    .line 47
    .line 48
    if-eqz p0, :cond_0

    .line 49
    .line 50
    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    add-int/lit8 v0, v0, -0x1

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_1
    add-int/lit8 v0, v0, -0x1

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    if-eqz p3, :cond_4

    .line 63
    .line 64
    add-int/2addr p2, v1

    .line 65
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 66
    .line 67
    .line 68
    move-result p3

    .line 69
    if-ge p2, p3, :cond_4

    .line 70
    .line 71
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p3

    .line 75
    check-cast p3, Lhd0;

    .line 76
    .line 77
    instance-of v0, p3, Lbd0;

    .line 78
    .line 79
    if-eqz v0, :cond_3

    .line 80
    .line 81
    check-cast p3, Lbd0;

    .line 82
    .line 83
    invoke-virtual {p0, p1, p2, p3, v2}, Lmd0;->e(Ljava/util/List;ILbd0;Z)V

    .line 84
    .line 85
    .line 86
    return-void

    .line 87
    :cond_3
    instance-of v0, p3, Lgd0;

    .line 88
    .line 89
    if-eqz v0, :cond_4

    .line 90
    .line 91
    check-cast p3, Lgd0;

    .line 92
    .line 93
    invoke-virtual {p0, p1, p2, p3}, Lmd0;->j(Ljava/util/List;ILgd0;)V

    .line 94
    .line 95
    .line 96
    :cond_4
    return-void
.end method

.method public final h(Ljava/util/List;ILfd0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p4

    .line 4
    .line 5
    instance-of v2, v1, Lkd0;

    .line 6
    .line 7
    if-eqz v2, :cond_0

    .line 8
    .line 9
    move-object v2, v1

    .line 10
    check-cast v2, Lkd0;

    .line 11
    .line 12
    iget v3, v2, Lkd0;->h0:I

    .line 13
    .line 14
    const/high16 v4, -0x80000000

    .line 15
    .line 16
    and-int v5, v3, v4

    .line 17
    .line 18
    if-eqz v5, :cond_0

    .line 19
    .line 20
    sub-int/2addr v3, v4

    .line 21
    iput v3, v2, Lkd0;->h0:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v2, Lkd0;

    .line 25
    .line 26
    invoke-direct {v2, v0, v1}, Lkd0;-><init>(Lmd0;Lkotlin/coroutines/Continuation;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object v1, v2, Lkd0;->f0:Ljava/lang/Object;

    .line 30
    .line 31
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    iget v4, v2, Lkd0;->h0:I

    .line 36
    .line 37
    const/4 v5, 0x3

    .line 38
    const/4 v6, 0x2

    .line 39
    const/4 v8, 0x0

    .line 40
    const/4 v9, 0x1

    .line 41
    if-eqz v4, :cond_4

    .line 42
    .line 43
    if-eq v4, v9, :cond_3

    .line 44
    .line 45
    if-eq v4, v6, :cond_2

    .line 46
    .line 47
    if-ne v4, v5, :cond_1

    .line 48
    .line 49
    iget-object v3, v2, Lkd0;->a0:Lk01;

    .line 50
    .line 51
    iget-object v4, v2, Lkd0;->Z:Lfd0;

    .line 52
    .line 53
    iget-object v2, v2, Lkd0;->Y:Ljava/util/List;

    .line 54
    .line 55
    invoke-static {v1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    goto/16 :goto_7

    .line 59
    .line 60
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 61
    .line 62
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    return-object v8

    .line 66
    :cond_2
    iget v4, v2, Lkd0;->e0:I

    .line 67
    .line 68
    iget v10, v2, Lkd0;->d0:I

    .line 69
    .line 70
    iget-object v11, v2, Lkd0;->b0:Ljava/util/List;

    .line 71
    .line 72
    iget-object v12, v2, Lkd0;->a0:Lk01;

    .line 73
    .line 74
    iget-object v13, v2, Lkd0;->Z:Lfd0;

    .line 75
    .line 76
    iget-object v14, v2, Lkd0;->Y:Ljava/util/List;

    .line 77
    .line 78
    invoke-static {v1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 79
    .line 80
    .line 81
    goto/16 :goto_4

    .line 82
    .line 83
    :cond_3
    iget v4, v2, Lkd0;->e0:I

    .line 84
    .line 85
    iget v10, v2, Lkd0;->d0:I

    .line 86
    .line 87
    iget-object v11, v2, Lkd0;->c0:Lfd0;

    .line 88
    .line 89
    iget-object v12, v2, Lkd0;->b0:Ljava/util/List;

    .line 90
    .line 91
    iget-object v13, v2, Lkd0;->a0:Lk01;

    .line 92
    .line 93
    iget-object v14, v2, Lkd0;->Z:Lfd0;

    .line 94
    .line 95
    iget-object v15, v2, Lkd0;->Y:Ljava/util/List;

    .line 96
    .line 97
    invoke-static {v1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    goto :goto_2

    .line 101
    :cond_4
    invoke-static {v1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    new-instance v1, Lk01;

    .line 105
    .line 106
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 107
    .line 108
    .line 109
    iput v9, v1, Lk01;->V:I

    .line 110
    .line 111
    invoke-interface/range {p1 .. p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move/from16 v4, p2

    .line 115
    .line 116
    move-object/from16 v10, p3

    .line 117
    .line 118
    move-object v12, v1

    .line 119
    move-object v11, v2

    .line 120
    const/4 v13, 0x0

    .line 121
    move-object/from16 v1, p1

    .line 122
    .line 123
    move-object v2, v1

    .line 124
    :goto_1
    if-ge v13, v4, :cond_b

    .line 125
    .line 126
    invoke-interface {v1, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v14

    .line 130
    check-cast v14, Lhd0;

    .line 131
    .line 132
    instance-of v15, v14, Lfd0;

    .line 133
    .line 134
    if-eqz v15, :cond_9

    .line 135
    .line 136
    move-object v15, v14

    .line 137
    check-cast v15, Lfd0;

    .line 138
    .line 139
    iget-object v7, v15, Lfd0;->a:Ljj;

    .line 140
    .line 141
    if-eqz v7, :cond_6

    .line 142
    .line 143
    iput-object v2, v11, Lkd0;->Y:Ljava/util/List;

    .line 144
    .line 145
    iput-object v10, v11, Lkd0;->Z:Lfd0;

    .line 146
    .line 147
    iput-object v12, v11, Lkd0;->a0:Lk01;

    .line 148
    .line 149
    iput-object v1, v11, Lkd0;->b0:Ljava/util/List;

    .line 150
    .line 151
    iput-object v15, v11, Lkd0;->c0:Lfd0;

    .line 152
    .line 153
    iput v13, v11, Lkd0;->d0:I

    .line 154
    .line 155
    iput v4, v11, Lkd0;->e0:I

    .line 156
    .line 157
    iput v9, v11, Lkd0;->h0:I

    .line 158
    .line 159
    invoke-virtual {v7}, Ljj;->h()Lkotlin/Unit;

    .line 160
    .line 161
    .line 162
    move-result-object v7

    .line 163
    if-ne v7, v3, :cond_5

    .line 164
    .line 165
    goto/16 :goto_6

    .line 166
    .line 167
    :cond_5
    move-object v15, v2

    .line 168
    move-object v2, v11

    .line 169
    move-object v11, v14

    .line 170
    move-object v14, v10

    .line 171
    move v10, v13

    .line 172
    move-object v13, v12

    .line 173
    move-object v12, v1

    .line 174
    :goto_2
    move-object/from16 v16, v14

    .line 175
    .line 176
    move-object v14, v11

    .line 177
    move-object v11, v12

    .line 178
    move-object v12, v13

    .line 179
    move-object/from16 v13, v16

    .line 180
    .line 181
    goto :goto_3

    .line 182
    :cond_6
    move v15, v13

    .line 183
    move-object v13, v10

    .line 184
    move v10, v15

    .line 185
    move-object v15, v2

    .line 186
    move-object v2, v11

    .line 187
    move-object v11, v1

    .line 188
    :goto_3
    check-cast v14, Lfd0;

    .line 189
    .line 190
    iget-object v1, v14, Lfd0;->b:Ljj;

    .line 191
    .line 192
    if-eqz v1, :cond_8

    .line 193
    .line 194
    iput-object v15, v2, Lkd0;->Y:Ljava/util/List;

    .line 195
    .line 196
    iput-object v13, v2, Lkd0;->Z:Lfd0;

    .line 197
    .line 198
    iput-object v12, v2, Lkd0;->a0:Lk01;

    .line 199
    .line 200
    iput-object v11, v2, Lkd0;->b0:Ljava/util/List;

    .line 201
    .line 202
    iput-object v8, v2, Lkd0;->c0:Lfd0;

    .line 203
    .line 204
    iput v10, v2, Lkd0;->d0:I

    .line 205
    .line 206
    iput v4, v2, Lkd0;->e0:I

    .line 207
    .line 208
    iput v6, v2, Lkd0;->h0:I

    .line 209
    .line 210
    invoke-virtual {v1}, Ljj;->h()Lkotlin/Unit;

    .line 211
    .line 212
    .line 213
    move-result-object v1

    .line 214
    if-ne v1, v3, :cond_7

    .line 215
    .line 216
    goto :goto_6

    .line 217
    :cond_7
    move-object v14, v15

    .line 218
    :goto_4
    move-object v15, v14

    .line 219
    :cond_8
    move-object v1, v13

    .line 220
    move v13, v10

    .line 221
    iget v7, v12, Lk01;->V:I

    .line 222
    .line 223
    add-int/2addr v7, v9

    .line 224
    iput v7, v12, Lk01;->V:I

    .line 225
    .line 226
    move-object v10, v1

    .line 227
    move v7, v9

    .line 228
    move-object v1, v11

    .line 229
    move-object v11, v2

    .line 230
    move-object v2, v15

    .line 231
    goto :goto_5

    .line 232
    :cond_9
    const/4 v7, 0x0

    .line 233
    :goto_5
    if-eqz v7, :cond_a

    .line 234
    .line 235
    invoke-interface {v1, v13}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 236
    .line 237
    .line 238
    add-int/lit8 v4, v4, -0x1

    .line 239
    .line 240
    goto :goto_1

    .line 241
    :cond_a
    add-int/lit8 v13, v13, 0x1

    .line 242
    .line 243
    goto :goto_1

    .line 244
    :cond_b
    iget-object v1, v10, Lfd0;->a:Ljj;

    .line 245
    .line 246
    if-eqz v1, :cond_d

    .line 247
    .line 248
    iput-object v2, v11, Lkd0;->Y:Ljava/util/List;

    .line 249
    .line 250
    iput-object v10, v11, Lkd0;->Z:Lfd0;

    .line 251
    .line 252
    iput-object v12, v11, Lkd0;->a0:Lk01;

    .line 253
    .line 254
    iput-object v8, v11, Lkd0;->b0:Ljava/util/List;

    .line 255
    .line 256
    iput-object v8, v11, Lkd0;->c0:Lfd0;

    .line 257
    .line 258
    iput v5, v11, Lkd0;->h0:I

    .line 259
    .line 260
    invoke-virtual {v1}, Ljj;->h()Lkotlin/Unit;

    .line 261
    .line 262
    .line 263
    move-result-object v1

    .line 264
    if-ne v1, v3, :cond_c

    .line 265
    .line 266
    :goto_6
    return-object v3

    .line 267
    :cond_c
    move-object v4, v10

    .line 268
    move-object v3, v12

    .line 269
    :goto_7
    move-object v12, v3

    .line 270
    move-object v10, v4

    .line 271
    :cond_d
    iget-object v1, v10, Lfd0;->b:Ljj;

    .line 272
    .line 273
    iput-object v1, v0, Lmd0;->n0:Ljj;

    .line 274
    .line 275
    invoke-virtual {v0}, Lmd0;->l()Z

    .line 276
    .line 277
    .line 278
    move-result v1

    .line 279
    if-nez v1, :cond_f

    .line 280
    .line 281
    iget-object v1, v0, Lmd0;->i0:Le11;

    .line 282
    .line 283
    if-eqz v1, :cond_e

    .line 284
    .line 285
    new-instance v3, Led0;

    .line 286
    .line 287
    invoke-direct {v3, v1}, Led0;-><init>(Le11;)V

    .line 288
    .line 289
    .line 290
    const/4 v1, 0x0

    .line 291
    invoke-interface {v2, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 292
    .line 293
    .line 294
    iget v1, v12, Lk01;->V:I

    .line 295
    .line 296
    if-ne v1, v9, :cond_e

    .line 297
    .line 298
    sget-object v1, Lad0;->b:Lad0;

    .line 299
    .line 300
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 301
    .line 302
    .line 303
    :cond_e
    iput-object v8, v0, Lmd0;->i0:Le11;

    .line 304
    .line 305
    :cond_f
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 306
    .line 307
    return-object v0
.end method

.method public final i(Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p2, Lld0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lld0;

    .line 7
    .line 8
    iget v1, v0, Lld0;->e0:I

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
    iput v1, v0, Lld0;->e0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lld0;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lld0;-><init>(Lmd0;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lld0;->c0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lld0;->e0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x3

    .line 35
    const/4 v5, 0x2

    .line 36
    const/4 v6, 0x0

    .line 37
    const/4 v7, 0x1

    .line 38
    if-eqz v2, :cond_4

    .line 39
    .line 40
    if-eq v2, v7, :cond_3

    .line 41
    .line 42
    if-eq v2, v5, :cond_2

    .line 43
    .line 44
    if-ne v2, v4, :cond_1

    .line 45
    .line 46
    iget p1, v0, Lld0;->b0:I

    .line 47
    .line 48
    iget v2, v0, Lld0;->a0:I

    .line 49
    .line 50
    iget-object v3, v0, Lld0;->Y:Ljava/util/List;

    .line 51
    .line 52
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    goto/16 :goto_8

    .line 56
    .line 57
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 58
    .line 59
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    return-object v6

    .line 63
    :cond_2
    iget p1, v0, Lld0;->b0:I

    .line 64
    .line 65
    iget v2, v0, Lld0;->a0:I

    .line 66
    .line 67
    iget-object v3, v0, Lld0;->Z:Lfd0;

    .line 68
    .line 69
    iget-object v8, v0, Lld0;->Y:Ljava/util/List;

    .line 70
    .line 71
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    goto/16 :goto_4

    .line 75
    .line 76
    :cond_3
    iget-object p1, v0, Lld0;->Y:Ljava/util/List;

    .line 77
    .line 78
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 79
    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_4
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 83
    .line 84
    .line 85
    iput-object v6, p0, Lmd0;->i0:Le11;

    .line 86
    .line 87
    sget-object p2, Lkz;->V:Lkz;

    .line 88
    .line 89
    iput-object p2, p0, Lmd0;->j0:Ljava/util/Map;

    .line 90
    .line 91
    iput-object p2, p0, Lmd0;->k0:Ljava/util/Map;

    .line 92
    .line 93
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    .line 94
    .line 95
    .line 96
    move-result p2

    .line 97
    move v2, v3

    .line 98
    :goto_1
    if-ge v2, p2, :cond_6

    .line 99
    .line 100
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v8

    .line 104
    check-cast v8, Lhd0;

    .line 105
    .line 106
    instance-of v8, v8, Lbd0;

    .line 107
    .line 108
    if-eqz v8, :cond_5

    .line 109
    .line 110
    invoke-virtual {p0, v6}, Lmd0;->a(Ljava/util/ArrayList;)V

    .line 111
    .line 112
    .line 113
    :cond_5
    add-int/lit8 v2, v2, 0x1

    .line 114
    .line 115
    goto :goto_1

    .line 116
    :cond_6
    iget-object p2, p0, Lmd0;->n0:Ljj;

    .line 117
    .line 118
    if-eqz p2, :cond_7

    .line 119
    .line 120
    iput-object p1, v0, Lld0;->Y:Ljava/util/List;

    .line 121
    .line 122
    iput v7, v0, Lld0;->e0:I

    .line 123
    .line 124
    invoke-virtual {p2}, Ljj;->h()Lkotlin/Unit;

    .line 125
    .line 126
    .line 127
    move-result-object p2

    .line 128
    if-ne p2, v1, :cond_7

    .line 129
    .line 130
    goto :goto_7

    .line 131
    :cond_7
    :goto_2
    iput-object v6, p0, Lmd0;->n0:Ljj;

    .line 132
    .line 133
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    .line 134
    .line 135
    .line 136
    move-result p2

    .line 137
    move-object v8, p1

    .line 138
    move p1, p2

    .line 139
    :goto_3
    if-ge v3, p1, :cond_c

    .line 140
    .line 141
    invoke-interface {v8, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object p2

    .line 145
    check-cast p2, Lhd0;

    .line 146
    .line 147
    instance-of v2, p2, Lfd0;

    .line 148
    .line 149
    if-eqz v2, :cond_b

    .line 150
    .line 151
    move-object v2, p2

    .line 152
    check-cast v2, Lfd0;

    .line 153
    .line 154
    iget-object v9, v2, Lfd0;->a:Ljj;

    .line 155
    .line 156
    if-eqz v9, :cond_9

    .line 157
    .line 158
    iput-object v8, v0, Lld0;->Y:Ljava/util/List;

    .line 159
    .line 160
    iput-object v2, v0, Lld0;->Z:Lfd0;

    .line 161
    .line 162
    iput v3, v0, Lld0;->a0:I

    .line 163
    .line 164
    iput p1, v0, Lld0;->b0:I

    .line 165
    .line 166
    iput v5, v0, Lld0;->e0:I

    .line 167
    .line 168
    invoke-virtual {v9}, Ljj;->h()Lkotlin/Unit;

    .line 169
    .line 170
    .line 171
    move-result-object v2

    .line 172
    if-ne v2, v1, :cond_8

    .line 173
    .line 174
    goto :goto_7

    .line 175
    :cond_8
    move v2, v3

    .line 176
    move-object v3, p2

    .line 177
    :goto_4
    move-object p2, v3

    .line 178
    :goto_5
    move-object v3, v8

    .line 179
    goto :goto_6

    .line 180
    :cond_9
    move v2, v3

    .line 181
    goto :goto_5

    .line 182
    :goto_6
    check-cast p2, Lfd0;

    .line 183
    .line 184
    iget-object p2, p2, Lfd0;->b:Ljj;

    .line 185
    .line 186
    if-eqz p2, :cond_a

    .line 187
    .line 188
    iput-object v3, v0, Lld0;->Y:Ljava/util/List;

    .line 189
    .line 190
    iput-object v6, v0, Lld0;->Z:Lfd0;

    .line 191
    .line 192
    iput v2, v0, Lld0;->a0:I

    .line 193
    .line 194
    iput p1, v0, Lld0;->b0:I

    .line 195
    .line 196
    iput v4, v0, Lld0;->e0:I

    .line 197
    .line 198
    invoke-virtual {p2}, Ljj;->h()Lkotlin/Unit;

    .line 199
    .line 200
    .line 201
    move-result-object p2

    .line 202
    if-ne p2, v1, :cond_a

    .line 203
    .line 204
    :goto_7
    return-object v1

    .line 205
    :cond_a
    :goto_8
    move-object v8, v3

    .line 206
    move v3, v2

    .line 207
    :cond_b
    add-int/2addr v3, v7

    .line 208
    goto :goto_3

    .line 209
    :cond_c
    invoke-interface {v8}, Ljava/util/List;->clear()V

    .line 210
    .line 211
    .line 212
    iget-object p0, p0, Lmd0;->a0:Lwo;

    .line 213
    .line 214
    invoke-static {p0}, Lu92;->b(Lup;)V

    .line 215
    .line 216
    .line 217
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 218
    .line 219
    return-object p0
.end method

.method public final j(Ljava/util/List;ILgd0;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lmd0;->i0:Le11;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    if-nez p2, :cond_0

    .line 6
    .line 7
    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    iget-object v1, p0, Lmd0;->h0:Lj5;

    .line 12
    .line 13
    invoke-virtual {v1}, Lj5;->b()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    const/4 v2, 0x0

    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    invoke-static {v0}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iget-object p3, p3, Lgd0;->a:Ljava/util/Map;

    .line 27
    .line 28
    invoke-virtual {p0, v2, v0, p3}, Lmd0;->b(ZLjava/util/List;Ljava/util/Map;)Z

    .line 29
    .line 30
    .line 31
    move-result p3

    .line 32
    if-eqz p3, :cond_1

    .line 33
    .line 34
    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_1
    if-lez p2, :cond_3

    .line 39
    .line 40
    add-int/lit8 p2, p2, -0x1

    .line 41
    .line 42
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object p3

    .line 46
    check-cast p3, Lhd0;

    .line 47
    .line 48
    instance-of p3, p3, Led0;

    .line 49
    .line 50
    if-eqz p3, :cond_2

    .line 51
    .line 52
    invoke-virtual {p0, p1, p2, v2}, Lmd0;->g(Ljava/util/List;IZ)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    :cond_2
    const-string p0, "Check failed."

    .line 57
    .line 58
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    :cond_3
    return-void
.end method

.method public final l()Z
    .locals 7

    .line 1
    iget-object v0, p0, Lmd0;->n0:Ljj;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-object v1, p0, Lmd0;->i0:Le11;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-static {v1}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    iget-object v4, p0, Lmd0;->j0:Ljava/util/Map;

    .line 14
    .line 15
    iget-object v5, p0, Lmd0;->l0:Ljava/util/Map;

    .line 16
    .line 17
    iget-object v6, p0, Lmd0;->m0:Ljava/util/List;

    .line 18
    .line 19
    const/4 v1, 0x1

    .line 20
    iget-object v3, p0, Lmd0;->W:Ljava/util/Map;

    .line 21
    .line 22
    invoke-virtual/range {v0 .. v6}, Ljj;->j(ZLjava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    const/4 p0, 0x0

    .line 32
    :goto_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 33
    .line 34
    invoke-static {p0, v0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    return p0

    .line 39
    :cond_1
    const/4 p0, 0x0

    .line 40
    return p0
.end method

.method public final n(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Lmd0;->h0:Lj5;

    .line 2
    .line 3
    iput p1, v0, Lj5;->a:I

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lmd0;->b0:Le8;

    .line 8
    .line 9
    sget-object p1, Lad0;->b:Lad0;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Le8;->g(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public final o(Ljj;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lmd0;->c0:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lmd0;->e0:Ljj;

    .line 5
    .line 6
    iput-object p1, p0, Lmd0;->e0:Ljj;

    .line 7
    .line 8
    iget-boolean v2, p0, Lmd0;->d0:Z

    .line 9
    .line 10
    if-eqz v2, :cond_1

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    iput-object v1, p0, Lmd0;->e0:Ljj;

    .line 14
    .line 15
    if-eqz p1, :cond_0

    .line 16
    .line 17
    iget-object p0, p0, Lmd0;->Z:Lup;

    .line 18
    .line 19
    new-instance v2, Ljd0;

    .line 20
    .line 21
    const/4 v3, 0x1

    .line 22
    invoke-direct {v2, p1, v1, v3}, Ljd0;-><init>(Ljj;Lkotlin/coroutines/Continuation;I)V

    .line 23
    .line 24
    .line 25
    const/4 p1, 0x3

    .line 26
    invoke-static {p0, v1, v1, v2, p1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    goto :goto_3

    .line 32
    :cond_0
    :goto_0
    monitor-exit v0

    .line 33
    return-void

    .line 34
    :cond_1
    if-ne v1, p1, :cond_2

    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_2
    :try_start_1
    iget-object v2, p0, Lmd0;->b0:Le8;

    .line 38
    .line 39
    new-instance v3, Lfd0;

    .line 40
    .line 41
    invoke-direct {v3, v1, p1}, Lfd0;-><init>(Ljj;Ljj;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v2, v3}, Le8;->g(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    :goto_1
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    .line 49
    monitor-exit v0

    .line 50
    if-nez p1, :cond_3

    .line 51
    .line 52
    iget-object p1, p0, Lmd0;->Y:Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 55
    .line 56
    .line 57
    move-result p1

    .line 58
    const/4 v0, 0x0

    .line 59
    :goto_2
    if-ge v0, p1, :cond_3

    .line 60
    .line 61
    iget-object v1, p0, Lmd0;->Y:Ljava/util/ArrayList;

    .line 62
    .line 63
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    check-cast v1, Lid0;

    .line 68
    .line 69
    invoke-interface {v1}, Lid0;->a()V

    .line 70
    .line 71
    .line 72
    add-int/lit8 v0, v0, 0x1

    .line 73
    .line 74
    goto :goto_2

    .line 75
    :cond_3
    return-void

    .line 76
    :goto_3
    monitor-exit v0

    .line 77
    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "GraphLoop("

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lmd0;->V:Ljf;

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const/16 p0, 0x29

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method
