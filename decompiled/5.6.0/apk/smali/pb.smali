.class public final Lpb;
.super Lap;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public Y:Lzm;

.field public synthetic Z:Ljava/lang/Object;

.field public final synthetic a0:Lrb;

.field public b0:I


# direct methods
.method public constructor <init>(Lrb;Lap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lpb;->a0:Lrb;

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
    .locals 2

    .line 1
    iput-object p1, p0, Lpb;->Z:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lpb;->b0:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lpb;->b0:I

    .line 9
    .line 10
    iget-object p1, p0, Lpb;->a0:Lrb;

    .line 11
    .line 12
    const-wide/16 v0, 0x0

    .line 13
    .line 14
    invoke-virtual {p1, v0, v1, p0}, Lrb;->a(JLap;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0
.end method
