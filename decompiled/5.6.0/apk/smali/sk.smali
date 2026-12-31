.class public final Lsk;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lr30;


# instance fields
.field public final synthetic V:Lm01;

.field public final synthetic W:Lup;

.field public final synthetic X:Ltk;

.field public final synthetic Y:Lr30;


# direct methods
.method public constructor <init>(Lm01;Lup;Ltk;Lr30;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lsk;->V:Lm01;

    .line 5
    .line 6
    iput-object p2, p0, Lsk;->W:Lup;

    .line 7
    .line 8
    iput-object p3, p0, Lsk;->X:Ltk;

    .line 9
    .line 10
    iput-object p4, p0, Lsk;->Y:Lr30;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7

    .line 1
    instance-of v0, p2, Lrk;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lrk;

    .line 7
    .line 8
    iget v1, v0, Lrk;->b0:I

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
    iput v1, v0, Lrk;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lrk;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lrk;-><init>(Lsk;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lrk;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lrk;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    iget-object v4, p0, Lsk;->V:Lm01;

    .line 35
    .line 36
    const/4 v5, 0x1

    .line 37
    if-eqz v2, :cond_2

    .line 38
    .line 39
    if-ne v2, v5, :cond_1

    .line 40
    .line 41
    iget-object p1, v0, Lrk;->Y:Ljava/lang/Object;

    .line 42
    .line 43
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-object v3

    .line 53
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    iget-object p2, v4, Lm01;->V:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast p2, Lsi0;

    .line 59
    .line 60
    if-eqz p2, :cond_3

    .line 61
    .line 62
    new-instance v2, Lzk;

    .line 63
    .line 64
    const-string v6, "Child of the scoped flow was cancelled"

    .line 65
    .line 66
    invoke-direct {v2, v6}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-interface {p2, v2}, Lsi0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 70
    .line 71
    .line 72
    iput-object p1, v0, Lrk;->Y:Ljava/lang/Object;

    .line 73
    .line 74
    iput v5, v0, Lrk;->b0:I

    .line 75
    .line 76
    invoke-interface {p2, v0}, Lsi0;->w(Lap;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    if-ne p2, v1, :cond_3

    .line 81
    .line 82
    return-object v1

    .line 83
    :cond_3
    :goto_1
    sget-object p2, Lxp;->UNDISPATCHED:Lxp;

    .line 84
    .line 85
    new-instance v0, Lqk;

    .line 86
    .line 87
    iget-object v1, p0, Lsk;->X:Ltk;

    .line 88
    .line 89
    iget-object v2, p0, Lsk;->Y:Lr30;

    .line 90
    .line 91
    invoke-direct {v0, v1, v2, p1, v3}, Lqk;-><init>(Ltk;Lr30;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    .line 92
    .line 93
    .line 94
    iget-object p0, p0, Lsk;->W:Lup;

    .line 95
    .line 96
    invoke-static {p0, v3, p2, v0, v5}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    iput-object p0, v4, Lm01;->V:Ljava/lang/Object;

    .line 101
    .line 102
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 103
    .line 104
    return-object p0
.end method
