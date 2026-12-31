.class public final La32;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lbu0;
.implements Lzt0;
.implements Lwt0;


# instance fields
.field public final synthetic V:I

.field public final W:Ljava/util/concurrent/Executor;

.field public final X:Ljava/lang/Object;

.field public final Y:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/util/concurrent/Executor;Lbu0;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, La32;->V:I

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, La32;->X:Ljava/lang/Object;

    iput-object p1, p0, La32;->W:Ljava/util/concurrent/Executor;

    iput-object p2, p0, La32;->Y:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/concurrent/Executor;Ljava/lang/Object;Lso2;I)V
    .locals 0

    .line 22
    iput p4, p0, La32;->V:I

    iput-object p1, p0, La32;->W:Ljava/util/concurrent/Executor;

    iput-object p2, p0, La32;->X:Ljava/lang/Object;

    iput-object p3, p0, La32;->Y:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Lwt0;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, La32;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    new-instance v0, Ljava/lang/Object;

    .line 8
    .line 9
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, La32;->X:Ljava/lang/Object;

    .line 13
    .line 14
    iput-object p1, p0, La32;->W:Ljava/util/concurrent/Executor;

    .line 15
    .line 16
    iput-object p2, p0, La32;->Y:Ljava/lang/Object;

    .line 17
    .line 18
    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Lxt0;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, La32;->V:I

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, La32;->X:Ljava/lang/Object;

    iput-object p1, p0, La32;->W:Ljava/util/concurrent/Executor;

    iput-object p2, p0, La32;->Y:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Lzt0;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, La32;->V:I

    .line 20
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, La32;->X:Ljava/lang/Object;

    iput-object p1, p0, La32;->W:Ljava/util/concurrent/Executor;

    iput-object p2, p0, La32;->Y:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, La32;->V:I

    .line 2
    .line 3
    iget-object p0, p0, La32;->Y:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lso2;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lso2;->k(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    check-cast p0, Lso2;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Lso2;->k(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public b()V
    .locals 1

    .line 1
    iget v0, p0, La32;->V:I

    .line 2
    .line 3
    iget-object p0, p0, La32;->Y:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lso2;

    .line 9
    .line 10
    invoke-virtual {p0}, Lso2;->l()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    check-cast p0, Lso2;

    .line 15
    .line 16
    invoke-virtual {p0}, Lso2;->l()V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final c(Llf1;)V
    .locals 4

    .line 1
    iget v0, p0, La32;->V:I

    .line 2
    .line 3
    const/16 v1, 0xd

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    new-instance v0, Lna0;

    .line 10
    .line 11
    const/16 v1, 0x11

    .line 12
    .line 13
    invoke-direct {v0, p0, p1, v1, v2}, Lna0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 14
    .line 15
    .line 16
    iget-object p0, p0, La32;->W:Ljava/util/concurrent/Executor;

    .line 17
    .line 18
    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_0
    invoke-virtual {p1}, Llf1;->g()Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    iget-object v0, p0, La32;->X:Ljava/lang/Object;

    .line 29
    .line 30
    monitor-enter v0

    .line 31
    :try_start_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    iget-object v0, p0, La32;->W:Ljava/util/concurrent/Executor;

    .line 33
    .line 34
    new-instance v1, Lna0;

    .line 35
    .line 36
    const/16 v3, 0x10

    .line 37
    .line 38
    invoke-direct {v1, p0, p1, v3, v2}, Lna0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 39
    .line 40
    .line 41
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 42
    .line 43
    .line 44
    goto :goto_0

    .line 45
    :catchall_0
    move-exception p0

    .line 46
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 47
    throw p0

    .line 48
    :cond_0
    :goto_0
    return-void

    .line 49
    :pswitch_1
    invoke-virtual {p1}, Llf1;->g()Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-nez v0, :cond_2

    .line 54
    .line 55
    move-object v0, p1

    .line 56
    check-cast v0, Lso2;

    .line 57
    .line 58
    iget-boolean v0, v0, Lso2;->d:Z

    .line 59
    .line 60
    if-nez v0, :cond_2

    .line 61
    .line 62
    iget-object v0, p0, La32;->X:Ljava/lang/Object;

    .line 63
    .line 64
    monitor-enter v0

    .line 65
    :try_start_2
    iget-object v1, p0, La32;->Y:Ljava/lang/Object;

    .line 66
    .line 67
    check-cast v1, Lzt0;

    .line 68
    .line 69
    if-nez v1, :cond_1

    .line 70
    .line 71
    monitor-exit v0

    .line 72
    goto :goto_2

    .line 73
    :catchall_1
    move-exception p0

    .line 74
    goto :goto_1

    .line 75
    :cond_1
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 76
    iget-object v0, p0, La32;->W:Ljava/util/concurrent/Executor;

    .line 77
    .line 78
    new-instance v1, Lna0;

    .line 79
    .line 80
    const/16 v3, 0xf

    .line 81
    .line 82
    invoke-direct {v1, p0, p1, v3, v2}, Lna0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 83
    .line 84
    .line 85
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 86
    .line 87
    .line 88
    goto :goto_2

    .line 89
    :goto_1
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 90
    throw p0

    .line 91
    :cond_2
    :goto_2
    return-void

    .line 92
    :pswitch_2
    iget-object v0, p0, La32;->X:Ljava/lang/Object;

    .line 93
    .line 94
    monitor-enter v0

    .line 95
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 96
    iget-object v0, p0, La32;->W:Ljava/util/concurrent/Executor;

    .line 97
    .line 98
    new-instance v1, Lna0;

    .line 99
    .line 100
    const/16 v3, 0xe

    .line 101
    .line 102
    invoke-direct {v1, p0, p1, v3, v2}, Lna0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 103
    .line 104
    .line 105
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :catchall_2
    move-exception p0

    .line 110
    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 111
    throw p0

    .line 112
    :pswitch_3
    check-cast p1, Lso2;

    .line 113
    .line 114
    iget-boolean p1, p1, Lso2;->d:Z

    .line 115
    .line 116
    if-eqz p1, :cond_3

    .line 117
    .line 118
    iget-object p1, p0, La32;->X:Ljava/lang/Object;

    .line 119
    .line 120
    monitor-enter p1

    .line 121
    :try_start_6
    monitor-exit p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 122
    iget-object p1, p0, La32;->W:Ljava/util/concurrent/Executor;

    .line 123
    .line 124
    new-instance v0, Low;

    .line 125
    .line 126
    invoke-direct {v0, v1, p0}, Low;-><init>(ILjava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 130
    .line 131
    .line 132
    goto :goto_3

    .line 133
    :catchall_3
    move-exception p0

    .line 134
    :try_start_7
    monitor-exit p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 135
    throw p0

    .line 136
    :cond_3
    :goto_3
    return-void

    .line 137
    :pswitch_4
    new-instance v0, Lna0;

    .line 138
    .line 139
    invoke-direct {v0, p0, p1, v1, v2}, Lna0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 140
    .line 141
    .line 142
    iget-object p0, p0, La32;->W:Ljava/util/concurrent/Executor;

    .line 143
    .line 144
    invoke-interface {p0, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 145
    .line 146
    .line 147
    return-void

    .line 148
    nop

    .line 149
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public onFailure(Ljava/lang/Exception;)V
    .locals 1

    .line 1
    iget v0, p0, La32;->V:I

    .line 2
    .line 3
    iget-object p0, p0, La32;->Y:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lso2;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lso2;->j(Ljava/lang/Exception;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    check-cast p0, Lso2;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Lso2;->j(Ljava/lang/Exception;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
