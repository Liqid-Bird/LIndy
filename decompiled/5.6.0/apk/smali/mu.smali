.class public final Lmu;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public synthetic b0:Z

.field public final synthetic c0:Lru;

.field public final synthetic d0:I

.field public e0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lru;ILkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p4, p0, Lmu;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Lmu;->c0:Lru;

    .line 4
    .line 5
    iput p2, p0, Lmu;->d0:I

    .line 6
    .line 7
    const/4 p1, 0x2

    .line 8
    invoke-direct {p0, p1, p3}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    iget v0, p0, Lmu;->Z:I

    .line 2
    .line 3
    iget v1, p0, Lmu;->d0:I

    .line 4
    .line 5
    iget-object p0, p0, Lmu;->c0:Lru;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    new-instance v0, Lmu;

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-direct {v0, p0, v1, p2, v2}, Lmu;-><init>(Lru;ILkotlin/coroutines/Continuation;I)V

    .line 14
    .line 15
    .line 16
    check-cast p1, Ljava/lang/Boolean;

    .line 17
    .line 18
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    iput-boolean p0, v0, Lmu;->b0:Z

    .line 23
    .line 24
    return-object v0

    .line 25
    :pswitch_0
    new-instance v0, Lmu;

    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    invoke-direct {v0, p0, v1, p2, v2}, Lmu;-><init>(Lru;ILkotlin/coroutines/Continuation;I)V

    .line 29
    .line 30
    .line 31
    check-cast p1, Ljava/lang/Boolean;

    .line 32
    .line 33
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    iput-boolean p0, v0, Lmu;->b0:Z

    .line 38
    .line 39
    return-object v0

    .line 40
    nop

    .line 41
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lmu;->Z:I

    .line 2
    .line 3
    check-cast p1, Ljava/lang/Boolean;

    .line 4
    .line 5
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 6
    .line 7
    .line 8
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 9
    .line 10
    packed-switch v0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, p1, p2}, Lmu;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    check-cast p0, Lmu;

    .line 18
    .line 19
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Lmu;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0

    .line 26
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lmu;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    check-cast p0, Lmu;

    .line 31
    .line 32
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Lmu;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    iget v0, p0, Lmu;->Z:I

    .line 2
    .line 3
    iget v1, p0, Lmu;->d0:I

    .line 4
    .line 5
    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    const/4 v4, 0x2

    .line 9
    iget-object v5, p0, Lmu;->c0:Lru;

    .line 10
    .line 11
    const/4 v6, 0x0

    .line 12
    packed-switch v0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iget v7, p0, Lmu;->a0:I

    .line 20
    .line 21
    if-eqz v7, :cond_2

    .line 22
    .line 23
    if-eq v7, v3, :cond_1

    .line 24
    .line 25
    if-ne v7, v4, :cond_0

    .line 26
    .line 27
    iget-object p0, p0, Lmu;->e0:Ljava/lang/Object;

    .line 28
    .line 29
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    goto :goto_2

    .line 33
    :cond_0
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    goto :goto_4

    .line 37
    :cond_1
    iget-boolean v2, p0, Lmu;->b0:Z

    .line 38
    .line 39
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    iget-boolean v2, p0, Lmu;->b0:Z

    .line 47
    .line 48
    iput-boolean v2, p0, Lmu;->b0:Z

    .line 49
    .line 50
    iput v3, p0, Lmu;->a0:I

    .line 51
    .line 52
    iget-object p1, v5, Lru;->d0:Lcf1;

    .line 53
    .line 54
    invoke-virtual {p1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    check-cast p1, Lh30;

    .line 59
    .line 60
    new-instance v3, Ldu;

    .line 61
    .line 62
    const/4 v7, 0x3

    .line 63
    invoke-direct {v3, v7, v6}, Ldu;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {p1, v3, p0}, Lh30;->a(Ldu;Lap;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    if-ne p1, v0, :cond_3

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_3
    :goto_0
    if-eqz v2, :cond_5

    .line 74
    .line 75
    invoke-virtual {v5}, Lru;->b()Lfa1;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    iput-object p1, p0, Lmu;->e0:Ljava/lang/Object;

    .line 80
    .line 81
    iput v4, p0, Lmu;->a0:I

    .line 82
    .line 83
    invoke-virtual {v1}, Lfa1;->a()Ljava/lang/Integer;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    if-ne p0, v0, :cond_4

    .line 88
    .line 89
    :goto_1
    move-object v6, v0

    .line 90
    goto :goto_4

    .line 91
    :cond_4
    move-object v8, p1

    .line 92
    move-object p1, p0

    .line 93
    move-object p0, v8

    .line 94
    :goto_2
    check-cast p1, Ljava/lang/Number;

    .line 95
    .line 96
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 97
    .line 98
    .line 99
    move-result v1

    .line 100
    move-object p1, p0

    .line 101
    :cond_5
    new-instance v6, Lst;

    .line 102
    .line 103
    if-eqz p1, :cond_6

    .line 104
    .line 105
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    .line 106
    .line 107
    .line 108
    move-result p0

    .line 109
    goto :goto_3

    .line 110
    :cond_6
    const/4 p0, 0x0

    .line 111
    :goto_3
    invoke-direct {v6, p1, p0, v1}, Lst;-><init>(Ljava/lang/Object;II)V

    .line 112
    .line 113
    .line 114
    :goto_4
    return-object v6

    .line 115
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 116
    .line 117
    .line 118
    move-result-object v0

    .line 119
    iget v7, p0, Lmu;->a0:I

    .line 120
    .line 121
    if-eqz v7, :cond_9

    .line 122
    .line 123
    if-eq v7, v3, :cond_8

    .line 124
    .line 125
    if-ne v7, v4, :cond_7

    .line 126
    .line 127
    iget-boolean v0, p0, Lmu;->b0:Z

    .line 128
    .line 129
    iget-object p0, p0, Lmu;->e0:Ljava/lang/Object;

    .line 130
    .line 131
    check-cast p0, Ljava/lang/Throwable;

    .line 132
    .line 133
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 134
    .line 135
    .line 136
    goto :goto_8

    .line 137
    :cond_7
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    goto :goto_a

    .line 141
    :cond_8
    iget-boolean v2, p0, Lmu;->b0:Z

    .line 142
    .line 143
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 144
    .line 145
    .line 146
    goto :goto_5

    .line 147
    :catchall_0
    move-exception p1

    .line 148
    goto :goto_6

    .line 149
    :cond_9
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 150
    .line 151
    .line 152
    iget-boolean v2, p0, Lmu;->b0:Z

    .line 153
    .line 154
    :try_start_1
    iput-boolean v2, p0, Lmu;->b0:Z

    .line 155
    .line 156
    iput v3, p0, Lmu;->a0:I

    .line 157
    .line 158
    invoke-virtual {v5, v2, p0}, Lru;->g(ZLap;)Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    if-ne p1, v0, :cond_a

    .line 163
    .line 164
    goto :goto_7

    .line 165
    :cond_a
    :goto_5
    check-cast p1, Lqb1;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 166
    .line 167
    goto :goto_9

    .line 168
    :goto_6
    if-eqz v2, :cond_c

    .line 169
    .line 170
    invoke-virtual {v5}, Lru;->b()Lfa1;

    .line 171
    .line 172
    .line 173
    move-result-object v1

    .line 174
    iput-object p1, p0, Lmu;->e0:Ljava/lang/Object;

    .line 175
    .line 176
    iput-boolean v2, p0, Lmu;->b0:Z

    .line 177
    .line 178
    iput v4, p0, Lmu;->a0:I

    .line 179
    .line 180
    invoke-virtual {v1}, Lfa1;->a()Ljava/lang/Integer;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    if-ne p0, v0, :cond_b

    .line 185
    .line 186
    :goto_7
    move-object v6, v0

    .line 187
    goto :goto_a

    .line 188
    :cond_b
    move-object v0, p1

    .line 189
    move-object p1, p0

    .line 190
    move-object p0, v0

    .line 191
    move v0, v2

    .line 192
    :goto_8
    check-cast p1, Ljava/lang/Number;

    .line 193
    .line 194
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 195
    .line 196
    .line 197
    move-result v1

    .line 198
    move-object p1, p0

    .line 199
    move v2, v0

    .line 200
    :cond_c
    new-instance p0, Lc01;

    .line 201
    .line 202
    invoke-direct {p0, p1, v1}, Lc01;-><init>(Ljava/lang/Throwable;I)V

    .line 203
    .line 204
    .line 205
    move-object p1, p0

    .line 206
    :goto_9
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 207
    .line 208
    .line 209
    move-result-object p0

    .line 210
    new-instance v6, Lbv0;

    .line 211
    .line 212
    invoke-direct {v6, p1, p0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 213
    .line 214
    .line 215
    :goto_a
    return-object v6

    .line 216
    nop

    .line 217
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
