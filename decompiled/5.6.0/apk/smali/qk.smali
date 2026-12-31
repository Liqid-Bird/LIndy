.class public final Lqk;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public synthetic b0:Ljava/lang/Object;

.field public final synthetic c0:Ltk;

.field public final synthetic d0:Lr30;


# direct methods
.method public constructor <init>(Ltk;Lr30;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lqk;->Z:I

    .line 3
    .line 4
    iput-object p1, p0, Lqk;->c0:Ltk;

    .line 5
    .line 6
    iput-object p2, p0, Lqk;->d0:Lr30;

    .line 7
    .line 8
    iput-object p3, p0, Lqk;->b0:Ljava/lang/Object;

    .line 9
    .line 10
    const/4 p1, 0x2

    .line 11
    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public constructor <init>(Ltk;Lr30;Lkotlin/coroutines/Continuation;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lqk;->Z:I

    .line 15
    iput-object p1, p0, Lqk;->c0:Ltk;

    iput-object p2, p0, Lqk;->d0:Lr30;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    iget v0, p0, Lqk;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lqk;->d0:Lr30;

    .line 4
    .line 5
    iget-object v2, p0, Lqk;->c0:Ltk;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    new-instance p0, Lqk;

    .line 11
    .line 12
    invoke-direct {p0, v2, v1, p2}, Lqk;-><init>(Ltk;Lr30;Lkotlin/coroutines/Continuation;)V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Lqk;->b0:Ljava/lang/Object;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_0
    new-instance p1, Lqk;

    .line 19
    .line 20
    iget-object p0, p0, Lqk;->b0:Ljava/lang/Object;

    .line 21
    .line 22
    invoke-direct {p1, v2, v1, p0, p2}, Lqk;-><init>(Ltk;Lr30;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    return-object p1

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lqk;->Z:I

    .line 2
    .line 3
    check-cast p1, Lup;

    .line 4
    .line 5
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Lqk;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lqk;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lqk;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lqk;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lqk;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lqk;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    nop

    .line 37
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget v0, p0, Lqk;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lqk;->d0:Lr30;

    .line 4
    .line 5
    iget-object v2, p0, Lqk;->c0:Ltk;

    .line 6
    .line 7
    const-string v3, "call to \'resume\' before \'invoke\' with coroutine"

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    const/4 v5, 0x0

    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lqk;->b0:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Lup;

    .line 17
    .line 18
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    iget v7, p0, Lqk;->a0:I

    .line 23
    .line 24
    if-eqz v7, :cond_1

    .line 25
    .line 26
    if-ne v7, v4, :cond_0

    .line 27
    .line 28
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    new-instance p1, Lm01;

    .line 40
    .line 41
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 42
    .line 43
    .line 44
    iget-object v3, v2, Lok;->Y:Lq30;

    .line 45
    .line 46
    new-instance v7, Lsk;

    .line 47
    .line 48
    invoke-direct {v7, p1, v0, v2, v1}, Lsk;-><init>(Lm01;Lup;Ltk;Lr30;)V

    .line 49
    .line 50
    .line 51
    iput-object v5, p0, Lqk;->b0:Ljava/lang/Object;

    .line 52
    .line 53
    iput v4, p0, Lqk;->a0:I

    .line 54
    .line 55
    invoke-interface {v3, v7, p0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    if-ne p0, v6, :cond_2

    .line 60
    .line 61
    move-object v5, v6

    .line 62
    goto :goto_1

    .line 63
    :cond_2
    :goto_0
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 64
    .line 65
    :goto_1
    return-object v5

    .line 66
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    iget v6, p0, Lqk;->a0:I

    .line 71
    .line 72
    if-eqz v6, :cond_4

    .line 73
    .line 74
    if-ne v6, v4, :cond_3

    .line 75
    .line 76
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_3
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    goto :goto_3

    .line 84
    :cond_4
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 85
    .line 86
    .line 87
    iget-object p1, v2, Ltk;->Z:Laa0;

    .line 88
    .line 89
    iget-object v2, p0, Lqk;->b0:Ljava/lang/Object;

    .line 90
    .line 91
    iput v4, p0, Lqk;->a0:I

    .line 92
    .line 93
    invoke-interface {p1, v1, v2, p0}, Laa0;->b(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    if-ne p0, v0, :cond_5

    .line 98
    .line 99
    move-object v5, v0

    .line 100
    goto :goto_3

    .line 101
    :cond_5
    :goto_2
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 102
    .line 103
    :goto_3
    return-object v5

    .line 104
    nop

    .line 105
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
