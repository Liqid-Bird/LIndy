.class public abstract Lgc0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ljava/lang/String;

.field public final c:Lao;

.field public final d:Lq3;

.field public final e:Lx3;

.field public final f:Landroid/os/Looper;

.field public final g:I

.field public final h:Lfp1;

.field public final i:Lbj2;

.field public final j:Llc0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "Null context is not permitted."

    .line 5
    .line 6
    invoke-static {v0, p1}, Lkg2;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 7
    .line 8
    .line 9
    const-string v0, "Api must not be null."

    .line 10
    .line 11
    invoke-static {v0, p2}, Lkg2;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    const-string v0, "Settings must not be null; use Settings.DEFAULT_SETTINGS instead."

    .line 15
    .line 16
    invoke-static {v0, p4}, Lkg2;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "The provided context did not have an application context."

    .line 24
    .line 25
    invoke-static {v1, v0}, Lkg2;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    iput-object v0, p0, Lgc0;->a:Landroid/content/Context;

    .line 29
    .line 30
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/16 v2, 0x1e

    .line 33
    .line 34
    if-lt v1, v2, :cond_0

    .line 35
    .line 36
    invoke-static {p1}, Ln1;->p(Landroid/content/Context;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    goto :goto_0

    .line 41
    :cond_0
    const/4 p1, 0x0

    .line 42
    :goto_0
    iput-object p1, p0, Lgc0;->b:Ljava/lang/String;

    .line 43
    .line 44
    iput-object p2, p0, Lgc0;->c:Lao;

    .line 45
    .line 46
    iput-object p3, p0, Lgc0;->d:Lq3;

    .line 47
    .line 48
    iget-object v1, p4, Lfc0;->b:Landroid/os/Looper;

    .line 49
    .line 50
    iput-object v1, p0, Lgc0;->f:Landroid/os/Looper;

    .line 51
    .line 52
    new-instance v1, Lx3;

    .line 53
    .line 54
    invoke-direct {v1, p2, p3, p1}, Lx3;-><init>(Lao;Lq3;Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    iput-object v1, p0, Lgc0;->e:Lx3;

    .line 58
    .line 59
    new-instance p1, Lfp1;

    .line 60
    .line 61
    invoke-direct {p1, p0}, Lfp1;-><init>(Lgc0;)V

    .line 62
    .line 63
    .line 64
    iput-object p1, p0, Lgc0;->h:Lfp1;

    .line 65
    .line 66
    invoke-static {v0}, Llc0;->f(Landroid/content/Context;)Llc0;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    iput-object p1, p0, Lgc0;->j:Llc0;

    .line 71
    .line 72
    iget-object p2, p1, Llc0;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 73
    .line 74
    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    .line 75
    .line 76
    .line 77
    move-result p2

    .line 78
    iput p2, p0, Lgc0;->g:I

    .line 79
    .line 80
    iget-object p2, p4, Lfc0;->a:Lbj2;

    .line 81
    .line 82
    iput-object p2, p0, Lgc0;->i:Lbj2;

    .line 83
    .line 84
    iget-object p1, p1, Llc0;->m:Ljq1;

    .line 85
    .line 86
    const/4 p2, 0x7

    .line 87
    invoke-virtual {p1, p2, p0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    invoke-virtual {p1, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 92
    .line 93
    .line 94
    return-void
.end method


# virtual methods
.method public final a()Lo4;
    .locals 4

    .line 1
    new-instance v0, Lo4;

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    invoke-direct {v0, v1}, Lo4;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sget-object v1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 8
    .line 9
    iget-object v2, v0, Lo4;->W:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Lz4;

    .line 12
    .line 13
    if-nez v2, :cond_0

    .line 14
    .line 15
    new-instance v2, Lz4;

    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    invoke-direct {v2, v3}, Lz4;-><init>(I)V

    .line 19
    .line 20
    .line 21
    iput-object v2, v0, Lo4;->W:Ljava/lang/Object;

    .line 22
    .line 23
    :cond_0
    invoke-virtual {v2, v1}, Lz4;->addAll(Ljava/util/Collection;)Z

    .line 24
    .line 25
    .line 26
    iget-object p0, p0, Lgc0;->a:Landroid/content/Context;

    .line 27
    .line 28
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    iput-object v1, v0, Lo4;->Y:Ljava/lang/Object;

    .line 37
    .line 38
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    iput-object p0, v0, Lo4;->X:Ljava/lang/Object;

    .line 43
    .line 44
    return-object v0
.end method

.method public final b(ILek0;)Lso2;
    .locals 13

    .line 1
    new-instance v0, Lmf1;

    .line 2
    .line 3
    invoke-direct {v0}, Lmf1;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lgc0;->i:Lbj2;

    .line 7
    .line 8
    iget-object v3, p0, Lgc0;->j:Llc0;

    .line 9
    .line 10
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    iget v4, p2, Lek0;->b:I

    .line 14
    .line 15
    if-eqz v4, :cond_6

    .line 16
    .line 17
    iget-object v5, p0, Lgc0;->e:Lx3;

    .line 18
    .line 19
    invoke-virtual {v3}, Llc0;->b()Z

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-nez v2, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    invoke-static {}, Lv21;->u()Lv21;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    iget-object v2, v2, Lv21;->W:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v2, Lw21;

    .line 33
    .line 34
    const/4 v6, 0x1

    .line 35
    if-eqz v2, :cond_3

    .line 36
    .line 37
    iget-boolean v7, v2, Lw21;->W:Z

    .line 38
    .line 39
    if-eqz v7, :cond_2

    .line 40
    .line 41
    iget-boolean v2, v2, Lw21;->X:Z

    .line 42
    .line 43
    iget-object v7, v3, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 44
    .line 45
    invoke-virtual {v7, v5}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v7

    .line 49
    check-cast v7, Lcp1;

    .line 50
    .line 51
    if-eqz v7, :cond_1

    .line 52
    .line 53
    iget-object v8, v7, Lcp1;->b:Lr3;

    .line 54
    .line 55
    instance-of v9, v8, Lcom/google/android/gms/common/internal/a;

    .line 56
    .line 57
    if-eqz v9, :cond_2

    .line 58
    .line 59
    check-cast v8, Lcom/google/android/gms/common/internal/a;

    .line 60
    .line 61
    iget-object v9, v8, Lcom/google/android/gms/common/internal/a;->u:Lgc2;

    .line 62
    .line 63
    if-eqz v9, :cond_1

    .line 64
    .line 65
    invoke-virtual {v8}, Lcom/google/android/gms/common/internal/a;->d()Z

    .line 66
    .line 67
    .line 68
    move-result v9

    .line 69
    if-nez v9, :cond_1

    .line 70
    .line 71
    invoke-static {v7, v8, v4}, Lkp1;->a(Lcp1;Lcom/google/android/gms/common/internal/a;I)Lno;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    if-eqz v2, :cond_2

    .line 76
    .line 77
    iget v8, v7, Lcp1;->l:I

    .line 78
    .line 79
    add-int/2addr v8, v6

    .line 80
    iput v8, v7, Lcp1;->l:I

    .line 81
    .line 82
    iget-boolean v6, v2, Lno;->X:Z

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_1
    move v6, v2

    .line 86
    goto :goto_1

    .line 87
    :cond_2
    :goto_0
    const/4 v2, 0x0

    .line 88
    goto :goto_3

    .line 89
    :cond_3
    :goto_1
    new-instance v2, Lkp1;

    .line 90
    .line 91
    const-wide/16 v7, 0x0

    .line 92
    .line 93
    if-eqz v6, :cond_4

    .line 94
    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 96
    .line 97
    .line 98
    move-result-wide v9

    .line 99
    goto :goto_2

    .line 100
    :cond_4
    move-wide v9, v7

    .line 101
    :goto_2
    if-eqz v6, :cond_5

    .line 102
    .line 103
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 104
    .line 105
    .line 106
    move-result-wide v7

    .line 107
    :cond_5
    move-wide v11, v9

    .line 108
    move-wide v8, v7

    .line 109
    move-wide v6, v11

    .line 110
    invoke-direct/range {v2 .. v9}, Lkp1;-><init>(Llc0;ILx3;JJ)V

    .line 111
    .line 112
    .line 113
    :goto_3
    if-eqz v2, :cond_6

    .line 114
    .line 115
    iget-object v4, v0, Lmf1;->a:Lso2;

    .line 116
    .line 117
    iget-object v5, v3, Llc0;->m:Ljq1;

    .line 118
    .line 119
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 120
    .line 121
    .line 122
    new-instance v6, Lp00;

    .line 123
    .line 124
    const/4 v7, 0x2

    .line 125
    invoke-direct {v6, v5, v7}, Lp00;-><init>(Landroid/os/Handler;I)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 129
    .line 130
    .line 131
    new-instance v5, La32;

    .line 132
    .line 133
    invoke-direct {v5, v6, v2}, La32;-><init>(Ljava/util/concurrent/Executor;Lxt0;)V

    .line 134
    .line 135
    .line 136
    iget-object v2, v4, Lso2;->b:Ld3;

    .line 137
    .line 138
    invoke-virtual {v2, v5}, Ld3;->p(La32;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v4}, Lso2;->o()V

    .line 142
    .line 143
    .line 144
    :cond_6
    new-instance v2, Lwp1;

    .line 145
    .line 146
    invoke-direct {v2, p1, p2, v0, v1}, Lwp1;-><init>(ILek0;Lmf1;Lbj2;)V

    .line 147
    .line 148
    .line 149
    iget-object p1, v3, Llc0;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 150
    .line 151
    new-instance p2, Lmp1;

    .line 152
    .line 153
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 154
    .line 155
    .line 156
    move-result p1

    .line 157
    invoke-direct {p2, v2, p1, p0}, Lmp1;-><init>(Ldq1;ILgc0;)V

    .line 158
    .line 159
    .line 160
    iget-object p0, v3, Llc0;->m:Ljq1;

    .line 161
    .line 162
    const/4 p1, 0x4

    .line 163
    invoke-virtual {p0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 164
    .line 165
    .line 166
    move-result-object p1

    .line 167
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 168
    .line 169
    .line 170
    iget-object p0, v0, Lmf1;->a:Lso2;

    .line 171
    .line 172
    return-object p0
.end method
