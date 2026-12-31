.class public final Lkk1;
.super Lap;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public synthetic Y:Ljava/lang/Object;

.field public final synthetic Z:Llk1;

.field public a0:I


# direct methods
.method public constructor <init>(Llk1;Lap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lkk1;->Z:Llk1;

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
    .locals 3

    .line 1
    iput-object p1, p0, Lkk1;->Y:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lkk1;->a0:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lkk1;->a0:I

    .line 9
    .line 10
    const/4 p1, 0x0

    .line 11
    const-wide/16 v0, 0x0

    .line 12
    .line 13
    iget-object v2, p0, Lkk1;->Z:Llk1;

    .line 14
    .line 15
    invoke-virtual {v2, p1, v0, v1, p0}, Llk1;->b(Ljava/util/List;JLap;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method
