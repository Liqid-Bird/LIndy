.class public final Ldb;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lr30;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ldb;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Ldb;->W:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    .line 1
    iget v0, p0, Ldb;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Lgh;

    .line 7
    .line 8
    iget-object p0, p0, Ldb;->W:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lkm1;

    .line 11
    .line 12
    iget-object p2, p0, Lkm1;->e:Ljava/lang/Object;

    .line 13
    .line 14
    monitor-enter p2

    .line 15
    :try_start_0
    instance-of v0, p1, Lnh;

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    new-instance v0, Ldm1;

    .line 20
    .line 21
    check-cast p1, Lnh;

    .line 22
    .line 23
    iget-object p1, p1, Lnh;->a:Lqe;

    .line 24
    .line 25
    check-cast p1, Lk2;

    .line 26
    .line 27
    invoke-direct {v0, p1}, Ldm1;-><init>(Lk2;)V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Lkm1;->g:Ldm1;

    .line 31
    .line 32
    new-instance p1, Lnh;

    .line 33
    .line 34
    invoke-direct {p1, v0}, Lnh;-><init>(Lqe;)V

    .line 35
    .line 36
    .line 37
    invoke-virtual {p0, p1}, Lkm1;->b(Lgh;)V

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :catchall_0
    move-exception p0

    .line 42
    goto :goto_1

    .line 43
    :cond_0
    invoke-virtual {p0, p1}, Lkm1;->b(Lgh;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 44
    .line 45
    .line 46
    :goto_0
    monitor-exit p2

    .line 47
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 48
    .line 49
    return-object p0

    .line 50
    :goto_1
    monitor-exit p2

    .line 51
    throw p0

    .line 52
    :pswitch_0
    iget-object p2, p0, Ldb;->W:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p2, Lm01;

    .line 55
    .line 56
    iput-object p1, p2, Lm01;->V:Ljava/lang/Object;

    .line 57
    .line 58
    new-instance p1, Lb;

    .line 59
    .line 60
    invoke-direct {p1, p0}, Lb;-><init>(Lr30;)V

    .line 61
    .line 62
    .line 63
    throw p1

    .line 64
    :pswitch_1
    check-cast p1, Lkotlin/Unit;

    .line 65
    .line 66
    iget-object p0, p0, Ldb;->W:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast p0, Lru;

    .line 69
    .line 70
    iget-object p1, p0, Lru;->b0:Lmr1;

    .line 71
    .line 72
    invoke-virtual {p1}, Lmr1;->D()Lqb1;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    instance-of p1, p1, Ll30;

    .line 77
    .line 78
    if-nez p1, :cond_2

    .line 79
    .line 80
    const/4 p1, 0x1

    .line 81
    invoke-virtual {p0, p1, p2}, Lru;->f(ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    if-ne p0, p1, :cond_1

    .line 90
    .line 91
    goto :goto_2

    .line 92
    :cond_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 93
    .line 94
    goto :goto_2

    .line 95
    :cond_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 96
    .line 97
    :goto_2
    return-object p0

    .line 98
    :pswitch_2
    check-cast p1, Lai;

    .line 99
    .line 100
    iget-object p0, p0, Ldb;->W:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast p0, Lhc;

    .line 103
    .line 104
    iget-object v0, p0, Lhc;->a0:Ltb1;

    .line 105
    .line 106
    instance-of v1, p1, Lwh;

    .line 107
    .line 108
    const/4 v2, 0x0

    .line 109
    if-eqz v1, :cond_3

    .line 110
    .line 111
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 112
    .line 113
    .line 114
    invoke-virtual {v0, v2, p1}, Ltb1;->k(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 118
    .line 119
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    goto :goto_3

    .line 123
    :cond_3
    instance-of v1, p1, Lyh;

    .line 124
    .line 125
    if-eqz v1, :cond_4

    .line 126
    .line 127
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0, v2, p1}, Ltb1;->k(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 134
    .line 135
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    goto :goto_3

    .line 139
    :cond_4
    instance-of p1, p1, Lxh;

    .line 140
    .line 141
    if-eqz p1, :cond_6

    .line 142
    .line 143
    iget-object p0, p0, Lhc;->c0:Lv61;

    .line 144
    .line 145
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 146
    .line 147
    invoke-virtual {p0, p1, p2}, Lv61;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object p0

    .line 151
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    move-result-object p2

    .line 155
    if-ne p0, p2, :cond_5

    .line 156
    .line 157
    goto :goto_3

    .line 158
    :cond_5
    move-object p0, p1

    .line 159
    goto :goto_3

    .line 160
    :cond_6
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 161
    .line 162
    :goto_3
    return-object p0

    .line 163
    :pswitch_3
    iget-object p0, p0, Ldb;->W:Ljava/lang/Object;

    .line 164
    .line 165
    check-cast p0, Lpo;

    .line 166
    .line 167
    invoke-interface {p0, p1}, Lpo;->accept(Ljava/lang/Object;)V

    .line 168
    .line 169
    .line 170
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 171
    .line 172
    return-object p0

    .line 173
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
