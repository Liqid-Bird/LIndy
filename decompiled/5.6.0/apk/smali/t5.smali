.class public final Lt5;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public final synthetic a0:Ljava/lang/Object;

.field public synthetic b0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p4, p0, Lt5;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Lt5;->b0:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lt5;->a0:Ljava/lang/Object;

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
    iput p3, p0, Lt5;->Z:I

    iput-object p1, p0, Lt5;->a0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/coroutines/Continuation;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 13
    iput p4, p0, Lt5;->Z:I

    iput-object p2, p0, Lt5;->b0:Ljava/lang/Object;

    iput-object p3, p0, Lt5;->a0:Ljava/lang/Object;

    const/4 p2, 0x2

    invoke-direct {p0, p2, p1}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 2

    .line 1
    iget v0, p0, Lt5;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lt5;->a0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance p1, Lt5;

    .line 9
    .line 10
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Ld61;

    .line 13
    .line 14
    check-cast v1, Lmv;

    .line 15
    .line 16
    const/16 v0, 0xd

    .line 17
    .line 18
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 19
    .line 20
    .line 21
    return-object p1

    .line 22
    :pswitch_0
    new-instance p1, Lt5;

    .line 23
    .line 24
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p0, Lpb1;

    .line 27
    .line 28
    check-cast v1, Ll01;

    .line 29
    .line 30
    const/16 v0, 0xc

    .line 31
    .line 32
    invoke-direct {p1, p2, p0, v1, v0}, Lt5;-><init>(Lkotlin/coroutines/Continuation;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 33
    .line 34
    .line 35
    return-object p1

    .line 36
    :pswitch_1
    new-instance p1, Lt5;

    .line 37
    .line 38
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast p0, Ljava/util/Set;

    .line 41
    .line 42
    check-cast v1, Lpb1;

    .line 43
    .line 44
    const/16 v0, 0xb

    .line 45
    .line 46
    invoke-direct {p1, p2, p0, v1, v0}, Lt5;-><init>(Lkotlin/coroutines/Continuation;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 47
    .line 48
    .line 49
    return-object p1

    .line 50
    :pswitch_2
    new-instance p0, Lt5;

    .line 51
    .line 52
    check-cast v1, Ljava/util/List;

    .line 53
    .line 54
    const/16 v0, 0xa

    .line 55
    .line 56
    invoke-direct {p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 57
    .line 58
    .line 59
    iput-object p1, p0, Lt5;->b0:Ljava/lang/Object;

    .line 60
    .line 61
    return-object p0

    .line 62
    :pswitch_3
    new-instance p1, Lt5;

    .line 63
    .line 64
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast p0, Ldh1;

    .line 67
    .line 68
    check-cast v1, Ljava/util/Map;

    .line 69
    .line 70
    const/16 v0, 0x9

    .line 71
    .line 72
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 73
    .line 74
    .line 75
    return-object p1

    .line 76
    :pswitch_4
    new-instance p0, Lt5;

    .line 77
    .line 78
    check-cast v1, Lb4;

    .line 79
    .line 80
    const/16 v0, 0x8

    .line 81
    .line 82
    invoke-direct {p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 83
    .line 84
    .line 85
    iput-object p1, p0, Lt5;->b0:Ljava/lang/Object;

    .line 86
    .line 87
    return-object p0

    .line 88
    :pswitch_5
    new-instance p1, Lt5;

    .line 89
    .line 90
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 91
    .line 92
    check-cast p0, Lkv0;

    .line 93
    .line 94
    check-cast v1, Lfb;

    .line 95
    .line 96
    const/4 v0, 0x7

    .line 97
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 98
    .line 99
    .line 100
    return-object p1

    .line 101
    :pswitch_6
    new-instance p1, Lt5;

    .line 102
    .line 103
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 104
    .line 105
    check-cast p0, Lko0;

    .line 106
    .line 107
    check-cast v1, Ljava/util/List;

    .line 108
    .line 109
    const/4 v0, 0x6

    .line 110
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 111
    .line 112
    .line 113
    return-object p1

    .line 114
    :pswitch_7
    new-instance p1, Lt5;

    .line 115
    .line 116
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 117
    .line 118
    check-cast p0, Ldl0;

    .line 119
    .line 120
    check-cast v1, Ljava/lang/String;

    .line 121
    .line 122
    const/4 v0, 0x5

    .line 123
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 124
    .line 125
    .line 126
    return-object p1

    .line 127
    :pswitch_8
    new-instance p0, Lt5;

    .line 128
    .line 129
    check-cast v1, Lqb1;

    .line 130
    .line 131
    const/4 v0, 0x4

    .line 132
    invoke-direct {p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 133
    .line 134
    .line 135
    iput-object p1, p0, Lt5;->b0:Ljava/lang/Object;

    .line 136
    .line 137
    return-object p0

    .line 138
    :pswitch_9
    new-instance p1, Lt5;

    .line 139
    .line 140
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 141
    .line 142
    check-cast p0, Lbd;

    .line 143
    .line 144
    check-cast v1, Ljava/lang/String;

    .line 145
    .line 146
    const/4 v0, 0x3

    .line 147
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 148
    .line 149
    .line 150
    return-object p1

    .line 151
    :pswitch_a
    new-instance p1, Lt5;

    .line 152
    .line 153
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 154
    .line 155
    check-cast p0, Lgk;

    .line 156
    .line 157
    check-cast v1, Lkm1;

    .line 158
    .line 159
    const/4 v0, 0x2

    .line 160
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 161
    .line 162
    .line 163
    return-object p1

    .line 164
    :pswitch_b
    new-instance p1, Lt5;

    .line 165
    .line 166
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast p0, Lu5;

    .line 169
    .line 170
    check-cast v1, Lv5;

    .line 171
    .line 172
    const/4 v0, 0x1

    .line 173
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 174
    .line 175
    .line 176
    return-object p1

    .line 177
    :pswitch_c
    new-instance p1, Lt5;

    .line 178
    .line 179
    iget-object p0, p0, Lt5;->b0:Ljava/lang/Object;

    .line 180
    .line 181
    check-cast p0, Lk2;

    .line 182
    .line 183
    check-cast v1, Lv5;

    .line 184
    .line 185
    const/4 v0, 0x0

    .line 186
    invoke-direct {p1, p0, v1, p2, v0}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 187
    .line 188
    .line 189
    return-object p1

    .line 190
    nop

    .line 191
    :pswitch_data_0
    .packed-switch 0x0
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
    iget v0, p0, Lt5;->Z:I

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
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lt5;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    check-cast p0, Lt5;

    .line 32
    .line 33
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 34
    .line 35
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0

    .line 40
    :pswitch_1
    check-cast p1, Lup;

    .line 41
    .line 42
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 43
    .line 44
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    check-cast p0, Lt5;

    .line 49
    .line 50
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 51
    .line 52
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0

    .line 57
    :pswitch_2
    check-cast p1, Las0;

    .line 58
    .line 59
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 60
    .line 61
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    check-cast p0, Lt5;

    .line 66
    .line 67
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 68
    .line 69
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    return-object p0

    .line 74
    :pswitch_3
    check-cast p1, Lup;

    .line 75
    .line 76
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 77
    .line 78
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    check-cast p0, Lt5;

    .line 83
    .line 84
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 85
    .line 86
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    return-object p0

    .line 91
    :pswitch_4
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 92
    .line 93
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    check-cast p0, Lt5;

    .line 98
    .line 99
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 100
    .line 101
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    check-cast p0, Lt5;

    .line 115
    .line 116
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 117
    .line 118
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    return-object p0

    .line 123
    :pswitch_6
    check-cast p1, Lup;

    .line 124
    .line 125
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 126
    .line 127
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    check-cast p0, Lt5;

    .line 132
    .line 133
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 134
    .line 135
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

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
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 145
    .line 146
    .line 147
    move-result-object p0

    .line 148
    check-cast p0, Lt5;

    .line 149
    .line 150
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 151
    .line 152
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    move-result-object p0

    .line 156
    return-object p0

    .line 157
    :pswitch_8
    check-cast p1, Lqb1;

    .line 158
    .line 159
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 160
    .line 161
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    check-cast p0, Lt5;

    .line 166
    .line 167
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 168
    .line 169
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    move-result-object p0

    .line 173
    return-object p0

    .line 174
    :pswitch_9
    check-cast p1, Lup;

    .line 175
    .line 176
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 177
    .line 178
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 179
    .line 180
    .line 181
    move-result-object p0

    .line 182
    check-cast p0, Lt5;

    .line 183
    .line 184
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 185
    .line 186
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    move-result-object p0

    .line 190
    return-object p0

    .line 191
    :pswitch_a
    check-cast p1, Lup;

    .line 192
    .line 193
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 194
    .line 195
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 196
    .line 197
    .line 198
    move-result-object p0

    .line 199
    check-cast p0, Lt5;

    .line 200
    .line 201
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 202
    .line 203
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    return-object p0

    .line 208
    :pswitch_b
    check-cast p1, Lup;

    .line 209
    .line 210
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 211
    .line 212
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 213
    .line 214
    .line 215
    move-result-object p0

    .line 216
    check-cast p0, Lt5;

    .line 217
    .line 218
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 219
    .line 220
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    return-object p0

    .line 225
    :pswitch_c
    check-cast p1, Lup;

    .line 226
    .line 227
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 228
    .line 229
    invoke-virtual {p0, p1, p2}, Lt5;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 230
    .line 231
    .line 232
    move-result-object p0

    .line 233
    check-cast p0, Lt5;

    .line 234
    .line 235
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 236
    .line 237
    invoke-virtual {p0, p1}, Lt5;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    .line 239
    .line 240
    move-result-object p0

    .line 241
    return-object p0

    .line 242
    nop

    .line 243
    :pswitch_data_0
    .packed-switch 0x0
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
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lt5;->Z:I

    .line 4
    .line 5
    const/4 v2, 0x3

    .line 6
    const/4 v4, 0x1

    .line 7
    packed-switch v1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v1, Ld61;

    .line 19
    .line 20
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v0, Lmv;

    .line 23
    .line 24
    iget-object v0, v0, Lmv;->V:Lnv;

    .line 25
    .line 26
    invoke-virtual {v1, v0}, Ld61;->a(Lnv;)V

    .line 27
    .line 28
    .line 29
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    return-object v0

    .line 32
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast v1, Lpb1;

    .line 41
    .line 42
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 43
    .line 44
    check-cast v0, Ll01;

    .line 45
    .line 46
    iget-wide v6, v0, Ll01;->V:J

    .line 47
    .line 48
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    iget-object v3, v1, Lpb1;->e:Lkj1;

    .line 53
    .line 54
    if-nez v3, :cond_0

    .line 55
    .line 56
    new-instance v0, Lge;

    .line 57
    .line 58
    const-string v2, "Camera is not active."

    .line 59
    .line 60
    invoke-direct {v0, v2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v1, v0}, Lpb1;->c(Ljava/lang/Exception;)V

    .line 64
    .line 65
    .line 66
    goto/16 :goto_5

    .line 67
    .line 68
    :cond_0
    iget-object v8, v1, Lpb1;->d:Ljava/lang/Object;

    .line 69
    .line 70
    monitor-enter v8

    .line 71
    :try_start_0
    iget-wide v9, v1, Lpb1;->g:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 72
    .line 73
    cmp-long v6, v6, v9

    .line 74
    .line 75
    if-nez v6, :cond_1

    .line 76
    .line 77
    move v6, v4

    .line 78
    goto :goto_0

    .line 79
    :cond_1
    const/4 v6, 0x0

    .line 80
    :goto_0
    monitor-exit v8

    .line 81
    if-nez v6, :cond_2

    .line 82
    .line 83
    goto/16 :goto_5

    .line 84
    .line 85
    :cond_2
    iget-object v6, v1, Lpb1;->d:Ljava/lang/Object;

    .line 86
    .line 87
    monitor-enter v6

    .line 88
    :try_start_1
    iget v7, v1, Lpb1;->h:I

    .line 89
    .line 90
    iget v8, v1, Lpb1;->i:I

    .line 91
    .line 92
    iget-boolean v9, v1, Lpb1;->j:Z

    .line 93
    .line 94
    iget-object v10, v1, Lpb1;->k:Ljava/lang/Integer;

    .line 95
    .line 96
    iget-object v11, v1, Lpb1;->l:Ljava/lang/Integer;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 97
    .line 98
    monitor-exit v6

    .line 99
    invoke-virtual {v1, v7, v9, v10}, Lpb1;->d(IZLjava/lang/Integer;)I

    .line 100
    .line 101
    .line 102
    move-result v6

    .line 103
    const/4 v7, 0x4

    .line 104
    if-eqz v11, :cond_3

    .line 105
    .line 106
    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    .line 107
    .line 108
    .line 109
    move-result v2

    .line 110
    goto :goto_1

    .line 111
    :cond_3
    if-eq v8, v4, :cond_4

    .line 112
    .line 113
    if-eq v8, v2, :cond_5

    .line 114
    .line 115
    :cond_4
    move v2, v7

    .line 116
    :cond_5
    :goto_1
    sget-object v8, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 117
    .line 118
    iget-object v9, v1, Lpb1;->a:Lig;

    .line 119
    .line 120
    iget-object v9, v9, Lig;->b:Lcg;

    .line 121
    .line 122
    invoke-static {v9, v6}, Lqx1;->d(Lcg;I)I

    .line 123
    .line 124
    .line 125
    move-result v6

    .line 126
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 127
    .line 128
    .line 129
    move-result-object v6

    .line 130
    new-instance v9, Lbv0;

    .line 131
    .line 132
    invoke-direct {v9, v8, v6}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    sget-object v6, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 136
    .line 137
    iget-object v8, v1, Lpb1;->a:Lig;

    .line 138
    .line 139
    iget-object v8, v8, Lig;->b:Lcg;

    .line 140
    .line 141
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 142
    .line 143
    .line 144
    invoke-static {v8}, Lqx1;->b(Lcg;)Lc5;

    .line 145
    .line 146
    .line 147
    move-result-object v10

    .line 148
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 149
    .line 150
    .line 151
    move-result-object v11

    .line 152
    invoke-virtual {v10, v11}, Lc5;->contains(Ljava/lang/Object;)Z

    .line 153
    .line 154
    .line 155
    move-result v10

    .line 156
    if-eqz v10, :cond_6

    .line 157
    .line 158
    move v7, v2

    .line 159
    goto :goto_2

    .line 160
    :cond_6
    invoke-static {v8}, Lqx1;->b(Lcg;)Lc5;

    .line 161
    .line 162
    .line 163
    move-result-object v2

    .line 164
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 165
    .line 166
    .line 167
    move-result-object v10

    .line 168
    invoke-virtual {v2, v10}, Lc5;->contains(Ljava/lang/Object;)Z

    .line 169
    .line 170
    .line 171
    move-result v2

    .line 172
    if-eqz v2, :cond_7

    .line 173
    .line 174
    goto :goto_2

    .line 175
    :cond_7
    invoke-static {v8}, Lqx1;->b(Lcg;)Lc5;

    .line 176
    .line 177
    .line 178
    move-result-object v2

    .line 179
    invoke-virtual {v2, v0}, Lc5;->contains(Ljava/lang/Object;)Z

    .line 180
    .line 181
    .line 182
    move-result v2

    .line 183
    if-eqz v2, :cond_8

    .line 184
    .line 185
    move v7, v4

    .line 186
    goto :goto_2

    .line 187
    :cond_8
    const/4 v7, 0x0

    .line 188
    :goto_2
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 189
    .line 190
    .line 191
    move-result-object v2

    .line 192
    new-instance v7, Lbv0;

    .line 193
    .line 194
    invoke-direct {v7, v6, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 195
    .line 196
    .line 197
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 198
    .line 199
    iget-object v6, v1, Lpb1;->a:Lig;

    .line 200
    .line 201
    iget-object v6, v6, Lig;->b:Lcg;

    .line 202
    .line 203
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 204
    .line 205
    .line 206
    invoke-static {v6}, Lqx1;->c(Lcg;)Lc5;

    .line 207
    .line 208
    .line 209
    move-result-object v8

    .line 210
    invoke-virtual {v8, v0}, Lc5;->contains(Ljava/lang/Object;)Z

    .line 211
    .line 212
    .line 213
    move-result v8

    .line 214
    if-eqz v8, :cond_9

    .line 215
    .line 216
    goto :goto_3

    .line 217
    :cond_9
    invoke-static {v6}, Lqx1;->c(Lcg;)Lc5;

    .line 218
    .line 219
    .line 220
    move-result-object v6

    .line 221
    invoke-virtual {v6, v0}, Lc5;->contains(Ljava/lang/Object;)Z

    .line 222
    .line 223
    .line 224
    move-result v0

    .line 225
    if-eqz v0, :cond_a

    .line 226
    .line 227
    goto :goto_3

    .line 228
    :cond_a
    const/4 v4, 0x0

    .line 229
    :goto_3
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 230
    .line 231
    .line 232
    move-result-object v0

    .line 233
    new-instance v4, Lbv0;

    .line 234
    .line 235
    invoke-direct {v4, v2, v0}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 236
    .line 237
    .line 238
    filled-new-array {v9, v7, v4}, [Lbv0;

    .line 239
    .line 240
    .line 241
    move-result-object v0

    .line 242
    invoke-static {v0}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 243
    .line 244
    .line 245
    move-result-object v0

    .line 246
    :try_start_2
    sget-object v2, Ljj1;->DEFAULT:Ljj1;

    .line 247
    .line 248
    sget-object v4, Lij1;->b:Lho;

    .line 249
    .line 250
    invoke-interface {v3, v0, v2, v4}, Lkj1;->b(Ljava/util/Map;Ljj1;Lho;)Lov;

    .line 251
    .line 252
    .line 253
    move-result-object v0

    .line 254
    iget-object v2, v1, Lpb1;->d:Ljava/lang/Object;

    .line 255
    .line 256
    monitor-enter v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 257
    :try_start_3
    iget-object v3, v1, Lpb1;->f:Ljava/util/ArrayList;

    .line 258
    .line 259
    invoke-static {v3}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 260
    .line 261
    .line 262
    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 263
    :try_start_4
    monitor-exit v2

    .line 264
    new-instance v2, Lfp;

    .line 265
    .line 266
    const/4 v4, 0x7

    .line 267
    invoke-direct {v2, v4, v3, v1}, Lfp;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 268
    .line 269
    .line 270
    check-cast v0, Lej0;

    .line 271
    .line 272
    invoke-virtual {v0, v2}, Lej0;->t(Ll90;)Ljx;

    .line 273
    .line 274
    .line 275
    goto :goto_5

    .line 276
    :catch_0
    move-exception v0

    .line 277
    goto :goto_4

    .line 278
    :catchall_0
    move-exception v0

    .line 279
    monitor-exit v2

    .line 280
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 281
    :goto_4
    invoke-virtual {v1, v0}, Lpb1;->c(Ljava/lang/Exception;)V

    .line 282
    .line 283
    .line 284
    :goto_5
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 285
    .line 286
    return-object v0

    .line 287
    :catchall_1
    move-exception v0

    .line 288
    monitor-exit v6

    .line 289
    throw v0

    .line 290
    :catchall_2
    move-exception v0

    .line 291
    monitor-exit v8

    .line 292
    throw v0

    .line 293
    :pswitch_1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 294
    .line 295
    .line 296
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 297
    .line 298
    .line 299
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 300
    .line 301
    check-cast v1, Ljava/util/Set;

    .line 302
    .line 303
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    .line 304
    .line 305
    .line 306
    move-result v1

    .line 307
    if-nez v1, :cond_f

    .line 308
    .line 309
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 310
    .line 311
    check-cast v1, Ljava/util/Set;

    .line 312
    .line 313
    new-instance v2, Ld61;

    .line 314
    .line 315
    invoke-direct {v2, v1, v4}, Ld61;-><init>(Ljava/util/Collection;Z)V

    .line 316
    .line 317
    .line 318
    iget-object v1, v2, Ld61;->e:Lcf1;

    .line 319
    .line 320
    invoke-virtual {v1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 321
    .line 322
    .line 323
    move-result-object v1

    .line 324
    check-cast v1, Lz51;

    .line 325
    .line 326
    invoke-virtual {v1}, Lz51;->c()Z

    .line 327
    .line 328
    .line 329
    move-result v1

    .line 330
    if-eqz v1, :cond_b

    .line 331
    .line 332
    iget-object v1, v2, Ld61;->f:Lcf1;

    .line 333
    .line 334
    invoke-virtual {v1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 335
    .line 336
    .line 337
    move-result-object v1

    .line 338
    check-cast v1, Lb61;

    .line 339
    .line 340
    goto :goto_6

    .line 341
    :cond_b
    const/4 v1, 0x0

    .line 342
    :goto_6
    if-eqz v1, :cond_d

    .line 343
    .line 344
    iget-object v1, v1, Lb61;->g:Lkj;

    .line 345
    .line 346
    iget v1, v1, Lkj;->c:I

    .line 347
    .line 348
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 349
    .line 350
    .line 351
    move-result-object v2

    .line 352
    const/4 v6, -0x1

    .line 353
    if-eq v1, v6, :cond_c

    .line 354
    .line 355
    move-object v3, v2

    .line 356
    goto :goto_7

    .line 357
    :cond_c
    const/4 v3, 0x0

    .line 358
    :goto_7
    if-eqz v3, :cond_d

    .line 359
    .line 360
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 361
    .line 362
    .line 363
    move-result v1

    .line 364
    goto :goto_8

    .line 365
    :cond_d
    move v1, v4

    .line 366
    :goto_8
    iget-object v2, v0, Lt5;->a0:Ljava/lang/Object;

    .line 367
    .line 368
    check-cast v2, Lpb1;

    .line 369
    .line 370
    iget-object v2, v2, Lpb1;->d:Ljava/lang/Object;

    .line 371
    .line 372
    monitor-enter v2

    .line 373
    :try_start_5
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 374
    .line 375
    check-cast v0, Lpb1;

    .line 376
    .line 377
    iget v3, v0, Lpb1;->i:I

    .line 378
    .line 379
    if-eq v3, v1, :cond_e

    .line 380
    .line 381
    iput v1, v0, Lpb1;->i:I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 382
    .line 383
    goto :goto_9

    .line 384
    :catchall_3
    move-exception v0

    .line 385
    goto :goto_a

    .line 386
    :cond_e
    const/4 v4, 0x0

    .line 387
    :goto_9
    monitor-exit v2

    .line 388
    if-eqz v4, :cond_f

    .line 389
    .line 390
    invoke-virtual {v0}, Lpb1;->f()Lzm;

    .line 391
    .line 392
    .line 393
    goto :goto_b

    .line 394
    :goto_a
    monitor-exit v2

    .line 395
    throw v0

    .line 396
    :cond_f
    :goto_b
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 397
    .line 398
    return-object v0

    .line 399
    :pswitch_2
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 400
    .line 401
    check-cast v1, Las0;

    .line 402
    .line 403
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 404
    .line 405
    .line 406
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 407
    .line 408
    .line 409
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 410
    .line 411
    check-cast v0, Ljava/util/List;

    .line 412
    .line 413
    if-eqz v0, :cond_10

    .line 414
    .line 415
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 416
    .line 417
    .line 418
    move-result-object v0

    .line 419
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 420
    .line 421
    .line 422
    move-result v2

    .line 423
    if-eqz v2, :cond_11

    .line 424
    .line 425
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    move-result-object v2

    .line 429
    check-cast v2, Ljava/lang/String;

    .line 430
    .line 431
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 432
    .line 433
    .line 434
    new-instance v3, Ltw0;

    .line 435
    .line 436
    invoke-direct {v3, v2}, Ltw0;-><init>(Ljava/lang/String;)V

    .line 437
    .line 438
    .line 439
    invoke-virtual {v1}, Las0;->b()V

    .line 440
    .line 441
    .line 442
    iget-object v2, v1, Las0;->a:Ljava/util/LinkedHashMap;

    .line 443
    .line 444
    invoke-interface {v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 445
    .line 446
    .line 447
    goto :goto_c

    .line 448
    :cond_10
    invoke-virtual {v1}, Las0;->b()V

    .line 449
    .line 450
    .line 451
    iget-object v0, v1, Las0;->a:Ljava/util/LinkedHashMap;

    .line 452
    .line 453
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    .line 454
    .line 455
    .line 456
    :cond_11
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 457
    .line 458
    return-object v0

    .line 459
    :pswitch_3
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 460
    .line 461
    .line 462
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 463
    .line 464
    .line 465
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 466
    .line 467
    check-cast v1, Ldh1;

    .line 468
    .line 469
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 470
    .line 471
    check-cast v0, Ljava/util/Map;

    .line 472
    .line 473
    iget-object v6, v1, Ldh1;->b:Ljava/lang/Object;

    .line 474
    .line 475
    check-cast v6, Landroid/content/Context;

    .line 476
    .line 477
    const-string v7, "android.intent.extra.STREAM"

    .line 478
    .line 479
    const-string v8, "*/*"

    .line 480
    .line 481
    const-string v9, "android.intent.extra.TITLE"

    .line 482
    .line 483
    const-string v10, "android.intent.extra.SUBJECT"

    .line 484
    .line 485
    const-string v11, "android.intent.extra.TEXT"

    .line 486
    .line 487
    const-string v12, "android.intent.action.SEND"

    .line 488
    .line 489
    invoke-virtual {v1}, Ldh1;->c()Ljava/io/File;

    .line 490
    .line 491
    .line 492
    move-result-object v13

    .line 493
    invoke-virtual {v13}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 494
    .line 495
    .line 496
    move-result-object v14

    .line 497
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    .line 498
    .line 499
    .line 500
    move-result v15

    .line 501
    if-eqz v15, :cond_14

    .line 502
    .line 503
    if-eqz v14, :cond_14

    .line 504
    .line 505
    array-length v15, v14

    .line 506
    if-nez v15, :cond_12

    .line 507
    .line 508
    goto :goto_e

    .line 509
    :cond_12
    array-length v15, v14

    .line 510
    const/4 v2, 0x0

    .line 511
    :goto_d
    if-ge v2, v15, :cond_13

    .line 512
    .line 513
    aget-object v16, v14, v2

    .line 514
    .line 515
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->delete()Z

    .line 516
    .line 517
    .line 518
    add-int/lit8 v2, v2, 0x1

    .line 519
    .line 520
    goto :goto_d

    .line 521
    :cond_13
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 522
    .line 523
    .line 524
    :cond_14
    :goto_e
    const-string v2, "text"

    .line 525
    .line 526
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 527
    .line 528
    .line 529
    move-result-object v2

    .line 530
    check-cast v2, Ljava/lang/String;

    .line 531
    .line 532
    const-string v13, "uri"

    .line 533
    .line 534
    invoke-interface {v0, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 535
    .line 536
    .line 537
    move-result-object v13

    .line 538
    check-cast v13, Ljava/lang/String;

    .line 539
    .line 540
    const-string v14, "subject"

    .line 541
    .line 542
    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    .line 544
    .line 545
    move-result-object v14

    .line 546
    check-cast v14, Ljava/lang/String;

    .line 547
    .line 548
    const-string v15, "title"

    .line 549
    .line 550
    invoke-interface {v0, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 551
    .line 552
    .line 553
    move-result-object v15

    .line 554
    check-cast v15, Ljava/lang/String;

    .line 555
    .line 556
    const-string v4, "paths"

    .line 557
    .line 558
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 559
    .line 560
    .line 561
    move-result-object v4

    .line 562
    check-cast v4, Ljava/util/List;

    .line 563
    .line 564
    if-eqz v4, :cond_16

    .line 565
    .line 566
    new-instance v3, Ljava/util/ArrayList;

    .line 567
    .line 568
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 569
    .line 570
    .line 571
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 572
    .line 573
    .line 574
    move-result-object v4

    .line 575
    :goto_f
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 576
    .line 577
    .line 578
    move-result v17

    .line 579
    if-eqz v17, :cond_17

    .line 580
    .line 581
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 582
    .line 583
    .line 584
    move-result-object v5

    .line 585
    move-object/from16 p0, v4

    .line 586
    .line 587
    instance-of v4, v5, Ljava/lang/String;

    .line 588
    .line 589
    if-eqz v4, :cond_15

    .line 590
    .line 591
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 592
    .line 593
    .line 594
    :cond_15
    move-object/from16 v4, p0

    .line 595
    .line 596
    goto :goto_f

    .line 597
    :cond_16
    const/4 v3, 0x0

    .line 598
    :cond_17
    const-string v4, "mimeTypes"

    .line 599
    .line 600
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 601
    .line 602
    .line 603
    move-result-object v0

    .line 604
    check-cast v0, Ljava/util/List;

    .line 605
    .line 606
    if-eqz v0, :cond_19

    .line 607
    .line 608
    new-instance v4, Ljava/util/ArrayList;

    .line 609
    .line 610
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 611
    .line 612
    .line 613
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 614
    .line 615
    .line 616
    move-result-object v0

    .line 617
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 618
    .line 619
    .line 620
    move-result v5

    .line 621
    if-eqz v5, :cond_1a

    .line 622
    .line 623
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 624
    .line 625
    .line 626
    move-result-object v5

    .line 627
    move-object/from16 p0, v0

    .line 628
    .line 629
    instance-of v0, v5, Ljava/lang/String;

    .line 630
    .line 631
    if-eqz v0, :cond_18

    .line 632
    .line 633
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 634
    .line 635
    .line 636
    :cond_18
    move-object/from16 v0, p0

    .line 637
    .line 638
    goto :goto_10

    .line 639
    :cond_19
    const/4 v4, 0x0

    .line 640
    :cond_1a
    if-eqz v3, :cond_25

    .line 641
    .line 642
    new-instance v0, Ljava/util/ArrayList;

    .line 643
    .line 644
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 645
    .line 646
    .line 647
    move-result v5

    .line 648
    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 649
    .line 650
    .line 651
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 652
    .line 653
    .line 654
    move-result v5

    .line 655
    move-object/from16 p0, v8

    .line 656
    .line 657
    const/4 v8, 0x0

    .line 658
    :goto_11
    if-ge v8, v5, :cond_24

    .line 659
    .line 660
    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 661
    .line 662
    .line 663
    move-result-object v18

    .line 664
    add-int/lit8 v8, v8, 0x1

    .line 665
    .line 666
    move-object/from16 p1, v3

    .line 667
    .line 668
    move-object/from16 v3, v18

    .line 669
    .line 670
    check-cast v3, Ljava/lang/String;

    .line 671
    .line 672
    move/from16 v18, v5

    .line 673
    .line 674
    new-instance v5, Ljava/io/File;

    .line 675
    .line 676
    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 677
    .line 678
    .line 679
    :try_start_6
    invoke-virtual {v5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 680
    .line 681
    .line 682
    move-result-object v3

    .line 683
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 684
    .line 685
    .line 686
    invoke-virtual {v1}, Ldh1;->c()Ljava/io/File;

    .line 687
    .line 688
    .line 689
    move-result-object v19
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_2

    .line 690
    move/from16 v20, v8

    .line 691
    .line 692
    :try_start_7
    invoke-virtual/range {v19 .. v19}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 693
    .line 694
    .line 695
    move-result-object v8

    .line 696
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    .line 697
    .line 698
    .line 699
    move-object/from16 v19, v13

    .line 700
    .line 701
    const/4 v13, 0x0

    .line 702
    :try_start_8
    invoke-static {v3, v8, v13}, Lgd1;->o(Ljava/lang/String;Ljava/lang/String;Z)Z

    .line 703
    .line 704
    .line 705
    move-result v3
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_3

    .line 706
    move v13, v3

    .line 707
    goto :goto_14

    .line 708
    :catch_1
    :goto_12
    move-object/from16 v19, v13

    .line 709
    .line 710
    goto :goto_13

    .line 711
    :catch_2
    move/from16 v20, v8

    .line 712
    .line 713
    goto :goto_12

    .line 714
    :catch_3
    :goto_13
    const/4 v13, 0x0

    .line 715
    :goto_14
    if-nez v13, :cond_23

    .line 716
    .line 717
    invoke-virtual {v1}, Ldh1;->c()Ljava/io/File;

    .line 718
    .line 719
    .line 720
    move-result-object v3

    .line 721
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    .line 722
    .line 723
    .line 724
    move-result v8

    .line 725
    if-nez v8, :cond_1b

    .line 726
    .line 727
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 728
    .line 729
    .line 730
    :cond_1b
    new-instance v8, Ljava/io/File;

    .line 731
    .line 732
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 733
    .line 734
    .line 735
    move-result-object v13

    .line 736
    invoke-direct {v8, v3, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 737
    .line 738
    .line 739
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    .line 740
    .line 741
    .line 742
    move-result v3

    .line 743
    if-eqz v3, :cond_22

    .line 744
    .line 745
    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    .line 746
    .line 747
    .line 748
    move-result v3

    .line 749
    if-eqz v3, :cond_1d

    .line 750
    .line 751
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    .line 752
    .line 753
    .line 754
    move-result v3

    .line 755
    if-eqz v3, :cond_1c

    .line 756
    .line 757
    goto :goto_15

    .line 758
    :cond_1c
    new-instance v0, Lo20;

    .line 759
    .line 760
    const-string v1, "Tried to overwrite the destination, but failed to delete it."

    .line 761
    .line 762
    invoke-direct {v0, v5, v8, v1}, Ldm;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    .line 763
    .line 764
    .line 765
    throw v0

    .line 766
    :cond_1d
    :goto_15
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    .line 767
    .line 768
    .line 769
    move-result v3

    .line 770
    if-eqz v3, :cond_1f

    .line 771
    .line 772
    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    .line 773
    .line 774
    .line 775
    move-result v3

    .line 776
    if-eqz v3, :cond_1e

    .line 777
    .line 778
    goto :goto_16

    .line 779
    :cond_1e
    new-instance v0, Ldm;

    .line 780
    .line 781
    const-string v1, "Failed to create target directory."

    .line 782
    .line 783
    invoke-direct {v0, v5, v8, v1}, Ldm;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    .line 784
    .line 785
    .line 786
    throw v0

    .line 787
    :cond_1f
    invoke-virtual {v8}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 788
    .line 789
    .line 790
    move-result-object v3

    .line 791
    if-eqz v3, :cond_20

    .line 792
    .line 793
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 794
    .line 795
    .line 796
    :cond_20
    new-instance v3, Ljava/io/FileInputStream;

    .line 797
    .line 798
    invoke-direct {v3, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 799
    .line 800
    .line 801
    :try_start_9
    new-instance v5, Ljava/io/FileOutputStream;

    .line 802
    .line 803
    invoke-direct {v5, v8}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 804
    .line 805
    .line 806
    :try_start_a
    invoke-static {v3, v5}, Lqw1;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 807
    .line 808
    .line 809
    sget-object v13, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 810
    .line 811
    :try_start_b
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 812
    .line 813
    .line 814
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V

    .line 815
    .line 816
    .line 817
    :goto_16
    iget-object v3, v1, Ldh1;->c:Ljava/lang/Object;

    .line 818
    .line 819
    check-cast v3, Lm40;

    .line 820
    .line 821
    if-eqz v3, :cond_21

    .line 822
    .line 823
    goto :goto_17

    .line 824
    :cond_21
    move-object v3, v6

    .line 825
    :goto_17
    iget-object v5, v1, Ldh1;->g:Ljava/lang/Object;

    .line 826
    .line 827
    check-cast v5, Lcf1;

    .line 828
    .line 829
    invoke-virtual {v5}, Lcf1;->getValue()Ljava/lang/Object;

    .line 830
    .line 831
    .line 832
    move-result-object v5

    .line 833
    check-cast v5, Ljava/lang/String;

    .line 834
    .line 835
    invoke-static {v3, v5, v8}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    .line 836
    .line 837
    .line 838
    move-result-object v3

    .line 839
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 840
    .line 841
    .line 842
    move-object/from16 v3, p1

    .line 843
    .line 844
    move/from16 v5, v18

    .line 845
    .line 846
    move-object/from16 v13, v19

    .line 847
    .line 848
    move/from16 v8, v20

    .line 849
    .line 850
    goto/16 :goto_11

    .line 851
    .line 852
    :catchall_4
    move-exception v0

    .line 853
    move-object v1, v0

    .line 854
    goto :goto_18

    .line 855
    :catchall_5
    move-exception v0

    .line 856
    move-object v1, v0

    .line 857
    :try_start_c
    throw v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 858
    :catchall_6
    move-exception v0

    .line 859
    :try_start_d
    invoke-static {v5, v1}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 860
    .line 861
    .line 862
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    .line 863
    :goto_18
    :try_start_e
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 864
    :catchall_7
    move-exception v0

    .line 865
    invoke-static {v3, v1}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 866
    .line 867
    .line 868
    throw v0

    .line 869
    :cond_22
    new-instance v0, Lo20;

    .line 870
    .line 871
    const-string v1, "The source file doesn\'t exist."

    .line 872
    .line 873
    const/4 v2, 0x0

    .line 874
    invoke-direct {v0, v5, v2, v1}, Ldm;-><init>(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)V

    .line 875
    .line 876
    .line 877
    throw v0

    .line 878
    :cond_23
    new-instance v0, Ljava/io/IOException;

    .line 879
    .line 880
    invoke-virtual {v1}, Ldh1;->c()Ljava/io/File;

    .line 881
    .line 882
    .line 883
    move-result-object v1

    .line 884
    invoke-virtual {v1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 885
    .line 886
    .line 887
    move-result-object v1

    .line 888
    const-string v2, "Shared file can not be located in \'"

    .line 889
    .line 890
    const-string v3, "\'"

    .line 891
    .line 892
    invoke-static {v2, v1, v3}, Lgp;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 893
    .line 894
    .line 895
    move-result-object v1

    .line 896
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 897
    .line 898
    .line 899
    throw v0

    .line 900
    :cond_24
    move-object v3, v0

    .line 901
    :goto_19
    move-object/from16 v19, v13

    .line 902
    .line 903
    goto :goto_1a

    .line 904
    :cond_25
    move-object/from16 p0, v8

    .line 905
    .line 906
    const/4 v3, 0x0

    .line 907
    goto :goto_19

    .line 908
    :goto_1a
    new-instance v0, Landroid/content/Intent;

    .line 909
    .line 910
    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 911
    .line 912
    .line 913
    if-nez v3, :cond_2a

    .line 914
    .line 915
    invoke-virtual {v0, v12}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 916
    .line 917
    .line 918
    const-string v4, "text/plain"

    .line 919
    .line 920
    invoke-virtual {v0, v4}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 921
    .line 922
    .line 923
    if-nez v19, :cond_26

    .line 924
    .line 925
    goto :goto_1b

    .line 926
    :cond_26
    move-object/from16 v2, v19

    .line 927
    .line 928
    :goto_1b
    invoke-virtual {v0, v11, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 929
    .line 930
    .line 931
    if-eqz v14, :cond_28

    .line 932
    .line 933
    invoke-static {v14}, Lgd1;->f(Ljava/lang/CharSequence;)Z

    .line 934
    .line 935
    .line 936
    move-result v2

    .line 937
    if-eqz v2, :cond_27

    .line 938
    .line 939
    goto :goto_1c

    .line 940
    :cond_27
    invoke-virtual {v0, v10, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 941
    .line 942
    .line 943
    :cond_28
    :goto_1c
    if-eqz v15, :cond_38

    .line 944
    .line 945
    invoke-static {v15}, Lgd1;->f(Ljava/lang/CharSequence;)Z

    .line 946
    .line 947
    .line 948
    move-result v2

    .line 949
    if-eqz v2, :cond_29

    .line 950
    .line 951
    goto/16 :goto_26

    .line 952
    .line 953
    :cond_29
    invoke-virtual {v0, v9, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 954
    .line 955
    .line 956
    goto/16 :goto_26

    .line 957
    .line 958
    :cond_2a
    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    .line 959
    .line 960
    .line 961
    move-result v5

    .line 962
    if-nez v5, :cond_3d

    .line 963
    .line 964
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 965
    .line 966
    .line 967
    move-result v5

    .line 968
    const/4 v8, 0x1

    .line 969
    if-ne v5, v8, :cond_2d

    .line 970
    .line 971
    if-eqz v4, :cond_2c

    .line 972
    .line 973
    invoke-interface {v4}, Ljava/util/Collection;->isEmpty()Z

    .line 974
    .line 975
    .line 976
    move-result v5

    .line 977
    if-eqz v5, :cond_2b

    .line 978
    .line 979
    goto :goto_1d

    .line 980
    :cond_2b
    invoke-static {v4}, Lfm;->l(Ljava/util/List;)Ljava/lang/Object;

    .line 981
    .line 982
    .line 983
    move-result-object v4

    .line 984
    move-object v8, v4

    .line 985
    check-cast v8, Ljava/lang/String;

    .line 986
    .line 987
    goto :goto_1e

    .line 988
    :cond_2c
    :goto_1d
    move-object/from16 v8, p0

    .line 989
    .line 990
    :goto_1e
    invoke-virtual {v0, v12}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 991
    .line 992
    .line 993
    invoke-virtual {v0, v8}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 994
    .line 995
    .line 996
    invoke-static {v3}, Lfm;->l(Ljava/util/List;)Ljava/lang/Object;

    .line 997
    .line 998
    .line 999
    move-result-object v4

    .line 1000
    check-cast v4, Landroid/os/Parcelable;

    .line 1001
    .line 1002
    invoke-virtual {v0, v7, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 1003
    .line 1004
    .line 1005
    goto :goto_22

    .line 1006
    :cond_2d
    const-string v5, "android.intent.action.SEND_MULTIPLE"

    .line 1007
    .line 1008
    invoke-virtual {v0, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1009
    .line 1010
    .line 1011
    if-eqz v4, :cond_2f

    .line 1012
    .line 1013
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    .line 1014
    .line 1015
    .line 1016
    move-result v5

    .line 1017
    if-nez v5, :cond_2f

    .line 1018
    .line 1019
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 1020
    .line 1021
    .line 1022
    move-result v5

    .line 1023
    const/4 v8, 0x1

    .line 1024
    if-ne v5, v8, :cond_2e

    .line 1025
    .line 1026
    invoke-static {v4}, Lfm;->l(Ljava/util/List;)Ljava/lang/Object;

    .line 1027
    .line 1028
    .line 1029
    move-result-object v4

    .line 1030
    check-cast v4, Ljava/lang/String;

    .line 1031
    .line 1032
    move-object v8, v4

    .line 1033
    goto :goto_21

    .line 1034
    :cond_2e
    invoke-static {v4}, Lfm;->l(Ljava/util/List;)Ljava/lang/Object;

    .line 1035
    .line 1036
    .line 1037
    move-result-object v5

    .line 1038
    check-cast v5, Ljava/lang/String;

    .line 1039
    .line 1040
    invoke-interface {v4}, Ljava/util/List;->size()I

    .line 1041
    .line 1042
    .line 1043
    move-result v12

    .line 1044
    sub-int/2addr v12, v8

    .line 1045
    if-gt v8, v12, :cond_31

    .line 1046
    .line 1047
    const/4 v8, 0x1

    .line 1048
    :goto_1f
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1049
    .line 1050
    .line 1051
    move-result-object v13

    .line 1052
    invoke-static {v5, v13}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 1053
    .line 1054
    .line 1055
    move-result v13

    .line 1056
    if-nez v13, :cond_30

    .line 1057
    .line 1058
    invoke-static {v5}, Ldh1;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 1059
    .line 1060
    .line 1061
    move-result-object v5

    .line 1062
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1063
    .line 1064
    .line 1065
    move-result-object v13

    .line 1066
    check-cast v13, Ljava/lang/String;

    .line 1067
    .line 1068
    invoke-static {v13}, Ldh1;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 1069
    .line 1070
    .line 1071
    move-result-object v13

    .line 1072
    invoke-virtual {v5, v13}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1073
    .line 1074
    .line 1075
    move-result v5

    .line 1076
    if-eqz v5, :cond_2f

    .line 1077
    .line 1078
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1079
    .line 1080
    .line 1081
    move-result-object v5

    .line 1082
    check-cast v5, Ljava/lang/String;

    .line 1083
    .line 1084
    invoke-static {v5}, Ldh1;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 1085
    .line 1086
    .line 1087
    move-result-object v5

    .line 1088
    const-string v13, "/*"

    .line 1089
    .line 1090
    invoke-virtual {v5, v13}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1091
    .line 1092
    .line 1093
    move-result-object v5

    .line 1094
    goto :goto_20

    .line 1095
    :cond_2f
    move-object/from16 v8, p0

    .line 1096
    .line 1097
    goto :goto_21

    .line 1098
    :cond_30
    :goto_20
    if-eq v8, v12, :cond_31

    .line 1099
    .line 1100
    add-int/lit8 v8, v8, 0x1

    .line 1101
    .line 1102
    goto :goto_1f

    .line 1103
    :cond_31
    move-object v8, v5

    .line 1104
    :goto_21
    invoke-virtual {v0, v8}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1105
    .line 1106
    .line 1107
    invoke-virtual {v0, v7, v3}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    .line 1108
    .line 1109
    .line 1110
    :goto_22
    if-eqz v2, :cond_33

    .line 1111
    .line 1112
    invoke-static {v2}, Lgd1;->f(Ljava/lang/CharSequence;)Z

    .line 1113
    .line 1114
    .line 1115
    move-result v4

    .line 1116
    if-eqz v4, :cond_32

    .line 1117
    .line 1118
    goto :goto_23

    .line 1119
    :cond_32
    invoke-virtual {v0, v11, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1120
    .line 1121
    .line 1122
    :cond_33
    :goto_23
    if-eqz v14, :cond_35

    .line 1123
    .line 1124
    invoke-static {v14}, Lgd1;->f(Ljava/lang/CharSequence;)Z

    .line 1125
    .line 1126
    .line 1127
    move-result v2

    .line 1128
    if-eqz v2, :cond_34

    .line 1129
    .line 1130
    goto :goto_24

    .line 1131
    :cond_34
    invoke-virtual {v0, v10, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1132
    .line 1133
    .line 1134
    :cond_35
    :goto_24
    if-eqz v15, :cond_37

    .line 1135
    .line 1136
    invoke-static {v15}, Lgd1;->f(Ljava/lang/CharSequence;)Z

    .line 1137
    .line 1138
    .line 1139
    move-result v2

    .line 1140
    if-eqz v2, :cond_36

    .line 1141
    .line 1142
    goto :goto_25

    .line 1143
    :cond_36
    invoke-virtual {v0, v9, v15}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1144
    .line 1145
    .line 1146
    :cond_37
    :goto_25
    const/4 v8, 0x1

    .line 1147
    invoke-virtual {v0, v8}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1148
    .line 1149
    .line 1150
    :cond_38
    :goto_26
    new-instance v2, Landroid/content/Intent;

    .line 1151
    .line 1152
    const-class v4, Ldev/fluttercommunity/plus/share/SharePlusPendingIntent;

    .line 1153
    .line 1154
    invoke-direct {v2, v6, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1155
    .line 1156
    .line 1157
    iget-object v4, v1, Ldh1;->h:Ljava/lang/Object;

    .line 1158
    .line 1159
    check-cast v4, Lcf1;

    .line 1160
    .line 1161
    invoke-virtual {v4}, Lcf1;->getValue()Ljava/lang/Object;

    .line 1162
    .line 1163
    .line 1164
    move-result-object v4

    .line 1165
    check-cast v4, Ljava/lang/Number;

    .line 1166
    .line 1167
    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    .line 1168
    .line 1169
    .line 1170
    move-result v4

    .line 1171
    const/high16 v5, 0x8000000

    .line 1172
    .line 1173
    or-int/2addr v4, v5

    .line 1174
    const/4 v13, 0x0

    .line 1175
    invoke-static {v6, v13, v2, v4}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 1176
    .line 1177
    .line 1178
    move-result-object v2

    .line 1179
    invoke-virtual {v2}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    .line 1180
    .line 1181
    .line 1182
    move-result-object v2

    .line 1183
    invoke-static {v0, v15, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;Landroid/content/IntentSender;)Landroid/content/Intent;

    .line 1184
    .line 1185
    .line 1186
    move-result-object v0

    .line 1187
    if-eqz v3, :cond_3c

    .line 1188
    .line 1189
    iget-object v2, v1, Ldh1;->c:Ljava/lang/Object;

    .line 1190
    .line 1191
    check-cast v2, Lm40;

    .line 1192
    .line 1193
    if-eqz v2, :cond_39

    .line 1194
    .line 1195
    goto :goto_27

    .line 1196
    :cond_39
    move-object v2, v6

    .line 1197
    :goto_27
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 1198
    .line 1199
    .line 1200
    move-result-object v2

    .line 1201
    const/high16 v4, 0x10000

    .line 1202
    .line 1203
    invoke-virtual {v2, v0, v4}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    .line 1204
    .line 1205
    .line 1206
    move-result-object v2

    .line 1207
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1208
    .line 1209
    .line 1210
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 1211
    .line 1212
    .line 1213
    move-result-object v2

    .line 1214
    :cond_3a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 1215
    .line 1216
    .line 1217
    move-result v4

    .line 1218
    if-eqz v4, :cond_3c

    .line 1219
    .line 1220
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1221
    .line 1222
    .line 1223
    move-result-object v4

    .line 1224
    check-cast v4, Landroid/content/pm/ResolveInfo;

    .line 1225
    .line 1226
    iget-object v4, v4, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 1227
    .line 1228
    iget-object v4, v4, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 1229
    .line 1230
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 1231
    .line 1232
    .line 1233
    move-result v5

    .line 1234
    move v7, v13

    .line 1235
    :goto_28
    if-ge v7, v5, :cond_3a

    .line 1236
    .line 1237
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1238
    .line 1239
    .line 1240
    move-result-object v8

    .line 1241
    add-int/lit8 v7, v7, 0x1

    .line 1242
    .line 1243
    check-cast v8, Landroid/net/Uri;

    .line 1244
    .line 1245
    iget-object v9, v1, Ldh1;->c:Ljava/lang/Object;

    .line 1246
    .line 1247
    check-cast v9, Lm40;

    .line 1248
    .line 1249
    if-eqz v9, :cond_3b

    .line 1250
    .line 1251
    :goto_29
    const/4 v10, 0x3

    .line 1252
    goto :goto_2a

    .line 1253
    :cond_3b
    move-object v9, v6

    .line 1254
    goto :goto_29

    .line 1255
    :goto_2a
    invoke-virtual {v9, v4, v8, v10}, Landroid/content/Context;->grantUriPermission(Ljava/lang/String;Landroid/net/Uri;I)V

    .line 1256
    .line 1257
    .line 1258
    goto :goto_28

    .line 1259
    :cond_3c
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1260
    .line 1261
    .line 1262
    return-object v0

    .line 1263
    :cond_3d
    new-instance v0, Ljava/io/IOException;

    .line 1264
    .line 1265
    const-string v1, "Error sharing files: No files found"

    .line 1266
    .line 1267
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 1268
    .line 1269
    .line 1270
    throw v0

    .line 1271
    :pswitch_4
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1272
    .line 1273
    .line 1274
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1275
    .line 1276
    .line 1277
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 1278
    .line 1279
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1280
    .line 1281
    check-cast v0, Lb4;

    .line 1282
    .line 1283
    iget-object v2, v0, Lb4;->a0:Ljava/lang/Object;

    .line 1284
    .line 1285
    check-cast v2, Ls4;

    .line 1286
    .line 1287
    invoke-virtual {v2, v1}, Ls4;->addLast(Ljava/lang/Object;)V

    .line 1288
    .line 1289
    .line 1290
    iget-object v1, v0, Lb4;->Z:Ljava/lang/Object;

    .line 1291
    .line 1292
    check-cast v1, Lga;

    .line 1293
    .line 1294
    invoke-virtual {v1}, Lga;->D()Ljava/lang/Object;

    .line 1295
    .line 1296
    .line 1297
    move-result-object v3

    .line 1298
    :goto_2b
    instance-of v4, v3, Lvk;

    .line 1299
    .line 1300
    if-nez v4, :cond_3e

    .line 1301
    .line 1302
    invoke-static {v3}, Lwk;->a(Ljava/lang/Object;)V

    .line 1303
    .line 1304
    .line 1305
    invoke-virtual {v2, v3}, Ls4;->addLast(Ljava/lang/Object;)V

    .line 1306
    .line 1307
    .line 1308
    invoke-virtual {v1}, Lga;->D()Ljava/lang/Object;

    .line 1309
    .line 1310
    .line 1311
    move-result-object v3

    .line 1312
    goto :goto_2b

    .line 1313
    :cond_3e
    const-string v1, "CXCP"

    .line 1314
    .line 1315
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1316
    .line 1317
    const-string v4, "PruningProcessingQueue: Pruning "

    .line 1318
    .line 1319
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1320
    .line 1321
    .line 1322
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1323
    .line 1324
    .line 1325
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1326
    .line 1327
    .line 1328
    move-result-object v3

    .line 1329
    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1330
    .line 1331
    .line 1332
    iget-object v0, v0, Lb4;->V:Ljava/lang/Object;

    .line 1333
    .line 1334
    check-cast v0, Ll90;

    .line 1335
    .line 1336
    invoke-interface {v0, v2}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1337
    .line 1338
    .line 1339
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1340
    .line 1341
    return-object v0

    .line 1342
    :pswitch_5
    const/4 v13, 0x0

    .line 1343
    iget-object v1, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1344
    .line 1345
    check-cast v1, Lfb;

    .line 1346
    .line 1347
    const-string v2, "PipePresenceSrc"

    .line 1348
    .line 1349
    iget-object v0, v0, Lt5;->b0:Ljava/lang/Object;

    .line 1350
    .line 1351
    move-object v3, v0

    .line 1352
    check-cast v3, Lkv0;

    .line 1353
    .line 1354
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1355
    .line 1356
    .line 1357
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1358
    .line 1359
    .line 1360
    :try_start_f
    iget-object v0, v3, Lkv0;->j:Landroid/hardware/camera2/CameraManager;

    .line 1361
    .line 1362
    invoke-virtual {v0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    .line 1363
    .line 1364
    .line 1365
    move-result-object v4

    .line 1366
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1367
    .line 1368
    .line 1369
    new-instance v5, Ljava/util/ArrayList;

    .line 1370
    .line 1371
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1372
    .line 1373
    .line 1374
    array-length v6, v4

    .line 1375
    :goto_2c
    if-ge v13, v6, :cond_40

    .line 1376
    .line 1377
    aget-object v7, v4, v13
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_4

    .line 1378
    .line 1379
    :try_start_10
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1380
    .line 1381
    .line 1382
    const/4 v8, 0x0

    .line 1383
    invoke-static {v7, v8, v8}, Lmx1;->a(Ljava/lang/String;Ljava/lang/String;Lr7;)Lrf;

    .line 1384
    .line 1385
    .line 1386
    move-result-object v0
    :try_end_10
    .catch Ljava/lang/IllegalArgumentException; {:try_start_10 .. :try_end_10} :catch_5
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_4

    .line 1387
    goto :goto_2d

    .line 1388
    :catch_4
    move-exception v0

    .line 1389
    goto :goto_2e

    .line 1390
    :catch_5
    move-exception v0

    .line 1391
    :try_start_11
    new-instance v8, Ljava/lang/StringBuilder;

    .line 1392
    .line 1393
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 1394
    .line 1395
    .line 1396
    const-string v9, "Could not create CameraIdentifier for system ID: "

    .line 1397
    .line 1398
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1399
    .line 1400
    .line 1401
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1402
    .line 1403
    .line 1404
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1405
    .line 1406
    .line 1407
    move-result-object v7

    .line 1408
    invoke-static {v2, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1409
    .line 1410
    .line 1411
    const/4 v0, 0x0

    .line 1412
    :goto_2d
    if-eqz v0, :cond_3f

    .line 1413
    .line 1414
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1415
    .line 1416
    .line 1417
    :cond_3f
    add-int/lit8 v13, v13, 0x1

    .line 1418
    .line 1419
    goto :goto_2c

    .line 1420
    :cond_40
    new-instance v0, Ljava/lang/StringBuilder;

    .line 1421
    .line 1422
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1423
    .line 1424
    .line 1425
    const-string v4, "[FetchData] Refreshed camera list from hardware: "

    .line 1426
    .line 1427
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1428
    .line 1429
    .line 1430
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1431
    .line 1432
    .line 1433
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1434
    .line 1435
    .line 1436
    move-result-object v0

    .line 1437
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1438
    .line 1439
    .line 1440
    const/4 v8, 0x0

    .line 1441
    invoke-virtual {v3, v5, v8}, Lkv0;->c(Ljava/util/List;Ljava/lang/Throwable;)V

    .line 1442
    .line 1443
    .line 1444
    invoke-virtual {v1, v5}, Lfb;->a(Ljava/lang/Object;)Z
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_4

    .line 1445
    .line 1446
    .line 1447
    goto :goto_2f

    .line 1448
    :goto_2e
    const-string v4, "[FetchData] Failed to refresh camera list from hardware."

    .line 1449
    .line 1450
    invoke-static {v2, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1451
    .line 1452
    .line 1453
    const/4 v8, 0x0

    .line 1454
    invoke-virtual {v3, v8, v0}, Lkv0;->c(Ljava/util/List;Ljava/lang/Throwable;)V

    .line 1455
    .line 1456
    .line 1457
    invoke-virtual {v1, v0}, Lfb;->c(Ljava/lang/Throwable;)Z

    .line 1458
    .line 1459
    .line 1460
    :goto_2f
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1461
    .line 1462
    return-object v0

    .line 1463
    :pswitch_6
    move v8, v4

    .line 1464
    const/4 v13, 0x0

    .line 1465
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1466
    .line 1467
    .line 1468
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1469
    .line 1470
    .line 1471
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1472
    .line 1473
    check-cast v0, Ljava/util/List;

    .line 1474
    .line 1475
    new-instance v1, Lz51;

    .line 1476
    .line 1477
    invoke-direct {v1}, Lz51;-><init>()V

    .line 1478
    .line 1479
    .line 1480
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 1481
    .line 1482
    .line 1483
    move-result-object v0

    .line 1484
    :goto_30
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1485
    .line 1486
    .line 1487
    move-result v2

    .line 1488
    if-eqz v2, :cond_41

    .line 1489
    .line 1490
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1491
    .line 1492
    .line 1493
    move-result-object v2

    .line 1494
    check-cast v2, Laj1;

    .line 1495
    .line 1496
    iget-object v2, v2, Laj1;->o:Lb61;

    .line 1497
    .line 1498
    invoke-virtual {v1, v2}, Lz51;->a(Lb61;)V

    .line 1499
    .line 1500
    .line 1501
    goto :goto_30

    .line 1502
    :cond_41
    invoke-virtual {v1}, Lz51;->b()Lb61;

    .line 1503
    .line 1504
    .line 1505
    move-result-object v0

    .line 1506
    iget-object v0, v0, Lb61;->g:Lkj;

    .line 1507
    .line 1508
    invoke-virtual {v0}, Lkj;->a()Landroid/util/Range;

    .line 1509
    .line 1510
    .line 1511
    move-result-object v0

    .line 1512
    invoke-virtual {v0}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 1513
    .line 1514
    .line 1515
    move-result-object v0

    .line 1516
    check-cast v0, Ljava/lang/Number;

    .line 1517
    .line 1518
    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 1519
    .line 1520
    .line 1521
    move-result v0

    .line 1522
    const/16 v1, 0x1e

    .line 1523
    .line 1524
    if-le v0, v1, :cond_42

    .line 1525
    .line 1526
    move v4, v8

    .line 1527
    goto :goto_31

    .line 1528
    :cond_42
    move v4, v13

    .line 1529
    :goto_31
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1530
    .line 1531
    .line 1532
    move-result-object v0

    .line 1533
    return-object v0

    .line 1534
    :pswitch_7
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1535
    .line 1536
    .line 1537
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1538
    .line 1539
    .line 1540
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 1541
    .line 1542
    check-cast v1, Ldl0;

    .line 1543
    .line 1544
    invoke-virtual {v1}, Ldl0;->a()Landroid/content/SharedPreferences;

    .line 1545
    .line 1546
    .line 1547
    move-result-object v1

    .line 1548
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 1549
    .line 1550
    .line 1551
    move-result-object v1

    .line 1552
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1553
    .line 1554
    check-cast v0, Ljava/lang/String;

    .line 1555
    .line 1556
    invoke-interface {v1, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1557
    .line 1558
    .line 1559
    move-result-object v0

    .line 1560
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1561
    .line 1562
    .line 1563
    move-result v0

    .line 1564
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1565
    .line 1566
    .line 1567
    move-result-object v0

    .line 1568
    return-object v0

    .line 1569
    :pswitch_8
    move v8, v4

    .line 1570
    const/4 v13, 0x0

    .line 1571
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1572
    .line 1573
    .line 1574
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1575
    .line 1576
    .line 1577
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 1578
    .line 1579
    check-cast v1, Lqb1;

    .line 1580
    .line 1581
    instance-of v2, v1, Lst;

    .line 1582
    .line 1583
    if-eqz v2, :cond_43

    .line 1584
    .line 1585
    check-cast v1, Lst;

    .line 1586
    .line 1587
    iget v1, v1, Lqb1;->a:I

    .line 1588
    .line 1589
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1590
    .line 1591
    check-cast v0, Lqb1;

    .line 1592
    .line 1593
    check-cast v0, Lst;

    .line 1594
    .line 1595
    iget v0, v0, Lqb1;->a:I

    .line 1596
    .line 1597
    if-gt v1, v0, :cond_43

    .line 1598
    .line 1599
    move v4, v8

    .line 1600
    goto :goto_32

    .line 1601
    :cond_43
    move v4, v13

    .line 1602
    :goto_32
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1603
    .line 1604
    .line 1605
    move-result-object v0

    .line 1606
    return-object v0

    .line 1607
    :pswitch_9
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1608
    .line 1609
    .line 1610
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1611
    .line 1612
    .line 1613
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 1614
    .line 1615
    check-cast v1, Lbd;

    .line 1616
    .line 1617
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1618
    .line 1619
    check-cast v0, Ljava/lang/String;

    .line 1620
    .line 1621
    invoke-virtual {v1, v0}, Lbd;->a(Ljava/lang/String;)Lcg;

    .line 1622
    .line 1623
    .line 1624
    move-result-object v0

    .line 1625
    return-object v0

    .line 1626
    :pswitch_a
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1627
    .line 1628
    .line 1629
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1630
    .line 1631
    .line 1632
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 1633
    .line 1634
    check-cast v1, Lgk;

    .line 1635
    .line 1636
    if-eqz v1, :cond_44

    .line 1637
    .line 1638
    invoke-virtual {v1}, Lgk;->n()V

    .line 1639
    .line 1640
    .line 1641
    :cond_44
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1642
    .line 1643
    check-cast v0, Lkm1;

    .line 1644
    .line 1645
    if-eqz v0, :cond_45

    .line 1646
    .line 1647
    const/4 v8, 0x0

    .line 1648
    invoke-virtual {v0, v8}, Lkm1;->a(Lte;)V

    .line 1649
    .line 1650
    .line 1651
    :cond_45
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1652
    .line 1653
    return-object v0

    .line 1654
    :pswitch_b
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1655
    .line 1656
    .line 1657
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1658
    .line 1659
    .line 1660
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 1661
    .line 1662
    check-cast v1, Lu5;

    .line 1663
    .line 1664
    iget-object v1, v1, Lu5;->e:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 1665
    .line 1666
    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    .line 1667
    .line 1668
    .line 1669
    move-result-object v1

    .line 1670
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1671
    .line 1672
    .line 1673
    :goto_33
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 1674
    .line 1675
    .line 1676
    move-result v2

    .line 1677
    if-eqz v2, :cond_46

    .line 1678
    .line 1679
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1680
    .line 1681
    .line 1682
    move-result-object v2

    .line 1683
    check-cast v2, Lqe;

    .line 1684
    .line 1685
    iget-object v3, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1686
    .line 1687
    check-cast v3, Lv5;

    .line 1688
    .line 1689
    iget v3, v3, Lv5;->a:I

    .line 1690
    .line 1691
    invoke-interface {v2, v3}, Lqe;->x(I)V

    .line 1692
    .line 1693
    .line 1694
    goto :goto_33

    .line 1695
    :cond_46
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1696
    .line 1697
    return-object v0

    .line 1698
    :pswitch_c
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1699
    .line 1700
    .line 1701
    invoke-static/range {p1 .. p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1702
    .line 1703
    .line 1704
    iget-object v1, v0, Lt5;->b0:Ljava/lang/Object;

    .line 1705
    .line 1706
    check-cast v1, Lk2;

    .line 1707
    .line 1708
    iget-object v0, v0, Lt5;->a0:Ljava/lang/Object;

    .line 1709
    .line 1710
    check-cast v0, Lv5;

    .line 1711
    .line 1712
    iget v0, v0, Lv5;->a:I

    .line 1713
    .line 1714
    invoke-virtual {v1, v0}, Lk2;->x(I)V

    .line 1715
    .line 1716
    .line 1717
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1718
    .line 1719
    return-object v0

    .line 1720
    nop

    .line 1721
    :pswitch_data_0
    .packed-switch 0x0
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
