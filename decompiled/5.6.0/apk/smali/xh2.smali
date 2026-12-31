.class public abstract Lxh2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static a:Lx0;


# direct methods
.method public static final a(Ltf;Ldh1;Lv21;)V
    .locals 12

    .line 1
    sget-object v0, Lxh2;->a:Lx0;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    invoke-interface {p0}, Ltf;->f()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    iget-object v1, v0, Lx0;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lch;

    .line 15
    .line 16
    invoke-virtual {v1, p0}, Lch;->b(Ljava/lang/String;)Lvf;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    new-instance v5, Lw1;

    .line 21
    .line 22
    invoke-interface {v3}, Lvf;->k()Ltf;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    sget-object v1, Lfe;->a:Lee;

    .line 27
    .line 28
    invoke-direct {v5, p0, v1}, Lw1;-><init>(Ltf;Lce;)V

    .line 29
    .line 30
    .line 31
    sget-object v7, Lao;->Y:Lao;

    .line 32
    .line 33
    new-instance v2, Lri;

    .line 34
    .line 35
    iget-object p0, v0, Lx0;->X:Ljava/lang/Object;

    .line 36
    .line 37
    move-object v9, p0

    .line 38
    check-cast v9, Lne;

    .line 39
    .line 40
    iget-object p0, v0, Lx0;->Z:Ljava/lang/Object;

    .line 41
    .line 42
    move-object v10, p0

    .line 43
    check-cast v10, Ldk0;

    .line 44
    .line 45
    iget-object p0, v0, Lx0;->Y:Ljava/lang/Object;

    .line 46
    .line 47
    move-object v11, p0

    .line 48
    check-cast v11, Lek1;

    .line 49
    .line 50
    const/4 v4, 0x0

    .line 51
    const/4 v6, 0x0

    .line 52
    move-object v8, v7

    .line 53
    invoke-direct/range {v2 .. v11}, Lri;-><init>(Lvf;Lvf;Lw1;Lw1;Lao;Lao;Lne;Ldk0;Lek1;)V

    .line 54
    .line 55
    .line 56
    iget-object p0, v2, Lri;->f0:Ljava/lang/Object;

    .line 57
    .line 58
    monitor-enter p0

    .line 59
    :try_start_0
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 60
    iget-object p0, p1, Ldh1;->b:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast p0, Ljava/util/List;

    .line 63
    .line 64
    iget-object v1, v2, Lri;->f0:Ljava/lang/Object;

    .line 65
    .line 66
    monitor-enter v1

    .line 67
    :try_start_1
    iput-object p0, v2, Lri;->c0:Ljava/util/List;

    .line 68
    .line 69
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 70
    iget-object p0, v2, Lri;->f0:Ljava/lang/Object;

    .line 71
    .line 72
    monitor-enter p0

    .line 73
    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 74
    iget-object p0, p1, Ldh1;->c:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast p0, Landroid/util/Range;

    .line 77
    .line 78
    iget-object v1, v2, Lri;->f0:Ljava/lang/Object;

    .line 79
    .line 80
    monitor-enter v1

    .line 81
    :try_start_3
    iput-object p0, v2, Lri;->d0:Landroid/util/Range;

    .line 82
    .line 83
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 84
    iget-object p0, p1, Ldh1;->f:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast p0, Ljava/util/List;

    .line 87
    .line 88
    const-string p1, "CameraUseCaseAdapter"

    .line 89
    .line 90
    new-instance v0, Ljava/lang/StringBuilder;

    .line 91
    .line 92
    const-string v1, "simulateAddUseCases: appUseCasesToAdd = "

    .line 93
    .line 94
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const-string v1, ", featureGroup = "

    .line 101
    .line 102
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v0

    .line 112
    invoke-static {p1, v0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    iget-object p1, v2, Lri;->f0:Ljava/lang/Object;

    .line 116
    .line 117
    monitor-enter p1

    .line 118
    :try_start_4
    iget-object v0, v2, Lri;->V:Lx1;

    .line 119
    .line 120
    iget-object v1, v2, Lri;->e0:Lce;

    .line 121
    .line 122
    invoke-virtual {v0, v1}, Lx1;->q(Lce;)V

    .line 123
    .line 124
    .line 125
    iget-object v0, v2, Lri;->W:Lx1;

    .line 126
    .line 127
    if-eqz v0, :cond_0

    .line 128
    .line 129
    invoke-virtual {v0, v1}, Lx1;->q(Lce;)V

    .line 130
    .line 131
    .line 132
    :cond_0
    new-instance v0, Ljava/util/LinkedHashSet;

    .line 133
    .line 134
    iget-object v1, v2, Lri;->Z:Ljava/util/ArrayList;

    .line 135
    .line 136
    invoke-direct {v0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 137
    .line 138
    .line 139
    invoke-interface {v0, p0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 140
    .line 141
    .line 142
    invoke-static {v0, p2}, Lri;->n(Ljava/util/LinkedHashSet;Lv21;)Ljava/util/HashMap;

    .line 143
    .line 144
    .line 145
    move-result-object p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 146
    :try_start_5
    iget-object p2, v2, Lri;->W:Lx1;

    .line 147
    .line 148
    if-eqz p2, :cond_1

    .line 149
    .line 150
    const/4 p2, 0x1

    .line 151
    goto :goto_0

    .line 152
    :cond_1
    const/4 p2, 0x0

    .line 153
    :goto_0
    invoke-virtual {v2, v0, p2}, Lri;->r(Ljava/util/LinkedHashSet;Z)Lya;

    .line 154
    .line 155
    .line 156
    move-result-object p2
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 157
    :try_start_6
    invoke-static {p0}, Lri;->B(Ljava/util/HashMap;)V

    .line 158
    .line 159
    .line 160
    monitor-exit p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 161
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 162
    .line 163
    .line 164
    return-void

    .line 165
    :catchall_0
    move-exception v0

    .line 166
    move-object p0, v0

    .line 167
    goto :goto_2

    .line 168
    :catchall_1
    move-exception v0

    .line 169
    move-object p2, v0

    .line 170
    goto :goto_1

    .line 171
    :catch_0
    move-exception v0

    .line 172
    move-object p2, v0

    .line 173
    :try_start_7
    new-instance v0, Lki;

    .line 174
    .line 175
    invoke-direct {v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 176
    .line 177
    .line 178
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 179
    :goto_1
    :try_start_8
    invoke-static {p0}, Lri;->B(Ljava/util/HashMap;)V

    .line 180
    .line 181
    .line 182
    throw p2

    .line 183
    :goto_2
    monitor-exit p1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 184
    throw p0

    .line 185
    :catchall_2
    move-exception v0

    .line 186
    move-object p0, v0

    .line 187
    :try_start_9
    monitor-exit v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 188
    throw p0

    .line 189
    :catchall_3
    move-exception v0

    .line 190
    move-object p1, v0

    .line 191
    :try_start_a
    monitor-exit p0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 192
    throw p1

    .line 193
    :catchall_4
    move-exception v0

    .line 194
    move-object p0, v0

    .line 195
    :try_start_b
    monitor-exit v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 196
    throw p0

    .line 197
    :catchall_5
    move-exception v0

    .line 198
    move-object p1, v0

    .line 199
    :try_start_c
    monitor-exit p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 200
    throw p1

    .line 201
    :cond_2
    const-string p0, "mCameraUseCaseAdapterProvider must be initialized first!"

    .line 202
    .line 203
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    return-void
.end method
