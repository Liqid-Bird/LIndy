.class public final Leb;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public b0:Ljava/lang/Object;

.field public final synthetic c0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p4, p0, Leb;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Leb;->c0:Ljava/lang/Object;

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

.method public synthetic constructor <init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 12
    iput p3, p0, Leb;->Z:I

    iput-object p1, p0, Leb;->c0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    iget v0, p0, Leb;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Leb;->c0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance p1, Leb;

    .line 9
    .line 10
    iget-object p0, p0, Leb;->b0:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Lq30;

    .line 13
    .line 14
    check-cast v1, Lkm1;

    .line 15
    .line 16
    const/16 v0, 0x10

    .line 17
    .line 18
    invoke-direct {p1, p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 19
    .line 20
    .line 21
    return-object p1

    .line 22
    :pswitch_0
    new-instance p1, Leb;

    .line 23
    .line 24
    iget-object p0, p0, Leb;->b0:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, Ll90;

    .line 27
    .line 28
    check-cast v1, Lzm;

    .line 29
    .line 30
    const/16 v0, 0xf

    .line 31
    .line 32
    invoke-direct {p1, p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 33
    .line 34
    .line 35
    return-object p1

    .line 36
    :pswitch_1
    new-instance p0, Leb;

    .line 37
    .line 38
    check-cast v1, Lr30;

    .line 39
    .line 40
    const/16 v0, 0xe

    .line 41
    .line 42
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 43
    .line 44
    .line 45
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 46
    .line 47
    return-object p0

    .line 48
    :pswitch_2
    new-instance p0, Leb;

    .line 49
    .line 50
    check-cast v1, Lx0;

    .line 51
    .line 52
    const/16 p1, 0xd

    .line 53
    .line 54
    invoke-direct {p0, v1, p2, p1}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 55
    .line 56
    .line 57
    return-object p0

    .line 58
    :pswitch_3
    new-instance p1, Leb;

    .line 59
    .line 60
    iget-object p0, p0, Leb;->b0:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast p0, Lb4;

    .line 63
    .line 64
    const/16 v0, 0xc

    .line 65
    .line 66
    invoke-direct {p1, p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 67
    .line 68
    .line 69
    return-object p1

    .line 70
    :pswitch_4
    new-instance p0, Leb;

    .line 71
    .line 72
    check-cast v1, Lbz0;

    .line 73
    .line 74
    const/16 v0, 0xb

    .line 75
    .line 76
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 77
    .line 78
    .line 79
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 80
    .line 81
    return-object p0

    .line 82
    :pswitch_5
    new-instance p1, Leb;

    .line 83
    .line 84
    iget-object p0, p0, Leb;->b0:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast p0, Lo4;

    .line 87
    .line 88
    check-cast v1, Lgf;

    .line 89
    .line 90
    const/16 v0, 0xa

    .line 91
    .line 92
    invoke-direct {p1, p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 93
    .line 94
    .line 95
    return-object p1

    .line 96
    :pswitch_6
    new-instance p0, Leb;

    .line 97
    .line 98
    check-cast v1, Lru;

    .line 99
    .line 100
    const/16 v0, 0x9

    .line 101
    .line 102
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 103
    .line 104
    .line 105
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 106
    .line 107
    return-object p0

    .line 108
    :pswitch_7
    new-instance p1, Leb;

    .line 109
    .line 110
    iget-object p0, p0, Leb;->b0:Ljava/lang/Object;

    .line 111
    .line 112
    check-cast p0, Lz90;

    .line 113
    .line 114
    check-cast v1, Lst;

    .line 115
    .line 116
    const/16 v0, 0x8

    .line 117
    .line 118
    invoke-direct {p1, p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 119
    .line 120
    .line 121
    return-object p1

    .line 122
    :pswitch_8
    new-instance p1, Leb;

    .line 123
    .line 124
    iget-object p0, p0, Leb;->b0:Ljava/lang/Object;

    .line 125
    .line 126
    check-cast p0, Lru;

    .line 127
    .line 128
    check-cast v1, Lnp0;

    .line 129
    .line 130
    const/4 v0, 0x7

    .line 131
    invoke-direct {p1, p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 132
    .line 133
    .line 134
    return-object p1

    .line 135
    :pswitch_9
    new-instance p0, Leb;

    .line 136
    .line 137
    check-cast v1, Ljava/util/List;

    .line 138
    .line 139
    const/4 v0, 0x6

    .line 140
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 141
    .line 142
    .line 143
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 144
    .line 145
    return-object p0

    .line 146
    :pswitch_a
    new-instance p0, Leb;

    .line 147
    .line 148
    check-cast v1, Lok;

    .line 149
    .line 150
    const/4 v0, 0x5

    .line 151
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 152
    .line 153
    .line 154
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 155
    .line 156
    return-object p0

    .line 157
    :pswitch_b
    new-instance p0, Leb;

    .line 158
    .line 159
    check-cast v1, Lmk;

    .line 160
    .line 161
    const/4 v0, 0x4

    .line 162
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 163
    .line 164
    .line 165
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 166
    .line 167
    return-object p0

    .line 168
    :pswitch_c
    new-instance p0, Leb;

    .line 169
    .line 170
    check-cast v1, Ltc;

    .line 171
    .line 172
    const/4 v0, 0x3

    .line 173
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 174
    .line 175
    .line 176
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 177
    .line 178
    return-object p0

    .line 179
    :pswitch_d
    new-instance p0, Leb;

    .line 180
    .line 181
    check-cast v1, Lhc;

    .line 182
    .line 183
    const/4 v0, 0x2

    .line 184
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 185
    .line 186
    .line 187
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 188
    .line 189
    return-object p0

    .line 190
    :pswitch_e
    new-instance p0, Leb;

    .line 191
    .line 192
    check-cast v1, Lx0;

    .line 193
    .line 194
    const/4 v0, 0x1

    .line 195
    invoke-direct {p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 196
    .line 197
    .line 198
    iput-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 199
    .line 200
    return-object p0

    .line 201
    :pswitch_f
    new-instance p1, Leb;

    .line 202
    .line 203
    iget-object p0, p0, Leb;->b0:Ljava/lang/Object;

    .line 204
    .line 205
    check-cast p0, Lq30;

    .line 206
    .line 207
    check-cast v1, Lpo;

    .line 208
    .line 209
    const/4 v0, 0x0

    .line 210
    invoke-direct {p1, p0, v1, p2, v0}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 211
    .line 212
    .line 213
    return-object p1

    .line 214
    nop

    .line 215
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Leb;->Z:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Lup;

    .line 7
    .line 8
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Leb;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    check-cast p1, Lup;

    .line 24
    .line 25
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 26
    .line 27
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Leb;

    .line 32
    .line 33
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0

    .line 40
    :pswitch_1
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 41
    .line 42
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    check-cast p0, Leb;

    .line 47
    .line 48
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 49
    .line 50
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    return-object p0

    .line 55
    :pswitch_2
    check-cast p1, Lup;

    .line 56
    .line 57
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 58
    .line 59
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    check-cast p0, Leb;

    .line 64
    .line 65
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 66
    .line 67
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    return-object p0

    .line 72
    :pswitch_3
    check-cast p1, Lup;

    .line 73
    .line 74
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 75
    .line 76
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    check-cast p0, Leb;

    .line 81
    .line 82
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 83
    .line 84
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    return-object p0

    .line 89
    :pswitch_4
    check-cast p1, Ldh;

    .line 90
    .line 91
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 92
    .line 93
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    check-cast p0, Leb;

    .line 98
    .line 99
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 100
    .line 101
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    return-object p0

    .line 106
    :pswitch_5
    check-cast p1, Lup;

    .line 107
    .line 108
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 109
    .line 110
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    check-cast p0, Leb;

    .line 115
    .line 116
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 117
    .line 118
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    return-object p0

    .line 123
    :pswitch_6
    check-cast p1, Lnp0;

    .line 124
    .line 125
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 126
    .line 127
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    check-cast p0, Leb;

    .line 132
    .line 133
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 134
    .line 135
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    return-object p0

    .line 140
    :pswitch_7
    check-cast p1, Lup;

    .line 141
    .line 142
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 143
    .line 144
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    check-cast p0, Leb;

    .line 149
    .line 150
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 151
    .line 152
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    return-object p0

    .line 157
    :pswitch_8
    check-cast p1, Lup;

    .line 158
    .line 159
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 160
    .line 161
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    check-cast p0, Leb;

    .line 166
    .line 167
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 168
    .line 169
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    move-result-object p0

    .line 173
    return-object p0

    .line 174
    :pswitch_9
    check-cast p1, Lau;

    .line 175
    .line 176
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 177
    .line 178
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    check-cast p0, Leb;

    .line 183
    .line 184
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 185
    .line 186
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    return-object p0

    .line 191
    :pswitch_a
    check-cast p1, Lr30;

    .line 192
    .line 193
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 194
    .line 195
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 196
    .line 197
    .line 198
    move-result-object p0

    .line 199
    check-cast p0, Leb;

    .line 200
    .line 201
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 202
    .line 203
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    return-object p0

    .line 208
    :pswitch_b
    check-cast p1, Lzx0;

    .line 209
    .line 210
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 211
    .line 212
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 213
    .line 214
    .line 215
    move-result-object p0

    .line 216
    check-cast p0, Leb;

    .line 217
    .line 218
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 219
    .line 220
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    return-object p0

    .line 225
    :pswitch_c
    check-cast p1, Lzx0;

    .line 226
    .line 227
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 228
    .line 229
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 230
    .line 231
    .line 232
    move-result-object p0

    .line 233
    check-cast p0, Leb;

    .line 234
    .line 235
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 236
    .line 237
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object p0

    .line 241
    return-object p0

    .line 242
    :pswitch_d
    check-cast p1, Lzx0;

    .line 243
    .line 244
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 245
    .line 246
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 247
    .line 248
    .line 249
    move-result-object p0

    .line 250
    check-cast p0, Leb;

    .line 251
    .line 252
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 253
    .line 254
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 255
    .line 256
    .line 257
    move-result-object p0

    .line 258
    return-object p0

    .line 259
    :pswitch_e
    check-cast p1, Lzx0;

    .line 260
    .line 261
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 262
    .line 263
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 264
    .line 265
    .line 266
    move-result-object p0

    .line 267
    check-cast p0, Leb;

    .line 268
    .line 269
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 270
    .line 271
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object p0

    .line 275
    return-object p0

    .line 276
    :pswitch_f
    check-cast p1, Lup;

    .line 277
    .line 278
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 279
    .line 280
    invoke-virtual {p0, p1, p2}, Leb;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 281
    .line 282
    .line 283
    move-result-object p0

    .line 284
    check-cast p0, Leb;

    .line 285
    .line 286
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 287
    .line 288
    invoke-virtual {p0, p1}, Leb;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 289
    .line 290
    .line 291
    move-result-object p0

    .line 292
    return-object p0

    .line 293
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 1
    iget v0, p0, Leb;->Z:I

    .line 2
    .line 3
    const/16 v1, 0x1c

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    const/4 v3, 0x0

    .line 7
    const/4 v4, 0x2

    .line 8
    const/4 v5, 0x1

    .line 9
    const/4 v6, 0x0

    .line 10
    packed-switch v0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    iget v1, p0, Leb;->a0:I

    .line 18
    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    if-ne v1, v5, :cond_0

    .line 22
    .line 23
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 28
    .line 29
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast p1, Lq30;

    .line 39
    .line 40
    new-instance v1, Ldb;

    .line 41
    .line 42
    iget-object v2, p0, Leb;->c0:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v2, Lkm1;

    .line 45
    .line 46
    const/4 v3, 0x4

    .line 47
    invoke-direct {v1, v3, v2}, Ldb;-><init>(ILjava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    iput v5, p0, Leb;->a0:I

    .line 51
    .line 52
    invoke-interface {p1, v1, p0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    if-ne p0, v0, :cond_2

    .line 57
    .line 58
    move-object v6, v0

    .line 59
    goto :goto_1

    .line 60
    :cond_2
    :goto_0
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 61
    .line 62
    :goto_1
    return-object v6

    .line 63
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    iget v1, p0, Leb;->a0:I

    .line 68
    .line 69
    if-eqz v1, :cond_4

    .line 70
    .line 71
    if-ne v1, v5, :cond_3

    .line 72
    .line 73
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 74
    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_3
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 78
    .line 79
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    goto :goto_3

    .line 83
    :cond_4
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 87
    .line 88
    check-cast p1, Ll90;

    .line 89
    .line 90
    iput v5, p0, Leb;->a0:I

    .line 91
    .line 92
    invoke-interface {p1, p0}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    if-ne p1, v0, :cond_5

    .line 97
    .line 98
    move-object v6, v0

    .line 99
    goto :goto_3

    .line 100
    :cond_5
    :goto_2
    check-cast p1, Lov;

    .line 101
    .line 102
    iget-object p0, p0, Leb;->c0:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast p0, Lzm;

    .line 105
    .line 106
    invoke-static {p1, p0}, Lh92;->b(Lov;Lzm;)V

    .line 107
    .line 108
    .line 109
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 110
    .line 111
    :goto_3
    return-object v6

    .line 112
    :pswitch_1
    iget-object v0, p0, Leb;->b0:Ljava/lang/Object;

    .line 113
    .line 114
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    iget v2, p0, Leb;->a0:I

    .line 119
    .line 120
    if-eqz v2, :cond_7

    .line 121
    .line 122
    if-ne v2, v5, :cond_6

    .line 123
    .line 124
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    goto :goto_4

    .line 128
    :cond_6
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 129
    .line 130
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 131
    .line 132
    .line 133
    goto :goto_5

    .line 134
    :cond_7
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 135
    .line 136
    .line 137
    iget-object p1, p0, Leb;->c0:Ljava/lang/Object;

    .line 138
    .line 139
    check-cast p1, Lr30;

    .line 140
    .line 141
    iput-object v6, p0, Leb;->b0:Ljava/lang/Object;

    .line 142
    .line 143
    iput v5, p0, Leb;->a0:I

    .line 144
    .line 145
    invoke-interface {p1, v0, p0}, Lr30;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    if-ne p0, v1, :cond_8

    .line 150
    .line 151
    move-object v6, v1

    .line 152
    goto :goto_5

    .line 153
    :cond_8
    :goto_4
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 154
    .line 155
    :goto_5
    return-object v6

    .line 156
    :pswitch_2
    iget-object v0, p0, Leb;->c0:Ljava/lang/Object;

    .line 157
    .line 158
    check-cast v0, Lx0;

    .line 159
    .line 160
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    iget v2, p0, Leb;->a0:I

    .line 165
    .line 166
    if-eqz v2, :cond_b

    .line 167
    .line 168
    if-eq v2, v5, :cond_a

    .line 169
    .line 170
    if-ne v2, v4, :cond_9

    .line 171
    .line 172
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 173
    .line 174
    .line 175
    goto :goto_8

    .line 176
    :cond_9
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 177
    .line 178
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    goto :goto_9

    .line 182
    :cond_a
    iget-object v2, p0, Leb;->b0:Ljava/lang/Object;

    .line 183
    .line 184
    check-cast v2, Leb;

    .line 185
    .line 186
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 187
    .line 188
    .line 189
    goto :goto_6

    .line 190
    :cond_b
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 191
    .line 192
    .line 193
    iget-object p1, v0, Lx0;->Z:Ljava/lang/Object;

    .line 194
    .line 195
    check-cast p1, Ld50;

    .line 196
    .line 197
    iget-object p1, p1, Ld50;->W:Ljava/lang/Object;

    .line 198
    .line 199
    check-cast p1, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 200
    .line 201
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    .line 202
    .line 203
    .line 204
    move-result p1

    .line 205
    if-lez p1, :cond_f

    .line 206
    .line 207
    :cond_c
    iget-object p1, v0, Lx0;->W:Ljava/lang/Object;

    .line 208
    .line 209
    check-cast p1, Lup;

    .line 210
    .line 211
    invoke-interface {p1}, Lup;->e()Lkp;

    .line 212
    .line 213
    .line 214
    move-result-object p1

    .line 215
    invoke-static {p1}, Lte2;->a(Lkp;)V

    .line 216
    .line 217
    .line 218
    iget-object p1, v0, Lx0;->X:Ljava/lang/Object;

    .line 219
    .line 220
    move-object v2, p1

    .line 221
    check-cast v2, Leb;

    .line 222
    .line 223
    iget-object p1, v0, Lx0;->Y:Ljava/lang/Object;

    .line 224
    .line 225
    check-cast p1, Lga;

    .line 226
    .line 227
    iput-object v2, p0, Leb;->b0:Ljava/lang/Object;

    .line 228
    .line 229
    iput v5, p0, Leb;->a0:I

    .line 230
    .line 231
    invoke-virtual {p1, p0}, Lga;->B(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 232
    .line 233
    .line 234
    move-result-object p1

    .line 235
    if-ne p1, v1, :cond_d

    .line 236
    .line 237
    goto :goto_7

    .line 238
    :cond_d
    :goto_6
    iput-object v6, p0, Leb;->b0:Ljava/lang/Object;

    .line 239
    .line 240
    iput v4, p0, Leb;->a0:I

    .line 241
    .line 242
    invoke-interface {v2, p1, p0}, Lz90;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 243
    .line 244
    .line 245
    move-result-object p1

    .line 246
    if-ne p1, v1, :cond_e

    .line 247
    .line 248
    :goto_7
    move-object v6, v1

    .line 249
    goto :goto_9

    .line 250
    :cond_e
    :goto_8
    iget-object p1, v0, Lx0;->Z:Ljava/lang/Object;

    .line 251
    .line 252
    check-cast p1, Ld50;

    .line 253
    .line 254
    iget-object p1, p1, Ld50;->W:Ljava/lang/Object;

    .line 255
    .line 256
    check-cast p1, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 257
    .line 258
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 259
    .line 260
    .line 261
    move-result p1

    .line 262
    if-nez p1, :cond_c

    .line 263
    .line 264
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 265
    .line 266
    goto :goto_9

    .line 267
    :cond_f
    const-string p0, "Check failed."

    .line 268
    .line 269
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 270
    .line 271
    .line 272
    :goto_9
    return-object v6

    .line 273
    :pswitch_3
    iget-object v0, p0, Leb;->c0:Ljava/lang/Object;

    .line 274
    .line 275
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v1

    .line 279
    iget v2, p0, Leb;->a0:I

    .line 280
    .line 281
    if-eqz v2, :cond_11

    .line 282
    .line 283
    if-ne v2, v5, :cond_10

    .line 284
    .line 285
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 286
    .line 287
    .line 288
    goto :goto_a

    .line 289
    :cond_10
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 290
    .line 291
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    goto :goto_b

    .line 295
    :cond_11
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 296
    .line 297
    .line 298
    const-string p1, "CXCP"

    .line 299
    .line 300
    new-instance v2, Ljava/lang/StringBuilder;

    .line 301
    .line 302
    const-string v3, "PruningProcessingQueue: Processing "

    .line 303
    .line 304
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 305
    .line 306
    .line 307
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 308
    .line 309
    .line 310
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 311
    .line 312
    .line 313
    move-result-object v2

    .line 314
    invoke-static {p1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 315
    .line 316
    .line 317
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 318
    .line 319
    check-cast p1, Lb4;

    .line 320
    .line 321
    iget-object p1, p1, Lb4;->X:Ljava/lang/Object;

    .line 322
    .line 323
    check-cast p1, Leb;

    .line 324
    .line 325
    iput v5, p0, Leb;->a0:I

    .line 326
    .line 327
    invoke-virtual {p1, v0, p0}, Leb;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 328
    .line 329
    .line 330
    move-result-object p0

    .line 331
    if-ne p0, v1, :cond_12

    .line 332
    .line 333
    move-object v6, v1

    .line 334
    goto :goto_b

    .line 335
    :cond_12
    :goto_a
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 336
    .line 337
    :goto_b
    return-object v6

    .line 338
    :pswitch_4
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    move-result-object v0

    .line 342
    iget v1, p0, Leb;->a0:I

    .line 343
    .line 344
    if-eqz v1, :cond_14

    .line 345
    .line 346
    if-ne v1, v5, :cond_13

    .line 347
    .line 348
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 349
    .line 350
    .line 351
    goto/16 :goto_d

    .line 352
    .line 353
    :cond_13
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 354
    .line 355
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 356
    .line 357
    .line 358
    goto/16 :goto_e

    .line 359
    .line 360
    :cond_14
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 361
    .line 362
    .line 363
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 364
    .line 365
    check-cast p1, Ldh;

    .line 366
    .line 367
    iget-object v1, p0, Leb;->c0:Ljava/lang/Object;

    .line 368
    .line 369
    check-cast v1, Lbz0;

    .line 370
    .line 371
    iput v5, p0, Leb;->a0:I

    .line 372
    .line 373
    instance-of v2, p1, Lm11;

    .line 374
    .line 375
    if-eqz v2, :cond_16

    .line 376
    .line 377
    check-cast p1, Lm11;

    .line 378
    .line 379
    invoke-virtual {v1, p1, p0}, Lbz0;->h(Lm11;Lap;)Ljava/lang/Object;

    .line 380
    .line 381
    .line 382
    move-result-object p0

    .line 383
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 384
    .line 385
    .line 386
    move-result-object p1

    .line 387
    if-ne p0, p1, :cond_15

    .line 388
    .line 389
    goto :goto_c

    .line 390
    :cond_15
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 391
    .line 392
    goto :goto_c

    .line 393
    :cond_16
    instance-of v2, p1, Lf11;

    .line 394
    .line 395
    if-eqz v2, :cond_18

    .line 396
    .line 397
    check-cast p1, Lf11;

    .line 398
    .line 399
    invoke-virtual {v1, p1, p0}, Lbz0;->e(Lf11;Lap;)Ljava/lang/Object;

    .line 400
    .line 401
    .line 402
    move-result-object p0

    .line 403
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 404
    .line 405
    .line 406
    move-result-object p1

    .line 407
    if-ne p0, p1, :cond_17

    .line 408
    .line 409
    goto :goto_c

    .line 410
    :cond_17
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 411
    .line 412
    goto :goto_c

    .line 413
    :cond_18
    instance-of v2, p1, Lh11;

    .line 414
    .line 415
    if-eqz v2, :cond_1a

    .line 416
    .line 417
    check-cast p1, Lh11;

    .line 418
    .line 419
    invoke-virtual {v1, p1, p0}, Lbz0;->g(Lh11;Lap;)Ljava/lang/Object;

    .line 420
    .line 421
    .line 422
    move-result-object p0

    .line 423
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 424
    .line 425
    .line 426
    move-result-object p1

    .line 427
    if-ne p0, p1, :cond_19

    .line 428
    .line 429
    goto :goto_c

    .line 430
    :cond_19
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 431
    .line 432
    goto :goto_c

    .line 433
    :cond_1a
    instance-of v2, p1, Lg11;

    .line 434
    .line 435
    if-eqz v2, :cond_1d

    .line 436
    .line 437
    check-cast p1, Lg11;

    .line 438
    .line 439
    invoke-virtual {v1, p1, p0}, Lbz0;->f(Lg11;Lap;)Ljava/lang/Object;

    .line 440
    .line 441
    .line 442
    move-result-object p0

    .line 443
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 444
    .line 445
    .line 446
    move-result-object p1

    .line 447
    if-ne p0, p1, :cond_1b

    .line 448
    .line 449
    goto :goto_c

    .line 450
    :cond_1b
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 451
    .line 452
    :goto_c
    if-ne p0, v0, :cond_1c

    .line 453
    .line 454
    move-object v6, v0

    .line 455
    goto :goto_e

    .line 456
    :cond_1c
    :goto_d
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 457
    .line 458
    goto :goto_e

    .line 459
    :cond_1d
    invoke-static {}, Lb5;->m()V

    .line 460
    .line 461
    .line 462
    :goto_e
    return-object v6

    .line 463
    :pswitch_5
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 464
    .line 465
    .line 466
    move-result-object v0

    .line 467
    iget v1, p0, Leb;->a0:I

    .line 468
    .line 469
    if-eqz v1, :cond_1f

    .line 470
    .line 471
    if-ne v1, v5, :cond_1e

    .line 472
    .line 473
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 474
    .line 475
    .line 476
    goto :goto_f

    .line 477
    :cond_1e
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 478
    .line 479
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 480
    .line 481
    .line 482
    goto/16 :goto_13

    .line 483
    .line 484
    :cond_1f
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 485
    .line 486
    .line 487
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 488
    .line 489
    check-cast p1, Lo4;

    .line 490
    .line 491
    iget-object p1, p1, Lo4;->X:Ljava/lang/Object;

    .line 492
    .line 493
    check-cast p1, Ljg;

    .line 494
    .line 495
    iget-object v1, p0, Leb;->c0:Ljava/lang/Object;

    .line 496
    .line 497
    check-cast v1, Lgf;

    .line 498
    .line 499
    iget-object v1, v1, Lgf;->a:Lbf;

    .line 500
    .line 501
    iput v5, p0, Leb;->a0:I

    .line 502
    .line 503
    iget-object v2, p1, Ljg;->c:Ljava/lang/Object;

    .line 504
    .line 505
    monitor-enter v2

    .line 506
    :try_start_0
    iget-boolean v7, p1, Ljg;->d:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 507
    .line 508
    if-nez v7, :cond_28

    .line 509
    .line 510
    iget-object p1, p1, Ljg;->a:Lgt;

    .line 511
    .line 512
    :try_start_1
    iget-object p1, p1, Lgt;->w:Lky0;

    .line 513
    .line 514
    invoke-interface {p1}, Lly0;->get()Ljava/lang/Object;

    .line 515
    .line 516
    .line 517
    move-result-object p1

    .line 518
    check-cast p1, Lhd;

    .line 519
    .line 520
    iget-object p1, p1, Lhd;->d:Lmb;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 521
    .line 522
    monitor-exit v2

    .line 523
    if-eqz p1, :cond_27

    .line 524
    .line 525
    invoke-virtual {p1, v1, p0}, Lmb;->a(Lbf;Lap;)Ljava/lang/Object;

    .line 526
    .line 527
    .line 528
    move-result-object p1

    .line 529
    if-ne p1, v0, :cond_20

    .line 530
    .line 531
    move-object v6, v0

    .line 532
    goto/16 :goto_13

    .line 533
    .line 534
    :cond_20
    :goto_f
    iget-object p0, p0, Leb;->c0:Ljava/lang/Object;

    .line 535
    .line 536
    check-cast p0, Lgf;

    .line 537
    .line 538
    check-cast p1, Ljo;

    .line 539
    .line 540
    iget v0, p1, Ljo;->a:I

    .line 541
    .line 542
    const-string v1, "CXCP"

    .line 543
    .line 544
    invoke-static {v1}, Lnf2;->e(Ljava/lang/String;)Z

    .line 545
    .line 546
    .line 547
    move-result v1

    .line 548
    if-eqz v1, :cond_25

    .line 549
    .line 550
    const-string v1, "CXCP"

    .line 551
    .line 552
    iget-object v2, p0, Lgf;->a:Lbf;

    .line 553
    .line 554
    iget-object v2, v2, Lbf;->b:Ljava/util/List;

    .line 555
    .line 556
    new-instance v6, Ljava/util/ArrayList;

    .line 557
    .line 558
    invoke-static {v2}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 559
    .line 560
    .line 561
    move-result v7

    .line 562
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 563
    .line 564
    .line 565
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 566
    .line 567
    .line 568
    move-result-object v2

    .line 569
    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 570
    .line 571
    .line 572
    move-result v7

    .line 573
    if-eqz v7, :cond_22

    .line 574
    .line 575
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 576
    .line 577
    .line 578
    move-result-object v7

    .line 579
    check-cast v7, Lbi;

    .line 580
    .line 581
    iget-object v7, v7, Lbi;->a:Ljava/util/List;

    .line 582
    .line 583
    new-instance v8, Ljava/util/ArrayList;

    .line 584
    .line 585
    invoke-static {v7}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 586
    .line 587
    .line 588
    move-result v9

    .line 589
    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    .line 590
    .line 591
    .line 592
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 593
    .line 594
    .line 595
    move-result-object v7

    .line 596
    :goto_11
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 597
    .line 598
    .line 599
    move-result v9

    .line 600
    if-eqz v9, :cond_21

    .line 601
    .line 602
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 603
    .line 604
    .line 605
    move-result-object v9

    .line 606
    check-cast v9, Lvu0;

    .line 607
    .line 608
    new-instance v10, Ljava/lang/StringBuilder;

    .line 609
    .line 610
    const-string v11, "size="

    .line 611
    .line 612
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 613
    .line 614
    .line 615
    iget-object v11, v9, Lvu0;->a:Landroid/util/Size;

    .line 616
    .line 617
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 618
    .line 619
    .line 620
    const-string v11, ", format="

    .line 621
    .line 622
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 623
    .line 624
    .line 625
    iget v11, v9, Lvu0;->b:I

    .line 626
    .line 627
    invoke-static {v11}, Ljc1;->b(I)Ljava/lang/String;

    .line 628
    .line 629
    .line 630
    move-result-object v11

    .line 631
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 632
    .line 633
    .line 634
    const-string v11, ", dynamicRangeProfile"

    .line 635
    .line 636
    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 637
    .line 638
    .line 639
    iget-object v9, v9, Lvu0;->e:Lwu0;

    .line 640
    .line 641
    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 642
    .line 643
    .line 644
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 645
    .line 646
    .line 647
    move-result-object v9

    .line 648
    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 649
    .line 650
    .line 651
    goto :goto_11

    .line 652
    :cond_21
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 653
    .line 654
    .line 655
    goto :goto_10

    .line 656
    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    .line 657
    .line 658
    const-string v7, "FeatureCombinationQueryImpl#isSupported: result = "

    .line 659
    .line 660
    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 661
    .line 662
    .line 663
    if-ne v0, v5, :cond_23

    .line 664
    .line 665
    const-string v0, "SUPPORTED"

    .line 666
    .line 667
    goto :goto_12

    .line 668
    :cond_23
    if-ne v0, v4, :cond_24

    .line 669
    .line 670
    const-string v0, "UNSUPPORTED"

    .line 671
    .line 672
    goto :goto_12

    .line 673
    :cond_24
    const-string v0, "UNKNOWN"

    .line 674
    .line 675
    :goto_12
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 676
    .line 677
    .line 678
    const-string v0, " for sessionParameters = "

    .line 679
    .line 680
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 681
    .line 682
    .line 683
    iget-object p0, p0, Lgf;->a:Lbf;

    .line 684
    .line 685
    iget-object p0, p0, Lbf;->g:Ljava/util/Map;

    .line 686
    .line 687
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 688
    .line 689
    .line 690
    const-string p0, " and streams = "

    .line 691
    .line 692
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 693
    .line 694
    .line 695
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 696
    .line 697
    .line 698
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 699
    .line 700
    .line 701
    move-result-object p0

    .line 702
    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 703
    .line 704
    .line 705
    :cond_25
    iget p0, p1, Ljo;->a:I

    .line 706
    .line 707
    if-ne p0, v5, :cond_26

    .line 708
    .line 709
    move v3, v5

    .line 710
    :cond_26
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 711
    .line 712
    .line 713
    move-result-object v6

    .line 714
    goto :goto_13

    .line 715
    :cond_27
    const-string p0, "Required value was null."

    .line 716
    .line 717
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 718
    .line 719
    .line 720
    :goto_13
    return-object v6

    .line 721
    :catchall_0
    move-exception p0

    .line 722
    goto :goto_14

    .line 723
    :cond_28
    :try_start_2
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 724
    .line 725
    const-string p1, "Check failed."

    .line 726
    .line 727
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 728
    .line 729
    .line 730
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 731
    :goto_14
    monitor-exit v2

    .line 732
    throw p0

    .line 733
    :pswitch_6
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 734
    .line 735
    .line 736
    move-result-object v0

    .line 737
    iget v1, p0, Leb;->a0:I

    .line 738
    .line 739
    if-eqz v1, :cond_2a

    .line 740
    .line 741
    if-ne v1, v5, :cond_29

    .line 742
    .line 743
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 744
    .line 745
    .line 746
    goto :goto_15

    .line 747
    :cond_29
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 748
    .line 749
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 750
    .line 751
    .line 752
    goto :goto_16

    .line 753
    :cond_2a
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 754
    .line 755
    .line 756
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 757
    .line 758
    check-cast p1, Lnp0;

    .line 759
    .line 760
    iget-object v1, p0, Leb;->c0:Ljava/lang/Object;

    .line 761
    .line 762
    check-cast v1, Lru;

    .line 763
    .line 764
    iput v5, p0, Leb;->a0:I

    .line 765
    .line 766
    invoke-virtual {v1, p1, p0}, Lru;->c(Lnp0;Lap;)Ljava/lang/Object;

    .line 767
    .line 768
    .line 769
    move-result-object p0

    .line 770
    if-ne p0, v0, :cond_2b

    .line 771
    .line 772
    move-object v6, v0

    .line 773
    goto :goto_16

    .line 774
    :cond_2b
    :goto_15
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 775
    .line 776
    :goto_16
    return-object v6

    .line 777
    :pswitch_7
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 778
    .line 779
    .line 780
    move-result-object v0

    .line 781
    iget v1, p0, Leb;->a0:I

    .line 782
    .line 783
    if-eqz v1, :cond_2d

    .line 784
    .line 785
    if-ne v1, v5, :cond_2c

    .line 786
    .line 787
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 788
    .line 789
    .line 790
    goto :goto_17

    .line 791
    :cond_2c
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 792
    .line 793
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 794
    .line 795
    .line 796
    move-object p1, v6

    .line 797
    goto :goto_17

    .line 798
    :cond_2d
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 799
    .line 800
    .line 801
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 802
    .line 803
    check-cast p1, Lz90;

    .line 804
    .line 805
    iget-object v1, p0, Leb;->c0:Ljava/lang/Object;

    .line 806
    .line 807
    check-cast v1, Lst;

    .line 808
    .line 809
    iget-object v1, v1, Lst;->b:Ljava/lang/Object;

    .line 810
    .line 811
    iput v5, p0, Leb;->a0:I

    .line 812
    .line 813
    invoke-interface {p1, v1, p0}, Lz90;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 814
    .line 815
    .line 816
    move-result-object p1

    .line 817
    if-ne p1, v0, :cond_2e

    .line 818
    .line 819
    move-object p1, v0

    .line 820
    :cond_2e
    :goto_17
    return-object p1

    .line 821
    :pswitch_8
    iget-object v0, p0, Leb;->c0:Ljava/lang/Object;

    .line 822
    .line 823
    check-cast v0, Lnp0;

    .line 824
    .line 825
    iget-object v1, p0, Leb;->b0:Ljava/lang/Object;

    .line 826
    .line 827
    check-cast v1, Lru;

    .line 828
    .line 829
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 830
    .line 831
    .line 832
    move-result-object v3

    .line 833
    iget v7, p0, Leb;->a0:I

    .line 834
    .line 835
    if-eqz v7, :cond_32

    .line 836
    .line 837
    if-eq v7, v5, :cond_2f

    .line 838
    .line 839
    if-eq v7, v4, :cond_31

    .line 840
    .line 841
    if-ne v7, v2, :cond_30

    .line 842
    .line 843
    :cond_2f
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 844
    .line 845
    .line 846
    goto/16 :goto_1c

    .line 847
    .line 848
    :cond_30
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 849
    .line 850
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 851
    .line 852
    .line 853
    :goto_18
    move-object p1, v6

    .line 854
    goto/16 :goto_1c

    .line 855
    .line 856
    :cond_31
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 857
    .line 858
    .line 859
    goto :goto_1a

    .line 860
    :cond_32
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 861
    .line 862
    .line 863
    iget-object p1, v1, Lru;->b0:Lmr1;

    .line 864
    .line 865
    invoke-virtual {p1}, Lmr1;->D()Lqb1;

    .line 866
    .line 867
    .line 868
    move-result-object p1

    .line 869
    instance-of v7, p1, Lst;

    .line 870
    .line 871
    if-eqz v7, :cond_33

    .line 872
    .line 873
    iget-object p1, v0, Lnp0;->a:Lz90;

    .line 874
    .line 875
    iget-object v0, v0, Lnp0;->d:Lkp;

    .line 876
    .line 877
    iput v5, p0, Leb;->a0:I

    .line 878
    .line 879
    invoke-virtual {v1}, Lru;->b()Lfa1;

    .line 880
    .line 881
    .line 882
    move-result-object v2

    .line 883
    new-instance v4, Lou;

    .line 884
    .line 885
    invoke-direct {v4, v1, v0, p1, v6}, Lou;-><init>(Lru;Lkp;Lz90;Lkotlin/coroutines/Continuation;)V

    .line 886
    .line 887
    .line 888
    invoke-virtual {v2, v4, p0}, Lfa1;->b(Ll90;Lap;)Ljava/lang/Object;

    .line 889
    .line 890
    .line 891
    move-result-object p1

    .line 892
    if-ne p1, v3, :cond_39

    .line 893
    .line 894
    goto :goto_1b

    .line 895
    :cond_33
    instance-of v5, p1, Lc01;

    .line 896
    .line 897
    if-nez v5, :cond_37

    .line 898
    .line 899
    instance-of v5, p1, Ldi1;

    .line 900
    .line 901
    if-eqz v5, :cond_34

    .line 902
    .line 903
    goto :goto_19

    .line 904
    :cond_34
    instance-of p0, p1, Ll30;

    .line 905
    .line 906
    if-nez p0, :cond_36

    .line 907
    .line 908
    instance-of p0, p1, Lxs0;

    .line 909
    .line 910
    if-eqz p0, :cond_35

    .line 911
    .line 912
    const-string p0, "This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542"

    .line 913
    .line 914
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 915
    .line 916
    .line 917
    goto :goto_18

    .line 918
    :cond_35
    invoke-static {}, Lb5;->m()V

    .line 919
    .line 920
    .line 921
    goto :goto_18

    .line 922
    :cond_36
    check-cast p1, Ll30;

    .line 923
    .line 924
    iget-object p0, p1, Ll30;->b:Ljava/lang/Throwable;

    .line 925
    .line 926
    throw p0

    .line 927
    :cond_37
    :goto_19
    iget-object v5, v0, Lnp0;->c:Lqb1;

    .line 928
    .line 929
    if-ne p1, v5, :cond_3a

    .line 930
    .line 931
    iput v4, p0, Leb;->a0:I

    .line 932
    .line 933
    invoke-virtual {v1, p0}, Lru;->e(Lap;)Ljava/lang/Object;

    .line 934
    .line 935
    .line 936
    move-result-object p1

    .line 937
    if-ne p1, v3, :cond_38

    .line 938
    .line 939
    goto :goto_1b

    .line 940
    :cond_38
    :goto_1a
    iget-object p1, v0, Lnp0;->a:Lz90;

    .line 941
    .line 942
    iget-object v0, v0, Lnp0;->d:Lkp;

    .line 943
    .line 944
    iput v2, p0, Leb;->a0:I

    .line 945
    .line 946
    invoke-virtual {v1}, Lru;->b()Lfa1;

    .line 947
    .line 948
    .line 949
    move-result-object v2

    .line 950
    new-instance v4, Lou;

    .line 951
    .line 952
    invoke-direct {v4, v1, v0, p1, v6}, Lou;-><init>(Lru;Lkp;Lz90;Lkotlin/coroutines/Continuation;)V

    .line 953
    .line 954
    .line 955
    invoke-virtual {v2, v4, p0}, Lfa1;->b(Ll90;Lap;)Ljava/lang/Object;

    .line 956
    .line 957
    .line 958
    move-result-object p1

    .line 959
    if-ne p1, v3, :cond_39

    .line 960
    .line 961
    :goto_1b
    move-object p1, v3

    .line 962
    :cond_39
    :goto_1c
    return-object p1

    .line 963
    :cond_3a
    check-cast p1, Lc01;

    .line 964
    .line 965
    iget-object p0, p1, Lc01;->b:Ljava/lang/Throwable;

    .line 966
    .line 967
    throw p0

    .line 968
    :pswitch_9
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 969
    .line 970
    .line 971
    move-result-object v0

    .line 972
    iget v1, p0, Leb;->a0:I

    .line 973
    .line 974
    if-eqz v1, :cond_3c

    .line 975
    .line 976
    if-ne v1, v5, :cond_3b

    .line 977
    .line 978
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 979
    .line 980
    .line 981
    goto :goto_1d

    .line 982
    :cond_3b
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 983
    .line 984
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 985
    .line 986
    .line 987
    goto :goto_1e

    .line 988
    :cond_3c
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 989
    .line 990
    .line 991
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 992
    .line 993
    check-cast p1, Lau;

    .line 994
    .line 995
    sget-object v1, Lis0;->a:Lmo2;

    .line 996
    .line 997
    iget-object v2, p0, Leb;->c0:Ljava/lang/Object;

    .line 998
    .line 999
    check-cast v2, Ljava/util/List;

    .line 1000
    .line 1001
    iput v5, p0, Leb;->a0:I

    .line 1002
    .line 1003
    invoke-virtual {v1, v2, p1, p0}, Lmo2;->k(Ljava/util/List;Lau;Lap;)Ljava/lang/Object;

    .line 1004
    .line 1005
    .line 1006
    move-result-object p0

    .line 1007
    if-ne p0, v0, :cond_3d

    .line 1008
    .line 1009
    move-object v6, v0

    .line 1010
    goto :goto_1e

    .line 1011
    :cond_3d
    :goto_1d
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1012
    .line 1013
    :goto_1e
    return-object v6

    .line 1014
    :pswitch_a
    iget-object v0, p0, Leb;->b0:Ljava/lang/Object;

    .line 1015
    .line 1016
    check-cast v0, Lr30;

    .line 1017
    .line 1018
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v1

    .line 1022
    iget v2, p0, Leb;->a0:I

    .line 1023
    .line 1024
    if-eqz v2, :cond_3f

    .line 1025
    .line 1026
    if-ne v2, v5, :cond_3e

    .line 1027
    .line 1028
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1029
    .line 1030
    .line 1031
    goto :goto_1f

    .line 1032
    :cond_3e
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1033
    .line 1034
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 1035
    .line 1036
    .line 1037
    goto :goto_20

    .line 1038
    :cond_3f
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1039
    .line 1040
    .line 1041
    iget-object p1, p0, Leb;->c0:Ljava/lang/Object;

    .line 1042
    .line 1043
    check-cast p1, Lok;

    .line 1044
    .line 1045
    iput-object v6, p0, Leb;->b0:Ljava/lang/Object;

    .line 1046
    .line 1047
    iput v5, p0, Leb;->a0:I

    .line 1048
    .line 1049
    invoke-virtual {p1, v0, p0}, Lok;->d(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1050
    .line 1051
    .line 1052
    move-result-object p0

    .line 1053
    if-ne p0, v1, :cond_40

    .line 1054
    .line 1055
    move-object v6, v1

    .line 1056
    goto :goto_20

    .line 1057
    :cond_40
    :goto_1f
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1058
    .line 1059
    :goto_20
    return-object v6

    .line 1060
    :pswitch_b
    iget-object v0, p0, Leb;->b0:Ljava/lang/Object;

    .line 1061
    .line 1062
    check-cast v0, Lzx0;

    .line 1063
    .line 1064
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v1

    .line 1068
    iget v2, p0, Leb;->a0:I

    .line 1069
    .line 1070
    if-eqz v2, :cond_42

    .line 1071
    .line 1072
    if-ne v2, v5, :cond_41

    .line 1073
    .line 1074
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1075
    .line 1076
    .line 1077
    goto :goto_21

    .line 1078
    :cond_41
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1079
    .line 1080
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 1081
    .line 1082
    .line 1083
    goto :goto_22

    .line 1084
    :cond_42
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1085
    .line 1086
    .line 1087
    iget-object p1, p0, Leb;->c0:Ljava/lang/Object;

    .line 1088
    .line 1089
    check-cast p1, Lmk;

    .line 1090
    .line 1091
    iput-object v6, p0, Leb;->b0:Ljava/lang/Object;

    .line 1092
    .line 1093
    iput v5, p0, Leb;->a0:I

    .line 1094
    .line 1095
    invoke-virtual {p1, v0, p0}, Lmk;->a(Lzx0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1096
    .line 1097
    .line 1098
    move-result-object p0

    .line 1099
    if-ne p0, v1, :cond_43

    .line 1100
    .line 1101
    move-object v6, v1

    .line 1102
    goto :goto_22

    .line 1103
    :cond_43
    :goto_21
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1104
    .line 1105
    :goto_22
    return-object v6

    .line 1106
    :pswitch_c
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v0

    .line 1110
    iget v1, p0, Leb;->a0:I

    .line 1111
    .line 1112
    if-eqz v1, :cond_45

    .line 1113
    .line 1114
    if-ne v1, v5, :cond_44

    .line 1115
    .line 1116
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1117
    .line 1118
    .line 1119
    goto :goto_24

    .line 1120
    :cond_44
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1121
    .line 1122
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 1123
    .line 1124
    .line 1125
    goto :goto_25

    .line 1126
    :cond_45
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1127
    .line 1128
    .line 1129
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 1130
    .line 1131
    check-cast p1, Lzx0;

    .line 1132
    .line 1133
    new-instance v1, Lgc;

    .line 1134
    .line 1135
    iget-object v3, p0, Leb;->c0:Ljava/lang/Object;

    .line 1136
    .line 1137
    check-cast v3, Ltc;

    .line 1138
    .line 1139
    invoke-direct {v1, v3, p1}, Lgc;-><init>(Ltc;Lzx0;)V

    .line 1140
    .line 1141
    .line 1142
    iget-object v3, p0, Leb;->c0:Ljava/lang/Object;

    .line 1143
    .line 1144
    check-cast v3, Ltc;

    .line 1145
    .line 1146
    iget-object v3, v3, Ltc;->a:Lly0;

    .line 1147
    .line 1148
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 1149
    .line 1150
    .line 1151
    move-result-object v3

    .line 1152
    check-cast v3, Landroid/hardware/camera2/CameraManager;

    .line 1153
    .line 1154
    iget-object v4, p0, Leb;->c0:Ljava/lang/Object;

    .line 1155
    .line 1156
    check-cast v4, Ltc;

    .line 1157
    .line 1158
    iget-object v4, v4, Ltc;->b:Log1;

    .line 1159
    .line 1160
    invoke-virtual {v4}, Log1;->a()Landroid/os/Handler;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v4

    .line 1164
    invoke-virtual {v3, v1, v4}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    .line 1165
    .line 1166
    .line 1167
    iget-object v4, p0, Leb;->c0:Ljava/lang/Object;

    .line 1168
    .line 1169
    check-cast v4, Ltc;

    .line 1170
    .line 1171
    iget-object v6, v4, Ltc;->f:Ljava/lang/Object;

    .line 1172
    .line 1173
    monitor-enter v6

    .line 1174
    :try_start_3
    iget-object v4, v4, Ltc;->g:Ljava/util/ArrayList;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 1175
    .line 1176
    monitor-exit v6

    .line 1177
    iget-object v6, p0, Leb;->c0:Ljava/lang/Object;

    .line 1178
    .line 1179
    check-cast v6, Ltc;

    .line 1180
    .line 1181
    if-eqz v4, :cond_46

    .line 1182
    .line 1183
    invoke-static {p1, v4}, Ltc;->e(Lzx0;Ljava/util/ArrayList;)V

    .line 1184
    .line 1185
    .line 1186
    goto :goto_23

    .line 1187
    :cond_46
    invoke-virtual {v6}, Ltc;->d()Ljava/util/ArrayList;

    .line 1188
    .line 1189
    .line 1190
    move-result-object v4

    .line 1191
    if-eqz v4, :cond_47

    .line 1192
    .line 1193
    invoke-static {p1, v4}, Ltc;->e(Lzx0;Ljava/util/ArrayList;)V

    .line 1194
    .line 1195
    .line 1196
    :cond_47
    :goto_23
    new-instance v4, Ld1;

    .line 1197
    .line 1198
    invoke-direct {v4, v2, v3, v1}, Ld1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1199
    .line 1200
    .line 1201
    iput v5, p0, Leb;->a0:I

    .line 1202
    .line 1203
    invoke-static {p1, v4, p0}, Lpg2;->a(Lzx0;Lj90;Lap;)Ljava/lang/Object;

    .line 1204
    .line 1205
    .line 1206
    move-result-object p0

    .line 1207
    if-ne p0, v0, :cond_48

    .line 1208
    .line 1209
    move-object v6, v0

    .line 1210
    goto :goto_25

    .line 1211
    :cond_48
    :goto_24
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1212
    .line 1213
    :goto_25
    return-object v6

    .line 1214
    :catchall_1
    move-exception p0

    .line 1215
    monitor-exit v6

    .line 1216
    throw p0

    .line 1217
    :pswitch_d
    iget-object v0, p0, Leb;->c0:Ljava/lang/Object;

    .line 1218
    .line 1219
    check-cast v0, Lhc;

    .line 1220
    .line 1221
    iget-object v2, v0, Lhc;->V:Log1;

    .line 1222
    .line 1223
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1224
    .line 1225
    .line 1226
    move-result-object v3

    .line 1227
    iget v7, p0, Leb;->a0:I

    .line 1228
    .line 1229
    if-eqz v7, :cond_4a

    .line 1230
    .line 1231
    if-ne v7, v5, :cond_49

    .line 1232
    .line 1233
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1234
    .line 1235
    .line 1236
    goto :goto_27

    .line 1237
    :cond_49
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1238
    .line 1239
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 1240
    .line 1241
    .line 1242
    goto :goto_28

    .line 1243
    :cond_4a
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1244
    .line 1245
    .line 1246
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 1247
    .line 1248
    check-cast p1, Lzx0;

    .line 1249
    .line 1250
    new-instance v6, Lgc;

    .line 1251
    .line 1252
    invoke-direct {v6, p1, v0}, Lgc;-><init>(Lzx0;Lhc;)V

    .line 1253
    .line 1254
    .line 1255
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1256
    .line 1257
    iget-object v8, v0, Lhc;->X:Landroid/hardware/camera2/CameraManager;

    .line 1258
    .line 1259
    if-lt v7, v1, :cond_4b

    .line 1260
    .line 1261
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1262
    .line 1263
    .line 1264
    iget-object v1, v2, Log1;->e:Ljava/util/concurrent/Executor;

    .line 1265
    .line 1266
    invoke-static {v8, v1, v6}, Lf0;->p(Landroid/hardware/camera2/CameraManager;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    .line 1267
    .line 1268
    .line 1269
    goto :goto_26

    .line 1270
    :cond_4b
    invoke-virtual {v2}, Log1;->a()Landroid/os/Handler;

    .line 1271
    .line 1272
    .line 1273
    move-result-object v1

    .line 1274
    invoke-virtual {v8, v6, v1}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    .line 1275
    .line 1276
    .line 1277
    :goto_26
    new-instance v1, Ld1;

    .line 1278
    .line 1279
    invoke-direct {v1, v4, v0, v6}, Ld1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1280
    .line 1281
    .line 1282
    iput v5, p0, Leb;->a0:I

    .line 1283
    .line 1284
    invoke-static {p1, v1, p0}, Lpg2;->a(Lzx0;Lj90;Lap;)Ljava/lang/Object;

    .line 1285
    .line 1286
    .line 1287
    move-result-object p0

    .line 1288
    if-ne p0, v3, :cond_4c

    .line 1289
    .line 1290
    move-object v6, v3

    .line 1291
    goto :goto_28

    .line 1292
    :cond_4c
    :goto_27
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1293
    .line 1294
    :goto_28
    return-object v6

    .line 1295
    :pswitch_e
    iget-object v0, p0, Leb;->c0:Ljava/lang/Object;

    .line 1296
    .line 1297
    check-cast v0, Lx0;

    .line 1298
    .line 1299
    iget-object v2, v0, Lx0;->X:Ljava/lang/Object;

    .line 1300
    .line 1301
    check-cast v2, Log1;

    .line 1302
    .line 1303
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1304
    .line 1305
    .line 1306
    move-result-object v3

    .line 1307
    iget v4, p0, Leb;->a0:I

    .line 1308
    .line 1309
    if-eqz v4, :cond_4e

    .line 1310
    .line 1311
    if-ne v4, v5, :cond_4d

    .line 1312
    .line 1313
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1314
    .line 1315
    .line 1316
    goto :goto_2a

    .line 1317
    :cond_4d
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1318
    .line 1319
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 1320
    .line 1321
    .line 1322
    goto :goto_2b

    .line 1323
    :cond_4e
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1324
    .line 1325
    .line 1326
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 1327
    .line 1328
    check-cast p1, Lzx0;

    .line 1329
    .line 1330
    new-instance v4, Lnb;

    .line 1331
    .line 1332
    invoke-direct {v4, p1}, Lnb;-><init>(Lzx0;)V

    .line 1333
    .line 1334
    .line 1335
    iget-object v0, v0, Lx0;->W:Ljava/lang/Object;

    .line 1336
    .line 1337
    check-cast v0, Lly0;

    .line 1338
    .line 1339
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1340
    .line 1341
    .line 1342
    move-result-object v0

    .line 1343
    check-cast v0, Landroid/hardware/camera2/CameraManager;

    .line 1344
    .line 1345
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1346
    .line 1347
    if-lt v6, v1, :cond_4f

    .line 1348
    .line 1349
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1350
    .line 1351
    .line 1352
    iget-object v1, v2, Log1;->h:Lcf1;

    .line 1353
    .line 1354
    invoke-virtual {v1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 1355
    .line 1356
    .line 1357
    move-result-object v1

    .line 1358
    check-cast v1, Ljava/util/concurrent/Executor;

    .line 1359
    .line 1360
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1361
    .line 1362
    .line 1363
    invoke-static {v0, v1, v4}, Lf0;->p(Landroid/hardware/camera2/CameraManager;Ljava/util/concurrent/Executor;Landroid/hardware/camera2/CameraManager$AvailabilityCallback;)V

    .line 1364
    .line 1365
    .line 1366
    goto :goto_29

    .line 1367
    :cond_4f
    invoke-virtual {v2}, Log1;->a()Landroid/os/Handler;

    .line 1368
    .line 1369
    .line 1370
    move-result-object v1

    .line 1371
    invoke-virtual {v0, v4, v1}, Landroid/hardware/camera2/CameraManager;->registerAvailabilityCallback(Landroid/hardware/camera2/CameraManager$AvailabilityCallback;Landroid/os/Handler;)V

    .line 1372
    .line 1373
    .line 1374
    :goto_29
    new-instance v1, Ld1;

    .line 1375
    .line 1376
    invoke-direct {v1, v5, v0, v4}, Ld1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 1377
    .line 1378
    .line 1379
    iput v5, p0, Leb;->a0:I

    .line 1380
    .line 1381
    invoke-static {p1, v1, p0}, Lpg2;->a(Lzx0;Lj90;Lap;)Ljava/lang/Object;

    .line 1382
    .line 1383
    .line 1384
    move-result-object p0

    .line 1385
    if-ne p0, v3, :cond_50

    .line 1386
    .line 1387
    move-object v6, v3

    .line 1388
    goto :goto_2b

    .line 1389
    :cond_50
    :goto_2a
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1390
    .line 1391
    :goto_2b
    return-object v6

    .line 1392
    :pswitch_f
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1393
    .line 1394
    .line 1395
    move-result-object v0

    .line 1396
    iget v1, p0, Leb;->a0:I

    .line 1397
    .line 1398
    if-eqz v1, :cond_52

    .line 1399
    .line 1400
    if-ne v1, v5, :cond_51

    .line 1401
    .line 1402
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1403
    .line 1404
    .line 1405
    goto :goto_2c

    .line 1406
    :cond_51
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1407
    .line 1408
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 1409
    .line 1410
    .line 1411
    goto :goto_2d

    .line 1412
    :cond_52
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1413
    .line 1414
    .line 1415
    iget-object p1, p0, Leb;->b0:Ljava/lang/Object;

    .line 1416
    .line 1417
    check-cast p1, Lq30;

    .line 1418
    .line 1419
    new-instance v1, Ldb;

    .line 1420
    .line 1421
    iget-object v2, p0, Leb;->c0:Ljava/lang/Object;

    .line 1422
    .line 1423
    check-cast v2, Lpo;

    .line 1424
    .line 1425
    invoke-direct {v1, v3, v2}, Ldb;-><init>(ILjava/lang/Object;)V

    .line 1426
    .line 1427
    .line 1428
    iput v5, p0, Leb;->a0:I

    .line 1429
    .line 1430
    invoke-interface {p1, v1, p0}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1431
    .line 1432
    .line 1433
    move-result-object p0

    .line 1434
    if-ne p0, v0, :cond_53

    .line 1435
    .line 1436
    move-object v6, v0

    .line 1437
    goto :goto_2d

    .line 1438
    :cond_53
    :goto_2c
    sget-object v6, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1439
    .line 1440
    :goto_2d
    return-object v6

    .line 1441
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
