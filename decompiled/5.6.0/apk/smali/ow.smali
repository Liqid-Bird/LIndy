.class public final Low;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final W:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 11
    iput p1, p0, Low;->V:I

    iput-object p2, p0, Low;->W:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lzo1;Lff;)V
    .locals 0

    .line 1
    const/16 p1, 0xc

    .line 2
    .line 3
    iput p1, p0, Low;->V:I

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p2, p0, Low;->W:Ljava/lang/Object;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public a()V
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    move v1, v0

    .line 3
    :goto_0
    :try_start_0
    iget-object v2, p0, Low;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v2, Lt51;

    .line 6
    .line 7
    iget-object v2, v2, Lt51;->V:Ljava/util/ArrayDeque;

    .line 8
    .line 9
    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 10
    if-nez v0, :cond_1

    .line 11
    .line 12
    :try_start_1
    iget-object v0, p0, Low;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, Lt51;

    .line 15
    .line 16
    iget-object v3, v0, Lt51;->Y:Ls51;

    .line 17
    .line 18
    sget-object v4, Ls51;->RUNNING:Ls51;

    .line 19
    .line 20
    if-ne v3, v4, :cond_0

    .line 21
    .line 22
    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    if-eqz v1, :cond_2

    .line 24
    .line 25
    :goto_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-virtual {p0}, Ljava/lang/Thread;->interrupt()V

    .line 30
    .line 31
    .line 32
    goto :goto_2

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    goto :goto_3

    .line 35
    :cond_0
    :try_start_2
    iget-wide v5, v0, Lt51;->Z:J

    .line 36
    .line 37
    const-wide/16 v7, 0x1

    .line 38
    .line 39
    add-long/2addr v5, v7

    .line 40
    iput-wide v5, v0, Lt51;->Z:J

    .line 41
    .line 42
    iput-object v4, v0, Lt51;->Y:Ls51;

    .line 43
    .line 44
    const/4 v0, 0x1

    .line 45
    :cond_1
    iget-object v3, p0, Low;->W:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast v3, Lt51;

    .line 48
    .line 49
    iget-object v3, v3, Lt51;->V:Ljava/util/ArrayDeque;

    .line 50
    .line 51
    invoke-virtual {v3}, Ljava/util/ArrayDeque;->poll()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v3

    .line 55
    check-cast v3, Ljava/lang/Runnable;

    .line 56
    .line 57
    if-nez v3, :cond_3

    .line 58
    .line 59
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast p0, Lt51;

    .line 62
    .line 63
    sget-object v0, Ls51;->IDLE:Ls51;

    .line 64
    .line 65
    iput-object v0, p0, Lt51;->Y:Ls51;

    .line 66
    .line 67
    monitor-exit v2

    .line 68
    if-eqz v1, :cond_2

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_2
    :goto_2
    return-void

    .line 72
    :cond_3
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 73
    :try_start_3
    invoke-static {}, Ljava/lang/Thread;->interrupted()Z

    .line 74
    .line 75
    .line 76
    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 77
    or-int/2addr v1, v2

    .line 78
    :try_start_4
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 79
    .line 80
    .line 81
    goto :goto_0

    .line 82
    :catchall_1
    move-exception p0

    .line 83
    goto :goto_4

    .line 84
    :catch_0
    move-exception v2

    .line 85
    :try_start_5
    const-string v4, "SequentialExecutor"

    .line 86
    .line 87
    new-instance v5, Ljava/lang/StringBuilder;

    .line 88
    .line 89
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 90
    .line 91
    .line 92
    const-string v6, "Exception while executing runnable "

    .line 93
    .line 94
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v3

    .line 104
    invoke-static {v4, v3, v2}, Lnf2;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 105
    .line 106
    .line 107
    goto :goto_0

    .line 108
    :goto_3
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 109
    :try_start_7
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 110
    :goto_4
    if-eqz v1, :cond_4

    .line 111
    .line 112
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 117
    .line 118
    .line 119
    :cond_4
    throw p0
.end method

