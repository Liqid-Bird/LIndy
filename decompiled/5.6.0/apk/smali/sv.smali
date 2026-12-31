.class public final Lsv;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public final synthetic b0:Lxv;

.field public final synthetic c0:Ljava/util/Map;

.field public final synthetic d0:Ljj1;

.field public final synthetic e0:Lho;


# direct methods
.method public synthetic constructor <init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/Map;Ljj1;Lho;I)V
    .locals 0

    .line 1
    iput p6, p0, Lsv;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Lsv;->b0:Lxv;

    .line 4
    .line 5
    iput-object p3, p0, Lsv;->c0:Ljava/util/Map;

    .line 6
    .line 7
    iput-object p4, p0, Lsv;->d0:Ljj1;

    .line 8
    .line 9
    iput-object p5, p0, Lsv;->e0:Lho;

    .line 10
    .line 11
    const/4 p1, 0x2

    .line 12
    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    .line 1
    iget p1, p0, Lsv;->Z:I

    .line 2
    .line 3
    packed-switch p1, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance v0, Lsv;

    .line 7
    .line 8
    iget-object v5, p0, Lsv;->e0:Lho;

    .line 9
    .line 10
    const/4 v6, 0x1

    .line 11
    iget-object v1, p0, Lsv;->b0:Lxv;

    .line 12
    .line 13
    iget-object v3, p0, Lsv;->c0:Ljava/util/Map;

    .line 14
    .line 15
    iget-object v4, p0, Lsv;->d0:Ljj1;

    .line 16
    .line 17
    move-object v2, p2

    .line 18
    invoke-direct/range {v0 .. v6}, Lsv;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/Map;Ljj1;Lho;I)V

    .line 19
    .line 20
    .line 21
    return-object v0

    .line 22
    :pswitch_0
    move-object v2, p2

    .line 23
    new-instance v1, Lsv;

    .line 24
    .line 25
    iget-object v6, p0, Lsv;->e0:Lho;

    .line 26
    .line 27
    const/4 v7, 0x0

    .line 28
    move-object v3, v2

    .line 29
    iget-object v2, p0, Lsv;->b0:Lxv;

    .line 30
    .line 31
    iget-object v4, p0, Lsv;->c0:Ljava/util/Map;

    .line 32
    .line 33
    iget-object v5, p0, Lsv;->d0:Ljj1;

    .line 34
    .line 35
    invoke-direct/range {v1 .. v7}, Lsv;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/Map;Ljj1;Lho;I)V

    .line 36
    .line 37
    .line 38
    return-object v1

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lsv;->Z:I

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
    invoke-virtual {p0, p1, p2}, Lsv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lsv;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lsv;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lsv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lsv;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lsv;->k(Ljava/lang/Object;)Ljava/lang/Object;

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
    .locals 9

    .line 1
    iget v0, p0, Lsv;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lsv;->e0:Lho;

    .line 4
    .line 5
    iget-object v2, p0, Lsv;->d0:Ljj1;

    .line 6
    .line 7
    iget-object v3, p0, Lsv;->c0:Ljava/util/Map;

    .line 8
    .line 9
    iget-object v4, p0, Lsv;->b0:Lxv;

    .line 10
    .line 11
    const/4 v5, 0x0

    .line 12
    const-string v6, "call to \'resume\' before \'invoke\' with coroutine"

    .line 13
    .line 14
    const/4 v7, 0x1

    .line 15
    packed-switch v0, :pswitch_data_0

    .line 16
    .line 17
    .line 18
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iget v8, p0, Lsv;->a0:I

    .line 23
    .line 24
    if-eqz v8, :cond_1

    .line 25
    .line 26
    if-ne v8, v7, :cond_0

    .line 27
    .line 28
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    invoke-static {v6}, Lb5;->g(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    move-object p1, v5

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v4}, Lxv;->m()Ltj1;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-virtual {p1, v3, v2, v1}, Ltj1;->b(Ljava/util/Map;Ljj1;Lho;)Lov;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    iput v7, p0, Lsv;->a0:I

    .line 49
    .line 50
    invoke-interface {p1, p0}, Lov;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    if-ne p1, v0, :cond_2

    .line 55
    .line 56
    move-object p1, v0

    .line 57
    :cond_2
    :goto_0
    return-object p1

    .line 58
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    iget v8, p0, Lsv;->a0:I

    .line 63
    .line 64
    if-eqz v8, :cond_4

    .line 65
    .line 66
    if-ne v8, v7, :cond_3

    .line 67
    .line 68
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_3
    invoke-static {v6}, Lb5;->g(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    move-object p1, v5

    .line 76
    goto :goto_1

    .line 77
    :cond_4
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v4}, Lxv;->m()Ltj1;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-virtual {p1, v3, v2, v1}, Ltj1;->g(Ljava/util/Map;Ljj1;Lho;)Lov;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    iput v7, p0, Lsv;->a0:I

    .line 89
    .line 90
    check-cast p1, Lzm;

    .line 91
    .line 92
    invoke-virtual {p1, p0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    if-ne p1, v0, :cond_5

    .line 97
    .line 98
    move-object p1, v0

    .line 99
    :cond_5
    :goto_1
    return-object p1

    .line 100
    nop

    .line 101
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
