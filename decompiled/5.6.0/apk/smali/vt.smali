.class public final Lvt;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public Z:Ljava/util/Iterator;

.field public a0:Ljava/lang/Object;

.field public b0:I

.field public synthetic c0:Ljava/lang/Object;

.field public final synthetic d0:Ljava/util/List;

.field public final synthetic e0:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lvt;->d0:Ljava/util/List;

    .line 2
    .line 3
    iput-object p2, p0, Lvt;->e0:Ljava/util/ArrayList;

    .line 4
    .line 5
    const/4 p1, 0x2

    .line 6
    invoke-direct {p0, p1, p3}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance v0, Lvt;

    .line 2
    .line 3
    iget-object v1, p0, Lvt;->d0:Ljava/util/List;

    .line 4
    .line 5
    iget-object p0, p0, Lvt;->e0:Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v0, v1, p0, p2}, Lvt;-><init>(Ljava/util/List;Ljava/util/ArrayList;Lkotlin/coroutines/Continuation;)V

    .line 8
    .line 9
    .line 10
    iput-object p1, v0, Lvt;->c0:Ljava/lang/Object;

    .line 11
    .line 12
    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lvt;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lvt;

    .line 8
    .line 9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lvt;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    iget v0, p0, Lvt;->b0:I

    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-eqz v0, :cond_3

    .line 9
    .line 10
    const/4 v3, 0x2

    .line 11
    if-eq v0, v1, :cond_1

    .line 12
    .line 13
    if-ne v0, v3, :cond_0

    .line 14
    .line 15
    iget-object v0, p0, Lvt;->Z:Ljava/util/Iterator;

    .line 16
    .line 17
    iget-object v3, p0, Lvt;->c0:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v3, Ljava/util/List;

    .line 20
    .line 21
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 26
    .line 27
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-object v2

    .line 31
    :cond_1
    iget-object v0, p0, Lvt;->a0:Ljava/lang/Object;

    .line 32
    .line 33
    iget-object v4, p0, Lvt;->Z:Ljava/util/Iterator;

    .line 34
    .line 35
    iget-object v5, p0, Lvt;->c0:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v5, Ljava/util/List;

    .line 38
    .line 39
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    check-cast p1, Ljava/lang/Boolean;

    .line 43
    .line 44
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 45
    .line 46
    .line 47
    move-result p1

    .line 48
    if-nez p1, :cond_2

    .line 49
    .line 50
    move-object p1, v0

    .line 51
    move-object v0, v4

    .line 52
    move-object v3, v5

    .line 53
    goto :goto_0

    .line 54
    :cond_2
    new-instance p1, Lut;

    .line 55
    .line 56
    invoke-direct {p1, v1, v2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 57
    .line 58
    .line 59
    invoke-interface {v5, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 60
    .line 61
    .line 62
    iput-object v5, p0, Lvt;->c0:Ljava/lang/Object;

    .line 63
    .line 64
    iput-object v4, p0, Lvt;->Z:Ljava/util/Iterator;

    .line 65
    .line 66
    iput-object v2, p0, Lvt;->a0:Ljava/lang/Object;

    .line 67
    .line 68
    iput v3, p0, Lvt;->b0:I

    .line 69
    .line 70
    throw v2

    .line 71
    :cond_3
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    iget-object p1, p0, Lvt;->c0:Ljava/lang/Object;

    .line 75
    .line 76
    iget-object v0, p0, Lvt;->d0:Ljava/util/List;

    .line 77
    .line 78
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 79
    .line 80
    .line 81
    move-result-object v0

    .line 82
    iget-object v3, p0, Lvt;->e0:Ljava/util/ArrayList;

    .line 83
    .line 84
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    if-nez v4, :cond_4

    .line 89
    .line 90
    return-object p1

    .line 91
    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v4

    .line 95
    if-eqz v4, :cond_5

    .line 96
    .line 97
    invoke-static {}, Lox0;->a()V

    .line 98
    .line 99
    .line 100
    return-object v2

    .line 101
    :cond_5
    iput-object v3, p0, Lvt;->c0:Ljava/lang/Object;

    .line 102
    .line 103
    iput-object v0, p0, Lvt;->Z:Ljava/util/Iterator;

    .line 104
    .line 105
    iput-object p1, p0, Lvt;->a0:Ljava/lang/Object;

    .line 106
    .line 107
    iput v1, p0, Lvt;->b0:I

    .line 108
    .line 109
    throw v2
.end method