.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Low;->V:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Low;->W:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, La32;

    .line 11
    .line 12
    iget-object v0, v0, La32;->X:Ljava/lang/Object;

    .line 13
    .line 14
    monitor-enter v0

    .line 15
    :try_start_0
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p0, La32;

    .line 18
    .line 19
    iget-object p0, p0, La32;->Y:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p0, Lwt0;

    .line 22
    .line 23
    invoke-interface {p0}, Lwt0;->b()V

    .line 24
    .line 25
    .line 26
    monitor-exit v0

    .line 27
    return-void

    .line 28
    :catchall_0
    move-exception p0

    .line 29
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    throw p0

    .line 31
    :pswitch_0
    throw v2

    .line 32
    :pswitch_1
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast p0, Lop1;

    .line 35
    .line 36
    iget-object p0, p0, Lop1;->h:Lep1;

    .line 37
    .line 38
    new-instance v0, Lmo;

    .line 39
    .line 40
    const/4 v1, 0x4

    .line 41
    invoke-direct {v0, v1, v2, v2}, Lmo;-><init>(ILandroid/app/PendingIntent;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p0, v0}, Lep1;->a(Lmo;)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :pswitch_2
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast p0, Loe1;

    .line 51
    .line 52
    iget-object p0, p0, Loe1;->V:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p0, Lcp1;

    .line 55
    .line 56
    iget-object p0, p0, Lcp1;->b:Lr3;

    .line 57
    .line 58
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v0

    .line 66
    const-string v1, " disconnecting because it was signed out."

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-interface {p0, v0}, Lr3;->b(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    return-void

    .line 76
    :pswitch_3
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast p0, Lcp1;

    .line 79
    .line 80
    invoke-virtual {p0}, Lcp1;->h()V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :pswitch_4
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast p0, Lx0;

    .line 87
    .line 88
    iget-object v0, p0, Lx0;->Z:Ljava/lang/Object;

    .line 89
    .line 90
    check-cast v0, Lh31;

    .line 91
    .line 92
    new-instance v1, Lmr1;

    .line 93
    .line 94
    const/16 v2, 0x1c

    .line 95
    .line 96
    invoke-direct {v1, v2, p0}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    invoke-virtual {v0, v1}, Lh31;->e(Lbf1;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    return-void

    .line 103
    :pswitch_5
    :try_start_1
    invoke-virtual {p0}, Low;->a()V
    :try_end_1
    .catch Ljava/lang/Error; {:try_start_1 .. :try_end_1} :catch_0

    .line 104
    .line 105
    .line 106
    return-void

    .line 107
    :catch_0
    move-exception v0

    .line 108
    iget-object v1, p0, Low;->W:Ljava/lang/Object;

    .line 109
    .line 110
    check-cast v1, Lt51;

    .line 111
    .line 112
    iget-object v1, v1, Lt51;->V:Ljava/util/ArrayDeque;

    .line 113
    .line 114
    monitor-enter v1

    .line 115
    :try_start_2
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast p0, Lt51;

    .line 118
    .line 119
    sget-object v2, Ls51;->IDLE:Ls51;

    .line 120
    .line 121
    iput-object v2, p0, Lt51;->Y:Ls51;

    .line 122
    .line 123
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 124
    throw v0

    .line 125
    :catchall_1
    move-exception p0

    .line 126
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 127
    throw p0

    .line 128
    :pswitch_6
    iget-object v0, p0, Low;->W:Ljava/lang/Object;

    .line 129
    .line 130
    check-cast v0, Lyr0;

    .line 131
    .line 132
    iget-object v0, v0, Lyr0;->a:Ljava/lang/Object;

    .line 133
    .line 134
    monitor-enter v0

    .line 135
    :try_start_4
    iget-object v1, p0, Low;->W:Ljava/lang/Object;

    .line 136
    .line 137
    check-cast v1, Lyr0;

    .line 138
    .line 139
    iget-object v1, v1, Lyr0;->f:Ljava/lang/Object;

    .line 140
    .line 141
    iget-object v2, p0, Low;->W:Ljava/lang/Object;

    .line 142
    .line 143
    check-cast v2, Lyr0;

    .line 144
    .line 145
    sget-object v3, Lyr0;->k:Ljava/lang/Object;

    .line 146
    .line 147
    iput-object v3, v2, Lyr0;->f:Ljava/lang/Object;

    .line 148
    .line 149
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 150
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 151
    .line 152
    check-cast p0, Lyr0;

    .line 153
    .line 154
    invoke-virtual {p0, v1}, Lyr0;->l(Ljava/lang/Object;)V

    .line 155
    .line 156
    .line 157
    return-void

    .line 158
    :catchall_2
    move-exception p0

    .line 159
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 160
    throw p0

    .line 161
    :pswitch_7
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 162
    .line 163
    check-cast p0, Lgn0;

    .line 164
    .line 165
    iput-object v2, p0, Lgn0;->W:Ljava/util/ArrayList;

    .line 166
    .line 167
    iput-object v2, p0, Lgn0;->V:Ljava/util/ArrayList;

    .line 168
    .line 169
    return-void

    .line 170
    :pswitch_8
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 171
    .line 172
    check-cast p0, Lo4;

    .line 173
    .line 174
    iget-object v0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 175
    .line 176
    check-cast v0, Lee0;

    .line 177
    .line 178
    iget-object v1, v0, Lee0;->V:Ljava/util/concurrent/atomic/AtomicReference;

    .line 179
    .line 180
    invoke-virtual {v1, v2}, Ljava/util/concurrent/atomic/AtomicReference;->getAndSet(Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v1

    .line 184
    if-eqz v1, :cond_0

    .line 185
    .line 186
    iget-object p0, p0, Lo4;->W:Ljava/lang/Object;

    .line 187
    .line 188
    check-cast p0, Landroid/os/Handler;

    .line 189
    .line 190
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 191
    .line 192
    .line 193
    :cond_0
    return-void

    .line 194
    :pswitch_9
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 195
    .line 196
    check-cast p0, Lkn0;

    .line 197
    .line 198
    invoke-interface {p0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 199
    .line 200
    .line 201
    return-void

    .line 202
    :pswitch_a
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 203
    .line 204
    check-cast p0, Lk80;

    .line 205
    .line 206
    invoke-virtual {p0, v1}, Lk80;->z(Z)Z

    .line 207
    .line 208
    .line 209
    return-void

    .line 210
    :pswitch_b
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast p0, Lw70;

    .line 213
    .line 214
    iget-object v0, p0, Lw70;->C0:Lv70;

    .line 215
    .line 216
    if-eqz v0, :cond_1

    .line 217
    .line 218
    invoke-virtual {p0}, Lw70;->d()Lv70;

    .line 219
    .line 220
    .line 221
    :cond_1
    return-void

    .line 222
    :pswitch_c
    iget-object p0, p0, Low;->W:Ljava/lang/Object;

    .line 223
    .line 224
    check-cast p0, Ltw;

    .line 225
    .line 226
    iget-object v0, p0, Ltw;->O0:Lqw;

    .line 227
    .line 228
    iget-object p0, p0, Ltw;->W0:Landroid/app/Dialog;

    .line 229
    .line 230
    invoke-virtual {v0, p0}, Lqw;->onDismiss(Landroid/content/DialogInterface;)V

    .line 231
    .line 232
    .line 233
    return-void

    .line 234
    nop

    .line 235
    :pswitch_data_0
    .packed-switch 0x0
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
