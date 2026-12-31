.class public final Lwv;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public final synthetic b0:Z

.field public final synthetic c0:Ljava/lang/Object;

.field public final synthetic d0:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lc91;ZLkotlin/coroutines/Continuation;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lwv;->Z:I

    .line 15
    iput-object p1, p0, Lwv;->c0:Ljava/lang/Object;

    iput-object p2, p0, Lwv;->d0:Ljava/lang/Object;

    iput-boolean p3, p0, Lwv;->b0:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public constructor <init>(Lxv;Lkotlin/coroutines/Continuation;ZLjava/util/LinkedHashSet;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lwv;->Z:I

    .line 3
    .line 4
    iput-object p1, p0, Lwv;->c0:Ljava/lang/Object;

    .line 5
    .line 6
    iput-boolean p3, p0, Lwv;->b0:Z

    .line 7
    .line 8
    iput-object p4, p0, Lwv;->d0:Ljava/lang/Object;

    .line 9
    .line 10
    const/4 p1, 0x2

    .line 11
    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    iget p1, p0, Lwv;->Z:I

    .line 2
    .line 3
    iget-boolean v0, p0, Lwv;->b0:Z

    .line 4
    .line 5
    iget-object v1, p0, Lwv;->d0:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object p0, p0, Lwv;->c0:Ljava/lang/Object;

    .line 8
    .line 9
    packed-switch p1, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    new-instance p1, Lwv;

    .line 13
    .line 14
    check-cast p0, Ljava/lang/String;

    .line 15
    .line 16
    check-cast v1, Lc91;

    .line 17
    .line 18
    invoke-direct {p1, p0, v1, v0, p2}, Lwv;-><init>(Ljava/lang/String;Lc91;ZLkotlin/coroutines/Continuation;)V

    .line 19
    .line 20
    .line 21
    return-object p1

    .line 22
    :pswitch_0
    new-instance p1, Lwv;

    .line 23
    .line 24
    check-cast p0, Lxv;

    .line 25
    .line 26
    check-cast v1, Ljava/util/LinkedHashSet;

    .line 27
    .line 28
    invoke-direct {p1, p0, p2, v0, v1}, Lwv;-><init>(Lxv;Lkotlin/coroutines/Continuation;ZLjava/util/LinkedHashSet;)V

    .line 29
    .line 30
    .line 31
    return-object p1

    .line 32
    nop

    .line 33
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lwv;->Z:I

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
    invoke-virtual {p0, p1, p2}, Lwv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lwv;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lwv;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lwv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lwv;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lwv;->k(Ljava/lang/Object;)Ljava/lang/Object;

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
    iget v0, p0, Lwv;->Z:I

    .line 2
    .line 3
    iget-boolean v1, p0, Lwv;->b0:Z

    .line 4
    .line 5
    iget-object v2, p0, Lwv;->d0:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v3, p0, Lwv;->c0:Ljava/lang/Object;

    .line 8
    .line 9
    const-string v4, "call to \'resume\' before \'invoke\' with coroutine"

    .line 10
    .line 11
    const/4 v5, 0x0

    .line 12
    const/4 v6, 0x1

    .line 13
    packed-switch v0, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget v7, p0, Lwv;->a0:I

    .line 21
    .line 22
    if-eqz v7, :cond_1

    .line 23
    .line 24
    if-ne v7, v6, :cond_0

    .line 25
    .line 26
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_0
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    move-object p1, v5

    .line 34
    goto :goto_0

    .line 35
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    check-cast v3, Ljava/lang/String;

    .line 39
    .line 40
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    new-instance p1, Ltw0;

    .line 44
    .line 45
    invoke-direct {p1, v3}, Ltw0;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    check-cast v2, Lc91;

    .line 49
    .line 50
    iget-object v2, v2, Lc91;->V:Landroid/content/Context;

    .line 51
    .line 52
    if-eqz v2, :cond_3

    .line 53
    .line 54
    invoke-static {v2}, Ld91;->a(Landroid/content/Context;)Lyc0;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    new-instance v3, Lzk0;

    .line 59
    .line 60
    invoke-direct {v3, p1, v1, v5}, Lzk0;-><init>(Ltw0;ZLkotlin/coroutines/Continuation;)V

    .line 61
    .line 62
    .line 63
    iput v6, p0, Lwv;->a0:I

    .line 64
    .line 65
    new-instance p1, Lrw0;

    .line 66
    .line 67
    invoke-direct {p1, v3, v5, v6}, Lrw0;-><init>(Lz90;Lkotlin/coroutines/Continuation;I)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v2, p1, p0}, Lyc0;->l(Lz90;Lap;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    if-ne p1, v0, :cond_2

    .line 75
    .line 76
    move-object p1, v0

    .line 77
    :cond_2
    :goto_0
    return-object p1

    .line 78
    :cond_3
    const-string p0, "context"

    .line 79
    .line 80
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    throw v5

    .line 84
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    iget v7, p0, Lwv;->a0:I

    .line 89
    .line 90
    if-eqz v7, :cond_5

    .line 91
    .line 92
    if-ne v7, v6, :cond_4

    .line 93
    .line 94
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    goto :goto_1

    .line 98
    :cond_4
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    move-object p1, v5

    .line 102
    goto :goto_1

    .line 103
    :cond_5
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    check-cast v3, Lxv;

    .line 107
    .line 108
    invoke-virtual {v3}, Lxv;->m()Ltj1;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    check-cast v2, Ljava/util/LinkedHashSet;

    .line 113
    .line 114
    invoke-virtual {p1, v2, v1}, Ltj1;->a(Ljava/util/LinkedHashSet;Z)Lov;

    .line 115
    .line 116
    .line 117
    move-result-object p1

    .line 118
    iput v6, p0, Lwv;->a0:I

    .line 119
    .line 120
    check-cast p1, Lzm;

    .line 121
    .line 122
    invoke-virtual {p1, p0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object p1

    .line 126
    if-ne p1, v0, :cond_6

    .line 127
    .line 128
    move-object p1, v0

    .line 129
    :cond_6
    :goto_1
    return-object p1

    .line 130
    nop

    .line 131
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
