.class public final Lgw;
.super Landroid/view/OrientationEventListener;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ly21;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lgw;->a:I

    iput-object p2, p0, Lgw;->b:Ljava/lang/Object;

    .line 10
    invoke-direct {p0, p1}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Liw;Lm40;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lgw;->a:I

    .line 3
    .line 4
    iput-object p1, p0, Lgw;->b:Ljava/lang/Object;

    .line 5
    .line 6
    invoke-direct {p0, p2}, Landroid/view/OrientationEventListener;-><init>(Landroid/content/Context;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final onOrientationChanged(I)V
    .locals 8

    .line 1
    iget v0, p0, Lgw;->a:I

    .line 2
    .line 3
    const/16 v1, 0x2d

    .line 4
    .line 5
    const/4 v2, -0x1

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    if-ne p1, v2, :cond_0

    .line 10
    .line 11
    goto/16 :goto_6

    .line 12
    .line 13
    :cond_0
    iget-object v0, p0, Lgw;->b:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v0, Ly21;

    .line 16
    .line 17
    iget v3, v0, Ly21;->d:I

    .line 18
    .line 19
    const/4 v4, 0x1

    .line 20
    const/4 v5, 0x2

    .line 21
    const/4 v6, 0x3

    .line 22
    const/4 v7, 0x0

    .line 23
    if-ne v3, v2, :cond_5

    .line 24
    .line 25
    if-ltz p1, :cond_2

    .line 26
    .line 27
    if-ge p1, v1, :cond_2

    .line 28
    .line 29
    :cond_1
    :goto_0
    move v4, v7

    .line 30
    goto :goto_4

    .line 31
    :cond_2
    const/16 v0, 0x87

    .line 32
    .line 33
    if-gt v1, p1, :cond_3

    .line 34
    .line 35
    if-ge p1, v0, :cond_3

    .line 36
    .line 37
    :goto_1
    move v4, v6

    .line 38
    goto :goto_4

    .line 39
    :cond_3
    const/16 v1, 0xe1

    .line 40
    .line 41
    if-gt v0, p1, :cond_4

    .line 42
    .line 43
    if-ge p1, v1, :cond_4

    .line 44
    .line 45
    :goto_2
    move v4, v5

    .line 46
    goto :goto_4

    .line 47
    :cond_4
    if-gt v1, p1, :cond_1

    .line 48
    .line 49
    const/16 v0, 0x13b

    .line 50
    .line 51
    if-ge p1, v0, :cond_1

    .line 52
    .line 53
    goto :goto_4

    .line 54
    :cond_5
    if-ltz p1, :cond_6

    .line 55
    .line 56
    const/16 v1, 0x28

    .line 57
    .line 58
    if-ge p1, v1, :cond_6

    .line 59
    .line 60
    goto :goto_3

    .line 61
    :cond_6
    const/16 v1, 0x140

    .line 62
    .line 63
    if-gt v1, p1, :cond_7

    .line 64
    .line 65
    const/16 v1, 0x168

    .line 66
    .line 67
    if-ge p1, v1, :cond_7

    .line 68
    .line 69
    :goto_3
    goto :goto_0

    .line 70
    :cond_7
    const/16 v1, 0x32

    .line 71
    .line 72
    if-gt v1, p1, :cond_8

    .line 73
    .line 74
    const/16 v1, 0x82

    .line 75
    .line 76
    if-ge p1, v1, :cond_8

    .line 77
    .line 78
    goto :goto_1

    .line 79
    :cond_8
    const/16 v1, 0x8c

    .line 80
    .line 81
    if-gt v1, p1, :cond_9

    .line 82
    .line 83
    const/16 v1, 0xdc

    .line 84
    .line 85
    if-ge p1, v1, :cond_9

    .line 86
    .line 87
    goto :goto_2

    .line 88
    :cond_9
    const/16 v1, 0xe6

    .line 89
    .line 90
    if-gt v1, p1, :cond_a

    .line 91
    .line 92
    const/16 v1, 0x136

    .line 93
    .line 94
    if-ge p1, v1, :cond_a

    .line 95
    .line 96
    goto :goto_4

    .line 97
    :cond_a
    iget v4, v0, Ly21;->d:I

    .line 98
    .line 99
    :goto_4
    iget-object p0, p0, Lgw;->b:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast p0, Ly21;

    .line 102
    .line 103
    iget p1, p0, Ly21;->d:I

    .line 104
    .line 105
    if-eq p1, v4, :cond_b

    .line 106
    .line 107
    iput v4, p0, Ly21;->d:I

    .line 108
    .line 109
    iget-object p1, p0, Ly21;->a:Ljava/lang/Object;

    .line 110
    .line 111
    monitor-enter p1

    .line 112
    :try_start_0
    iget-object p0, p0, Ly21;->c:Ljava/util/LinkedHashMap;

    .line 113
    .line 114
    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    invoke-static {p0}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    .line 124
    monitor-exit p1

    .line 125
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 126
    .line 127
    .line 128
    move-result-object p0

    .line 129
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 130
    .line 131
    .line 132
    move-result p1

    .line 133
    if-eqz p1, :cond_b

    .line 134
    .line 135
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    check-cast p1, Lx21;

    .line 140
    .line 141
    invoke-virtual {p1, v4}, Lx21;->a(I)V

    .line 142
    .line 143
    .line 144
    goto :goto_5

    .line 145
    :catchall_0
    move-exception p0

    .line 146
    monitor-exit p1

    .line 147
    throw p0

    .line 148
    :cond_b
    :goto_6
    return-void

    .line 149
    :pswitch_0
    iget-object p0, p0, Lgw;->b:Ljava/lang/Object;

    .line 150
    .line 151
    check-cast p0, Liw;

    .line 152
    .line 153
    if-ne p1, v2, :cond_c

    .line 154
    .line 155
    goto :goto_7

    .line 156
    :cond_c
    add-int/2addr p1, v1

    .line 157
    div-int/lit8 p1, p1, 0x5a

    .line 158
    .line 159
    rem-int/lit8 p1, p1, 0x4

    .line 160
    .line 161
    iget v0, p0, Liw;->g:I

    .line 162
    .line 163
    if-eq p1, v0, :cond_d

    .line 164
    .line 165
    iput p1, p0, Liw;->g:I

    .line 166
    .line 167
    invoke-virtual {p0}, Liw;->b()V

    .line 168
    .line 169
    .line 170
    iget-object p1, p0, Liw;->e:Landroid/os/Handler;

    .line 171
    .line 172
    iget-object p0, p0, Liw;->f:Ls5;

    .line 173
    .line 174
    const-wide/16 v0, 0x96

    .line 175
    .line 176
    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 177
    .line 178
    .line 179
    const-wide/16 v0, 0x1f4

    .line 180
    .line 181
    invoke-virtual {p1, p0, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 182
    .line 183
    .line 184
    :cond_d
    :goto_7
    return-void

    .line 185
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
