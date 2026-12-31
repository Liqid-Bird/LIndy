.class public final Lmx;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lr30;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lr30;

.field public final synthetic X:Lm01;


# direct methods
.method public constructor <init>(Lnx;Lm01;Lr30;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput p1, p0, Lmx;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p2, p0, Lmx;->X:Lm01;

    .line 8
    .line 9
    iput-object p3, p0, Lmx;->W:Lr30;

    .line 10
    .line 11
    return-void
.end method

.method public constructor <init>(Lr30;Lm01;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lmx;->V:I

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmx;->W:Lr30;

    iput-object p2, p0, Lmx;->X:Lm01;

    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 9

    .line 1
    iget v0, p0, Lmx;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lmx;->X:Lm01;

    .line 4
    .line 5
    iget-object v2, p0, Lmx;->W:Lr30;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const-string v4, "call to \'resume\' before \'invoke\' with coroutine"

    .line 9
    .line 10
    const/high16 v5, -0x80000000

    .line 11
    .line 12
    const/4 v6, 0x1

    .line 13
    packed-switch v0, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    instance-of v0, p2, Ly30;

    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    move-object v0, p2

    .line 21
    check-cast v0, Ly30;

    .line 22
    .line 23
    iget v7, v0, Ly30;->a0:I

    .line 24
    .line 25
    and-int v8, v7, v5

    .line 26
    .line 27
    if-eqz v8, :cond_0

    .line 28
    .line 29
    sub-int/2addr v7, v5

    .line 30
    iput v7, v0, Ly30;->a0:I

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    new-instance v0, Ly30;

    .line 34
    .line 35
    invoke-direct {v0, p0, p2}, Ly30;-><init>(Lmx;Lkotlin/coroutines/Continuation;)V

    .line 36
    .line 37
    .line 38
    :goto_0
    iget-object p0, v0, Ly30;->Y:Ljava/lang/Object;

    .line 39
    .line 40
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p2

    .line 44
    iget v5, v0, Ly30;->a0:I

    .line 45
    .line 46
    if-eqz v5, :cond_2

    .line 47
    .line 48
    if-ne v5, v6, :cond_1

    .line 49
    .line 50
    :try_start_0
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    .line 52
    .line 53
    goto :goto_1

    .line 54
    :catchall_0
    move-exception p0

    .line 55
    goto :goto_3

    .line 56
    :cond_1
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    goto :goto_2

    .line 60
    :cond_2
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    :try_start_1
    iput v6, v0, Ly30;->a0:I

    .line 64
    .line 65
    invoke-interface {v2, p1, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 69
    if-ne p0, p2, :cond_3

    .line 70
    .line 71
    move-object v3, p2

    .line 72
    goto :goto_2

    .line 73
    :cond_3
    :goto_1
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 74
    .line 75
    :goto_2
    return-object v3

    .line 76
    :goto_3
    iput-object p0, v1, Lm01;->V:Ljava/lang/Object;

    .line 77
    .line 78
    throw p0

    .line 79
    :pswitch_0
    instance-of v0, p2, Llx;

    .line 80
    .line 81
    if-eqz v0, :cond_4

    .line 82
    .line 83
    move-object v0, p2

    .line 84
    check-cast v0, Llx;

    .line 85
    .line 86
    iget v7, v0, Llx;->a0:I

    .line 87
    .line 88
    and-int v8, v7, v5

    .line 89
    .line 90
    if-eqz v8, :cond_4

    .line 91
    .line 92
    sub-int/2addr v7, v5

    .line 93
    iput v7, v0, Llx;->a0:I

    .line 94
    .line 95
    goto :goto_4

    .line 96
    :cond_4
    new-instance v0, Llx;

    .line 97
    .line 98
    invoke-direct {v0, p0, p2}, Llx;-><init>(Lmx;Lkotlin/coroutines/Continuation;)V

    .line 99
    .line 100
    .line 101
    :goto_4
    iget-object p0, v0, Llx;->Y:Ljava/lang/Object;

    .line 102
    .line 103
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p2

    .line 107
    iget v5, v0, Llx;->a0:I

    .line 108
    .line 109
    if-eqz v5, :cond_6

    .line 110
    .line 111
    if-ne v5, v6, :cond_5

    .line 112
    .line 113
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    goto :goto_5

    .line 117
    :cond_5
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    goto :goto_7

    .line 121
    :cond_6
    invoke-static {p0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 122
    .line 123
    .line 124
    iget-object p0, v1, Lm01;->V:Ljava/lang/Object;

    .line 125
    .line 126
    sget-object v3, Lmt1;->a:Lmr1;

    .line 127
    .line 128
    if-eq p0, v3, :cond_8

    .line 129
    .line 130
    invoke-static {p0, p1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    move-result p0

    .line 134
    if-nez p0, :cond_7

    .line 135
    .line 136
    goto :goto_6

    .line 137
    :cond_7
    :goto_5
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 138
    .line 139
    goto :goto_7

    .line 140
    :cond_8
    :goto_6
    iput-object p1, v1, Lm01;->V:Ljava/lang/Object;

    .line 141
    .line 142
    iput v6, v0, Llx;->a0:I

    .line 143
    .line 144
    invoke-interface {v2, p1, v0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    if-ne p0, p2, :cond_7

    .line 149
    .line 150
    move-object v3, p2

    .line 151
    :goto_7
    return-object v3

    .line 152
    nop

    .line 153
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
