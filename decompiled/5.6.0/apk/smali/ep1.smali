.class public final Lep1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Le9;


# instance fields
.field public final V:Lr3;

.field public final W:Lx3;

.field public X:Lle0;

.field public Y:Ljava/util/Set;

.field public Z:Z

.field public final synthetic a0:Llc0;


# direct methods
.method public constructor <init>(Llc0;Lr3;Lx3;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lep1;->a0:Llc0;

    .line 5
    .line 6
    const/4 p1, 0x0

    .line 7
    iput-object p1, p0, Lep1;->X:Lle0;

    .line 8
    .line 9
    iput-object p1, p0, Lep1;->Y:Ljava/util/Set;

    .line 10
    .line 11
    const/4 p1, 0x0

    .line 12
    iput-boolean p1, p0, Lep1;->Z:Z

    .line 13
    .line 14
    iput-object p2, p0, Lep1;->V:Lr3;

    .line 15
    .line 16
    iput-object p3, p0, Lep1;->W:Lx3;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a(Lmo;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lep1;->a0:Llc0;

    .line 2
    .line 3
    iget-object v0, v0, Llc0;->j:Ljava/util/concurrent/ConcurrentHashMap;

    .line 4
    .line 5
    iget-object p0, p0, Lep1;->W:Lx3;

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Lcp1;

    .line 12
    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Lcp1;->p(Lmo;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    return-void
.end method

.method public final r(Lmo;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lep1;->a0:Llc0;

    .line 2
    .line 3
    iget-object v0, v0, Llc0;->m:Ljq1;

    .line 4
    .line 5
    new-instance v1, Lna0;

    .line 6
    .line 7
    const/16 v2, 0xb

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    invoke-direct {v1, p0, p1, v2, v3}, Lna0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 14
    .line 15
    .line 16
    return-void
.end method
