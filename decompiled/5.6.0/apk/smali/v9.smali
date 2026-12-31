.class public final Lv9;
.super Lj;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final Z:Ljava/lang/Thread;

.field public final a0:Li00;


# direct methods
.method public constructor <init>(Lkp;Ljava/lang/Thread;Li00;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-direct {p0, p1, v0}, Lj;-><init>(Lkp;Z)V

    .line 3
    .line 4
    .line 5
    iput-object p2, p0, Lv9;->Z:Ljava/lang/Thread;

    .line 6
    .line 7
    iput-object p3, p0, Lv9;->a0:Li00;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final q(Ljava/lang/Object;)V
    .locals 0

    .line 1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object p0, p0, Lv9;->Z:Ljava/lang/Thread;

    .line 6
    .line 7
    invoke-static {p1, p0}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result p1

    .line 11
    if-nez p1, :cond_0

    .line 12
    .line 13
    invoke-static {p0}, Ljava/util/concurrent/locks/LockSupport;->unpark(Ljava/lang/Thread;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method
