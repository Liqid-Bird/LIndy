.class public abstract Llg;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lk5;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Lmv1;->b(I)Lk5;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    sput-object v0, Llg;->a:Lk5;

    .line 7
    .line 8
    return-void
.end method

.method public static final a(Lfg;)Ljg;
    .locals 2

    .line 1
    const-string v0, "CameraPipe"

    .line 2
    .line 3
    :try_start_0
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Lmr1;

    .line 7
    .line 8
    const/4 v1, 0x4

    .line 9
    invoke-direct {v0, v1, p0}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    new-instance v1, Lff;

    .line 13
    .line 14
    iget-object p0, p0, Lfg;->b:Lhg;

    .line 15
    .line 16
    invoke-direct {v1, p0}, Lff;-><init>(Lhg;)V

    .line 17
    .line 18
    .line 19
    new-instance p0, Lgt;

    .line 20
    .line 21
    invoke-direct {p0, v0, v1}, Lgt;-><init>(Lmr1;Lff;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    .line 24
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 25
    .line 26
    .line 27
    new-instance v0, Ljg;

    .line 28
    .line 29
    invoke-direct {v0, p0}, Ljg;-><init>(Lgt;)V

    .line 30
    .line 31
    .line 32
    return-object v0

    .line 33
    :catchall_0
    move-exception p0

    .line 34
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 35
    .line 36
    .line 37
    throw p0
.end method
