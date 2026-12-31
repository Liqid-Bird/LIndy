.class public final Lz80;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public final V:Lg90;

.field public final W:Ljava/util/Set;

.field public final X:Lj5;


# direct methods
.method public constructor <init>(Lg90;)V
    .locals 6

    .line 1
    iget-object v0, p1, Lg90;->e:Lcn0;

    .line 2
    .line 3
    new-instance v1, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-static {v0}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 10
    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    invoke-virtual {v0, v2}, Lcn0;->listIterator(I)Ljava/util/ListIterator;

    .line 14
    .line 15
    .line 16
    move-result-object v3

    .line 17
    :goto_0
    move-object v4, v3

    .line 18
    check-cast v4, Lan0;

    .line 19
    .line 20
    invoke-virtual {v4}, Lan0;->hasNext()Z

    .line 21
    .line 22
    .line 23
    move-result v5

    .line 24
    if-eqz v5, :cond_0

    .line 25
    .line 26
    invoke-virtual {v4}, Lan0;->next()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    check-cast v4, Ld90;

    .line 31
    .line 32
    iget v4, v4, Ld90;->c:I

    .line 33
    .line 34
    new-instance v5, Loc1;

    .line 35
    .line 36
    invoke-direct {v5, v4}, Loc1;-><init>(I)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_0
    invoke-static {v1}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    .line 49
    .line 50
    iput-object p1, p0, Lz80;->V:Lg90;

    .line 51
    .line 52
    iput-object v1, p0, Lz80;->W:Ljava/util/Set;

    .line 53
    .line 54
    new-instance p1, Ljava/util/ArrayList;

    .line 55
    .line 56
    invoke-static {v0}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    invoke-direct {p1, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v2}, Lcn0;->listIterator(I)Ljava/util/ListIterator;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    :goto_1
    move-object v1, v0

    .line 68
    check-cast v1, Lan0;

    .line 69
    .line 70
    invoke-virtual {v1}, Lan0;->hasNext()Z

    .line 71
    .line 72
    .line 73
    move-result v3

    .line 74
    if-eqz v3, :cond_1

    .line 75
    .line 76
    invoke-virtual {v1}, Lan0;->next()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    check-cast v1, Ld90;

    .line 81
    .line 82
    iget v1, v1, Ld90;->d:I

    .line 83
    .line 84
    new-instance v3, Lnu0;

    .line 85
    .line 86
    invoke-direct {v3, v1}, Lnu0;-><init>(I)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_1
    invoke-static {p1}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 94
    .line 95
    .line 96
    invoke-static {v2}, Lmv1;->a(Z)Lj5;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    iput-object p1, p0, Lz80;->X:Lj5;

    .line 101
    .line 102
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 12

    .line 1
    iget-object v0, p0, Lz80;->X:Lj5;

    .line 2
    .line 3
    invoke-virtual {v0}, Lj5;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    if-eqz v0, :cond_9

    .line 9
    .line 10
    iget-object v0, p0, Lz80;->V:Lg90;

    .line 11
    .line 12
    iget-object v2, v0, Lg90;->d:Lb90;

    .line 13
    .line 14
    iget-object v0, v0, Lg90;->e:Lcn0;

    .line 15
    .line 16
    iget-object v3, v2, Lc90;->a:Lk5;

    .line 17
    .line 18
    sget-object v4, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 19
    .line 20
    invoke-virtual {v4, v3}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    const/4 v4, 0x2

    .line 25
    if-nez v3, :cond_0

    .line 26
    .line 27
    iget-object v2, v2, Lc90;->b:Lzm;

    .line 28
    .line 29
    new-instance v3, Lsu0;

    .line 30
    .line 31
    invoke-direct {v3, v4}, Lsu0;-><init>(I)V

    .line 32
    .line 33
    .line 34
    new-instance v5, Lqu0;

    .line 35
    .line 36
    invoke-direct {v5, v3}, Lqu0;-><init>(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v5}, Lej0;->S(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    :cond_0
    invoke-virtual {v0}, Lcn0;->a()I

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    move v3, v1

    .line 47
    :goto_0
    const/4 v5, 0x1

    .line 48
    if-ge v3, v2, :cond_8

    .line 49
    .line 50
    invoke-virtual {v0, v3}, Lcn0;->get(I)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    check-cast v6, Ld90;

    .line 55
    .line 56
    iget v7, v6, Ld90;->c:I

    .line 57
    .line 58
    new-instance v8, Loc1;

    .line 59
    .line 60
    invoke-direct {v8, v7}, Loc1;-><init>(I)V

    .line 61
    .line 62
    .line 63
    iget-object v7, p0, Lz80;->W:Ljava/util/Set;

    .line 64
    .line 65
    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result v7

    .line 69
    if-eqz v7, :cond_7

    .line 70
    .line 71
    iget-object v7, v6, Lc90;->a:Lk5;

    .line 72
    .line 73
    sget-object v8, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 74
    .line 75
    invoke-virtual {v8, v7}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->decrementAndGet(Ljava/lang/Object;)I

    .line 76
    .line 77
    .line 78
    move-result v7

    .line 79
    if-nez v7, :cond_7

    .line 80
    .line 81
    iget-object v7, v6, Lc90;->b:Lzm;

    .line 82
    .line 83
    new-instance v8, Lsu0;

    .line 84
    .line 85
    invoke-direct {v8, v4}, Lsu0;-><init>(I)V

    .line 86
    .line 87
    .line 88
    new-instance v9, Lqu0;

    .line 89
    .line 90
    invoke-direct {v9, v8}, Lqu0;-><init>(Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v7, v9}, Lej0;->S(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    iget-object v6, v6, Lc90;->b:Lzm;

    .line 97
    .line 98
    invoke-virtual {v6}, Lej0;->Q()Z

    .line 99
    .line 100
    .line 101
    move-result v7

    .line 102
    const/4 v8, 0x0

    .line 103
    if-eqz v7, :cond_1

    .line 104
    .line 105
    invoke-virtual {v6}, Lej0;->isCancelled()Z

    .line 106
    .line 107
    .line 108
    move-result v7

    .line 109
    if-nez v7, :cond_1

    .line 110
    .line 111
    invoke-virtual {v6}, Lzm;->d()Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v6

    .line 115
    check-cast v6, Lqu0;

    .line 116
    .line 117
    iget-object v6, v6, Lqu0;->a:Ljava/lang/Object;

    .line 118
    .line 119
    instance-of v7, v6, Lsu0;

    .line 120
    .line 121
    if-nez v7, :cond_1

    .line 122
    .line 123
    if-eqz v6, :cond_1

    .line 124
    .line 125
    move-object v8, v6

    .line 126
    :cond_1
    check-cast v8, Lx61;

    .line 127
    .line 128
    if-eqz v8, :cond_7

    .line 129
    .line 130
    instance-of v6, v8, Ljava/lang/AutoCloseable;

    .line 131
    .line 132
    if-eqz v6, :cond_2

    .line 133
    .line 134
    invoke-virtual {v8}, Lx61;->close()V

    .line 135
    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_2
    instance-of v6, v8, Ljava/util/concurrent/ExecutorService;

    .line 139
    .line 140
    if-eqz v6, :cond_6

    .line 141
    .line 142
    check-cast v8, Ljava/util/concurrent/ExecutorService;

    .line 143
    .line 144
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    .line 145
    .line 146
    .line 147
    move-result-object v6

    .line 148
    if-ne v8, v6, :cond_3

    .line 149
    .line 150
    goto :goto_2

    .line 151
    :cond_3
    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    .line 152
    .line 153
    .line 154
    move-result v6

    .line 155
    if-nez v6, :cond_7

    .line 156
    .line 157
    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 158
    .line 159
    .line 160
    move v7, v1

    .line 161
    :cond_4
    :goto_1
    if-nez v6, :cond_5

    .line 162
    .line 163
    :try_start_0
    sget-object v9, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    .line 164
    .line 165
    const-wide/16 v10, 0x1

    .line 166
    .line 167
    invoke-interface {v8, v10, v11, v9}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 168
    .line 169
    .line 170
    move-result v6
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 171
    goto :goto_1

    .line 172
    :catch_0
    if-nez v7, :cond_4

    .line 173
    .line 174
    invoke-interface {v8}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 175
    .line 176
    .line 177
    move v7, v5

    .line 178
    goto :goto_1

    .line 179
    :cond_5
    if-eqz v7, :cond_7

    .line 180
    .line 181
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 182
    .line 183
    .line 184
    move-result-object v5

    .line 185
    invoke-virtual {v5}, Ljava/lang/Thread;->interrupt()V

    .line 186
    .line 187
    .line 188
    goto :goto_2

    .line 189
    :cond_6
    invoke-static {}, Lb5;->d()V

    .line 190
    .line 191
    .line 192
    :cond_7
    :goto_2
    add-int/lit8 v3, v3, 0x1

    .line 193
    .line 194
    goto/16 :goto_0

    .line 195
    .line 196
    :cond_8
    return v5

    .line 197
    :cond_9
    return v1
.end method

.method public final close()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lz80;->a()Z

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final finalize()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lz80;->a()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 8
    .line 9
    const-string v1, "Failed to close "

    .line 10
    .line 11
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string p0, "! This indicates a memory leak and could cause the camera to stall, or images to be lost."

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    const-string v0, "CXCP"

    .line 27
    .line 28
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 29
    .line 30
    .line 31
    :cond_0
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lz80;->V:Lg90;

    .line 2
    .line 3
    invoke-virtual {p0}, Lg90;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method
