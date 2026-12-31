.class public final Ljq0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lbk1;
.implements Lsf0;


# instance fields
.field public final V:Lzr0;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    sget-object v1, Lbk1;->F:Lf7;

    .line 9
    .line 10
    sget-object v2, Loi;->a:Loi;

    .line 11
    .line 12
    invoke-virtual {v0, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    sget-object v1, Ljf1;->A:Lf7;

    .line 16
    .line 17
    const-string v2, "MeteringRepeating"

    .line 18
    .line 19
    invoke-virtual {v0, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    sget-object v1, Lbk1;->O:Lf7;

    .line 23
    .line 24
    sget-object v2, Ldk1;->METERING_REPEATING:Ldk1;

    .line 25
    .line 26
    invoke-virtual {v0, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    iput-object v0, p0, Ljq0;->V:Lzr0;

    .line 30
    .line 31
    return-void
.end method


# virtual methods
.method public final k()Ldk1;
    .locals 0

    .line 1
    sget-object p0, Ldk1;->METERING_REPEATING:Ldk1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final p()Lio;
    .locals 0

    .line 1
    iget-object p0, p0, Ljq0;->V:Lzr0;

    .line 2
    .line 3
    return-object p0
.end method

.method public final s()I
    .locals 0

    .line 1
    const/16 p0, 0x22

    .line 2
    .line 3
    return p0
.end method
