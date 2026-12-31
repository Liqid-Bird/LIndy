.class public final Le8;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lly0;
.implements Lb51;


# instance fields
.field public V:Ljava/lang/Object;

.field public W:Ljava/lang/Object;

.field public X:Ljava/lang/Object;

.field public Y:Ljava/lang/Object;

.field public Z:Ljava/lang/Object;


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 5

    .line 1
    invoke-static {p1}, Lf0;->w(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Le8;->Y:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast p1, Lx0;

    .line 7
    .line 8
    iget-object v0, p0, Le8;->Z:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Le60;

    .line 11
    .line 12
    const-string v1, "FlutterSecureStorage"

    .line 13
    .line 14
    :try_start_0
    const-string v2, "Step 5/6: Initializing current biometric cipher..."

    .line 15
    .line 16
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    iget-object v2, v0, Le60;->e:Lec1;

    .line 20
    .line 21
    iget-object v3, v0, Le60;->b:Landroid/content/Context;

    .line 22
    .line 23
    iget-object v4, p0, Le8;->V:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v4, Ljavax/crypto/Cipher;

    .line 26
    .line 27
    invoke-virtual {v2, v3, v4}, Lec1;->d(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    const-string v3, "Step 6/6: Encrypting all data with current biometric cipher..."

    .line 32
    .line 33
    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    iget-object v3, p0, Le8;->W:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v3, Ljava/util/HashMap;

    .line 39
    .line 40
    iget-object p0, p0, Le8;->X:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast p0, Landroid/content/SharedPreferences;

    .line 43
    .line 44
    invoke-static {v3, p0, v2}, Le60;->f(Ljava/util/HashMap;Landroid/content/SharedPreferences;Lgc1;)V

    .line 45
    .line 46
    .line 47
    iput-object v2, v0, Le60;->d:Lgc1;

    .line 48
    .line 49
    const-string p0, "Non-biometric\u2192Biometric migration completed! Data now requires biometric authentication."

    .line 50
    .line 51
    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 52
    .line 53
    .line 54
    const/4 p0, 0x0

    .line 55
    invoke-virtual {p1, p0}, Lx0;->a(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :catch_0
    move-exception p0

    .line 60
    const-string v0, "Failed to complete migration after authentication"

    .line 61
    .line 62
    invoke-static {v1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 63
    .line 64
    .line 65
    invoke-virtual {p1, p0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 66
    .line 67
    .line 68
    return-void
.end method

.method public b()Lf8;
    .locals 8

    .line 1
    iget-object v0, p0, Le8;->V:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lnv;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const-string v0, " surface"

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const-string v0, ""

    .line 11
    .line 12
    :goto_0
    iget-object v1, p0, Le8;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Ljava/util/List;

    .line 15
    .line 16
    if-nez v1, :cond_1

    .line 17
    .line 18
    const-string v1, " sharedSurfaces"

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    :cond_1
    iget-object v1, p0, Le8;->X:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v1, Ljava/lang/Integer;

    .line 27
    .line 28
    if-nez v1, :cond_2

    .line 29
    .line 30
    const-string v1, " mirrorMode"

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    :cond_2
    iget-object v1, p0, Le8;->Y:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v1, Ljava/lang/Integer;

    .line 39
    .line 40
    if-nez v1, :cond_3

    .line 41
    .line 42
    const-string v1, " surfaceGroupId"

    .line 43
    .line 44
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    :cond_3
    iget-object v1, p0, Le8;->Z:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast v1, Lay;

    .line 51
    .line 52
    if-nez v1, :cond_4

    .line 53
    .line 54
    const-string v1, " dynamicRange"

    .line 55
    .line 56
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    :cond_4
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    if-eqz v1, :cond_5

    .line 65
    .line 66
    new-instance v2, Lf8;

    .line 67
    .line 68
    iget-object v0, p0, Le8;->V:Ljava/lang/Object;

    .line 69
    .line 70
    move-object v3, v0

    .line 71
    check-cast v3, Lnv;

    .line 72
    .line 73
    iget-object v0, p0, Le8;->W:Ljava/lang/Object;

    .line 74
    .line 75
    move-object v4, v0

    .line 76
    check-cast v4, Ljava/util/List;

    .line 77
    .line 78
    iget-object v0, p0, Le8;->X:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v0, Ljava/lang/Integer;

    .line 81
    .line 82
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 83
    .line 84
    .line 85
    move-result v5

    .line 86
    iget-object v0, p0, Le8;->Y:Ljava/lang/Object;

    .line 87
    .line 88
    check-cast v0, Ljava/lang/Integer;

    .line 89
    .line 90
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 91
    .line 92
    .line 93
    move-result v6

    .line 94
    iget-object p0, p0, Le8;->Z:Ljava/lang/Object;

    .line 95
    .line 96
    move-object v7, p0

    .line 97
    check-cast v7, Lay;

    .line 98
    .line 99
    invoke-direct/range {v2 .. v7}, Lf8;-><init>(Lnv;Ljava/util/List;IILay;)V

    .line 100
    .line 101
    .line 102
    return-object v2

    .line 103
    :cond_5
    const-string p0, "Missing required properties:"

    .line 104
    .line 105
    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    const/4 p0, 0x0

    .line 113
    return-object p0
.end method

.method public c(Lae;Ljava/util/Map;Ljava/util/Map;)Lmc;
    .locals 8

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
    new-instance v0, Lmc;

    .line 11
    .line 12
    iget-object v1, p0, Le8;->V:Ljava/lang/Object;

    .line 13
    .line 14
    move-object v2, v1

    .line 15
    check-cast v2, Log1;

    .line 16
    .line 17
    iget-object v1, p0, Le8;->W:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v1, Lbf;

    .line 20
    .line 21
    iget-object v3, p0, Le8;->X:Ljava/lang/Object;

    .line 22
    .line 23
    move-object v5, v3

    .line 24
    check-cast v5, Lnc1;

    .line 25
    .line 26
    iget-object v3, p0, Le8;->Z:Ljava/lang/Object;

    .line 27
    .line 28
    move-object v6, v3

    .line 29
    check-cast v6, Lwc1;

    .line 30
    .line 31
    iget-object p0, p0, Le8;->Y:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast p0, Ldd;

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    iget-object v3, p0, Ldd;->b:Lwc1;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    sget-object v3, Lcg;->g:Lbg;

    .line 44
    .line 45
    iget-object p0, p0, Ldd;->a:Lbd;

    .line 46
    .line 47
    iget-object v1, v1, Lbf;->a:Ljava/lang/String;

    .line 48
    .line 49
    invoke-virtual {p0, v1}, Lbd;->a(Ljava/lang/String;)Lcg;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    invoke-static {p0}, Lbg;->c(Lcg;)Z

    .line 57
    .line 58
    .line 59
    move-result v7

    .line 60
    move-object v1, p1

    .line 61
    move-object v3, p2

    .line 62
    move-object v4, p3

    .line 63
    invoke-direct/range {v0 .. v7}, Lmc;-><init>(Lae;Log1;Ljava/util/Map;Ljava/util/Map;Lnc1;Lwc1;Z)V

    .line 64
    .line 65
    .line 66
    return-object v0
.end method

.method public d(Lvf;Lvf;Lke1;Lke1;Ljava/util/Map$Entry;)V
    .locals 10

    .line 1
    invoke-interface {p5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    move-object v2, v0

    .line 6
    check-cast v2, Lke1;

    .line 7
    .line 8
    new-instance v0, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    const-string v1, "     -> outputEdge = "

    .line 11
    .line 12
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v1, "DualSurfaceProcessorNode"

    .line 23
    .line 24
    invoke-static {v1, v0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    iget-object v0, p3, Lke1;->g:Lh8;

    .line 28
    .line 29
    iget-object v4, v0, Lh8;->a:Landroid/util/Size;

    .line 30
    .line 31
    invoke-interface {p5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    check-cast v0, Li7;

    .line 36
    .line 37
    iget-object v0, v0, Li7;->a:Ly7;

    .line 38
    .line 39
    iget-object v5, v0, Ly7;->d:Landroid/graphics/Rect;

    .line 40
    .line 41
    iget-boolean p3, p3, Lke1;->c:Z

    .line 42
    .line 43
    const/4 v0, 0x0

    .line 44
    if-eqz p3, :cond_0

    .line 45
    .line 46
    move-object v6, p1

    .line 47
    goto :goto_0

    .line 48
    :cond_0
    move-object v6, v0

    .line 49
    :goto_0
    invoke-interface {p5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    check-cast p1, Li7;

    .line 54
    .line 55
    iget-object p1, p1, Li7;->a:Ly7;

    .line 56
    .line 57
    iget v7, p1, Ly7;->f:I

    .line 58
    .line 59
    invoke-interface {p5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    check-cast p1, Li7;

    .line 64
    .line 65
    iget-object p1, p1, Li7;->a:Ly7;

    .line 66
    .line 67
    iget-boolean v8, p1, Ly7;->g:Z

    .line 68
    .line 69
    new-instance v3, Li8;

    .line 70
    .line 71
    invoke-direct/range {v3 .. v8}, Li8;-><init>(Landroid/util/Size;Landroid/graphics/Rect;Lvf;IZ)V

    .line 72
    .line 73
    .line 74
    iget-object p1, p4, Lke1;->g:Lh8;

    .line 75
    .line 76
    iget-object v5, p1, Lh8;->a:Landroid/util/Size;

    .line 77
    .line 78
    invoke-interface {p5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    check-cast p1, Li7;

    .line 83
    .line 84
    iget-object p1, p1, Li7;->b:Ly7;

    .line 85
    .line 86
    iget-object v6, p1, Ly7;->d:Landroid/graphics/Rect;

    .line 87
    .line 88
    iget-boolean p1, p4, Lke1;->c:Z

    .line 89
    .line 90
    if-eqz p1, :cond_1

    .line 91
    .line 92
    move-object v7, p2

    .line 93
    goto :goto_1

    .line 94
    :cond_1
    move-object v7, v0

    .line 95
    :goto_1
    invoke-interface {p5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object p1

    .line 99
    check-cast p1, Li7;

    .line 100
    .line 101
    iget-object p1, p1, Li7;->b:Ly7;

    .line 102
    .line 103
    iget v8, p1, Ly7;->f:I

    .line 104
    .line 105
    invoke-interface {p5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    check-cast p1, Li7;

    .line 110
    .line 111
    iget-object p1, p1, Li7;->b:Ly7;

    .line 112
    .line 113
    iget-boolean v9, p1, Ly7;->g:Z

    .line 114
    .line 115
    new-instance v4, Li8;

    .line 116
    .line 117
    invoke-direct/range {v4 .. v9}, Li8;-><init>(Landroid/util/Size;Landroid/graphics/Rect;Lvf;IZ)V

    .line 118
    .line 119
    .line 120
    invoke-interface {p5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    check-cast p1, Li7;

    .line 125
    .line 126
    iget-object p1, p1, Li7;->a:Ly7;

    .line 127
    .line 128
    iget p1, p1, Ly7;->c:I

    .line 129
    .line 130
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 131
    .line 132
    .line 133
    invoke-static {}, Lnh2;->a()V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v2}, Lke1;->a()V

    .line 137
    .line 138
    .line 139
    iget-boolean p2, v2, Lke1;->j:Z

    .line 140
    .line 141
    const/4 p3, 0x1

    .line 142
    xor-int/2addr p2, p3

    .line 143
    const-string p4, "Consumer can only be linked once."

    .line 144
    .line 145
    invoke-static {p4, p2}, Lng2;->f(Ljava/lang/String;Z)V

    .line 146
    .line 147
    .line 148
    iput-boolean p3, v2, Lke1;->j:Z

    .line 149
    .line 150
    move-object v5, v3

    .line 151
    iget-object v3, v2, Lke1;->l:Lje1;

    .line 152
    .line 153
    invoke-virtual {v3}, Lnv;->c()Lkn0;

    .line 154
    .line 155
    .line 156
    move-result-object p2

    .line 157
    new-instance v1, Lhe1;

    .line 158
    .line 159
    move-object v6, v4

    .line 160
    move v4, p1

    .line 161
    invoke-direct/range {v1 .. v6}, Lhe1;-><init>(Lke1;Lje1;ILi8;Li8;)V

    .line 162
    .line 163
    .line 164
    invoke-static {}, Loo0;->c()Ljava/util/concurrent/ScheduledExecutorService;

    .line 165
    .line 166
    .line 167
    move-result-object p1

    .line 168
    invoke-static {p2, v1, p1}, Lct1;->f(Lkn0;Lh5;Ljava/util/concurrent/Executor;)Ljk;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    new-instance p2, Lao;

    .line 173
    .line 174
    const/16 p3, 0xf

    .line 175
    .line 176
    const/4 p4, 0x0

    .line 177
    invoke-direct {p2, p0, v2, p3, p4}, Lao;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 178
    .line 179
    .line 180
    invoke-static {}, Loo0;->c()Ljava/util/concurrent/ScheduledExecutorService;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    new-instance p3, Lna0;

    .line 185
    .line 186
    invoke-direct {p3, p4, p1, p2}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    invoke-virtual {p1, p3, p0}, Lma0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 190
    .line 191
    .line 192
    return-void
.end method

.method public e(Lap;)Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object v0, p0, Le8;->Y:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lga;

    .line 4
    .line 5
    iget-object v1, p0, Le8;->Z:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ls4;

    .line 8
    .line 9
    instance-of v2, p1, Lwx0;

    .line 10
    .line 11
    if-eqz v2, :cond_0

    .line 12
    .line 13
    move-object v2, p1

    .line 14
    check-cast v2, Lwx0;

    .line 15
    .line 16
    iget v3, v2, Lwx0;->b0:I

    .line 17
    .line 18
    const/high16 v4, -0x80000000

    .line 19
    .line 20
    and-int v5, v3, v4

    .line 21
    .line 22
    if-eqz v5, :cond_0

    .line 23
    .line 24
    sub-int/2addr v3, v4

    .line 25
    iput v3, v2, Lwx0;->b0:I

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    new-instance v2, Lwx0;

    .line 29
    .line 30
    invoke-direct {v2, p0, p1}, Lwx0;-><init>(Le8;Lap;)V

    .line 31
    .line 32
    .line 33
    :goto_0
    iget-object p1, v2, Lwx0;->Z:Ljava/lang/Object;

    .line 34
    .line 35
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    iget v4, v2, Lwx0;->b0:I

    .line 40
    .line 41
    const/4 v5, 0x2

    .line 42
    const/4 v6, 0x1

    .line 43
    if-eqz v4, :cond_3

    .line 44
    .line 45
    if-eq v4, v6, :cond_2

    .line 46
    .line 47
    if-ne v4, v5, :cond_1

    .line 48
    .line 49
    iget v4, v2, Lwx0;->Y:I

    .line 50
    .line 51
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    .line 53
    .line 54
    goto :goto_5

    .line 55
    :catchall_0
    move-exception p1

    .line 56
    goto :goto_6

    .line 57
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 58
    .line 59
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    const/4 p0, 0x0

    .line 63
    return-object p0

    .line 64
    :cond_2
    :try_start_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 65
    .line 66
    .line 67
    goto :goto_2

    .line 68
    :cond_3
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    :cond_4
    :goto_1
    :try_start_2
    iput v6, v2, Lwx0;->b0:I

    .line 72
    .line 73
    invoke-virtual {v0, v2}, Lga;->B(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object p1

    .line 77
    if-ne p1, v3, :cond_5

    .line 78
    .line 79
    goto :goto_4

    .line 80
    :cond_5
    :goto_2
    invoke-virtual {v1, p1}, Ls4;->addLast(Ljava/lang/Object;)V

    .line 81
    .line 82
    .line 83
    :cond_6
    invoke-virtual {v1}, Ls4;->isEmpty()Z

    .line 84
    .line 85
    .line 86
    move-result p1

    .line 87
    if-nez p1, :cond_4

    .line 88
    .line 89
    invoke-virtual {v0}, Lga;->D()Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p1

    .line 93
    :goto_3
    instance-of v4, p1, Lvk;

    .line 94
    .line 95
    if-nez v4, :cond_7

    .line 96
    .line 97
    invoke-static {p1}, Lwk;->a(Ljava/lang/Object;)V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v1, p1}, Ls4;->addLast(Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    invoke-virtual {v0}, Lga;->D()Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    goto :goto_3

    .line 108
    :cond_7
    iget v4, v1, Ls4;->X:I

    .line 109
    .line 110
    iget-object p1, p0, Le8;->W:Ljava/lang/Object;

    .line 111
    .line 112
    check-cast p1, Lx5;

    .line 113
    .line 114
    iput v4, v2, Lwx0;->Y:I

    .line 115
    .line 116
    iput v5, v2, Lwx0;->b0:I

    .line 117
    .line 118
    invoke-virtual {p1, v1, v2}, Lx5;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object p1

    .line 122
    if-ne p1, v3, :cond_8

    .line 123
    .line 124
    :goto_4
    return-object v3

    .line 125
    :cond_8
    :goto_5
    iget p1, v1, Ls4;->X:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 126
    .line 127
    if-ne v4, p1, :cond_6

    .line 128
    .line 129
    goto :goto_1

    .line 130
    :goto_6
    invoke-virtual {p0, p1}, Le8;->f(Ljava/lang/Throwable;)V

    .line 131
    .line 132
    .line 133
    throw p1
.end method

.method public f(Ljava/lang/Throwable;)V
    .locals 3

    .line 1
    iget-object v0, p0, Le8;->Z:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ls4;

    .line 4
    .line 5
    iget-object v1, p0, Le8;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lga;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-virtual {v1, v2, p1}, Lga;->c(ZLjava/lang/Throwable;)Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-eqz p1, :cond_1

    .line 15
    .line 16
    invoke-virtual {v1}, Lga;->D()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    :goto_0
    instance-of v2, p1, Lvk;

    .line 21
    .line 22
    if-nez v2, :cond_0

    .line 23
    .line 24
    invoke-static {p1}, Lwk;->a(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ls4;->addLast(Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {v1}, Lga;->D()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {v0}, Ls4;->isEmpty()Z

    .line 36
    .line 37
    .line 38
    move-result p1

    .line 39
    if-nez p1, :cond_1

    .line 40
    .line 41
    iget-object p0, p0, Le8;->V:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast p0, Ll90;

    .line 44
    .line 45
    new-instance p1, Ljava/util/ArrayList;

    .line 46
    .line 47
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 48
    .line 49
    .line 50
    invoke-interface {p0, p1}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    invoke-virtual {v0}, Ls4;->clear()V

    .line 54
    .line 55
    .line 56
    :cond_1
    return-void
.end method

.method public g(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Le8;->Y:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lga;

    .line 4
    .line 5
    invoke-interface {p0, p1}, Lm51;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    instance-of p0, p0, Lvk;

    .line 10
    .line 11
    xor-int/lit8 p0, p0, 0x1

    .line 12
    .line 13
    return p0
.end method

.method public get()Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object v0, p0, Le8;->V:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lly0;

    .line 4
    .line 5
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    move-object v2, v0

    .line 10
    check-cast v2, Ljava/util/concurrent/Executor;

    .line 11
    .line 12
    iget-object v0, p0, Le8;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, Lly0;

    .line 15
    .line 16
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    move-object v3, v0

    .line 21
    check-cast v3, Lcq0;

    .line 22
    .line 23
    iget-object v0, p0, Le8;->X:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v0, Le31;

    .line 26
    .line 27
    invoke-virtual {v0}, Le31;->get()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    move-object v4, v0

    .line 32
    check-cast v4, Lo4;

    .line 33
    .line 34
    iget-object v0, p0, Le8;->Y:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v0, Lly0;

    .line 37
    .line 38
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    move-object v5, v0

    .line 43
    check-cast v5, Lh31;

    .line 44
    .line 45
    iget-object p0, p0, Le8;->Z:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p0, Lly0;

    .line 48
    .line 49
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    move-object v6, p0

    .line 54
    check-cast v6, Lh31;

    .line 55
    .line 56
    new-instance v1, Lfv;

    .line 57
    .line 58
    invoke-direct/range {v1 .. v6}, Lfv;-><init>(Ljava/util/concurrent/Executor;Lcq0;Lo4;Lh31;Lh31;)V

    .line 59
    .line 60
    .line 61
    return-object v1
.end method

.method public v(Ljava/lang/Exception;)V
    .locals 2

    .line 1
    const-string v0, "FlutterSecureStorage"

    .line 2
    .line 3
    const-string v1, "Biometric authentication failed for migration"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Le8;->Y:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lx0;

    .line 11
    .line 12
    new-instance v0, Ljava/lang/Exception;

    .line 13
    .line 14
    const-string v1, "Migration cancelled: Biometric authentication failed"

    .line 15
    .line 16
    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method
