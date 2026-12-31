.class public final Landroidx/camera/camera2/Camera2Config$DefaultProvider;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Laj;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public getCameraXConfig()Lbj;
    .locals 3

    .line 1
    new-instance p0, Lze;

    .line 2
    .line 3
    invoke-direct {p0}, Lze;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ld50;

    .line 7
    .line 8
    const/4 v1, 0x3

    .line 9
    invoke-direct {v0, v1}, Ld50;-><init>(I)V

    .line 10
    .line 11
    .line 12
    iget-object v1, v0, Ld50;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Lzr0;

    .line 15
    .line 16
    sget-object v2, Lbj;->W:Lf7;

    .line 17
    .line 18
    invoke-virtual {v1, v2, p0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    new-instance p0, Loc;

    .line 22
    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    sget-object v2, Lbj;->X:Lf7;

    .line 27
    .line 28
    invoke-virtual {v1, v2, p0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    new-instance p0, Lpc;

    .line 32
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    .line 35
    .line 36
    sget-object v2, Lbj;->Y:Lf7;

    .line 37
    .line 38
    invoke-virtual {v1, v2, p0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    sget-object p0, Lbj;->g0:Lf7;

    .line 42
    .line 43
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 44
    .line 45
    invoke-virtual {v1, p0, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Ld50;->k()Lbj;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0
.end method
