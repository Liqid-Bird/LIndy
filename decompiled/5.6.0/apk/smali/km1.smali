.class public final Lkm1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lnd0;

.field public final c:Lup;

.field public final d:I

.field public final e:Ljava/lang/Object;

.field public f:Z

.field public g:Ldm1;

.field public final h:Lv61;

.field public final i:Lq30;

.field public j:Lgh;

.field public k:Lib1;

.field public l:Lgs0;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lnd0;Lup;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lkm1;->a:Ljava/lang/String;

    .line 11
    .line 12
    iput-object p2, p0, Lkm1;->b:Lnd0;

    .line 13
    .line 14
    iput-object p3, p0, Lkm1;->c:Lup;

    .line 15
    .line 16
    sget-object p1, Ljm1;->a:Lk5;

    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    sget-object p2, Lk5;->b:Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;

    .line 22
    .line 23
    invoke-virtual {p2, p1}, Ljava/util/concurrent/atomic/AtomicIntegerFieldUpdater;->incrementAndGet(Ljava/lang/Object;)I

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    iput p1, p0, Lkm1;->d:I

    .line 28
    .line 29
    new-instance p1, Ljava/lang/Object;

    .line 30
    .line 31
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object p1, p0, Lkm1;->e:Ljava/lang/Object;

    .line 35
    .line 36
    const/4 p1, 0x3

    .line 37
    sget-object p2, Ly9;->SUSPEND:Ly9;

    .line 38
    .line 39
    const/4 p3, 0x1

    .line 40
    invoke-static {p3, p1, p2}, Lfu1;->a(IILy9;)Lv61;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    iput-object p1, p0, Lkm1;->h:Lv61;

    .line 45
    .line 46
    invoke-static {p1}, Lbt1;->a(Lq30;)Lq30;

    .line 47
    .line 48
    .line 49
    move-result-object p2

    .line 50
    iput-object p2, p0, Lkm1;->i:Lq30;

    .line 51
    .line 52
    sget-object p2, Lvh;->a:Lvh;

    .line 53
    .line 54
    iput-object p2, p0, Lkm1;->j:Lgh;

    .line 55
    .line 56
    invoke-virtual {p1, p2}, Lv61;->r(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result p0

    .line 60
    if-eqz p0, :cond_0

    .line 61
    .line 62
    return-void

    .line 63
    :cond_0
    const-string p0, "Check failed."

    .line 64
    .line 65
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    const/4 p0, 0x0

    .line 69
    throw p0
.end method


# virtual methods
.method public final a(Lte;)V
    .locals 12

    .line 1
    const-string v0, "Disconnecting "

    .line 2
    .line 3
    iget-object v1, p0, Lkm1;->e:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_0
    iget-boolean v2, p0, Lkm1;->f:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 7
    .line 8
    if-eqz v2, :cond_0

    .line 9
    .line 10
    monitor-exit v1

    .line 11
    return-void

    .line 12
    :cond_0
    const/4 v2, 0x1

    .line 13
    :try_start_1
    iput-boolean v2, p0, Lkm1;->f:Z

    .line 14
    .line 15
    const-string v3, "CXCP"

    .line 16
    .line 17
    new-instance v4, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    iget-object v0, p0, Lkm1;->g:Ldm1;

    .line 33
    .line 34
    if-eqz v0, :cond_1

    .line 35
    .line 36
    iget-object v3, v0, Ldm1;->W:Ljava/lang/Object;

    .line 37
    .line 38
    monitor-enter v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 39
    :try_start_2
    iput-boolean v2, v0, Ldm1;->X:Z

    .line 40
    .line 41
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 42
    .line 43
    :try_start_3
    monitor-exit v3

    .line 44
    goto :goto_0

    .line 45
    :catchall_0
    move-exception v0

    .line 46
    move-object p0, v0

    .line 47
    monitor-exit v3

    .line 48
    throw p0

    .line 49
    :cond_1
    :goto_0
    iget-object v0, p0, Lkm1;->k:Lib1;

    .line 50
    .line 51
    const/4 v2, 0x0

    .line 52
    if-eqz v0, :cond_2

    .line 53
    .line 54
    invoke-virtual {v0, v2}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 55
    .line 56
    .line 57
    goto :goto_1

    .line 58
    :catchall_1
    move-exception v0

    .line 59
    move-object p0, v0

    .line 60
    goto :goto_2

    .line 61
    :cond_2
    :goto_1
    iget-object v0, p0, Lkm1;->l:Lgs0;

    .line 62
    .line 63
    if-eqz v0, :cond_3

    .line 64
    .line 65
    invoke-virtual {v0}, Lgs0;->b()Z

    .line 66
    .line 67
    .line 68
    :cond_3
    iget-object v3, p0, Lkm1;->e:Ljava/lang/Object;

    .line 69
    .line 70
    monitor-enter v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 71
    :try_start_4
    iget-object v0, p0, Lkm1;->j:Lgh;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 72
    .line 73
    :try_start_5
    monitor-exit v3

    .line 74
    instance-of v3, v0, Llh;

    .line 75
    .line 76
    if-nez v3, :cond_5

    .line 77
    .line 78
    instance-of v0, v0, Lmh;

    .line 79
    .line 80
    if-nez v0, :cond_4

    .line 81
    .line 82
    new-instance v0, Lmh;

    .line 83
    .line 84
    invoke-direct {v0, v2}, Lmh;-><init>(Lte;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0, v0}, Lkm1;->b(Lgh;)V

    .line 88
    .line 89
    .line 90
    :cond_4
    new-instance v2, Llh;

    .line 91
    .line 92
    iget-object v3, p0, Lkm1;->a:Ljava/lang/String;

    .line 93
    .line 94
    sget-object v4, Lul;->APP_DISCONNECTED:Lul;

    .line 95
    .line 96
    const/4 v10, 0x0

    .line 97
    const/4 v9, 0x0

    .line 98
    const/4 v8, 0x0

    .line 99
    const/4 v7, 0x0

    .line 100
    const/4 v6, 0x0

    .line 101
    const/4 v5, 0x0

    .line 102
    move-object v11, p1

    .line 103
    invoke-direct/range {v2 .. v11}, Llh;-><init>(Ljava/lang/String;Lul;Ljava/lang/Integer;Lzx;Ljava/lang/Throwable;Lzx;Lzx;Lzx;Lte;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {p0, v2}, Lkm1;->b(Lgh;)V

    .line 107
    .line 108
    .line 109
    :cond_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 110
    .line 111
    monitor-exit v1

    .line 112
    return-void

    .line 113
    :catchall_2
    move-exception v0

    .line 114
    move-object p0, v0

    .line 115
    :try_start_6
    monitor-exit v3

    .line 116
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 117
    :goto_2
    monitor-exit v1

    .line 118
    throw p0
.end method

.method public final b(Lgh;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lkm1;->j:Lgh;

    .line 2
    .line 3
    iget-object v0, p0, Lkm1;->h:Lv61;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lv61;->r(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    const-string v1, "Failed to emit "

    .line 15
    .line 16
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string p1, " in "

    .line 23
    .line 24
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 35
    .line 36
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "VirtualCamera-"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget p0, p0, Lkm1;->d:I

    .line 9
    .line 10
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method
