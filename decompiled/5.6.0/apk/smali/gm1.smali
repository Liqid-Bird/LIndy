.class public final Lgm1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lxd;


# instance fields
.field public final V:Lxd;

.field public final W:Lgf1;

.field public final X:J


# direct methods
.method public constructor <init>(Lxd;Lgf1;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgm1;->V:Lxd;

    .line 5
    .line 6
    iput-object p2, p0, Lgm1;->W:Lgf1;

    .line 7
    .line 8
    iput-wide p3, p0, Lgm1;->X:J

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a()Lgf1;
    .locals 0

    .line 1
    iget-object p0, p0, Lgm1;->W:Lgf1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final b()Lwd;
    .locals 0

    .line 1
    iget-object p0, p0, Lgm1;->V:Lxd;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Lxd;->b()Lwd;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    sget-object p0, Lwd;->UNKNOWN:Lwd;

    .line 11
    .line 12
    return-object p0
.end method

.method public final c()J
    .locals 4

    .line 1
    iget-object v0, p0, Lgm1;->V:Lxd;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-interface {v0}, Lxd;->c()J

    .line 6
    .line 7
    .line 8
    move-result-wide v0

    .line 9
    return-wide v0

    .line 10
    :cond_0
    const-wide/16 v0, -0x1

    .line 11
    .line 12
    iget-wide v2, p0, Lgm1;->X:J

    .line 13
    .line 14
    cmp-long p0, v2, v0

    .line 15
    .line 16
    if-eqz p0, :cond_1

    .line 17
    .line 18
    return-wide v2

    .line 19
    :cond_1
    const-string p0, "No timestamp is available."

    .line 20
    .line 21
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    const-wide/16 v0, 0x0

    .line 25
    .line 26
    return-wide v0
.end method

.method public final f()Ltd;
    .locals 0

    .line 1
    iget-object p0, p0, Lgm1;->V:Lxd;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Lxd;->f()Ltd;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    sget-object p0, Ltd;->UNKNOWN:Ltd;

    .line 11
    .line 12
    return-object p0
.end method

.method public final g()Lvd;
    .locals 0

    .line 1
    iget-object p0, p0, Lgm1;->V:Lxd;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Lxd;->g()Lvd;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    sget-object p0, Lvd;->UNKNOWN:Lvd;

    .line 11
    .line 12
    return-object p0
.end method

.method public final h()Lud;
    .locals 0

    .line 1
    iget-object p0, p0, Lgm1;->V:Lxd;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    invoke-interface {p0}, Lxd;->h()Lud;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    sget-object p0, Lud;->UNKNOWN:Lud;

    .line 11
    .line 12
    return-object p0
.end method
