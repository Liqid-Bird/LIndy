.class public final Ltb1;
.super Ld0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lq30;
.implements Lka0;
.implements Lrb1;
.implements Lr61;
.implements Lr30;


# static fields
.field public static final synthetic a0:J


# instance fields
.field public Z:I

.field private volatile synthetic _state$volatile:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    sget-object v0, Ld5;->a:Lsun/misc/Unsafe;

    .line 2
    .line 3
    const-class v1, Ltb1;

    .line 4
    .line 5
    const-string v2, "_state$volatile"

    .line 6
    .line 7
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    sput-wide v0, Ltb1;->a0:J

    .line 16
    .line 17
    return-void
.end method

.method public constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ltb1;->_state$volatile:Ljava/lang/Object;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b()Le0;
    .locals 0

    .line 1
    new-instance p0, Lub1;

    .line 2
    .line 3
    invoke-direct {p0}, Lub1;-><init>()V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public final c()[Le0;
    .locals 0

    .line 1
    const/4 p0, 0x2

    .line 2
    new-array p0, p0, [Lub1;

    .line 3
    .line 4
    return-object p0
.end method

.method public final e(Lkp;ILy9;)Lq30;
    .locals 1

    .line 1
    if-ltz p2, :cond_0

    .line 2
    .line 3
    const/4 v0, 0x2

    .line 4
    if-ge p2, v0, :cond_0

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, -0x2

    .line 8
    if-ne p2, v0, :cond_1

    .line 9
    .line 10
    :goto_0
    sget-object v0, Ly9;->DROP_OLDEST:Ly9;

    .line 11
    .line 12
    if-ne p3, v0, :cond_1

    .line 13
    .line 14
    goto :goto_1

    .line 15
    :cond_1
    invoke-static {p0, p1, p2, p3}, Lfu1;->b(Lr61;Lkp;ILy9;)Lq30;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    :goto_1
    return-object p0
.end method

.method public final h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Ltb1;->j(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 5
    .line 6
    return-object p0
.end method

.method public final i()Ljava/lang/Object;
    .locals 3

    .line 1
    sget-object v0, Ld5;->a:Lsun/misc/Unsafe;

    .line 2
    .line 3
    sget-wide v1, Ltb1;->a0:J

    .line 4
    .line 5
    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    sget-object v0, Lmt1;->a:Lmr1;

    .line 10
    .line 11
    if-ne p0, v0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x0

    .line 14
    :cond_0
    return-object p0
.end method

.method public final j(Ljava/lang/Object;)V
    .locals 1

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    sget-object p1, Lmt1;->a:Lmr1;

    .line 4
    .line 5
    :cond_0
    const/4 v0, 0x0

    .line 6
    invoke-virtual {p0, v0, p1}, Ltb1;->k(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final k(Ljava/lang/Object;Ljava/lang/Object;)Z
    .locals 9

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget-object v0, Ld5;->a:Lsun/misc/Unsafe;

    .line 3
    .line 4
    sget-wide v1, Ltb1;->a0:J

    .line 5
    .line 6
    invoke-virtual {v0, p0, v1, v2}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object v3

    .line 10
    const/4 v4, 0x0

    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    invoke-static {v3, p1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    monitor-exit p0

    .line 20
    return v4

    .line 21
    :catchall_0
    move-exception p1

    .line 22
    goto/16 :goto_5

    .line 23
    .line 24
    :cond_0
    :try_start_1
    invoke-static {v3, p2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 28
    const/4 v3, 0x1

    .line 29
    if-eqz p1, :cond_1

    .line 30
    .line 31
    monitor-exit p0

    .line 32
    return v3

    .line 33
    :cond_1
    :try_start_2
    invoke-virtual {v0, p0, v1, v2, p2}, Lsun/misc/Unsafe;->putObjectVolatile(Ljava/lang/Object;JLjava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    iget p1, p0, Ltb1;->Z:I

    .line 37
    .line 38
    and-int/lit8 p2, p1, 0x1

    .line 39
    .line 40
    if-nez p2, :cond_b

    .line 41
    .line 42
    add-int/2addr p1, v3

    .line 43
    iput p1, p0, Ltb1;->Z:I

    .line 44
    .line 45
    iget-object p2, p0, Ld0;->V:[Le0;

    .line 46
    .line 47
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 48
    .line 49
    monitor-exit p0

    .line 50
    :goto_0
    check-cast p2, [Lub1;

    .line 51
    .line 52
    if-eqz p2, :cond_9

    .line 53
    .line 54
    array-length v0, p2

    .line 55
    move v1, v4

    .line 56
    :goto_1
    if-ge v1, v0, :cond_9

    .line 57
    .line 58
    aget-object v2, p2, v1

    .line 59
    .line 60
    if-eqz v2, :cond_8

    .line 61
    .line 62
    iget-object v2, v2, Lub1;->a:Ljava/util/concurrent/atomic/AtomicReference;

    .line 63
    .line 64
    :goto_2
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v5

    .line 68
    if-nez v5, :cond_2

    .line 69
    .line 70
    goto :goto_3

    .line 71
    :cond_2
    sget-object v6, Lju1;->b:Lmr1;

    .line 72
    .line 73
    if-ne v5, v6, :cond_3

    .line 74
    .line 75
    goto :goto_3

    .line 76
    :cond_3
    sget-object v7, Lju1;->a:Lmr1;

    .line 77
    .line 78
    if-ne v5, v7, :cond_6

    .line 79
    .line 80
    :cond_4
    invoke-virtual {v2, v5, v6}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result v7

    .line 84
    if-eqz v7, :cond_5

    .line 85
    .line 86
    goto :goto_3

    .line 87
    :cond_5
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v7

    .line 91
    if-eq v7, v5, :cond_4

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :cond_6
    invoke-virtual {v2, v5, v7}, Ljava/util/concurrent/atomic/AtomicReference;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v6

    .line 98
    if-eqz v6, :cond_7

    .line 99
    .line 100
    check-cast v5, Lfj;

    .line 101
    .line 102
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 103
    .line 104
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    invoke-virtual {v5, v2}, Lfj;->resumeWith(Ljava/lang/Object;)V

    .line 109
    .line 110
    .line 111
    goto :goto_3

    .line 112
    :cond_7
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v6

    .line 116
    if-eq v6, v5, :cond_6

    .line 117
    .line 118
    goto :goto_2

    .line 119
    :cond_8
    :goto_3
    add-int/lit8 v1, v1, 0x1

    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_9
    monitor-enter p0

    .line 123
    :try_start_3
    iget p2, p0, Ltb1;->Z:I

    .line 124
    .line 125
    if-ne p2, p1, :cond_a

    .line 126
    .line 127
    add-int/2addr p1, v3

    .line 128
    iput p1, p0, Ltb1;->Z:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 129
    .line 130
    monitor-exit p0

    .line 131
    return v3

    .line 132
    :catchall_1
    move-exception p1

    .line 133
    goto :goto_4

    .line 134
    :cond_a
    :try_start_4
    iget-object p1, p0, Ld0;->V:[Le0;

    .line 135
    .line 136
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 137
    .line 138
    monitor-exit p0

    .line 139
    move v8, p2

    .line 140
    move-object p2, p1

    .line 141
    move p1, v8

    .line 142
    goto :goto_0

    .line 143
    :goto_4
    monitor-exit p0

    .line 144
    throw p1

    .line 145
    :cond_b
    add-int/lit8 p1, p1, 0x2

    .line 146
    .line 147
    :try_start_5
    iput p1, p0, Ltb1;->Z:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 148
    .line 149
    monitor-exit p0

    .line 150
    return v3

    .line 151
    :goto_5
    monitor-exit p0

    .line 152
    throw p1
.end method

.method public final n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p2, Lsb1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lsb1;

    .line 7
    .line 8
    iget v1, v0, Lsb1;->f0:I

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
    iput v1, v0, Lsb1;->f0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lsb1;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lsb1;-><init>(Ltb1;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lsb1;->d0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lsb1;->f0:I

    .line 32
    .line 33
    const/4 v3, 0x3

    .line 34
    const/4 v4, 0x2

    .line 35
    const/4 v5, 0x0

    .line 36
    if-eqz v2, :cond_4

    .line 37
    .line 38
    const/4 p1, 0x1

    .line 39
    if-eq v2, p1, :cond_3

    .line 40
    .line 41
    if-eq v2, v4, :cond_2

    .line 42
    .line 43
    if-ne v2, v3, :cond_1

    .line 44
    .line 45
    iget-object p1, v0, Lsb1;->b0:Ljava/lang/Object;

    .line 46
    .line 47
    iget-object v2, v0, Lsb1;->a0:Lsi0;

    .line 48
    .line 49
    iget-object v6, v0, Lsb1;->Z:Lub1;

    .line 50
    .line 51
    iget-object v7, v0, Lsb1;->Y:Lr30;

    .line 52
    .line 53
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    .line 55
    .line 56
    goto :goto_2

    .line 57
    :catchall_0
    move-exception p1

    .line 58
    goto/16 :goto_7

    .line 59
    .line 60
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 61
    .line 62
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    return-object v5

    .line 66
    :cond_2
    iget-object p1, v0, Lsb1;->c0:Ljava/lang/Object;

    .line 67
    .line 68
    iget-object v2, v0, Lsb1;->a0:Lsi0;

    .line 69
    .line 70
    iget-object v6, v0, Lsb1;->Z:Lub1;

    .line 71
    .line 72
    iget-object v7, v0, Lsb1;->Y:Lr30;

    .line 73
    .line 74
    :try_start_1
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 75
    .line 76
    .line 77
    goto :goto_5

    .line 78
    :cond_3
    iget-object v6, v0, Lsb1;->Z:Lub1;

    .line 79
    .line 80
    iget-object p1, v0, Lsb1;->Y:Lr30;

    .line 81
    .line 82
    :try_start_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 83
    .line 84
    .line 85
    goto :goto_1

    .line 86
    :cond_4
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0}, Ld0;->a()Le0;

    .line 90
    .line 91
    .line 92
    move-result-object p2

    .line 93
    check-cast p2, Lub1;

    .line 94
    .line 95
    move-object v6, p2

    .line 96
    :goto_1
    :try_start_3
    iget-object p2, v0, Lap;->W:Lkp;

    .line 97
    .line 98
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    sget-object v2, Lmo2;->c0:Lmo2;

    .line 102
    .line 103
    invoke-interface {p2, v2}, Lkp;->o(Ljp;)Lip;

    .line 104
    .line 105
    .line 106
    move-result-object p2

    .line 107
    check-cast p2, Lsi0;

    .line 108
    .line 109
    move-object v7, p1

    .line 110
    move-object v2, p2

    .line 111
    move-object p1, v5

    .line 112
    :cond_5
    :goto_2
    sget-object p2, Ld5;->a:Lsun/misc/Unsafe;

    .line 113
    .line 114
    sget-wide v8, Ltb1;->a0:J

    .line 115
    .line 116
    invoke-virtual {p2, p0, v8, v9}, Lsun/misc/Unsafe;->getObjectVolatile(Ljava/lang/Object;J)Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object p2

    .line 120
    if-eqz v2, :cond_7

    .line 121
    .line 122
    invoke-interface {v2}, Lsi0;->a()Z

    .line 123
    .line 124
    .line 125
    move-result v8

    .line 126
    if-eqz v8, :cond_6

    .line 127
    .line 128
    goto :goto_3

    .line 129
    :cond_6
    invoke-interface {v2}, Lsi0;->s()Ljava/util/concurrent/CancellationException;

    .line 130
    .line 131
    .line 132
    move-result-object p1

    .line 133
    throw p1

    .line 134
    :cond_7
    :goto_3
    if-eqz p1, :cond_8

    .line 135
    .line 136
    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    move-result v8

    .line 140
    if-nez v8, :cond_b

    .line 141
    .line 142
    :cond_8
    sget-object p1, Lmt1;->a:Lmr1;

    .line 143
    .line 144
    if-ne p2, p1, :cond_9

    .line 145
    .line 146
    move-object p1, v5

    .line 147
    goto :goto_4

    .line 148
    :cond_9
    move-object p1, p2

    .line 149
    :goto_4
    iput-object v7, v0, Lsb1;->Y:Lr30;

    .line 150
    .line 151
    iput-object v6, v0, Lsb1;->Z:Lub1;

    .line 152
    .line 153
    iput-object v2, v0, Lsb1;->a0:Lsi0;

    .line 154
    .line 155
    iput-object v5, v0, Lsb1;->b0:Ljava/lang/Object;

    .line 156
    .line 157
    iput-object p2, v0, Lsb1;->c0:Ljava/lang/Object;

    .line 158
    .line 159
    iput v4, v0, Lsb1;->f0:I

    .line 160
    .line 161
    invoke-interface {v7, p1, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    if-ne p1, v1, :cond_a

    .line 166
    .line 167
    goto :goto_6

    .line 168
    :cond_a
    move-object p1, p2

    .line 169
    :cond_b
    :goto_5
    iget-object p2, v6, Lub1;->a:Ljava/util/concurrent/atomic/AtomicReference;

    .line 170
    .line 171
    sget-object v8, Lju1;->a:Lmr1;

    .line 172
    .line 173
    invoke-virtual {p2, v8}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object p2

    .line 177
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 178
    .line 179
    .line 180
    sget-object v8, Lju1;->b:Lmr1;

    .line 181
    .line 182
    if-ne p2, v8, :cond_c

    .line 183
    .line 184
    goto :goto_2

    .line 185
    :cond_c
    iput-object v7, v0, Lsb1;->Y:Lr30;

    .line 186
    .line 187
    iput-object v6, v0, Lsb1;->Z:Lub1;

    .line 188
    .line 189
    iput-object v2, v0, Lsb1;->a0:Lsi0;

    .line 190
    .line 191
    iput-object p1, v0, Lsb1;->b0:Ljava/lang/Object;

    .line 192
    .line 193
    iput-object v5, v0, Lsb1;->c0:Ljava/lang/Object;

    .line 194
    .line 195
    iput v3, v0, Lsb1;->f0:I

    .line 196
    .line 197
    invoke-virtual {v6, v0}, Lub1;->c(Lsb1;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 201
    if-ne p2, v1, :cond_5

    .line 202
    .line 203
    :goto_6
    return-object v1

    .line 204
    :goto_7
    invoke-virtual {p0, v6}, Ld0;->d(Le0;)V

    .line 205
    .line 206
    .line 207
    throw p1
.end method
