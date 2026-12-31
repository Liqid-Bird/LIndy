.class public final Lek;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public final synthetic b0:J

.field public synthetic c0:Ljava/lang/Object;

.field public final synthetic d0:Ljava/lang/Object;


# direct methods
.method public constructor <init>(JLgk;Lkotlin/coroutines/Continuation;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lek;->Z:I

    .line 14
    iput-wide p1, p0, Lek;->b0:J

    iput-object p3, p0, Lek;->d0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;JLkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p6, p0, Lek;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Lek;->c0:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lek;->d0:Ljava/lang/Object;

    .line 6
    .line 7
    iput-wide p3, p0, Lek;->b0:J

    .line 8
    .line 9
    const/4 p1, 0x2

    .line 10
    invoke-direct {p0, p1, p5}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10

    .line 1
    iget v0, p0, Lek;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lek;->d0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance v2, Lek;

    .line 9
    .line 10
    iget-object p1, p0, Lek;->c0:Ljava/lang/Object;

    .line 11
    .line 12
    move-object v3, p1

    .line 13
    check-cast v3, Log1;

    .line 14
    .line 15
    move-object v4, v1

    .line 16
    check-cast v4, Ll90;

    .line 17
    .line 18
    iget-wide v5, p0, Lek;->b0:J

    .line 19
    .line 20
    const/4 v8, 0x2

    .line 21
    move-object v7, p2

    .line 22
    invoke-direct/range {v2 .. v8}, Lek;-><init>(Ljava/lang/Object;Ljava/lang/Object;JLkotlin/coroutines/Continuation;I)V

    .line 23
    .line 24
    .line 25
    return-object v2

    .line 26
    :pswitch_0
    move-object v7, p2

    .line 27
    new-instance v3, Lek;

    .line 28
    .line 29
    iget-object p1, p0, Lek;->c0:Ljava/lang/Object;

    .line 30
    .line 31
    move-object v4, p1

    .line 32
    check-cast v4, Ljava/lang/String;

    .line 33
    .line 34
    move-object v5, v1

    .line 35
    check-cast v5, Lc91;

    .line 36
    .line 37
    move-object v8, v7

    .line 38
    iget-wide v6, p0, Lek;->b0:J

    .line 39
    .line 40
    const/4 v9, 0x1

    .line 41
    invoke-direct/range {v3 .. v9}, Lek;-><init>(Ljava/lang/Object;Ljava/lang/Object;JLkotlin/coroutines/Continuation;I)V

    .line 42
    .line 43
    .line 44
    return-object v3

    .line 45
    :pswitch_1
    move-object v7, p2

    .line 46
    new-instance p2, Lek;

    .line 47
    .line 48
    iget-wide v2, p0, Lek;->b0:J

    .line 49
    .line 50
    check-cast v1, Lgk;

    .line 51
    .line 52
    invoke-direct {p2, v2, v3, v1, v7}, Lek;-><init>(JLgk;Lkotlin/coroutines/Continuation;)V

    .line 53
    .line 54
    .line 55
    iput-object p1, p2, Lek;->c0:Ljava/lang/Object;

    .line 56
    .line 57
    return-object p2

    .line 58
    nop

    .line 59
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lek;->Z:I

    .line 2
    .line 3
    check-cast p1, Lup;

    .line 4
    .line 5
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Lek;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lek;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lek;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lek;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lek;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lek;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :pswitch_1
    invoke-virtual {p0, p1, p2}, Lek;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    check-cast p0, Lek;

    .line 41
    .line 42
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Lek;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0

    .line 49
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 9

    .line 1
    iget v0, p0, Lek;->Z:I

    .line 2
    .line 3
    iget-wide v1, p0, Lek;->b0:J

    .line 4
    .line 5
    iget-object v3, p0, Lek;->d0:Ljava/lang/Object;

    .line 6
    .line 7
    const-string v4, "call to \'resume\' before \'invoke\' with coroutine"

    .line 8
    .line 9
    const/4 v5, 0x1

    .line 10
    const/4 v6, 0x0

    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    iget v7, p0, Lek;->a0:I

    .line 19
    .line 20
    if-eqz v7, :cond_1

    .line 21
    .line 22
    if-ne v7, v5, :cond_0

    .line 23
    .line 24
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    move-object p1, v6

    .line 32
    goto :goto_0

    .line 33
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    iget-object p1, p0, Lek;->c0:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast p1, Log1;

    .line 39
    .line 40
    iget-object v4, p1, Log1;->d:Lr00;

    .line 41
    .line 42
    check-cast v3, Ll90;

    .line 43
    .line 44
    iget-object p1, p1, Log1;->b:Lup;

    .line 45
    .line 46
    new-instance v7, Lf1;

    .line 47
    .line 48
    const/16 v8, 0x9

    .line 49
    .line 50
    invoke-direct {v7, v3, v6, v8}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 51
    .line 52
    .line 53
    const/4 v3, 0x2

    .line 54
    invoke-static {p1, v4, v6, v7, v3}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    new-instance v3, Lf1;

    .line 59
    .line 60
    const/16 v4, 0xa

    .line 61
    .line 62
    invoke-direct {v3, p1, v6, v4}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 63
    .line 64
    .line 65
    iput v5, p0, Lek;->a0:I

    .line 66
    .line 67
    invoke-static {v1, v2, v3, p0}, Loh2;->a(JLz90;Lap;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    if-ne p1, v0, :cond_2

    .line 72
    .line 73
    move-object p1, v0

    .line 74
    :cond_2
    :goto_0
    return-object p1

    .line 75
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    iget v7, p0, Lek;->a0:I

    .line 80
    .line 81
    if-eqz v7, :cond_4

    .line 82
    .line 83
    if-ne v7, v5, :cond_3

    .line 84
    .line 85
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_3
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    move-object p1, v6

    .line 93
    goto :goto_1

    .line 94
    :cond_4
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    iget-object p1, p0, Lek;->c0:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast p1, Ljava/lang/String;

    .line 100
    .line 101
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    .line 103
    .line 104
    new-instance v4, Ltw0;

    .line 105
    .line 106
    invoke-direct {v4, p1}, Ltw0;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    check-cast v3, Lc91;

    .line 110
    .line 111
    iget-object p1, v3, Lc91;->V:Landroid/content/Context;

    .line 112
    .line 113
    if-eqz p1, :cond_6

    .line 114
    .line 115
    invoke-static {p1}, Ld91;->a(Landroid/content/Context;)Lyc0;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    new-instance v3, Lcl0;

    .line 120
    .line 121
    invoke-direct {v3, v4, v1, v2, v6}, Lcl0;-><init>(Ltw0;JLkotlin/coroutines/Continuation;)V

    .line 122
    .line 123
    .line 124
    iput v5, p0, Lek;->a0:I

    .line 125
    .line 126
    new-instance v1, Lrw0;

    .line 127
    .line 128
    invoke-direct {v1, v3, v6, v5}, Lrw0;-><init>(Lz90;Lkotlin/coroutines/Continuation;I)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {p1, v1, p0}, Lyc0;->l(Lz90;Lap;)Ljava/lang/Object;

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    if-ne p1, v0, :cond_5

    .line 136
    .line 137
    move-object p1, v0

    .line 138
    :cond_5
    :goto_1
    return-object p1

    .line 139
    :cond_6
    const-string p0, "context"

    .line 140
    .line 141
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    throw v6

    .line 145
    :pswitch_1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    iget v7, p0, Lek;->a0:I

    .line 150
    .line 151
    if-eqz v7, :cond_8

    .line 152
    .line 153
    if-ne v7, v5, :cond_7

    .line 154
    .line 155
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 156
    .line 157
    .line 158
    goto :goto_2

    .line 159
    :cond_7
    invoke-static {v4}, Lb5;->g(Ljava/lang/String;)V

    .line 160
    .line 161
    .line 162
    goto :goto_3

    .line 163
    :cond_8
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 164
    .line 165
    .line 166
    iget-object p1, p0, Lek;->c0:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast p1, Lup;

    .line 169
    .line 170
    new-instance v4, Ljava/lang/StringBuilder;

    .line 171
    .line 172
    const-string v6, "Finalizing "

    .line 173
    .line 174
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    const-string p1, " in "

    .line 181
    .line 182
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 183
    .line 184
    .line 185
    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    const-string p1, " ms"

    .line 189
    .line 190
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 191
    .line 192
    .line 193
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object p1

    .line 197
    const-string v4, "CXCP"

    .line 198
    .line 199
    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 200
    .line 201
    .line 202
    iput v5, p0, Lek;->a0:I

    .line 203
    .line 204
    invoke-static {v1, v2, p0}, Loa2;->a(JLze1;)Ljava/lang/Object;

    .line 205
    .line 206
    .line 207
    move-result-object p0

    .line 208
    if-ne p0, v0, :cond_9

    .line 209
    .line 210
    move-object v6, v0

    .line 211
    goto :goto_3

    .line 212
    :cond_9
    :goto_2
    check-cast v3, Lgk;

    .line 213
    .line 214
    const-wide/16 p0, 0x0

    .line 215
    .line 216
    invoke-virtual {v3, p0, p1}, Lgk;->m(J)V

    .line 217
    .line 218
    .line 219
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 220
    .line 221
    :goto_3
    return-object v6

    .line 222
    nop

    .line 223
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
