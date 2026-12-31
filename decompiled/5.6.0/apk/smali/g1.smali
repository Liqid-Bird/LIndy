.class public final Lg1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lo2;

.field public final b:Ljava/util/Set;

.field public c:Lkm1;

.field public final d:Lbs0;


# direct methods
.method public constructor <init>(Lo2;Ljava/util/Set;Lup;Lh;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lg1;->a:Lo2;

    .line 11
    .line 12
    iput-object p2, p0, Lg1;->b:Ljava/util/Set;

    .line 13
    .line 14
    new-instance p1, Lbs0;

    .line 15
    .line 16
    new-instance p2, Ld1;

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    invoke-direct {p2, v0, p4, p0}, Ld1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    invoke-direct {p1, p3, p2}, Lbs0;-><init>(Lup;Ld1;)V

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Lg1;->d:Lbs0;

    .line 26
    .line 27
    new-instance p1, Lf1;

    .line 28
    .line 29
    const/4 p2, 0x0

    .line 30
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 31
    .line 32
    .line 33
    const/4 p0, 0x3

    .line 34
    invoke-static {p3, p2, p2, p1, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 35
    .line 36
    .line 37
    return-void
.end method


# virtual methods
.method public final a()Lgs0;
    .locals 4

    .line 1
    iget-object p0, p0, Lg1;->d:Lbs0;

    .line 2
    .line 3
    iget-object v0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v0

    .line 6
    :try_start_0
    iget-boolean v1, p0, Lbs0;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    monitor-exit v0

    .line 12
    return-object v2

    .line 13
    :cond_0
    :try_start_1
    iget v1, p0, Lbs0;->a:I

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    add-int/2addr v1, v3

    .line 17
    iput v1, p0, Lbs0;->a:I

    .line 18
    .line 19
    if-ne v1, v3, :cond_2

    .line 20
    .line 21
    iget-object v1, p0, Lbs0;->f:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast v1, Lib1;

    .line 24
    .line 25
    if-eqz v1, :cond_1

    .line 26
    .line 27
    invoke-virtual {v1, v2}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :catchall_0
    move-exception p0

    .line 32
    goto :goto_1

    .line 33
    :cond_1
    :goto_0
    iput-object v2, p0, Lbs0;->f:Ljava/lang/Object;

    .line 34
    .line 35
    :cond_2
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 36
    .line 37
    monitor-exit v0

    .line 38
    new-instance v0, Lgs0;

    .line 39
    .line 40
    invoke-direct {v0, p0}, Lgs0;-><init>(Lbs0;)V

    .line 41
    .line 42
    .line 43
    return-object v0

    .line 44
    :goto_1
    monitor-exit v0

    .line 45
    throw p0
.end method

.method public final b(Lap;)Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object p0, p0, Lg1;->a:Lo2;

    .line 2
    .line 3
    iget-object p0, p0, Lo2;->u:Ltb1;

    .line 4
    .line 5
    new-instance v0, Le1;

    .line 6
    .line 7
    const/4 v1, 0x2

    .line 8
    const/4 v2, 0x1

    .line 9
    const/4 v3, 0x0

    .line 10
    invoke-direct {v0, v1, v3, v2}, Le1;-><init>(ILkotlin/coroutines/Continuation;I)V

    .line 11
    .line 12
    .line 13
    invoke-static {p0, v0, p1}, Lcd2;->a(Lq30;Lz90;Lap;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    if-ne p0, p1, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 25
    .line 26
    :goto_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    if-ne p0, p1, :cond_1

    .line 31
    .line 32
    return-object p0

    .line 33
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 34
    .line 35
    return-object p0
.end method

.method public final c()V
    .locals 1

    .line 1
    iget-object v0, p0, Lg1;->d:Lbs0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lbs0;->b()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lg1;->a:Lo2;

    .line 7
    .line 8
    invoke-virtual {p0}, Lo2;->a()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final d(Lkm1;Lgs0;)Lkotlin/Unit;
    .locals 5

    .line 1
    iget-object v0, p0, Lg1;->c:Lkm1;

    .line 2
    .line 3
    iput-object p1, p0, Lg1;->c:Lkm1;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Lkm1;->a(Lte;)V

    .line 9
    .line 10
    .line 11
    :cond_0
    iget-object p0, p0, Lg1;->a:Lo2;

    .line 12
    .line 13
    iget-object p0, p0, Lo2;->u:Ltb1;

    .line 14
    .line 15
    iget-object v0, p1, Lkm1;->e:Ljava/lang/Object;

    .line 16
    .line 17
    monitor-enter v0

    .line 18
    :try_start_0
    iget-boolean v2, p1, Lkm1;->f:Z

    .line 19
    .line 20
    if-eqz v2, :cond_1

    .line 21
    .line 22
    invoke-virtual {p2}, Lgs0;->b()Z

    .line 23
    .line 24
    .line 25
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    .line 27
    monitor-exit v0

    .line 28
    :goto_0
    move-object p1, p0

    .line 29
    goto :goto_1

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    goto :goto_2

    .line 32
    :cond_1
    :try_start_1
    iget-object v2, p1, Lkm1;->c:Lup;

    .line 33
    .line 34
    new-instance v3, Leb;

    .line 35
    .line 36
    const/16 v4, 0x10

    .line 37
    .line 38
    invoke-direct {v3, p0, p1, v1, v4}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 39
    .line 40
    .line 41
    const/4 p0, 0x3

    .line 42
    invoke-static {v2, v1, v1, v3, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    iput-object p0, p1, Lkm1;->k:Lib1;

    .line 47
    .line 48
    iput-object p2, p1, Lkm1;->l:Lgs0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 49
    .line 50
    monitor-exit v0

    .line 51
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :goto_1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    if-ne p0, p2, :cond_2

    .line 59
    .line 60
    return-object p0

    .line 61
    :cond_2
    return-object p1

    .line 62
    :goto_2
    monitor-exit v0

    .line 63
    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "ActiveCamera(cameraId="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lg1;->a:Lo2;

    .line 9
    .line 10
    iget-object v1, v1, Lo2;->a:Ljava/lang/String;

    .line 11
    .line 12
    invoke-static {v1}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    const-string v1, ")@"

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    const/16 v1, 0x10

    .line 29
    .line 30
    invoke-static {v1}, Lg82;->a(I)V

    .line 31
    .line 32
    .line 33
    invoke-static {p0, v1}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0
.end method
