.class public final Lbp;
.super Lap;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public Y:Lxn0;

.field public Z:Lxn0;

.field public a0:Lz1;

.field public b0:Ljava/lang/Long;

.field public c0:Lm01;

.field public d0:Lk21;

.field public e0:I

.field public synthetic f0:Ljava/lang/Object;

.field public final synthetic g0:Lcp;

.field public h0:I


# direct methods
.method public constructor <init>(Lcp;Lap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lbp;->g0:Lcp;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Lap;-><init>(Lkotlin/coroutines/Continuation;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 1
    iput-object p1, p0, Lbp;->f0:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lbp;->h0:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lbp;->h0:I

    .line 9
    .line 10
    const/4 v10, 0x0

    .line 11
    const/4 v11, 0x0

    .line 12
    iget-object v0, p0, Lbp;->g0:Lcp;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v2, 0x0

    .line 16
    const/4 v3, 0x0

    .line 17
    const/4 v4, 0x0

    .line 18
    const/4 v5, 0x0

    .line 19
    const/4 v6, 0x0

    .line 20
    const/4 v7, 0x0

    .line 21
    const/4 v8, 0x0

    .line 22
    const/4 v9, 0x0

    .line 23
    move-object v12, p0

    .line 24
    invoke-virtual/range {v0 .. v12}, Lcp;->a(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lxn0;Lxn0;Lz1;Ll90;ILjava/lang/Long;Ljava/lang/Long;Lap;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method
