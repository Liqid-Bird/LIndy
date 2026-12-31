.class public final Lbz0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lr21;

.field public final b:Lwc;

.field public final c:Lyc;

.field public final d:Lup;

.field public final e:Lb4;

.field public final f:Ljava/util/LinkedHashSet;

.field public final g:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lgv0;Lr21;Lwc;Lyc;Log1;)V
    .locals 8

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p2, p0, Lbz0;->a:Lr21;

    .line 20
    .line 21
    iput-object p3, p0, Lbz0;->b:Lwc;

    .line 22
    .line 23
    iput-object p4, p0, Lbz0;->c:Lyc;

    .line 24
    .line 25
    iget-object p1, p5, Log1;->a:Lup;

    .line 26
    .line 27
    iput-object p1, p0, Lbz0;->d:Lup;

    .line 28
    .line 29
    new-instance p2, Lb4;

    .line 30
    .line 31
    new-instance v0, Lvc0;

    .line 32
    .line 33
    const/4 v6, 0x0

    .line 34
    const/4 v7, 0x5

    .line 35
    const/4 v1, 0x1

    .line 36
    const-class v3, Lbz0;

    .line 37
    .line 38
    const-string v4, "prune"

    .line 39
    .line 40
    const-string v5, "prune$camera_camera2_pipe(Ljava/util/List;)V"

    .line 41
    .line 42
    move-object v2, p0

    .line 43
    invoke-direct/range {v0 .. v7}, Lvc0;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    .line 44
    .line 45
    .line 46
    new-instance p0, Leb;

    .line 47
    .line 48
    const/16 p3, 0xb

    .line 49
    .line 50
    const/4 p4, 0x0

    .line 51
    invoke-direct {p0, v2, p4, p3}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 52
    .line 53
    .line 54
    new-instance p3, Llp;

    .line 55
    .line 56
    const/16 p5, 0x8

    .line 57
    .line 58
    invoke-direct {p3, p5}, Llp;-><init>(I)V

    .line 59
    .line 60
    .line 61
    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    .line 62
    .line 63
    .line 64
    iput-object v0, p2, Lb4;->V:Ljava/lang/Object;

    .line 65
    .line 66
    iput-object p3, p2, Lb4;->W:Ljava/lang/Object;

    .line 67
    .line 68
    iput-object p0, p2, Lb4;->X:Ljava/lang/Object;

    .line 69
    .line 70
    const/4 p0, 0x0

    .line 71
    invoke-static {p0}, Lmv1;->a(Z)Lj5;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    iput-object p0, p2, Lb4;->Y:Ljava/lang/Object;

    .line 76
    .line 77
    new-instance p0, Lh;

    .line 78
    .line 79
    const/16 p3, 0x14

    .line 80
    .line 81
    invoke-direct {p0, p3, p2}, Lh;-><init>(ILjava/lang/Object;)V

    .line 82
    .line 83
    .line 84
    const p3, 0x7fffffff

    .line 85
    .line 86
    .line 87
    const/4 v0, 0x2

    .line 88
    invoke-static {p3, p4, p0, v0}, Lky1;->a(ILy9;Ll90;I)Lga;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    iput-object p0, p2, Lb4;->Z:Ljava/lang/Object;

    .line 93
    .line 94
    new-instance p0, Ls4;

    .line 95
    .line 96
    invoke-direct {p0}, Ls4;-><init>()V

    .line 97
    .line 98
    .line 99
    iput-object p0, p2, Lb4;->a0:Ljava/lang/Object;

    .line 100
    .line 101
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    .line 103
    .line 104
    iget-object p0, p2, Lb4;->Y:Ljava/lang/Object;

    .line 105
    .line 106
    check-cast p0, Lj5;

    .line 107
    .line 108
    invoke-virtual {p0}, Lj5;->a()Z

    .line 109
    .line 110
    .line 111
    move-result p0

    .line 112
    if-eqz p0, :cond_1

    .line 113
    .line 114
    new-instance p0, Lf1;

    .line 115
    .line 116
    invoke-direct {p0, p2, p4, p5}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 117
    .line 118
    .line 119
    const/4 p3, 0x3

    .line 120
    invoke-static {p1, p4, p4, p0, p3}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    invoke-virtual {p0}, Lej0;->isCancelled()Z

    .line 125
    .line 126
    .line 127
    move-result p0

    .line 128
    if-eqz p0, :cond_0

    .line 129
    .line 130
    invoke-virtual {p2, p4}, Lb4;->d(Ljava/lang/Throwable;)V

    .line 131
    .line 132
    .line 133
    :cond_0
    iput-object p2, v2, Lbz0;->e:Lb4;

    .line 134
    .line 135
    new-instance p0, Ljava/util/LinkedHashSet;

    .line 136
    .line 137
    invoke-direct {p0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 138
    .line 139
    .line 140
    iput-object p0, v2, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 141
    .line 142
    new-instance p0, Ljava/util/ArrayList;

    .line 143
    .line 144
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    .line 145
    .line 146
    .line 147
    iput-object p0, v2, Lbz0;->g:Ljava/util/ArrayList;

    .line 148
    .line 149
    return-void

    .line 150
    :cond_1
    const-string p0, "PruningProcessingQueue cannot be re-started!"

    .line 151
    .line 152
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 153
    .line 154
    .line 155
    throw p4
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Lh11;

    .line 5
    .line 6
    invoke-direct {v0, p1}, Lh11;-><init>(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lbz0;->e:Lb4;

    .line 10
    .line 11
    iget-object p0, p0, Lb4;->Z:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lga;

    .line 14
    .line 15
    invoke-interface {p0, v0}, Lm51;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    instance-of p0, p0, Lvk;

    .line 20
    .line 21
    if-eqz p0, :cond_0

    .line 22
    .line 23
    new-instance p0, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    const-string v1, "Camera close by ID request failed for "

    .line 26
    .line 27
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    invoke-static {p1}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    const/16 p1, 0x21

    .line 38
    .line 39
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    const-string p1, "CXCP"

    .line 47
    .line 48
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 52
    .line 53
    iget-object p1, v0, Lh11;->b:Lzm;

    .line 54
    .line 55
    invoke-virtual {p1, p0}, Lej0;->S(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    :cond_0
    return-void
.end method

.method public final b(Ljava/util/Set;Lap;)Ljava/lang/Object;
    .locals 13

    .line 1
    instance-of v0, p2, Luy0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Luy0;

    .line 7
    .line 8
    iget v1, v0, Luy0;->c0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Luy0;->c0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Luy0;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Luy0;-><init>(Lbz0;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Luy0;->a0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Luy0;->c0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x0

    .line 35
    iget-object v5, p0, Lbz0;->g:Ljava/util/ArrayList;

    .line 36
    .line 37
    const/4 v6, 0x1

    .line 38
    if-eqz v2, :cond_2

    .line 39
    .line 40
    if-ne v2, v6, :cond_1

    .line 41
    .line 42
    iget-object p1, v0, Luy0;->Z:Lqy0;

    .line 43
    .line 44
    iget-object v2, v0, Luy0;->Y:Ljava/util/Iterator;

    .line 45
    .line 46
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    goto/16 :goto_5

    .line 50
    .line 51
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 52
    .line 53
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-object v3

    .line 57
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    new-instance p2, Ljava/util/ArrayList;

    .line 61
    .line 62
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 66
    .line 67
    .line 68
    move-result v2

    .line 69
    move v7, v4

    .line 70
    :cond_3
    :goto_1
    if-ge v7, v2, :cond_4

    .line 71
    .line 72
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v8

    .line 76
    add-int/lit8 v7, v7, 0x1

    .line 77
    .line 78
    move-object v9, v8

    .line 79
    check-cast v9, Lqy0;

    .line 80
    .line 81
    iget-object v9, v9, Lqy0;->a:Lm11;

    .line 82
    .line 83
    iget-object v9, v9, Lm11;->a:Lkm1;

    .line 84
    .line 85
    iget-object v9, v9, Lkm1;->a:Ljava/lang/String;

    .line 86
    .line 87
    new-instance v10, Lqf;

    .line 88
    .line 89
    invoke-direct {v10, v9}, Lqf;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    invoke-interface {p1, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    move-result v9

    .line 96
    if-eqz v9, :cond_3

    .line 97
    .line 98
    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 99
    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_4
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 103
    .line 104
    .line 105
    move-result-object p1

    .line 106
    move-object v2, p1

    .line 107
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 108
    .line 109
    .line 110
    move-result p1

    .line 111
    if-eqz p1, :cond_b

    .line 112
    .line 113
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    check-cast p1, Lqy0;

    .line 118
    .line 119
    iget-object p2, p1, Lqy0;->a:Lm11;

    .line 120
    .line 121
    iget-object v7, p2, Lm11;->a:Lkm1;

    .line 122
    .line 123
    iget-object v8, v7, Lkm1;->a:Ljava/lang/String;

    .line 124
    .line 125
    new-instance v9, Lqf;

    .line 126
    .line 127
    invoke-direct {v9, v8}, Lqf;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    invoke-static {v9}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 131
    .line 132
    .line 133
    move-result-object v8

    .line 134
    iget-object p2, p2, Lm11;->b:Ljava/util/List;

    .line 135
    .line 136
    invoke-static {p2, v8}, Lfm;->s(Ljava/lang/Iterable;Ljava/util/List;)Ljava/util/ArrayList;

    .line 137
    .line 138
    .line 139
    move-result-object p2

    .line 140
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 141
    .line 142
    .line 143
    move-result v8

    .line 144
    if-eqz v8, :cond_5

    .line 145
    .line 146
    goto :goto_4

    .line 147
    :cond_5
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 148
    .line 149
    .line 150
    move-result v8

    .line 151
    move v9, v4

    .line 152
    :goto_3
    if-ge v9, v8, :cond_9

    .line 153
    .line 154
    invoke-virtual {p2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 155
    .line 156
    .line 157
    move-result-object v10

    .line 158
    add-int/lit8 v9, v9, 0x1

    .line 159
    .line 160
    check-cast v10, Lqf;

    .line 161
    .line 162
    iget-object v10, v10, Lqf;->a:Ljava/lang/String;

    .line 163
    .line 164
    iget-object v11, p0, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 165
    .line 166
    if-eqz v11, :cond_6

    .line 167
    .line 168
    invoke-interface {v11}, Ljava/util/Collection;->isEmpty()Z

    .line 169
    .line 170
    .line 171
    move-result v12

    .line 172
    if-nez v12, :cond_8

    .line 173
    .line 174
    :cond_6
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 175
    .line 176
    .line 177
    move-result-object v11

    .line 178
    :cond_7
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    .line 179
    .line 180
    .line 181
    move-result v12

    .line 182
    if-eqz v12, :cond_8

    .line 183
    .line 184
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 185
    .line 186
    .line 187
    move-result-object v12

    .line 188
    check-cast v12, Lg1;

    .line 189
    .line 190
    iget-object v12, v12, Lg1;->a:Lo2;

    .line 191
    .line 192
    iget-object v12, v12, Lo2;->a:Ljava/lang/String;

    .line 193
    .line 194
    invoke-static {v12, v10}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    move-result v12

    .line 198
    if-eqz v12, :cond_7

    .line 199
    .line 200
    goto :goto_3

    .line 201
    :cond_8
    const-string p0, "Check failed."

    .line 202
    .line 203
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    return-object v3

    .line 207
    :cond_9
    :goto_4
    iget-object p2, p1, Lqy0;->b:Lg1;

    .line 208
    .line 209
    iget-object v8, p1, Lqy0;->c:Lgs0;

    .line 210
    .line 211
    iput-object v2, v0, Luy0;->Y:Ljava/util/Iterator;

    .line 212
    .line 213
    iput-object p1, v0, Luy0;->Z:Lqy0;

    .line 214
    .line 215
    iput v6, v0, Luy0;->c0:I

    .line 216
    .line 217
    invoke-virtual {p2, v7, v8}, Lg1;->d(Lkm1;Lgs0;)Lkotlin/Unit;

    .line 218
    .line 219
    .line 220
    move-result-object p2

    .line 221
    if-ne p2, v1, :cond_a

    .line 222
    .line 223
    return-object v1

    .line 224
    :cond_a
    :goto_5
    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    goto :goto_2

    .line 228
    :cond_b
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 229
    .line 230
    return-object p0
.end method

.method public final c(Ljava/util/ArrayList;)Lkotlin/Unit;
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    :goto_0
    if-ge v1, v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    add-int/lit8 v1, v1, 0x1

    .line 13
    .line 14
    check-cast v2, Lqy0;

    .line 15
    .line 16
    iget-object v3, v2, Lqy0;->c:Lgs0;

    .line 17
    .line 18
    invoke-virtual {v3}, Lgs0;->b()Z

    .line 19
    .line 20
    .line 21
    iget-object v3, p0, Lbz0;->g:Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 28
    .line 29
    return-object p0
.end method

.method public final d(Ljava/lang/String;Ljava/util/List;Lub;Lup;Lap;)Ljava/lang/Object;
    .locals 4

    .line 1
    instance-of v0, p5, Lvy0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p5

    .line 6
    check-cast v0, Lvy0;

    .line 7
    .line 8
    iget v1, v0, Lvy0;->d0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lvy0;->d0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lvy0;

    .line 21
    .line 22
    invoke-direct {v0, p0, p5}, Lvy0;-><init>(Lbz0;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p5, v0, Lvy0;->b0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lvy0;->d0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    iget-object p4, v0, Lvy0;->a0:Lup;

    .line 39
    .line 40
    iget-object p2, v0, Lvy0;->Z:Ljava/util/List;

    .line 41
    .line 42
    iget-object p1, v0, Lvy0;->Y:Ljava/lang/String;

    .line 43
    .line 44
    invoke-static {p5}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 49
    .line 50
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    const/4 p0, 0x0

    .line 54
    return-object p0

    .line 55
    :cond_2
    invoke-static {p5}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    new-instance p5, Ljava/lang/StringBuilder;

    .line 59
    .line 60
    const-string v2, "Opening "

    .line 61
    .line 62
    invoke-direct {p5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    invoke-static {p1}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    const-string v2, " with retries..."

    .line 73
    .line 74
    invoke-virtual {p5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object p5

    .line 81
    const-string v2, "CXCP"

    .line 82
    .line 83
    invoke-static {v2, p5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 84
    .line 85
    .line 86
    iput-object p1, v0, Lvy0;->Y:Ljava/lang/String;

    .line 87
    .line 88
    iput-object p2, v0, Lvy0;->Z:Ljava/util/List;

    .line 89
    .line 90
    iput-object p4, v0, Lvy0;->a0:Lup;

    .line 91
    .line 92
    iput v3, v0, Lvy0;->d0:I

    .line 93
    .line 94
    iget-object p5, p0, Lbz0;->a:Lr21;

    .line 95
    .line 96
    iget-object v2, p0, Lbz0;->b:Lwc;

    .line 97
    .line 98
    invoke-virtual {p5, p1, v2, p3, v0}, Lr21;->b(Ljava/lang/String;Lwc;Ll90;Lap;)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object p5

    .line 102
    if-ne p5, v1, :cond_3

    .line 103
    .line 104
    return-object v1

    .line 105
    :cond_3
    :goto_1
    check-cast p5, Lcu0;

    .line 106
    .line 107
    iget-object p3, p5, Lcu0;->a:Lo2;

    .line 108
    .line 109
    if-nez p3, :cond_4

    .line 110
    .line 111
    new-instance p0, Lny0;

    .line 112
    .line 113
    iget-object p1, p5, Lcu0;->b:Lte;

    .line 114
    .line 115
    invoke-direct {p0, p1}, Lny0;-><init>(Lte;)V

    .line 116
    .line 117
    .line 118
    return-object p0

    .line 119
    :cond_4
    new-instance p5, Loy0;

    .line 120
    .line 121
    new-instance v0, Lg1;

    .line 122
    .line 123
    new-instance v1, Lqf;

    .line 124
    .line 125
    invoke-direct {v1, p1}, Lqf;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    invoke-static {v1, p2}, Lfm;->t(Ljava/lang/Object;Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    invoke-static {p1}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    new-instance p2, Lh;

    .line 137
    .line 138
    const/16 v1, 0x13

    .line 139
    .line 140
    invoke-direct {p2, v1, p0}, Lh;-><init>(ILjava/lang/Object;)V

    .line 141
    .line 142
    .line 143
    invoke-direct {v0, p3, p1, p4, p2}, Lg1;-><init>(Lo2;Ljava/util/Set;Lup;Lh;)V

    .line 144
    .line 145
    .line 146
    invoke-direct {p5, v0}, Loy0;-><init>(Lg1;)V

    .line 147
    .line 148
    .line 149
    return-object p5
.end method

.method public final e(Lf11;Lap;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p2, Lwy0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lwy0;

    .line 7
    .line 8
    iget v1, v0, Lwy0;->b0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lwy0;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lwy0;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lwy0;-><init>(Lbz0;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lwy0;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lwy0;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x2

    .line 35
    const/4 v5, 0x1

    .line 36
    if-eqz v2, :cond_3

    .line 37
    .line 38
    if-eq v2, v5, :cond_2

    .line 39
    .line 40
    if-ne v2, v4, :cond_1

    .line 41
    .line 42
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    goto/16 :goto_4

    .line 46
    .line 47
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 48
    .line 49
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    return-object v3

    .line 53
    :cond_2
    iget-object p1, v0, Lwy0;->Y:Lf11;

    .line 54
    .line 55
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    goto :goto_2

    .line 59
    :cond_3
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    iget-object p2, p1, Lf11;->a:Lg1;

    .line 63
    .line 64
    iget-object v2, p2, Lg1;->a:Lo2;

    .line 65
    .line 66
    iget-object v2, v2, Lo2;->a:Ljava/lang/String;

    .line 67
    .line 68
    new-instance v6, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    const-string v7, "PruningCamera2DeviceManager#processRequestClose("

    .line 71
    .line 72
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v2

    .line 79
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    const/16 v2, 0x29

    .line 83
    .line 84
    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v2

    .line 91
    const-string v6, "CXCP"

    .line 92
    .line 93
    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 94
    .line 95
    .line 96
    iget-object v2, p0, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 97
    .line 98
    invoke-interface {v2, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 99
    .line 100
    .line 101
    move-result v6

    .line 102
    if-eqz v6, :cond_4

    .line 103
    .line 104
    invoke-interface {v2, p2}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    .line 108
    .line 109
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 110
    .line 111
    .line 112
    iget-object v6, p0, Lbz0;->g:Ljava/util/ArrayList;

    .line 113
    .line 114
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 115
    .line 116
    .line 117
    move-result v7

    .line 118
    const/4 v8, 0x0

    .line 119
    :goto_1
    if-ge v8, v7, :cond_6

    .line 120
    .line 121
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    move-result-object v9

    .line 125
    add-int/lit8 v8, v8, 0x1

    .line 126
    .line 127
    move-object v10, v9

    .line 128
    check-cast v10, Lqy0;

    .line 129
    .line 130
    iget-object v10, v10, Lqy0;->b:Lg1;

    .line 131
    .line 132
    if-eq v10, p2, :cond_5

    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_5
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    goto :goto_1

    .line 139
    :cond_6
    iput-object p1, v0, Lwy0;->Y:Lf11;

    .line 140
    .line 141
    iput v5, v0, Lwy0;->b0:I

    .line 142
    .line 143
    invoke-virtual {p0, v2}, Lbz0;->c(Ljava/util/ArrayList;)Lkotlin/Unit;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    if-ne p0, v1, :cond_7

    .line 148
    .line 149
    goto :goto_3

    .line 150
    :cond_7
    :goto_2
    iget-object p0, p1, Lf11;->a:Lg1;

    .line 151
    .line 152
    invoke-virtual {p0}, Lg1;->c()V

    .line 153
    .line 154
    .line 155
    iget-object p0, p1, Lf11;->a:Lg1;

    .line 156
    .line 157
    iput-object v3, v0, Lwy0;->Y:Lf11;

    .line 158
    .line 159
    iput v4, v0, Lwy0;->b0:I

    .line 160
    .line 161
    invoke-virtual {p0, v0}, Lg1;->b(Lap;)Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    if-ne p0, v1, :cond_8

    .line 166
    .line 167
    :goto_3
    return-object v1

    .line 168
    :cond_8
    :goto_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 169
    .line 170
    return-object p0
.end method

.method public final f(Lg11;Lap;)Ljava/lang/Object;
    .locals 6

    .line 1
    instance-of v0, p2, Lxy0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lxy0;

    .line 7
    .line 8
    iget v1, v0, Lxy0;->c0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lxy0;->c0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lxy0;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lxy0;-><init>(Lbz0;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lxy0;->a0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lxy0;->c0:I

    .line 32
    .line 33
    const/4 v3, 0x2

    .line 34
    const/4 v4, 0x1

    .line 35
    iget-object v5, p0, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 36
    .line 37
    if-eqz v2, :cond_3

    .line 38
    .line 39
    if-eq v2, v4, :cond_2

    .line 40
    .line 41
    if-ne v2, v3, :cond_1

    .line 42
    .line 43
    iget-object p0, v0, Lxy0;->Z:Ljava/util/Iterator;

    .line 44
    .line 45
    iget-object p1, v0, Lxy0;->Y:Lg11;

    .line 46
    .line 47
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    goto :goto_3

    .line 51
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 52
    .line 53
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    const/4 p0, 0x0

    .line 57
    return-object p0

    .line 58
    :cond_2
    iget-object p1, v0, Lxy0;->Y:Lg11;

    .line 59
    .line 60
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    goto :goto_1

    .line 64
    :cond_3
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    const-string p2, "CXCP"

    .line 68
    .line 69
    const-string v2, "PruningCamera2DeviceManager#processRequestCloseAll()"

    .line 70
    .line 71
    invoke-static {p2, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    iput-object p1, v0, Lxy0;->Y:Lg11;

    .line 75
    .line 76
    iput v4, v0, Lxy0;->c0:I

    .line 77
    .line 78
    iget-object p2, p0, Lbz0;->g:Ljava/util/ArrayList;

    .line 79
    .line 80
    invoke-virtual {p0, p2}, Lbz0;->c(Ljava/util/ArrayList;)Lkotlin/Unit;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    if-ne p0, v1, :cond_4

    .line 85
    .line 86
    goto :goto_4

    .line 87
    :cond_4
    :goto_1
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 92
    .line 93
    .line 94
    move-result p2

    .line 95
    if-eqz p2, :cond_5

    .line 96
    .line 97
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object p2

    .line 101
    check-cast p2, Lg1;

    .line 102
    .line 103
    invoke-virtual {p2}, Lg1;->c()V

    .line 104
    .line 105
    .line 106
    goto :goto_2

    .line 107
    :cond_5
    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    :cond_6
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 112
    .line 113
    .line 114
    move-result p2

    .line 115
    if-eqz p2, :cond_7

    .line 116
    .line 117
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p2

    .line 121
    check-cast p2, Lg1;

    .line 122
    .line 123
    iput-object p1, v0, Lxy0;->Y:Lg11;

    .line 124
    .line 125
    iput-object p0, v0, Lxy0;->Z:Ljava/util/Iterator;

    .line 126
    .line 127
    iput v3, v0, Lxy0;->c0:I

    .line 128
    .line 129
    invoke-virtual {p2, v0}, Lg1;->b(Lap;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object p2

    .line 133
    if-ne p2, v1, :cond_6

    .line 134
    .line 135
    :goto_4
    return-object v1

    .line 136
    :cond_7
    invoke-interface {v5}, Ljava/util/Set;->clear()V

    .line 137
    .line 138
    .line 139
    iget-object p0, p1, Lg11;->a:Lzm;

    .line 140
    .line 141
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 142
    .line 143
    invoke-virtual {p0, p1}, Lej0;->S(Ljava/lang/Object;)Z

    .line 144
    .line 145
    .line 146
    return-object p1
.end method

.method public final g(Lh11;Lap;)Ljava/lang/Object;
    .locals 11

    .line 1
    instance-of v0, p2, Lyy0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lyy0;

    .line 7
    .line 8
    iget v1, v0, Lyy0;->c0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lyy0;->c0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lyy0;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lyy0;-><init>(Lbz0;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lyy0;->a0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lyy0;->c0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x2

    .line 35
    const/4 v5, 0x1

    .line 36
    if-eqz v2, :cond_3

    .line 37
    .line 38
    if-eq v2, v5, :cond_2

    .line 39
    .line 40
    if-ne v2, v4, :cond_1

    .line 41
    .line 42
    iget-object p0, v0, Lyy0;->Y:Lh11;

    .line 43
    .line 44
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    goto/16 :goto_5

    .line 48
    .line 49
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 50
    .line 51
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    return-object v3

    .line 55
    :cond_2
    iget-object p1, v0, Lyy0;->Z:Ljava/lang/String;

    .line 56
    .line 57
    iget-object v2, v0, Lyy0;->Y:Lh11;

    .line 58
    .line 59
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    goto :goto_2

    .line 63
    :cond_3
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 64
    .line 65
    .line 66
    iget-object p2, p1, Lh11;->a:Ljava/lang/String;

    .line 67
    .line 68
    new-instance v2, Ljava/lang/StringBuilder;

    .line 69
    .line 70
    const-string v6, "PruningCamera2DeviceManager#processRequestCloseById("

    .line 71
    .line 72
    invoke-direct {v2, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    iget-object v6, p1, Lh11;->a:Ljava/lang/String;

    .line 76
    .line 77
    invoke-static {v6}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v6

    .line 81
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    const/16 v6, 0x29

    .line 85
    .line 86
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v2

    .line 93
    const-string v6, "CXCP"

    .line 94
    .line 95
    invoke-static {v6, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    .line 97
    .line 98
    new-instance v2, Ljava/util/ArrayList;

    .line 99
    .line 100
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 101
    .line 102
    .line 103
    iget-object v6, p0, Lbz0;->g:Ljava/util/ArrayList;

    .line 104
    .line 105
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 106
    .line 107
    .line 108
    move-result v7

    .line 109
    const/4 v8, 0x0

    .line 110
    :cond_4
    :goto_1
    if-ge v8, v7, :cond_5

    .line 111
    .line 112
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v9

    .line 116
    add-int/lit8 v8, v8, 0x1

    .line 117
    .line 118
    move-object v10, v9

    .line 119
    check-cast v10, Lqy0;

    .line 120
    .line 121
    iget-object v10, v10, Lqy0;->a:Lm11;

    .line 122
    .line 123
    iget-object v10, v10, Lm11;->a:Lkm1;

    .line 124
    .line 125
    iget-object v10, v10, Lkm1;->a:Ljava/lang/String;

    .line 126
    .line 127
    invoke-static {v10, p2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    move-result v10

    .line 131
    if-eqz v10, :cond_4

    .line 132
    .line 133
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    goto :goto_1

    .line 137
    :cond_5
    iput-object p1, v0, Lyy0;->Y:Lh11;

    .line 138
    .line 139
    iput-object p2, v0, Lyy0;->Z:Ljava/lang/String;

    .line 140
    .line 141
    iput v5, v0, Lyy0;->c0:I

    .line 142
    .line 143
    invoke-virtual {p0, v2}, Lbz0;->c(Ljava/util/ArrayList;)Lkotlin/Unit;

    .line 144
    .line 145
    .line 146
    move-result-object v2

    .line 147
    if-ne v2, v1, :cond_6

    .line 148
    .line 149
    goto :goto_4

    .line 150
    :cond_6
    move-object v2, p1

    .line 151
    move-object p1, p2

    .line 152
    :goto_2
    iget-object p0, p0, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 153
    .line 154
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 155
    .line 156
    .line 157
    move-result-object p2

    .line 158
    :cond_7
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 159
    .line 160
    .line 161
    move-result v5

    .line 162
    if-eqz v5, :cond_8

    .line 163
    .line 164
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object v5

    .line 168
    move-object v6, v5

    .line 169
    check-cast v6, Lg1;

    .line 170
    .line 171
    iget-object v6, v6, Lg1;->a:Lo2;

    .line 172
    .line 173
    iget-object v6, v6, Lo2;->a:Ljava/lang/String;

    .line 174
    .line 175
    invoke-static {v6, p1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 176
    .line 177
    .line 178
    move-result v6

    .line 179
    if-eqz v6, :cond_7

    .line 180
    .line 181
    goto :goto_3

    .line 182
    :cond_8
    move-object v5, v3

    .line 183
    :goto_3
    check-cast v5, Lg1;

    .line 184
    .line 185
    if-eqz v5, :cond_a

    .line 186
    .line 187
    invoke-interface {p0, v5}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    invoke-virtual {v5}, Lg1;->c()V

    .line 191
    .line 192
    .line 193
    iput-object v2, v0, Lyy0;->Y:Lh11;

    .line 194
    .line 195
    iput-object v3, v0, Lyy0;->Z:Ljava/lang/String;

    .line 196
    .line 197
    iput v4, v0, Lyy0;->c0:I

    .line 198
    .line 199
    invoke-virtual {v5, v0}, Lg1;->b(Lap;)Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    if-ne p0, v1, :cond_9

    .line 204
    .line 205
    :goto_4
    return-object v1

    .line 206
    :cond_9
    move-object p0, v2

    .line 207
    :goto_5
    move-object v2, p0

    .line 208
    :cond_a
    iget-object p0, v2, Lh11;->b:Lzm;

    .line 209
    .line 210
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 211
    .line 212
    invoke-virtual {p0, p1}, Lej0;->S(Ljava/lang/Object;)Z

    .line 213
    .line 214
    .line 215
    return-object p1
.end method

.method public final h(Lm11;Lap;)Ljava/lang/Object;
    .locals 12

    .line 1
    instance-of v0, p2, Lzy0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lzy0;

    .line 7
    .line 8
    iget v1, v0, Lzy0;->d0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lzy0;->d0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lzy0;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lzy0;-><init>(Lbz0;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lzy0;->b0:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lzy0;->d0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x0

    .line 35
    packed-switch v2, :pswitch_data_0

    .line 36
    .line 37
    .line 38
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 39
    .line 40
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    return-object v4

    .line 44
    :pswitch_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    goto/16 :goto_11

    .line 48
    .line 49
    :pswitch_1
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    goto/16 :goto_f

    .line 53
    .line 54
    :pswitch_2
    iget-object p1, v0, Lzy0;->Y:Lm11;

    .line 55
    .line 56
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    goto/16 :goto_e

    .line 60
    .line 61
    :pswitch_3
    iget-object p1, v0, Lzy0;->Z:Ljava/lang/String;

    .line 62
    .line 63
    iget-object v2, v0, Lzy0;->Y:Lm11;

    .line 64
    .line 65
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 66
    .line 67
    .line 68
    move-object v11, p2

    .line 69
    move-object p2, p1

    .line 70
    move-object p1, v2

    .line 71
    move-object v2, v0

    .line 72
    move-object v0, v11

    .line 73
    goto/16 :goto_9

    .line 74
    .line 75
    :pswitch_4
    iget-object p1, v0, Lzy0;->a0:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast p1, Ljava/util/Iterator;

    .line 78
    .line 79
    iget-object v2, v0, Lzy0;->Z:Ljava/lang/String;

    .line 80
    .line 81
    iget-object v5, v0, Lzy0;->Y:Lm11;

    .line 82
    .line 83
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    goto/16 :goto_6

    .line 87
    .line 88
    :pswitch_5
    iget-object p1, v0, Lzy0;->a0:Ljava/lang/Object;

    .line 89
    .line 90
    check-cast p1, Ljava/util/List;

    .line 91
    .line 92
    iget-object v2, v0, Lzy0;->Z:Ljava/lang/String;

    .line 93
    .line 94
    iget-object v5, v0, Lzy0;->Y:Lm11;

    .line 95
    .line 96
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 97
    .line 98
    .line 99
    goto/16 :goto_4

    .line 100
    .line 101
    :pswitch_6
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    iget-object p2, p1, Lm11;->a:Lkm1;

    .line 105
    .line 106
    iget-object v2, p2, Lkm1;->a:Ljava/lang/String;

    .line 107
    .line 108
    const-string p2, "CXCP"

    .line 109
    .line 110
    new-instance v5, Ljava/lang/StringBuilder;

    .line 111
    .line 112
    const-string v6, "PruningCamera2DeviceManager#processRequestOpen("

    .line 113
    .line 114
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v6

    .line 121
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 122
    .line 123
    .line 124
    const/16 v6, 0x29

    .line 125
    .line 126
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 127
    .line 128
    .line 129
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v5

    .line 133
    invoke-static {p2, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 134
    .line 135
    .line 136
    iget-object p2, p1, Lm11;->b:Ljava/util/List;

    .line 137
    .line 138
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    .line 139
    .line 140
    .line 141
    move-result p2

    .line 142
    if-eqz p2, :cond_2

    .line 143
    .line 144
    iget-object p2, p0, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 145
    .line 146
    new-instance v5, Ljava/util/ArrayList;

    .line 147
    .line 148
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 149
    .line 150
    .line 151
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 152
    .line 153
    .line 154
    move-result-object p2

    .line 155
    :cond_1
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 156
    .line 157
    .line 158
    move-result v6

    .line 159
    if-eqz v6, :cond_5

    .line 160
    .line 161
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object v6

    .line 165
    move-object v7, v6

    .line 166
    check-cast v7, Lg1;

    .line 167
    .line 168
    iget-object v7, v7, Lg1;->a:Lo2;

    .line 169
    .line 170
    iget-object v7, v7, Lo2;->a:Ljava/lang/String;

    .line 171
    .line 172
    invoke-static {v7, v2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result v7

    .line 176
    if-nez v7, :cond_1

    .line 177
    .line 178
    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    goto :goto_1

    .line 182
    :cond_2
    iget-object p2, p1, Lm11;->b:Ljava/util/List;

    .line 183
    .line 184
    iget-object v5, p1, Lm11;->a:Lkm1;

    .line 185
    .line 186
    iget-object v5, v5, Lkm1;->a:Ljava/lang/String;

    .line 187
    .line 188
    new-instance v6, Lqf;

    .line 189
    .line 190
    invoke-direct {v6, v5}, Lqf;-><init>(Ljava/lang/String;)V

    .line 191
    .line 192
    .line 193
    invoke-static {v6, p2}, Lfm;->t(Ljava/lang/Object;Ljava/util/Collection;)Ljava/util/ArrayList;

    .line 194
    .line 195
    .line 196
    move-result-object p2

    .line 197
    invoke-static {p2}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 198
    .line 199
    .line 200
    move-result-object p2

    .line 201
    iget-object v5, p0, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 202
    .line 203
    new-instance v6, Ljava/util/ArrayList;

    .line 204
    .line 205
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 206
    .line 207
    .line 208
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 209
    .line 210
    .line 211
    move-result-object v5

    .line 212
    :cond_3
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 213
    .line 214
    .line 215
    move-result v7

    .line 216
    if-eqz v7, :cond_4

    .line 217
    .line 218
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object v7

    .line 222
    move-object v8, v7

    .line 223
    check-cast v8, Lg1;

    .line 224
    .line 225
    iget-object v8, v8, Lg1;->b:Ljava/util/Set;

    .line 226
    .line 227
    invoke-virtual {v8, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 228
    .line 229
    .line 230
    move-result v8

    .line 231
    if-nez v8, :cond_3

    .line 232
    .line 233
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 234
    .line 235
    .line 236
    goto :goto_2

    .line 237
    :cond_4
    move-object v5, v6

    .line 238
    :cond_5
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    .line 239
    .line 240
    .line 241
    move-result p2

    .line 242
    if-nez p2, :cond_c

    .line 243
    .line 244
    iget-object p2, p0, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 245
    .line 246
    invoke-interface {p2, v5}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 247
    .line 248
    .line 249
    iget-object p2, p0, Lbz0;->g:Ljava/util/ArrayList;

    .line 250
    .line 251
    new-instance v6, Ljava/util/ArrayList;

    .line 252
    .line 253
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 254
    .line 255
    .line 256
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 257
    .line 258
    .line 259
    move-result v7

    .line 260
    move v8, v3

    .line 261
    :cond_6
    :goto_3
    if-ge v8, v7, :cond_7

    .line 262
    .line 263
    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object v9

    .line 267
    add-int/lit8 v8, v8, 0x1

    .line 268
    .line 269
    move-object v10, v9

    .line 270
    check-cast v10, Lqy0;

    .line 271
    .line 272
    iget-object v10, v10, Lqy0;->b:Lg1;

    .line 273
    .line 274
    invoke-interface {v5, v10}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 275
    .line 276
    .line 277
    move-result v10

    .line 278
    if-eqz v10, :cond_6

    .line 279
    .line 280
    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 281
    .line 282
    .line 283
    goto :goto_3

    .line 284
    :cond_7
    iput-object p1, v0, Lzy0;->Y:Lm11;

    .line 285
    .line 286
    iput-object v2, v0, Lzy0;->Z:Ljava/lang/String;

    .line 287
    .line 288
    iput-object v5, v0, Lzy0;->a0:Ljava/lang/Object;

    .line 289
    .line 290
    const/4 p2, 0x1

    .line 291
    iput p2, v0, Lzy0;->d0:I

    .line 292
    .line 293
    invoke-virtual {p0, v6}, Lbz0;->c(Ljava/util/ArrayList;)Lkotlin/Unit;

    .line 294
    .line 295
    .line 296
    move-result-object p2

    .line 297
    if-ne p2, v1, :cond_8

    .line 298
    .line 299
    goto/16 :goto_10

    .line 300
    .line 301
    :cond_8
    move-object v11, v5

    .line 302
    move-object v5, p1

    .line 303
    move-object p1, v11

    .line 304
    :goto_4
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 305
    .line 306
    .line 307
    move-result-object p2

    .line 308
    :goto_5
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    .line 309
    .line 310
    .line 311
    move-result v6

    .line 312
    if-eqz v6, :cond_9

    .line 313
    .line 314
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 315
    .line 316
    .line 317
    move-result-object v6

    .line 318
    check-cast v6, Lg1;

    .line 319
    .line 320
    invoke-virtual {v6}, Lg1;->c()V

    .line 321
    .line 322
    .line 323
    goto :goto_5

    .line 324
    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 325
    .line 326
    .line 327
    move-result-object p1

    .line 328
    :cond_a
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 329
    .line 330
    .line 331
    move-result p2

    .line 332
    if-eqz p2, :cond_b

    .line 333
    .line 334
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 335
    .line 336
    .line 337
    move-result-object p2

    .line 338
    check-cast p2, Lg1;

    .line 339
    .line 340
    iput-object v5, v0, Lzy0;->Y:Lm11;

    .line 341
    .line 342
    iput-object v2, v0, Lzy0;->Z:Ljava/lang/String;

    .line 343
    .line 344
    iput-object p1, v0, Lzy0;->a0:Ljava/lang/Object;

    .line 345
    .line 346
    const/4 v6, 0x2

    .line 347
    iput v6, v0, Lzy0;->d0:I

    .line 348
    .line 349
    invoke-virtual {p2, v0}, Lg1;->b(Lap;)Ljava/lang/Object;

    .line 350
    .line 351
    .line 352
    move-result-object p2

    .line 353
    if-ne p2, v1, :cond_a

    .line 354
    .line 355
    goto/16 :goto_10

    .line 356
    .line 357
    :cond_b
    :goto_7
    move-object p1, v2

    .line 358
    goto :goto_8

    .line 359
    :cond_c
    move-object v5, p1

    .line 360
    goto :goto_7

    .line 361
    :goto_8
    iget-object p2, p0, Lbz0;->c:Lyc;

    .line 362
    .line 363
    iget-object v2, v5, Lm11;->a:Lkm1;

    .line 364
    .line 365
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 366
    .line 367
    .line 368
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 369
    .line 370
    .line 371
    iget-object v6, p2, Lyc;->a:Ljava/lang/Object;

    .line 372
    .line 373
    monitor-enter v6

    .line 374
    :try_start_0
    iget-object p2, p2, Lyc;->b:Ljava/util/LinkedHashMap;

    .line 375
    .line 376
    new-instance v7, Lqf;

    .line 377
    .line 378
    invoke-direct {v7, p1}, Lqf;-><init>(Ljava/lang/String;)V

    .line 379
    .line 380
    .line 381
    invoke-interface {p2, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    .line 383
    .line 384
    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 385
    .line 386
    monitor-exit v6

    .line 387
    iput-object v5, v0, Lzy0;->Y:Lm11;

    .line 388
    .line 389
    iput-object p1, v0, Lzy0;->Z:Ljava/lang/String;

    .line 390
    .line 391
    iput-object v4, v0, Lzy0;->a0:Ljava/lang/Object;

    .line 392
    .line 393
    const/4 p2, 0x3

    .line 394
    iput p2, v0, Lzy0;->d0:I

    .line 395
    .line 396
    invoke-virtual {p0, p1, v5, v0}, Lbz0;->i(Ljava/lang/String;Lm11;Lap;)Ljava/lang/Object;

    .line 397
    .line 398
    .line 399
    move-result-object p2

    .line 400
    if-ne p2, v1, :cond_d

    .line 401
    .line 402
    goto/16 :goto_10

    .line 403
    .line 404
    :cond_d
    move-object v2, v0

    .line 405
    move-object v0, p2

    .line 406
    move-object p2, p1

    .line 407
    move-object p1, v5

    .line 408
    :goto_9
    check-cast v0, Lty0;

    .line 409
    .line 410
    instance-of v5, v0, Lry0;

    .line 411
    .line 412
    if-eqz v5, :cond_f

    .line 413
    .line 414
    check-cast v0, Lry0;

    .line 415
    .line 416
    iget-object p0, v0, Lry0;->a:Lte;

    .line 417
    .line 418
    if-eqz p0, :cond_e

    .line 419
    .line 420
    const-string p0, "CXCP"

    .line 421
    .line 422
    new-instance p1, Ljava/lang/StringBuilder;

    .line 423
    .line 424
    const-string v1, "Failed to retrieve active camera for "

    .line 425
    .line 426
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 427
    .line 428
    .line 429
    invoke-static {p2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 430
    .line 431
    .line 432
    move-result-object p2

    .line 433
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 434
    .line 435
    .line 436
    const-string p2, ". Last camera error was "

    .line 437
    .line 438
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 439
    .line 440
    .line 441
    iget-object p2, v0, Lry0;->a:Lte;

    .line 442
    .line 443
    iget p2, p2, Lte;->a:I

    .line 444
    .line 445
    invoke-static {p2}, Lte;->a(I)Ljava/lang/String;

    .line 446
    .line 447
    .line 448
    move-result-object p2

    .line 449
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 450
    .line 451
    .line 452
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 453
    .line 454
    .line 455
    move-result-object p1

    .line 456
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 457
    .line 458
    .line 459
    goto :goto_a

    .line 460
    :cond_e
    const-string p0, "CXCP"

    .line 461
    .line 462
    new-instance p1, Ljava/lang/StringBuilder;

    .line 463
    .line 464
    const-string v0, "Failed to retrieve active camera for "

    .line 465
    .line 466
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 467
    .line 468
    .line 469
    invoke-static {p2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 470
    .line 471
    .line 472
    move-result-object p2

    .line 473
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 474
    .line 475
    .line 476
    const-string p2, ". Camera might have been closed during opening."

    .line 477
    .line 478
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 479
    .line 480
    .line 481
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 482
    .line 483
    .line 484
    move-result-object p1

    .line 485
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 486
    .line 487
    .line 488
    :goto_a
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 489
    .line 490
    return-object p0

    .line 491
    :cond_f
    instance-of p2, v0, Lsy0;

    .line 492
    .line 493
    if-eqz p2, :cond_19

    .line 494
    .line 495
    check-cast v0, Lsy0;

    .line 496
    .line 497
    iget-object p2, v0, Lsy0;->a:Lg1;

    .line 498
    .line 499
    iget-object v0, v0, Lsy0;->b:Lgs0;

    .line 500
    .line 501
    iget-object v5, p1, Lm11;->b:Ljava/util/List;

    .line 502
    .line 503
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    .line 504
    .line 505
    .line 506
    move-result v5

    .line 507
    if-nez v5, :cond_17

    .line 508
    .line 509
    iget-object v5, p1, Lm11;->b:Ljava/util/List;

    .line 510
    .line 511
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    .line 512
    .line 513
    .line 514
    move-result v6

    .line 515
    if-eqz v6, :cond_10

    .line 516
    .line 517
    goto :goto_d

    .line 518
    :cond_10
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 519
    .line 520
    .line 521
    move-result-object v5

    .line 522
    :goto_b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 523
    .line 524
    .line 525
    move-result v6

    .line 526
    if-eqz v6, :cond_14

    .line 527
    .line 528
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 529
    .line 530
    .line 531
    move-result-object v6

    .line 532
    check-cast v6, Lqf;

    .line 533
    .line 534
    iget-object v6, v6, Lqf;->a:Ljava/lang/String;

    .line 535
    .line 536
    iget-object v7, p0, Lbz0;->g:Ljava/util/ArrayList;

    .line 537
    .line 538
    if-eqz v7, :cond_11

    .line 539
    .line 540
    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    .line 541
    .line 542
    .line 543
    move-result v8

    .line 544
    if-eqz v8, :cond_11

    .line 545
    .line 546
    goto :goto_c

    .line 547
    :cond_11
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    .line 548
    .line 549
    .line 550
    move-result v8

    .line 551
    move v9, v3

    .line 552
    :cond_12
    if-ge v9, v8, :cond_13

    .line 553
    .line 554
    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 555
    .line 556
    .line 557
    move-result-object v10

    .line 558
    add-int/lit8 v9, v9, 0x1

    .line 559
    .line 560
    check-cast v10, Lqy0;

    .line 561
    .line 562
    iget-object v10, v10, Lqy0;->b:Lg1;

    .line 563
    .line 564
    iget-object v10, v10, Lg1;->a:Lo2;

    .line 565
    .line 566
    iget-object v10, v10, Lo2;->a:Ljava/lang/String;

    .line 567
    .line 568
    invoke-static {v10, v6}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 569
    .line 570
    .line 571
    move-result v10

    .line 572
    if-eqz v10, :cond_12

    .line 573
    .line 574
    goto :goto_b

    .line 575
    :cond_13
    :goto_c
    iget-object p0, p0, Lbz0;->g:Ljava/util/ArrayList;

    .line 576
    .line 577
    new-instance v1, Lqy0;

    .line 578
    .line 579
    invoke-direct {v1, p1, p2, v0}, Lqy0;-><init>(Lm11;Lg1;Lgs0;)V

    .line 580
    .line 581
    .line 582
    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 583
    .line 584
    .line 585
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 586
    .line 587
    return-object p0

    .line 588
    :cond_14
    :goto_d
    iget-object v3, p1, Lm11;->a:Lkm1;

    .line 589
    .line 590
    iput-object p1, v2, Lzy0;->Y:Lm11;

    .line 591
    .line 592
    iput-object v4, v2, Lzy0;->Z:Ljava/lang/String;

    .line 593
    .line 594
    const/4 v5, 0x4

    .line 595
    iput v5, v2, Lzy0;->d0:I

    .line 596
    .line 597
    invoke-virtual {p2, v3, v0}, Lg1;->d(Lkm1;Lgs0;)Lkotlin/Unit;

    .line 598
    .line 599
    .line 600
    move-result-object p2

    .line 601
    if-ne p2, v1, :cond_15

    .line 602
    .line 603
    goto :goto_10

    .line 604
    :cond_15
    move-object v0, v2

    .line 605
    :goto_e
    iget-object p1, p1, Lm11;->b:Ljava/util/List;

    .line 606
    .line 607
    invoke-static {p1}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 608
    .line 609
    .line 610
    move-result-object p1

    .line 611
    iput-object v4, v0, Lzy0;->Y:Lm11;

    .line 612
    .line 613
    const/4 p2, 0x5

    .line 614
    iput p2, v0, Lzy0;->d0:I

    .line 615
    .line 616
    invoke-virtual {p0, p1, v0}, Lbz0;->b(Ljava/util/Set;Lap;)Ljava/lang/Object;

    .line 617
    .line 618
    .line 619
    move-result-object p0

    .line 620
    if-ne p0, v1, :cond_16

    .line 621
    .line 622
    goto :goto_10

    .line 623
    :cond_16
    :goto_f
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 624
    .line 625
    return-object p0

    .line 626
    :cond_17
    iget-object p0, p1, Lm11;->a:Lkm1;

    .line 627
    .line 628
    iput-object v4, v2, Lzy0;->Y:Lm11;

    .line 629
    .line 630
    iput-object v4, v2, Lzy0;->Z:Ljava/lang/String;

    .line 631
    .line 632
    const/4 p1, 0x6

    .line 633
    iput p1, v2, Lzy0;->d0:I

    .line 634
    .line 635
    invoke-virtual {p2, p0, v0}, Lg1;->d(Lkm1;Lgs0;)Lkotlin/Unit;

    .line 636
    .line 637
    .line 638
    move-result-object p0

    .line 639
    if-ne p0, v1, :cond_18

    .line 640
    .line 641
    :goto_10
    return-object v1

    .line 642
    :cond_18
    :goto_11
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 643
    .line 644
    return-object p0

    .line 645
    :cond_19
    const-string p0, "Check failed."

    .line 646
    .line 647
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 648
    .line 649
    .line 650
    return-object v4

    .line 651
    :catchall_0
    move-exception p0

    .line 652
    monitor-exit v6

    .line 653
    throw p0

    .line 654
    nop

    .line 655
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Ljava/lang/String;Lm11;Lap;)Ljava/lang/Object;
    .locals 13

    .line 1
    move-object/from16 v1, p3

    .line 2
    .line 3
    instance-of v2, v1, Laz0;

    .line 4
    .line 5
    if-eqz v2, :cond_0

    .line 6
    .line 7
    move-object v2, v1

    .line 8
    check-cast v2, Laz0;

    .line 9
    .line 10
    iget v3, v2, Laz0;->e0:I

    .line 11
    .line 12
    const/high16 v4, -0x80000000

    .line 13
    .line 14
    and-int v5, v3, v4

    .line 15
    .line 16
    if-eqz v5, :cond_0

    .line 17
    .line 18
    sub-int/2addr v3, v4

    .line 19
    iput v3, v2, Laz0;->e0:I

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    new-instance v2, Laz0;

    .line 23
    .line 24
    invoke-direct {v2, p0, v1}, Laz0;-><init>(Lbz0;Lap;)V

    .line 25
    .line 26
    .line 27
    :goto_0
    iget-object v1, v2, Laz0;->c0:Ljava/lang/Object;

    .line 28
    .line 29
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v6

    .line 33
    iget v3, v2, Laz0;->e0:I

    .line 34
    .line 35
    const/4 v4, 0x2

    .line 36
    const/4 v5, 0x1

    .line 37
    iget-object v7, p0, Lbz0;->f:Ljava/util/LinkedHashSet;

    .line 38
    .line 39
    const/4 v8, 0x0

    .line 40
    if-eqz v3, :cond_3

    .line 41
    .line 42
    if-eq v3, v5, :cond_2

    .line 43
    .line 44
    if-ne v3, v4, :cond_1

    .line 45
    .line 46
    iget-object v0, v2, Laz0;->Z:Lm11;

    .line 47
    .line 48
    iget-object v2, v2, Laz0;->Y:Ljava/lang/String;

    .line 49
    .line 50
    invoke-static {v1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    goto/16 :goto_5

    .line 54
    .line 55
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 56
    .line 57
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    return-object v8

    .line 61
    :cond_2
    iget-object v3, v2, Laz0;->b0:Lg1;

    .line 62
    .line 63
    iget-object v9, v2, Laz0;->a0:Ljava/util/Iterator;

    .line 64
    .line 65
    iget-object v10, v2, Laz0;->Z:Lm11;

    .line 66
    .line 67
    iget-object v11, v2, Laz0;->Y:Ljava/lang/String;

    .line 68
    .line 69
    invoke-static {v1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 70
    .line 71
    .line 72
    move-object v1, v11

    .line 73
    goto :goto_2

    .line 74
    :cond_3
    invoke-static {v1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    move-object v9, p2

    .line 82
    move-object v3, v1

    .line 83
    move-object v1, p1

    .line 84
    :cond_4
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 85
    .line 86
    .line 87
    move-result v10

    .line 88
    if-eqz v10, :cond_7

    .line 89
    .line 90
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v10

    .line 94
    check-cast v10, Lg1;

    .line 95
    .line 96
    iget-object v11, v10, Lg1;->a:Lo2;

    .line 97
    .line 98
    iget-object v11, v11, Lo2;->a:Ljava/lang/String;

    .line 99
    .line 100
    invoke-static {v11, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v11

    .line 104
    if-eqz v11, :cond_4

    .line 105
    .line 106
    invoke-virtual {v10}, Lg1;->a()Lgs0;

    .line 107
    .line 108
    .line 109
    move-result-object v11

    .line 110
    if-eqz v11, :cond_5

    .line 111
    .line 112
    goto :goto_3

    .line 113
    :cond_5
    invoke-virtual {v10}, Lg1;->c()V

    .line 114
    .line 115
    .line 116
    iput-object v1, v2, Laz0;->Y:Ljava/lang/String;

    .line 117
    .line 118
    iput-object v9, v2, Laz0;->Z:Lm11;

    .line 119
    .line 120
    iput-object v3, v2, Laz0;->a0:Ljava/util/Iterator;

    .line 121
    .line 122
    iput-object v10, v2, Laz0;->b0:Lg1;

    .line 123
    .line 124
    iput v5, v2, Laz0;->e0:I

    .line 125
    .line 126
    invoke-virtual {v10, v2}, Lg1;->b(Lap;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object v11

    .line 130
    if-ne v11, v6, :cond_6

    .line 131
    .line 132
    goto :goto_4

    .line 133
    :cond_6
    move-object v12, v9

    .line 134
    move-object v9, v3

    .line 135
    move-object v3, v10

    .line 136
    move-object v10, v12

    .line 137
    :goto_2
    invoke-interface {v7, v3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    move-object v3, v9

    .line 141
    move-object v9, v10

    .line 142
    goto :goto_1

    .line 143
    :cond_7
    move-object v10, v8

    .line 144
    move-object v11, v10

    .line 145
    :goto_3
    if-nez v10, :cond_c

    .line 146
    .line 147
    iget-object v3, v9, Lm11;->b:Ljava/util/List;

    .line 148
    .line 149
    move-object v5, v3

    .line 150
    iget-object v3, v9, Lm11;->d:Lub;

    .line 151
    .line 152
    iput-object v1, v2, Laz0;->Y:Ljava/lang/String;

    .line 153
    .line 154
    iput-object v9, v2, Laz0;->Z:Lm11;

    .line 155
    .line 156
    iput-object v8, v2, Laz0;->a0:Ljava/util/Iterator;

    .line 157
    .line 158
    iput-object v8, v2, Laz0;->b0:Lg1;

    .line 159
    .line 160
    iput v4, v2, Laz0;->e0:I

    .line 161
    .line 162
    iget-object v4, p0, Lbz0;->d:Lup;

    .line 163
    .line 164
    move-object v0, v5

    .line 165
    move-object v5, v2

    .line 166
    move-object v2, v0

    .line 167
    move-object v0, p0

    .line 168
    invoke-virtual/range {v0 .. v5}, Lbz0;->d(Ljava/lang/String;Ljava/util/List;Lub;Lup;Lap;)Ljava/lang/Object;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    if-ne v0, v6, :cond_8

    .line 173
    .line 174
    :goto_4
    return-object v6

    .line 175
    :cond_8
    move-object v2, v1

    .line 176
    move-object v1, v0

    .line 177
    move-object v0, v9

    .line 178
    :goto_5
    check-cast v1, Lpy0;

    .line 179
    .line 180
    instance-of v3, v1, Loy0;

    .line 181
    .line 182
    const-string v4, "PruningCameraDeviceManager: Failed to open "

    .line 183
    .line 184
    const-string v5, "CXCP"

    .line 185
    .line 186
    if-eqz v3, :cond_a

    .line 187
    .line 188
    check-cast v1, Loy0;

    .line 189
    .line 190
    iget-object v10, v1, Loy0;->a:Lg1;

    .line 191
    .line 192
    invoke-virtual {v10}, Lg1;->a()Lgs0;

    .line 193
    .line 194
    .line 195
    move-result-object v11

    .line 196
    if-eqz v11, :cond_9

    .line 197
    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    .line 199
    .line 200
    const-string v1, "PruningCameraDeviceManager: "

    .line 201
    .line 202
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 203
    .line 204
    .line 205
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 206
    .line 207
    .line 208
    move-result-object v1

    .line 209
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 210
    .line 211
    .line 212
    const-string v1, " opened successfully"

    .line 213
    .line 214
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    .line 216
    .line 217
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 218
    .line 219
    .line 220
    move-result-object v0

    .line 221
    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    .line 223
    .line 224
    invoke-interface {v7, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 225
    .line 226
    .line 227
    goto :goto_6

    .line 228
    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    .line 229
    .line 230
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v2

    .line 237
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 238
    .line 239
    .line 240
    const-string v2, ": Camera may have been closed (possibly due to an error) immediately after opening"

    .line 241
    .line 242
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 243
    .line 244
    .line 245
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v1

    .line 249
    invoke-static {v5, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    .line 251
    .line 252
    iget-object v0, v0, Lm11;->a:Lkm1;

    .line 253
    .line 254
    invoke-virtual {v0, v8}, Lkm1;->a(Lte;)V

    .line 255
    .line 256
    .line 257
    new-instance v0, Lry0;

    .line 258
    .line 259
    invoke-direct {v0, v8}, Lry0;-><init>(Lte;)V

    .line 260
    .line 261
    .line 262
    return-object v0

    .line 263
    :cond_a
    instance-of v3, v1, Lny0;

    .line 264
    .line 265
    if-eqz v3, :cond_b

    .line 266
    .line 267
    new-instance v3, Ljava/lang/StringBuilder;

    .line 268
    .line 269
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 270
    .line 271
    .line 272
    invoke-static {v2}, Lqf;->b(Ljava/lang/String;)Ljava/lang/String;

    .line 273
    .line 274
    .line 275
    move-result-object v2

    .line 276
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 277
    .line 278
    .line 279
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v2

    .line 283
    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 284
    .line 285
    .line 286
    iget-object v0, v0, Lm11;->a:Lkm1;

    .line 287
    .line 288
    check-cast v1, Lny0;

    .line 289
    .line 290
    iget-object v1, v1, Lny0;->a:Lte;

    .line 291
    .line 292
    invoke-virtual {v0, v1}, Lkm1;->a(Lte;)V

    .line 293
    .line 294
    .line 295
    new-instance v0, Lry0;

    .line 296
    .line 297
    invoke-direct {v0, v1}, Lry0;-><init>(Lte;)V

    .line 298
    .line 299
    .line 300
    return-object v0

    .line 301
    :cond_b
    invoke-static {}, Lb5;->m()V

    .line 302
    .line 303
    .line 304
    return-object v8

    .line 305
    :cond_c
    :goto_6
    new-instance v0, Lsy0;

    .line 306
    .line 307
    if-eqz v11, :cond_d

    .line 308
    .line 309
    invoke-direct {v0, v10, v11}, Lsy0;-><init>(Lg1;Lgs0;)V

    .line 310
    .line 311
    .line 312
    return-object v0

    .line 313
    :cond_d
    const-string v0, "Required value was null."

    .line 314
    .line 315
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 316
    .line 317
    .line 318
    return-object v8
.end method
