.class public final Llt;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lu9;


# instance fields
.field public final V:Lio/flutter/embedding/engine/FlutterJNI;

.field public final W:Landroid/content/res/AssetManager;

.field public final X:J

.field public final Y:Lrt;

.field public final Z:Lv21;

.field public a0:Z


# direct methods
.method public constructor <init>(Lio/flutter/embedding/engine/FlutterJNI;Landroid/content/res/AssetManager;J)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Llt;->a0:Z

    .line 6
    .line 7
    new-instance v0, Lmo2;

    .line 8
    .line 9
    const/16 v1, 0x18

    .line 10
    .line 11
    invoke-direct {v0, v1, p0}, Lmo2;-><init>(ILjava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Llt;->V:Lio/flutter/embedding/engine/FlutterJNI;

    .line 15
    .line 16
    iput-object p2, p0, Llt;->W:Landroid/content/res/AssetManager;

    .line 17
    .line 18
    iput-wide p3, p0, Llt;->X:J

    .line 19
    .line 20
    new-instance p2, Lrt;

    .line 21
    .line 22
    invoke-direct {p2, p1}, Lrt;-><init>(Lio/flutter/embedding/engine/FlutterJNI;)V

    .line 23
    .line 24
    .line 25
    iput-object p2, p0, Llt;->Y:Lrt;

    .line 26
    .line 27
    const-string p3, "flutter/isolate"

    .line 28
    .line 29
    const/4 p4, 0x0

    .line 30
    invoke-virtual {p2, p3, v0, p4}, Lrt;->h(Ljava/lang/String;Ls9;Lbj2;)V

    .line 31
    .line 32
    .line 33
    new-instance p3, Lv21;

    .line 34
    .line 35
    const/16 p4, 0x8

    .line 36
    .line 37
    invoke-direct {p3, p4, p2}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    iput-object p3, p0, Llt;->Z:Lv21;

    .line 41
    .line 42
    invoke-virtual {p1}, Lio/flutter/embedding/engine/FlutterJNI;->isAttached()Z

    .line 43
    .line 44
    .line 45
    move-result p1

    .line 46
    if-eqz p1, :cond_0

    .line 47
    .line 48
    const/4 p1, 0x1

    .line 49
    iput-boolean p1, p0, Llt;->a0:Z

    .line 50
    .line 51
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Lkt;Ljava/util/List;)V
    .locals 9

    .line 1
    iget-boolean v0, p0, Llt;->a0:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-string p0, "DartExecutor"

    .line 6
    .line 7
    const-string p1, "Attempted to run a DartExecutor that is already running."

    .line 8
    .line 9
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "DartExecutor#executeDartEntrypoint"

    .line 14
    .line 15
    invoke-static {v0}, Lhh1;->b(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    :try_start_0
    invoke-static {p1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    iget-object v1, p0, Llt;->V:Lio/flutter/embedding/engine/FlutterJNI;

    .line 22
    .line 23
    iget-object v2, p1, Lkt;->a:Ljava/lang/String;

    .line 24
    .line 25
    iget-object v3, p1, Lkt;->c:Ljava/lang/String;

    .line 26
    .line 27
    iget-object v4, p1, Lkt;->b:Ljava/lang/String;

    .line 28
    .line 29
    iget-object v5, p0, Llt;->W:Landroid/content/res/AssetManager;

    .line 30
    .line 31
    iget-wide v7, p0, Llt;->X:J

    .line 32
    .line 33
    move-object v6, p2

    .line 34
    invoke-virtual/range {v1 .. v8}, Lio/flutter/embedding/engine/FlutterJNI;->runBundleAndSnapshotFromLibrary(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/res/AssetManager;Ljava/util/List;J)V

    .line 35
    .line 36
    .line 37
    const/4 p1, 0x1

    .line 38
    iput-boolean p1, p0, Llt;->a0:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 39
    .line 40
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :catchall_0
    move-exception v0

    .line 45
    move-object p0, v0

    .line 46
    :try_start_1
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :catchall_1
    move-exception v0

    .line 51
    move-object p1, v0

    .line 52
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 53
    .line 54
    .line 55
    :goto_0
    throw p0
.end method

.method public final b(Lbj2;)Lbj2;
    .locals 0

    .line 1
    iget-object p0, p0, Llt;->Z:Lv21;

    .line 2
    .line 3
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lrt;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Lrt;->b(Lbj2;)Lbj2;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final c(Ljava/lang/String;Ls9;)V
    .locals 0

    .line 1
    iget-object p0, p0, Llt;->Z:Lv21;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lv21;->c(Ljava/lang/String;Ls9;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final d(Ljava/lang/String;Ljava/nio/ByteBuffer;)V
    .locals 0

    .line 1
    iget-object p0, p0, Llt;->Z:Lv21;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lv21;->d(Ljava/lang/String;Ljava/nio/ByteBuffer;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final f(Ljava/lang/String;Ljava/nio/ByteBuffer;Lt9;)V
    .locals 0

    .line 1
    iget-object p0, p0, Llt;->Z:Lv21;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lv21;->f(Ljava/lang/String;Ljava/nio/ByteBuffer;Lt9;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final h(Ljava/lang/String;Ls9;Lbj2;)V
    .locals 0

    .line 1
    iget-object p0, p0, Llt;->Z:Lv21;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2, p3}, Lv21;->h(Ljava/lang/String;Ls9;Lbj2;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
