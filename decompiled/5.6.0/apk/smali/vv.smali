.class public final Lvv;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public b0:Ljava/lang/Object;

.field public synthetic c0:Ljava/lang/Object;

.field public final synthetic d0:Ljava/lang/Object;

.field public final synthetic e0:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lr21;Ljava/lang/String;Lwc;Lkotlin/coroutines/Continuation;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lvv;->Z:I

    .line 18
    iput-object p1, p0, Lvv;->c0:Ljava/lang/Object;

    iput-object p2, p0, Lvv;->d0:Ljava/lang/Object;

    iput-object p3, p0, Lvv;->e0:Ljava/lang/Object;

    invoke-direct {p0, v0, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public constructor <init>(Ltj1;Ljj1;Ljava/util/Map;Lho;Lkotlin/coroutines/Continuation;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lvv;->Z:I

    .line 19
    iput-object p1, p0, Lvv;->b0:Ljava/lang/Object;

    iput-object p2, p0, Lvv;->c0:Ljava/lang/Object;

    iput-object p3, p0, Lvv;->d0:Ljava/lang/Object;

    iput-object p4, p0, Lvv;->e0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public constructor <init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lvv;->Z:I

    .line 3
    .line 4
    iput-object p1, p0, Lvv;->b0:Ljava/lang/Object;

    .line 5
    .line 6
    iput-object p3, p0, Lvv;->c0:Ljava/lang/Object;

    .line 7
    .line 8
    iput-object p4, p0, Lvv;->d0:Ljava/lang/Object;

    .line 9
    .line 10
    iput-object p5, p0, Lvv;->e0:Ljava/lang/Object;

    .line 11
    .line 12
    const/4 p1, 0x2

    .line 13
    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public constructor <init>(Lyc0;Lz90;Lkotlin/coroutines/Continuation;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lvv;->Z:I

    .line 17
    iput-object p1, p0, Lvv;->d0:Ljava/lang/Object;

    iput-object p2, p0, Lvv;->e0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10

    .line 1
    iget v0, p0, Lvv;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lvv;->e0:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lvv;->d0:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    new-instance v3, Lvv;

    .line 11
    .line 12
    iget-object p1, p0, Lvv;->b0:Ljava/lang/Object;

    .line 13
    .line 14
    move-object v4, p1

    .line 15
    check-cast v4, Ltj1;

    .line 16
    .line 17
    iget-object p0, p0, Lvv;->c0:Ljava/lang/Object;

    .line 18
    .line 19
    move-object v5, p0

    .line 20
    check-cast v5, Ljj1;

    .line 21
    .line 22
    move-object v6, v2

    .line 23
    check-cast v6, Ljava/util/Map;

    .line 24
    .line 25
    move-object v7, v1

    .line 26
    check-cast v7, Lho;

    .line 27
    .line 28
    move-object v8, p2

    .line 29
    invoke-direct/range {v3 .. v8}, Lvv;-><init>(Ltj1;Ljj1;Ljava/util/Map;Lho;Lkotlin/coroutines/Continuation;)V

    .line 30
    .line 31
    .line 32
    return-object v3

    .line 33
    :pswitch_0
    move-object v6, p2

    .line 34
    new-instance p1, Lvv;

    .line 35
    .line 36
    iget-object p0, p0, Lvv;->c0:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast p0, Lr21;

    .line 39
    .line 40
    check-cast v2, Ljava/lang/String;

    .line 41
    .line 42
    check-cast v1, Lwc;

    .line 43
    .line 44
    invoke-direct {p1, p0, v2, v1, v6}, Lvv;-><init>(Lr21;Ljava/lang/String;Lwc;Lkotlin/coroutines/Continuation;)V

    .line 45
    .line 46
    .line 47
    return-object p1

    .line 48
    :pswitch_1
    move-object v6, p2

    .line 49
    new-instance p0, Lvv;

    .line 50
    .line 51
    check-cast v2, Lyc0;

    .line 52
    .line 53
    check-cast v1, Lz90;

    .line 54
    .line 55
    invoke-direct {p0, v2, v1, v6}, Lvv;-><init>(Lyc0;Lz90;Lkotlin/coroutines/Continuation;)V

    .line 56
    .line 57
    .line 58
    iput-object p1, p0, Lvv;->c0:Ljava/lang/Object;

    .line 59
    .line 60
    return-object p0

    .line 61
    :pswitch_2
    move-object v6, p2

    .line 62
    new-instance v4, Lvv;

    .line 63
    .line 64
    iget-object p1, p0, Lvv;->b0:Ljava/lang/Object;

    .line 65
    .line 66
    move-object v5, p1

    .line 67
    check-cast v5, Lxv;

    .line 68
    .line 69
    iget-object p0, p0, Lvv;->c0:Ljava/lang/Object;

    .line 70
    .line 71
    move-object v7, p0

    .line 72
    check-cast v7, Ljava/util/List;

    .line 73
    .line 74
    move-object v8, v2

    .line 75
    check-cast v8, Ljava/util/List;

    .line 76
    .line 77
    move-object v9, v1

    .line 78
    check-cast v9, Ljava/util/List;

    .line 79
    .line 80
    invoke-direct/range {v4 .. v9}, Lvv;-><init>(Lxv;Lkotlin/coroutines/Continuation;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 81
    .line 82
    .line 83
    return-object v4

    .line 84
    nop

    .line 85
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lvv;->Z:I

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
    invoke-virtual {p0, p1, p2}, Lvv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lvv;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lvv;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lvv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lvv;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lvv;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :pswitch_1
    invoke-virtual {p0, p1, p2}, Lvv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    check-cast p0, Lvv;

    .line 41
    .line 42
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Lvv;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0

    .line 49
    :pswitch_2
    invoke-virtual {p0, p1, p2}, Lvv;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    check-cast p0, Lvv;

    .line 54
    .line 55
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 56
    .line 57
    invoke-virtual {p0, p1}, Lvv;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0

    .line 62
    nop

    .line 63
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 1
    iget v0, p0, Lvv;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lvv;->e0:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lvv;->d0:Ljava/lang/Object;

    .line 6
    .line 7
    const-string v3, "call to \'resume\' before \'invoke\' with coroutine"

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    const/4 v5, 0x2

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
    iget v7, p0, Lvv;->a0:I

    .line 20
    .line 21
    if-eqz v7, :cond_2

    .line 22
    .line 23
    if-eq v7, v4, :cond_1

    .line 24
    .line 25
    if-ne v7, v5, :cond_0

    .line 26
    .line 27
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    goto :goto_2

    .line 31
    :cond_0
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    goto :goto_3

    .line 35
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    iget-object p1, p0, Lvv;->b0:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast p1, Ltj1;

    .line 45
    .line 46
    iget-object v3, p0, Lvv;->c0:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v3, Ljj1;

    .line 49
    .line 50
    check-cast v2, Ljava/util/Map;

    .line 51
    .line 52
    check-cast v1, Lho;

    .line 53
    .line 54
    iput v4, p0, Lvv;->a0:I

    .line 55
    .line 56
    sget-object v4, Ltj1;->l:Lzm;

    .line 57
    .line 58
    invoke-virtual {p1, v3, v2, v1, p0}, Ltj1;->o(Ljj1;Ljava/util/Map;Lho;Lze1;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    if-ne p1, v0, :cond_3

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_3
    :goto_0
    check-cast p1, Lov;

    .line 66
    .line 67
    iput v5, p0, Lvv;->a0:I

    .line 68
    .line 69
    invoke-interface {p1, p0}, Lov;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    if-ne p0, v0, :cond_4

    .line 74
    .line 75
    :goto_1
    move-object v6, v0

    .line 76
    goto :goto_3

    .line 77
    :cond_4
    :goto_2
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 78
    .line 79
    :goto_3
    return-object v6

    .line 80
    :pswitch_0
    check-cast v2, Ljava/lang/String;

    .line 81
    .line 82
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    iget v7, p0, Lvv;->a0:I

    .line 87
    .line 88
    const/16 v8, 0x21

    .line 89
    .line 90
    const-string v9, "Failed to open "

    .line 91
    .line 92
    const-string v10, "CXCP"

    .line 93
    .line 94
    if-eqz v7, :cond_7

    .line 95
    .line 96
    if-eq v7, v4, :cond_6

    .line 97
    .line 98
    if-ne v7, v5, :cond_5

    .line 99
    .line 100
    iget-object p0, p0, Lvv;->b0:Ljava/lang/Object;

    .line 101
    .line 102
    check-cast p0, Lo2;

    .line 103
    .line 104
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    goto :goto_7

    .line 108
    :cond_5
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    goto/16 :goto_8

    .line 112
    .line 113
    :cond_6
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    goto :goto_4

    .line 117
    :cond_7
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    iget-object p1, p0, Lvv;->c0:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast p1, Lr21;

    .line 123
    .line 124
    check-cast v1, Lwc;

    .line 125
    .line 126
    iput v4, p0, Lvv;->a0:I

    .line 127
    .line 128
    new-instance v3, Llp;

    .line 129
    .line 130
    const/16 v4, 0x9

    .line 131
    .line 132
    invoke-direct {v3, v4}, Llp;-><init>(I)V

    .line 133
    .line 134
    .line 135
    invoke-virtual {p1, v2, v1, v3, p0}, Lr21;->b(Ljava/lang/String;Lwc;Ll90;Lap;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    if-ne p1, v0, :cond_8

    .line 140
    .line 141
    goto :goto_6

    .line 142
    :cond_8
    :goto_4
    check-cast p1, Lcu0;

    .line 143
    .line 144
    iget-object p1, p1, Lcu0;->a:Lo2;

    .line 145
    .line 146
    if-nez p1, :cond_9

    .line 147
    .line 148
    new-instance p0, Ljava/lang/StringBuilder;

    .line 149
    .line 150
    invoke-direct {p0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object p1

    .line 157
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 158
    .line 159
    .line 160
    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 161
    .line 162
    .line 163
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    invoke-static {v10, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 168
    .line 169
    .line 170
    new-instance p0, Lq8;

    .line 171
    .line 172
    invoke-direct {p0, v6, v6}, Lq8;-><init>(Lqe;Lo2;)V

    .line 173
    .line 174
    .line 175
    :goto_5
    move-object v6, p0

    .line 176
    goto :goto_8

    .line 177
    :cond_9
    iget-object v1, p1, Lo2;->u:Ltb1;

    .line 178
    .line 179
    new-instance v3, Le1;

    .line 180
    .line 181
    const/4 v4, 0x4

    .line 182
    invoke-direct {v3, v5, v6, v4}, Le1;-><init>(ILkotlin/coroutines/Continuation;I)V

    .line 183
    .line 184
    .line 185
    iput-object p1, p0, Lvv;->b0:Ljava/lang/Object;

    .line 186
    .line 187
    iput v5, p0, Lvv;->a0:I

    .line 188
    .line 189
    invoke-static {v1, v3, p0}, Lcd2;->a(Lq30;Lz90;Lap;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    move-result-object p0

    .line 193
    if-ne p0, v0, :cond_a

    .line 194
    .line 195
    :goto_6
    move-object v6, v0

    .line 196
    goto :goto_8

    .line 197
    :cond_a
    move-object v11, p1

    .line 198
    move-object p1, p0

    .line 199
    move-object p0, v11

    .line 200
    :goto_7
    check-cast p1, Lgh;

    .line 201
    .line 202
    instance-of v0, p1, Lnh;

    .line 203
    .line 204
    if-eqz v0, :cond_b

    .line 205
    .line 206
    new-instance v0, Ljava/lang/StringBuilder;

    .line 207
    .line 208
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 209
    .line 210
    .line 211
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 216
    .line 217
    .line 218
    const-string v1, " opened successfully."

    .line 219
    .line 220
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 221
    .line 222
    .line 223
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v0

    .line 227
    invoke-static {v10, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 228
    .line 229
    .line 230
    new-instance v6, Lq8;

    .line 231
    .line 232
    check-cast p1, Lnh;

    .line 233
    .line 234
    iget-object p1, p1, Lnh;->a:Lqe;

    .line 235
    .line 236
    invoke-direct {v6, p1, p0}, Lq8;-><init>(Lqe;Lo2;)V

    .line 237
    .line 238
    .line 239
    goto :goto_8

    .line 240
    :cond_b
    new-instance p0, Ljava/lang/StringBuilder;

    .line 241
    .line 242
    invoke-direct {p0, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 243
    .line 244
    .line 245
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object p1

    .line 249
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 250
    .line 251
    .line 252
    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 253
    .line 254
    .line 255
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object p0

    .line 259
    invoke-static {v10, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 260
    .line 261
    .line 262
    new-instance p0, Lq8;

    .line 263
    .line 264
    invoke-direct {p0, v6, v6}, Lq8;-><init>(Lqe;Lo2;)V

    .line 265
    .line 266
    .line 267
    goto :goto_5

    .line 268
    :goto_8
    return-object v6

    .line 269
    :pswitch_1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    iget v7, p0, Lvv;->a0:I

    .line 274
    .line 275
    if-eqz v7, :cond_e

    .line 276
    .line 277
    if-eq v7, v4, :cond_d

    .line 278
    .line 279
    if-ne v7, v5, :cond_c

    .line 280
    .line 281
    iget-object p0, p0, Lvv;->c0:Ljava/lang/Object;

    .line 282
    .line 283
    check-cast p0, Lds0;

    .line 284
    .line 285
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 286
    .line 287
    .line 288
    goto/16 :goto_c

    .line 289
    .line 290
    :catchall_0
    move-exception p1

    .line 291
    goto/16 :goto_e

    .line 292
    .line 293
    :cond_c
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 294
    .line 295
    .line 296
    goto/16 :goto_d

    .line 297
    .line 298
    :cond_d
    iget-object v1, p0, Lvv;->b0:Ljava/lang/Object;

    .line 299
    .line 300
    check-cast v1, Lze1;

    .line 301
    .line 302
    check-cast v1, Lz90;

    .line 303
    .line 304
    iget-object v2, p0, Lvv;->c0:Ljava/lang/Object;

    .line 305
    .line 306
    check-cast v2, Lds0;

    .line 307
    .line 308
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 309
    .line 310
    .line 311
    move-object p1, v2

    .line 312
    goto :goto_a

    .line 313
    :cond_e
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 314
    .line 315
    .line 316
    iget-object p1, p0, Lvv;->c0:Ljava/lang/Object;

    .line 317
    .line 318
    check-cast p1, Lup;

    .line 319
    .line 320
    invoke-interface {p1}, Lup;->e()Lkp;

    .line 321
    .line 322
    .line 323
    move-result-object p1

    .line 324
    invoke-static {p1}, Lte2;->a(Lkp;)V

    .line 325
    .line 326
    .line 327
    check-cast v2, Lyc0;

    .line 328
    .line 329
    iget-object p1, v2, Lyc0;->W:Ljava/lang/Object;

    .line 330
    .line 331
    check-cast p1, Lfs0;

    .line 332
    .line 333
    check-cast v1, Lz90;

    .line 334
    .line 335
    iput-object p1, p0, Lvv;->c0:Ljava/lang/Object;

    .line 336
    .line 337
    move-object v2, v1

    .line 338
    check-cast v2, Lze1;

    .line 339
    .line 340
    iput-object v2, p0, Lvv;->b0:Ljava/lang/Object;

    .line 341
    .line 342
    iput v4, p0, Lvv;->a0:I

    .line 343
    .line 344
    sget-object v2, Lhs0;->V:Lhs0;

    .line 345
    .line 346
    invoke-static {v2, p1, p0}, Lfi0;->wrapWithContinuationImpl(Lz90;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 347
    .line 348
    .line 349
    move-result-object v2

    .line 350
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 351
    .line 352
    .line 353
    move-result-object v3

    .line 354
    if-eq v2, v3, :cond_f

    .line 355
    .line 356
    invoke-static {p0}, Lfi0;->intercepted(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 357
    .line 358
    .line 359
    move-result-object v2

    .line 360
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 361
    .line 362
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 363
    .line 364
    .line 365
    move-result-object v3

    .line 366
    invoke-interface {v2, v3}, Lkotlin/coroutines/Continuation;->resumeWith(Ljava/lang/Object;)V

    .line 367
    .line 368
    .line 369
    :cond_f
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 370
    .line 371
    .line 372
    move-result-object v2

    .line 373
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 374
    .line 375
    .line 376
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 377
    .line 378
    .line 379
    move-result-object v3

    .line 380
    if-ne v2, v3, :cond_10

    .line 381
    .line 382
    goto :goto_9

    .line 383
    :cond_10
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 384
    .line 385
    :goto_9
    if-ne v2, v0, :cond_11

    .line 386
    .line 387
    goto :goto_b

    .line 388
    :cond_11
    :goto_a
    :try_start_1
    iput-object p1, p0, Lvv;->c0:Ljava/lang/Object;

    .line 389
    .line 390
    iput-object v6, p0, Lvv;->b0:Ljava/lang/Object;

    .line 391
    .line 392
    iput v5, p0, Lvv;->a0:I

    .line 393
    .line 394
    invoke-static {v1, p0}, Lu92;->c(Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 395
    .line 396
    .line 397
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 398
    if-ne p0, v0, :cond_12

    .line 399
    .line 400
    :goto_b
    move-object v6, v0

    .line 401
    goto :goto_d

    .line 402
    :cond_12
    move-object p0, p1

    .line 403
    :goto_c
    :try_start_2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 404
    .line 405
    invoke-static {p0}, Lds0;->a(Lds0;)V

    .line 406
    .line 407
    .line 408
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 409
    .line 410
    :goto_d
    return-object v6

    .line 411
    :catchall_1
    move-exception p0

    .line 412
    move-object v11, p1

    .line 413
    move-object p1, p0

    .line 414
    move-object p0, v11

    .line 415
    :goto_e
    invoke-static {p0}, Lds0;->a(Lds0;)V

    .line 416
    .line 417
    .line 418
    throw p1

    .line 419
    :pswitch_2
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 420
    .line 421
    .line 422
    move-result-object v0

    .line 423
    iget v5, p0, Lvv;->a0:I

    .line 424
    .line 425
    if-eqz v5, :cond_14

    .line 426
    .line 427
    if-ne v5, v4, :cond_13

    .line 428
    .line 429
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 430
    .line 431
    .line 432
    goto :goto_f

    .line 433
    :cond_13
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 434
    .line 435
    .line 436
    move-object p1, v6

    .line 437
    goto :goto_f

    .line 438
    :cond_14
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 439
    .line 440
    .line 441
    iget-object p1, p0, Lvv;->b0:Ljava/lang/Object;

    .line 442
    .line 443
    check-cast p1, Lxv;

    .line 444
    .line 445
    invoke-virtual {p1}, Lxv;->m()Ltj1;

    .line 446
    .line 447
    .line 448
    move-result-object p1

    .line 449
    iget-object v3, p0, Lvv;->c0:Ljava/lang/Object;

    .line 450
    .line 451
    check-cast v3, Ljava/util/List;

    .line 452
    .line 453
    check-cast v2, Ljava/util/List;

    .line 454
    .line 455
    check-cast v1, Ljava/util/List;

    .line 456
    .line 457
    invoke-virtual {p1, v3, v2, v1}, Ltj1;->e(Ljava/util/List;Ljava/util/List;Ljava/util/List;)Lov;

    .line 458
    .line 459
    .line 460
    move-result-object p1

    .line 461
    iput v4, p0, Lvv;->a0:I

    .line 462
    .line 463
    check-cast p1, Lzm;

    .line 464
    .line 465
    invoke-virtual {p1, p0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 466
    .line 467
    .line 468
    move-result-object p1

    .line 469
    if-ne p1, v0, :cond_15

    .line 470
    .line 471
    move-object p1, v0

    .line 472
    :cond_15
    :goto_f
    return-object p1

    .line 473
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
