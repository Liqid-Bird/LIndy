.class public final Lbs0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:I

.field public b:Z

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public final e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 1

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lbs0;->c:Ljava/lang/Object;

    const/4 v0, 0x0

    .line 43
    iput v0, p0, Lbs0;->a:I

    .line 44
    iput-boolean v0, p0, Lbs0;->b:Z

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lbs0;->e:Ljava/lang/Object;

    .line 46
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lbs0;->f:Ljava/lang/Object;

    .line 47
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    invoke-direct {v0, p1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lbs0;->d:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lm40;Ldk0;Lm40;)V
    .locals 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-boolean v0, p0, Lbs0;->b:Z

    .line 50
    new-instance v0, Lyc0;

    const/16 v1, 0x15

    invoke-direct {v0, v1, p0}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 51
    iput-object p1, p0, Lbs0;->c:Ljava/lang/Object;

    .line 52
    iput-object p2, p0, Lbs0;->d:Ljava/lang/Object;

    .line 53
    iput-object v0, p2, Ldk0;->X:Ljava/lang/Object;

    .line 54
    iput-object p3, p0, Lbs0;->e:Ljava/lang/Object;

    const/16 p1, 0x500

    .line 55
    iput p1, p0, Lbs0;->a:I

    return-void
.end method

.method public constructor <init>(Lup;Ld1;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lbs0;->d:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lbs0;->e:Ljava/lang/Object;

    .line 10
    .line 11
    new-instance p2, Ljava/lang/Object;

    .line 12
    .line 13
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p2, p0, Lbs0;->c:Ljava/lang/Object;

    .line 17
    .line 18
    monitor-enter p2

    .line 19
    :try_start_0
    new-instance v0, Lf1;

    .line 20
    .line 21
    const/16 v1, 0xd

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    invoke-direct {v0, p0, v2, v1}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 25
    .line 26
    .line 27
    const/4 v1, 0x3

    .line 28
    invoke-static {p1, v2, v2, v0, v1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    iput-object p1, p0, Lbs0;->f:Ljava/lang/Object;

    .line 33
    .line 34
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    .line 36
    monitor-exit p2

    .line 37
    return-void

    .line 38
    :catchall_0
    move-exception p0

    .line 39
    monitor-exit p2

    .line 40
    throw p0
.end method


# virtual methods
.method public a(Ljava/util/concurrent/Executor;Llt0;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lbs0;->e:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v1, Ljava/util/HashMap;

    .line 7
    .line 8
    invoke-virtual {v1, p2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    check-cast v1, Lvb1;

    .line 13
    .line 14
    const/4 v2, 0x0

    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    iget-object v3, v1, Lvb1;->X:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 18
    .line 19
    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 20
    .line 21
    .line 22
    iget-object v3, p0, Lbs0;->f:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v3, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 25
    .line 26
    invoke-virtual {v3, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->remove(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    :cond_0
    new-instance v1, Lvb1;

    .line 30
    .line 31
    iget-object v3, p0, Lbs0;->d:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v3, Ljava/util/concurrent/atomic/AtomicReference;

    .line 34
    .line 35
    invoke-direct {v1, v3, p1, p2}, Lvb1;-><init>(Ljava/util/concurrent/atomic/AtomicReference;Ljava/util/concurrent/Executor;Llt0;)V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lbs0;->e:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast p1, Ljava/util/HashMap;

    .line 41
    .line 42
    invoke-virtual {p1, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    iget-object p0, p0, Lbs0;->f:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p0, Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 48
    .line 49
    invoke-virtual {p0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 50
    .line 51
    .line 52
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    invoke-virtual {v1, v2}, Lvb1;->a(I)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :catchall_0
    move-exception p0

    .line 58
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 59
    throw p0
.end method

.method public b()V
    .locals 4

    .line 1
    iget-object v0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-boolean v1, p0, Lbs0;->b:Z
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
    iput-boolean v1, p0, Lbs0;->b:Z

    .line 12
    .line 13
    iget-object v1, p0, Lbs0;->f:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v1, Lib1;

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    invoke-virtual {v1, v2}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception p0

    .line 25
    goto :goto_1

    .line 26
    :cond_1
    :goto_0
    iput-object v2, p0, Lbs0;->f:Ljava/lang/Object;

    .line 27
    .line 28
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    .line 30
    monitor-exit v0

    .line 31
    iget-object v0, p0, Lbs0;->d:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v0, Lup;

    .line 34
    .line 35
    new-instance v1, Ldk;

    .line 36
    .line 37
    const/4 v3, 0x5

    .line 38
    invoke-direct {v1, p0, v2, v3}, Ldk;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 39
    .line 40
    .line 41
    const/4 p0, 0x3

    .line 42
    invoke-static {v0, v2, v2, v1, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 43
    .line 44
    .line 45
    return-void

    .line 46
    :goto_1
    monitor-exit v0

    .line 47
    throw p0
.end method

.method public c(Ldh1;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lm40;

    .line 4
    .line 5
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 10
    .line 11
    .line 12
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 13
    .line 14
    const/16 v2, 0x1a

    .line 15
    .line 16
    const/16 v3, 0x1e

    .line 17
    .line 18
    const/16 v4, 0x23

    .line 19
    .line 20
    if-lt v1, v4, :cond_0

    .line 21
    .line 22
    new-instance v1, Lsn1;

    .line 23
    .line 24
    invoke-direct {v1, v0}, Lrn1;-><init>(Landroid/view/Window;)V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    if-lt v1, v3, :cond_1

    .line 29
    .line 30
    new-instance v1, Lrn1;

    .line 31
    .line 32
    invoke-direct {v1, v0}, Lrn1;-><init>(Landroid/view/Window;)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    if-lt v1, v2, :cond_2

    .line 37
    .line 38
    new-instance v1, Lqn1;

    .line 39
    .line 40
    invoke-direct {v1, v0}, Lpn1;-><init>(Landroid/view/Window;)V

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    new-instance v1, Lpn1;

    .line 45
    .line 46
    invoke-direct {v1, v0}, Lpn1;-><init>(Landroid/view/Window;)V

    .line 47
    .line 48
    .line 49
    :goto_0
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 50
    .line 51
    if-ge v5, v3, :cond_3

    .line 52
    .line 53
    const/high16 v3, -0x80000000

    .line 54
    .line 55
    invoke-virtual {v0, v3}, Landroid/view/Window;->addFlags(I)V

    .line 56
    .line 57
    .line 58
    const/high16 v3, 0xc000000

    .line 59
    .line 60
    invoke-virtual {v0, v3}, Landroid/view/Window;->clearFlags(I)V

    .line 61
    .line 62
    .line 63
    :cond_3
    iget-object v3, p1, Ldh1;->c:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v3, Lnv0;

    .line 66
    .line 67
    const/4 v6, 0x0

    .line 68
    const/4 v7, 0x2

    .line 69
    const/4 v8, 0x1

    .line 70
    if-eqz v3, :cond_6

    .line 71
    .line 72
    sget-object v9, Lzv0;->c:[I

    .line 73
    .line 74
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    aget v3, v9, v3

    .line 79
    .line 80
    if-eq v3, v8, :cond_5

    .line 81
    .line 82
    if-eq v3, v7, :cond_4

    .line 83
    .line 84
    goto :goto_1

    .line 85
    :cond_4
    invoke-virtual {v1, v6}, Lli2;->b(Z)V

    .line 86
    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_5
    invoke-virtual {v1, v8}, Lli2;->b(Z)V

    .line 90
    .line 91
    .line 92
    :cond_6
    :goto_1
    iget-object v3, p1, Ldh1;->b:Ljava/lang/Object;

    .line 93
    .line 94
    check-cast v3, Ljava/lang/Integer;

    .line 95
    .line 96
    if-eqz v3, :cond_7

    .line 97
    .line 98
    if-ge v5, v4, :cond_7

    .line 99
    .line 100
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 101
    .line 102
    .line 103
    move-result v3

    .line 104
    invoke-virtual {v0, v3}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 105
    .line 106
    .line 107
    :cond_7
    iget-object v3, p1, Ldh1;->d:Ljava/lang/Object;

    .line 108
    .line 109
    check-cast v3, Ljava/lang/Boolean;

    .line 110
    .line 111
    const/16 v9, 0x1d

    .line 112
    .line 113
    if-eqz v3, :cond_8

    .line 114
    .line 115
    if-lt v5, v9, :cond_8

    .line 116
    .line 117
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 118
    .line 119
    .line 120
    move-result v3

    .line 121
    invoke-static {v0, v3}, Lt3;->o(Landroid/view/Window;Z)V

    .line 122
    .line 123
    .line 124
    :cond_8
    if-lt v5, v2, :cond_c

    .line 125
    .line 126
    iget-object v2, p1, Ldh1;->f:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v2, Lnv0;

    .line 129
    .line 130
    if-eqz v2, :cond_b

    .line 131
    .line 132
    sget-object v3, Lzv0;->c:[I

    .line 133
    .line 134
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 135
    .line 136
    .line 137
    move-result v2

    .line 138
    aget v2, v3, v2

    .line 139
    .line 140
    if-eq v2, v8, :cond_a

    .line 141
    .line 142
    if-eq v2, v7, :cond_9

    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_9
    invoke-virtual {v1, v6}, Lli2;->a(Z)V

    .line 146
    .line 147
    .line 148
    goto :goto_2

    .line 149
    :cond_a
    invoke-virtual {v1, v8}, Lli2;->a(Z)V

    .line 150
    .line 151
    .line 152
    :cond_b
    :goto_2
    iget-object v1, p1, Ldh1;->e:Ljava/lang/Object;

    .line 153
    .line 154
    check-cast v1, Ljava/lang/Integer;

    .line 155
    .line 156
    if-eqz v1, :cond_c

    .line 157
    .line 158
    if-ge v5, v4, :cond_c

    .line 159
    .line 160
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 161
    .line 162
    .line 163
    move-result v1

    .line 164
    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 165
    .line 166
    .line 167
    :cond_c
    iget-object v1, p1, Ldh1;->g:Ljava/lang/Object;

    .line 168
    .line 169
    check-cast v1, Ljava/lang/Integer;

    .line 170
    .line 171
    if-eqz v1, :cond_d

    .line 172
    .line 173
    const/16 v2, 0x1c

    .line 174
    .line 175
    if-lt v5, v2, :cond_d

    .line 176
    .line 177
    if-ge v5, v4, :cond_d

    .line 178
    .line 179
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 180
    .line 181
    .line 182
    move-result v1

    .line 183
    invoke-static {v0, v1}, Lo60;->r(Landroid/view/Window;I)V

    .line 184
    .line 185
    .line 186
    :cond_d
    iget-object v1, p1, Ldh1;->h:Ljava/lang/Object;

    .line 187
    .line 188
    check-cast v1, Ljava/lang/Boolean;

    .line 189
    .line 190
    if-eqz v1, :cond_e

    .line 191
    .line 192
    if-lt v5, v9, :cond_e

    .line 193
    .line 194
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 195
    .line 196
    .line 197
    move-result v1

    .line 198
    invoke-static {v0, v1}, Lt3;->u(Landroid/view/Window;Z)V

    .line 199
    .line 200
    .line 201
    :cond_e
    iput-object p1, p0, Lbs0;->f:Ljava/lang/Object;

    .line 202
    .line 203
    return-void
.end method

.method public d()V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lbs0;->b:Z

    .line 2
    .line 3
    iget-object v1, p0, Lbs0;->c:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lm40;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {v0, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-static {v0, v2}, Lfi2;->a(Landroid/view/Window;Z)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iget v1, p0, Lbs0;->a:I

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 40
    .line 41
    .line 42
    :goto_0
    iget-object v0, p0, Lbs0;->f:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v0, Ldh1;

    .line 45
    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    invoke-virtual {p0, v0}, Lbs0;->c(Ldh1;)V

    .line 49
    .line 50
    .line 51
    :cond_1
    return-void
.end method
