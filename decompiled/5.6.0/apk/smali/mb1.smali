.class public final Lmb1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Laa0;


# instance fields
.field public Z:I

.field public synthetic a0:Lr30;

.field public synthetic b0:I

.field public final synthetic c0:Lnb1;


# direct methods
.method public constructor <init>(Lnb1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lmb1;->c0:Lnb1;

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
    check-cast p2, Ljava/lang/Number;

    .line 4
    .line 5
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result p2

    .line 9
    check-cast p3, Lkotlin/coroutines/Continuation;

    .line 10
    .line 11
    new-instance v0, Lmb1;

    .line 12
    .line 13
    iget-object p0, p0, Lmb1;->c0:Lnb1;

    .line 14
    .line 15
    invoke-direct {v0, p0, p3}, Lmb1;-><init>(Lnb1;Lkotlin/coroutines/Continuation;)V

    .line 16
    .line 17
    .line 18
    iput-object p1, v0, Lmb1;->a0:Lr30;

    .line 19
    .line 20
    iput p2, v0, Lmb1;->b0:I

    .line 21
    .line 22
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 23
    .line 24
    invoke-virtual {v0, p0}, Lmb1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 1
    iget-object v0, p0, Lmb1;->a0:Lr30;

    .line 2
    .line 3
    iget v1, p0, Lmb1;->b0:I

    .line 4
    .line 5
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    iget v3, p0, Lmb1;->Z:I

    .line 10
    .line 11
    const/4 v4, 0x0

    .line 12
    const/4 v5, 0x5

    .line 13
    const/4 v6, 0x4

    .line 14
    const/4 v7, 0x3

    .line 15
    const/4 v8, 0x2

    .line 16
    const/4 v9, 0x1

    .line 17
    if-eqz v3, :cond_5

    .line 18
    .line 19
    if-eq v3, v9, :cond_4

    .line 20
    .line 21
    if-eq v3, v8, :cond_3

    .line 22
    .line 23
    if-eq v3, v7, :cond_2

    .line 24
    .line 25
    if-eq v3, v6, :cond_1

    .line 26
    .line 27
    if-ne v3, v5, :cond_0

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 31
    .line 32
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    const/4 p0, 0x0

    .line 36
    return-object p0

    .line 37
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    goto :goto_3

    .line 41
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_2

    .line 45
    :cond_3
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 46
    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_4
    :goto_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    goto :goto_5

    .line 53
    :cond_5
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    if-lez v1, :cond_6

    .line 57
    .line 58
    sget-object p1, Le91;->START:Le91;

    .line 59
    .line 60
    iput-object v4, p0, Lmb1;->a0:Lr30;

    .line 61
    .line 62
    iput v1, p0, Lmb1;->b0:I

    .line 63
    .line 64
    iput v9, p0, Lmb1;->Z:I

    .line 65
    .line 66
    invoke-interface {v0, p1, p0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    if-ne p0, v2, :cond_a

    .line 71
    .line 72
    goto :goto_4

    .line 73
    :cond_6
    iput-object v0, p0, Lmb1;->a0:Lr30;

    .line 74
    .line 75
    iput v1, p0, Lmb1;->b0:I

    .line 76
    .line 77
    iput v8, p0, Lmb1;->Z:I

    .line 78
    .line 79
    const-wide/16 v8, 0x0

    .line 80
    .line 81
    invoke-static {v8, v9, p0}, Loa2;->a(JLze1;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    if-ne p1, v2, :cond_7

    .line 86
    .line 87
    goto :goto_4

    .line 88
    :cond_7
    :goto_1
    sget-object p1, Le91;->STOP:Le91;

    .line 89
    .line 90
    iput-object v0, p0, Lmb1;->a0:Lr30;

    .line 91
    .line 92
    iput v1, p0, Lmb1;->b0:I

    .line 93
    .line 94
    iput v7, p0, Lmb1;->Z:I

    .line 95
    .line 96
    invoke-interface {v0, p1, p0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    if-ne p1, v2, :cond_8

    .line 101
    .line 102
    goto :goto_4

    .line 103
    :cond_8
    :goto_2
    iput-object v0, p0, Lmb1;->a0:Lr30;

    .line 104
    .line 105
    iput v1, p0, Lmb1;->b0:I

    .line 106
    .line 107
    iput v6, p0, Lmb1;->Z:I

    .line 108
    .line 109
    const-wide v6, 0x7fffffffffffffffL

    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    invoke-static {v6, v7, p0}, Loa2;->a(JLze1;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    if-ne p1, v2, :cond_9

    .line 119
    .line 120
    goto :goto_4

    .line 121
    :cond_9
    :goto_3
    sget-object p1, Le91;->STOP_AND_RESET_REPLAY_CACHE:Le91;

    .line 122
    .line 123
    iput-object v4, p0, Lmb1;->a0:Lr30;

    .line 124
    .line 125
    iput v1, p0, Lmb1;->b0:I

    .line 126
    .line 127
    iput v5, p0, Lmb1;->Z:I

    .line 128
    .line 129
    invoke-interface {v0, p1, p0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p0

    .line 133
    if-ne p0, v2, :cond_a

    .line 134
    .line 135
    :goto_4
    return-object v2

    .line 136
    :cond_a
    :goto_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 137
    .line 138
    return-object p0
.end method
