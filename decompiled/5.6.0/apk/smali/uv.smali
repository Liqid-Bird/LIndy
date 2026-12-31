.class public final Luv;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public Z:I

.field public final synthetic a0:Lxv;

.field public final synthetic b0:Ljava/util/List;

.field public final synthetic c0:Ljava/util/List;

.field public final synthetic d0:Ljava/util/List;

.field public final synthetic e0:Lxn0;

.field public final synthetic f0:Lz1;

.field public final synthetic g0:J


# direct methods
.method public constructor <init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;J)V
    .locals 0

    .line 1
    iput-object p1, p0, Luv;->a0:Lxv;

    .line 2
    .line 3
    iput-object p3, p0, Luv;->b0:Ljava/util/List;

    .line 4
    .line 5
    iput-object p4, p0, Luv;->c0:Ljava/util/List;

    .line 6
    .line 7
    iput-object p5, p0, Luv;->d0:Ljava/util/List;

    .line 8
    .line 9
    iput-object p6, p0, Luv;->e0:Lxn0;

    .line 10
    .line 11
    iput-object p7, p0, Luv;->f0:Lz1;

    .line 12
    .line 13
    iput-wide p8, p0, Luv;->g0:J

    .line 14
    .line 15
    const/4 p1, 0x2

    .line 16
    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10

    .line 1
    new-instance v0, Luv;

    .line 2
    .line 3
    iget-object v7, p0, Luv;->f0:Lz1;

    .line 4
    .line 5
    iget-wide v8, p0, Luv;->g0:J

    .line 6
    .line 7
    iget-object v1, p0, Luv;->a0:Lxv;

    .line 8
    .line 9
    iget-object v3, p0, Luv;->b0:Ljava/util/List;

    .line 10
    .line 11
    iget-object v4, p0, Luv;->c0:Ljava/util/List;

    .line 12
    .line 13
    iget-object v5, p0, Luv;->d0:Ljava/util/List;

    .line 14
    .line 15
    iget-object v6, p0, Luv;->e0:Lxn0;

    .line 16
    .line 17
    move-object v2, p2

    .line 18
    invoke-direct/range {v0 .. v9}, Luv;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;J)V

    .line 19
    .line 20
    .line 21
    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lup;

    .line 2
    .line 3
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Luv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Luv;

    .line 10
    .line 11
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Luv;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 11

    .line 1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget v1, p0, Luv;->Z:I

    .line 6
    .line 7
    const/4 v2, 0x1

    .line 8
    if-eqz v1, :cond_1

    .line 9
    .line 10
    if-ne v1, v2, :cond_0

    .line 11
    .line 12
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    return-object p1

    .line 16
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 17
    .line 18
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0

    .line 23
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    iget-object p1, p0, Luv;->a0:Lxv;

    .line 27
    .line 28
    invoke-virtual {p1}, Lxv;->m()Ltj1;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    iget-object v8, p0, Luv;->f0:Lz1;

    .line 33
    .line 34
    iget-wide v9, p0, Luv;->g0:J

    .line 35
    .line 36
    iget-object v4, p0, Luv;->b0:Ljava/util/List;

    .line 37
    .line 38
    iget-object v5, p0, Luv;->c0:Ljava/util/List;

    .line 39
    .line 40
    iget-object v6, p0, Luv;->d0:Ljava/util/List;

    .line 41
    .line 42
    iget-object v7, p0, Luv;->e0:Lxn0;

    .line 43
    .line 44
    invoke-virtual/range {v3 .. v10}, Ltj1;->c(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;J)Lov;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    iput v2, p0, Luv;->Z:I

    .line 49
    .line 50
    check-cast p1, Lzm;

    .line 51
    .line 52
    invoke-virtual {p1, p0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    if-ne p0, v0, :cond_2

    .line 57
    .line 58
    return-object v0

    .line 59
    :cond_2
    return-object p0
.end method
