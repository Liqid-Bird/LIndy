.class public final Lra1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lnw0;


# instance fields
.field public final V:Lgo1;

.field public final W:Ldk0;

.field public final X:Lwo;

.field public Y:Ljava/lang/Integer;

.field public Z:Ljava/lang/Integer;

.field public a0:Lr5;

.field public b0:Lsa1;

.field public c0:Lwi1;


# direct methods
.method public constructor <init>(Lgo1;Ldk0;)V
    .locals 1

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lra1;->V:Lgo1;

    .line 8
    .line 9
    iput-object p2, p0, Lra1;->W:Ldk0;

    .line 10
    .line 11
    sget-object v0, Ldx;->a:Lev;

    .line 12
    .line 13
    sget-object v0, Lmo0;->a:Lbe0;

    .line 14
    .line 15
    invoke-static {v0}, Lu92;->a(Lkp;)Lwo;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lra1;->X:Lwo;

    .line 20
    .line 21
    iget-object p1, p1, Lgo1;->c:Lr5;

    .line 22
    .line 23
    iput-object p1, p0, Lra1;->a0:Lr5;

    .line 24
    .line 25
    invoke-virtual {p2, p1}, Ldk0;->l(Lr5;)V

    .line 26
    .line 27
    .line 28
    iget-object p1, p0, Lra1;->a0:Lr5;

    .line 29
    .line 30
    invoke-virtual {p1}, Lr5;->a()Landroid/media/AudioAttributes;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    iget-object p2, p2, Ldk0;->X:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p2, Ljava/util/HashMap;

    .line 37
    .line 38
    invoke-virtual {p2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    check-cast p1, Lsa1;

    .line 43
    .line 44
    if-eqz p1, :cond_0

    .line 45
    .line 46
    iput-object p1, p0, Lra1;->b0:Lsa1;

    .line 47
    .line 48
    return-void

    .line 49
    :cond_0
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 50
    .line 51
    iget-object p0, p0, Lra1;->a0:Lr5;

    .line 52
    .line 53
    new-instance p2, Ljava/lang/StringBuilder;

    .line 54
    .line 55
    const-string v0, "Could not create SoundPool "

    .line 56
    .line 57
    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    throw p1
.end method


# virtual methods
.method public final a(Lwi1;)V
    .locals 13

    .line 1
    const-string v0, "Fetching actual URL for "

    .line 2
    .line 3
    const-string v1, "Reusing soundId "

    .line 4
    .line 5
    if-eqz p1, :cond_2

    .line 6
    .line 7
    iget-object v2, p0, Lra1;->b0:Lsa1;

    .line 8
    .line 9
    iget-object v2, v2, Lsa1;->c:Ljava/util/Map;

    .line 10
    .line 11
    monitor-enter v2

    .line 12
    :try_start_0
    iget-object v3, p0, Lra1;->b0:Lsa1;

    .line 13
    .line 14
    iget-object v3, v3, Lsa1;->c:Ljava/util/Map;

    .line 15
    .line 16
    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v4

    .line 20
    if-nez v4, :cond_0

    .line 21
    .line 22
    new-instance v4, Ljava/util/ArrayList;

    .line 23
    .line 24
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 25
    .line 26
    .line 27
    invoke-interface {v3, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :catchall_0
    move-exception v0

    .line 32
    move-object p0, v0

    .line 33
    goto/16 :goto_2

    .line 34
    .line 35
    :cond_0
    :goto_0
    check-cast v4, Ljava/util/List;

    .line 36
    .line 37
    invoke-static {v4}, Lfm;->m(Ljava/util/List;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    check-cast v3, Lra1;

    .line 42
    .line 43
    if-eqz v3, :cond_1

    .line 44
    .line 45
    iget-object v0, v3, Lra1;->V:Lgo1;

    .line 46
    .line 47
    iget-boolean v0, v0, Lgo1;->m:Z

    .line 48
    .line 49
    iget-object v5, p0, Lra1;->V:Lgo1;

    .line 50
    .line 51
    invoke-virtual {v5, v0}, Lgo1;->h(Z)V

    .line 52
    .line 53
    .line 54
    iget-object v3, v3, Lra1;->Y:Ljava/lang/Integer;

    .line 55
    .line 56
    iput-object v3, p0, Lra1;->Y:Ljava/lang/Integer;

    .line 57
    .line 58
    iget-object v5, p0, Lra1;->V:Lgo1;

    .line 59
    .line 60
    new-instance v6, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    invoke-direct {v6, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    const-string v1, " for "

    .line 69
    .line 70
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 74
    .line 75
    .line 76
    const-string v1, " is prepared="

    .line 77
    .line 78
    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const-string v0, " "

    .line 85
    .line 86
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    invoke-virtual {v5, v0}, Lgo1;->c(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    move-object v7, p0

    .line 100
    move-object v6, p1

    .line 101
    goto :goto_1

    .line 102
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 103
    .line 104
    .line 105
    move-result-wide v9

    .line 106
    iget-object v1, p0, Lra1;->V:Lgo1;

    .line 107
    .line 108
    const/4 v3, 0x0

    .line 109
    invoke-virtual {v1, v3}, Lgo1;->h(Z)V

    .line 110
    .line 111
    .line 112
    iget-object v1, p0, Lra1;->V:Lgo1;

    .line 113
    .line 114
    new-instance v3, Ljava/lang/StringBuilder;

    .line 115
    .line 116
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    invoke-virtual {v1, v0}, Lgo1;->c(Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    iget-object v0, p0, Lra1;->X:Lwo;

    .line 130
    .line 131
    sget-object v1, Ldx;->a:Lev;

    .line 132
    .line 133
    sget-object v1, Lav;->X:Lav;

    .line 134
    .line 135
    new-instance v5, Lb81;

    .line 136
    .line 137
    const/4 v11, 0x0

    .line 138
    const/4 v12, 0x1

    .line 139
    move-object v8, p0

    .line 140
    move-object v7, p0

    .line 141
    move-object v6, p1

    .line 142
    invoke-direct/range {v5 .. v12}, Lb81;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLkotlin/coroutines/Continuation;I)V

    .line 143
    .line 144
    .line 145
    const/4 p0, 0x2

    .line 146
    const/4 p1, 0x0

    .line 147
    invoke-static {v0, v1, p1, v5, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 148
    .line 149
    .line 150
    :goto_1
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    .line 152
    .line 153
    monitor-exit v2

    .line 154
    goto :goto_3

    .line 155
    :goto_2
    monitor-exit v2

    .line 156
    throw p0

    .line 157
    :cond_2
    move-object v7, p0

    .line 158
    move-object v6, p1

    .line 159
    :goto_3
    iput-object v6, v7, Lra1;->c0:Lwi1;

    .line 160
    .line 161
    return-void
.end method

.method public final b(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object p0, p0, Lra1;->b0:Lsa1;

    .line 10
    .line 11
    iget-object p0, p0, Lsa1;->a:Landroid/media/SoundPool;

    .line 12
    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    const/4 p1, -0x1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 p1, 0x0

    .line 18
    :goto_0
    invoke-virtual {p0, v0, p1}, Landroid/media/SoundPool;->setLoop(II)V

    .line 19
    .line 20
    .line 21
    :cond_1
    return-void
.end method

.method public final c()V
    .locals 2

    .line 1
    iget-object v0, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object v1, p0, Lra1;->b0:Lsa1;

    .line 10
    .line 11
    iget-object v1, v1, Lsa1;->a:Landroid/media/SoundPool;

    .line 12
    .line 13
    invoke-virtual {v1, v0}, Landroid/media/SoundPool;->stop(I)V

    .line 14
    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    iput-object v0, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final d(Lr5;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lra1;->a0:Lr5;

    .line 2
    .line 3
    invoke-virtual {v0}, Lr5;->a()Landroid/media/AudioAttributes;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p1}, Lr5;->a()Landroid/media/AudioAttributes;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_1

    .line 16
    .line 17
    invoke-virtual {p0}, Lra1;->release()V

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, Lra1;->W:Ldk0;

    .line 21
    .line 22
    invoke-virtual {v0, p1}, Ldk0;->l(Lr5;)V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1}, Lr5;->a()Landroid/media/AudioAttributes;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v0, Ljava/util/HashMap;

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    check-cast v0, Lsa1;

    .line 38
    .line 39
    if-eqz v0, :cond_0

    .line 40
    .line 41
    iput-object v0, p0, Lra1;->b0:Lsa1;

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    const-string p0, "Could not create SoundPool "

    .line 45
    .line 46
    invoke-static {p0, p1}, Lb5;->w(Ljava/lang/String;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :cond_1
    :goto_0
    iput-object p1, p0, Lra1;->a0:Lr5;

    .line 51
    .line 52
    return-void
.end method

.method public final e()V
    .locals 0

    .line 1
    return-void
.end method

.method public final f()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final g(F)V
    .locals 1

    .line 1
    iget-object v0, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object p0, p0, Lra1;->b0:Lsa1;

    .line 10
    .line 11
    iget-object p0, p0, Lsa1;->a:Landroid/media/SoundPool;

    .line 12
    .line 13
    invoke-virtual {p0, v0, p1}, Landroid/media/SoundPool;->setRate(IF)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public final getCurrentPosition()Ljava/lang/Integer;
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public final getDuration()Ljava/lang/Integer;
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return-object p0
.end method

.method public final h(Lta1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-interface {p1, p0}, Lta1;->b(Lra1;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method

.method public final i(FF)V
    .locals 1

    .line 1
    iget-object v0, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object p0, p0, Lra1;->b0:Lsa1;

    .line 10
    .line 11
    iget-object p0, p0, Lsa1;->a:Landroid/media/SoundPool;

    .line 12
    .line 13
    invoke-virtual {p0, v0, p1, p2}, Landroid/media/SoundPool;->setVolume(IFF)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public final pause()V
    .locals 1

    .line 1
    iget-object v0, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    iget-object p0, p0, Lra1;->b0:Lsa1;

    .line 10
    .line 11
    iget-object p0, p0, Lsa1;->a:Landroid/media/SoundPool;

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Landroid/media/SoundPool;->pause(I)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public final release()V
    .locals 9

    .line 1
    const-string v0, "unloaded soundId "

    .line 2
    .line 3
    invoke-virtual {p0}, Lra1;->c()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lra1;->Y:Ljava/lang/Integer;

    .line 7
    .line 8
    if-eqz v1, :cond_4

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    iget-object v3, p0, Lra1;->c0:Lwi1;

    .line 15
    .line 16
    if-nez v3, :cond_0

    .line 17
    .line 18
    goto :goto_3

    .line 19
    :cond_0
    iget-object v4, p0, Lra1;->b0:Lsa1;

    .line 20
    .line 21
    iget-object v4, v4, Lsa1;->c:Ljava/util/Map;

    .line 22
    .line 23
    monitor-enter v4

    .line 24
    :try_start_0
    iget-object v5, p0, Lra1;->b0:Lsa1;

    .line 25
    .line 26
    iget-object v5, v5, Lsa1;->c:Ljava/util/Map;

    .line 27
    .line 28
    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    check-cast v5, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    .line 34
    if-nez v5, :cond_1

    .line 35
    .line 36
    monitor-exit v4

    .line 37
    return-void

    .line 38
    :cond_1
    :try_start_1
    invoke-interface {v5}, Ljava/util/List;->size()I

    .line 39
    .line 40
    .line 41
    move-result v6

    .line 42
    const/4 v7, 0x1

    .line 43
    const/4 v8, 0x0

    .line 44
    if-ne v6, v7, :cond_2

    .line 45
    .line 46
    const/4 v6, 0x0

    .line 47
    invoke-interface {v5, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v6

    .line 51
    goto :goto_0

    .line 52
    :cond_2
    move-object v6, v8

    .line 53
    :goto_0
    if-ne v6, p0, :cond_3

    .line 54
    .line 55
    iget-object v5, p0, Lra1;->b0:Lsa1;

    .line 56
    .line 57
    iget-object v5, v5, Lsa1;->c:Ljava/util/Map;

    .line 58
    .line 59
    invoke-interface {v5, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    iget-object v3, p0, Lra1;->b0:Lsa1;

    .line 63
    .line 64
    iget-object v3, v3, Lsa1;->a:Landroid/media/SoundPool;

    .line 65
    .line 66
    invoke-virtual {v3, v2}, Landroid/media/SoundPool;->unload(I)Z

    .line 67
    .line 68
    .line 69
    iget-object v3, p0, Lra1;->b0:Lsa1;

    .line 70
    .line 71
    iget-object v3, v3, Lsa1;->b:Ljava/util/Map;

    .line 72
    .line 73
    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    iget-object v1, p0, Lra1;->V:Lgo1;

    .line 77
    .line 78
    new-instance v3, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 84
    .line 85
    .line 86
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    invoke-virtual {v1, v0}, Lgo1;->c(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    goto :goto_1

    .line 94
    :catchall_0
    move-exception p0

    .line 95
    goto :goto_2

    .line 96
    :cond_3
    invoke-interface {v5, p0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    :goto_1
    iput-object v8, p0, Lra1;->Y:Ljava/lang/Integer;

    .line 100
    .line 101
    invoke-virtual {p0, v8}, Lra1;->a(Lwi1;)V

    .line 102
    .line 103
    .line 104
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 105
    .line 106
    monitor-exit v4

    .line 107
    return-void

    .line 108
    :goto_2
    monitor-exit v4

    .line 109
    throw p0

    .line 110
    :cond_4
    :goto_3
    return-void
.end method

.method public final reset()V
    .locals 0

    .line 1
    return-void
.end method

.method public final seekTo(I)V
    .locals 1

    .line 1
    if-nez p1, :cond_1

    .line 2
    .line 3
    iget-object p1, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    invoke-virtual {p0}, Lra1;->c()V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lra1;->V:Lgo1;

    .line 15
    .line 16
    iget-boolean v0, v0, Lgo1;->n:Z

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    iget-object p0, p0, Lra1;->b0:Lsa1;

    .line 21
    .line 22
    iget-object p0, p0, Lsa1;->a:Landroid/media/SoundPool;

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Landroid/media/SoundPool;->resume(I)V

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void

    .line 28
    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 29
    .line 30
    const-string p1, "LOW_LATENCY mode does not support: seek"

    .line 31
    .line 32
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    throw p0
.end method

.method public final start()V
    .locals 9

    .line 1
    iget-object v0, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 2
    .line 3
    iget-object v1, p0, Lra1;->Y:Ljava/lang/Integer;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object p0, p0, Lra1;->b0:Lsa1;

    .line 8
    .line 9
    iget-object p0, p0, Lsa1;->a:Landroid/media/SoundPool;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    invoke-virtual {p0, v0}, Landroid/media/SoundPool;->resume(I)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :cond_0
    if-eqz v1, :cond_2

    .line 20
    .line 21
    iget-object v0, p0, Lra1;->b0:Lsa1;

    .line 22
    .line 23
    iget-object v2, v0, Lsa1;->a:Landroid/media/SoundPool;

    .line 24
    .line 25
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 26
    .line 27
    .line 28
    move-result v3

    .line 29
    iget-object v0, p0, Lra1;->V:Lgo1;

    .line 30
    .line 31
    iget v4, v0, Lgo1;->g:F

    .line 32
    .line 33
    iget-object v1, v0, Lgo1;->j:Lu01;

    .line 34
    .line 35
    sget-object v5, Lu01;->LOOP:Lu01;

    .line 36
    .line 37
    if-ne v1, v5, :cond_1

    .line 38
    .line 39
    const/4 v1, -0x1

    .line 40
    :goto_0
    move v7, v1

    .line 41
    goto :goto_1

    .line 42
    :cond_1
    const/4 v1, 0x0

    .line 43
    goto :goto_0

    .line 44
    :goto_1
    iget v8, v0, Lgo1;->i:F

    .line 45
    .line 46
    const/4 v6, 0x0

    .line 47
    move v5, v4

    .line 48
    invoke-virtual/range {v2 .. v8}, Landroid/media/SoundPool;->play(IFFIIF)I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    iput-object v0, p0, Lra1;->Z:Ljava/lang/Integer;

    .line 57
    .line 58
    :cond_2
    return-void
.end method
