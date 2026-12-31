.class public final Loj1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public Z:I

.field public a0:I

.field public final synthetic b0:Ltj1;

.field public final synthetic c0:I


# direct methods
.method public constructor <init>(Ltj1;ILkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Loj1;->b0:Ltj1;

    .line 2
    .line 3
    iput p2, p0, Loj1;->c0:I

    .line 4
    .line 5
    const/4 p1, 0x1

    .line 6
    invoke-direct {p0, p1, p3}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Loj1;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Loj1;

    .line 8
    .line 9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Loj1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    new-instance v0, Loj1;

    .line 2
    .line 3
    iget-object v1, p0, Loj1;->b0:Ltj1;

    .line 4
    .line 5
    iget p0, p0, Loj1;->c0:I

    .line 6
    .line 7
    invoke-direct {v0, v1, p0, p1}, Loj1;-><init>(Ltj1;ILkotlin/coroutines/Continuation;)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 14

    .line 1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget v1, p0, Loj1;->a0:I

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
    iget p0, p0, Loj1;->Z:I

    .line 16
    .line 17
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/util/concurrent/CancellationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catch_0
    move-exception v0

    .line 22
    move-object p0, v0

    .line 23
    goto :goto_2

    .line 24
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 25
    .line 26
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    return-object v2

    .line 30
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    invoke-static {v4}, Lnf2;->e(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    if-eqz p1, :cond_2

    .line 38
    .line 39
    const-string p1, "UseCaseCameraRequestControlImpl#setTorchOffAsync"

    .line 40
    .line 41
    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    .line 43
    .line 44
    :cond_2
    iget-object p1, p0, Loj1;->b0:Ltj1;

    .line 45
    .line 46
    iget v1, p0, Loj1;->c0:I

    .line 47
    .line 48
    :try_start_1
    iget-object p1, p1, Ltj1;->c:Lgk1;

    .line 49
    .line 50
    invoke-virtual {p1}, Lgk1;->a()Llf;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    iput v1, p0, Loj1;->Z:I

    .line 55
    .line 56
    iput v3, p0, Loj1;->a0:I

    .line 57
    .line 58
    invoke-virtual {p1, p0}, Llf;->b(Lap;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    if-ne p1, v0, :cond_3

    .line 63
    .line 64
    return-object v0

    .line 65
    :cond_3
    move p0, v1

    .line 66
    :goto_0
    check-cast p1, Ljava/lang/AutoCloseable;
    :try_end_1
    .catch Ljava/util/concurrent/CancellationException; {:try_start_1 .. :try_end_1} :catch_0

    .line 67
    .line 68
    :try_start_2
    move-object v0, p1

    .line 69
    check-cast v0, Lof;

    .line 70
    .line 71
    new-instance v6, Lz1;

    .line 72
    .line 73
    invoke-direct {v6, p0}, Lz1;-><init>(I)V

    .line 74
    .line 75
    .line 76
    iget-object p0, v0, Lof;->V:Lgs0;

    .line 77
    .line 78
    invoke-virtual {p0}, Lgs0;->a()Z

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    if-nez p0, :cond_4

    .line 83
    .line 84
    iget-object v5, v0, Lof;->X:Lcp;

    .line 85
    .line 86
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    .line 88
    .line 89
    new-instance v9, Lp30;

    .line 90
    .line 91
    const/4 p0, 0x0

    .line 92
    invoke-direct {v9, p0}, Lp30;-><init>(I)V

    .line 93
    .line 94
    .line 95
    const/4 v12, 0x0

    .line 96
    const/16 v13, 0x76

    .line 97
    .line 98
    const/4 v7, 0x0

    .line 99
    const/4 v8, 0x0

    .line 100
    const/4 v10, 0x0

    .line 101
    const/4 v11, 0x0

    .line 102
    invoke-static/range {v5 .. v13}, Lcp;->b(Lcp;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;I)Lzm;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    goto :goto_1

    .line 107
    :cond_4
    const-string p0, "Cannot call setTorchOff on "

    .line 108
    .line 109
    const-string v1, " after close."

    .line 110
    .line 111
    invoke-static {p0, v0, v1}, Lb5;->p(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 112
    .line 113
    .line 114
    move-object p0, v2

    .line 115
    :goto_1
    :try_start_3
    invoke-static {p1, v2}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V
    :try_end_3
    .catch Ljava/util/concurrent/CancellationException; {:try_start_3 .. :try_end_3} :catch_0

    .line 116
    .line 117
    .line 118
    return-object p0

    .line 119
    :catchall_0
    move-exception v0

    .line 120
    move-object p0, v0

    .line 121
    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 122
    :catchall_1
    move-exception v0

    .line 123
    :try_start_5
    invoke-static {p1, p0}, Lsv1;->a(Ljava/lang/AutoCloseable;Ljava/lang/Throwable;)V

    .line 124
    .line 125
    .line 126
    throw v0
    :try_end_5
    .catch Ljava/util/concurrent/CancellationException; {:try_start_5 .. :try_end_5} :catch_0

    .line 127
    :goto_2
    invoke-static {v4}, Lnf2;->e(Ljava/lang/String;)Z

    .line 128
    .line 129
    .line 130
    move-result p1

    .line 131
    if-eqz p1, :cond_5

    .line 132
    .line 133
    const-string p1, "Cannot acquire the CameraGraph.Session"

    .line 134
    .line 135
    invoke-static {v4, p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 136
    .line 137
    .line 138
    :cond_5
    sget-object p0, Ltj1;->l:Lzm;

    .line 139
    .line 140
    return-object p0
.end method
