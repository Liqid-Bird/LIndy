.class public final Lze;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lao;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lao;

    .line 5
    .line 6
    const/16 v1, 0xc

    .line 7
    .line 8
    invoke-direct {v0, v1}, Lao;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lze;->a:Lao;

    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final a(Landroid/content/Context;Lc7;Leh;JLbj;Ldk0;)Lye;
    .locals 8

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-wide/16 v0, -0x1

    .line 5
    .line 6
    cmp-long v0, p4, v0

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    const/4 p4, 0x0

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    new-instance v0, Lzx;

    .line 13
    .line 14
    invoke-direct {v0, p4, p5}, Lzx;-><init>(J)V

    .line 15
    .line 16
    .line 17
    move-object p4, v0

    .line 18
    :goto_0
    new-instance p5, Lxe;

    .line 19
    .line 20
    invoke-direct {p5, p0, p1, p2, p4}, Lxe;-><init>(Lze;Landroid/content/Context;Lc7;Lzx;)V

    .line 21
    .line 22
    .line 23
    new-instance v1, Lcf1;

    .line 24
    .line 25
    invoke-direct {v1, p5}, Lcf1;-><init>(Lj90;)V

    .line 26
    .line 27
    .line 28
    new-instance v0, Lye;

    .line 29
    .line 30
    if-nez p6, :cond_1

    .line 31
    .line 32
    new-instance p4, Ld50;

    .line 33
    .line 34
    const/4 p5, 0x3

    .line 35
    invoke-direct {p4, p5}, Ld50;-><init>(I)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p4}, Ld50;->k()Lbj;

    .line 39
    .line 40
    .line 41
    move-result-object p6

    .line 42
    :cond_1
    move-object v7, p6

    .line 43
    iget-object v4, p0, Lze;->a:Lao;

    .line 44
    .line 45
    move-object v2, p1

    .line 46
    move-object v3, p2

    .line 47
    move-object v5, p3

    .line 48
    move-object v6, p7

    .line 49
    invoke-direct/range {v0 .. v7}, Lye;-><init>(Lcf1;Landroid/content/Context;Lc7;Lao;Leh;Ldk0;Lbj;)V

    .line 50
    .line 51
    .line 52
    return-object v0
.end method
