.class public final Ltk;
.super Lok;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final Z:Laa0;


# direct methods
.method public constructor <init>(Laa0;Lq30;Lkp;ILy9;)V
    .locals 0

    .line 1
    invoke-direct {p0, p4, p5, p3, p2}, Lok;-><init>(ILy9;Lkp;Lq30;)V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ltk;->Z:Laa0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b(Lkp;ILy9;)Lmk;
    .locals 6

    .line 1
    new-instance v0, Ltk;

    .line 2
    .line 3
    iget-object v1, p0, Ltk;->Z:Laa0;

    .line 4
    .line 5
    iget-object v2, p0, Lok;->Y:Lq30;

    .line 6
    .line 7
    move-object v3, p1

    .line 8
    move v4, p2

    .line 9
    move-object v5, p3

    .line 10
    invoke-direct/range {v0 .. v5}, Ltk;-><init>(Laa0;Lq30;Lkp;ILy9;)V

    .line 11
    .line 12
    .line 13
    return-object v0
.end method

.method public final d(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    .line 1
    new-instance v0, Lqk;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p0, p1, v1}, Lqk;-><init>(Ltk;Lr30;Lkotlin/coroutines/Continuation;)V

    .line 5
    .line 6
    .line 7
    invoke-static {v0, p2}, Lu92;->c(Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    if-ne p0, p1, :cond_0

    .line 16
    .line 17
    return-object p0

    .line 18
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 19
    .line 20
    return-object p0
.end method
