.class public final Lxv;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lkj1;


# instance fields
.field public final a:Lly0;

.field public final b:Lnk1;

.field public volatile c:Ltj1;

.field public final d:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Lly0;Lnk1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lxv;->a:Lly0;

    .line 11
    .line 12
    iput-object p2, p0, Lxv;->b:Lnk1;

    .line 13
    .line 14
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 15
    .line 16
    const/4 p2, 0x0

    .line 17
    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 18
    .line 19
    .line 20
    iput-object p1, p0, Lxv;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 21
    .line 22
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/LinkedHashSet;Z)Lov;
    .locals 3

    .line 1
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2}, Ltj1;->a(Ljava/util/LinkedHashSet;Z)Lov;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 11
    .line 12
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 13
    .line 14
    new-instance v1, Lwv;

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    invoke-direct {v1, p0, v2, p2, p1}, Lwv;-><init>(Lxv;Lkotlin/coroutines/Continuation;ZLjava/util/LinkedHashSet;)V

    .line 18
    .line 19
    .line 20
    const/4 p0, 0x3

    .line 21
    invoke-static {v0, v2, v2, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public final b(Ljava/util/Map;Ljj1;Lho;)Lov;
    .locals 8

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0, p1, p2, p3}, Ltj1;->b(Ljava/util/Map;Ljj1;Lho;)Lov;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 17
    .line 18
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 19
    .line 20
    new-instance v1, Lsv;

    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    const/4 v7, 0x1

    .line 24
    move-object v2, p0

    .line 25
    move-object v4, p1

    .line 26
    move-object v5, p2

    .line 27
    move-object v6, p3

    .line 28
    invoke-direct/range {v1 .. v7}, Lsv;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/Map;Ljj1;Lho;I)V

    .line 29
    .line 30
    .line 31
    const/4 p0, 0x3

    .line 32
    const/4 p1, 0x0

    .line 33
    invoke-static {v0, p1, p1, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    return-object p0
.end method

.method public final c(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;J)Lov;
    .locals 11

    .line 1
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v1, p1

    .line 6
    move-object v2, p2

    .line 7
    move-object v3, p3

    .line 8
    move-object v4, p4

    .line 9
    move-object/from16 v5, p5

    .line 10
    .line 11
    move-wide/from16 v6, p6

    .line 12
    .line 13
    invoke-virtual/range {v0 .. v7}, Ltj1;->c(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;J)Lov;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 19
    .line 20
    iget-object v10, v0, Lnk1;->e:Lwo;

    .line 21
    .line 22
    new-instance v0, Luv;

    .line 23
    .line 24
    const/4 v2, 0x0

    .line 25
    move-object v1, p0

    .line 26
    move-object v3, p1

    .line 27
    move-object v4, p2

    .line 28
    move-object v5, p3

    .line 29
    move-object v6, p4

    .line 30
    move-object/from16 v7, p5

    .line 31
    .line 32
    move-wide/from16 v8, p6

    .line 33
    .line 34
    invoke-direct/range {v0 .. v9}, Luv;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;J)V

    .line 35
    .line 36
    .line 37
    const/4 p0, 0x3

    .line 38
    const/4 p1, 0x0

    .line 39
    invoke-static {v10, p1, p1, v0, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method

.method public final close()V
    .locals 4

    .line 1
    iget-object v0, p0, Lxv;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 12
    .line 13
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 14
    .line 15
    new-instance v2, Ldk;

    .line 16
    .line 17
    const/4 v3, 0x0

    .line 18
    invoke-direct {v2, v3, p0, v1}, Ldk;-><init>(Lkotlin/coroutines/Continuation;Ljava/lang/Object;I)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x3

    .line 22
    invoke-static {v0, v3, v3, v2, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public final d()Lov;
    .locals 4

    .line 1
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ltj1;->d()Lov;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 11
    .line 12
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 13
    .line 14
    new-instance v1, Lrv;

    .line 15
    .line 16
    const/4 v2, 0x2

    .line 17
    const/4 v3, 0x0

    .line 18
    invoke-direct {v1, p0, v3, v2}, Lrv;-><init>(Lxv;Lkotlin/coroutines/Continuation;I)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x3

    .line 22
    invoke-static {v0, v3, v3, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method public final e(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lov;
    .locals 7

    .line 1
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2, p3}, Ltj1;->e(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lov;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 11
    .line 12
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 13
    .line 14
    new-instance v1, Lvv;

    .line 15
    .line 16
    const/4 v3, 0x0

    .line 17
    move-object v2, p0

    .line 18
    move-object v4, p1

    .line 19
    move-object v5, p2

    .line 20
    move-object v6, p3

    .line 21
    invoke-direct/range {v1 .. v6}, Lvv;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 22
    .line 23
    .line 24
    const/4 p0, 0x3

    .line 25
    const/4 p1, 0x0

    .line 26
    invoke-static {v0, p1, p1, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method

.method public final g(Ljava/util/Map;Ljj1;Lho;)Lov;
    .locals 8

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0, p1, p2, p3}, Ltj1;->g(Ljava/util/Map;Ljj1;Lho;)Lov;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0

    .line 16
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 17
    .line 18
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 19
    .line 20
    new-instance v1, Lsv;

    .line 21
    .line 22
    const/4 v3, 0x0

    .line 23
    const/4 v7, 0x0

    .line 24
    move-object v2, p0

    .line 25
    move-object v4, p1

    .line 26
    move-object v5, p2

    .line 27
    move-object v6, p3

    .line 28
    invoke-direct/range {v1 .. v7}, Lsv;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/Map;Ljj1;Lho;I)V

    .line 29
    .line 30
    .line 31
    const/4 p0, 0x3

    .line 32
    const/4 p1, 0x0

    .line 33
    invoke-static {v0, p1, p1, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    return-object p0
.end method

.method public final h(Lze1;)Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ltj1;->h(Lze1;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 11
    .line 12
    iget-object v0, v0, Lnk1;->d:Lmk1;

    .line 13
    .line 14
    new-instance v1, Lr00;

    .line 15
    .line 16
    invoke-direct {v1, v0}, Lr00;-><init>(Ljava/util/concurrent/Executor;)V

    .line 17
    .line 18
    .line 19
    new-instance v0, Lrv;

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    const/4 v3, 0x0

    .line 23
    invoke-direct {v0, p0, v2, v3}, Lrv;-><init>(Lxv;Lkotlin/coroutines/Continuation;I)V

    .line 24
    .line 25
    .line 26
    invoke-static {v1, v0, p1}, Liw1;->c(Lkp;Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method

.method public final i()Lov;
    .locals 4

    .line 1
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ltj1;->i()Lov;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 11
    .line 12
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 13
    .line 14
    new-instance v1, Lrv;

    .line 15
    .line 16
    const/4 v2, 0x1

    .line 17
    const/4 v3, 0x0

    .line 18
    invoke-direct {v1, p0, v3, v2}, Lrv;-><init>(Lxv;Lkotlin/coroutines/Continuation;I)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x3

    .line 22
    invoke-static {v0, v3, v3, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0
.end method

.method public final j(Lzc;Ljava/util/Map;)Lov;
    .locals 7

    .line 1
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2}, Ltj1;->j(Lzc;Ljava/util/Map;)Lov;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 11
    .line 12
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 13
    .line 14
    new-instance v1, Llb;

    .line 15
    .line 16
    const/16 v6, 0x8

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    move-object v2, p0

    .line 20
    move-object v4, p1

    .line 21
    move-object v5, p2

    .line 22
    invoke-direct/range {v1 .. v6}, Llb;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 23
    .line 24
    .line 25
    const/4 p0, 0x3

    .line 26
    invoke-static {v0, v3, v3, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0
.end method

.method public final k(I)Lov;
    .locals 3

    .line 1
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ltj1;->k(I)Lov;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    return-object p0

    .line 10
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 11
    .line 12
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 13
    .line 14
    new-instance v1, Ltv;

    .line 15
    .line 16
    const/4 v2, 0x0

    .line 17
    invoke-direct {v1, p0, v2, p1}, Ltv;-><init>(Lxv;Lkotlin/coroutines/Continuation;I)V

    .line 18
    .line 19
    .line 20
    const/4 p0, 0x3

    .line 21
    invoke-static {v0, v2, v2, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0
.end method

.method public final l(Ljava/util/List;Ljj1;)Lov;
    .locals 7

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0, p1, p2}, Ltj1;->l(Ljava/util/List;Ljj1;)Lov;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    return-object p0

    .line 13
    :cond_0
    iget-object v0, p0, Lxv;->b:Lnk1;

    .line 14
    .line 15
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 16
    .line 17
    new-instance v1, Llb;

    .line 18
    .line 19
    const/4 v6, 0x7

    .line 20
    const/4 v3, 0x0

    .line 21
    move-object v2, p0

    .line 22
    move-object v4, p1

    .line 23
    move-object v5, p2

    .line 24
    invoke-direct/range {v1 .. v6}, Llb;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 25
    .line 26
    .line 27
    const/4 p0, 0x3

    .line 28
    invoke-static {v0, v3, v3, v1, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method

.method public final m()Ltj1;
    .locals 2

    .line 1
    iget-object v0, p0, Lxv;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_2

    .line 8
    .line 9
    iget-object v0, p0, Lxv;->c:Ltj1;

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    return-object v0

    .line 14
    :cond_0
    iget-object v0, p0, Lxv;->a:Lly0;

    .line 15
    .line 16
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    check-cast v0, Ltj1;

    .line 21
    .line 22
    iget-object v1, p0, Lxv;->d:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    .line 24
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 25
    .line 26
    .line 27
    move-result v1

    .line 28
    if-nez v1, :cond_1

    .line 29
    .line 30
    iput-object v0, p0, Lxv;->c:Ltj1;

    .line 31
    .line 32
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 33
    .line 34
    .line 35
    return-object v0

    .line 36
    :cond_1
    invoke-virtual {v0}, Ltj1;->close()V

    .line 37
    .line 38
    .line 39
    new-instance p0, Ljava/util/concurrent/CancellationException;

    .line 40
    .line 41
    const-string v0, "UseCaseCameraRequestControl closed during initialization"

    .line 42
    .line 43
    invoke-direct {p0, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    throw p0

    .line 47
    :cond_2
    new-instance p0, Ljava/util/concurrent/CancellationException;

    .line 48
    .line 49
    const-string v0, "UseCaseCameraRequestControl is closed"

    .line 50
    .line 51
    invoke-direct {p0, v0}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p0
.end method
