.class public final Ld40;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Laa0;


# instance fields
.field public Z:Lr30;

.field public a0:I

.field public synthetic b0:Lr30;

.field public synthetic c0:Ljava/lang/Object;

.field public final synthetic d0:Llb;


# direct methods
.method public constructor <init>(Llb;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Ld40;->d0:Llb;

    .line 2
    .line 3
    const/4 p1, 0x3

    .line 4
    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    check-cast p1, Lr30;

    .line 2
    .line 3
    check-cast p3, Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    new-instance v0, Ld40;

    .line 6
    .line 7
    iget-object p0, p0, Ld40;->d0:Llb;

    .line 8
    .line 9
    invoke-direct {v0, p0, p3}, Ld40;-><init>(Llb;Lkotlin/coroutines/Continuation;)V

    .line 10
    .line 11
    .line 12
    iput-object p1, v0, Ld40;->b0:Lr30;

    .line 13
    .line 14
    iput-object p2, v0, Ld40;->c0:Ljava/lang/Object;

    .line 15
    .line 16
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {v0, p0}, Ld40;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object v0, p0, Ld40;->b0:Lr30;

    .line 2
    .line 3
    iget-object v1, p0, Ld40;->c0:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    iget v3, p0, Ld40;->a0:I

    .line 10
    .line 11
    const/4 v4, 0x2

    .line 12
    const/4 v5, 0x1

    .line 13
    const/4 v6, 0x0

    .line 14
    if-eqz v3, :cond_2

    .line 15
    .line 16
    if-eq v3, v5, :cond_1

    .line 17
    .line 18
    if-ne v3, v4, :cond_0

    .line 19
    .line 20
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    goto :goto_2

    .line 24
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 25
    .line 26
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    return-object v6

    .line 30
    :cond_1
    iget-object v0, p0, Ld40;->Z:Lr30;

    .line 31
    .line 32
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    iput-object v6, p0, Ld40;->b0:Lr30;

    .line 40
    .line 41
    iput-object v6, p0, Ld40;->c0:Ljava/lang/Object;

    .line 42
    .line 43
    iput-object v0, p0, Ld40;->Z:Lr30;

    .line 44
    .line 45
    iput v5, p0, Ld40;->a0:I

    .line 46
    .line 47
    iget-object p1, p0, Ld40;->d0:Llb;

    .line 48
    .line 49
    invoke-virtual {p1, v1, p0}, Llb;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p1

    .line 53
    if-ne p1, v2, :cond_3

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_3
    :goto_0
    iput-object v6, p0, Ld40;->b0:Lr30;

    .line 57
    .line 58
    iput-object v6, p0, Ld40;->c0:Ljava/lang/Object;

    .line 59
    .line 60
    iput-object v6, p0, Ld40;->Z:Lr30;

    .line 61
    .line 62
    iput v4, p0, Ld40;->a0:I

    .line 63
    .line 64
    invoke-interface {v0, p1, p0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    if-ne p0, v2, :cond_4

    .line 69
    .line 70
    :goto_1
    return-object v2

    .line 71
    :cond_4
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 72
    .line 73
    return-object p0
.end method
