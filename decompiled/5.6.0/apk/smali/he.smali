.class public final Lhe;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lje;


# instance fields
.field public final b:Lig;

.field public final c:Lo30;

.field public final d:Ly60;

.field public final e:Lfh1;

.field public final f:Lko0;

.field public final g:Lmo1;

.field public final h:Lqo1;

.field public final i:Lsb;


# direct methods
.method public constructor <init>(Lig;La00;Lo30;Ly60;Lbc1;Lfh1;Lko0;Lmo1;Lqo1;Lsb;Lik1;Lnk1;Lol1;)V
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
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-virtual {p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 23
    .line 24
    .line 25
    invoke-virtual {p9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    invoke-virtual {p10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    invoke-virtual {p11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    invoke-virtual {p12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-virtual {p13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object p1, p0, Lhe;->b:Lig;

    .line 44
    .line 45
    iput-object p3, p0, Lhe;->c:Lo30;

    .line 46
    .line 47
    iput-object p4, p0, Lhe;->d:Ly60;

    .line 48
    .line 49
    iput-object p6, p0, Lhe;->e:Lfh1;

    .line 50
    .line 51
    iput-object p7, p0, Lhe;->f:Lko0;

    .line 52
    .line 53
    iput-object p8, p0, Lhe;->g:Lmo1;

    .line 54
    .line 55
    iput-object p9, p0, Lhe;->h:Lqo1;

    .line 56
    .line 57
    iput-object p10, p0, Lhe;->i:Lsb;

    .line 58
    .line 59
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    iget-object p0, p0, Lhe;->h:Lqo1;

    .line 2
    .line 3
    invoke-interface {p0}, Lqo1;->a()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final b(Lv51;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lhe;->h:Lqo1;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Lqo1;->b(Lv51;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final c()Lio;
    .locals 5

    .line 1
    iget-object p0, p0, Lhe;->i:Lsb;

    .line 2
    .line 3
    iget-object p0, p0, Lsb;->a:Ltb;

    .line 4
    .line 5
    iget-object v0, p0, Ltb;->V:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v0

    .line 8
    :try_start_0
    iget-object p0, p0, Ltb;->X:Lv21;

    .line 9
    .line 10
    invoke-virtual {p0}, Lv21;->l()Lzc;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    new-instance v1, Lyc0;

    .line 15
    .line 16
    const/4 v2, 0x5

    .line 17
    invoke-direct {v1, v2}, Lyc0;-><init>(I)V

    .line 18
    .line 19
    .line 20
    new-instance v3, Lwj;

    .line 21
    .line 22
    const/4 v4, 0x0

    .line 23
    invoke-direct {v3, v4, v1, p0}, Lwj;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    invoke-interface {p0, v3}, Lio;->i(Lwj;)V

    .line 27
    .line 28
    .line 29
    new-instance p0, Lmr1;

    .line 30
    .line 31
    iget-object v1, v1, Lyc0;->W:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v1, Lzr0;

    .line 34
    .line 35
    invoke-static {v1}, Lhu0;->a(Lio;)Lhu0;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-direct {p0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    .line 42
    monitor-exit v0

    .line 43
    return-object p0

    .line 44
    :catchall_0
    move-exception p0

    .line 45
    monitor-exit v0

    .line 46
    throw p0
.end method

.method public final d(F)Lkn0;
    .locals 13

    .line 1
    iget-object p0, p0, Lhe;->g:Lmo1;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const/high16 v0, 0x3f800000    # 1.0f

    .line 7
    .line 8
    cmpl-float v1, p1, v0

    .line 9
    .line 10
    const/4 v2, 0x1

    .line 11
    if-gtz v1, :cond_5

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    cmpg-float v3, p1, v1

    .line 15
    .line 16
    if-gez v3, :cond_0

    .line 17
    .line 18
    goto :goto_3

    .line 19
    :cond_0
    new-instance v3, Loo1;

    .line 20
    .line 21
    iget v4, p0, Lmo1;->b:F

    .line 22
    .line 23
    iget v5, p0, Lmo1;->c:F

    .line 24
    .line 25
    sub-float v6, p1, v0

    .line 26
    .line 27
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    .line 28
    .line 29
    .line 30
    move-result v7

    .line 31
    float-to-double v7, v7

    .line 32
    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    .line 33
    .line 34
    .line 35
    move-result v6

    .line 36
    invoke-static {v6}, Ljava/lang/Math;->ulp(F)F

    .line 37
    .line 38
    .line 39
    move-result v6

    .line 40
    float-to-double v9, v6

    .line 41
    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    .line 42
    .line 43
    mul-double/2addr v9, v11

    .line 44
    cmpg-double v6, v7, v9

    .line 45
    .line 46
    if-gez v6, :cond_1

    .line 47
    .line 48
    :goto_0
    move v0, v5

    .line 49
    goto :goto_2

    .line 50
    :cond_1
    sub-float v1, p1, v1

    .line 51
    .line 52
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    .line 53
    .line 54
    .line 55
    move-result v6

    .line 56
    float-to-double v6, v6

    .line 57
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    invoke-static {v1}, Ljava/lang/Math;->ulp(F)F

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    float-to-double v8, v1

    .line 66
    mul-double/2addr v8, v11

    .line 67
    cmpg-double v1, v6, v8

    .line 68
    .line 69
    if-gez v1, :cond_2

    .line 70
    .line 71
    :goto_1
    move v0, v4

    .line 72
    goto :goto_2

    .line 73
    :cond_2
    div-float v1, v0, v5

    .line 74
    .line 75
    div-float v6, v0, v4

    .line 76
    .line 77
    sub-float v1, v6, v1

    .line 78
    .line 79
    mul-float/2addr v1, p1

    .line 80
    sub-float/2addr v6, v1

    .line 81
    div-float/2addr v0, v6

    .line 82
    cmpg-float v1, v0, v4

    .line 83
    .line 84
    if-gez v1, :cond_3

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_3
    cmpl-float v1, v0, v5

    .line 88
    .line 89
    if-lez v1, :cond_4

    .line 90
    .line 91
    goto :goto_0

    .line 92
    :cond_4
    :goto_2
    invoke-direct {v3, v0, v4, v5}, Loo1;-><init>(FFF)V

    .line 93
    .line 94
    .line 95
    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    iput-object p1, v3, Loo1;->d:Ljava/lang/Float;

    .line 100
    .line 101
    invoke-virtual {p0, v3, v2, v2}, Lmo1;->a(Loo1;ZZ)Lkn0;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    return-object p0

    .line 106
    :cond_5
    :goto_3
    new-instance p0, Ljava/lang/StringBuilder;

    .line 107
    .line 108
    const-string v0, "Requested linearZoom "

    .line 109
    .line 110
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 114
    .line 115
    .line 116
    const-string p1, " is not within valid range [0, 1]"

    .line 117
    .line 118
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 126
    .line 127
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    new-instance p0, Lwg0;

    .line 131
    .line 132
    invoke-direct {p0, v2, p1}, Lwg0;-><init>(ILjava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    return-object p0
.end method

.method public final e(Lio;)V
    .locals 7

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lhe;->i:Lsb;

    .line 5
    .line 6
    new-instance v0, Lyc0;

    .line 7
    .line 8
    const/4 v1, 0x5

    .line 9
    invoke-direct {v0, v1}, Lyc0;-><init>(I)V

    .line 10
    .line 11
    .line 12
    new-instance v1, Lwj;

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    invoke-direct {v1, v2, v0, p1}, Lwj;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    invoke-interface {p1, v1}, Lio;->i(Lwj;)V

    .line 19
    .line 20
    .line 21
    iget-object p1, v0, Lyc0;->W:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p1, Lzr0;

    .line 24
    .line 25
    invoke-static {p1}, Lhu0;->a(Lio;)Lhu0;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lsb;->a:Ltb;

    .line 33
    .line 34
    iget-object v1, v0, Ltb;->V:Ljava/lang/Object;

    .line 35
    .line 36
    monitor-enter v1

    .line 37
    :try_start_0
    invoke-interface {p1}, Lio;->e()Ljava/util/Set;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-eqz v3, :cond_0

    .line 50
    .line 51
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    check-cast v3, Lf7;

    .line 56
    .line 57
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    iget-object v4, v0, Ltb;->X:Lv21;

    .line 61
    .line 62
    iget-object v4, v4, Lv21;->W:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast v4, Lzr0;

    .line 65
    .line 66
    sget-object v5, Lho;->ALWAYS_OVERRIDE:Lho;

    .line 67
    .line 68
    invoke-interface {p1, v3}, Lio;->f(Lf7;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v6

    .line 72
    invoke-virtual {v4, v3, v5, v6}, Lzr0;->r(Lf7;Lho;Ljava/lang/Object;)V

    .line 73
    .line 74
    .line 75
    goto :goto_0

    .line 76
    :catchall_0
    move-exception p0

    .line 77
    goto :goto_1

    .line 78
    :cond_0
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    .line 80
    monitor-exit v1

    .line 81
    const-string p1, "addCaptureRequestOptions"

    .line 82
    .line 83
    iget-object v0, p0, Lsb;->a:Ltb;

    .line 84
    .line 85
    iget-object p0, p0, Lsb;->d:Lkj1;

    .line 86
    .line 87
    const/4 v1, 0x1

    .line 88
    invoke-virtual {v0, p0, v1}, Ltb;->a(Lkj1;Z)Lzm;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-static {p0, p1}, Lh92;->a(Lzm;Ljava/lang/String;)Lib;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    invoke-static {p0}, Lct1;->d(Lkn0;)Lkn0;

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :goto_1
    monitor-exit v1

    .line 101
    throw p0
.end method

.method public final f()V
    .locals 3

    .line 1
    iget-object p0, p0, Lhe;->i:Lsb;

    .line 2
    .line 3
    iget-object v0, p0, Lsb;->a:Ltb;

    .line 4
    .line 5
    iget-object v1, v0, Ltb;->V:Ljava/lang/Object;

    .line 6
    .line 7
    monitor-enter v1

    .line 8
    :try_start_0
    new-instance v2, Lv21;

    .line 9
    .line 10
    invoke-direct {v2}, Lv21;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object v2, v0, Ltb;->X:Lv21;

    .line 14
    .line 15
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    .line 17
    monitor-exit v1

    .line 18
    const-string v0, "clearCaptureRequestOptions"

    .line 19
    .line 20
    iget-object v1, p0, Lsb;->a:Ltb;

    .line 21
    .line 22
    iget-object p0, p0, Lsb;->d:Lkj1;

    .line 23
    .line 24
    const/4 v2, 0x1

    .line 25
    invoke-virtual {v1, p0, v2}, Ltb;->a(Lkj1;Z)Lzm;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-static {p0, v0}, Lh92;->a(Lzm;Ljava/lang/String;)Lib;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {p0}, Lct1;->d(Lkn0;)Lkn0;

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :catchall_0
    move-exception p0

    .line 38
    monitor-exit v1

    .line 39
    throw p0
.end method

.method public final g(F)Lkn0;
    .locals 4

    .line 1
    iget-object p0, p0, Lhe;->g:Lmo1;

    .line 2
    .line 3
    iget v0, p0, Lmo1;->b:F

    .line 4
    .line 5
    iget v1, p0, Lmo1;->c:F

    .line 6
    .line 7
    cmpl-float v2, p1, v1

    .line 8
    .line 9
    const/4 v3, 0x1

    .line 10
    if-gtz v2, :cond_1

    .line 11
    .line 12
    cmpg-float v2, p1, v0

    .line 13
    .line 14
    if-gez v2, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    new-instance v2, Loo1;

    .line 18
    .line 19
    invoke-direct {v2, p1, v0, v1}, Loo1;-><init>(FFF)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, v2, v3, v3}, Lmo1;->a(Loo1;ZZ)Lkn0;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :cond_1
    :goto_0
    new-instance p0, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    const-string v2, "Requested zoomRatio "

    .line 30
    .line 31
    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    const-string p1, " is not within valid range ["

    .line 38
    .line 39
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    const-string p1, ", "

    .line 46
    .line 47
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 48
    .line 49
    .line 50
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const/16 p1, 0x5d

    .line 54
    .line 55
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 63
    .line 64
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    new-instance p0, Lwg0;

    .line 68
    .line 69
    invoke-direct {p0, v3, p1}, Lwg0;-><init>(ILjava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    return-object p0
.end method

.method public final h(Lv60;)Lkn0;
    .locals 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v3, v0, Lhe;->d:Ly60;

    .line 6
    .line 7
    iget-object v0, v3, Ly60;->d:Lnk1;

    .line 8
    .line 9
    iget-object v2, v3, Ly60;->j:Ljava/lang/Integer;

    .line 10
    .line 11
    iget-object v4, v3, Ly60;->i:Ljava/lang/Integer;

    .line 12
    .line 13
    const-string v5, "Cancelled by another startFocusAndMetering()"

    .line 14
    .line 15
    iget-object v6, v3, Ly60;->h:Ljava/lang/Integer;

    .line 16
    .line 17
    iget-object v7, v3, Ly60;->e:Lko1;

    .line 18
    .line 19
    const-string v8, "CXCP"

    .line 20
    .line 21
    new-instance v9, Lzm;

    .line 22
    .line 23
    invoke-direct {v9}, Lzm;-><init>()V

    .line 24
    .line 25
    .line 26
    iget-object v10, v3, Ly60;->f:Lkj1;

    .line 27
    .line 28
    if-eqz v10, :cond_18

    .line 29
    .line 30
    iget-object v11, v3, Ly60;->p:Lib1;

    .line 31
    .line 32
    const/4 v12, 0x0

    .line 33
    if-eqz v11, :cond_0

    .line 34
    .line 35
    invoke-virtual {v11, v12}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 36
    .line 37
    .line 38
    :cond_0
    iget-object v11, v3, Ly60;->q:Lib1;

    .line 39
    .line 40
    if-eqz v11, :cond_1

    .line 41
    .line 42
    invoke-virtual {v11, v12}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 43
    .line 44
    .line 45
    :cond_1
    iget-object v11, v3, Ly60;->o:Lzm;

    .line 46
    .line 47
    if-eqz v11, :cond_2

    .line 48
    .line 49
    invoke-static {v11, v5}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    :cond_2
    iget-object v11, v3, Ly60;->n:Lzm;

    .line 53
    .line 54
    if-eqz v11, :cond_3

    .line 55
    .line 56
    invoke-static {v11, v5}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    :cond_3
    iput-object v9, v3, Ly60;->n:Lzm;

    .line 60
    .line 61
    iget-object v5, v1, Lv60;->c:Ljava/lang/Object;

    .line 62
    .line 63
    move-object v13, v5

    .line 64
    check-cast v13, Ljava/util/List;

    .line 65
    .line 66
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 70
    .line 71
    .line 72
    move-result v14

    .line 73
    invoke-interface {v7}, Lko1;->f()Landroid/graphics/Rect;

    .line 74
    .line 75
    .line 76
    move-result-object v15

    .line 77
    invoke-virtual {v3}, Ly60;->c()Landroid/util/Rational;

    .line 78
    .line 79
    .line 80
    move-result-object v16

    .line 81
    const/16 v17, 0x2

    .line 82
    .line 83
    iget-object v5, v3, Ly60;->b:Lbj2;

    .line 84
    .line 85
    move-object/from16 v18, v5

    .line 86
    .line 87
    invoke-static/range {v13 .. v18}, Lid2;->a(Ljava/util/List;ILandroid/graphics/Rect;Landroid/util/Rational;ILbj2;)Ljava/util/List;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    iget-object v11, v1, Lv60;->b:Ljava/lang/Object;

    .line 92
    .line 93
    move-object v13, v11

    .line 94
    check-cast v13, Ljava/util/List;

    .line 95
    .line 96
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 97
    .line 98
    .line 99
    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    .line 100
    .line 101
    .line 102
    move-result v14

    .line 103
    invoke-interface {v7}, Lko1;->f()Landroid/graphics/Rect;

    .line 104
    .line 105
    .line 106
    move-result-object v15

    .line 107
    invoke-virtual {v3}, Ly60;->c()Landroid/util/Rational;

    .line 108
    .line 109
    .line 110
    move-result-object v16

    .line 111
    const/16 v17, 0x1

    .line 112
    .line 113
    iget-object v11, v3, Ly60;->b:Lbj2;

    .line 114
    .line 115
    move-object/from16 v18, v11

    .line 116
    .line 117
    invoke-static/range {v13 .. v18}, Lid2;->a(Ljava/util/List;ILandroid/graphics/Rect;Landroid/util/Rational;ILbj2;)Ljava/util/List;

    .line 118
    .line 119
    .line 120
    move-result-object v18

    .line 121
    iget-object v11, v1, Lv60;->d:Ljava/lang/Object;

    .line 122
    .line 123
    move-object/from16 v19, v11

    .line 124
    .line 125
    check-cast v19, Ljava/util/List;

    .line 126
    .line 127
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    .line 131
    .line 132
    .line 133
    move-result v20

    .line 134
    invoke-interface {v7}, Lko1;->f()Landroid/graphics/Rect;

    .line 135
    .line 136
    .line 137
    move-result-object v21

    .line 138
    invoke-virtual {v3}, Ly60;->c()Landroid/util/Rational;

    .line 139
    .line 140
    .line 141
    move-result-object v22

    .line 142
    const/16 v23, 0x4

    .line 143
    .line 144
    iget-object v7, v3, Ly60;->b:Lbj2;

    .line 145
    .line 146
    move-object/from16 v24, v7

    .line 147
    .line 148
    invoke-static/range {v19 .. v24}, Lid2;->a(Ljava/util/List;ILandroid/graphics/Rect;Landroid/util/Rational;ILbj2;)Ljava/util/List;

    .line 149
    .line 150
    .line 151
    move-result-object v7

    .line 152
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    .line 153
    .line 154
    .line 155
    move-result v11

    .line 156
    if-eqz v11, :cond_4

    .line 157
    .line 158
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->isEmpty()Z

    .line 159
    .line 160
    .line 161
    move-result v11

    .line 162
    if-eqz v11, :cond_4

    .line 163
    .line 164
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    .line 165
    .line 166
    .line 167
    move-result v11

    .line 168
    if-eqz v11, :cond_4

    .line 169
    .line 170
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 171
    .line 172
    const-string v1, "None of the specified AF/AE/AWB MeteringPoints is supported on this camera."

    .line 173
    .line 174
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v9, v0}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 178
    .line 179
    .line 180
    const-string v0, "Deferred.asListenableFuture"

    .line 181
    .line 182
    invoke-static {v9, v0}, Lh92;->a(Lzm;Ljava/lang/String;)Lib;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    goto/16 :goto_b

    .line 187
    .line 188
    :cond_4
    invoke-interface/range {v18 .. v18}, Ljava/util/Collection;->isEmpty()Z

    .line 189
    .line 190
    .line 191
    move-result v11

    .line 192
    const/4 v13, 0x1

    .line 193
    if-nez v11, :cond_5

    .line 194
    .line 195
    iget-object v11, v3, Ly60;->c:Lpb1;

    .line 196
    .line 197
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 198
    .line 199
    .line 200
    move-result-object v14

    .line 201
    iget-object v15, v11, Lpb1;->d:Ljava/lang/Object;

    .line 202
    .line 203
    monitor-enter v15

    .line 204
    :try_start_0
    iput-object v14, v11, Lpb1;->l:Ljava/lang/Integer;

    .line 205
    .line 206
    sget-object v14, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 207
    .line 208
    monitor-exit v15

    .line 209
    invoke-virtual {v11}, Lpb1;->f()Lzm;

    .line 210
    .line 211
    .line 212
    goto :goto_0

    .line 213
    :catchall_0
    move-exception v0

    .line 214
    monitor-exit v15

    .line 215
    throw v0

    .line 216
    :cond_5
    :goto_0
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 217
    .line 218
    .line 219
    move-result v4

    .line 220
    if-lez v4, :cond_7

    .line 221
    .line 222
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    .line 223
    .line 224
    .line 225
    move-result v4

    .line 226
    if-eqz v4, :cond_6

    .line 227
    .line 228
    sget-object v4, Lcf;->a:[Landroid/hardware/camera2/params/MeteringRectangle;

    .line 229
    .line 230
    invoke-static {v4}, La5;->k([Ljava/lang/Object;)Ljava/util/List;

    .line 231
    .line 232
    .line 233
    move-result-object v5

    .line 234
    :cond_6
    move-object v11, v5

    .line 235
    goto :goto_1

    .line 236
    :cond_7
    move-object v11, v12

    .line 237
    :goto_1
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 238
    .line 239
    .line 240
    move-result v4

    .line 241
    if-lez v4, :cond_9

    .line 242
    .line 243
    invoke-interface/range {v18 .. v18}, Ljava/util/Collection;->isEmpty()Z

    .line 244
    .line 245
    .line 246
    move-result v4

    .line 247
    if-eqz v4, :cond_8

    .line 248
    .line 249
    sget-object v4, Lcf;->a:[Landroid/hardware/camera2/params/MeteringRectangle;

    .line 250
    .line 251
    invoke-static {v4}, La5;->k([Ljava/lang/Object;)Ljava/util/List;

    .line 252
    .line 253
    .line 254
    move-result-object v4

    .line 255
    goto :goto_2

    .line 256
    :cond_8
    move-object/from16 v4, v18

    .line 257
    .line 258
    goto :goto_2

    .line 259
    :cond_9
    move-object v4, v12

    .line 260
    :goto_2
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 261
    .line 262
    .line 263
    move-result v2

    .line 264
    if-lez v2, :cond_a

    .line 265
    .line 266
    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    .line 267
    .line 268
    .line 269
    move-result v2

    .line 270
    if-eqz v2, :cond_b

    .line 271
    .line 272
    sget-object v2, Lcf;->a:[Landroid/hardware/camera2/params/MeteringRectangle;

    .line 273
    .line 274
    invoke-static {v2}, La5;->k([Ljava/lang/Object;)Ljava/util/List;

    .line 275
    .line 276
    .line 277
    move-result-object v7

    .line 278
    goto :goto_3

    .line 279
    :cond_a
    move-object v7, v12

    .line 280
    :cond_b
    :goto_3
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->isEmpty()Z

    .line 281
    .line 282
    .line 283
    move-result v2

    .line 284
    const-wide/16 v19, 0x0

    .line 285
    .line 286
    if-nez v2, :cond_c

    .line 287
    .line 288
    iget-boolean v2, v3, Ly60;->k:Z

    .line 289
    .line 290
    if-nez v2, :cond_d

    .line 291
    .line 292
    :cond_c
    move v2, v13

    .line 293
    move-object v13, v7

    .line 294
    move-object v7, v12

    .line 295
    move-object v12, v4

    .line 296
    goto/16 :goto_8

    .line 297
    .line 298
    :cond_d
    iget-wide v14, v1, Lv60;->a:J

    .line 299
    .line 300
    cmp-long v2, v14, v19

    .line 301
    .line 302
    const-wide/16 v16, 0x1388

    .line 303
    .line 304
    if-lez v2, :cond_e

    .line 305
    .line 306
    cmp-long v2, v14, v16

    .line 307
    .line 308
    if-gez v2, :cond_e

    .line 309
    .line 310
    goto :goto_4

    .line 311
    :cond_e
    move-wide/from16 v14, v16

    .line 312
    .line 313
    :goto_4
    invoke-static {v8}, Lnf2;->e(Ljava/lang/String;)Z

    .line 314
    .line 315
    .line 316
    move-result v2

    .line 317
    if-eqz v2, :cond_f

    .line 318
    .line 319
    const-string v2, "startFocusAndMetering: updating 3A regions & triggering AF"

    .line 320
    .line 321
    invoke-static {v8, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 322
    .line 323
    .line 324
    :cond_f
    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    .line 325
    .line 326
    .line 327
    move-result v2

    .line 328
    if-lez v2, :cond_10

    .line 329
    .line 330
    new-instance v2, Lxn0;

    .line 331
    .line 332
    invoke-direct {v2, v13}, Lxn0;-><init>(I)V

    .line 333
    .line 334
    .line 335
    goto :goto_5

    .line 336
    :cond_10
    move-object v2, v12

    .line 337
    :goto_5
    sget-object v5, Lz1;->b:Ljava/util/List;

    .line 338
    .line 339
    iget-object v5, v3, Ly60;->l:Ljava/util/ArrayList;

    .line 340
    .line 341
    const/4 v6, 0x0

    .line 342
    if-nez v5, :cond_11

    .line 343
    .line 344
    goto :goto_7

    .line 345
    :cond_11
    new-instance v8, Lz1;

    .line 346
    .line 347
    invoke-direct {v8, v13}, Lz1;-><init>(I)V

    .line 348
    .line 349
    .line 350
    invoke-interface {v5, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 351
    .line 352
    .line 353
    move-result v8

    .line 354
    if-eqz v8, :cond_12

    .line 355
    .line 356
    :goto_6
    move v6, v13

    .line 357
    goto :goto_7

    .line 358
    :cond_12
    new-instance v8, Lz1;

    .line 359
    .line 360
    invoke-direct {v8, v13}, Lz1;-><init>(I)V

    .line 361
    .line 362
    .line 363
    invoke-interface {v5, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 364
    .line 365
    .line 366
    move-result v5

    .line 367
    if-eqz v5, :cond_13

    .line 368
    .line 369
    goto :goto_6

    .line 370
    :cond_13
    :goto_7
    new-instance v5, Lz1;

    .line 371
    .line 372
    invoke-direct {v5, v6}, Lz1;-><init>(I)V

    .line 373
    .line 374
    .line 375
    sget-object v6, Ljava/util/concurrent/TimeUnit;->NANOSECONDS:Ljava/util/concurrent/TimeUnit;

    .line 376
    .line 377
    sget-object v8, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 378
    .line 379
    invoke-virtual {v6, v14, v15, v8}, Ljava/util/concurrent/TimeUnit;->convert(JLjava/util/concurrent/TimeUnit;)J

    .line 380
    .line 381
    .line 382
    move-result-wide v16

    .line 383
    move-object v14, v2

    .line 384
    move-object v15, v5

    .line 385
    move v2, v13

    .line 386
    move-object v13, v7

    .line 387
    move-object v7, v12

    .line 388
    move-object v12, v4

    .line 389
    invoke-interface/range {v10 .. v17}, Lkj1;->c(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;J)Lov;

    .line 390
    .line 391
    .line 392
    move-result-object v4

    .line 393
    goto :goto_9

    .line 394
    :goto_8
    invoke-static {v8}, Lnf2;->e(Ljava/lang/String;)Z

    .line 395
    .line 396
    .line 397
    move-result v4

    .line 398
    if-eqz v4, :cond_14

    .line 399
    .line 400
    const-string v4, "startFocusAndMetering: updating 3A regions only"

    .line 401
    .line 402
    invoke-static {v8, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    .line 404
    .line 405
    :cond_14
    invoke-interface {v10, v11, v12, v13}, Lkj1;->e(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lov;

    .line 406
    .line 407
    .line 408
    move-result-object v4

    .line 409
    :goto_9
    invoke-interface/range {v18 .. v18}, Ljava/util/Collection;->isEmpty()Z

    .line 410
    .line 411
    .line 412
    move-result v5

    .line 413
    xor-int/2addr v5, v2

    .line 414
    new-instance v6, Lw60;

    .line 415
    .line 416
    invoke-direct {v6, v9, v4, v3, v5}, Lw60;-><init>(Lzm;Lov;Ly60;Z)V

    .line 417
    .line 418
    .line 419
    check-cast v4, Lej0;

    .line 420
    .line 421
    invoke-virtual {v4, v6}, Lej0;->t(Ll90;)Ljx;

    .line 422
    .line 423
    .line 424
    iget-object v4, v3, Ly60;->p:Lib1;

    .line 425
    .line 426
    if-eqz v4, :cond_15

    .line 427
    .line 428
    invoke-virtual {v4, v7}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 429
    .line 430
    .line 431
    :cond_15
    iget-object v4, v0, Lnk1;->e:Lwo;

    .line 432
    .line 433
    new-instance v5, Lqb;

    .line 434
    .line 435
    invoke-direct {v5, v9, v7, v2}, Lqb;-><init>(Lzm;Lkotlin/coroutines/Continuation;I)V

    .line 436
    .line 437
    .line 438
    const/4 v8, 0x3

    .line 439
    invoke-static {v4, v7, v7, v5, v8}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 440
    .line 441
    .line 442
    move-result-object v2

    .line 443
    iput-object v2, v3, Ly60;->p:Lib1;

    .line 444
    .line 445
    iget-wide v1, v1, Lv60;->a:J

    .line 446
    .line 447
    cmp-long v4, v1, v19

    .line 448
    .line 449
    if-lez v4, :cond_17

    .line 450
    .line 451
    iget-object v4, v3, Ly60;->q:Lib1;

    .line 452
    .line 453
    if-eqz v4, :cond_16

    .line 454
    .line 455
    invoke-virtual {v4, v7}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 456
    .line 457
    .line 458
    :cond_16
    iget-object v11, v0, Lnk1;->e:Lwo;

    .line 459
    .line 460
    new-instance v0, Lx60;

    .line 461
    .line 462
    const/4 v6, 0x0

    .line 463
    move-object v5, v9

    .line 464
    move-object v4, v10

    .line 465
    invoke-direct/range {v0 .. v6}, Lx60;-><init>(JLy60;Lkj1;Lzm;Lkotlin/coroutines/Continuation;)V

    .line 466
    .line 467
    .line 468
    invoke-static {v11, v7, v7, v0, v8}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 469
    .line 470
    .line 471
    move-result-object v0

    .line 472
    iput-object v0, v3, Ly60;->q:Lib1;

    .line 473
    .line 474
    goto :goto_a

    .line 475
    :cond_17
    move-object v5, v9

    .line 476
    goto :goto_a

    .line 477
    :cond_18
    move-object v5, v9

    .line 478
    const-string v0, "Camera is not active."

    .line 479
    .line 480
    invoke-static {v5, v0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 481
    .line 482
    .line 483
    :goto_a
    const-string v0, "Deferred.asListenableFuture"

    .line 484
    .line 485
    invoke-static {v5, v0}, Lh92;->a(Lzm;Ljava/lang/String;)Lib;

    .line 486
    .line 487
    .line 488
    move-result-object v0

    .line 489
    :goto_b
    invoke-static {v0}, Lct1;->d(Lkn0;)Lkn0;

    .line 490
    .line 491
    .line 492
    move-result-object v0

    .line 493
    return-object v0
.end method

.method public final i(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lhe;->c:Lo30;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, p1, v1}, Lo30;->c(IZ)Lzm;

    .line 5
    .line 6
    .line 7
    if-eq p1, v1, :cond_1

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 v1, 0x0

    .line 13
    :cond_1
    :goto_0
    iget-object p0, p0, Lhe;->h:Lqo1;

    .line 14
    .line 15
    invoke-interface {p0, v1}, Lqo1;->c(Z)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final j(Lo41;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lhe;->c:Lo30;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final k(Z)Lkn0;
    .locals 3

    .line 1
    sget-object v0, Lcg;->g:Lbg;

    .line 2
    .line 3
    iget-object v1, p0, Lhe;->b:Lig;

    .line 4
    .line 5
    iget-object v1, v1, Lig;->b:Lcg;

    .line 6
    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->CONTROL_AE_AVAILABLE_MODES:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    check-cast v1, Lfc;

    .line 19
    .line 20
    invoke-virtual {v1, v0}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, [I

    .line 25
    .line 26
    const/4 v1, 0x6

    .line 27
    if-nez v0, :cond_0

    .line 28
    .line 29
    const/4 v0, 0x0

    .line 30
    goto :goto_0

    .line 31
    :cond_0
    invoke-static {v1, v0}, La5;->c(I[I)Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    :goto_0
    if-eqz v0, :cond_3

    .line 36
    .line 37
    iget-object v0, p0, Lhe;->f:Lko0;

    .line 38
    .line 39
    iget-object v0, v0, Lko0;->f:Lyr0;

    .line 40
    .line 41
    invoke-virtual {v0}, Lyr0;->d()Ljava/lang/Object;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    check-cast v0, Ljava/lang/Integer;

    .line 46
    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    const/4 v2, -0x1

    .line 55
    if-eq v0, v2, :cond_3

    .line 56
    .line 57
    :goto_1
    const-string p0, "CXCP"

    .line 58
    .line 59
    invoke-static {p0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 60
    .line 61
    .line 62
    move-result p1

    .line 63
    if-eqz p1, :cond_2

    .line 64
    .line 65
    const-string p1, "Unable to enable/disable torch when low-light boost is on."

    .line 66
    .line 67
    invoke-static {p0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 71
    .line 72
    const-string p1, "Torch can not be enabled/disable when low-light boost is on!"

    .line 73
    .line 74
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    new-instance p1, Lwg0;

    .line 78
    .line 79
    const/4 v0, 0x1

    .line 80
    invoke-direct {p1, v0, p0}, Lwg0;-><init>(ILjava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    return-object p1

    .line 84
    :cond_3
    iget-object p0, p0, Lhe;->e:Lfh1;

    .line 85
    .line 86
    invoke-static {p0, p1, v1}, Lfh1;->a(Lfh1;ZI)Lzm;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    const-string p1, "Deferred.asListenableFuture"

    .line 91
    .line 92
    invoke-static {p0, p1}, Lh92;->a(Lzm;Ljava/lang/String;)Lib;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    new-instance p1, Lma0;

    .line 97
    .line 98
    invoke-direct {p1, p0}, Lma0;-><init>(Lkn0;)V

    .line 99
    .line 100
    .line 101
    new-instance p0, Lb5;

    .line 102
    .line 103
    invoke-direct {p0, v1}, Lb5;-><init>(I)V

    .line 104
    .line 105
    .line 106
    invoke-static {}, Lxw;->a()Lxw;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    new-instance v1, Lmr1;

    .line 111
    .line 112
    const/16 v2, 0xb

    .line 113
    .line 114
    invoke-direct {v1, v2, p0}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    invoke-static {p1, v1, v0}, Lct1;->f(Lkn0;Lh5;Ljava/util/concurrent/Executor;)Ljk;

    .line 118
    .line 119
    .line 120
    move-result-object p0

    .line 121
    invoke-static {p0}, Lct1;->d(Lkn0;)Lkn0;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    return-object p0
.end method
