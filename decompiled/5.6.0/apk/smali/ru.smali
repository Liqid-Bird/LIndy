.class public final Lru;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lwt;


# instance fields
.field public final V:Le30;

.field public final W:Lup;

.field public final X:Lv21;

.field public final Y:Lfs0;

.field public Z:I

.field public a0:Lib1;

.field public final b0:Lmr1;

.field public final c0:Lx0;

.field public final d0:Lcf1;

.field public final e0:Lcf1;

.field public final f0:Lx0;


# direct methods
.method public constructor <init>(Le30;Ljava/util/List;Ls00;Lup;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lru;->V:Le30;

    .line 5
    .line 6
    iput-object p4, p0, Lru;->W:Lup;

    .line 7
    .line 8
    new-instance p1, Llb;

    .line 9
    .line 10
    const/4 p3, 0x5

    .line 11
    const/4 v0, 0x0

    .line 12
    invoke-direct {p1, p0, v0, p3}, Llb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 13
    .line 14
    .line 15
    new-instance p3, Lv21;

    .line 16
    .line 17
    const/16 v1, 0x1a

    .line 18
    .line 19
    invoke-direct {p3, v1, p1}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    iput-object p3, p0, Lru;->X:Lv21;

    .line 23
    .line 24
    new-instance p1, Lfs0;

    .line 25
    .line 26
    invoke-direct {p1}, Lfs0;-><init>()V

    .line 27
    .line 28
    .line 29
    iput-object p1, p0, Lru;->Y:Lfs0;

    .line 30
    .line 31
    new-instance p1, Lmr1;

    .line 32
    .line 33
    const/4 p3, 0x7

    .line 34
    invoke-direct {p1, p3}, Lmr1;-><init>(I)V

    .line 35
    .line 36
    .line 37
    iput-object p1, p0, Lru;->b0:Lmr1;

    .line 38
    .line 39
    new-instance p1, Lx0;

    .line 40
    .line 41
    invoke-direct {p1, p0, p2}, Lx0;-><init>(Lru;Ljava/util/List;)V

    .line 42
    .line 43
    .line 44
    iput-object p1, p0, Lru;->c0:Lx0;

    .line 45
    .line 46
    new-instance p1, Lxt;

    .line 47
    .line 48
    const/4 p2, 0x0

    .line 49
    invoke-direct {p1, p0, p2}, Lxt;-><init>(Lru;I)V

    .line 50
    .line 51
    .line 52
    new-instance p2, Lcf1;

    .line 53
    .line 54
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 55
    .line 56
    .line 57
    iput-object p2, p0, Lru;->d0:Lcf1;

    .line 58
    .line 59
    new-instance p1, Lxt;

    .line 60
    .line 61
    const/4 p2, 0x1

    .line 62
    invoke-direct {p1, p0, p2}, Lxt;-><init>(Lru;I)V

    .line 63
    .line 64
    .line 65
    new-instance p2, Lcf1;

    .line 66
    .line 67
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 68
    .line 69
    .line 70
    iput-object p2, p0, Lru;->e0:Lcf1;

    .line 71
    .line 72
    new-instance p1, Lx0;

    .line 73
    .line 74
    new-instance p2, Lh;

    .line 75
    .line 76
    const/16 p3, 0x9

    .line 77
    .line 78
    invoke-direct {p2, p3, p0}, Lh;-><init>(ILjava/lang/Object;)V

    .line 79
    .line 80
    .line 81
    new-instance v1, Lpm;

    .line 82
    .line 83
    const/16 v2, 0xc

    .line 84
    .line 85
    invoke-direct {v1, v2}, Lpm;-><init>(I)V

    .line 86
    .line 87
    .line 88
    new-instance v2, Leb;

    .line 89
    .line 90
    invoke-direct {v2, p0, v0, p3}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 91
    .line 92
    .line 93
    invoke-direct {p1, p4, p2, v1, v2}, Lx0;-><init>(Lup;Lh;Lpm;Leb;)V

    .line 94
    .line 95
    .line 96
    iput-object p1, p0, Lru;->f0:Lx0;

    .line 97
    .line 98
    return-void
.end method


# virtual methods
.method public final a(Lap;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p1, Lgu;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lgu;

    .line 7
    .line 8
    iget v1, v0, Lgu;->b0:I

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
    iput v1, v0, Lgu;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lgu;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Lgu;-><init>(Lru;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, Lgu;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lgu;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    const/4 v4, 0x0

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    if-ne v2, v3, :cond_1

    .line 38
    .line 39
    iget-object v0, v0, Lgu;->Y:Lfs0;

    .line 40
    .line 41
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 46
    .line 47
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-object v4

    .line 51
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object p1, p0, Lru;->Y:Lfs0;

    .line 55
    .line 56
    iput-object p1, v0, Lgu;->Y:Lfs0;

    .line 57
    .line 58
    iput v3, v0, Lgu;->b0:I

    .line 59
    .line 60
    invoke-virtual {p1, v0}, Lfs0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    if-ne v0, v1, :cond_3

    .line 65
    .line 66
    return-object v1

    .line 67
    :cond_3
    move-object v0, p1

    .line 68
    :goto_1
    :try_start_0
    iget p1, p0, Lru;->Z:I

    .line 69
    .line 70
    add-int/lit8 p1, p1, -0x1

    .line 71
    .line 72
    iput p1, p0, Lru;->Z:I

    .line 73
    .line 74
    if-nez p1, :cond_5

    .line 75
    .line 76
    iget-object p1, p0, Lru;->a0:Lib1;

    .line 77
    .line 78
    if-eqz p1, :cond_4

    .line 79
    .line 80
    invoke-virtual {p1, v4}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 81
    .line 82
    .line 83
    goto :goto_2

    .line 84
    :catchall_0
    move-exception p0

    .line 85
    goto :goto_3

    .line 86
    :cond_4
    :goto_2
    iput-object v4, p0, Lru;->a0:Lib1;

    .line 87
    .line 88
    :cond_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 89
    .line 90
    invoke-virtual {v0, v4}, Lfs0;->f(Ljava/lang/Object;)V

    .line 91
    .line 92
    .line 93
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 94
    .line 95
    return-object p0

    .line 96
    :goto_3
    invoke-virtual {v0, v4}, Lfs0;->f(Ljava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    throw p0
.end method

.method public final b()Lfa1;
    .locals 0

    .line 1
    iget-object p0, p0, Lru;->e0:Lcf1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lfa1;

    .line 8
    .line 9
    return-object p0
.end method

.method public final c(Lnp0;Lap;)Ljava/lang/Object;
    .locals 8

    .line 1
    instance-of v0, p2, Lhu;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lhu;

    .line 7
    .line 8
    iget v1, v0, Lhu;->b0:I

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
    iput v1, v0, Lhu;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lhu;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lhu;-><init>(Lru;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lhu;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lhu;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x1

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    if-ne v2, v4, :cond_1

    .line 38
    .line 39
    iget-object p0, v0, Lhu;->Y:Lzm;

    .line 40
    .line 41
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :catchall_0
    move-exception p1

    .line 46
    goto :goto_3

    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-object v3

    .line 53
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    iget-object p2, p1, Lnp0;->b:Lzm;

    .line 57
    .line 58
    :try_start_1
    iget-object v2, p1, Lnp0;->d:Lkp;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 59
    .line 60
    :try_start_2
    iget-object v5, v0, Lap;->W:Lkp;

    .line 61
    .line 62
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 63
    .line 64
    .line 65
    :try_start_3
    invoke-interface {v2, v5}, Lkp;->l(Lkp;)Lkp;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    new-instance v5, Leb;

    .line 70
    .line 71
    const/4 v6, 0x7

    .line 72
    invoke-direct {v5, p0, p1, v3, v6}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 73
    .line 74
    .line 75
    iput-object p2, v0, Lhu;->Y:Lzm;

    .line 76
    .line 77
    iput v4, v0, Lhu;->b0:I

    .line 78
    .line 79
    invoke-static {v2, v5, v0}, Liw1;->c(Lkp;Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 83
    if-ne p0, v1, :cond_3

    .line 84
    .line 85
    return-object v1

    .line 86
    :cond_3
    move-object v7, p2

    .line 87
    move-object p2, p0

    .line 88
    move-object p0, v7

    .line 89
    :goto_1
    :try_start_4
    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 93
    goto :goto_4

    .line 94
    :catchall_1
    move-exception p1

    .line 95
    :goto_2
    move-object p0, p2

    .line 96
    goto :goto_3

    .line 97
    :catchall_2
    move-exception p0

    .line 98
    move-object p1, p0

    .line 99
    goto :goto_2

    .line 100
    :goto_3
    new-instance p2, Lkotlin/Result$Failure;

    .line 101
    .line 102
    invoke-direct {p2, p1}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 103
    .line 104
    .line 105
    invoke-static {p2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object p1

    .line 109
    :goto_4
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 110
    .line 111
    .line 112
    move-result-object p2

    .line 113
    if-nez p2, :cond_4

    .line 114
    .line 115
    invoke-virtual {p0, p1}, Lej0;->S(Ljava/lang/Object;)Z

    .line 116
    .line 117
    .line 118
    goto :goto_5

    .line 119
    :cond_4
    invoke-virtual {p0, p2}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 120
    .line 121
    .line 122
    :goto_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 123
    .line 124
    return-object p0
.end method

.method public final d(Lap;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p1, Liu;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Liu;

    .line 7
    .line 8
    iget v1, v0, Liu;->b0:I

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
    iput v1, v0, Liu;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Liu;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Liu;-><init>(Lru;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, Liu;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Liu;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    const/4 v4, 0x0

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    if-ne v2, v3, :cond_1

    .line 38
    .line 39
    iget-object v0, v0, Liu;->Y:Lfs0;

    .line 40
    .line 41
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 46
    .line 47
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-object v4

    .line 51
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object p1, p0, Lru;->Y:Lfs0;

    .line 55
    .line 56
    iput-object p1, v0, Liu;->Y:Lfs0;

    .line 57
    .line 58
    iput v3, v0, Liu;->b0:I

    .line 59
    .line 60
    invoke-virtual {p1, v0}, Lfs0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    if-ne v0, v1, :cond_3

    .line 65
    .line 66
    return-object v1

    .line 67
    :cond_3
    move-object v0, p1

    .line 68
    :goto_1
    :try_start_0
    iget p1, p0, Lru;->Z:I

    .line 69
    .line 70
    add-int/2addr p1, v3

    .line 71
    iput p1, p0, Lru;->Z:I

    .line 72
    .line 73
    if-ne p1, v3, :cond_4

    .line 74
    .line 75
    iget-object p1, p0, Lru;->W:Lup;

    .line 76
    .line 77
    new-instance v1, Lcu;

    .line 78
    .line 79
    invoke-direct {v1, p0, v4, v3}, Lcu;-><init>(Lru;Lkotlin/coroutines/Continuation;I)V

    .line 80
    .line 81
    .line 82
    const/4 v2, 0x3

    .line 83
    invoke-static {p1, v4, v4, v1, v2}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    iput-object p1, p0, Lru;->a0:Lib1;

    .line 88
    .line 89
    goto :goto_2

    .line 90
    :catchall_0
    move-exception p0

    .line 91
    goto :goto_3

    .line 92
    :cond_4
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 93
    .line 94
    invoke-virtual {v0, v4}, Lfs0;->f(Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 98
    .line 99
    return-object p0

    .line 100
    :goto_3
    invoke-virtual {v0, v4}, Lfs0;->f(Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    throw p0
.end method

.method public final e(Lap;)Ljava/lang/Object;
    .locals 6

    .line 1
    instance-of v0, p1, Lju;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Lju;

    .line 7
    .line 8
    iget v1, v0, Lju;->b0:I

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
    iput v1, v0, Lju;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lju;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Lju;-><init>(Lru;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, Lju;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lju;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x2

    .line 34
    const/4 v4, 0x1

    .line 35
    if-eqz v2, :cond_3

    .line 36
    .line 37
    if-eq v2, v4, :cond_2

    .line 38
    .line 39
    if-ne v2, v3, :cond_1

    .line 40
    .line 41
    iget v0, v0, Lju;->Y:I

    .line 42
    .line 43
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    .line 45
    .line 46
    goto :goto_3

    .line 47
    :catchall_0
    move-exception p1

    .line 48
    goto :goto_4

    .line 49
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    const/4 p0, 0x0

    .line 55
    return-object p0

    .line 56
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_3
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {p0}, Lru;->b()Lfa1;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    iput v4, v0, Lju;->b0:I

    .line 68
    .line 69
    invoke-virtual {p1}, Lfa1;->a()Ljava/lang/Integer;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    if-ne p1, v1, :cond_4

    .line 74
    .line 75
    goto :goto_2

    .line 76
    :cond_4
    :goto_1
    check-cast p1, Ljava/lang/Number;

    .line 77
    .line 78
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    :try_start_1
    iget-object v2, p0, Lru;->c0:Lx0;

    .line 83
    .line 84
    iput p1, v0, Lju;->Y:I

    .line 85
    .line 86
    iput v3, v0, Lju;->b0:I

    .line 87
    .line 88
    invoke-virtual {v2, v0}, Lx0;->A(Lap;)Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 92
    if-ne p0, v1, :cond_5

    .line 93
    .line 94
    :goto_2
    return-object v1

    .line 95
    :cond_5
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 96
    .line 97
    return-object p0

    .line 98
    :catchall_1
    move-exception v0

    .line 99
    move-object v5, v0

    .line 100
    move v0, p1

    .line 101
    move-object p1, v5

    .line 102
    :goto_4
    new-instance v1, Lc01;

    .line 103
    .line 104
    invoke-direct {v1, p1, v0}, Lc01;-><init>(Ljava/lang/Throwable;I)V

    .line 105
    .line 106
    .line 107
    iget-object p0, p0, Lru;->b0:Lmr1;

    .line 108
    .line 109
    invoke-virtual {p0, v1}, Lmr1;->G(Lqb1;)V

    .line 110
    .line 111
    .line 112
    throw p1
.end method

.method public final f(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    .line 1
    instance-of v0, p2, Lku;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lku;

    .line 7
    .line 8
    iget v1, v0, Lku;->c0:I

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
    iput v1, v0, Lku;->c0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lku;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lku;-><init>(Lru;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lku;->a0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lku;->c0:I

    .line 32
    .line 33
    iget-object v3, p0, Lru;->b0:Lmr1;

    .line 34
    .line 35
    const/4 v4, 0x3

    .line 36
    const/4 v5, 0x2

    .line 37
    const/4 v6, 0x1

    .line 38
    const/4 v7, 0x0

    .line 39
    if-eqz v2, :cond_4

    .line 40
    .line 41
    if-eq v2, v6, :cond_3

    .line 42
    .line 43
    if-eq v2, v5, :cond_2

    .line 44
    .line 45
    if-ne v2, v4, :cond_1

    .line 46
    .line 47
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    goto/16 :goto_5

    .line 51
    .line 52
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    return-object v7

    .line 58
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    goto :goto_3

    .line 62
    :cond_3
    iget-boolean p1, v0, Lku;->Y:Z

    .line 63
    .line 64
    iget-object v2, v0, Lku;->Z:Lqb1;

    .line 65
    .line 66
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_4
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v3}, Lmr1;->D()Lqb1;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    instance-of p2, v2, Ldi1;

    .line 78
    .line 79
    if-nez p2, :cond_c

    .line 80
    .line 81
    invoke-virtual {p0}, Lru;->b()Lfa1;

    .line 82
    .line 83
    .line 84
    move-result-object p2

    .line 85
    iput-object v2, v0, Lku;->Z:Lqb1;

    .line 86
    .line 87
    iput-boolean p1, v0, Lku;->Y:Z

    .line 88
    .line 89
    iput v6, v0, Lku;->c0:I

    .line 90
    .line 91
    invoke-virtual {p2}, Lfa1;->a()Ljava/lang/Integer;

    .line 92
    .line 93
    .line 94
    move-result-object p2

    .line 95
    if-ne p2, v1, :cond_5

    .line 96
    .line 97
    goto :goto_4

    .line 98
    :cond_5
    :goto_1
    check-cast p2, Ljava/lang/Number;

    .line 99
    .line 100
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    .line 101
    .line 102
    .line 103
    move-result p2

    .line 104
    instance-of v6, v2, Lst;

    .line 105
    .line 106
    if-eqz v6, :cond_6

    .line 107
    .line 108
    move-object v8, v2

    .line 109
    check-cast v8, Lst;

    .line 110
    .line 111
    iget v8, v8, Lqb1;->a:I

    .line 112
    .line 113
    goto :goto_2

    .line 114
    :cond_6
    const/4 v8, -0x1

    .line 115
    :goto_2
    if-eqz v6, :cond_7

    .line 116
    .line 117
    if-ne p2, v8, :cond_7

    .line 118
    .line 119
    return-object v2

    .line 120
    :cond_7
    const/4 p2, 0x0

    .line 121
    if-eqz p1, :cond_9

    .line 122
    .line 123
    invoke-virtual {p0}, Lru;->b()Lfa1;

    .line 124
    .line 125
    .line 126
    move-result-object p1

    .line 127
    new-instance v2, Llu;

    .line 128
    .line 129
    invoke-direct {v2, p0, v7, p2}, Llu;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 130
    .line 131
    .line 132
    iput-object v7, v0, Lku;->Z:Lqb1;

    .line 133
    .line 134
    iput v5, v0, Lku;->c0:I

    .line 135
    .line 136
    invoke-virtual {p1, v2, v0}, Lfa1;->b(Ll90;Lap;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object p2

    .line 140
    if-ne p2, v1, :cond_8

    .line 141
    .line 142
    goto :goto_4

    .line 143
    :cond_8
    :goto_3
    check-cast p2, Lbv0;

    .line 144
    .line 145
    goto :goto_6

    .line 146
    :cond_9
    invoke-virtual {p0}, Lru;->b()Lfa1;

    .line 147
    .line 148
    .line 149
    move-result-object p1

    .line 150
    new-instance v2, Lmu;

    .line 151
    .line 152
    invoke-direct {v2, p0, v8, v7, p2}, Lmu;-><init>(Lru;ILkotlin/coroutines/Continuation;I)V

    .line 153
    .line 154
    .line 155
    iput-object v7, v0, Lku;->Z:Lqb1;

    .line 156
    .line 157
    iput v4, v0, Lku;->c0:I

    .line 158
    .line 159
    invoke-virtual {p1, v2, v0}, Lfa1;->c(Lz90;Lap;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object p2

    .line 163
    if-ne p2, v1, :cond_a

    .line 164
    .line 165
    :goto_4
    return-object v1

    .line 166
    :cond_a
    :goto_5
    check-cast p2, Lbv0;

    .line 167
    .line 168
    :goto_6
    iget-object p0, p2, Lbv0;->V:Ljava/lang/Object;

    .line 169
    .line 170
    check-cast p0, Lqb1;

    .line 171
    .line 172
    iget-object p1, p2, Lbv0;->W:Ljava/lang/Object;

    .line 173
    .line 174
    check-cast p1, Ljava/lang/Boolean;

    .line 175
    .line 176
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 177
    .line 178
    .line 179
    move-result p1

    .line 180
    if-eqz p1, :cond_b

    .line 181
    .line 182
    invoke-virtual {v3, p0}, Lmr1;->G(Lqb1;)V

    .line 183
    .line 184
    .line 185
    :cond_b
    return-object p0

    .line 186
    :cond_c
    const-string p0, "This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542"

    .line 187
    .line 188
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    return-object v7
.end method

.method public final g(ZLap;)Ljava/lang/Object;
    .locals 9

    .line 1
    instance-of v0, p2, Lnu;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lnu;

    .line 7
    .line 8
    iget v1, v0, Lnu;->f0:I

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
    iput v1, v0, Lnu;->f0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lnu;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lnu;-><init>(Lru;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lnu;->d0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lnu;->f0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    const/4 v4, 0x0

    .line 35
    const/4 v5, 0x0

    .line 36
    packed-switch v2, :pswitch_data_0

    .line 37
    .line 38
    .line 39
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 40
    .line 41
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    return-object v5

    .line 45
    :pswitch_0
    iget-object p0, v0, Lnu;->b0:Ljava/io/Serializable;

    .line 46
    .line 47
    check-cast p0, Lk01;

    .line 48
    .line 49
    iget-object p1, v0, Lnu;->a0:Lm01;

    .line 50
    .line 51
    iget-object v0, v0, Lnu;->Z:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast v0, Lzp;

    .line 54
    .line 55
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 56
    .line 57
    .line 58
    goto :goto_2

    .line 59
    :catchall_0
    move-exception p0

    .line 60
    goto :goto_4

    .line 61
    :pswitch_1
    iget-boolean p1, v0, Lnu;->Y:Z

    .line 62
    .line 63
    iget-object v2, v0, Lnu;->b0:Ljava/io/Serializable;

    .line 64
    .line 65
    check-cast v2, Lm01;

    .line 66
    .line 67
    iget-object v6, v0, Lnu;->a0:Lm01;

    .line 68
    .line 69
    iget-object v7, v0, Lnu;->Z:Ljava/lang/Object;

    .line 70
    .line 71
    check-cast v7, Lzp;

    .line 72
    .line 73
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    iput-object p2, v2, Lm01;->V:Ljava/lang/Object;

    .line 77
    .line 78
    new-instance p2, Lk01;

    .line 79
    .line 80
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 81
    .line 82
    .line 83
    :try_start_1
    new-instance v2, Lou;

    .line 84
    .line 85
    invoke-direct {v2, v6, p0, p2, v5}, Lou;-><init>(Lm01;Lru;Lk01;Lkotlin/coroutines/Continuation;)V

    .line 86
    .line 87
    .line 88
    iput-object v7, v0, Lnu;->Z:Ljava/lang/Object;

    .line 89
    .line 90
    iput-object v6, v0, Lnu;->a0:Lm01;

    .line 91
    .line 92
    iput-object p2, v0, Lnu;->b0:Ljava/io/Serializable;

    .line 93
    .line 94
    const/4 v8, 0x6

    .line 95
    iput v8, v0, Lnu;->f0:I

    .line 96
    .line 97
    if-eqz p1, :cond_1

    .line 98
    .line 99
    invoke-virtual {v2, v0}, Lou;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    goto :goto_1

    .line 104
    :cond_1
    invoke-virtual {p0}, Lru;->b()Lfa1;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    new-instance p1, Llc;

    .line 109
    .line 110
    invoke-direct {p1, v2, v5, v3}, Llc;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {p0, p1, v0}, Lfa1;->b(Ll90;Lap;)Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 117
    :goto_1
    if-ne p0, v1, :cond_2

    .line 118
    .line 119
    goto/16 :goto_8

    .line 120
    .line 121
    :cond_2
    move-object p0, p2

    .line 122
    move-object p1, v6

    .line 123
    :goto_2
    new-instance p2, Lst;

    .line 124
    .line 125
    iget-object p1, p1, Lm01;->V:Ljava/lang/Object;

    .line 126
    .line 127
    if-eqz p1, :cond_3

    .line 128
    .line 129
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 130
    .line 131
    .line 132
    move-result v4

    .line 133
    :cond_3
    iget p0, p0, Lk01;->V:I

    .line 134
    .line 135
    invoke-direct {p2, p1, v4, p0}, Lst;-><init>(Ljava/lang/Object;II)V

    .line 136
    .line 137
    .line 138
    return-object p2

    .line 139
    :goto_3
    move-object v0, v7

    .line 140
    goto :goto_4

    .line 141
    :catchall_1
    move-exception p0

    .line 142
    goto :goto_3

    .line 143
    :goto_4
    invoke-static {v0, p0}, Lub2;->a(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    .line 144
    .line 145
    .line 146
    throw v0

    .line 147
    :pswitch_2
    iget-boolean p1, v0, Lnu;->Y:Z

    .line 148
    .line 149
    :try_start_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_2
    .catch Lzp; {:try_start_2 .. :try_end_2} :catch_0

    .line 150
    .line 151
    .line 152
    goto/16 :goto_9

    .line 153
    .line 154
    :catch_0
    move-exception p0

    .line 155
    goto/16 :goto_a

    .line 156
    .line 157
    :pswitch_3
    iget-boolean p1, v0, Lnu;->Y:Z

    .line 158
    .line 159
    :try_start_3
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_3
    .catch Lzp; {:try_start_3 .. :try_end_3} :catch_0

    .line 160
    .line 161
    .line 162
    goto :goto_7

    .line 163
    :pswitch_4
    iget p0, v0, Lnu;->c0:I

    .line 164
    .line 165
    iget-boolean p1, v0, Lnu;->Y:Z

    .line 166
    .line 167
    iget-object v1, v0, Lnu;->Z:Ljava/lang/Object;

    .line 168
    .line 169
    :try_start_4
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_4
    .catch Lzp; {:try_start_4 .. :try_end_4} :catch_0

    .line 170
    .line 171
    .line 172
    goto :goto_6

    .line 173
    :pswitch_5
    iget-boolean p1, v0, Lnu;->Y:Z

    .line 174
    .line 175
    :try_start_5
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_5
    .catch Lzp; {:try_start_5 .. :try_end_5} :catch_0

    .line 176
    .line 177
    .line 178
    goto :goto_5

    .line 179
    :pswitch_6
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 180
    .line 181
    .line 182
    const/4 p2, 0x3

    .line 183
    if-eqz p1, :cond_7

    .line 184
    .line 185
    :try_start_6
    iput-boolean p1, v0, Lnu;->Y:Z

    .line 186
    .line 187
    iput v3, v0, Lnu;->f0:I

    .line 188
    .line 189
    iget-object v2, p0, Lru;->d0:Lcf1;

    .line 190
    .line 191
    invoke-virtual {v2}, Lcf1;->getValue()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    check-cast v2, Lh30;

    .line 196
    .line 197
    new-instance v3, Ldu;

    .line 198
    .line 199
    invoke-direct {v3, p2, v5}, Ldu;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 200
    .line 201
    .line 202
    invoke-virtual {v2, v3, v0}, Lh30;->a(Ldu;Lap;)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object p2

    .line 206
    if-ne p2, v1, :cond_4

    .line 207
    .line 208
    goto :goto_8

    .line 209
    :cond_4
    :goto_5
    if-eqz p2, :cond_5

    .line 210
    .line 211
    invoke-virtual {p2}, Ljava/lang/Object;->hashCode()I

    .line 212
    .line 213
    .line 214
    move-result v4

    .line 215
    :cond_5
    invoke-virtual {p0}, Lru;->b()Lfa1;

    .line 216
    .line 217
    .line 218
    move-result-object p0

    .line 219
    iput-object p2, v0, Lnu;->Z:Ljava/lang/Object;

    .line 220
    .line 221
    iput-boolean p1, v0, Lnu;->Y:Z

    .line 222
    .line 223
    iput v4, v0, Lnu;->c0:I

    .line 224
    .line 225
    const/4 v2, 0x2

    .line 226
    iput v2, v0, Lnu;->f0:I

    .line 227
    .line 228
    invoke-virtual {p0}, Lfa1;->a()Ljava/lang/Integer;

    .line 229
    .line 230
    .line 231
    move-result-object p0

    .line 232
    if-ne p0, v1, :cond_6

    .line 233
    .line 234
    goto :goto_8

    .line 235
    :cond_6
    move-object v1, p2

    .line 236
    move-object p2, p0

    .line 237
    move p0, v4

    .line 238
    :goto_6
    check-cast p2, Ljava/lang/Number;

    .line 239
    .line 240
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    .line 241
    .line 242
    .line 243
    move-result p2

    .line 244
    new-instance v2, Lst;

    .line 245
    .line 246
    invoke-direct {v2, v1, p0, p2}, Lst;-><init>(Ljava/lang/Object;II)V

    .line 247
    .line 248
    .line 249
    return-object v2

    .line 250
    :cond_7
    invoke-virtual {p0}, Lru;->b()Lfa1;

    .line 251
    .line 252
    .line 253
    move-result-object v2

    .line 254
    iput-boolean p1, v0, Lnu;->Y:Z

    .line 255
    .line 256
    iput p2, v0, Lnu;->f0:I

    .line 257
    .line 258
    invoke-virtual {v2}, Lfa1;->a()Ljava/lang/Integer;

    .line 259
    .line 260
    .line 261
    move-result-object p2

    .line 262
    if-ne p2, v1, :cond_8

    .line 263
    .line 264
    goto :goto_8

    .line 265
    :cond_8
    :goto_7
    check-cast p2, Ljava/lang/Number;

    .line 266
    .line 267
    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    .line 268
    .line 269
    .line 270
    move-result p2

    .line 271
    invoke-virtual {p0}, Lru;->b()Lfa1;

    .line 272
    .line 273
    .line 274
    move-result-object v2

    .line 275
    new-instance v4, Lmu;

    .line 276
    .line 277
    invoke-direct {v4, p0, p2, v5, v3}, Lmu;-><init>(Lru;ILkotlin/coroutines/Continuation;I)V

    .line 278
    .line 279
    .line 280
    iput-boolean p1, v0, Lnu;->Y:Z

    .line 281
    .line 282
    const/4 p0, 0x4

    .line 283
    iput p0, v0, Lnu;->f0:I

    .line 284
    .line 285
    invoke-virtual {v2, v4, v0}, Lfa1;->c(Lz90;Lap;)Ljava/lang/Object;

    .line 286
    .line 287
    .line 288
    move-result-object p2

    .line 289
    if-ne p2, v1, :cond_9

    .line 290
    .line 291
    :goto_8
    return-object v1

    .line 292
    :cond_9
    :goto_9
    check-cast p2, Lst;
    :try_end_6
    .catch Lzp; {:try_start_6 .. :try_end_6} :catch_0

    .line 293
    .line 294
    return-object p2

    .line 295
    :goto_a
    new-instance p2, Lm01;

    .line 296
    .line 297
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 298
    .line 299
    .line 300
    iput-object p0, v0, Lnu;->Z:Ljava/lang/Object;

    .line 301
    .line 302
    iput-object p2, v0, Lnu;->a0:Lm01;

    .line 303
    .line 304
    iput-object p2, v0, Lnu;->b0:Ljava/io/Serializable;

    .line 305
    .line 306
    iput-boolean p1, v0, Lnu;->Y:Z

    .line 307
    .line 308
    const/4 p1, 0x5

    .line 309
    iput p1, v0, Lnu;->f0:I

    .line 310
    .line 311
    throw p0

    .line 312
    nop

    .line 313
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final h(Ljava/lang/Object;ZLap;)Ljava/lang/Object;
    .locals 10

    .line 1
    instance-of v0, p3, Lpu;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lpu;

    .line 7
    .line 8
    iget v1, v0, Lpu;->b0:I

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
    iput v1, v0, Lpu;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lpu;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lpu;-><init>(Lru;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lpu;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lpu;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    iget-object p0, v0, Lpu;->Y:Lk01;

    .line 39
    .line 40
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    const/4 p0, 0x0

    .line 50
    return-object p0

    .line 51
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    new-instance v5, Lk01;

    .line 55
    .line 56
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 57
    .line 58
    .line 59
    iget-object p3, p0, Lru;->d0:Lcf1;

    .line 60
    .line 61
    invoke-virtual {p3}, Lcf1;->getValue()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object p3

    .line 65
    check-cast p3, Lh30;

    .line 66
    .line 67
    new-instance v4, Lqu;

    .line 68
    .line 69
    const/4 v9, 0x0

    .line 70
    move-object v6, p0

    .line 71
    move-object v7, p1

    .line 72
    move v8, p2

    .line 73
    invoke-direct/range {v4 .. v9}, Lqu;-><init>(Lk01;Lru;Ljava/lang/Object;ZLkotlin/coroutines/Continuation;)V

    .line 74
    .line 75
    .line 76
    iput-object v5, v0, Lpu;->Y:Lk01;

    .line 77
    .line 78
    iput v3, v0, Lpu;->b0:I

    .line 79
    .line 80
    invoke-virtual {p3, v4, v0}, Lh30;->b(Lqu;Lap;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    if-ne p0, v1, :cond_3

    .line 85
    .line 86
    return-object v1

    .line 87
    :cond_3
    move-object p0, v5

    .line 88
    :goto_1
    iget p0, p0, Lk01;->V:I

    .line 89
    .line 90
    new-instance p1, Ljava/lang/Integer;

    .line 91
    .line 92
    invoke-direct {p1, p0}, Ljava/lang/Integer;-><init>(I)V

    .line 93
    .line 94
    .line 95
    return-object p1
.end method

.method public final l(Lz90;Lap;)Ljava/lang/Object;
    .locals 4

    .line 1
    invoke-interface {p2}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Lmo2;->o0:Lmo2;

    .line 6
    .line 7
    invoke-interface {v0, v1}, Lkp;->o(Ljp;)Lip;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lui1;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Lui1;->c(Lru;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    new-instance v1, Lui1;

    .line 19
    .line 20
    invoke-direct {v1, v0, p0}, Lui1;-><init>(Lui1;Lru;)V

    .line 21
    .line 22
    .line 23
    new-instance v0, Llb;

    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    const/4 v3, 0x6

    .line 27
    invoke-direct {v0, p0, p1, v2, v3}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 28
    .line 29
    .line 30
    invoke-static {v1, v0, p2}, Liw1;->c(Lkp;Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method

.method public final o()Lq30;
    .locals 0

    .line 1
    iget-object p0, p0, Lru;->X:Lv21;

    .line 2
    .line 3
    return-object p0
.end method
