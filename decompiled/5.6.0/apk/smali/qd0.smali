.class public final Lqd0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lfs0;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lfs0;

    .line 5
    .line 6
    invoke-direct {v0}, Lfs0;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lqd0;->a:Lfs0;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final a(Lap;)Ljava/lang/Object;
    .locals 4

    .line 1
    instance-of v0, p1, Lpd0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lpd0;

    .line 7
    .line 8
    iget v1, v0, Lpd0;->b0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lpd0;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lpd0;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Lpd0;-><init>(Lqd0;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, Lpd0;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lpd0;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    iget-object p0, v0, Lpd0;->Y:Lfs0;

    .line 39
    .line 40
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    const/4 p0, 0x0

    .line 50
    return-object p0

    .line 51
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lqd0;->a:Lfs0;

    .line 55
    .line 56
    iput-object p0, v0, Lpd0;->Y:Lfs0;

    .line 57
    .line 58
    iput v3, v0, Lpd0;->b0:I

    .line 59
    .line 60
    invoke-virtual {p0, v0}, Lfs0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    if-ne p1, v1, :cond_3

    .line 65
    .line 66
    return-object v1

    .line 67
    :cond_3
    :goto_1
    new-instance p1, Lgs0;

    .line 68
    .line 69
    invoke-direct {p1, p0}, Lgs0;-><init>(Lds0;)V

    .line 70
    .line 71
    .line 72
    return-object p1
.end method
