.class public final Lio0;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public Z:I

.field public final synthetic a0:Lko0;

.field public final synthetic b0:Lzm;

.field public final synthetic c0:Z

.field public final synthetic d0:Z


# direct methods
.method public constructor <init>(Lkotlin/coroutines/Continuation;Lko0;Lzm;ZZ)V
    .locals 0

    .line 1
    iput-object p2, p0, Lio0;->a0:Lko0;

    .line 2
    .line 3
    iput-object p3, p0, Lio0;->b0:Lzm;

    .line 4
    .line 5
    iput-boolean p4, p0, Lio0;->c0:Z

    .line 6
    .line 7
    iput-boolean p5, p0, Lio0;->d0:Z

    .line 8
    .line 9
    const/4 p2, 0x2

    .line 10
    invoke-direct {p0, p2, p1}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    .line 1
    new-instance v0, Lio0;

    .line 2
    .line 3
    iget-boolean v4, p0, Lio0;->c0:Z

    .line 4
    .line 5
    iget-boolean v5, p0, Lio0;->d0:Z

    .line 6
    .line 7
    iget-object v2, p0, Lio0;->a0:Lko0;

    .line 8
    .line 9
    iget-object v3, p0, Lio0;->b0:Lzm;

    .line 10
    .line 11
    move-object v1, p2

    .line 12
    invoke-direct/range {v0 .. v5}, Lio0;-><init>(Lkotlin/coroutines/Continuation;Lko0;Lzm;ZZ)V

    .line 13
    .line 14
    .line 15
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
    invoke-virtual {p0, p1, p2}, Lio0;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lio0;

    .line 10
    .line 11
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lio0;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget-boolean v0, p0, Lio0;->c0:Z

    .line 2
    .line 3
    iget-object v1, p0, Lio0;->b0:Lzm;

    .line 4
    .line 5
    iget-object v2, p0, Lio0;->a0:Lko0;

    .line 6
    .line 7
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    iget v4, p0, Lio0;->Z:I

    .line 12
    .line 13
    const/4 v5, 0x0

    .line 14
    const/4 v6, 0x0

    .line 15
    const/4 v7, 0x1

    .line 16
    if-eqz v4, :cond_1

    .line 17
    .line 18
    if-ne v4, v7, :cond_0

    .line 19
    .line 20
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 25
    .line 26
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    return-object v5

    .line 30
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    iget-object p1, v2, Lko0;->i:Lov;

    .line 34
    .line 35
    if-eqz p1, :cond_3

    .line 36
    .line 37
    iput v7, p0, Lio0;->Z:I

    .line 38
    .line 39
    invoke-interface {p1, p0}, Lov;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    if-ne p1, v3, :cond_2

    .line 44
    .line 45
    return-object v3

    .line 46
    :cond_2
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    .line 47
    .line 48
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 49
    .line 50
    .line 51
    move-result p1

    .line 52
    goto :goto_1

    .line 53
    :cond_3
    move p1, v6

    .line 54
    :goto_1
    const/4 v3, -0x1

    .line 55
    if-eqz p1, :cond_4

    .line 56
    .line 57
    iget-object p0, v2, Lko0;->f:Lyr0;

    .line 58
    .line 59
    invoke-virtual {v2, p0, v3}, Lko0;->c(Lyr0;I)V

    .line 60
    .line 61
    .line 62
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 63
    .line 64
    const-string p1, "Low Light Boost is disabled when expected frame rate range exceeds 30."

    .line 65
    .line 66
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    invoke-virtual {v1, p0}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 70
    .line 71
    .line 72
    goto :goto_3

    .line 73
    :cond_4
    iput-boolean v0, v2, Lko0;->e:Z

    .line 74
    .line 75
    if-nez v0, :cond_5

    .line 76
    .line 77
    iget-object p1, v2, Lko0;->f:Lyr0;

    .line 78
    .line 79
    invoke-virtual {v2, p1, v3}, Lko0;->c(Lyr0;I)V

    .line 80
    .line 81
    .line 82
    :cond_5
    iget-object p1, v2, Lko0;->c:Lkj1;

    .line 83
    .line 84
    if-eqz p1, :cond_b

    .line 85
    .line 86
    if-eqz v0, :cond_6

    .line 87
    .line 88
    iget-object p1, v2, Lko0;->f:Lyr0;

    .line 89
    .line 90
    invoke-virtual {v2, p1, v6}, Lko0;->c(Lyr0;I)V

    .line 91
    .line 92
    .line 93
    :cond_6
    iget-boolean p0, p0, Lio0;->d0:Z

    .line 94
    .line 95
    iget-object p1, v2, Lko0;->h:Lzm;

    .line 96
    .line 97
    if-eqz p0, :cond_8

    .line 98
    .line 99
    if-eqz p1, :cond_7

    .line 100
    .line 101
    const-string p0, "There is a new enableLowLightBoost being set"

    .line 102
    .line 103
    invoke-static {p1, p0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    :cond_7
    iput-object v5, v2, Lko0;->h:Lzm;

    .line 107
    .line 108
    goto :goto_2

    .line 109
    :cond_8
    if-eqz p1, :cond_9

    .line 110
    .line 111
    invoke-static {v1, p1}, Lh92;->b(Lov;Lzm;)V

    .line 112
    .line 113
    .line 114
    :cond_9
    :goto_2
    iput-object v1, v2, Lko0;->h:Lzm;

    .line 115
    .line 116
    iget-object p0, v2, Lko0;->a:Lpb1;

    .line 117
    .line 118
    if-eqz v0, :cond_a

    .line 119
    .line 120
    new-instance v5, Ljava/lang/Integer;

    .line 121
    .line 122
    const/4 p1, 0x6

    .line 123
    invoke-direct {v5, p1}, Ljava/lang/Integer;-><init>(I)V

    .line 124
    .line 125
    .line 126
    :cond_a
    iget-object p1, p0, Lpb1;->d:Ljava/lang/Object;

    .line 127
    .line 128
    monitor-enter p1

    .line 129
    :try_start_0
    iput-object v5, p0, Lpb1;->k:Ljava/lang/Integer;

    .line 130
    .line 131
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 132
    .line 133
    monitor-exit p1

    .line 134
    invoke-virtual {p0}, Lpb1;->f()Lzm;

    .line 135
    .line 136
    .line 137
    move-result-object p0

    .line 138
    invoke-static {p0, v1}, Lh92;->b(Lov;Lzm;)V

    .line 139
    .line 140
    .line 141
    new-instance p0, Ljo0;

    .line 142
    .line 143
    invoke-direct {p0, v1, v2}, Ljo0;-><init>(Lzm;Lko0;)V

    .line 144
    .line 145
    .line 146
    invoke-virtual {v1, p0}, Lej0;->t(Ll90;)Ljx;

    .line 147
    .line 148
    .line 149
    goto :goto_3

    .line 150
    :catchall_0
    move-exception p0

    .line 151
    monitor-exit p1

    .line 152
    throw p0

    .line 153
    :cond_b
    const-string p0, "Camera is not active."

    .line 154
    .line 155
    invoke-static {v1, p0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 159
    .line 160
    :goto_3
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 161
    .line 162
    return-object p0
.end method
