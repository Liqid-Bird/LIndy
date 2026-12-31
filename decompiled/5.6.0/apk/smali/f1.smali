.class public final Lf1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public final synthetic b0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 12
    iput p3, p0, Lf1;->Z:I

    iput-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method public constructor <init>(Lkotlin/coroutines/Continuation;Lhj1;)V
    .locals 1

    .line 1
    const/16 v0, 0xb

    .line 2
    .line 3
    iput v0, p0, Lf1;->Z:I

    .line 4
    .line 5
    iput-object p2, p0, Lf1;->b0:Ljava/lang/Object;

    .line 6
    .line 7
    const/4 p2, 0x2

    .line 8
    invoke-direct {p0, p2, p1}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    .line 1
    iget p1, p0, Lf1;->Z:I

    .line 2
    .line 3
    iget-object p0, p0, Lf1;->b0:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch p1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    new-instance p1, Lf1;

    .line 9
    .line 10
    check-cast p0, Lbs0;

    .line 11
    .line 12
    const/16 v0, 0xd

    .line 13
    .line 14
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 15
    .line 16
    .line 17
    return-object p1

    .line 18
    :pswitch_0
    new-instance p1, Lf1;

    .line 19
    .line 20
    check-cast p0, Ljava/util/List;

    .line 21
    .line 22
    const/16 v0, 0xc

    .line 23
    .line 24
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 25
    .line 26
    .line 27
    return-object p1

    .line 28
    :pswitch_1
    new-instance p1, Lf1;

    .line 29
    .line 30
    check-cast p0, Lhj1;

    .line 31
    .line 32
    invoke-direct {p1, p2, p0}, Lf1;-><init>(Lkotlin/coroutines/Continuation;Lhj1;)V

    .line 33
    .line 34
    .line 35
    return-object p1

    .line 36
    :pswitch_2
    new-instance p1, Lf1;

    .line 37
    .line 38
    check-cast p0, Lqv;

    .line 39
    .line 40
    const/16 v0, 0xa

    .line 41
    .line 42
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 43
    .line 44
    .line 45
    return-object p1

    .line 46
    :pswitch_3
    new-instance p1, Lf1;

    .line 47
    .line 48
    check-cast p0, Ll90;

    .line 49
    .line 50
    const/16 v0, 0x9

    .line 51
    .line 52
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 53
    .line 54
    .line 55
    return-object p1

    .line 56
    :pswitch_4
    new-instance p1, Lf1;

    .line 57
    .line 58
    check-cast p0, Lb4;

    .line 59
    .line 60
    const/16 v0, 0x8

    .line 61
    .line 62
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 63
    .line 64
    .line 65
    return-object p1

    .line 66
    :pswitch_5
    new-instance p1, Lf1;

    .line 67
    .line 68
    check-cast p0, Le8;

    .line 69
    .line 70
    const/4 v0, 0x7

    .line 71
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 72
    .line 73
    .line 74
    return-object p1

    .line 75
    :pswitch_6
    new-instance p1, Lf1;

    .line 76
    .line 77
    check-cast p0, Lfd0;

    .line 78
    .line 79
    const/4 v0, 0x6

    .line 80
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 81
    .line 82
    .line 83
    return-object p1

    .line 84
    :pswitch_7
    new-instance p1, Lf1;

    .line 85
    .line 86
    check-cast p0, Lao;

    .line 87
    .line 88
    const/4 v0, 0x5

    .line 89
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 90
    .line 91
    .line 92
    return-object p1

    .line 93
    :pswitch_8
    new-instance p1, Lf1;

    .line 94
    .line 95
    check-cast p0, Lo2;

    .line 96
    .line 97
    const/4 v0, 0x4

    .line 98
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 99
    .line 100
    .line 101
    return-object p1

    .line 102
    :pswitch_9
    new-instance p1, Lf1;

    .line 103
    .line 104
    check-cast p0, Luh;

    .line 105
    .line 106
    const/4 v0, 0x3

    .line 107
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 108
    .line 109
    .line 110
    return-object p1

    .line 111
    :pswitch_a
    new-instance p1, Lf1;

    .line 112
    .line 113
    check-cast p0, Lhd;

    .line 114
    .line 115
    const/4 v0, 0x2

    .line 116
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 117
    .line 118
    .line 119
    return-object p1

    .line 120
    :pswitch_b
    new-instance p1, Lf1;

    .line 121
    .line 122
    check-cast p0, Lhc;

    .line 123
    .line 124
    const/4 v0, 0x1

    .line 125
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 126
    .line 127
    .line 128
    return-object p1

    .line 129
    :pswitch_c
    new-instance p1, Lf1;

    .line 130
    .line 131
    check-cast p0, Lg1;

    .line 132
    .line 133
    const/4 v0, 0x0

    .line 134
    invoke-direct {p1, p0, p2, v0}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 135
    .line 136
    .line 137
    return-object p1

    .line 138
    nop

    .line 139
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
    iget v0, p0, Lf1;->Z:I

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
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lf1;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lf1;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    :pswitch_1
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    check-cast p0, Lf1;

    .line 41
    .line 42
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 43
    .line 44
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    return-object p0

    .line 49
    :pswitch_2
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    check-cast p0, Lf1;

    .line 54
    .line 55
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 56
    .line 57
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    return-object p0

    .line 62
    :pswitch_3
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    check-cast p0, Lf1;

    .line 67
    .line 68
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 69
    .line 70
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    return-object p0

    .line 75
    :pswitch_4
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    check-cast p0, Lf1;

    .line 80
    .line 81
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 82
    .line 83
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    return-object p0

    .line 88
    :pswitch_5
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    check-cast p0, Lf1;

    .line 93
    .line 94
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 95
    .line 96
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object p0

    .line 100
    return-object p0

    .line 101
    :pswitch_6
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 102
    .line 103
    .line 104
    move-result-object p0

    .line 105
    check-cast p0, Lf1;

    .line 106
    .line 107
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 108
    .line 109
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    return-object p0

    .line 114
    :pswitch_7
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    check-cast p0, Lf1;

    .line 119
    .line 120
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 121
    .line 122
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    return-object p0

    .line 127
    :pswitch_8
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    check-cast p0, Lf1;

    .line 132
    .line 133
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 134
    .line 135
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    return-object p0

    .line 140
    :pswitch_9
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 141
    .line 142
    .line 143
    move-result-object p0

    .line 144
    check-cast p0, Lf1;

    .line 145
    .line 146
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 147
    .line 148
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    return-object p0

    .line 153
    :pswitch_a
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    check-cast p0, Lf1;

    .line 158
    .line 159
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 160
    .line 161
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    return-object p0

    .line 166
    :pswitch_b
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 167
    .line 168
    .line 169
    move-result-object p0

    .line 170
    check-cast p0, Lf1;

    .line 171
    .line 172
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 173
    .line 174
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    move-result-object p0

    .line 178
    return-object p0

    .line 179
    :pswitch_c
    invoke-virtual {p0, p1, p2}, Lf1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 180
    .line 181
    .line 182
    move-result-object p0

    .line 183
    check-cast p0, Lf1;

    .line 184
    .line 185
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 186
    .line 187
    invoke-virtual {p0, p1}, Lf1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object p0

    .line 191
    return-object p0

    .line 192
    nop

    .line 193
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
    .locals 8

    .line 1
    iget v0, p0, Lf1;->Z:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x2

    .line 5
    const/4 v3, 0x1

    .line 6
    const/4 v4, 0x0

    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    iget v1, p0, Lf1;->a0:I

    .line 15
    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    if-ne v1, v3, :cond_0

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
    goto :goto_2

    .line 30
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    iput v3, p0, Lf1;->a0:I

    .line 34
    .line 35
    const-wide/16 v1, 0x3e8

    .line 36
    .line 37
    invoke-static {v1, v2, p0}, Loa2;->a(JLze1;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    if-ne p1, v0, :cond_2

    .line 42
    .line 43
    move-object v4, v0

    .line 44
    goto :goto_2

    .line 45
    :cond_2
    :goto_0
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 46
    .line 47
    check-cast p1, Lbs0;

    .line 48
    .line 49
    iget-object v0, p1, Lbs0;->c:Ljava/lang/Object;

    .line 50
    .line 51
    monitor-enter v0

    .line 52
    :try_start_0
    iget-boolean v1, p1, Lbs0;->b:Z

    .line 53
    .line 54
    if-nez v1, :cond_4

    .line 55
    .line 56
    iget v1, p1, Lbs0;->a:I

    .line 57
    .line 58
    if-eqz v1, :cond_3

    .line 59
    .line 60
    goto :goto_1

    .line 61
    :cond_3
    iput-object v4, p1, Lbs0;->f:Ljava/lang/Object;

    .line 62
    .line 63
    iput-boolean v3, p1, Lbs0;->b:Z

    .line 64
    .line 65
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    .line 67
    monitor-exit v0

    .line 68
    iget-object p0, p0, Lf1;->b0:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast p0, Lbs0;

    .line 71
    .line 72
    iget-object p0, p0, Lbs0;->e:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast p0, Ld1;

    .line 75
    .line 76
    invoke-virtual {p0}, Ld1;->a()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :catchall_0
    move-exception p0

    .line 83
    goto :goto_3

    .line 84
    :cond_4
    :goto_1
    :try_start_1
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 85
    .line 86
    monitor-exit v0

    .line 87
    :goto_2
    return-object v4

    .line 88
    :goto_3
    monitor-exit v0

    .line 89
    throw p0

    .line 90
    :pswitch_0
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    iget v2, p0, Lf1;->a0:I

    .line 95
    .line 96
    if-eqz v2, :cond_6

    .line 97
    .line 98
    if-ne v2, v3, :cond_5

    .line 99
    .line 100
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    goto :goto_5

    .line 104
    :cond_5
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 105
    .line 106
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    move-object p1, v4

    .line 110
    goto :goto_5

    .line 111
    :cond_6
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 115
    .line 116
    check-cast p1, Ljava/util/List;

    .line 117
    .line 118
    new-instance v2, Ljava/util/ArrayList;

    .line 119
    .line 120
    invoke-static {p1}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 121
    .line 122
    .line 123
    move-result v4

    .line 124
    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 125
    .line 126
    .line 127
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 132
    .line 133
    .line 134
    move-result v4

    .line 135
    if-eqz v4, :cond_7

    .line 136
    .line 137
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 138
    .line 139
    .line 140
    move-result-object v4

    .line 141
    check-cast v4, Lnv;

    .line 142
    .line 143
    invoke-virtual {v4}, Lnv;->c()Lkn0;

    .line 144
    .line 145
    .line 146
    move-result-object v4

    .line 147
    invoke-static {v4}, Lct1;->d(Lkn0;)Lkn0;

    .line 148
    .line 149
    .line 150
    move-result-object v4

    .line 151
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    goto :goto_4

    .line 155
    :cond_7
    new-instance p1, Lgn0;

    .line 156
    .line 157
    new-instance v4, Ljava/util/ArrayList;

    .line 158
    .line 159
    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 160
    .line 161
    .line 162
    invoke-static {}, Lxw;->a()Lxw;

    .line 163
    .line 164
    .line 165
    move-result-object v2

    .line 166
    invoke-direct {p1, v4, v1, v2}, Lgn0;-><init>(Ljava/util/ArrayList;ZLxw;)V

    .line 167
    .line 168
    .line 169
    iput v3, p0, Lf1;->a0:I

    .line 170
    .line 171
    invoke-static {p1, p0}, Llf2;->a(Lkn0;Lze1;)Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object p1

    .line 175
    if-ne p1, v0, :cond_8

    .line 176
    .line 177
    move-object p1, v0

    .line 178
    :cond_8
    :goto_5
    return-object p1

    .line 179
    :pswitch_1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v0

    .line 183
    iget v2, p0, Lf1;->a0:I

    .line 184
    .line 185
    if-eqz v2, :cond_a

    .line 186
    .line 187
    if-ne v2, v3, :cond_9

    .line 188
    .line 189
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 190
    .line 191
    .line 192
    goto/16 :goto_9

    .line 193
    .line 194
    :cond_9
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 195
    .line 196
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    goto/16 :goto_a

    .line 200
    .line 201
    :cond_a
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 202
    .line 203
    .line 204
    const-string p1, "CXCP"

    .line 205
    .line 206
    invoke-static {p1}, Lnf2;->e(Ljava/lang/String;)Z

    .line 207
    .line 208
    .line 209
    move-result p1

    .line 210
    if-eqz p1, :cond_b

    .line 211
    .line 212
    const-string p1, "CXCP"

    .line 213
    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    .line 215
    .line 216
    const-string v5, "Closing "

    .line 217
    .line 218
    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 219
    .line 220
    .line 221
    iget-object v5, p0, Lf1;->b0:Ljava/lang/Object;

    .line 222
    .line 223
    check-cast v5, Lhj1;

    .line 224
    .line 225
    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 226
    .line 227
    .line 228
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object v2

    .line 232
    invoke-static {p1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 233
    .line 234
    .line 235
    :cond_b
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 236
    .line 237
    check-cast p1, Lhj1;

    .line 238
    .line 239
    iget-object p1, p1, Lhj1;->a:Lgk1;

    .line 240
    .line 241
    iget-object v2, p1, Lgk1;->e:Lcf1;

    .line 242
    .line 243
    invoke-virtual {v2}, Lcf1;->a()Z

    .line 244
    .line 245
    .line 246
    move-result v2

    .line 247
    if-eqz v2, :cond_11

    .line 248
    .line 249
    invoke-virtual {p1}, Lgk1;->a()Llf;

    .line 250
    .line 251
    .line 252
    move-result-object p1

    .line 253
    instance-of v2, p1, Ljava/lang/AutoCloseable;

    .line 254
    .line 255
    if-eqz v2, :cond_c

    .line 256
    .line 257
    invoke-virtual {p1}, Llf;->close()V

    .line 258
    .line 259
    .line 260
    goto :goto_7

    .line 261
    :cond_c
    instance-of v2, p1, Ljava/util/concurrent/ExecutorService;

    .line 262
    .line 263
    if-eqz v2, :cond_10

    .line 264
    .line 265
    check-cast p1, Ljava/util/concurrent/ExecutorService;

    .line 266
    .line 267
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    .line 268
    .line 269
    .line 270
    move-result-object v2

    .line 271
    if-ne p1, v2, :cond_d

    .line 272
    .line 273
    goto :goto_7

    .line 274
    :cond_d
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->isTerminated()Z

    .line 275
    .line 276
    .line 277
    move-result v2

    .line 278
    if-nez v2, :cond_11

    .line 279
    .line 280
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 281
    .line 282
    .line 283
    :cond_e
    :goto_6
    if-nez v2, :cond_f

    .line 284
    .line 285
    :try_start_2
    sget-object v5, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    .line 286
    .line 287
    const-wide/16 v6, 0x1

    .line 288
    .line 289
    invoke-interface {p1, v6, v7, v5}, Ljava/util/concurrent/ExecutorService;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z

    .line 290
    .line 291
    .line 292
    move-result v2
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_0

    .line 293
    goto :goto_6

    .line 294
    :catch_0
    if-nez v1, :cond_e

    .line 295
    .line 296
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 297
    .line 298
    .line 299
    move v1, v3

    .line 300
    goto :goto_6

    .line 301
    :cond_f
    if-eqz v1, :cond_11

    .line 302
    .line 303
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 304
    .line 305
    .line 306
    move-result-object p1

    .line 307
    invoke-virtual {p1}, Ljava/lang/Thread;->interrupt()V

    .line 308
    .line 309
    .line 310
    goto :goto_7

    .line 311
    :cond_10
    invoke-static {}, Lb5;->d()V

    .line 312
    .line 313
    .line 314
    goto :goto_a

    .line 315
    :cond_11
    :goto_7
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 316
    .line 317
    check-cast p1, Lhj1;

    .line 318
    .line 319
    iget-object p1, p1, Lhj1;->i:Lcf1;

    .line 320
    .line 321
    invoke-virtual {p1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 322
    .line 323
    .line 324
    move-result-object p1

    .line 325
    check-cast p1, Llk1;

    .line 326
    .line 327
    iget-object v1, p1, Llk1;->e:Ljava/lang/Object;

    .line 328
    .line 329
    monitor-enter v1

    .line 330
    :try_start_3
    iget-object v2, p1, Llk1;->i:Lzm;

    .line 331
    .line 332
    if-eqz v2, :cond_12

    .line 333
    .line 334
    invoke-static {}, Lnf2;->i()Z

    .line 335
    .line 336
    .line 337
    move-result p1

    .line 338
    if-eqz p1, :cond_14

    .line 339
    .line 340
    const-string p1, "CXCP"

    .line 341
    .line 342
    const-string v4, "UseCaseSurfaceManager is already stopping!"

    .line 343
    .line 344
    invoke-static {p1, v4}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 345
    .line 346
    .line 347
    goto :goto_8

    .line 348
    :catchall_1
    move-exception p0

    .line 349
    goto :goto_b

    .line 350
    :cond_12
    iget-object v2, p1, Llk1;->f:Lqv;

    .line 351
    .line 352
    if-eqz v2, :cond_13

    .line 353
    .line 354
    invoke-virtual {v2, v4}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 355
    .line 356
    .line 357
    :cond_13
    iget-object v2, p1, Llk1;->c:Lah0;

    .line 358
    .line 359
    invoke-interface {v2}, Lah0;->c()V

    .line 360
    .line 361
    .line 362
    iput-object v4, p1, Llk1;->h:Ljava/util/LinkedHashMap;

    .line 363
    .line 364
    new-instance v2, Lzm;

    .line 365
    .line 366
    invoke-direct {v2}, Lzm;-><init>()V

    .line 367
    .line 368
    .line 369
    iput-object v2, p1, Llk1;->i:Lzm;

    .line 370
    .line 371
    invoke-virtual {p1}, Llk1;->e()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 372
    .line 373
    .line 374
    :cond_14
    :goto_8
    monitor-exit v1

    .line 375
    iput v3, p0, Lf1;->a0:I

    .line 376
    .line 377
    invoke-virtual {v2, p0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 378
    .line 379
    .line 380
    move-result-object p0

    .line 381
    if-ne p0, v0, :cond_15

    .line 382
    .line 383
    move-object v4, v0

    .line 384
    goto :goto_a

    .line 385
    :cond_15
    :goto_9
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 386
    .line 387
    :goto_a
    return-object v4

    .line 388
    :goto_b
    monitor-exit v1

    .line 389
    throw p0

    .line 390
    :pswitch_2
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 391
    .line 392
    .line 393
    move-result-object v0

    .line 394
    iget v1, p0, Lf1;->a0:I

    .line 395
    .line 396
    if-eqz v1, :cond_17

    .line 397
    .line 398
    if-ne v1, v3, :cond_16

    .line 399
    .line 400
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 401
    .line 402
    .line 403
    goto :goto_c

    .line 404
    :cond_16
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 405
    .line 406
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 407
    .line 408
    .line 409
    move-object p1, v4

    .line 410
    goto :goto_c

    .line 411
    :cond_17
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 412
    .line 413
    .line 414
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 415
    .line 416
    check-cast p1, Lqv;

    .line 417
    .line 418
    iput v3, p0, Lf1;->a0:I

    .line 419
    .line 420
    invoke-virtual {p1, p0}, Lqv;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 421
    .line 422
    .line 423
    move-result-object p1

    .line 424
    if-ne p1, v0, :cond_18

    .line 425
    .line 426
    move-object p1, v0

    .line 427
    :cond_18
    :goto_c
    return-object p1

    .line 428
    :pswitch_3
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v0

    .line 432
    iget v1, p0, Lf1;->a0:I

    .line 433
    .line 434
    if-eqz v1, :cond_1a

    .line 435
    .line 436
    if-ne v1, v3, :cond_19

    .line 437
    .line 438
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 439
    .line 440
    .line 441
    goto :goto_d

    .line 442
    :cond_19
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 443
    .line 444
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 445
    .line 446
    .line 447
    move-object p1, v4

    .line 448
    goto :goto_d

    .line 449
    :cond_1a
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 450
    .line 451
    .line 452
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 453
    .line 454
    check-cast p1, Ll90;

    .line 455
    .line 456
    iput v3, p0, Lf1;->a0:I

    .line 457
    .line 458
    invoke-interface {p1, p0}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 459
    .line 460
    .line 461
    move-result-object p1

    .line 462
    if-ne p1, v0, :cond_1b

    .line 463
    .line 464
    move-object p1, v0

    .line 465
    :cond_1b
    :goto_d
    return-object p1

    .line 466
    :pswitch_4
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 467
    .line 468
    .line 469
    move-result-object v0

    .line 470
    iget v1, p0, Lf1;->a0:I

    .line 471
    .line 472
    if-eqz v1, :cond_1d

    .line 473
    .line 474
    if-ne v1, v3, :cond_1c

    .line 475
    .line 476
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 477
    .line 478
    .line 479
    goto :goto_e

    .line 480
    :cond_1c
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 481
    .line 482
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 483
    .line 484
    .line 485
    goto :goto_f

    .line 486
    :cond_1d
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 487
    .line 488
    .line 489
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 490
    .line 491
    check-cast p1, Lb4;

    .line 492
    .line 493
    iput v3, p0, Lf1;->a0:I

    .line 494
    .line 495
    new-instance v1, Llb;

    .line 496
    .line 497
    const/16 v2, 0xc

    .line 498
    .line 499
    invoke-direct {v1, p1, v4, v2}, Llb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 500
    .line 501
    .line 502
    new-instance p1, Lnd1;

    .line 503
    .line 504
    invoke-interface {p0}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 505
    .line 506
    .line 507
    move-result-object v2

    .line 508
    invoke-direct {p1, v2, p0}, Ln41;-><init>(Lkp;Lkotlin/coroutines/Continuation;)V

    .line 509
    .line 510
    .line 511
    invoke-static {p1, v3, p1, v1}, Lvh2;->a(Ln41;ZLn41;Lz90;)Ljava/lang/Object;

    .line 512
    .line 513
    .line 514
    move-result-object p0

    .line 515
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 516
    .line 517
    .line 518
    if-ne p0, v0, :cond_1e

    .line 519
    .line 520
    move-object v4, v0

    .line 521
    goto :goto_f

    .line 522
    :cond_1e
    :goto_e
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 523
    .line 524
    :goto_f
    return-object v4

    .line 525
    :pswitch_5
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 526
    .line 527
    .line 528
    move-result-object v0

    .line 529
    iget v1, p0, Lf1;->a0:I

    .line 530
    .line 531
    if-eqz v1, :cond_20

    .line 532
    .line 533
    if-ne v1, v3, :cond_1f

    .line 534
    .line 535
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 536
    .line 537
    .line 538
    goto :goto_10

    .line 539
    :cond_1f
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 540
    .line 541
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 542
    .line 543
    .line 544
    goto :goto_11

    .line 545
    :cond_20
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 546
    .line 547
    .line 548
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 549
    .line 550
    check-cast p1, Le8;

    .line 551
    .line 552
    iput v3, p0, Lf1;->a0:I

    .line 553
    .line 554
    invoke-virtual {p1, p0}, Le8;->e(Lap;)Ljava/lang/Object;

    .line 555
    .line 556
    .line 557
    move-result-object p0

    .line 558
    if-ne p0, v0, :cond_21

    .line 559
    .line 560
    move-object v4, v0

    .line 561
    goto :goto_11

    .line 562
    :cond_21
    :goto_10
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 563
    .line 564
    :goto_11
    return-object v4

    .line 565
    :pswitch_6
    iget-object v0, p0, Lf1;->b0:Ljava/lang/Object;

    .line 566
    .line 567
    check-cast v0, Lfd0;

    .line 568
    .line 569
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 570
    .line 571
    .line 572
    move-result-object v1

    .line 573
    iget v5, p0, Lf1;->a0:I

    .line 574
    .line 575
    if-eqz v5, :cond_24

    .line 576
    .line 577
    if-eq v5, v3, :cond_23

    .line 578
    .line 579
    if-ne v5, v2, :cond_22

    .line 580
    .line 581
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 582
    .line 583
    .line 584
    goto :goto_14

    .line 585
    :cond_22
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 586
    .line 587
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 588
    .line 589
    .line 590
    goto :goto_15

    .line 591
    :cond_23
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 592
    .line 593
    .line 594
    goto :goto_12

    .line 595
    :cond_24
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 596
    .line 597
    .line 598
    iget-object p1, v0, Lfd0;->a:Ljj;

    .line 599
    .line 600
    if-eqz p1, :cond_25

    .line 601
    .line 602
    iput v3, p0, Lf1;->a0:I

    .line 603
    .line 604
    invoke-virtual {p1}, Ljj;->h()Lkotlin/Unit;

    .line 605
    .line 606
    .line 607
    move-result-object p1

    .line 608
    if-ne p1, v1, :cond_25

    .line 609
    .line 610
    goto :goto_13

    .line 611
    :cond_25
    :goto_12
    iget-object p1, v0, Lfd0;->b:Ljj;

    .line 612
    .line 613
    if-eqz p1, :cond_26

    .line 614
    .line 615
    iput v2, p0, Lf1;->a0:I

    .line 616
    .line 617
    invoke-virtual {p1}, Ljj;->h()Lkotlin/Unit;

    .line 618
    .line 619
    .line 620
    move-result-object p0

    .line 621
    if-ne p0, v1, :cond_26

    .line 622
    .line 623
    :goto_13
    move-object v4, v1

    .line 624
    goto :goto_15

    .line 625
    :cond_26
    :goto_14
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 626
    .line 627
    :goto_15
    return-object v4

    .line 628
    :pswitch_7
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 629
    .line 630
    .line 631
    move-result-object v0

    .line 632
    iget v1, p0, Lf1;->a0:I

    .line 633
    .line 634
    if-eqz v1, :cond_28

    .line 635
    .line 636
    if-ne v1, v3, :cond_27

    .line 637
    .line 638
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 639
    .line 640
    .line 641
    goto :goto_17

    .line 642
    :cond_27
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 643
    .line 644
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 645
    .line 646
    .line 647
    goto :goto_18

    .line 648
    :cond_28
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 649
    .line 650
    .line 651
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 652
    .line 653
    check-cast p1, Lao;

    .line 654
    .line 655
    iput v3, p0, Lf1;->a0:I

    .line 656
    .line 657
    sget-object v1, Lct0;->V:Lct0;

    .line 658
    .line 659
    invoke-virtual {p1, v1, p0}, Lao;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 660
    .line 661
    .line 662
    move-result-object p0

    .line 663
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 664
    .line 665
    .line 666
    move-result-object p1

    .line 667
    if-ne p0, p1, :cond_29

    .line 668
    .line 669
    goto :goto_16

    .line 670
    :cond_29
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 671
    .line 672
    :goto_16
    if-ne p0, v0, :cond_2a

    .line 673
    .line 674
    move-object v4, v0

    .line 675
    goto :goto_18

    .line 676
    :cond_2a
    :goto_17
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 677
    .line 678
    :goto_18
    return-object v4

    .line 679
    :pswitch_8
    iget-object v0, p0, Lf1;->b0:Ljava/lang/Object;

    .line 680
    .line 681
    check-cast v0, Lo2;

    .line 682
    .line 683
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 684
    .line 685
    .line 686
    move-result-object v1

    .line 687
    iget v5, p0, Lf1;->a0:I

    .line 688
    .line 689
    if-eqz v5, :cond_2c

    .line 690
    .line 691
    if-ne v5, v3, :cond_2b

    .line 692
    .line 693
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 694
    .line 695
    .line 696
    goto :goto_19

    .line 697
    :cond_2b
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 698
    .line 699
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 700
    .line 701
    .line 702
    goto :goto_1b

    .line 703
    :cond_2c
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 704
    .line 705
    .line 706
    iget-object p1, v0, Lo2;->u:Ltb1;

    .line 707
    .line 708
    new-instance v5, Le1;

    .line 709
    .line 710
    invoke-direct {v5, v2, v4, v2}, Le1;-><init>(ILkotlin/coroutines/Continuation;I)V

    .line 711
    .line 712
    .line 713
    iput v3, p0, Lf1;->a0:I

    .line 714
    .line 715
    invoke-static {p1, v5, p0}, Lcd2;->a(Lq30;Lz90;Lap;)Ljava/lang/Object;

    .line 716
    .line 717
    .line 718
    move-result-object p1

    .line 719
    if-ne p1, v1, :cond_2d

    .line 720
    .line 721
    move-object v4, v1

    .line 722
    goto :goto_1b

    .line 723
    :cond_2d
    :goto_19
    check-cast p1, Lgh;

    .line 724
    .line 725
    instance-of p0, p1, Lnh;

    .line 726
    .line 727
    if-eqz p0, :cond_2e

    .line 728
    .line 729
    new-instance p0, Lcu0;

    .line 730
    .line 731
    invoke-direct {p0, v0, v4, v2}, Lcu0;-><init>(Lo2;Lte;I)V

    .line 732
    .line 733
    .line 734
    :goto_1a
    move-object v4, p0

    .line 735
    goto :goto_1b

    .line 736
    :cond_2e
    instance-of p0, p1, Lmh;

    .line 737
    .line 738
    if-eqz p0, :cond_2f

    .line 739
    .line 740
    invoke-virtual {v0}, Lo2;->a()V

    .line 741
    .line 742
    .line 743
    new-instance p0, Lcu0;

    .line 744
    .line 745
    check-cast p1, Lmh;

    .line 746
    .line 747
    iget-object p1, p1, Lmh;->a:Lte;

    .line 748
    .line 749
    invoke-direct {p0, v4, p1, v3}, Lcu0;-><init>(Lo2;Lte;I)V

    .line 750
    .line 751
    .line 752
    goto :goto_1a

    .line 753
    :cond_2f
    instance-of p0, p1, Llh;

    .line 754
    .line 755
    if-eqz p0, :cond_30

    .line 756
    .line 757
    invoke-virtual {v0}, Lo2;->a()V

    .line 758
    .line 759
    .line 760
    new-instance p0, Lcu0;

    .line 761
    .line 762
    check-cast p1, Llh;

    .line 763
    .line 764
    iget-object p1, p1, Llh;->i:Lte;

    .line 765
    .line 766
    invoke-direct {p0, v4, p1, v3}, Lcu0;-><init>(Lo2;Lte;I)V

    .line 767
    .line 768
    .line 769
    goto :goto_1a

    .line 770
    :cond_30
    instance-of p0, p1, Lvh;

    .line 771
    .line 772
    if-eqz p0, :cond_31

    .line 773
    .line 774
    invoke-virtual {v0}, Lo2;->a()V

    .line 775
    .line 776
    .line 777
    const-string p0, "Unexpected CameraState: "

    .line 778
    .line 779
    invoke-static {p0, p1}, Lb5;->t(Ljava/lang/String;Ljava/lang/Object;)V

    .line 780
    .line 781
    .line 782
    goto :goto_1b

    .line 783
    :cond_31
    invoke-static {}, Lb5;->m()V

    .line 784
    .line 785
    .line 786
    :goto_1b
    return-object v4

    .line 787
    :pswitch_9
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 788
    .line 789
    .line 790
    move-result-object v0

    .line 791
    iget v1, p0, Lf1;->a0:I

    .line 792
    .line 793
    if-eqz v1, :cond_34

    .line 794
    .line 795
    if-eq v1, v3, :cond_33

    .line 796
    .line 797
    if-ne v1, v2, :cond_32

    .line 798
    .line 799
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 800
    .line 801
    .line 802
    goto :goto_1e

    .line 803
    :cond_32
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 804
    .line 805
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 806
    .line 807
    .line 808
    goto :goto_1f

    .line 809
    :cond_33
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 810
    .line 811
    .line 812
    goto :goto_1c

    .line 813
    :cond_34
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 814
    .line 815
    .line 816
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 817
    .line 818
    check-cast p1, Luh;

    .line 819
    .line 820
    iget-object p1, p1, Luh;->c0:Ljava/lang/Object;

    .line 821
    .line 822
    check-cast p1, Lzm;

    .line 823
    .line 824
    iput v3, p0, Lf1;->a0:I

    .line 825
    .line 826
    invoke-virtual {p1, p0}, Lzm;->v(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 827
    .line 828
    .line 829
    move-result-object p1

    .line 830
    if-ne p1, v0, :cond_35

    .line 831
    .line 832
    goto :goto_1d

    .line 833
    :cond_35
    :goto_1c
    iput v2, p0, Lf1;->a0:I

    .line 834
    .line 835
    const-wide/16 v1, 0x7d0

    .line 836
    .line 837
    invoke-static {v1, v2, p0}, Loa2;->a(JLze1;)Ljava/lang/Object;

    .line 838
    .line 839
    .line 840
    move-result-object p0

    .line 841
    if-ne p0, v0, :cond_36

    .line 842
    .line 843
    :goto_1d
    move-object v4, v0

    .line 844
    goto :goto_1f

    .line 845
    :cond_36
    :goto_1e
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 846
    .line 847
    :goto_1f
    return-object v4

    .line 848
    :pswitch_a
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 849
    .line 850
    .line 851
    move-result-object v0

    .line 852
    iget v2, p0, Lf1;->a0:I

    .line 853
    .line 854
    if-eqz v2, :cond_38

    .line 855
    .line 856
    if-ne v2, v3, :cond_37

    .line 857
    .line 858
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 859
    .line 860
    .line 861
    goto :goto_22

    .line 862
    :cond_37
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 863
    .line 864
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 865
    .line 866
    .line 867
    goto :goto_23

    .line 868
    :cond_38
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 869
    .line 870
    .line 871
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 872
    .line 873
    check-cast p1, Lhd;

    .line 874
    .line 875
    iput v3, p0, Lf1;->a0:I

    .line 876
    .line 877
    const-string v2, "CXCP"

    .line 878
    .line 879
    const-string v3, "CameraBackends#shutdown"

    .line 880
    .line 881
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 882
    .line 883
    .line 884
    iget-object p1, p1, Lhd;->c:Ljava/util/LinkedHashMap;

    .line 885
    .line 886
    new-instance v3, Ljava/util/ArrayList;

    .line 887
    .line 888
    invoke-interface {p1}, Ljava/util/Map;->size()I

    .line 889
    .line 890
    .line 891
    move-result v5

    .line 892
    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 893
    .line 894
    .line 895
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 896
    .line 897
    .line 898
    move-result-object p1

    .line 899
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 900
    .line 901
    .line 902
    move-result-object p1

    .line 903
    :goto_20
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 904
    .line 905
    .line 906
    move-result v5

    .line 907
    if-eqz v5, :cond_39

    .line 908
    .line 909
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 910
    .line 911
    .line 912
    move-result-object v5

    .line 913
    check-cast v5, Ljava/util/Map$Entry;

    .line 914
    .line 915
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 916
    .line 917
    .line 918
    move-result-object v5

    .line 919
    check-cast v5, Lmb;

    .line 920
    .line 921
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 922
    .line 923
    .line 924
    const-string v6, "Camera2Backend#shutdownAsync"

    .line 925
    .line 926
    invoke-static {v2, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 927
    .line 928
    .line 929
    iget-object v6, v5, Lmb;->b:Ltc;

    .line 930
    .line 931
    iget-object v6, v6, Ltc;->e:Lwo;

    .line 932
    .line 933
    invoke-static {v6}, Lu92;->b(Lup;)V

    .line 934
    .line 935
    .line 936
    iget-object v6, v5, Lmb;->a:Log1;

    .line 937
    .line 938
    iget-object v6, v6, Log1;->a:Lup;

    .line 939
    .line 940
    new-instance v7, Llb;

    .line 941
    .line 942
    invoke-direct {v7, v5, v4, v1}, Llb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 943
    .line 944
    .line 945
    const/4 v5, 0x3

    .line 946
    invoke-static {v6, v4, v4, v7, v5}, Liw1;->a(Lup;Lr00;Lxp;Lz90;I)Lqv;

    .line 947
    .line 948
    .line 949
    move-result-object v5

    .line 950
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 951
    .line 952
    .line 953
    goto :goto_20

    .line 954
    :cond_39
    invoke-static {v3, p0}, Ltv1;->a(Ljava/util/Collection;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 955
    .line 956
    .line 957
    move-result-object p0

    .line 958
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 959
    .line 960
    .line 961
    move-result-object p1

    .line 962
    if-ne p0, p1, :cond_3a

    .line 963
    .line 964
    goto :goto_21

    .line 965
    :cond_3a
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 966
    .line 967
    :goto_21
    if-ne p0, v0, :cond_3b

    .line 968
    .line 969
    move-object v4, v0

    .line 970
    goto :goto_23

    .line 971
    :cond_3b
    :goto_22
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 972
    .line 973
    :goto_23
    return-object v4

    .line 974
    :pswitch_b
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 975
    .line 976
    .line 977
    move-result-object v0

    .line 978
    iget v1, p0, Lf1;->a0:I

    .line 979
    .line 980
    if-eqz v1, :cond_3d

    .line 981
    .line 982
    if-ne v1, v3, :cond_3c

    .line 983
    .line 984
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 985
    .line 986
    .line 987
    goto :goto_24

    .line 988
    :cond_3c
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 989
    .line 990
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 991
    .line 992
    .line 993
    goto :goto_25

    .line 994
    :cond_3d
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 995
    .line 996
    .line 997
    iget-object p1, p0, Lf1;->b0:Ljava/lang/Object;

    .line 998
    .line 999
    check-cast p1, Lhc;

    .line 1000
    .line 1001
    iget-object v1, p1, Lhc;->e0:Lcb;

    .line 1002
    .line 1003
    new-instance v2, Ldb;

    .line 1004
    .line 1005
    invoke-direct {v2, v3, p1}, Ldb;-><init>(ILjava/lang/Object;)V

    .line 1006
    .line 1007
    .line 1008
    iput v3, p0, Lf1;->a0:I

    .line 1009
    .line 1010
    invoke-virtual {v1, v2, p0}, Lmk;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 1011
    .line 1012
    .line 1013
    move-result-object p0

    .line 1014
    if-ne p0, v0, :cond_3e

    .line 1015
    .line 1016
    move-object v4, v0

    .line 1017
    goto :goto_25

    .line 1018
    :cond_3e
    :goto_24
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1019
    .line 1020
    :goto_25
    return-object v4

    .line 1021
    :pswitch_c
    iget-object v0, p0, Lf1;->b0:Ljava/lang/Object;

    .line 1022
    .line 1023
    check-cast v0, Lg1;

    .line 1024
    .line 1025
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 1026
    .line 1027
    .line 1028
    move-result-object v5

    .line 1029
    iget v6, p0, Lf1;->a0:I

    .line 1030
    .line 1031
    if-eqz v6, :cond_40

    .line 1032
    .line 1033
    if-ne v6, v3, :cond_3f

    .line 1034
    .line 1035
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1036
    .line 1037
    .line 1038
    goto :goto_26

    .line 1039
    :cond_3f
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 1040
    .line 1041
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 1042
    .line 1043
    .line 1044
    goto :goto_27

    .line 1045
    :cond_40
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 1046
    .line 1047
    .line 1048
    iget-object p1, v0, Lg1;->a:Lo2;

    .line 1049
    .line 1050
    iget-object p1, p1, Lo2;->u:Ltb1;

    .line 1051
    .line 1052
    new-instance v6, Le1;

    .line 1053
    .line 1054
    invoke-direct {v6, v2, v4, v1}, Le1;-><init>(ILkotlin/coroutines/Continuation;I)V

    .line 1055
    .line 1056
    .line 1057
    iput v3, p0, Lf1;->a0:I

    .line 1058
    .line 1059
    invoke-static {p1, v6, p0}, Lcd2;->a(Lq30;Lz90;Lap;)Ljava/lang/Object;

    .line 1060
    .line 1061
    .line 1062
    move-result-object p0

    .line 1063
    if-ne p0, v5, :cond_41

    .line 1064
    .line 1065
    move-object v4, v5

    .line 1066
    goto :goto_27

    .line 1067
    :cond_41
    :goto_26
    iget-object p0, v0, Lg1;->d:Lbs0;

    .line 1068
    .line 1069
    invoke-virtual {p0}, Lbs0;->b()V

    .line 1070
    .line 1071
    .line 1072
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 1073
    .line 1074
    :goto_27
    return-object v4

    .line 1075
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
