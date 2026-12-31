.class public final Lqj1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public Z:Ljava/util/List;

.field public a0:Ljava/util/List;

.field public b0:Ljava/util/List;

.field public c0:I

.field public final synthetic d0:Ltj1;

.field public final synthetic e0:Ljava/util/List;

.field public final synthetic f0:Ljava/util/List;

.field public final synthetic g0:Ljava/util/List;


# direct methods
.method public constructor <init>(Ltj1;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lqj1;->d0:Ltj1;

    .line 2
    .line 3
    iput-object p2, p0, Lqj1;->e0:Ljava/util/List;

    .line 4
    .line 5
    iput-object p3, p0, Lqj1;->f0:Ljava/util/List;

    .line 6
    .line 7
    iput-object p4, p0, Lqj1;->g0:Ljava/util/List;

    .line 8
    .line 9
    const/4 p1, 0x1

    .line 10
    invoke-direct {p0, p1, p5}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lqj1;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lqj1;

    .line 8
    .line 9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lqj1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    .line 1
    new-instance v0, Lqj1;

    .line 2
    .line 3
    iget-object v3, p0, Lqj1;->f0:Ljava/util/List;

    .line 4
    .line 5
    iget-object v4, p0, Lqj1;->g0:Ljava/util/List;

    .line 6
    .line 7
    iget-object v1, p0, Lqj1;->d0:Ltj1;

    .line 8
    .line 9
    iget-object v2, p0, Lqj1;->e0:Ljava/util/List;

    .line 10
    .line 11
    move-object v5, p1

    .line 12
    invoke-direct/range {v0 .. v5}, Lqj1;-><init>(Ltj1;Ljava/util/List;Ljava/util/List;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    .line 13
    .line 14
    .line 15
    return-object v0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget v1, p0, Lqj1;->c0:I

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x1

    .line 9
    const-string v4, "CXCP"

    .line 10
    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    if-ne v1, v3, :cond_0

    .line 14
    .line 15
    iget-object v0, p0, Lqj1;->b0:Ljava/util/List;

    .line 16
    .line 17
    iget-object v1, p0, Lqj1;->a0:Ljava/util/List;

    .line 18
    .line 19
    iget-object p0, p0, Lqj1;->Z:Ljava/util/List;

    .line 20
    .line 21
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    .line 23
    .line 24
    goto :goto_0

    .line 25
    :catch_0
    move-exception v0

    .line 26
    move-object p0, v0

    .line 27
    goto/16 :goto_3

    .line 28
    .line 29
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 30
    .line 31
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    return-object v2

    .line 35
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    invoke-static {v4}, Lnf2;->e(Ljava/lang/String;)Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    if-eqz p1, :cond_2

    .line 43
    .line 44
    const-string p1, "UseCaseCameraRequestControlImpl#update3aRegions"

    .line 45
    .line 46
    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    :cond_2
    iget-object p1, p0, Lqj1;->d0:Ltj1;

    .line 50
    .line 51
    iget-object v1, p0, Lqj1;->e0:Ljava/util/List;

    .line 52
    .line 53
    iget-object v5, p0, Lqj1;->f0:Ljava/util/List;

    .line 54
    .line 55
    iget-object v6, p0, Lqj1;->g0:Ljava/util/List;

    .line 56
    .line 57
    :try_start_1
    iget-object p1, p1, Ltj1;->c:Lgk1;

    .line 58
    .line 59
    invoke-virtual {p1}, Lgk1;->a()Llf;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    iput-object v1, p0, Lqj1;->Z:Ljava/util/List;

    .line 64
    .line 65
    iput-object v5, p0, Lqj1;->a0:Ljava/util/List;

    .line 66
    .line 67
    iput-object v6, p0, Lqj1;->b0:Ljava/util/List;

    .line 68
    .line 69
    iput v3, p0, Lqj1;->c0:I

    .line 70
    .line 71
    invoke-virtual {p1, p0}, Llf;->b(Lap;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    if-ne p1, v0, :cond_3

    .line 76
    .line 77
    return-object v0

    .line 78
    :cond_3
    move-object p0, v1

    .line 79
    move-object v1, v5

    .line 80
    move-object v0, v6

    .line 81
    :goto_0
    check-cast p1, Ljava/lang/AutoCloseable;
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    .line 82
    .line 83
    :try_start_2
    move-object v5, p1

    .line 84
    check-cast v5, Lof;

    .line 85
    .line 86
    if-nez p0, :cond_4

    .line 87
    .line 88
    sget-object p0, Lcf;->a:[Landroid/hardware/camera2/params/MeteringRectangle;

    .line 89
    .line 90
    invoke-static {p0}, La5;->b([Ljava/lang/Object;)Ljava/util/List;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    :cond_4
    move-object v9, p0

    .line 95
    goto :goto_1

    .line 96
    :catchall_0
    move-exception v0

    .line 97
    move-object p0, v0

    .line 98
    goto :goto_2

    .line 99
    :goto_1
    if-nez v1, :cond_5

    .line 100
    .line 101
    sget-object p0, Lcf;->a:[Landroid/hardware/camera2/params/MeteringRectangle;

    .line 102
    .line 103
    invoke-static {p0}, La5;->b([Ljava/lang/Object;)Ljava/util/List;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    :cond_5
    move-object v10, v1

    .line 108
    if-nez v0, :cond_6

    .line 109
    .line 110
    sget-object p0, Lcf;->a:[Landroid/hardware/camera2/params/MeteringRectangle;

    .line 111
    .line 112
    invoke-static {p0}, La5;->b([Ljava/lang/Object;)Ljava/util/List;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    :cond_6
    move-object v11, v0

    .line 117
    const/4 v12, 0x7

    .line 118
    const/4 v6, 0x0

    .line 119
    const/4 v7, 0x0

    .line 120
    const/4 v8, 0x0

    .line 121
    invoke-static/range {v5 .. v12}, Lme;->a(Lof;Lz1;La2;Lr8;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lov;

    .line 122
    .line 123
    .line 124
    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 125
    :try_start_3
    invoke-static {p1, v2}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_0

    .line 126
    .line 127
    .line 128
    return-object p0

    .line 129
    :goto_2
    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 130
    :catchall_1
    move-exception v0

    .line 131
    :try_start_5
    invoke-static {p1, p0}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 132
    .line 133
    .line 134
    throw v0
    :try_end_5
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_0

    .line 135
    :goto_3
    invoke-static {v4}, Lnf2;->e(Ljava/lang/String;)Z

    .line 136
    .line 137
    .line 138
    move-result p1

    .line 139
    if-eqz p1, :cond_7

    .line 140
    .line 141
    const-string p1, "Cannot acquire the CameraGraph.Session"

    .line 142
    .line 143
    invoke-static {v4, p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 144
    .line 145
    .line 146
    :cond_7
    sget-object p0, Ltj1;->l:Lzm;

    .line 147
    .line 148
    return-object p0
.end method
