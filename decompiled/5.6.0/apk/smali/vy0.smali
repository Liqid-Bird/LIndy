.class public final Lvy0;
.super Lap;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public Y:Ljava/lang/String;

.field public Z:Ljava/util/List;

.field public a0:Lup;

.field public synthetic b0:Ljava/lang/Object;

.field public final synthetic c0:Lbz0;

.field public d0:I


# direct methods
.method public constructor <init>(Lbz0;Lap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lvy0;->c0:Lbz0;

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
    .locals 6

    .line 1
    iput-object p1, p0, Lvy0;->b0:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lvy0;->d0:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lvy0;->d0:I

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    const/4 v4, 0x0

    .line 12
    iget-object v0, p0, Lvy0;->c0:Lbz0;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v2, 0x0

    .line 16
    move-object v5, p0

    .line 17
    invoke-virtual/range {v0 .. v5}, Lbz0;->d(Ljava/lang/String;Ljava/util/List;Lub;Lup;Lap;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method
