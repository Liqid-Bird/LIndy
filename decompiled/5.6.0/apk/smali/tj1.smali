.class public final Ltj1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lkj1;


# static fields
.field public static final l:Lzm;

.field public static final m:Lzm;


# instance fields
.field public final a:Lly0;

.field public final b:Lly0;

.field public final c:Lgk1;

.field public final d:Lly0;

.field public final e:Lnk1;

.field public final f:Lbj;

.field public volatile g:Z

.field public final h:Lcf1;

.field public final i:Lcf1;

.field public final j:Lcf1;

.field public final k:Ljava/util/LinkedHashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lj21;

    .line 2
    .line 3
    const/4 v1, 0x4

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-direct {v0, v1, v2}, Lj21;-><init>(ILy2;)V

    .line 6
    .line 7
    .line 8
    invoke-static {v0}, Lt82;->a(Ljava/lang/Object;)Lzm;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    sput-object v0, Ltj1;->l:Lzm;

    .line 13
    .line 14
    new-instance v0, Lzm;

    .line 15
    .line 16
    invoke-direct {v0}, Lzm;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0, v2}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 20
    .line 21
    .line 22
    sput-object v0, Ltj1;->m:Lzm;

    .line 23
    .line 24
    return-void
.end method

.method public constructor <init>(Lly0;Lly0;Lgk1;Lly0;Lnk1;Lbj;)V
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
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Ltj1;->a:Lly0;

    .line 20
    .line 21
    iput-object p2, p0, Ltj1;->b:Lly0;

    .line 22
    .line 23
    iput-object p3, p0, Ltj1;->c:Lgk1;

    .line 24
    .line 25
    iput-object p4, p0, Ltj1;->d:Lly0;

    .line 26
    .line 27
    iput-object p5, p0, Ltj1;->e:Lnk1;

    .line 28
    .line 29
    iput-object p6, p0, Ltj1;->f:Lbj;

    .line 30
    .line 31
    const-string p1, "CXCP"

    .line 32
    .line 33
    invoke-static {p1}, Lnf2;->e(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result p2

    .line 37
    if-eqz p2, :cond_0

    .line 38
    .line 39
    new-instance p2, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    const-string p3, "Configured "

    .line 42
    .line 43
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    :cond_0
    new-instance p1, Llj1;

    .line 57
    .line 58
    const/4 p2, 0x0

    .line 59
    invoke-direct {p1, p0, p2}, Llj1;-><init>(Ltj1;I)V

    .line 60
    .line 61
    .line 62
    new-instance p2, Lcf1;

    .line 63
    .line 64
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 65
    .line 66
    .line 67
    iput-object p2, p0, Ltj1;->h:Lcf1;

    .line 68
    .line 69
    new-instance p1, Llj1;

    .line 70
    .line 71
    const/4 p2, 0x1

    .line 72
    invoke-direct {p1, p0, p2}, Llj1;-><init>(Ltj1;I)V

    .line 73
    .line 74
    .line 75
    new-instance p2, Lcf1;

    .line 76
    .line 77
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 78
    .line 79
    .line 80
    iput-object p2, p0, Ltj1;->i:Lcf1;

    .line 81
    .line 82
    new-instance p1, Llj1;

    .line 83
    .line 84
    const/4 p2, 0x2

    .line 85
    invoke-direct {p1, p0, p2}, Llj1;-><init>(Ltj1;I)V

    .line 86
    .line 87
    .line 88
    new-instance p2, Lcf1;

    .line 89
    .line 90
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 91
    .line 92
    .line 93
    iput-object p2, p0, Ltj1;->j:Lcf1;

    .line 94
    .line 95
    new-instance p1, Ljava/util/LinkedHashMap;

    .line 96
    .line 97
    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 98
    .line 99
    .line 100
    iput-object p1, p0, Ltj1;->k:Ljava/util/LinkedHashMap;

    .line 101
    .line 102
    return-void
.end method

.method public static m(Ljava/util/LinkedHashMap;)Lmj1;
    .locals 5

    .line 1
    new-instance v0, Lmj1;

    .line 2
    .line 3
    new-instance v1, Ln11;

    .line 4
    .line 5
    const/4 v2, 0x1

    .line 6
    invoke-direct {v1, v2}, Ln11;-><init>(I)V

    .line 7
    .line 8
    .line 9
    const/4 v2, 0x7

    .line 10
    const/4 v3, 0x0

    .line 11
    invoke-direct {v0, v3, v3, v1, v2}, Lmj1;-><init>(Lv21;Ljava/util/LinkedHashMap;Ln11;I)V

    .line 12
    .line 13
    .line 14
    invoke-static {}, Ljj1;->a()Luz;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, Lp;

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    new-instance v2, Lm;

    .line 24
    .line 25
    invoke-direct {v2, v1}, Lm;-><init>(Lp;)V

    .line 26
    .line 27
    .line 28
    :cond_0
    :goto_0
    invoke-virtual {v2}, Lm;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v1

    .line 32
    if-eqz v1, :cond_1

    .line 33
    .line 34
    invoke-virtual {v2}, Lm;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    check-cast v1, Ljj1;

    .line 39
    .line 40
    invoke-virtual {p0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v1

    .line 44
    check-cast v1, Lmj1;

    .line 45
    .line 46
    if-eqz v1, :cond_0

    .line 47
    .line 48
    iget-object v3, v1, Lmj1;->a:Lv21;

    .line 49
    .line 50
    iget-object v3, v3, Lv21;->W:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast v3, Lzr0;

    .line 53
    .line 54
    iget-object v4, v0, Lmj1;->a:Lv21;

    .line 55
    .line 56
    invoke-virtual {v4, v3}, Lv21;->z(Lio;)V

    .line 57
    .line 58
    .line 59
    iget-object v3, v0, Lmj1;->b:Ljava/util/Map;

    .line 60
    .line 61
    iget-object v4, v1, Lmj1;->b:Ljava/util/Map;

    .line 62
    .line 63
    invoke-interface {v3, v4}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 64
    .line 65
    .line 66
    iget-object v3, v0, Lmj1;->c:Ljava/util/Set;

    .line 67
    .line 68
    iget-object v4, v1, Lmj1;->c:Ljava/util/Set;

    .line 69
    .line 70
    invoke-interface {v3, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 71
    .line 72
    .line 73
    iget-object v1, v1, Lmj1;->d:Ln11;

    .line 74
    .line 75
    if-eqz v1, :cond_0

    .line 76
    .line 77
    iput-object v1, v0, Lmj1;->d:Ln11;

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_1
    return-object v0
.end method


# virtual methods
.method public final a(Ljava/util/LinkedHashSet;Z)Lov;
    .locals 2

    .line 1
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Lsj1;

    .line 7
    .line 8
    invoke-direct {v0, p1, p2, p0, v1}, Lsj1;-><init>(Ljava/util/LinkedHashSet;ZLtj1;Lkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ltj1;->n(Ll90;)Lzm;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    :cond_0
    if-nez v1, :cond_1

    .line 16
    .line 17
    sget-object p0, Ltj1;->m:Lzm;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_1
    return-object v1
.end method

.method public final b(Ljava/util/Map;Ljj1;Lho;)Lov;
    .locals 9

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    sget-object p0, Ltj1;->m:Lzm;

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    iget-object v0, p0, Ltj1;->e:Lnk1;

    .line 15
    .line 16
    iget-object v0, v0, Lnk1;->c:Ljava/lang/ThreadLocal;

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 23
    .line 24
    invoke-static {v0, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    const/4 v1, 0x0

    .line 29
    if-eqz v0, :cond_1

    .line 30
    .line 31
    iget-object v0, p0, Ltj1;->e:Lnk1;

    .line 32
    .line 33
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 34
    .line 35
    sget-object v2, Lxp;->UNDISPATCHED:Lxp;

    .line 36
    .line 37
    new-instance v3, Lvv;

    .line 38
    .line 39
    const/4 v8, 0x0

    .line 40
    move-object v4, p0

    .line 41
    move-object v6, p1

    .line 42
    move-object v5, p2

    .line 43
    move-object v7, p3

    .line 44
    invoke-direct/range {v3 .. v8}, Lvv;-><init>(Ltj1;Ljj1;Ljava/util/Map;Lho;Lkotlin/coroutines/Continuation;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x1

    .line 48
    invoke-static {v0, v1, v2, v3, p0}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0

    .line 53
    :cond_1
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-virtual {p0}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    const-string p1, "Thread check failed: This method must be called from the UseCaseThreads sequential scope. Current thread: "

    .line 62
    .line 63
    invoke-static {p1, p0}, Lox0;->f(Ljava/lang/String;Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    return-object v1
.end method

.method public final c(Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;J)Lov;
    .locals 10

    .line 1
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lpj1;

    .line 6
    .line 7
    const/4 v9, 0x0

    .line 8
    move-object v1, p0

    .line 9
    move-object v2, p1

    .line 10
    move-object v3, p2

    .line 11
    move-object v4, p3

    .line 12
    move-object v5, p4

    .line 13
    move-object v6, p5

    .line 14
    move-wide/from16 v7, p6

    .line 15
    .line 16
    invoke-direct/range {v0 .. v9}, Lpj1;-><init>(Ltj1;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lxn0;Lz1;JLkotlin/coroutines/Continuation;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v0}, Ltj1;->n(Ll90;)Lzm;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v0, 0x0

    .line 25
    :goto_0
    if-nez v0, :cond_1

    .line 26
    .line 27
    sget-object v0, Ltj1;->l:Lzm;

    .line 28
    .line 29
    :cond_1
    return-object v0
.end method

.method public final close()V
    .locals 4

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Ltj1;->g:Z

    .line 3
    .line 4
    const-string v0, "CXCP"

    .line 5
    .line 6
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    const-string v0, "CXCP"

    .line 13
    .line 14
    const-string v1, "UseCaseCameraRequestControl: closed"

    .line 15
    .line 16
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 17
    .line 18
    .line 19
    :cond_0
    iget-object p0, p0, Ltj1;->j:Lcf1;

    .line 20
    .line 21
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    check-cast p0, Lyj1;

    .line 26
    .line 27
    iget-object v0, p0, Lyj1;->c:Ljava/lang/Object;

    .line 28
    .line 29
    monitor-enter v0

    .line 30
    :try_start_0
    iget-boolean v1, p0, Lyj1;->g:Z

    .line 31
    .line 32
    if-eqz v1, :cond_2

    .line 33
    .line 34
    const/4 v1, 0x0

    .line 35
    iput-boolean v1, p0, Lyj1;->g:Z

    .line 36
    .line 37
    iget-object v1, p0, Lyj1;->d:Lzm;

    .line 38
    .line 39
    if-eqz v1, :cond_1

    .line 40
    .line 41
    new-instance v2, Ljava/util/concurrent/CancellationException;

    .line 42
    .line 43
    const-string v3, "UseCaseCameraState closed"

    .line 44
    .line 45
    invoke-direct {v2, v3}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v1, v2}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    goto :goto_2

    .line 54
    :cond_1
    :goto_0
    const/4 v1, 0x0

    .line 55
    iput-object v1, p0, Lyj1;->d:Lzm;

    .line 56
    .line 57
    :cond_2
    :goto_1
    iget-object v1, p0, Lyj1;->f:Ls4;

    .line 58
    .line 59
    invoke-virtual {v1}, Ls4;->isEmpty()Z

    .line 60
    .line 61
    .line 62
    move-result v1

    .line 63
    if-nez v1, :cond_3

    .line 64
    .line 65
    iget-object v1, p0, Lyj1;->f:Ls4;

    .line 66
    .line 67
    invoke-virtual {v1}, Ls4;->removeFirst()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    check-cast v1, Lvj1;

    .line 72
    .line 73
    iget-object v1, v1, Lvj1;->b:Lzm;

    .line 74
    .line 75
    new-instance v2, Ljava/util/concurrent/CancellationException;

    .line 76
    .line 77
    const-string v3, "UseCaseCameraState closed"

    .line 78
    .line 79
    invoke-direct {v2, v3}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v1, v2}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 83
    .line 84
    .line 85
    iget-object v1, p0, Lyj1;->q:Lk5;

    .line 86
    .line 87
    invoke-virtual {v1}, Lk5;->a()I

    .line 88
    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    .line 93
    monitor-exit v0

    .line 94
    return-void

    .line 95
    :goto_2
    monitor-exit v0

    .line 96
    throw p0
.end method

.method public final d()Lov;
    .locals 3

    .line 1
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Llc;

    .line 7
    .line 8
    const/4 v2, 0x2

    .line 9
    invoke-direct {v0, p0, v1, v2}, Llc;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0, v0}, Ltj1;->n(Ll90;)Lzm;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    :cond_0
    if-nez v1, :cond_1

    .line 17
    .line 18
    sget-object p0, Ltj1;->l:Lzm;

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_1
    return-object v1
.end method

.method public final e(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lov;
    .locals 7

    .line 1
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v1, Lqj1;

    .line 6
    .line 7
    const/4 v6, 0x0

    .line 8
    move-object v2, p0

    .line 9
    move-object v3, p1

    .line 10
    move-object v4, p2

    .line 11
    move-object v5, p3

    .line 12
    invoke-direct/range {v1 .. v6}, Lqj1;-><init>(Ltj1;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v2, v1}, Ltj1;->n(Ll90;)Lzm;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/4 p0, 0x0

    .line 21
    :goto_0
    if-nez p0, :cond_1

    .line 22
    .line 23
    sget-object p0, Ltj1;->l:Lzm;

    .line 24
    .line 25
    :cond_1
    return-object p0
.end method

.method public final g(Ljava/util/Map;Ljj1;Lho;)Lov;
    .locals 7

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    new-instance v1, Lou;

    .line 12
    .line 13
    const/4 v6, 0x0

    .line 14
    move-object v2, p0

    .line 15
    move-object v4, p1

    .line 16
    move-object v3, p2

    .line 17
    move-object v5, p3

    .line 18
    invoke-direct/range {v1 .. v6}, Lou;-><init>(Ltj1;Ljj1;Ljava/util/Map;Lho;Lkotlin/coroutines/Continuation;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v2, v1}, Ltj1;->n(Ll90;)Lzm;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 p0, 0x0

    .line 27
    :goto_0
    if-nez p0, :cond_1

    .line 28
    .line 29
    sget-object p0, Ltj1;->m:Lzm;

    .line 30
    .line 31
    :cond_1
    return-object p0
.end method

.method public final h(Lze1;)Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Ltj1;->i:Lcf1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Llk1;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-static {p0, p1}, Llk1;->a(Llk1;Lap;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final i()Lov;
    .locals 3

    .line 1
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Llu;

    .line 7
    .line 8
    const/4 v2, 0x2

    .line 9
    invoke-direct {v0, p0, v1, v2}, Llu;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0, v0}, Ltj1;->n(Ll90;)Lzm;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    :cond_0
    if-nez v1, :cond_1

    .line 17
    .line 18
    sget-object p0, Ltj1;->l:Lzm;

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_1
    return-object v1
.end method

.method public final j(Lzc;Ljava/util/Map;)Lov;
    .locals 7

    .line 1
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 2
    .line 3
    const/4 v5, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v1, Lnj1;

    .line 7
    .line 8
    const/4 v6, 0x1

    .line 9
    move-object v2, p0

    .line 10
    move-object v3, p1

    .line 11
    move-object v4, p2

    .line 12
    invoke-direct/range {v1 .. v6}, Lnj1;-><init>(Ltj1;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v2, v1}, Ltj1;->n(Ll90;)Lzm;

    .line 16
    .line 17
    .line 18
    move-result-object v5

    .line 19
    :cond_0
    if-nez v5, :cond_1

    .line 20
    .line 21
    sget-object p0, Ltj1;->m:Lzm;

    .line 22
    .line 23
    return-object p0

    .line 24
    :cond_1
    return-object v5
.end method

.method public final k(I)Lov;
    .locals 2

    .line 1
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-instance v0, Loj1;

    .line 7
    .line 8
    invoke-direct {v0, p0, p1, v1}, Loj1;-><init>(Ltj1;ILkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ltj1;->n(Ll90;)Lzm;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    :cond_0
    if-nez v1, :cond_1

    .line 16
    .line 17
    sget-object p0, Ltj1;->l:Lzm;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_1
    return-object v1
.end method

.method public final l(Ljava/util/List;Ljj1;)Lov;
    .locals 7

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p0, Ltj1;->g:Z

    .line 5
    .line 6
    const/4 v5, 0x0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v1, Lnj1;

    .line 10
    .line 11
    const/4 v6, 0x0

    .line 12
    move-object v2, p0

    .line 13
    move-object v4, p1

    .line 14
    move-object v3, p2

    .line 15
    invoke-direct/range {v1 .. v6}, Lnj1;-><init>(Ltj1;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v2, v1}, Ltj1;->n(Ll90;)Lzm;

    .line 19
    .line 20
    .line 21
    move-result-object v5

    .line 22
    :cond_0
    if-nez v5, :cond_1

    .line 23
    .line 24
    sget-object p0, Ltj1;->m:Lzm;

    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_1
    return-object v5
.end method

.method public final n(Ll90;)Lzm;
    .locals 5

    .line 1
    iget-object p0, p0, Ltj1;->e:Lnk1;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lnk1;->c:Ljava/lang/ThreadLocal;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 13
    .line 14
    invoke-static {v0, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    sget-object v0, Lxp;->UNDISPATCHED:Lxp;

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    sget-object v0, Lxp;->DEFAULT:Lxp;

    .line 24
    .line 25
    :goto_0
    new-instance v1, Lzm;

    .line 26
    .line 27
    invoke-direct {v1}, Lzm;-><init>()V

    .line 28
    .line 29
    .line 30
    iget-object p0, p0, Lnk1;->e:Lwo;

    .line 31
    .line 32
    new-instance v2, Leb;

    .line 33
    .line 34
    const/16 v3, 0xf

    .line 35
    .line 36
    const/4 v4, 0x0

    .line 37
    invoke-direct {v2, p1, v1, v4, v3}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 38
    .line 39
    .line 40
    const/4 p1, 0x1

    .line 41
    invoke-static {p0, v4, v0, v2, p1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 42
    .line 43
    .line 44
    return-object v1
.end method

.method public final o(Ljj1;Ljava/util/Map;Lho;Lze1;)Ljava/lang/Object;
    .locals 7

    .line 1
    const-string v0, "CXCP"

    .line 2
    .line 3
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    new-instance v1, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v2, "UseCaseCameraRequestControlImpl#setParametersAsync: ["

    .line 12
    .line 13
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string v2, "] values = "

    .line 20
    .line 21
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const-string v2, ", optionPriority = "

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    :cond_0
    iget-object v0, p0, Ltj1;->k:Ljava/util/LinkedHashMap;

    .line 43
    .line 44
    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    const/4 v2, 0x0

    .line 49
    if-nez v1, :cond_1

    .line 50
    .line 51
    new-instance v1, Lmj1;

    .line 52
    .line 53
    const/16 v3, 0xf

    .line 54
    .line 55
    invoke-direct {v1, v2, v2, v2, v3}, Lmj1;-><init>(Lv21;Ljava/util/LinkedHashMap;Ln11;I)V

    .line 56
    .line 57
    .line 58
    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    :cond_1
    check-cast v1, Lmj1;

    .line 62
    .line 63
    new-instance v3, Lv21;

    .line 64
    .line 65
    invoke-direct {v3}, Lv21;-><init>()V

    .line 66
    .line 67
    .line 68
    iget-object v4, v1, Lmj1;->a:Lv21;

    .line 69
    .line 70
    iget-object v4, v4, Lv21;->W:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v4, Lzr0;

    .line 73
    .line 74
    invoke-virtual {v3, v4}, Lv21;->z(Lio;)V

    .line 75
    .line 76
    .line 77
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 81
    .line 82
    .line 83
    move-result-object p2

    .line 84
    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 85
    .line 86
    .line 87
    move-result-object p2

    .line 88
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 89
    .line 90
    .line 91
    move-result v4

    .line 92
    if-eqz v4, :cond_2

    .line 93
    .line 94
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v4

    .line 98
    check-cast v4, Ljava/util/Map$Entry;

    .line 99
    .line 100
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 105
    .line 106
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v4

    .line 110
    invoke-static {v5}, Lvw1;->a(Landroid/hardware/camera2/CaptureRequest$Key;)Lf7;

    .line 111
    .line 112
    .line 113
    move-result-object v5

    .line 114
    iget-object v6, v3, Lv21;->W:Ljava/lang/Object;

    .line 115
    .line 116
    check-cast v6, Lzr0;

    .line 117
    .line 118
    invoke-virtual {v6, v5, p3, v4}, Lzr0;->r(Lf7;Lho;Ljava/lang/Object;)V

    .line 119
    .line 120
    .line 121
    goto :goto_0

    .line 122
    :cond_2
    iget-object p2, v1, Lmj1;->b:Ljava/util/Map;

    .line 123
    .line 124
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 125
    .line 126
    .line 127
    new-instance p3, Ljava/util/LinkedHashMap;

    .line 128
    .line 129
    invoke-direct {p3, p2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 130
    .line 131
    .line 132
    iget-object p2, v1, Lmj1;->c:Ljava/util/Set;

    .line 133
    .line 134
    invoke-static {p2}, Lfm;->D(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 135
    .line 136
    .line 137
    move-result-object p2

    .line 138
    iget-object v1, v1, Lmj1;->d:Ln11;

    .line 139
    .line 140
    new-instance v4, Lmj1;

    .line 141
    .line 142
    invoke-direct {v4, v3, p3, p2, v1}, Lmj1;-><init>(Lv21;Ljava/util/Map;Ljava/util/Set;Ln11;)V

    .line 143
    .line 144
    .line 145
    invoke-interface {v0, p1, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    invoke-static {v0}, Ltj1;->m(Ljava/util/LinkedHashMap;)Lmj1;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    invoke-virtual {p0, p1, v2, p4}, Ltj1;->p(Lmj1;Ljava/util/LinkedHashSet;Lap;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    return-object p0
.end method

.method public final p(Lmj1;Ljava/util/LinkedHashSet;Lap;)Ljava/lang/Object;
    .locals 9

    .line 1
    instance-of v0, p3, Lrj1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lrj1;

    .line 7
    .line 8
    iget v1, v0, Lrj1;->a0:I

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
    iput v1, v0, Lrj1;->a0:I

    .line 18
    .line 19
    :goto_0
    move-object v7, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lrj1;

    .line 22
    .line 23
    invoke-direct {v0, p0, p3}, Lrj1;-><init>(Ltj1;Lap;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object p3, v7, Lrj1;->Y:Ljava/lang/Object;

    .line 28
    .line 29
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iget v1, v7, Lrj1;->a0:I

    .line 34
    .line 35
    const/4 v2, 0x0

    .line 36
    const/4 v3, 0x1

    .line 37
    if-eqz v1, :cond_2

    .line 38
    .line 39
    if-ne v1, v3, :cond_1

    .line 40
    .line 41
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto/16 :goto_4

    .line 45
    .line 46
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 47
    .line 48
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return-object v2

    .line 52
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    iget-boolean p3, p0, Ltj1;->g:Z

    .line 56
    .line 57
    if-nez p3, :cond_7

    .line 58
    .line 59
    iget-object p3, p0, Ltj1;->f:Lbj;

    .line 60
    .line 61
    sget-object v1, Ljc;->a:Lf7;

    .line 62
    .line 63
    iget-object p3, p3, Lbj;->V:Lhu0;

    .line 64
    .line 65
    sget-object v1, Ljc;->a:Lf7;

    .line 66
    .line 67
    invoke-virtual {p3, v1, v2}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p3

    .line 71
    if-nez p3, :cond_6

    .line 72
    .line 73
    iget-object p3, p0, Ltj1;->h:Lcf1;

    .line 74
    .line 75
    invoke-virtual {p3}, Lcf1;->getValue()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p3

    .line 79
    check-cast p3, Lqj;

    .line 80
    .line 81
    iget-object v1, p1, Lmj1;->d:Ln11;

    .line 82
    .line 83
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 84
    .line 85
    .line 86
    iget v1, v1, Ln11;->a:I

    .line 87
    .line 88
    const/4 v2, -0x1

    .line 89
    if-eq v1, v2, :cond_3

    .line 90
    .line 91
    iget-object v1, p1, Lmj1;->d:Ln11;

    .line 92
    .line 93
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    .line 95
    .line 96
    iget v1, v1, Ln11;->a:I

    .line 97
    .line 98
    goto :goto_2

    .line 99
    :cond_3
    move v1, v3

    .line 100
    :goto_2
    invoke-interface {p3, v1}, Lqj;->a(I)V

    .line 101
    .line 102
    .line 103
    iget-object p0, p0, Ltj1;->j:Lcf1;

    .line 104
    .line 105
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    move-object v1, p0

    .line 110
    check-cast v1, Lyj1;

    .line 111
    .line 112
    iget-object p0, p1, Lmj1;->a:Lv21;

    .line 113
    .line 114
    invoke-virtual {p0}, Lv21;->l()Lzc;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    invoke-static {p0}, Lvw1;->b(Lio;)Ljava/util/LinkedHashMap;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    sget-object p0, Lhf1;->a:Lzp0;

    .line 123
    .line 124
    invoke-static {}, Lcs0;->a()Lcs0;

    .line 125
    .line 126
    .line 127
    move-result-object p3

    .line 128
    iget-object v4, p1, Lmj1;->b:Ljava/util/Map;

    .line 129
    .line 130
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 131
    .line 132
    .line 133
    move-result-object v4

    .line 134
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 135
    .line 136
    .line 137
    move-result-object v4

    .line 138
    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 139
    .line 140
    .line 141
    move-result v5

    .line 142
    if-eqz v5, :cond_4

    .line 143
    .line 144
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v5

    .line 148
    check-cast v5, Ljava/util/Map$Entry;

    .line 149
    .line 150
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 151
    .line 152
    .line 153
    move-result-object v6

    .line 154
    check-cast v6, Ljava/lang/String;

    .line 155
    .line 156
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v5

    .line 160
    iget-object v8, p3, Lgf1;->a:Landroid/util/ArrayMap;

    .line 161
    .line 162
    invoke-virtual {v8, v6, v5}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    goto :goto_3

    .line 166
    :cond_4
    invoke-static {p0, p3}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 171
    .line 172
    .line 173
    iget-object v5, p1, Lmj1;->d:Ln11;

    .line 174
    .line 175
    iget-object v6, p1, Lmj1;->c:Ljava/util/Set;

    .line 176
    .line 177
    iput v3, v7, Lrj1;->a0:I

    .line 178
    .line 179
    move-object v3, p0

    .line 180
    move-object v4, p2

    .line 181
    invoke-virtual/range {v1 .. v7}, Lyj1;->c(Ljava/util/LinkedHashMap;Ljava/util/Map;Ljava/util/Set;Ln11;Ljava/util/Set;Lap;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object p3

    .line 185
    if-ne p3, v0, :cond_5

    .line 186
    .line 187
    return-object v0

    .line 188
    :cond_5
    :goto_4
    move-object v2, p3

    .line 189
    check-cast v2, Lov;

    .line 190
    .line 191
    goto :goto_5

    .line 192
    :cond_6
    invoke-static {}, Lox0;->a()V

    .line 193
    .line 194
    .line 195
    return-object v2

    .line 196
    :cond_7
    :goto_5
    if-nez v2, :cond_8

    .line 197
    .line 198
    sget-object p0, Ltj1;->m:Lzm;

    .line 199
    .line 200
    return-object p0

    .line 201
    :cond_8
    return-object v2
.end method
