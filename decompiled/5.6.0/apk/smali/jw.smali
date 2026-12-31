.class public final Ljw;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:Z

.field public final b:Ljava/lang/Object;

.field public final c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;

.field public final f:Ljava/io/Serializable;

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lv40;Lp50;)V
    .locals 3

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljw;->b:Ljava/lang/Object;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljw;->f:Ljava/io/Serializable;

    const/4 v0, 0x0

    .line 46
    iput-boolean v0, p0, Ljw;->a:Z

    .line 47
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 48
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 49
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 50
    iput-object p2, p0, Ljw;->c:Ljava/lang/Object;

    .line 51
    iput-object p3, p0, Ljw;->d:Ljava/lang/Object;

    .line 52
    new-instance p3, Lr50;

    .line 53
    iget-object v0, p2, Lv40;->c:Llt;

    .line 54
    iget-object v1, p2, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 55
    iget-object v2, p2, Lv40;->s:Llw0;

    .line 56
    iget-object v2, v2, Llw0;->V:Lw40;

    .line 57
    invoke-direct {p3, p1, p2, v0, v1}, Lr50;-><init>(Landroid/content/Context;Lv40;Lu9;Lio/flutter/embedding/engine/renderer/e;)V

    iput-object p3, p0, Ljw;->e:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/res/AssetManager;Ljava/util/concurrent/Executor;Lby0;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    iput-boolean p1, p0, Ljw;->a:Z

    .line 6
    .line 7
    iput-object p2, p0, Ljw;->b:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p3, p0, Ljw;->c:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p4, p0, Ljw;->g:Ljava/lang/Object;

    .line 12
    .line 13
    iput-object p5, p0, Ljw;->f:Ljava/io/Serializable;

    .line 14
    .line 15
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 16
    .line 17
    const/16 p2, 0x1f

    .line 18
    .line 19
    if-lt p1, p2, :cond_0

    .line 20
    .line 21
    sget-object p1, Ltt1;->c:[B

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    packed-switch p1, :pswitch_data_0

    .line 25
    .line 26
    .line 27
    const/4 p1, 0x0

    .line 28
    goto :goto_0

    .line 29
    :pswitch_0
    sget-object p1, Ltt1;->d:[B

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :pswitch_1
    sget-object p1, Ltt1;->e:[B

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :pswitch_2
    sget-object p1, Ltt1;->f:[B

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :pswitch_3
    sget-object p1, Ltt1;->g:[B

    .line 39
    .line 40
    :goto_0
    iput-object p1, p0, Ljw;->d:Ljava/lang/Object;

    .line 41
    .line 42
    return-void

    .line 43
    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_3
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public a(Ls50;)V
    .locals 4

    .line 1
    iget-object v0, p0, Ljw;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/HashMap;

    .line 4
    .line 5
    const-string v1, "Attempted to register plugin ("

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    const-string v3, "FlutterEngineConnectionRegistry#add "

    .line 16
    .line 17
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-static {v2}, Lhh1;->b(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-eqz v2, :cond_0

    .line 33
    .line 34
    const-string v0, "FlutterEngineCxnRegstry"

    .line 35
    .line 36
    new-instance v2, Ljava/lang/StringBuilder;

    .line 37
    .line 38
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    const-string p1, ") but it was already registered with this FlutterEngine ("

    .line 45
    .line 46
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    iget-object p0, p0, Ljw;->c:Ljava/lang/Object;

    .line 50
    .line 51
    check-cast p0, Lv40;

    .line 52
    .line 53
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    const-string p0, ")."

    .line 57
    .line 58
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    .line 67
    .line 68
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :cond_0
    :try_start_1
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    iget-object v0, p0, Ljw;->e:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast v0, Lr50;

    .line 85
    .line 86
    invoke-interface {p1, v0}, Ls50;->onAttachedToEngine(Lr50;)V

    .line 87
    .line 88
    .line 89
    instance-of v0, p1, Lh1;

    .line 90
    .line 91
    if-eqz v0, :cond_1

    .line 92
    .line 93
    move-object v0, p1

    .line 94
    check-cast v0, Lh1;

    .line 95
    .line 96
    iget-object v1, p0, Ljw;->f:Ljava/io/Serializable;

    .line 97
    .line 98
    check-cast v1, Ljava/util/HashMap;

    .line 99
    .line 100
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    invoke-virtual {v1, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    invoke-virtual {p0}, Ljw;->f()Z

    .line 108
    .line 109
    .line 110
    move-result p1

    .line 111
    if-eqz p1, :cond_1

    .line 112
    .line 113
    iget-object p0, p0, Ljw;->h:Ljava/lang/Object;

    .line 114
    .line 115
    check-cast p0, Lx40;

    .line 116
    .line 117
    invoke-interface {v0, p0}, Lh1;->onAttachedToActivity(Li1;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 118
    .line 119
    .line 120
    :cond_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :catchall_0
    move-exception p0

    .line 125
    :try_start_2
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 126
    .line 127
    .line 128
    goto :goto_0

    .line 129
    :catchall_1
    move-exception p1

    .line 130
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 131
    .line 132
    .line 133
    :goto_0
    throw p0
.end method

.method public b(Lm40;Lll0;)V
    .locals 5

    .line 1
    new-instance v0, Lx40;

    .line 2
    .line 3
    invoke-direct {v0, p1, p2}, Lx40;-><init>(Lm40;Lll0;)V

    .line 4
    .line 5
    .line 6
    iput-object v0, p0, Ljw;->h:Ljava/lang/Object;

    .line 7
    .line 8
    iget-object p2, p0, Ljw;->d:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p2, Lp50;

    .line 11
    .line 12
    iget-boolean p2, p2, Lp50;->a:Z

    .line 13
    .line 14
    if-nez p2, :cond_0

    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 17
    .line 18
    .line 19
    :cond_0
    iget-object p2, p0, Ljw;->c:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p2, Lv40;

    .line 22
    .line 23
    iget-object v0, p2, Lv40;->s:Llw0;

    .line 24
    .line 25
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    iget-object v0, p2, Lv40;->u:Lx0;

    .line 29
    .line 30
    iget-object v1, p2, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 31
    .line 32
    iget-object p2, p2, Lv40;->c:Llt;

    .line 33
    .line 34
    iget-object v2, v0, Lx0;->W:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v2, Llw0;

    .line 37
    .line 38
    iget-object v3, v2, Llw0;->W:Lm40;

    .line 39
    .line 40
    const-string v4, "A PlatformViewsController can only be attached to a single output target.\nattach was called while the PlatformViewsController was already attached."

    .line 41
    .line 42
    if-nez v3, :cond_4

    .line 43
    .line 44
    iput-object p1, v2, Llw0;->W:Lm40;

    .line 45
    .line 46
    iput-object v1, v2, Llw0;->Z:Lio/flutter/embedding/engine/renderer/e;

    .line 47
    .line 48
    new-instance v1, Lmr1;

    .line 49
    .line 50
    const/16 v3, 0x12

    .line 51
    .line 52
    invoke-direct {v1, p2, v3}, Lmr1;-><init>(Llt;I)V

    .line 53
    .line 54
    .line 55
    iput-object v1, v2, Llw0;->b0:Lmr1;

    .line 56
    .line 57
    iget-object v1, v0, Lx0;->X:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast v1, Lkw0;

    .line 60
    .line 61
    iget-object v3, v1, Lkw0;->W:Lm40;

    .line 62
    .line 63
    if-nez v3, :cond_3

    .line 64
    .line 65
    iput-object p1, v1, Lkw0;->W:Lm40;

    .line 66
    .line 67
    new-instance p1, Lyc0;

    .line 68
    .line 69
    const/16 v3, 0x16

    .line 70
    .line 71
    invoke-direct {p1, p2, v3}, Lyc0;-><init>(Llt;I)V

    .line 72
    .line 73
    .line 74
    iput-object p1, v1, Lkw0;->Z:Lyc0;

    .line 75
    .line 76
    iget-object p2, v1, Lkw0;->m0:Ld50;

    .line 77
    .line 78
    iput-object p2, p1, Lyc0;->W:Ljava/lang/Object;

    .line 79
    .line 80
    iget-object p1, v2, Llw0;->b0:Lmr1;

    .line 81
    .line 82
    iput-object v0, p1, Lmr1;->W:Ljava/lang/Object;

    .line 83
    .line 84
    iget-object p1, p0, Ljw;->f:Ljava/io/Serializable;

    .line 85
    .line 86
    check-cast p1, Ljava/util/HashMap;

    .line 87
    .line 88
    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 97
    .line 98
    .line 99
    move-result p2

    .line 100
    if-eqz p2, :cond_2

    .line 101
    .line 102
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object p2

    .line 106
    check-cast p2, Lh1;

    .line 107
    .line 108
    iget-boolean v0, p0, Ljw;->a:Z

    .line 109
    .line 110
    iget-object v1, p0, Ljw;->h:Ljava/lang/Object;

    .line 111
    .line 112
    check-cast v1, Lx40;

    .line 113
    .line 114
    if-eqz v0, :cond_1

    .line 115
    .line 116
    invoke-interface {p2, v1}, Lh1;->onReattachedToActivityForConfigChanges(Li1;)V

    .line 117
    .line 118
    .line 119
    goto :goto_0

    .line 120
    :cond_1
    invoke-interface {p2, v1}, Lh1;->onAttachedToActivity(Li1;)V

    .line 121
    .line 122
    .line 123
    goto :goto_0

    .line 124
    :cond_2
    const/4 p1, 0x0

    .line 125
    iput-boolean p1, p0, Ljw;->a:Z

    .line 126
    .line 127
    return-void

    .line 128
    :cond_3
    new-instance p0, Ljava/lang/AssertionError;

    .line 129
    .line 130
    invoke-direct {p0, v4}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 131
    .line 132
    .line 133
    throw p0

    .line 134
    :cond_4
    new-instance p0, Ljava/lang/AssertionError;

    .line 135
    .line 136
    invoke-direct {p0, v4}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 137
    .line 138
    .line 139
    throw p0
.end method

.method public c()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljw;->f()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    const-string v0, "FlutterEngineConnectionRegistry#detachFromActivity"

    .line 8
    .line 9
    invoke-static {v0}, Lhh1;->b(Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    :try_start_0
    iget-object v0, p0, Ljw;->f:Ljava/io/Serializable;

    .line 13
    .line 14
    check-cast v0, Ljava/util/HashMap;

    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-eqz v1, :cond_0

    .line 29
    .line 30
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Lh1;

    .line 35
    .line 36
    invoke-interface {v1}, Lh1;->onDetachedFromActivity()V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    invoke-virtual {p0}, Ljw;->d()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    .line 42
    .line 43
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :catchall_0
    move-exception p0

    .line 48
    :try_start_1
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :catchall_1
    move-exception v0

    .line 53
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 54
    .line 55
    .line 56
    :goto_1
    throw p0

    .line 57
    :cond_1
    const-string p0, "FlutterEngineCxnRegstry"

    .line 58
    .line 59
    const-string v0, "Attempted to detach plugins from an Activity when no Activity was attached."

    .line 60
    .line 61
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    .line 63
    .line 64
    return-void
.end method

.method public d()V
    .locals 4

    .line 1
    iget-object v0, p0, Ljw;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lv40;

    .line 4
    .line 5
    iget-object v1, v0, Lv40;->s:Llw0;

    .line 6
    .line 7
    iget-object v2, v1, Llw0;->b0:Lmr1;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    if-eqz v2, :cond_0

    .line 11
    .line 12
    iput-object v3, v2, Lmr1;->W:Ljava/lang/Object;

    .line 13
    .line 14
    :cond_0
    invoke-virtual {v1}, Llw0;->a()V

    .line 15
    .line 16
    .line 17
    iput-object v3, v1, Llw0;->b0:Lmr1;

    .line 18
    .line 19
    iput-object v3, v1, Llw0;->W:Lm40;

    .line 20
    .line 21
    iput-object v3, v1, Llw0;->Z:Lio/flutter/embedding/engine/renderer/e;

    .line 22
    .line 23
    iget-object v0, v0, Lv40;->t:Lkw0;

    .line 24
    .line 25
    iget-object v1, v0, Lkw0;->Z:Lyc0;

    .line 26
    .line 27
    if-eqz v1, :cond_1

    .line 28
    .line 29
    iput-object v3, v1, Lyc0;->W:Ljava/lang/Object;

    .line 30
    .line 31
    :cond_1
    iget-object v1, v0, Lkw0;->j0:Landroid/view/Surface;

    .line 32
    .line 33
    if-eqz v1, :cond_2

    .line 34
    .line 35
    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 36
    .line 37
    .line 38
    iput-object v3, v0, Lkw0;->j0:Landroid/view/Surface;

    .line 39
    .line 40
    iput-object v3, v0, Lkw0;->k0:Landroid/view/SurfaceControl;

    .line 41
    .line 42
    :cond_2
    iput-object v3, v0, Lkw0;->Z:Lyc0;

    .line 43
    .line 44
    iput-object v3, v0, Lkw0;->W:Lm40;

    .line 45
    .line 46
    iput-object v3, p0, Ljw;->g:Ljava/lang/Object;

    .line 47
    .line 48
    iput-object v3, p0, Ljw;->h:Ljava/lang/Object;

    .line 49
    .line 50
    return-void
.end method

.method public e()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljw;->f()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Ljw;->c()V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method public f()Z
    .locals 0

    .line 1
    iget-object p0, p0, Ljw;->g:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lp40;

    .line 4
    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public g(Landroid/content/res/AssetManager;Ljava/lang/String;)Ljava/io/FileInputStream;
    .locals 0

    .line 1
    :try_start_0
    invoke-virtual {p1, p2}, Landroid/content/res/AssetManager;->openFd(Ljava/lang/String;)Landroid/content/res/AssetFileDescriptor;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    invoke-virtual {p1}, Landroid/content/res/AssetFileDescriptor;->createInputStream()Ljava/io/FileInputStream;

    .line 6
    .line 7
    .line 8
    move-result-object p0
    :try_end_0
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9
    return-object p0

    .line 10
    :catch_0
    move-exception p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    if-eqz p1, :cond_0

    .line 16
    .line 17
    const-string p2, "compressed"

    .line 18
    .line 19
    invoke-virtual {p1, p2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    if-eqz p1, :cond_0

    .line 24
    .line 25
    iget-object p0, p0, Ljw;->c:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast p0, Lby0;

    .line 28
    .line 29
    invoke-interface {p0}, Lby0;->e()V

    .line 30
    .line 31
    .line 32
    :cond_0
    const/4 p0, 0x0

    .line 33
    return-object p0
.end method

.method public h(ILjava/io/Serializable;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ljw;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/Executor;

    .line 4
    .line 5
    new-instance v1, Lmd;

    .line 6
    .line 7
    invoke-direct {v1, p0, p1, p2}, Lmd;-><init>(Ljw;ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method
