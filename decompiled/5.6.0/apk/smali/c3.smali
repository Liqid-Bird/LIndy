.class public final synthetic Lc3;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lc3;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Lc3;->W:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Lc3;->X:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private final a()V
    .locals 8

    .line 1
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lzi;

    .line 4
    .line 5
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lfb;

    .line 8
    .line 9
    iget-object v1, v0, Lzi;->g:Lye;

    .line 10
    .line 11
    iget-object v2, v1, Lye;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    invoke-virtual {v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    const/4 v4, 0x0

    .line 19
    if-eqz v2, :cond_0

    .line 20
    .line 21
    goto :goto_2

    .line 22
    :cond_0
    iget-object v2, v1, Lye;->e:Lne;

    .line 23
    .line 24
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    const/4 v5, 0x0

    .line 28
    iput-boolean v5, v2, Lne;->f:Z

    .line 29
    .line 30
    iget-object v6, v2, Lne;->b:Ljava/lang/Object;

    .line 31
    .line 32
    monitor-enter v6

    .line 33
    :try_start_0
    iput-object v4, v2, Lne;->c:Lch;

    .line 34
    .line 35
    iput v5, v2, Lne;->e:I

    .line 36
    .line 37
    iget-object v2, v2, Lne;->d:Ljava/util/ArrayList;

    .line 38
    .line 39
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 40
    .line 41
    .line 42
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 43
    .line 44
    monitor-exit v6

    .line 45
    iget-object v2, v1, Lye;->f:Lkv0;

    .line 46
    .line 47
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    const-string v6, "PipePresenceSrc"

    .line 51
    .line 52
    const-string v7, "Stopping camera ID flow collection."

    .line 53
    .line 54
    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    .line 56
    .line 57
    iget-object v6, v2, Lkv0;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 58
    .line 59
    invoke-virtual {v6, v3, v5}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 60
    .line 61
    .line 62
    move-result v5

    .line 63
    if-nez v5, :cond_1

    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_1
    iget-object v5, v2, Lkv0;->i:Lib1;

    .line 67
    .line 68
    if-eqz v5, :cond_2

    .line 69
    .line 70
    invoke-virtual {v5, v4}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 71
    .line 72
    .line 73
    :cond_2
    iput-object v4, v2, Lkv0;->i:Lib1;

    .line 74
    .line 75
    :goto_0
    iget-object v2, v1, Lye;->a:Lcf1;

    .line 76
    .line 77
    invoke-virtual {v2}, Lcf1;->a()Z

    .line 78
    .line 79
    .line 80
    move-result v2

    .line 81
    if-eqz v2, :cond_4

    .line 82
    .line 83
    iget-object v1, v1, Lye;->a:Lcf1;

    .line 84
    .line 85
    invoke-virtual {v1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v1

    .line 89
    check-cast v1, Ljg;

    .line 90
    .line 91
    iget-object v2, v1, Ljg;->c:Ljava/lang/Object;

    .line 92
    .line 93
    monitor-enter v2

    .line 94
    :try_start_1
    iget-boolean v5, v1, Ljg;->d:Z

    .line 95
    .line 96
    if-nez v5, :cond_3

    .line 97
    .line 98
    iget-object v5, v1, Ljg;->a:Lgt;

    .line 99
    .line 100
    iget-object v5, v5, Lgt;->e:Lky0;

    .line 101
    .line 102
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v5

    .line 106
    check-cast v5, Lpg;

    .line 107
    .line 108
    invoke-virtual {v5}, Lpg;->b()V

    .line 109
    .line 110
    .line 111
    iput-boolean v3, v1, Ljg;->d:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 112
    .line 113
    monitor-exit v2

    .line 114
    goto :goto_2

    .line 115
    :catchall_0
    move-exception p0

    .line 116
    goto :goto_1

    .line 117
    :cond_3
    :try_start_2
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 118
    .line 119
    const-string v0, "Check failed."

    .line 120
    .line 121
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 125
    :goto_1
    monitor-exit v2

    .line 126
    throw p0

    .line 127
    :cond_4
    :goto_2
    iget-object v1, v0, Lzi;->f:Landroid/os/HandlerThread;

    .line 128
    .line 129
    if-eqz v1, :cond_7

    .line 130
    .line 131
    iget-object v1, v0, Lzi;->d:Ljava/util/concurrent/Executor;

    .line 132
    .line 133
    instance-of v2, v1, Lwe;

    .line 134
    .line 135
    if-eqz v2, :cond_6

    .line 136
    .line 137
    check-cast v1, Lwe;

    .line 138
    .line 139
    iget-object v2, v1, Lwe;->V:Ljava/lang/Object;

    .line 140
    .line 141
    monitor-enter v2

    .line 142
    :try_start_3
    iget-object v3, v1, Lwe;->W:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 143
    .line 144
    invoke-interface {v3}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    .line 145
    .line 146
    .line 147
    move-result v3

    .line 148
    if-nez v3, :cond_5

    .line 149
    .line 150
    iget-object v1, v1, Lwe;->W:Ljava/util/concurrent/ScheduledThreadPoolExecutor;

    .line 151
    .line 152
    invoke-virtual {v1}, Ljava/util/concurrent/ScheduledThreadPoolExecutor;->shutdown()V

    .line 153
    .line 154
    .line 155
    goto :goto_3

    .line 156
    :catchall_1
    move-exception p0

    .line 157
    goto :goto_4

    .line 158
    :cond_5
    :goto_3
    monitor-exit v2

    .line 159
    goto :goto_5

    .line 160
    :goto_4
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 161
    throw p0

    .line 162
    :cond_6
    :goto_5
    iget-object v0, v0, Lzi;->f:Landroid/os/HandlerThread;

    .line 163
    .line 164
    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    .line 165
    .line 166
    .line 167
    :cond_7
    invoke-virtual {p0, v4}, Lfb;->a(Ljava/lang/Object;)Z

    .line 168
    .line 169
    .line 170
    return-void

    .line 171
    :catchall_2
    move-exception p0

    .line 172
    monitor-exit v6

    .line 173
    throw p0
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 1
    iget v0, p0, Lc3;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    const/4 v3, 0x1

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Lwx;

    .line 12
    .line 13
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p0, Lve1;

    .line 16
    .line 17
    iget v1, v0, Lwx;->e:I

    .line 18
    .line 19
    add-int/2addr v1, v3

    .line 20
    iput v1, v0, Lwx;->e:I

    .line 21
    .line 22
    new-instance v1, Landroid/graphics/SurfaceTexture;

    .line 23
    .line 24
    iget-object v2, v0, Lwx;->a:Ltx;

    .line 25
    .line 26
    iget-boolean v4, p0, Lve1;->d:Z

    .line 27
    .line 28
    iget-object v5, p0, Lve1;->b:Landroid/util/Size;

    .line 29
    .line 30
    iget-object v6, v2, Ldu0;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 31
    .line 32
    invoke-static {v6, v3}, Lta0;->d(Ljava/util/concurrent/atomic/AtomicBoolean;Z)V

    .line 33
    .line 34
    .line 35
    iget-object v3, v2, Ldu0;->c:Ljava/lang/Thread;

    .line 36
    .line 37
    invoke-static {v3}, Lta0;->c(Ljava/lang/Thread;)V

    .line 38
    .line 39
    .line 40
    if-eqz v4, :cond_0

    .line 41
    .line 42
    iget v2, v2, Ltx;->n:I

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_0
    iget v2, v2, Ltx;->o:I

    .line 46
    .line 47
    :goto_0
    invoke-direct {v1, v2}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v5}, Landroid/util/Size;->getWidth()I

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    invoke-virtual {v5}, Landroid/util/Size;->getHeight()I

    .line 55
    .line 56
    .line 57
    move-result v3

    .line 58
    invoke-virtual {v1, v2, v3}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 59
    .line 60
    .line 61
    new-instance v2, Landroid/view/Surface;

    .line 62
    .line 63
    invoke-direct {v2, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 64
    .line 65
    .line 66
    iget-object v3, v0, Lwx;->c:Lfe0;

    .line 67
    .line 68
    new-instance v5, Lvx;

    .line 69
    .line 70
    invoke-direct {v5, v0, v1, v2}, Lvx;-><init>(Lwx;Landroid/graphics/SurfaceTexture;Landroid/view/Surface;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {p0, v2, v3, v5}, Lve1;->a(Landroid/view/Surface;Ljava/util/concurrent/Executor;Lpo;)V

    .line 74
    .line 75
    .line 76
    if-eqz v4, :cond_1

    .line 77
    .line 78
    iput-object v1, v0, Lwx;->i:Landroid/graphics/SurfaceTexture;

    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_1
    iput-object v1, v0, Lwx;->j:Landroid/graphics/SurfaceTexture;

    .line 82
    .line 83
    iget-object p0, v0, Lwx;->d:Landroid/os/Handler;

    .line 84
    .line 85
    invoke-virtual {v1, v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    .line 86
    .line 87
    .line 88
    :goto_1
    return-void

    .line 89
    :pswitch_0
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v0, Lnv;

    .line 92
    .line 93
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 94
    .line 95
    check-cast p0, Ljava/lang/String;

    .line 96
    .line 97
    :try_start_0
    iget-object v1, v0, Lnv;->e:Lib;

    .line 98
    .line 99
    invoke-virtual {v1}, Lib;->get()Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    const-string v1, "Surface terminated"

    .line 103
    .line 104
    sget-object v2, Lnv;->m:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 105
    .line 106
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 107
    .line 108
    .line 109
    move-result v2

    .line 110
    sget-object v3, Lnv;->l:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 111
    .line 112
    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 113
    .line 114
    .line 115
    move-result v3

    .line 116
    invoke-virtual {v0, v2, v3, v1}, Lnv;->e(IILjava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :catch_0
    move-exception v1

    .line 121
    const-string v2, "DeferrableSurface"

    .line 122
    .line 123
    new-instance v3, Ljava/lang/StringBuilder;

    .line 124
    .line 125
    const-string v4, "Unexpected surface termination for "

    .line 126
    .line 127
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    const-string v4, "\nStack Trace:\n"

    .line 134
    .line 135
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-static {v2, p0}, Lnf2;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    iget-object v4, v0, Lnv;->a:Ljava/lang/Object;

    .line 149
    .line 150
    monitor-enter v4

    .line 151
    :try_start_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 152
    .line 153
    const-string v2, "DeferrableSurface %s [closed: %b, use_count: %s] terminated with unexpected exception."

    .line 154
    .line 155
    iget-boolean v3, v0, Lnv;->c:Z

    .line 156
    .line 157
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 158
    .line 159
    .line 160
    move-result-object v3

    .line 161
    iget v5, v0, Lnv;->b:I

    .line 162
    .line 163
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 164
    .line 165
    .line 166
    move-result-object v5

    .line 167
    filled-new-array {v0, v3, v5}, [Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    move-result-object v0

    .line 171
    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v0

    .line 175
    invoke-direct {p0, v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 176
    .line 177
    .line 178
    throw p0

    .line 179
    :catchall_0
    move-exception p0

    .line 180
    monitor-exit v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 181
    throw p0

    .line 182
    :pswitch_1
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 183
    .line 184
    check-cast v0, Ljv;

    .line 185
    .line 186
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 187
    .line 188
    check-cast p0, Lve1;

    .line 189
    .line 190
    iget v1, v0, Ljv;->i:I

    .line 191
    .line 192
    add-int/2addr v1, v3

    .line 193
    iput v1, v0, Ljv;->i:I

    .line 194
    .line 195
    new-instance v1, Landroid/graphics/SurfaceTexture;

    .line 196
    .line 197
    iget-object v4, v0, Ljv;->a:Ldu0;

    .line 198
    .line 199
    iget-object v5, v4, Ldu0;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 200
    .line 201
    invoke-static {v5, v3}, Lta0;->d(Ljava/util/concurrent/atomic/AtomicBoolean;Z)V

    .line 202
    .line 203
    .line 204
    iget-object v3, v4, Ldu0;->c:Ljava/lang/Thread;

    .line 205
    .line 206
    invoke-static {v3}, Lta0;->c(Ljava/lang/Thread;)V

    .line 207
    .line 208
    .line 209
    iget v3, v4, Ldu0;->m:I

    .line 210
    .line 211
    invoke-direct {v1, v3}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    .line 212
    .line 213
    .line 214
    iget-object v3, p0, Lve1;->b:Landroid/util/Size;

    .line 215
    .line 216
    invoke-virtual {v3}, Landroid/util/Size;->getWidth()I

    .line 217
    .line 218
    .line 219
    move-result v3

    .line 220
    iget-object v4, p0, Lve1;->b:Landroid/util/Size;

    .line 221
    .line 222
    invoke-virtual {v4}, Landroid/util/Size;->getHeight()I

    .line 223
    .line 224
    .line 225
    move-result v4

    .line 226
    invoke-virtual {v1, v3, v4}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    .line 227
    .line 228
    .line 229
    new-instance v3, Landroid/view/Surface;

    .line 230
    .line 231
    invoke-direct {v3, v1}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    .line 232
    .line 233
    .line 234
    iget-object v4, v0, Ljv;->c:Lfe0;

    .line 235
    .line 236
    new-instance v5, Lwj;

    .line 237
    .line 238
    const/4 v6, 0x3

    .line 239
    invoke-direct {v5, v6, v0, p0}, Lwj;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 240
    .line 241
    .line 242
    iget-object v6, p0, Lve1;->a:Ljava/lang/Object;

    .line 243
    .line 244
    monitor-enter v6

    .line 245
    :try_start_2
    iput-object v5, p0, Lve1;->l:Lwj;

    .line 246
    .line 247
    iput-object v4, p0, Lve1;->m:Lfe0;

    .line 248
    .line 249
    iget-object v7, p0, Lve1;->k:Ll8;

    .line 250
    .line 251
    monitor-exit v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 252
    if-eqz v7, :cond_2

    .line 253
    .line 254
    new-instance v6, Lre1;

    .line 255
    .line 256
    invoke-direct {v6, v5, v7, v2}, Lre1;-><init>(Lwj;Ll8;I)V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v4, v6}, Lfe0;->execute(Ljava/lang/Runnable;)V

    .line 260
    .line 261
    .line 262
    :cond_2
    iget-object v2, v0, Ljv;->c:Lfe0;

    .line 263
    .line 264
    new-instance v4, Liv;

    .line 265
    .line 266
    invoke-direct {v4, v0, p0, v1, v3}, Liv;-><init>(Ljv;Lve1;Landroid/graphics/SurfaceTexture;Landroid/view/Surface;)V

    .line 267
    .line 268
    .line 269
    invoke-virtual {p0, v3, v2, v4}, Lve1;->a(Landroid/view/Surface;Ljava/util/concurrent/Executor;Lpo;)V

    .line 270
    .line 271
    .line 272
    iget-object p0, v0, Ljv;->d:Landroid/os/Handler;

    .line 273
    .line 274
    invoke-virtual {v1, v0, p0}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;Landroid/os/Handler;)V

    .line 275
    .line 276
    .line 277
    return-void

    .line 278
    :catchall_1
    move-exception p0

    .line 279
    :try_start_3
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 280
    throw p0

    .line 281
    :pswitch_2
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 282
    .line 283
    check-cast v0, Ljv;

    .line 284
    .line 285
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 286
    .line 287
    check-cast p0, Lqe1;

    .line 288
    .line 289
    iget-object v1, v0, Ljv;->c:Lfe0;

    .line 290
    .line 291
    new-instance v2, Lji;

    .line 292
    .line 293
    invoke-direct {v2, v3, v0, p0}, Lji;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 294
    .line 295
    .line 296
    invoke-virtual {p0, v1, v2}, Lqe1;->b(Lfe0;Lpo;)Landroid/view/Surface;

    .line 297
    .line 298
    .line 299
    move-result-object v1

    .line 300
    iget-object v2, v0, Ljv;->a:Ldu0;

    .line 301
    .line 302
    invoke-virtual {v2, v1}, Ldu0;->g(Landroid/view/Surface;)V

    .line 303
    .line 304
    .line 305
    iget-object v0, v0, Ljv;->h:Ljava/util/LinkedHashMap;

    .line 306
    .line 307
    invoke-interface {v0, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    .line 309
    .line 310
    return-void

    .line 311
    :pswitch_3
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 312
    .line 313
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;

    .line 314
    .line 315
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 316
    .line 317
    check-cast p0, Ltb0;

    .line 318
    .line 319
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;->$r8$lambda$Cmnu7D1xBd3C-XXquA4NODPoz0k(Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;Ltb0;)V

    .line 320
    .line 321
    .line 322
    return-void

    .line 323
    :pswitch_4
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 324
    .line 325
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;

    .line 326
    .line 327
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 328
    .line 329
    check-cast p0, Lpb0;

    .line 330
    .line 331
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;->$r8$lambda$qynShnDH1EKYkeaXnveY_I0znos(Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;Lpb0;)V

    .line 332
    .line 333
    .line 334
    return-void

    .line 335
    :pswitch_5
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 336
    .line 337
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;

    .line 338
    .line 339
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 340
    .line 341
    check-cast p0, Lm01;

    .line 342
    .line 343
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;->$r8$lambda$fNn2sods0o4EhIetJSRAYQ11CJQ(Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;Lm01;)V

    .line 344
    .line 345
    .line 346
    return-void

    .line 347
    :pswitch_6
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 348
    .line 349
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;

    .line 350
    .line 351
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 352
    .line 353
    check-cast p0, Lsb0;

    .line 354
    .line 355
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;->$r8$lambda$jigFRmIFm0Qy9WlfkuNIm3MbEEk(Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;Lsb0;)V

    .line 356
    .line 357
    .line 358
    return-void

    .line 359
    :pswitch_7
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 360
    .line 361
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/createpublickeycredential/CredentialProviderCreatePublicKeyCredentialController;

    .line 362
    .line 363
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 364
    .line 365
    check-cast p0, Lgq;

    .line 366
    .line 367
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/createpublickeycredential/CredentialProviderCreatePublicKeyCredentialController;->$r8$lambda$JQpD973YytEMzThng4Yv_N47YvY(Landroidx/credentials/playservices/controllers/identityauth/createpublickeycredential/CredentialProviderCreatePublicKeyCredentialController;Lgq;)V

    .line 368
    .line 369
    .line 370
    return-void

    .line 371
    :pswitch_8
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 372
    .line 373
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;

    .line 374
    .line 375
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 376
    .line 377
    check-cast p0, Lgq;

    .line 378
    .line 379
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;->$r8$lambda$Ouy92hLAUwNAoROWelNBYm7ZzyE(Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;Lgq;)V

    .line 380
    .line 381
    .line 382
    return-void

    .line 383
    :pswitch_9
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 384
    .line 385
    check-cast v0, Ljr;

    .line 386
    .line 387
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 388
    .line 389
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/CredentialProviderController;->$r8$lambda$6Usb3RlKxkx2BBb45dTT9Y_sTP8(Ljr;Ljava/lang/Object;)V

    .line 390
    .line 391
    .line 392
    return-void

    .line 393
    :pswitch_a
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 394
    .line 395
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;

    .line 396
    .line 397
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 398
    .line 399
    check-cast p0, Lm01;

    .line 400
    .line 401
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;->$r8$lambda$bX94tmVfw35tJWeqEKGAQZzZkaQ(Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;Lm01;)V

    .line 402
    .line 403
    .line 404
    return-void

    .line 405
    :pswitch_b
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 406
    .line 407
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;

    .line 408
    .line 409
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 410
    .line 411
    check-cast p0, Lpb0;

    .line 412
    .line 413
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;->$r8$lambda$7zoW7PVK_eq8WIYlTX7GtGZEz6c(Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;Lpb0;)V

    .line 414
    .line 415
    .line 416
    return-void

    .line 417
    :pswitch_c
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 418
    .line 419
    check-cast v0, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;

    .line 420
    .line 421
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 422
    .line 423
    check-cast p0, Lsb0;

    .line 424
    .line 425
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;->$r8$lambda$_RaDe6ZUbrDHSJWX8gfn1FerUD0(Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;Lsb0;)V

    .line 426
    .line 427
    .line 428
    return-void

    .line 429
    :pswitch_d
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 430
    .line 431
    check-cast v0, Landroidx/credentials/playservices/controllers/identitycredentials/createpublickeycredential/CreatePublicKeyCredentialController;

    .line 432
    .line 433
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 434
    .line 435
    check-cast p0, Lgq;

    .line 436
    .line 437
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identitycredentials/createpublickeycredential/CreatePublicKeyCredentialController;->$r8$lambda$87J9bQWIR7JRQRUDAAURv25N6wY(Landroidx/credentials/playservices/controllers/identitycredentials/createpublickeycredential/CreatePublicKeyCredentialController;Lgq;)V

    .line 438
    .line 439
    .line 440
    return-void

    .line 441
    :pswitch_e
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 442
    .line 443
    check-cast v0, Ljr;

    .line 444
    .line 445
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 446
    .line 447
    check-cast p0, Lbq;

    .line 448
    .line 449
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identitycredentials/createpublickeycredential/CreatePublicKeyCredentialController;->$r8$lambda$BRPev__kVq7w295qbsSiomk3uFU(Ljr;Lbq;)V

    .line 450
    .line 451
    .line 452
    return-void

    .line 453
    :pswitch_f
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 454
    .line 455
    check-cast v0, Landroidx/credentials/playservices/controllers/identitycredentials/createpasswordcredential/CreatePasswordCredentialController;

    .line 456
    .line 457
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 458
    .line 459
    check-cast p0, Lgq;

    .line 460
    .line 461
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identitycredentials/createpasswordcredential/CreatePasswordCredentialController;->$r8$lambda$XIRfo0sGk007R50jaDwwyr4p0aU(Landroidx/credentials/playservices/controllers/identitycredentials/createpasswordcredential/CreatePasswordCredentialController;Lgq;)V

    .line 462
    .line 463
    .line 464
    return-void

    .line 465
    :pswitch_10
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 466
    .line 467
    check-cast v0, Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;

    .line 468
    .line 469
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 470
    .line 471
    check-cast p0, Lgq;

    .line 472
    .line 473
    invoke-static {v0, p0}, Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;->$r8$lambda$274CEehyqW22xyQS_KeKm1ZXMUE(Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;Lgq;)V

    .line 474
    .line 475
    .line 476
    return-void

    .line 477
    :pswitch_11
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 478
    .line 479
    check-cast v0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 480
    .line 481
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 482
    .line 483
    check-cast p0, Lut0;

    .line 484
    .line 485
    iget-object v1, v0, Lqn;->V:Lam0;

    .line 486
    .line 487
    new-instance v2, Lin;

    .line 488
    .line 489
    invoke-direct {v2, p0, v0}, Lin;-><init>(Lut0;Lrn;)V

    .line 490
    .line 491
    .line 492
    invoke-virtual {v1, v2}, Lam0;->a(Lxl0;)V

    .line 493
    .line 494
    .line 495
    return-void

    .line 496
    :pswitch_12
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 497
    .line 498
    check-cast v0, Ld11;

    .line 499
    .line 500
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 501
    .line 502
    check-cast p0, Le11;

    .line 503
    .line 504
    invoke-interface {v0, p0}, Ld11;->t(Le11;)V

    .line 505
    .line 506
    .line 507
    return-void

    .line 508
    :pswitch_13
    invoke-direct {p0}, Lc3;->a()V

    .line 509
    .line 510
    .line 511
    return-void

    .line 512
    :pswitch_14
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 513
    .line 514
    check-cast v0, Lpo;

    .line 515
    .line 516
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 517
    .line 518
    check-cast p0, La7;

    .line 519
    .line 520
    invoke-interface {v0, p0}, Lpo;->accept(Ljava/lang/Object;)V

    .line 521
    .line 522
    .line 523
    return-void

    .line 524
    :pswitch_15
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 525
    .line 526
    check-cast v0, Lch;

    .line 527
    .line 528
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 529
    .line 530
    check-cast p0, Lvf;

    .line 531
    .line 532
    iget-object v2, v0, Lch;->a:Ljava/lang/Object;

    .line 533
    .line 534
    monitor-enter v2

    .line 535
    :try_start_4
    iget-object v3, v0, Lch;->c:Ljava/util/HashSet;

    .line 536
    .line 537
    invoke-virtual {v3, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 538
    .line 539
    .line 540
    iget-object p0, v0, Lch;->c:Ljava/util/HashSet;

    .line 541
    .line 542
    invoke-virtual {p0}, Ljava/util/HashSet;->isEmpty()Z

    .line 543
    .line 544
    .line 545
    move-result p0

    .line 546
    if-eqz p0, :cond_3

    .line 547
    .line 548
    iget-object p0, v0, Lch;->e:Lfb;

    .line 549
    .line 550
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 551
    .line 552
    .line 553
    iget-object p0, v0, Lch;->e:Lfb;

    .line 554
    .line 555
    invoke-virtual {p0, v1}, Lfb;->a(Ljava/lang/Object;)Z

    .line 556
    .line 557
    .line 558
    iput-object v1, v0, Lch;->e:Lfb;

    .line 559
    .line 560
    iput-object v1, v0, Lch;->d:Lkn0;

    .line 561
    .line 562
    goto :goto_2

    .line 563
    :catchall_2
    move-exception p0

    .line 564
    goto :goto_3

    .line 565
    :cond_3
    :goto_2
    monitor-exit v2

    .line 566
    return-void

    .line 567
    :goto_3
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 568
    throw p0

    .line 569
    :pswitch_16
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 570
    .line 571
    check-cast v0, Ltf;

    .line 572
    .line 573
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 574
    .line 575
    check-cast p0, Lug;

    .line 576
    .line 577
    invoke-interface {v0}, Ltf;->G()Lyr0;

    .line 578
    .line 579
    .line 580
    move-result-object v0

    .line 581
    invoke-virtual {v0, p0}, Lyr0;->f(Lmt0;)V

    .line 582
    .line 583
    .line 584
    return-void

    .line 585
    :pswitch_17
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 586
    .line 587
    check-cast v0, Lvf;

    .line 588
    .line 589
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 590
    .line 591
    check-cast p0, Lmt0;

    .line 592
    .line 593
    invoke-interface {v0}, Lvf;->k()Ltf;

    .line 594
    .line 595
    .line 596
    move-result-object v0

    .line 597
    invoke-interface {v0}, Ltf;->G()Lyr0;

    .line 598
    .line 599
    .line 600
    move-result-object v0

    .line 601
    invoke-virtual {v0, p0}, Lyr0;->j(Lmt0;)V

    .line 602
    .line 603
    .line 604
    return-void

    .line 605
    :pswitch_18
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 606
    .line 607
    check-cast v0, Lwg;

    .line 608
    .line 609
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 610
    .line 611
    check-cast p0, Ljava/util/Set;

    .line 612
    .line 613
    iget-object v0, v0, Lwg;->a:Lol0;

    .line 614
    .line 615
    invoke-static {}, Lnh2;->a()V

    .line 616
    .line 617
    .line 618
    iget-object v1, v0, Lol0;->a:Ljava/lang/Object;

    .line 619
    .line 620
    monitor-enter v1

    .line 621
    :try_start_5
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 622
    .line 623
    .line 624
    move-result-object p0

    .line 625
    :cond_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 626
    .line 627
    .line 628
    move-result v3

    .line 629
    if-eqz v3, :cond_7

    .line 630
    .line 631
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 632
    .line 633
    .line 634
    move-result-object v3

    .line 635
    check-cast v3, Lrf;

    .line 636
    .line 637
    iget-object v4, v0, Lol0;->h:Ljava/util/HashMap;

    .line 638
    .line 639
    invoke-virtual {v4}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    .line 640
    .line 641
    .line 642
    move-result-object v4

    .line 643
    new-instance v5, Ljava/util/ArrayList;

    .line 644
    .line 645
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 646
    .line 647
    .line 648
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 649
    .line 650
    .line 651
    move-result-object v4

    .line 652
    :cond_5
    :goto_4
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 653
    .line 654
    .line 655
    move-result v6

    .line 656
    if-eqz v6, :cond_6

    .line 657
    .line 658
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 659
    .line 660
    .line 661
    move-result-object v6

    .line 662
    move-object v7, v6

    .line 663
    check-cast v7, Lrf;

    .line 664
    .line 665
    iget-object v7, v7, Lrf;->a:Ljava/util/ArrayList;

    .line 666
    .line 667
    iget-object v8, v3, Lrf;->a:Ljava/util/ArrayList;

    .line 668
    .line 669
    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 670
    .line 671
    .line 672
    move-result v7

    .line 673
    if-eqz v7, :cond_5

    .line 674
    .line 675
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 676
    .line 677
    .line 678
    goto :goto_4

    .line 679
    :catchall_3
    move-exception p0

    .line 680
    goto :goto_6

    .line 681
    :cond_6
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 682
    .line 683
    .line 684
    move-result v3

    .line 685
    move v4, v2

    .line 686
    :goto_5
    if-ge v4, v3, :cond_4

    .line 687
    .line 688
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 689
    .line 690
    .line 691
    move-result-object v6

    .line 692
    add-int/lit8 v4, v4, 0x1

    .line 693
    .line 694
    check-cast v6, Lrf;

    .line 695
    .line 696
    iget-object v7, v0, Lol0;->h:Ljava/util/HashMap;

    .line 697
    .line 698
    invoke-virtual {v7, v6}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 699
    .line 700
    .line 701
    goto :goto_5

    .line 702
    :cond_7
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 703
    .line 704
    monitor-exit v1

    .line 705
    return-void

    .line 706
    :goto_6
    monitor-exit v1

    .line 707
    throw p0

    .line 708
    :pswitch_19
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 709
    .line 710
    check-cast v0, Lli;

    .line 711
    .line 712
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 713
    .line 714
    check-cast p0, Landroid/hardware/camera2/CameraCaptureSession;

    .line 715
    .line 716
    iget-object v0, v0, Lli;->a:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 717
    .line 718
    const/4 v1, -0x1

    .line 719
    invoke-virtual {v0, p0, v1}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureSequenceAborted(Landroid/hardware/camera2/CameraCaptureSession;I)V

    .line 720
    .line 721
    .line 722
    return-void

    .line 723
    :pswitch_1a
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 724
    .line 725
    check-cast v0, Lc9;

    .line 726
    .line 727
    const-string v2, "MOBILE_SCANNER_BARCODE_ERROR"

    .line 728
    .line 729
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 730
    .line 731
    check-cast p0, Ljava/lang/String;

    .line 732
    .line 733
    iget-object v0, v0, Lc9;->c:Lg00;

    .line 734
    .line 735
    if-eqz v0, :cond_8

    .line 736
    .line 737
    invoke-virtual {v0, v2, p0, v1}, Lg00;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 738
    .line 739
    .line 740
    :cond_8
    return-void

    .line 741
    :pswitch_1b
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 742
    .line 743
    check-cast v0, Lc9;

    .line 744
    .line 745
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 746
    .line 747
    check-cast p0, Ljava/util/Map;

    .line 748
    .line 749
    iget-object v0, v0, Lc9;->c:Lg00;

    .line 750
    .line 751
    if-eqz v0, :cond_9

    .line 752
    .line 753
    invoke-virtual {v0, p0}, Lg00;->b(Ljava/lang/Object;)V

    .line 754
    .line 755
    .line 756
    :cond_9
    return-void

    .line 757
    :pswitch_1c
    iget-object v0, p0, Lc3;->W:Ljava/lang/Object;

    .line 758
    .line 759
    check-cast v0, Ld3;

    .line 760
    .line 761
    iget-object p0, p0, Lc3;->X:Ljava/lang/Object;

    .line 762
    .line 763
    check-cast p0, Lpg0;

    .line 764
    .line 765
    invoke-interface {p0, v0}, Lpg0;->c(Lqg0;)V

    .line 766
    .line 767
    .line 768
    return-void

    .line 769
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
