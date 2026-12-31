.class public final Ly5;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ls50;


# instance fields
.field public V:Lc9;

.field public W:Landroid/content/Context;

.field public X:Lu9;

.field public Y:Ldk0;

.field public final Z:Ljava/util/concurrent/ConcurrentHashMap;

.field public a0:Lr5;


# direct methods
.method public constructor <init>()V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Ly5;->Z:Ljava/util/concurrent/ConcurrentHashMap;

    .line 10
    .line 11
    new-instance v1, Lr5;

    .line 12
    .line 13
    const/4 v6, 0x1

    .line 14
    const/4 v7, 0x0

    .line 15
    const/4 v2, 0x0

    .line 16
    const/4 v3, 0x0

    .line 17
    const/4 v4, 0x2

    .line 18
    const/4 v5, 0x1

    .line 19
    invoke-direct/range {v1 .. v7}, Lr5;-><init>(ZZIIII)V

    .line 20
    .line 21
    .line 22
    iput-object v1, p0, Ly5;->a0:Lr5;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final a()Landroid/media/AudioManager;
    .locals 1

    .line 1
    iget-object p0, p0, Ly5;->W:Landroid/content/Context;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "audio"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    check-cast p0, Landroid/media/AudioManager;

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_0
    const-string p0, "context"

    .line 22
    .line 23
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    const/4 p0, 0x0

    .line 27
    throw p0
.end method

.method public final b(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object p0, p0, Ly5;->V:Lc9;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lbv0;

    .line 6
    .line 7
    const-string v1, "value"

    .line 8
    .line 9
    invoke-direct {v0, v1, p1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    filled-new-array {v0}, [Lbv0;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-static {p1}, Lbp0;->a([Lbv0;)Ljava/util/HashMap;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    const-string v0, "audio.onLog"

    .line 21
    .line 22
    invoke-virtual {p0, v0, p1}, Lc9;->d(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    const-string p0, "globalEvents"

    .line 27
    .line 28
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    const/4 p0, 0x0

    .line 32
    throw p0
.end method

.method public final onAttachedToEngine(Lr50;)V
    .locals 3

    .line 1
    iget-object v0, p1, Lr50;->a:Landroid/content/Context;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Ly5;->W:Landroid/content/Context;

    .line 7
    .line 8
    iget-object p1, p1, Lr50;->c:Lu9;

    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Ly5;->X:Lu9;

    .line 14
    .line 15
    new-instance v0, Ldk0;

    .line 16
    .line 17
    invoke-direct {v0, p0}, Ldk0;-><init>(Ly5;)V

    .line 18
    .line 19
    .line 20
    iput-object v0, p0, Ly5;->Y:Ldk0;

    .line 21
    .line 22
    new-instance v0, Lx0;

    .line 23
    .line 24
    const-string v1, "xyz.luan/audioplayers"

    .line 25
    .line 26
    invoke-direct {v0, p1, v1}, Lx0;-><init>(Lu9;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance v1, Lw5;

    .line 30
    .line 31
    const/4 v2, 0x0

    .line 32
    invoke-direct {v1, p0, v2}, Lw5;-><init>(Ly5;I)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0, v1}, Lx0;->E(Lnq0;)V

    .line 36
    .line 37
    .line 38
    new-instance v0, Lx0;

    .line 39
    .line 40
    const-string v1, "xyz.luan/audioplayers.global"

    .line 41
    .line 42
    invoke-direct {v0, p1, v1}, Lx0;-><init>(Lu9;Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    new-instance v1, Lw5;

    .line 46
    .line 47
    const/4 v2, 0x1

    .line 48
    invoke-direct {v1, p0, v2}, Lw5;-><init>(Ly5;I)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v0, v1}, Lx0;->E(Lnq0;)V

    .line 52
    .line 53
    .line 54
    new-instance v0, Lc9;

    .line 55
    .line 56
    new-instance v1, Lo4;

    .line 57
    .line 58
    const-string v2, "xyz.luan/audioplayers.global/events"

    .line 59
    .line 60
    invoke-direct {v1, p1, v2}, Lo4;-><init>(Lu9;Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-direct {v0, v1}, Lc9;-><init>(Lo4;)V

    .line 64
    .line 65
    .line 66
    iput-object v0, p0, Ly5;->V:Lc9;

    .line 67
    .line 68
    return-void
.end method

.method public final onDetachedFromEngine(Lr50;)V
    .locals 4

    .line 1
    iget-object p1, p0, Ly5;->Z:Ljava/util/concurrent/ConcurrentHashMap;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    check-cast v1, Lgo1;

    .line 25
    .line 26
    invoke-virtual {v1}, Lgo1;->e()V

    .line 27
    .line 28
    .line 29
    iget-object v1, v1, Lgo1;->b:Lc9;

    .line 30
    .line 31
    invoke-virtual {v1}, Lc9;->b()V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_0
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentHashMap;->clear()V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Ly5;->Y:Ldk0;

    .line 39
    .line 40
    const/4 v0, 0x0

    .line 41
    if-eqz p1, :cond_3

    .line 42
    .line 43
    iget-object p1, p1, Ldk0;->X:Ljava/lang/Object;

    .line 44
    .line 45
    check-cast p1, Ljava/util/HashMap;

    .line 46
    .line 47
    invoke-virtual {p1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    if-eqz v2, :cond_1

    .line 60
    .line 61
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    check-cast v2, Ljava/util/Map$Entry;

    .line 66
    .line 67
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    check-cast v2, Lsa1;

    .line 72
    .line 73
    iget-object v3, v2, Lsa1;->a:Landroid/media/SoundPool;

    .line 74
    .line 75
    invoke-virtual {v3}, Landroid/media/SoundPool;->release()V

    .line 76
    .line 77
    .line 78
    iget-object v3, v2, Lsa1;->b:Ljava/util/Map;

    .line 79
    .line 80
    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 81
    .line 82
    .line 83
    iget-object v2, v2, Lsa1;->c:Ljava/util/Map;

    .line 84
    .line 85
    invoke-interface {v2}, Ljava/util/Map;->clear()V

    .line 86
    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_1
    invoke-virtual {p1}, Ljava/util/HashMap;->clear()V

    .line 90
    .line 91
    .line 92
    iget-object p0, p0, Ly5;->V:Lc9;

    .line 93
    .line 94
    if-eqz p0, :cond_2

    .line 95
    .line 96
    invoke-virtual {p0}, Lc9;->b()V

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :cond_2
    const-string p0, "globalEvents"

    .line 101
    .line 102
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw v0

    .line 106
    :cond_3
    const-string p0, "soundPoolManager"

    .line 107
    .line 108
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    throw v0
.end method
