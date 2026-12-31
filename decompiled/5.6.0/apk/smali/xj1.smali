.class public final Lxj1;
.super Lap;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public Y:Lm01;

.field public synthetic Z:Ljava/lang/Object;

.field public final synthetic a0:Lyj1;

.field public b0:I


# direct methods
.method public constructor <init>(Lyj1;Lap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lxj1;->a0:Lyj1;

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
    .locals 7

    .line 1
    iput-object p1, p0, Lxj1;->Z:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lxj1;->b0:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lxj1;->b0:I

    .line 9
    .line 10
    const/4 v4, 0x0

    .line 11
    const/4 v5, 0x0

    .line 12
    iget-object v0, p0, Lxj1;->a0:Lyj1;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v2, 0x0

    .line 16
    const/4 v3, 0x0

    .line 17
    move-object v6, p0

    .line 18
    invoke-virtual/range {v0 .. v6}, Lyj1;->c(Ljava/util/LinkedHashMap;Ljava/util/Map;Ljava/util/Set;Ln11;Ljava/util/Set;Lap;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method
