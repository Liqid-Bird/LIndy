.class public final Lvy;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final i:Ljava/lang/Object;

.field public static volatile j:Lvy;


# instance fields
.field public final a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

.field public final b:Lz4;

.field public volatile c:I

.field public final d:Landroid/os/Handler;

.field public final e:Lsy;

.field public final f:Luy;

.field public final g:I

.field public final h:Lzu;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lvy;->i:Ljava/lang/Object;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Lf70;)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 10
    .line 11
    const/4 v1, 0x3

    .line 12
    iput v1, p0, Lvy;->c:I

    .line 13
    .line 14
    iget-object v1, p1, Lf70;->a:Luy;

    .line 15
    .line 16
    iput-object v1, p0, Lvy;->f:Luy;

    .line 17
    .line 18
    iget v2, p1, Lf70;->b:I

    .line 19
    .line 20
    iput v2, p0, Lvy;->g:I

    .line 21
    .line 22
    iget-object p1, p1, Lf70;->c:Lzu;

    .line 23
    .line 24
    iput-object p1, p0, Lvy;->h:Lzu;

    .line 25
    .line 26
    new-instance p1, Landroid/os/Handler;

    .line 27
    .line 28
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-direct {p1, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 33
    .line 34
    .line 35
    iput-object p1, p0, Lvy;->d:Landroid/os/Handler;

    .line 36
    .line 37
    new-instance p1, Lz4;

    .line 38
    .line 39
    const/4 v3, 0x0

    .line 40
    invoke-direct {p1, v3}, Lz4;-><init>(I)V

    .line 41
    .line 42
    .line 43
    iput-object p1, p0, Lvy;->b:Lz4;

    .line 44
    .line 45
    new-instance p1, Lsy;

    .line 46
    .line 47
    invoke-direct {p1, p0}, Lsy;-><init>(Lvy;)V

    .line 48
    .line 49
    .line 50
    iput-object p1, p0, Lvy;->e:Lsy;

    .line 51
    .line 52
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    invoke-interface {v4}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 57
    .line 58
    .line 59
    if-nez v2, :cond_0

    .line 60
    .line 61
    :try_start_0
    iput v3, p0, Lvy;->c:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :catchall_0
    move-exception p1

    .line 65
    iget-object p0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 66
    .line 67
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 72
    .line 73
    .line 74
    throw p1

    .line 75
    :cond_0
    :goto_0
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 80
    .line 81
    .line 82
    invoke-virtual {p0}, Lvy;->b()I

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-nez v0, :cond_1

    .line 87
    .line 88
    :try_start_1
    new-instance v0, Lry;

    .line 89
    .line 90
    invoke-direct {v0, p1}, Lry;-><init>(Lsy;)V

    .line 91
    .line 92
    .line 93
    invoke-interface {v1, v0}, Luy;->a(Lib2;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 94
    .line 95
    .line 96
    return-void

    .line 97
    :catchall_1
    move-exception p1

    .line 98
    invoke-virtual {p0, p1}, Lvy;->d(Ljava/lang/Throwable;)V

    .line 99
    .line 100
    .line 101
    :cond_1
    return-void
.end method

.method public static a()Lvy;
    .locals 4

    .line 1
    sget-object v0, Lvy;->i:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lvy;->j:Lvy;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    const/4 v2, 0x1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v2, 0x0

    .line 11
    :goto_0
    const-string v3, "EmojiCompat is not initialized.\n\nYou must initialize EmojiCompat prior to referencing the EmojiCompat instance.\n\nThe most likely cause of this error is disabling the EmojiCompatInitializer\neither explicitly in AndroidManifest.xml, or by including\nandroidx.emoji2:emoji2-bundled.\n\nAutomatic initialization is typically performed by EmojiCompatInitializer. If\nyou are not expecting to initialize EmojiCompat manually in your application,\nplease check to ensure it has not been removed from your APK\'s manifest. You can\ndo this in Android Studio using Build > Analyze APK.\n\nIn the APK Analyzer, ensure that the startup entry for\nEmojiCompatInitializer and InitializationProvider is present in\n AndroidManifest.xml. If it is missing or contains tools:node=\"remove\", and you\nintend to use automatic configuration, verify:\n\n  1. Your application does not include emoji2-bundled\n  2. All modules do not contain an exclusion manifest rule for\n     EmojiCompatInitializer or InitializationProvider. For more information\n     about manifest exclusions see the documentation for the androidx startup\n     library.\n\nIf you intend to use emoji2-bundled, please call EmojiCompat.init. You can\nlearn more in the documentation for BundledEmojiCompatConfig.\n\nIf you intended to perform manual configuration, it is recommended that you call\nEmojiCompat.init immediately on application startup.\n\nIf you still cannot resolve this issue, please open a bug with your specific\nconfiguration to help improve error message."

    .line 12
    .line 13
    invoke-static {v3, v2}, Lng2;->f(Ljava/lang/String;Z)V

    .line 14
    .line 15
    .line 16
    monitor-exit v0

    .line 17
    return-object v1

    .line 18
    :catchall_0
    move-exception v1

    .line 19
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    throw v1
.end method


# virtual methods
.method public final b()I
    .locals 1

    .line 1
    iget-object v0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 8
    .line 9
    .line 10
    :try_start_0
    iget v0, p0, Lvy;->c:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    iget-object p0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 19
    .line 20
    .line 21
    return v0

    .line 22
    :catchall_0
    move-exception v0

    .line 23
    iget-object p0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->readLock()Ljava/util/concurrent/locks/Lock;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 30
    .line 31
    .line 32
    throw v0
.end method

.method public final c()V
    .locals 4

    .line 1
    iget v0, p0, Lvy;->g:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-ne v0, v2, :cond_0

    .line 6
    .line 7
    move v0, v2

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    move v0, v1

    .line 10
    :goto_0
    const-string v3, "Set metadataLoadStrategy to LOAD_STRATEGY_MANUAL to execute manual loading"

    .line 11
    .line 12
    invoke-static {v3, v0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Lvy;->b()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-ne v0, v2, :cond_1

    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    iget-object v0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 29
    .line 30
    .line 31
    :try_start_0
    iget v0, p0, Lvy;->c:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 32
    .line 33
    if-nez v0, :cond_2

    .line 34
    .line 35
    iget-object p0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2
    :try_start_1
    iput v1, p0, Lvy;->c:I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 46
    .line 47
    iget-object v0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 54
    .line 55
    .line 56
    iget-object p0, p0, Lvy;->e:Lsy;

    .line 57
    .line 58
    iget-object v0, p0, Lsy;->a:Lvy;

    .line 59
    .line 60
    :try_start_2
    new-instance v1, Lry;

    .line 61
    .line 62
    invoke-direct {v1, p0}, Lry;-><init>(Lsy;)V

    .line 63
    .line 64
    .line 65
    iget-object p0, v0, Lvy;->f:Luy;

    .line 66
    .line 67
    invoke-interface {p0, v1}, Luy;->a(Lib2;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 68
    .line 69
    .line 70
    return-void

    .line 71
    :catchall_0
    move-exception p0

    .line 72
    invoke-virtual {v0, p0}, Lvy;->d(Ljava/lang/Throwable;)V

    .line 73
    .line 74
    .line 75
    return-void

    .line 76
    :catchall_1
    move-exception v0

    .line 77
    iget-object p0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 78
    .line 79
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 84
    .line 85
    .line 86
    throw v0
.end method

.method public final d(Ljava/lang/Throwable;)V
    .locals 3

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 13
    .line 14
    .line 15
    const/4 v1, 0x2

    .line 16
    :try_start_0
    iput v1, p0, Lvy;->c:I

    .line 17
    .line 18
    iget-object v1, p0, Lvy;->b:Lz4;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lvy;->b:Lz4;

    .line 24
    .line 25
    invoke-virtual {v1}, Lz4;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 29
    .line 30
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-interface {v1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 35
    .line 36
    .line 37
    iget-object v1, p0, Lvy;->d:Landroid/os/Handler;

    .line 38
    .line 39
    new-instance v2, Lty;

    .line 40
    .line 41
    iget p0, p0, Lvy;->c:I

    .line 42
    .line 43
    invoke-direct {v2, v0, p0, p1}, Lty;-><init>(Ljava/util/List;ILjava/lang/Throwable;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 47
    .line 48
    .line 49
    return-void

    .line 50
    :catchall_0
    move-exception p1

    .line 51
    iget-object p0, p0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 52
    .line 53
    invoke-virtual {p0}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-interface {p0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 58
    .line 59
    .line 60
    throw p1
.end method

.method public final e(Landroid/text/Spannable;II)Ljava/lang/CharSequence;
    .locals 10

    .line 1
    invoke-virtual {p0}, Lvy;->b()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x1

    .line 7
    if-ne v0, v2, :cond_0

    .line 8
    .line 9
    move v0, v2

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    move v0, v1

    .line 12
    :goto_0
    const-string v3, "Not initialized yet"

    .line 13
    .line 14
    invoke-static {v3, v0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 15
    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    if-ltz p2, :cond_18

    .line 19
    .line 20
    if-ltz p3, :cond_17

    .line 21
    .line 22
    if-gt p2, p3, :cond_1

    .line 23
    .line 24
    move v3, v2

    .line 25
    goto :goto_1

    .line 26
    :cond_1
    move v3, v1

    .line 27
    :goto_1
    const-string v4, "start should be <= than end"

    .line 28
    .line 29
    invoke-static {v4, v3}, Lng2;->a(Ljava/lang/String;Z)V

    .line 30
    .line 31
    .line 32
    if-nez p1, :cond_2

    .line 33
    .line 34
    return-object v0

    .line 35
    :cond_2
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-gt p2, v0, :cond_3

    .line 40
    .line 41
    move v0, v2

    .line 42
    goto :goto_2

    .line 43
    :cond_3
    move v0, v1

    .line 44
    :goto_2
    const-string v3, "start should be < than charSequence length"

    .line 45
    .line 46
    invoke-static {v3, v0}, Lng2;->a(Ljava/lang/String;Z)V

    .line 47
    .line 48
    .line 49
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-gt p3, v0, :cond_4

    .line 54
    .line 55
    move v0, v2

    .line 56
    goto :goto_3

    .line 57
    :cond_4
    move v0, v1

    .line 58
    :goto_3
    const-string v3, "end should be < than charSequence length"

    .line 59
    .line 60
    invoke-static {v3, v0}, Lng2;->a(Ljava/lang/String;Z)V

    .line 61
    .line 62
    .line 63
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 64
    .line 65
    .line 66
    move-result v0

    .line 67
    if-eqz v0, :cond_16

    .line 68
    .line 69
    if-ne p2, p3, :cond_5

    .line 70
    .line 71
    goto/16 :goto_a

    .line 72
    .line 73
    :cond_5
    iget-object p0, p0, Lvy;->e:Lsy;

    .line 74
    .line 75
    iget-object p0, p0, Lsy;->b:Lao;

    .line 76
    .line 77
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    const-class v0, Lci1;

    .line 81
    .line 82
    instance-of v3, p1, Lab1;

    .line 83
    .line 84
    if-eqz v3, :cond_6

    .line 85
    .line 86
    move-object v4, p1

    .line 87
    check-cast v4, Lab1;

    .line 88
    .line 89
    invoke-virtual {v4}, Lab1;->a()V

    .line 90
    .line 91
    .line 92
    :cond_6
    :try_start_0
    new-instance v4, Lni1;

    .line 93
    .line 94
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 95
    .line 96
    .line 97
    iput-boolean v1, v4, Lni1;->V:Z

    .line 98
    .line 99
    iput-object p1, v4, Lni1;->W:Landroid/text/Spannable;

    .line 100
    .line 101
    invoke-interface {p1, p2, p3, v0}, Landroid/text/Spanned;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    check-cast v0, [Lci1;

    .line 106
    .line 107
    if-eqz v0, :cond_8

    .line 108
    .line 109
    array-length v5, v0

    .line 110
    if-lez v5, :cond_8

    .line 111
    .line 112
    array-length v5, v0

    .line 113
    move v6, v1

    .line 114
    :goto_4
    if-ge v6, v5, :cond_8

    .line 115
    .line 116
    aget-object v7, v0, v6

    .line 117
    .line 118
    iget-object v8, v4, Lni1;->W:Landroid/text/Spannable;

    .line 119
    .line 120
    invoke-interface {v8, v7}, Landroid/text/Spanned;->getSpanStart(Ljava/lang/Object;)I

    .line 121
    .line 122
    .line 123
    move-result v8

    .line 124
    iget-object v9, v4, Lni1;->W:Landroid/text/Spannable;

    .line 125
    .line 126
    invoke-interface {v9, v7}, Landroid/text/Spanned;->getSpanEnd(Ljava/lang/Object;)I

    .line 127
    .line 128
    .line 129
    move-result v9

    .line 130
    if-eq v8, p3, :cond_7

    .line 131
    .line 132
    invoke-virtual {v4, v7}, Lni1;->removeSpan(Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    goto :goto_5

    .line 136
    :catchall_0
    move-exception p0

    .line 137
    goto/16 :goto_9

    .line 138
    .line 139
    :cond_7
    :goto_5
    invoke-static {v8, p2}, Ljava/lang/Math;->min(II)I

    .line 140
    .line 141
    .line 142
    move-result p2

    .line 143
    invoke-static {v9, p3}, Ljava/lang/Math;->max(II)I

    .line 144
    .line 145
    .line 146
    move-result p3

    .line 147
    add-int/lit8 v6, v6, 0x1

    .line 148
    .line 149
    goto :goto_4

    .line 150
    :cond_8
    if-eq p2, p3, :cond_14

    .line 151
    .line 152
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    .line 153
    .line 154
    .line 155
    move-result v0

    .line 156
    if-lt p2, v0, :cond_9

    .line 157
    .line 158
    goto/16 :goto_8

    .line 159
    .line 160
    :cond_9
    new-instance v0, Lcz;

    .line 161
    .line 162
    iget-object v5, p0, Lao;->W:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v5, Lx0;

    .line 165
    .line 166
    iget-object v5, v5, Lx0;->Y:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v5, Lgq0;

    .line 169
    .line 170
    invoke-direct {v0, v5}, Lcz;-><init>(Lgq0;)V

    .line 171
    .line 172
    .line 173
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    .line 174
    .line 175
    .line 176
    move-result v5

    .line 177
    move v6, v5

    .line 178
    move v5, v1

    .line 179
    :cond_a
    :goto_6
    move v1, p2

    .line 180
    :cond_b
    :goto_7
    const/16 v7, 0x21

    .line 181
    .line 182
    const/4 v8, 0x2

    .line 183
    const v9, 0x7fffffff

    .line 184
    .line 185
    .line 186
    if-ge p2, p3, :cond_10

    .line 187
    .line 188
    if-ge v5, v9, :cond_10

    .line 189
    .line 190
    invoke-virtual {v0, v6}, Lcz;->a(I)I

    .line 191
    .line 192
    .line 193
    move-result v9

    .line 194
    if-eq v9, v2, :cond_e

    .line 195
    .line 196
    if-eq v9, v8, :cond_d

    .line 197
    .line 198
    const/4 v8, 0x3

    .line 199
    if-eq v9, v8, :cond_c

    .line 200
    .line 201
    goto :goto_7

    .line 202
    :cond_c
    iget-object v8, v0, Lcz;->d:Lgq0;

    .line 203
    .line 204
    iget-object v8, v8, Lgq0;->b:Lbz;

    .line 205
    .line 206
    invoke-virtual {p0, p1, v1, p2, v8}, Lao;->J(Ljava/lang/CharSequence;IILbz;)Z

    .line 207
    .line 208
    .line 209
    move-result v8

    .line 210
    if-nez v8, :cond_a

    .line 211
    .line 212
    iget-object v8, v0, Lcz;->d:Lgq0;

    .line 213
    .line 214
    iget-object v8, v8, Lgq0;->b:Lbz;

    .line 215
    .line 216
    new-instance v9, Lci1;

    .line 217
    .line 218
    invoke-direct {v9, v8}, Lci1;-><init>(Lbz;)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {v4, v9, v1, p2, v7}, Lni1;->setSpan(Ljava/lang/Object;III)V

    .line 222
    .line 223
    .line 224
    add-int/lit8 v5, v5, 0x1

    .line 225
    .line 226
    goto :goto_6

    .line 227
    :cond_d
    invoke-static {v6}, Ljava/lang/Character;->charCount(I)I

    .line 228
    .line 229
    .line 230
    move-result v7

    .line 231
    add-int/2addr p2, v7

    .line 232
    if-ge p2, p3, :cond_b

    .line 233
    .line 234
    invoke-static {p1, p2}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    .line 235
    .line 236
    .line 237
    move-result v6

    .line 238
    goto :goto_7

    .line 239
    :cond_e
    invoke-static {p1, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    .line 240
    .line 241
    .line 242
    move-result p2

    .line 243
    invoke-static {p2}, Ljava/lang/Character;->charCount(I)I

    .line 244
    .line 245
    .line 246
    move-result p2

    .line 247
    add-int/2addr v1, p2

    .line 248
    if-ge v1, p3, :cond_f

    .line 249
    .line 250
    invoke-static {p1, v1}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    .line 251
    .line 252
    .line 253
    move-result p2

    .line 254
    move v6, p2

    .line 255
    :cond_f
    move p2, v1

    .line 256
    goto :goto_7

    .line 257
    :cond_10
    iget p3, v0, Lcz;->a:I

    .line 258
    .line 259
    if-ne p3, v8, :cond_12

    .line 260
    .line 261
    iget-object p3, v0, Lcz;->c:Lgq0;

    .line 262
    .line 263
    iget-object p3, p3, Lgq0;->b:Lbz;

    .line 264
    .line 265
    if-eqz p3, :cond_12

    .line 266
    .line 267
    iget p3, v0, Lcz;->f:I

    .line 268
    .line 269
    if-gt p3, v2, :cond_11

    .line 270
    .line 271
    invoke-virtual {v0}, Lcz;->c()Z

    .line 272
    .line 273
    .line 274
    move-result p3

    .line 275
    if-eqz p3, :cond_12

    .line 276
    .line 277
    :cond_11
    if-ge v5, v9, :cond_12

    .line 278
    .line 279
    iget-object p3, v0, Lcz;->c:Lgq0;

    .line 280
    .line 281
    iget-object p3, p3, Lgq0;->b:Lbz;

    .line 282
    .line 283
    invoke-virtual {p0, p1, v1, p2, p3}, Lao;->J(Ljava/lang/CharSequence;IILbz;)Z

    .line 284
    .line 285
    .line 286
    move-result p0

    .line 287
    if-nez p0, :cond_12

    .line 288
    .line 289
    iget-object p0, v0, Lcz;->c:Lgq0;

    .line 290
    .line 291
    iget-object p0, p0, Lgq0;->b:Lbz;

    .line 292
    .line 293
    new-instance p3, Lci1;

    .line 294
    .line 295
    invoke-direct {p3, p0}, Lci1;-><init>(Lbz;)V

    .line 296
    .line 297
    .line 298
    invoke-virtual {v4, p3, v1, p2, v7}, Lni1;->setSpan(Ljava/lang/Object;III)V

    .line 299
    .line 300
    .line 301
    :cond_12
    iget-object p0, v4, Lni1;->W:Landroid/text/Spannable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 302
    .line 303
    if-eqz v3, :cond_13

    .line 304
    .line 305
    check-cast p1, Lab1;

    .line 306
    .line 307
    invoke-virtual {p1}, Lab1;->b()V

    .line 308
    .line 309
    .line 310
    :cond_13
    return-object p0

    .line 311
    :cond_14
    :goto_8
    if-eqz v3, :cond_16

    .line 312
    .line 313
    move-object p0, p1

    .line 314
    check-cast p0, Lab1;

    .line 315
    .line 316
    invoke-virtual {p0}, Lab1;->b()V

    .line 317
    .line 318
    .line 319
    return-object p1

    .line 320
    :goto_9
    if-eqz v3, :cond_15

    .line 321
    .line 322
    check-cast p1, Lab1;

    .line 323
    .line 324
    invoke-virtual {p1}, Lab1;->b()V

    .line 325
    .line 326
    .line 327
    :cond_15
    throw p0

    .line 328
    :cond_16
    :goto_a
    return-object p1

    .line 329
    :cond_17
    const-string p0, "end cannot be negative"

    .line 330
    .line 331
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 332
    .line 333
    .line 334
    return-object v0

    .line 335
    :cond_18
    const-string p0, "start cannot be negative"

    .line 336
    .line 337
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 338
    .line 339
    .line 340
    return-object v0
.end method
