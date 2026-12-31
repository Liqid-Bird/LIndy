.class public final Llc0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field public static final o:Lcom/google/android/gms/common/api/Status;

.field public static final p:Lcom/google/android/gms/common/api/Status;

.field public static final q:Ljava/lang/Object;

.field public static r:Llc0;


# instance fields
.field public a:J

.field public b:Z

.field public c:Lqf1;

.field public d:Lvh0;

.field public final e:Landroid/content/Context;

.field public final f:Lhc0;

.field public final g:Loe1;

.field public final h:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final i:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final j:Ljava/util/concurrent/ConcurrentHashMap;

.field public final k:Lz4;

.field public final l:Lz4;

.field public final m:Ljq1;

.field public volatile n:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const-string v2, "Sign-out occurred while this API call was in progress."

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    invoke-direct {v0, v1, v2, v3, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Llc0;->o:Lcom/google/android/gms/common/api/Status;

    .line 11
    .line 12
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 13
    .line 14
    const-string v2, "The user must be signed in to make this API call."

    .line 15
    .line 16
    invoke-direct {v0, v1, v2, v3, v3}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Llc0;->p:Lcom/google/android/gms/common/api/Status;

    .line 20
    .line 21
    new-instance v0, Ljava/lang/Object;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    sput-object v0, Llc0;->q:Ljava/lang/Object;

    .line 27
    .line 28
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;)V
    .locals 6

    .line 1
    sget-object v0, Lhc0;->d:Lhc0;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const-wide/16 v1, 0x2710

    .line 7
    .line 8
    iput-wide v1, p0, Llc0;->a:J

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    iput-boolean v1, p0, Llc0;->b:Z

    .line 12
    .line 13
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v2, v3}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object v2, p0, Llc0;->h:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 20
    .line 21
    new-instance v2, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 22
    .line 23
    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 24
    .line 25
    .line 26
    iput-object v2, p0, Llc0;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 27
    .line 28
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    .line 29
    .line 30
    const/4 v4, 0x5

    .line 31
    const/high16 v5, 0x3f400000    # 0.75f

    .line 32
    .line 33
    invoke-direct {v2, v4, v5, v3}, Ljava/util/concurrent/ConcurrentHashMap;-><init>(IFI)V

    .line 34
    .line 35
    .line 36
    iput-object v2, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 37
    .line 38
    new-instance v2, Lz4;

    .line 39
    .line 40
    invoke-direct {v2, v1}, Lz4;-><init>(I)V

    .line 41
    .line 42
    .line 43
    iput-object v2, p0, Llc0;->k:Lz4;

    .line 44
    .line 45
    new-instance v2, Lz4;

    .line 46
    .line 47
    invoke-direct {v2, v1}, Lz4;-><init>(I)V

    .line 48
    .line 49
    .line 50
    iput-object v2, p0, Llc0;->l:Lz4;

    .line 51
    .line 52
    iput-boolean v3, p0, Llc0;->n:Z

    .line 53
    .line 54
    iput-object p1, p0, Llc0;->e:Landroid/content/Context;

    .line 55
    .line 56
    new-instance v2, Ljq1;

    .line 57
    .line 58
    invoke-direct {v2, p2, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    .line 59
    .line 60
    .line 61
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 62
    .line 63
    .line 64
    iput-object v2, p0, Llc0;->m:Ljq1;

    .line 65
    .line 66
    iput-object v0, p0, Llc0;->f:Lhc0;

    .line 67
    .line 68
    new-instance p2, Loe1;

    .line 69
    .line 70
    sget-object v0, Lhc0;->c:Ljava/lang/Object;

    .line 71
    .line 72
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 73
    .line 74
    .line 75
    new-instance v0, Landroid/util/SparseIntArray;

    .line 76
    .line 77
    invoke-direct {v0}, Landroid/util/SparseIntArray;-><init>()V

    .line 78
    .line 79
    .line 80
    iput-object v0, p2, Loe1;->V:Ljava/lang/Object;

    .line 81
    .line 82
    iput-object p2, p0, Llc0;->g:Loe1;

    .line 83
    .line 84
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    sget-object p2, Lua2;->d:Ljava/lang/Boolean;

    .line 89
    .line 90
    if-nez p2, :cond_1

    .line 91
    .line 92
    invoke-static {}, Ljg2;->a()Z

    .line 93
    .line 94
    .line 95
    move-result p2

    .line 96
    if-eqz p2, :cond_0

    .line 97
    .line 98
    const-string p2, "android.hardware.type.automotive"

    .line 99
    .line 100
    invoke-virtual {p1, p2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 101
    .line 102
    .line 103
    move-result p1

    .line 104
    if-eqz p1, :cond_0

    .line 105
    .line 106
    goto :goto_0

    .line 107
    :cond_0
    move v3, v1

    .line 108
    :goto_0
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 109
    .line 110
    .line 111
    move-result-object p2

    .line 112
    sput-object p2, Lua2;->d:Ljava/lang/Boolean;

    .line 113
    .line 114
    :cond_1
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 115
    .line 116
    .line 117
    move-result p1

    .line 118
    if-eqz p1, :cond_2

    .line 119
    .line 120
    iput-boolean v1, p0, Llc0;->n:Z

    .line 121
    .line 122
    :cond_2
    const/4 p0, 0x6

    .line 123
    invoke-virtual {v2, p0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    invoke-virtual {v2, p0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 128
    .line 129
    .line 130
    return-void
.end method

.method public static a()V
    .locals 3

    .line 1
    sget-object v0, Llc0;->q:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Llc0;->r:Llc0;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-object v2, v1, Llc0;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 9
    .line 10
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    .line 11
    .line 12
    .line 13
    iget-object v1, v1, Llc0;->m:Ljq1;

    .line 14
    .line 15
    const/16 v2, 0xa

    .line 16
    .line 17
    invoke-virtual {v1, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-virtual {v1, v2}, Landroid/os/Handler;->sendMessageAtFrontOfQueue(Landroid/os/Message;)Z

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    move-exception v1

    .line 26
    goto :goto_1

    .line 27
    :cond_0
    :goto_0
    monitor-exit v0

    .line 28
    return-void

    .line 29
    :goto_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    throw v1
.end method

.method public static d(Lx3;Lmo;)Lcom/google/android/gms/common/api/Status;
    .locals 4

    .line 1
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    iget-object p0, p0, Lx3;->b:Lao;

    .line 4
    .line 5
    iget-object p0, p0, Lao;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    new-instance v2, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    const-string v3, "API: "

    .line 16
    .line 17
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string p0, " is not available on this device. Connection failed with: "

    .line 24
    .line 25
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    const/16 v1, 0x11

    .line 36
    .line 37
    iget-object v2, p1, Lmo;->X:Landroid/app/PendingIntent;

    .line 38
    .line 39
    invoke-direct {v0, v1, p0, v2, p1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 40
    .line 41
    .line 42
    return-object v0
.end method

.method public static f(Landroid/content/Context;)Llc0;
    .locals 5

    .line 1
    sget-object v0, Llc0;->q:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Llc0;->r:Llc0;

    .line 5
    .line 6
    if-nez v1, :cond_1

    .line 7
    .line 8
    sget-object v1, Llm2;->g:Ljava/lang/Object;

    .line 9
    .line 10
    monitor-enter v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 11
    :try_start_1
    sget-object v2, Llm2;->i:Landroid/os/HandlerThread;

    .line 12
    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    monitor-exit v1

    .line 16
    goto :goto_0

    .line 17
    :catchall_0
    move-exception p0

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    new-instance v2, Landroid/os/HandlerThread;

    .line 20
    .line 21
    const-string v3, "GoogleApiHandler"

    .line 22
    .line 23
    const/16 v4, 0x9

    .line 24
    .line 25
    invoke-direct {v2, v3, v4}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 26
    .line 27
    .line 28
    sput-object v2, Llm2;->i:Landroid/os/HandlerThread;

    .line 29
    .line 30
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 31
    .line 32
    .line 33
    sget-object v2, Llm2;->i:Landroid/os/HandlerThread;

    .line 34
    .line 35
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    :goto_0
    :try_start_2
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    new-instance v2, Llc0;

    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    sget-object v3, Lhc0;->c:Ljava/lang/Object;

    .line 47
    .line 48
    invoke-direct {v2, p0, v1}, Llc0;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    .line 49
    .line 50
    .line 51
    sput-object v2, Llc0;->r:Llc0;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 52
    .line 53
    move-object v1, v2

    .line 54
    goto :goto_2

    .line 55
    :catchall_1
    move-exception p0

    .line 56
    goto :goto_3

    .line 57
    :goto_1
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 58
    :try_start_4
    throw p0

    .line 59
    :cond_1
    :goto_2
    monitor-exit v0

    .line 60
    return-object v1

    .line 61
    :goto_3
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 62
    throw p0
.end method


# virtual methods
.method public final b()Z
    .locals 2

    .line 1
    iget-boolean v0, p0, Llc0;->b:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    invoke-static {}, Lv21;->u()Lv21;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    iget-object v0, v0, Lv21;->W:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Lw21;

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget-boolean v0, v0, Lw21;->W:Z

    .line 17
    .line 18
    if-eqz v0, :cond_2

    .line 19
    .line 20
    :cond_1
    iget-object p0, p0, Llc0;->g:Loe1;

    .line 21
    .line 22
    iget-object p0, p0, Loe1;->V:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast p0, Landroid/util/SparseIntArray;

    .line 25
    .line 26
    const v0, 0xc1fa340

    .line 27
    .line 28
    .line 29
    const/4 v1, -0x1

    .line 30
    invoke-virtual {p0, v0, v1}, Landroid/util/SparseIntArray;->get(II)I

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    if-eq p0, v1, :cond_3

    .line 35
    .line 36
    if-nez p0, :cond_2

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_2
    :goto_0
    const/4 p0, 0x0

    .line 40
    return p0

    .line 41
    :cond_3
    :goto_1
    const/4 p0, 0x1

    .line 42
    return p0
.end method

.method public final c(Lmo;I)Z
    .locals 6

    .line 1
    iget-object v0, p0, Llc0;->f:Lhc0;

    .line 2
    .line 3
    iget-object p0, p0, Llc0;->e:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const-class v1, Lmh0;

    .line 9
    .line 10
    monitor-enter v1

    .line 11
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    sget-object v3, Lmh0;->a:Landroid/content/Context;

    .line 16
    .line 17
    const/4 v4, 0x0

    .line 18
    if-eqz v3, :cond_1

    .line 19
    .line 20
    sget-object v5, Lmh0;->b:Ljava/lang/Boolean;

    .line 21
    .line 22
    if-eqz v5, :cond_1

    .line 23
    .line 24
    if-eq v3, v2, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {v5}, Ljava/lang/Boolean;->booleanValue()Z

    .line 28
    .line 29
    .line 30
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    monitor-exit v1

    .line 32
    goto :goto_2

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    goto/16 :goto_6

    .line 35
    .line 36
    :cond_1
    :goto_0
    :try_start_1
    sput-object v4, Lmh0;->b:Ljava/lang/Boolean;

    .line 37
    .line 38
    invoke-static {}, Ljg2;->a()Z

    .line 39
    .line 40
    .line 41
    move-result v3

    .line 42
    if-eqz v3, :cond_2

    .line 43
    .line 44
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 45
    .line 46
    .line 47
    move-result-object v3

    .line 48
    invoke-static {v3}, Ly0;->x(Landroid/content/pm/PackageManager;)Z

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    sput-object v3, Lmh0;->b:Ljava/lang/Boolean;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    const-string v5, "com.google.android.instantapps.supervisor.InstantAppsRuntime"

    .line 64
    .line 65
    invoke-virtual {v3, v5}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 69
    .line 70
    sput-object v3, Lmh0;->b:Ljava/lang/Boolean;
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :catch_0
    :try_start_3
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 74
    .line 75
    sput-object v3, Lmh0;->b:Ljava/lang/Boolean;

    .line 76
    .line 77
    :goto_1
    sput-object v2, Lmh0;->a:Landroid/content/Context;

    .line 78
    .line 79
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 80
    .line 81
    .line 82
    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 83
    monitor-exit v1

    .line 84
    :goto_2
    const/4 v1, 0x0

    .line 85
    if-eqz v2, :cond_3

    .line 86
    .line 87
    goto :goto_5

    .line 88
    :cond_3
    iget v2, p1, Lmo;->W:I

    .line 89
    .line 90
    if-eqz v2, :cond_4

    .line 91
    .line 92
    iget-object v3, p1, Lmo;->X:Landroid/app/PendingIntent;

    .line 93
    .line 94
    if-eqz v3, :cond_4

    .line 95
    .line 96
    goto :goto_4

    .line 97
    :cond_4
    invoke-virtual {v0, p0, v4, v2}, Lic0;->a(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/Intent;

    .line 98
    .line 99
    .line 100
    move-result-object v2

    .line 101
    if-nez v2, :cond_5

    .line 102
    .line 103
    goto :goto_3

    .line 104
    :cond_5
    const/high16 v3, 0xc000000

    .line 105
    .line 106
    invoke-static {p0, v1, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 107
    .line 108
    .line 109
    move-result-object v4

    .line 110
    :goto_3
    move-object v3, v4

    .line 111
    :goto_4
    if-eqz v3, :cond_6

    .line 112
    .line 113
    iget p1, p1, Lmo;->W:I

    .line 114
    .line 115
    sget v2, Lcom/google/android/gms/common/api/GoogleApiActivity;->W:I

    .line 116
    .line 117
    const-class v2, Lcom/google/android/gms/common/api/GoogleApiActivity;

    .line 118
    .line 119
    new-instance v4, Landroid/content/Intent;

    .line 120
    .line 121
    invoke-direct {v4, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 122
    .line 123
    .line 124
    const-string v2, "pending_intent"

    .line 125
    .line 126
    invoke-virtual {v4, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 127
    .line 128
    .line 129
    const-string v2, "failing_client_id"

    .line 130
    .line 131
    invoke-virtual {v4, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 132
    .line 133
    .line 134
    const-string p2, "notify_manager"

    .line 135
    .line 136
    const/4 v2, 0x1

    .line 137
    invoke-virtual {v4, p2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 138
    .line 139
    .line 140
    sget p2, Lgq1;->a:I

    .line 141
    .line 142
    const/high16 v3, 0x8000000

    .line 143
    .line 144
    or-int/2addr p2, v3

    .line 145
    invoke-static {p0, v1, v4, p2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 146
    .line 147
    .line 148
    move-result-object p2

    .line 149
    invoke-virtual {v0, p0, p1, p2}, Lhc0;->f(Landroid/content/Context;ILandroid/app/PendingIntent;)V

    .line 150
    .line 151
    .line 152
    move v1, v2

    .line 153
    :cond_6
    :goto_5
    return v1

    .line 154
    :goto_6
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 155
    throw p0
.end method

.method public final e(Lgc0;)Lcp1;
    .locals 3

    .line 1
    iget-object v0, p1, Lgc0;->e:Lx3;

    .line 2
    .line 3
    iget-object v1, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    .line 5
    invoke-virtual {v1, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    check-cast v2, Lcp1;

    .line 10
    .line 11
    if-nez v2, :cond_0

    .line 12
    .line 13
    new-instance v2, Lcp1;

    .line 14
    .line 15
    invoke-direct {v2, p0, p1}, Lcp1;-><init>(Llc0;Lgc0;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, v0, v2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object p1, v2, Lcp1;->b:Lr3;

    .line 22
    .line 23
    invoke-interface {p1}, Lr3;->j()Z

    .line 24
    .line 25
    .line 26
    move-result p1

    .line 27
    if-eqz p1, :cond_1

    .line 28
    .line 29
    iget-object p0, p0, Llc0;->l:Lz4;

    .line 30
    .line 31
    invoke-virtual {p0, v0}, Lz4;->add(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    :cond_1
    invoke-virtual {v2}, Lcp1;->m()V

    .line 35
    .line 36
    .line 37
    return-object v2
.end method

.method public final g(Lmo;I)V
    .locals 2

    .line 1
    invoke-virtual {p0, p1, p2}, Llc0;->c(Lmo;I)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x5

    .line 8
    const/4 v1, 0x0

    .line 9
    iget-object p0, p0, Llc0;->m:Ljq1;

    .line 10
    .line 11
    invoke-virtual {p0, v0, p2, v1, p1}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p0, p1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .locals 10

    .line 1
    iget v0, p1, Landroid/os/Message;->what:I

    .line 2
    .line 3
    const-wide/32 v1, 0x493e0

    .line 4
    .line 5
    .line 6
    const/16 v3, 0x11

    .line 7
    .line 8
    const/4 v4, 0x0

    .line 9
    const/4 v5, 0x0

    .line 10
    const/4 v6, 0x1

    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    new-instance p0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string p1, "Unknown message id: "

    .line 17
    .line 18
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    const-string p1, "GoogleApiManager"

    .line 29
    .line 30
    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    return v4

    .line 34
    :pswitch_0
    iput-boolean v4, p0, Llc0;->b:Z

    .line 35
    .line 36
    return v6

    .line 37
    :pswitch_1
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast p1, Llp1;

    .line 40
    .line 41
    iget-wide v0, p1, Llp1;->c:J

    .line 42
    .line 43
    const-wide/16 v7, 0x0

    .line 44
    .line 45
    cmp-long v0, v0, v7

    .line 46
    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    new-instance v0, Lqf1;

    .line 50
    .line 51
    iget v1, p1, Llp1;->b:I

    .line 52
    .line 53
    iget-object p1, p1, Llp1;->a:Lpq0;

    .line 54
    .line 55
    filled-new-array {p1}, [Lpq0;

    .line 56
    .line 57
    .line 58
    move-result-object p1

    .line 59
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    invoke-direct {v0, v1, p1}, Lqf1;-><init>(ILjava/util/List;)V

    .line 64
    .line 65
    .line 66
    iget-object p1, p0, Llc0;->d:Lvh0;

    .line 67
    .line 68
    if-nez p1, :cond_0

    .line 69
    .line 70
    iget-object p1, p0, Llc0;->e:Landroid/content/Context;

    .line 71
    .line 72
    sget-object v1, Lsf1;->W:Lsf1;

    .line 73
    .line 74
    new-instance v2, Lvh0;

    .line 75
    .line 76
    sget-object v3, Lvh0;->m:Lao;

    .line 77
    .line 78
    sget-object v4, Lfc0;->c:Lfc0;

    .line 79
    .line 80
    invoke-direct {v2, p1, v3, v1, v4}, Lgc0;-><init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V

    .line 81
    .line 82
    .line 83
    iput-object v2, p0, Llc0;->d:Lvh0;

    .line 84
    .line 85
    move-object p1, v2

    .line 86
    :cond_0
    invoke-virtual {p1, v0}, Lvh0;->e(Lqf1;)Lso2;

    .line 87
    .line 88
    .line 89
    return v6

    .line 90
    :cond_1
    iget-object v0, p0, Llc0;->c:Lqf1;

    .line 91
    .line 92
    if-eqz v0, :cond_8

    .line 93
    .line 94
    iget-object v1, v0, Lqf1;->W:Ljava/util/List;

    .line 95
    .line 96
    iget v0, v0, Lqf1;->V:I

    .line 97
    .line 98
    iget v2, p1, Llp1;->b:I

    .line 99
    .line 100
    if-ne v0, v2, :cond_4

    .line 101
    .line 102
    if-eqz v1, :cond_2

    .line 103
    .line 104
    invoke-interface {v1}, Ljava/util/List;->size()I

    .line 105
    .line 106
    .line 107
    move-result v0

    .line 108
    iget v1, p1, Llp1;->d:I

    .line 109
    .line 110
    if-lt v0, v1, :cond_2

    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_2
    iget-object v0, p0, Llc0;->c:Lqf1;

    .line 114
    .line 115
    iget-object v1, p1, Llp1;->a:Lpq0;

    .line 116
    .line 117
    iget-object v2, v0, Lqf1;->W:Ljava/util/List;

    .line 118
    .line 119
    if-nez v2, :cond_3

    .line 120
    .line 121
    new-instance v2, Ljava/util/ArrayList;

    .line 122
    .line 123
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 124
    .line 125
    .line 126
    iput-object v2, v0, Lqf1;->W:Ljava/util/List;

    .line 127
    .line 128
    :cond_3
    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    goto :goto_1

    .line 132
    :cond_4
    :goto_0
    iget-object v0, p0, Llc0;->m:Ljq1;

    .line 133
    .line 134
    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 135
    .line 136
    .line 137
    iget-object v0, p0, Llc0;->c:Lqf1;

    .line 138
    .line 139
    if-eqz v0, :cond_8

    .line 140
    .line 141
    iget v1, v0, Lqf1;->V:I

    .line 142
    .line 143
    if-gtz v1, :cond_5

    .line 144
    .line 145
    invoke-virtual {p0}, Llc0;->b()Z

    .line 146
    .line 147
    .line 148
    move-result v1

    .line 149
    if-eqz v1, :cond_7

    .line 150
    .line 151
    :cond_5
    iget-object v1, p0, Llc0;->d:Lvh0;

    .line 152
    .line 153
    if-nez v1, :cond_6

    .line 154
    .line 155
    iget-object v1, p0, Llc0;->e:Landroid/content/Context;

    .line 156
    .line 157
    sget-object v2, Lsf1;->W:Lsf1;

    .line 158
    .line 159
    new-instance v4, Lvh0;

    .line 160
    .line 161
    sget-object v7, Lvh0;->m:Lao;

    .line 162
    .line 163
    sget-object v8, Lfc0;->c:Lfc0;

    .line 164
    .line 165
    invoke-direct {v4, v1, v7, v2, v8}, Lgc0;-><init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V

    .line 166
    .line 167
    .line 168
    iput-object v4, p0, Llc0;->d:Lvh0;

    .line 169
    .line 170
    move-object v1, v4

    .line 171
    :cond_6
    invoke-virtual {v1, v0}, Lvh0;->e(Lqf1;)Lso2;

    .line 172
    .line 173
    .line 174
    :cond_7
    iput-object v5, p0, Llc0;->c:Lqf1;

    .line 175
    .line 176
    :cond_8
    :goto_1
    iget-object v0, p0, Llc0;->c:Lqf1;

    .line 177
    .line 178
    if-nez v0, :cond_25

    .line 179
    .line 180
    new-instance v0, Ljava/util/ArrayList;

    .line 181
    .line 182
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 183
    .line 184
    .line 185
    iget-object v1, p1, Llp1;->a:Lpq0;

    .line 186
    .line 187
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    new-instance v1, Lqf1;

    .line 191
    .line 192
    iget v2, p1, Llp1;->b:I

    .line 193
    .line 194
    invoke-direct {v1, v2, v0}, Lqf1;-><init>(ILjava/util/List;)V

    .line 195
    .line 196
    .line 197
    iput-object v1, p0, Llc0;->c:Lqf1;

    .line 198
    .line 199
    iget-object p0, p0, Llc0;->m:Ljq1;

    .line 200
    .line 201
    invoke-virtual {p0, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    .line 202
    .line 203
    .line 204
    move-result-object v0

    .line 205
    iget-wide v1, p1, Llp1;->c:J

    .line 206
    .line 207
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 208
    .line 209
    .line 210
    return v6

    .line 211
    :pswitch_2
    iget-object p1, p0, Llc0;->c:Lqf1;

    .line 212
    .line 213
    if-eqz p1, :cond_25

    .line 214
    .line 215
    iget v0, p1, Lqf1;->V:I

    .line 216
    .line 217
    if-gtz v0, :cond_9

    .line 218
    .line 219
    invoke-virtual {p0}, Llc0;->b()Z

    .line 220
    .line 221
    .line 222
    move-result v0

    .line 223
    if-eqz v0, :cond_b

    .line 224
    .line 225
    :cond_9
    iget-object v0, p0, Llc0;->d:Lvh0;

    .line 226
    .line 227
    if-nez v0, :cond_a

    .line 228
    .line 229
    iget-object v0, p0, Llc0;->e:Landroid/content/Context;

    .line 230
    .line 231
    sget-object v1, Lsf1;->W:Lsf1;

    .line 232
    .line 233
    new-instance v2, Lvh0;

    .line 234
    .line 235
    sget-object v3, Lvh0;->m:Lao;

    .line 236
    .line 237
    sget-object v4, Lfc0;->c:Lfc0;

    .line 238
    .line 239
    invoke-direct {v2, v0, v3, v1, v4}, Lgc0;-><init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V

    .line 240
    .line 241
    .line 242
    iput-object v2, p0, Llc0;->d:Lvh0;

    .line 243
    .line 244
    move-object v0, v2

    .line 245
    :cond_a
    invoke-virtual {v0, p1}, Lvh0;->e(Lqf1;)Lso2;

    .line 246
    .line 247
    .line 248
    :cond_b
    iput-object v5, p0, Llc0;->c:Lqf1;

    .line 249
    .line 250
    return v6

    .line 251
    :pswitch_3
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 252
    .line 253
    check-cast p1, Ldp1;

    .line 254
    .line 255
    iget-object v0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 256
    .line 257
    iget-object v1, p1, Ldp1;->a:Lx3;

    .line 258
    .line 259
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 260
    .line 261
    .line 262
    move-result v0

    .line 263
    if-eqz v0, :cond_25

    .line 264
    .line 265
    iget-object p0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 266
    .line 267
    iget-object v0, p1, Ldp1;->a:Lx3;

    .line 268
    .line 269
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object p0

    .line 273
    check-cast p0, Lcp1;

    .line 274
    .line 275
    iget-object v0, p0, Lcp1;->j:Ljava/util/ArrayList;

    .line 276
    .line 277
    iget-object v1, p0, Lcp1;->m:Llc0;

    .line 278
    .line 279
    iget-object v2, p0, Lcp1;->a:Ljava/util/LinkedList;

    .line 280
    .line 281
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 282
    .line 283
    .line 284
    move-result v0

    .line 285
    if-eqz v0, :cond_25

    .line 286
    .line 287
    iget-object v0, v1, Llc0;->m:Ljq1;

    .line 288
    .line 289
    const/16 v3, 0xf

    .line 290
    .line 291
    invoke-virtual {v0, v3, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 292
    .line 293
    .line 294
    iget-object v0, v1, Llc0;->m:Ljq1;

    .line 295
    .line 296
    const/16 v1, 0x10

    .line 297
    .line 298
    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 299
    .line 300
    .line 301
    iget-object p1, p1, Ldp1;->b:Ly10;

    .line 302
    .line 303
    new-instance v0, Ljava/util/ArrayList;

    .line 304
    .line 305
    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    .line 306
    .line 307
    .line 308
    move-result v1

    .line 309
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 310
    .line 311
    .line 312
    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 313
    .line 314
    .line 315
    move-result-object v1

    .line 316
    :cond_c
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 317
    .line 318
    .line 319
    move-result v3

    .line 320
    if-eqz v3, :cond_e

    .line 321
    .line 322
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 323
    .line 324
    .line 325
    move-result-object v3

    .line 326
    check-cast v3, Ldq1;

    .line 327
    .line 328
    instance-of v5, v3, Lhp1;

    .line 329
    .line 330
    if-eqz v5, :cond_c

    .line 331
    .line 332
    move-object v5, v3

    .line 333
    check-cast v5, Lhp1;

    .line 334
    .line 335
    invoke-virtual {v5, p0}, Lhp1;->g(Lcp1;)[Ly10;

    .line 336
    .line 337
    .line 338
    move-result-object v5

    .line 339
    if-eqz v5, :cond_c

    .line 340
    .line 341
    array-length v7, v5

    .line 342
    move v8, v4

    .line 343
    :goto_3
    if-ge v8, v7, :cond_c

    .line 344
    .line 345
    aget-object v9, v5, v8

    .line 346
    .line 347
    invoke-static {v9, p1}, Ldg2;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 348
    .line 349
    .line 350
    move-result v9

    .line 351
    if-eqz v9, :cond_d

    .line 352
    .line 353
    if-ltz v8, :cond_c

    .line 354
    .line 355
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 356
    .line 357
    .line 358
    goto :goto_2

    .line 359
    :cond_d
    add-int/lit8 v8, v8, 0x1

    .line 360
    .line 361
    goto :goto_3

    .line 362
    :cond_e
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 363
    .line 364
    .line 365
    move-result p0

    .line 366
    :goto_4
    if-ge v4, p0, :cond_25

    .line 367
    .line 368
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 369
    .line 370
    .line 371
    move-result-object v1

    .line 372
    check-cast v1, Ldq1;

    .line 373
    .line 374
    invoke-virtual {v2, v1}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    .line 375
    .line 376
    .line 377
    new-instance v3, Lti1;

    .line 378
    .line 379
    invoke-direct {v3, p1}, Lti1;-><init>(Ly10;)V

    .line 380
    .line 381
    .line 382
    invoke-virtual {v1, v3}, Ldq1;->b(Ljava/lang/Exception;)V

    .line 383
    .line 384
    .line 385
    add-int/lit8 v4, v4, 0x1

    .line 386
    .line 387
    goto :goto_4

    .line 388
    :pswitch_4
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 389
    .line 390
    check-cast p1, Ldp1;

    .line 391
    .line 392
    iget-object v0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 393
    .line 394
    iget-object v1, p1, Ldp1;->a:Lx3;

    .line 395
    .line 396
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 397
    .line 398
    .line 399
    move-result v0

    .line 400
    if-eqz v0, :cond_25

    .line 401
    .line 402
    iget-object p0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 403
    .line 404
    iget-object v0, p1, Ldp1;->a:Lx3;

    .line 405
    .line 406
    invoke-virtual {p0, v0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 407
    .line 408
    .line 409
    move-result-object p0

    .line 410
    check-cast p0, Lcp1;

    .line 411
    .line 412
    iget-object v0, p0, Lcp1;->j:Ljava/util/ArrayList;

    .line 413
    .line 414
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 415
    .line 416
    .line 417
    move-result p1

    .line 418
    if-nez p1, :cond_f

    .line 419
    .line 420
    goto/16 :goto_11

    .line 421
    .line 422
    :cond_f
    iget-boolean p1, p0, Lcp1;->i:Z

    .line 423
    .line 424
    if-nez p1, :cond_25

    .line 425
    .line 426
    iget-object p1, p0, Lcp1;->b:Lr3;

    .line 427
    .line 428
    invoke-interface {p1}, Lr3;->isConnected()Z

    .line 429
    .line 430
    .line 431
    move-result p1

    .line 432
    if-nez p1, :cond_10

    .line 433
    .line 434
    invoke-virtual {p0}, Lcp1;->m()V

    .line 435
    .line 436
    .line 437
    return v6

    .line 438
    :cond_10
    invoke-virtual {p0}, Lcp1;->g()V

    .line 439
    .line 440
    .line 441
    return v6

    .line 442
    :pswitch_5
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 443
    .line 444
    invoke-static {p0}, Lgp;->f(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    .line 445
    .line 446
    .line 447
    move-result-object p0

    .line 448
    throw p0

    .line 449
    :pswitch_6
    iget-object v0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 450
    .line 451
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 452
    .line 453
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 454
    .line 455
    .line 456
    move-result v0

    .line 457
    if-eqz v0, :cond_25

    .line 458
    .line 459
    iget-object p0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 460
    .line 461
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 462
    .line 463
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 464
    .line 465
    .line 466
    move-result-object p0

    .line 467
    check-cast p0, Lcp1;

    .line 468
    .line 469
    iget-object p1, p0, Lcp1;->m:Llc0;

    .line 470
    .line 471
    iget-object p1, p1, Llc0;->m:Ljq1;

    .line 472
    .line 473
    invoke-static {p1}, Lkg2;->c(Landroid/os/Handler;)V

    .line 474
    .line 475
    .line 476
    iget-object p1, p0, Lcp1;->b:Lr3;

    .line 477
    .line 478
    invoke-interface {p1}, Lr3;->isConnected()Z

    .line 479
    .line 480
    .line 481
    move-result v0

    .line 482
    if-eqz v0, :cond_13

    .line 483
    .line 484
    iget-object v0, p0, Lcp1;->f:Ljava/util/HashMap;

    .line 485
    .line 486
    invoke-virtual {v0}, Ljava/util/HashMap;->isEmpty()Z

    .line 487
    .line 488
    .line 489
    move-result v0

    .line 490
    if-eqz v0, :cond_13

    .line 491
    .line 492
    iget-object v0, p0, Lcp1;->d:Lyo1;

    .line 493
    .line 494
    iget-object v1, v0, Lyo1;->W:Ljava/lang/Object;

    .line 495
    .line 496
    check-cast v1, Ljava/util/Map;

    .line 497
    .line 498
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    .line 499
    .line 500
    .line 501
    move-result v1

    .line 502
    if-eqz v1, :cond_12

    .line 503
    .line 504
    iget-object v0, v0, Lyo1;->X:Ljava/lang/Object;

    .line 505
    .line 506
    check-cast v0, Ljava/util/Map;

    .line 507
    .line 508
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    .line 509
    .line 510
    .line 511
    move-result v0

    .line 512
    if-nez v0, :cond_11

    .line 513
    .line 514
    goto :goto_5

    .line 515
    :cond_11
    const-string p0, "Timing out service connection."

    .line 516
    .line 517
    invoke-interface {p1, p0}, Lr3;->b(Ljava/lang/String;)V

    .line 518
    .line 519
    .line 520
    return v6

    .line 521
    :cond_12
    :goto_5
    invoke-virtual {p0}, Lcp1;->j()V

    .line 522
    .line 523
    .line 524
    :cond_13
    return v6

    .line 525
    :pswitch_7
    iget-object v0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 526
    .line 527
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 528
    .line 529
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 530
    .line 531
    .line 532
    move-result v0

    .line 533
    if-eqz v0, :cond_25

    .line 534
    .line 535
    iget-object p0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 536
    .line 537
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 538
    .line 539
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 540
    .line 541
    .line 542
    move-result-object p0

    .line 543
    check-cast p0, Lcp1;

    .line 544
    .line 545
    iget-object p1, p0, Lcp1;->m:Llc0;

    .line 546
    .line 547
    iget-object v0, p1, Llc0;->m:Ljq1;

    .line 548
    .line 549
    invoke-static {v0}, Lkg2;->c(Landroid/os/Handler;)V

    .line 550
    .line 551
    .line 552
    iget-boolean v0, p0, Lcp1;->i:Z

    .line 553
    .line 554
    if-eqz v0, :cond_25

    .line 555
    .line 556
    iget-object v1, p0, Lcp1;->c:Lx3;

    .line 557
    .line 558
    iget-object v2, p0, Lcp1;->m:Llc0;

    .line 559
    .line 560
    iget-object v2, v2, Llc0;->m:Ljq1;

    .line 561
    .line 562
    if-eqz v0, :cond_14

    .line 563
    .line 564
    const/16 v0, 0xb

    .line 565
    .line 566
    invoke-virtual {v2, v0, v1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 567
    .line 568
    .line 569
    const/16 v0, 0x9

    .line 570
    .line 571
    invoke-virtual {v2, v0, v1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    .line 572
    .line 573
    .line 574
    iput-boolean v4, p0, Lcp1;->i:Z

    .line 575
    .line 576
    :cond_14
    iget-object v0, p1, Llc0;->f:Lhc0;

    .line 577
    .line 578
    iget-object p1, p1, Llc0;->e:Landroid/content/Context;

    .line 579
    .line 580
    sget v1, Lic0;->a:I

    .line 581
    .line 582
    invoke-virtual {v0, p1, v1}, Lic0;->b(Landroid/content/Context;I)I

    .line 583
    .line 584
    .line 585
    move-result p1

    .line 586
    const/16 v0, 0x12

    .line 587
    .line 588
    if-ne p1, v0, :cond_15

    .line 589
    .line 590
    const-string p1, "Connection timed out waiting for Google Play services update to complete."

    .line 591
    .line 592
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 593
    .line 594
    const/16 v1, 0x15

    .line 595
    .line 596
    invoke-direct {v0, v1, p1, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 597
    .line 598
    .line 599
    goto :goto_6

    .line 600
    :cond_15
    const-string p1, "API failed to connect while resuming due to an unknown error."

    .line 601
    .line 602
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 603
    .line 604
    const/16 v1, 0x16

    .line 605
    .line 606
    invoke-direct {v0, v1, p1, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 607
    .line 608
    .line 609
    :goto_6
    invoke-virtual {p0, v0}, Lcp1;->e(Lcom/google/android/gms/common/api/Status;)V

    .line 610
    .line 611
    .line 612
    iget-object p0, p0, Lcp1;->b:Lr3;

    .line 613
    .line 614
    const-string p1, "Timing out connection while resuming."

    .line 615
    .line 616
    invoke-interface {p0, p1}, Lr3;->b(Ljava/lang/String;)V

    .line 617
    .line 618
    .line 619
    return v6

    .line 620
    :pswitch_8
    iget-object p1, p0, Llc0;->l:Lz4;

    .line 621
    .line 622
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 623
    .line 624
    .line 625
    new-instance v0, Lu4;

    .line 626
    .line 627
    invoke-direct {v0, p1}, Lu4;-><init>(Lz4;)V

    .line 628
    .line 629
    .line 630
    :cond_16
    :goto_7
    invoke-virtual {v0}, Lu4;->hasNext()Z

    .line 631
    .line 632
    .line 633
    move-result p1

    .line 634
    if-eqz p1, :cond_17

    .line 635
    .line 636
    invoke-virtual {v0}, Lu4;->next()Ljava/lang/Object;

    .line 637
    .line 638
    .line 639
    move-result-object p1

    .line 640
    check-cast p1, Lx3;

    .line 641
    .line 642
    iget-object v1, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 643
    .line 644
    invoke-virtual {v1, p1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 645
    .line 646
    .line 647
    move-result-object p1

    .line 648
    check-cast p1, Lcp1;

    .line 649
    .line 650
    if-eqz p1, :cond_16

    .line 651
    .line 652
    invoke-virtual {p1}, Lcp1;->q()V

    .line 653
    .line 654
    .line 655
    goto :goto_7

    .line 656
    :cond_17
    iget-object p0, p0, Llc0;->l:Lz4;

    .line 657
    .line 658
    invoke-virtual {p0}, Lz4;->clear()V

    .line 659
    .line 660
    .line 661
    return v6

    .line 662
    :pswitch_9
    iget-object v0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 663
    .line 664
    iget-object v1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 665
    .line 666
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->containsKey(Ljava/lang/Object;)Z

    .line 667
    .line 668
    .line 669
    move-result v0

    .line 670
    if-eqz v0, :cond_25

    .line 671
    .line 672
    iget-object p0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 673
    .line 674
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 675
    .line 676
    invoke-virtual {p0, p1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 677
    .line 678
    .line 679
    move-result-object p0

    .line 680
    check-cast p0, Lcp1;

    .line 681
    .line 682
    iget-object p1, p0, Lcp1;->m:Llc0;

    .line 683
    .line 684
    iget-object p1, p1, Llc0;->m:Ljq1;

    .line 685
    .line 686
    invoke-static {p1}, Lkg2;->c(Landroid/os/Handler;)V

    .line 687
    .line 688
    .line 689
    iget-boolean p1, p0, Lcp1;->i:Z

    .line 690
    .line 691
    if-eqz p1, :cond_25

    .line 692
    .line 693
    invoke-virtual {p0}, Lcp1;->m()V

    .line 694
    .line 695
    .line 696
    return v6

    .line 697
    :pswitch_a
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 698
    .line 699
    check-cast p1, Lgc0;

    .line 700
    .line 701
    invoke-virtual {p0, p1}, Llc0;->e(Lgc0;)Lcp1;

    .line 702
    .line 703
    .line 704
    return v6

    .line 705
    :pswitch_b
    iget-object p1, p0, Llc0;->e:Landroid/content/Context;

    .line 706
    .line 707
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 708
    .line 709
    .line 710
    move-result-object p1

    .line 711
    instance-of p1, p1, Landroid/app/Application;

    .line 712
    .line 713
    if-eqz p1, :cond_25

    .line 714
    .line 715
    iget-object p1, p0, Llc0;->e:Landroid/content/Context;

    .line 716
    .line 717
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 718
    .line 719
    .line 720
    move-result-object p1

    .line 721
    check-cast p1, Landroid/app/Application;

    .line 722
    .line 723
    sget-object v0, Lx8;->Z:Lx8;

    .line 724
    .line 725
    monitor-enter v0

    .line 726
    :try_start_0
    iget-boolean v3, v0, Lx8;->Y:Z

    .line 727
    .line 728
    if-nez v3, :cond_18

    .line 729
    .line 730
    invoke-virtual {p1, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 731
    .line 732
    .line 733
    invoke-virtual {p1, v0}, Landroid/app/Application;->registerComponentCallbacks(Landroid/content/ComponentCallbacks;)V

    .line 734
    .line 735
    .line 736
    iput-boolean v6, v0, Lx8;->Y:Z

    .line 737
    .line 738
    goto :goto_8

    .line 739
    :catchall_0
    move-exception p0

    .line 740
    goto/16 :goto_c

    .line 741
    .line 742
    :cond_18
    :goto_8
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 743
    new-instance p1, Lbp1;

    .line 744
    .line 745
    invoke-direct {p1, p0}, Lbp1;-><init>(Llc0;)V

    .line 746
    .line 747
    .line 748
    monitor-enter v0

    .line 749
    :try_start_1
    iget-object v3, v0, Lx8;->X:Ljava/util/ArrayList;

    .line 750
    .line 751
    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 752
    .line 753
    .line 754
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 755
    iget-object p1, v0, Lx8;->V:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 756
    .line 757
    iget-object v0, v0, Lx8;->W:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 758
    .line 759
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 760
    .line 761
    .line 762
    move-result v3

    .line 763
    if-nez v3, :cond_1d

    .line 764
    .line 765
    sget-object v3, Log2;->a:Ljava/lang/Boolean;

    .line 766
    .line 767
    if-nez v3, :cond_1b

    .line 768
    .line 769
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 770
    .line 771
    const/16 v7, 0x1c

    .line 772
    .line 773
    if-lt v3, v7, :cond_19

    .line 774
    .line 775
    invoke-static {}, Lo60;->s()Z

    .line 776
    .line 777
    .line 778
    move-result v3

    .line 779
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 780
    .line 781
    .line 782
    move-result-object v3

    .line 783
    goto :goto_9

    .line 784
    :cond_19
    :try_start_2
    const-class v3, Landroid/os/Process;

    .line 785
    .line 786
    const-string v7, "isIsolated"

    .line 787
    .line 788
    invoke-virtual {v3, v7, v5}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 789
    .line 790
    .line 791
    move-result-object v3

    .line 792
    invoke-virtual {v3, v5, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 793
    .line 794
    .line 795
    move-result-object v3

    .line 796
    new-array v4, v4, [Ljava/lang/Object;

    .line 797
    .line 798
    const-string v5, "expected a non-null reference"

    .line 799
    .line 800
    if-eqz v3, :cond_1a

    .line 801
    .line 802
    check-cast v3, Ljava/lang/Boolean;

    .line 803
    .line 804
    goto :goto_9

    .line 805
    :cond_1a
    new-instance v3, Ldn;

    .line 806
    .line 807
    invoke-static {v5, v4}, Llk2;->a(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 808
    .line 809
    .line 810
    move-result-object v4

    .line 811
    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 812
    .line 813
    .line 814
    throw v3
    :try_end_2
    .catch Ljava/lang/ReflectiveOperationException; {:try_start_2 .. :try_end_2} :catch_0

    .line 815
    :catch_0
    sget-object v3, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 816
    .line 817
    :goto_9
    sput-object v3, Log2;->a:Ljava/lang/Boolean;

    .line 818
    .line 819
    :cond_1b
    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    .line 820
    .line 821
    .line 822
    move-result v3

    .line 823
    if-nez v3, :cond_1c

    .line 824
    .line 825
    new-instance v3, Landroid/app/ActivityManager$RunningAppProcessInfo;

    .line 826
    .line 827
    invoke-direct {v3}, Landroid/app/ActivityManager$RunningAppProcessInfo;-><init>()V

    .line 828
    .line 829
    .line 830
    invoke-static {v3}, Landroid/app/ActivityManager;->getMyMemoryState(Landroid/app/ActivityManager$RunningAppProcessInfo;)V

    .line 831
    .line 832
    .line 833
    invoke-virtual {v0, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    .line 834
    .line 835
    .line 836
    move-result v0

    .line 837
    if-nez v0, :cond_1d

    .line 838
    .line 839
    iget v0, v3, Landroid/app/ActivityManager$RunningAppProcessInfo;->importance:I

    .line 840
    .line 841
    const/16 v3, 0x64

    .line 842
    .line 843
    if-le v0, v3, :cond_1d

    .line 844
    .line 845
    invoke-virtual {p1, v6}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 846
    .line 847
    .line 848
    goto :goto_a

    .line 849
    :cond_1c
    move p1, v6

    .line 850
    goto :goto_b

    .line 851
    :cond_1d
    :goto_a
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 852
    .line 853
    .line 854
    move-result p1

    .line 855
    :goto_b
    if-nez p1, :cond_25

    .line 856
    .line 857
    iput-wide v1, p0, Llc0;->a:J

    .line 858
    .line 859
    goto/16 :goto_11

    .line 860
    .line 861
    :catchall_1
    move-exception p0

    .line 862
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 863
    throw p0

    .line 864
    :goto_c
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 865
    throw p0

    .line 866
    :pswitch_c
    iget v0, p1, Landroid/os/Message;->arg1:I

    .line 867
    .line 868
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 869
    .line 870
    check-cast p1, Lmo;

    .line 871
    .line 872
    iget-object v1, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 873
    .line 874
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 875
    .line 876
    .line 877
    move-result-object v1

    .line 878
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 879
    .line 880
    .line 881
    move-result-object v1

    .line 882
    :cond_1e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 883
    .line 884
    .line 885
    move-result v2

    .line 886
    if-eqz v2, :cond_1f

    .line 887
    .line 888
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 889
    .line 890
    .line 891
    move-result-object v2

    .line 892
    check-cast v2, Lcp1;

    .line 893
    .line 894
    iget v4, v2, Lcp1;->g:I

    .line 895
    .line 896
    if-ne v4, v0, :cond_1e

    .line 897
    .line 898
    goto :goto_d

    .line 899
    :cond_1f
    move-object v2, v5

    .line 900
    :goto_d
    if-eqz v2, :cond_21

    .line 901
    .line 902
    iget v0, p1, Lmo;->W:I

    .line 903
    .line 904
    const/16 v1, 0xd

    .line 905
    .line 906
    if-ne v0, v1, :cond_20

    .line 907
    .line 908
    iget-object p0, p0, Llc0;->f:Lhc0;

    .line 909
    .line 910
    new-instance v1, Lcom/google/android/gms/common/api/Status;

    .line 911
    .line 912
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 913
    .line 914
    .line 915
    sget p0, Lnc0;->e:I

    .line 916
    .line 917
    invoke-static {v0}, Lmo;->b(I)Ljava/lang/String;

    .line 918
    .line 919
    .line 920
    move-result-object p0

    .line 921
    iget-object p1, p1, Lmo;->Y:Ljava/lang/String;

    .line 922
    .line 923
    new-instance v0, Ljava/lang/StringBuilder;

    .line 924
    .line 925
    const-string v4, "Error resolution was canceled by the user, original error message: "

    .line 926
    .line 927
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 928
    .line 929
    .line 930
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 931
    .line 932
    .line 933
    const-string p0, ": "

    .line 934
    .line 935
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 936
    .line 937
    .line 938
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 939
    .line 940
    .line 941
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 942
    .line 943
    .line 944
    move-result-object p0

    .line 945
    invoke-direct {v1, v3, p0, v5, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 946
    .line 947
    .line 948
    invoke-virtual {v2, v1}, Lcp1;->e(Lcom/google/android/gms/common/api/Status;)V

    .line 949
    .line 950
    .line 951
    return v6

    .line 952
    :cond_20
    iget-object p0, v2, Lcp1;->c:Lx3;

    .line 953
    .line 954
    invoke-static {p0, p1}, Llc0;->d(Lx3;Lmo;)Lcom/google/android/gms/common/api/Status;

    .line 955
    .line 956
    .line 957
    move-result-object p0

    .line 958
    invoke-virtual {v2, p0}, Lcp1;->e(Lcom/google/android/gms/common/api/Status;)V

    .line 959
    .line 960
    .line 961
    return v6

    .line 962
    :cond_21
    const-string p0, "Could not find API instance "

    .line 963
    .line 964
    const-string p1, " while trying to fail enqueued calls."

    .line 965
    .line 966
    invoke-static {p0, p1, v0}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 967
    .line 968
    .line 969
    move-result-object p0

    .line 970
    new-instance p1, Ljava/lang/Exception;

    .line 971
    .line 972
    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    .line 973
    .line 974
    .line 975
    const-string v0, "GoogleApiManager"

    .line 976
    .line 977
    invoke-static {v0, p0, p1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 978
    .line 979
    .line 980
    return v6

    .line 981
    :pswitch_d
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 982
    .line 983
    check-cast p1, Lmp1;

    .line 984
    .line 985
    iget-object v0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 986
    .line 987
    iget-object v1, p1, Lmp1;->c:Lgc0;

    .line 988
    .line 989
    iget-object v1, v1, Lgc0;->e:Lx3;

    .line 990
    .line 991
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 992
    .line 993
    .line 994
    move-result-object v0

    .line 995
    check-cast v0, Lcp1;

    .line 996
    .line 997
    if-nez v0, :cond_22

    .line 998
    .line 999
    iget-object v0, p1, Lmp1;->c:Lgc0;

    .line 1000
    .line 1001
    invoke-virtual {p0, v0}, Llc0;->e(Lgc0;)Lcp1;

    .line 1002
    .line 1003
    .line 1004
    move-result-object v0

    .line 1005
    :cond_22
    iget-object v1, v0, Lcp1;->b:Lr3;

    .line 1006
    .line 1007
    invoke-interface {v1}, Lr3;->j()Z

    .line 1008
    .line 1009
    .line 1010
    move-result v1

    .line 1011
    if-eqz v1, :cond_23

    .line 1012
    .line 1013
    iget-object p0, p0, Llc0;->i:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 1014
    .line 1015
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 1016
    .line 1017
    .line 1018
    move-result p0

    .line 1019
    iget v1, p1, Lmp1;->b:I

    .line 1020
    .line 1021
    if-eq p0, v1, :cond_23

    .line 1022
    .line 1023
    iget-object p0, p1, Lmp1;->a:Ldq1;

    .line 1024
    .line 1025
    sget-object p1, Llc0;->o:Lcom/google/android/gms/common/api/Status;

    .line 1026
    .line 1027
    invoke-virtual {p0, p1}, Ldq1;->a(Lcom/google/android/gms/common/api/Status;)V

    .line 1028
    .line 1029
    .line 1030
    invoke-virtual {v0}, Lcp1;->q()V

    .line 1031
    .line 1032
    .line 1033
    return v6

    .line 1034
    :cond_23
    iget-object p0, p1, Lmp1;->a:Ldq1;

    .line 1035
    .line 1036
    invoke-virtual {v0, p0}, Lcp1;->n(Ldq1;)V

    .line 1037
    .line 1038
    .line 1039
    return v6

    .line 1040
    :pswitch_e
    iget-object p0, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1041
    .line 1042
    invoke-virtual {p0}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 1043
    .line 1044
    .line 1045
    move-result-object p0

    .line 1046
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 1047
    .line 1048
    .line 1049
    move-result-object p0

    .line 1050
    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 1051
    .line 1052
    .line 1053
    move-result p1

    .line 1054
    if-eqz p1, :cond_25

    .line 1055
    .line 1056
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1057
    .line 1058
    .line 1059
    move-result-object p1

    .line 1060
    check-cast p1, Lcp1;

    .line 1061
    .line 1062
    iget-object v0, p1, Lcp1;->m:Llc0;

    .line 1063
    .line 1064
    iget-object v0, v0, Llc0;->m:Ljq1;

    .line 1065
    .line 1066
    invoke-static {v0}, Lkg2;->c(Landroid/os/Handler;)V

    .line 1067
    .line 1068
    .line 1069
    iput-object v5, p1, Lcp1;->k:Lmo;

    .line 1070
    .line 1071
    invoke-virtual {p1}, Lcp1;->m()V

    .line 1072
    .line 1073
    .line 1074
    goto :goto_e

    .line 1075
    :pswitch_f
    iget-object p0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1076
    .line 1077
    invoke-static {p0}, Lgp;->f(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    .line 1078
    .line 1079
    .line 1080
    move-result-object p0

    .line 1081
    throw p0

    .line 1082
    :pswitch_10
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    .line 1083
    .line 1084
    check-cast p1, Ljava/lang/Boolean;

    .line 1085
    .line 1086
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1087
    .line 1088
    .line 1089
    move-result p1

    .line 1090
    if-eq v6, p1, :cond_24

    .line 1091
    .line 1092
    goto :goto_f

    .line 1093
    :cond_24
    const-wide/16 v1, 0x2710

    .line 1094
    .line 1095
    :goto_f
    iput-wide v1, p0, Llc0;->a:J

    .line 1096
    .line 1097
    iget-object p1, p0, Llc0;->m:Ljq1;

    .line 1098
    .line 1099
    const/16 v0, 0xc

    .line 1100
    .line 1101
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeMessages(I)V

    .line 1102
    .line 1103
    .line 1104
    iget-object p1, p0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 1105
    .line 1106
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;

    .line 1107
    .line 1108
    .line 1109
    move-result-object p1

    .line 1110
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1111
    .line 1112
    .line 1113
    move-result-object p1

    .line 1114
    :goto_10
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 1115
    .line 1116
    .line 1117
    move-result v1

    .line 1118
    if-eqz v1, :cond_25

    .line 1119
    .line 1120
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1121
    .line 1122
    .line 1123
    move-result-object v1

    .line 1124
    check-cast v1, Lx3;

    .line 1125
    .line 1126
    iget-object v2, p0, Llc0;->m:Ljq1;

    .line 1127
    .line 1128
    invoke-virtual {v2, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    .line 1129
    .line 1130
    .line 1131
    move-result-object v1

    .line 1132
    iget-wide v3, p0, Llc0;->a:J

    .line 1133
    .line 1134
    invoke-virtual {v2, v1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    .line 1135
    .line 1136
    .line 1137
    goto :goto_10

    .line 1138
    :cond_25
    :goto_11
    return v6

    .line 1139
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_d
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_d
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
