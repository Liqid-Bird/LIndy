.class public final Lam0;
.super Lll0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:Lx10;

.field public b:Lkl0;

.field public final c:Ljava/lang/ref/WeakReference;

.field public d:I

.field public e:Z

.field public f:Z

.field public final g:Ljava/util/ArrayList;

.field public final h:Ltb1;


# direct methods
.method public constructor <init>(Lyl0;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicReference;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v0, Lx10;

    .line 10
    .line 11
    invoke-direct {v0}, Lx10;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lam0;->a:Lx10;

    .line 15
    .line 16
    sget-object v0, Lkl0;->INITIALIZED:Lkl0;

    .line 17
    .line 18
    iput-object v0, p0, Lam0;->b:Lkl0;

    .line 19
    .line 20
    new-instance v1, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object v1, p0, Lam0;->g:Ljava/util/ArrayList;

    .line 26
    .line 27
    new-instance v1, Ljava/lang/ref/WeakReference;

    .line 28
    .line 29
    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iput-object v1, p0, Lam0;->c:Ljava/lang/ref/WeakReference;

    .line 33
    .line 34
    invoke-static {v0}, Lju1;->a(Ljava/lang/Object;)Ltb1;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    iput-object p1, p0, Lam0;->h:Ltb1;

    .line 39
    .line 40
    return-void
.end method


# virtual methods
.method public final a(Lxl0;)V
    .locals 9

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string v0, "addObserver"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lam0;->d(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lam0;->b:Lkl0;

    .line 10
    .line 11
    sget-object v1, Lkl0;->DESTROYED:Lkl0;

    .line 12
    .line 13
    if-ne v0, v1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    sget-object v1, Lkl0;->INITIALIZED:Lkl0;

    .line 17
    .line 18
    :goto_0
    new-instance v0, Lzl0;

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 24
    .line 25
    .line 26
    sget-object v2, Lbm0;->a:Ljava/util/HashMap;

    .line 27
    .line 28
    instance-of v2, p1, Lvl0;

    .line 29
    .line 30
    instance-of v3, p1, Landroidx/lifecycle/DefaultLifecycleObserver;

    .line 31
    .line 32
    const/4 v4, 0x0

    .line 33
    const/4 v5, 0x0

    .line 34
    const/4 v6, 0x1

    .line 35
    if-eqz v2, :cond_1

    .line 36
    .line 37
    if-eqz v3, :cond_1

    .line 38
    .line 39
    new-instance v2, Lcv;

    .line 40
    .line 41
    move-object v3, p1

    .line 42
    check-cast v3, Landroidx/lifecycle/DefaultLifecycleObserver;

    .line 43
    .line 44
    move-object v7, p1

    .line 45
    check-cast v7, Lvl0;

    .line 46
    .line 47
    invoke-direct {v2, v5, v3, v7}, Lcv;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    goto :goto_1

    .line 51
    :cond_1
    if-eqz v3, :cond_2

    .line 52
    .line 53
    new-instance v2, Lcv;

    .line 54
    .line 55
    move-object v3, p1

    .line 56
    check-cast v3, Landroidx/lifecycle/DefaultLifecycleObserver;

    .line 57
    .line 58
    invoke-direct {v2, v5, v3, v4}, Lcv;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    goto :goto_1

    .line 62
    :cond_2
    if-eqz v2, :cond_3

    .line 63
    .line 64
    move-object v2, p1

    .line 65
    check-cast v2, Lvl0;

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    move-result-object v2

    .line 72
    invoke-static {v2}, Lbm0;->b(Ljava/lang/Class;)I

    .line 73
    .line 74
    .line 75
    move-result v3

    .line 76
    const/4 v7, 0x2

    .line 77
    if-ne v3, v7, :cond_6

    .line 78
    .line 79
    sget-object v3, Lbm0;->b:Ljava/util/HashMap;

    .line 80
    .line 81
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    .line 87
    .line 88
    check-cast v2, Ljava/util/List;

    .line 89
    .line 90
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 91
    .line 92
    .line 93
    move-result v3

    .line 94
    if-eq v3, v6, :cond_5

    .line 95
    .line 96
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 97
    .line 98
    .line 99
    move-result v3

    .line 100
    new-array v8, v3, [Lva0;

    .line 101
    .line 102
    if-gtz v3, :cond_4

    .line 103
    .line 104
    new-instance v2, Lh01;

    .line 105
    .line 106
    invoke-direct {v2, v7, v8}, Lh01;-><init>(ILjava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_4
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object p0

    .line 114
    check-cast p0, Ljava/lang/reflect/Constructor;

    .line 115
    .line 116
    invoke-static {p0, p1}, Lbm0;->a(Ljava/lang/reflect/Constructor;Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    throw v4

    .line 120
    :cond_5
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    check-cast p0, Ljava/lang/reflect/Constructor;

    .line 125
    .line 126
    invoke-static {p0, p1}, Lbm0;->a(Ljava/lang/reflect/Constructor;Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    throw v4

    .line 130
    :cond_6
    new-instance v2, Lcv;

    .line 131
    .line 132
    invoke-direct {v2, p1}, Lcv;-><init>(Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    :goto_1
    iput-object v2, v0, Lzl0;->b:Lvl0;

    .line 136
    .line 137
    iput-object v1, v0, Lzl0;->a:Lkl0;

    .line 138
    .line 139
    iget-object v1, p0, Lam0;->a:Lx10;

    .line 140
    .line 141
    invoke-virtual {v1, p1}, Lx10;->a(Ljava/lang/Object;)Ln31;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    if-eqz v2, :cond_7

    .line 146
    .line 147
    iget-object v4, v2, Ln31;->W:Ljava/lang/Object;

    .line 148
    .line 149
    goto :goto_3

    .line 150
    :cond_7
    iget-object v2, v1, Lx10;->Z:Ljava/util/HashMap;

    .line 151
    .line 152
    new-instance v3, Ln31;

    .line 153
    .line 154
    invoke-direct {v3, p1, v0}, Ln31;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 155
    .line 156
    .line 157
    iget v7, v1, Lq31;->Y:I

    .line 158
    .line 159
    add-int/2addr v7, v6

    .line 160
    iput v7, v1, Lq31;->Y:I

    .line 161
    .line 162
    iget-object v7, v1, Lq31;->W:Ln31;

    .line 163
    .line 164
    if-nez v7, :cond_8

    .line 165
    .line 166
    iput-object v3, v1, Lq31;->V:Ln31;

    .line 167
    .line 168
    iput-object v3, v1, Lq31;->W:Ln31;

    .line 169
    .line 170
    goto :goto_2

    .line 171
    :cond_8
    iput-object v3, v7, Ln31;->X:Ln31;

    .line 172
    .line 173
    iput-object v7, v3, Ln31;->Y:Ln31;

    .line 174
    .line 175
    iput-object v3, v1, Lq31;->W:Ln31;

    .line 176
    .line 177
    :goto_2
    invoke-virtual {v2, p1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 178
    .line 179
    .line 180
    :goto_3
    check-cast v4, Lzl0;

    .line 181
    .line 182
    if-eqz v4, :cond_9

    .line 183
    .line 184
    goto :goto_4

    .line 185
    :cond_9
    iget-object v1, p0, Lam0;->c:Ljava/lang/ref/WeakReference;

    .line 186
    .line 187
    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    check-cast v1, Lyl0;

    .line 192
    .line 193
    if-nez v1, :cond_a

    .line 194
    .line 195
    :goto_4
    return-void

    .line 196
    :cond_a
    iget v2, p0, Lam0;->d:I

    .line 197
    .line 198
    if-nez v2, :cond_b

    .line 199
    .line 200
    iget-boolean v2, p0, Lam0;->e:Z

    .line 201
    .line 202
    if-eqz v2, :cond_c

    .line 203
    .line 204
    :cond_b
    move v5, v6

    .line 205
    :cond_c
    invoke-virtual {p0, p1}, Lam0;->c(Lxl0;)Lkl0;

    .line 206
    .line 207
    .line 208
    move-result-object v2

    .line 209
    iget v3, p0, Lam0;->d:I

    .line 210
    .line 211
    add-int/2addr v3, v6

    .line 212
    iput v3, p0, Lam0;->d:I

    .line 213
    .line 214
    :goto_5
    iget-object v3, v0, Lzl0;->a:Lkl0;

    .line 215
    .line 216
    invoke-virtual {v3, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 217
    .line 218
    .line 219
    move-result v2

    .line 220
    if-gez v2, :cond_e

    .line 221
    .line 222
    iget-object v2, p0, Lam0;->a:Lx10;

    .line 223
    .line 224
    iget-object v2, v2, Lx10;->Z:Ljava/util/HashMap;

    .line 225
    .line 226
    invoke-virtual {v2, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 227
    .line 228
    .line 229
    move-result v2

    .line 230
    if-eqz v2, :cond_e

    .line 231
    .line 232
    iget-object v2, v0, Lzl0;->a:Lkl0;

    .line 233
    .line 234
    iget-object v3, p0, Lam0;->g:Ljava/util/ArrayList;

    .line 235
    .line 236
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 237
    .line 238
    .line 239
    sget-object v2, Ljl0;->Companion:Lhl0;

    .line 240
    .line 241
    iget-object v4, v0, Lzl0;->a:Lkl0;

    .line 242
    .line 243
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 244
    .line 245
    .line 246
    invoke-static {v4}, Lhl0;->a(Lkl0;)Ljl0;

    .line 247
    .line 248
    .line 249
    move-result-object v2

    .line 250
    if-eqz v2, :cond_d

    .line 251
    .line 252
    invoke-virtual {v0, v1, v2}, Lzl0;->a(Lyl0;Ljl0;)V

    .line 253
    .line 254
    .line 255
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 256
    .line 257
    .line 258
    move-result v2

    .line 259
    sub-int/2addr v2, v6

    .line 260
    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 261
    .line 262
    .line 263
    invoke-virtual {p0, p1}, Lam0;->c(Lxl0;)Lkl0;

    .line 264
    .line 265
    .line 266
    move-result-object v2

    .line 267
    goto :goto_5

    .line 268
    :cond_d
    const-string p0, "no event up from "

    .line 269
    .line 270
    iget-object p1, v0, Lzl0;->a:Lkl0;

    .line 271
    .line 272
    invoke-static {p0, p1}, Lb5;->x(Ljava/lang/String;Ljava/lang/Object;)V

    .line 273
    .line 274
    .line 275
    return-void

    .line 276
    :cond_e
    if-nez v5, :cond_f

    .line 277
    .line 278
    invoke-virtual {p0}, Lam0;->g()V

    .line 279
    .line 280
    .line 281
    :cond_f
    iget p1, p0, Lam0;->d:I

    .line 282
    .line 283
    add-int/lit8 p1, p1, -0x1

    .line 284
    .line 285
    iput p1, p0, Lam0;->d:I

    .line 286
    .line 287
    return-void
.end method

.method public final b(Lxl0;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string v0, "removeObserver"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lam0;->d(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    iget-object p0, p0, Lam0;->a:Lx10;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lx10;->b(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public final c(Lxl0;)Lkl0;
    .locals 3

    .line 1
    iget-object v0, p0, Lam0;->a:Lx10;

    .line 2
    .line 3
    iget-object v0, v0, Lx10;->Z:Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Ln31;

    .line 17
    .line 18
    iget-object p1, p1, Ln31;->Y:Ln31;

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    move-object p1, v2

    .line 22
    :goto_0
    if-eqz p1, :cond_1

    .line 23
    .line 24
    iget-object p1, p1, Ln31;->W:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast p1, Lzl0;

    .line 27
    .line 28
    iget-object p1, p1, Lzl0;->a:Lkl0;

    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_1
    move-object p1, v2

    .line 32
    :goto_1
    iget-object v0, p0, Lam0;->g:Ljava/util/ArrayList;

    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-nez v1, :cond_2

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    add-int/lit8 v1, v1, -0x1

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    move-object v2, v0

    .line 51
    check-cast v2, Lkl0;

    .line 52
    .line 53
    :cond_2
    iget-object p0, p0, Lam0;->b:Lkl0;

    .line 54
    .line 55
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    if-eqz p1, :cond_3

    .line 59
    .line 60
    invoke-virtual {p1, p0}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-gez v0, :cond_3

    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_3
    move-object p1, p0

    .line 68
    :goto_2
    if-eqz v2, :cond_4

    .line 69
    .line 70
    invoke-virtual {v2, p1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 71
    .line 72
    .line 73
    move-result p0

    .line 74
    if-gez p0, :cond_4

    .line 75
    .line 76
    return-object v2

    .line 77
    :cond_4
    return-object p1
.end method

.method public final d(Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-static {}, Lq4;->a()Lq4;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    if-ne p0, v0, :cond_0

    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    const-string p0, "Method "

    .line 24
    .line 25
    const-string v0, " must be called on the main thread"

    .line 26
    .line 27
    invoke-static {p0, p1, v0}, Lgp;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    throw p1
.end method

.method public final e(Ljl0;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string v0, "handleLifecycleEvent"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lam0;->d(Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Ljl0;->a()Lkl0;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, p1}, Lam0;->f(Lkl0;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final f(Lkl0;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lam0;->b:Lkl0;

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    goto :goto_1

    .line 6
    :cond_0
    sget-object v1, Lkl0;->INITIALIZED:Lkl0;

    .line 7
    .line 8
    if-ne v0, v1, :cond_2

    .line 9
    .line 10
    sget-object v0, Lkl0;->DESTROYED:Lkl0;

    .line 11
    .line 12
    if-eq p1, v0, :cond_1

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    const-string v0, "no event down from "

    .line 18
    .line 19
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    iget-object v0, p0, Lam0;->b:Lkl0;

    .line 23
    .line 24
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lam0;->c:Ljava/lang/ref/WeakReference;

    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    const-string v0, " in component "

    .line 34
    .line 35
    invoke-static {p1, v0, p0}, Lb5;->l(Ljava/lang/StringBuilder;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_2
    :goto_0
    iput-object p1, p0, Lam0;->b:Lkl0;

    .line 40
    .line 41
    iget-boolean p1, p0, Lam0;->e:Z

    .line 42
    .line 43
    const/4 v0, 0x1

    .line 44
    if-nez p1, :cond_5

    .line 45
    .line 46
    iget p1, p0, Lam0;->d:I

    .line 47
    .line 48
    if-eqz p1, :cond_3

    .line 49
    .line 50
    goto :goto_2

    .line 51
    :cond_3
    iput-boolean v0, p0, Lam0;->e:Z

    .line 52
    .line 53
    invoke-virtual {p0}, Lam0;->g()V

    .line 54
    .line 55
    .line 56
    const/4 p1, 0x0

    .line 57
    iput-boolean p1, p0, Lam0;->e:Z

    .line 58
    .line 59
    iget-object p1, p0, Lam0;->b:Lkl0;

    .line 60
    .line 61
    sget-object v0, Lkl0;->DESTROYED:Lkl0;

    .line 62
    .line 63
    if-ne p1, v0, :cond_4

    .line 64
    .line 65
    new-instance p1, Lx10;

    .line 66
    .line 67
    invoke-direct {p1}, Lx10;-><init>()V

    .line 68
    .line 69
    .line 70
    iput-object p1, p0, Lam0;->a:Lx10;

    .line 71
    .line 72
    :cond_4
    :goto_1
    return-void

    .line 73
    :cond_5
    :goto_2
    iput-boolean v0, p0, Lam0;->f:Z

    .line 74
    .line 75
    return-void
.end method

.method public final g()V
    .locals 8

    .line 1
    iget-object v0, p0, Lam0;->c:Ljava/lang/ref/WeakReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lyl0;

    .line 8
    .line 9
    if-eqz v0, :cond_b

    .line 10
    .line 11
    :cond_0
    iget-object v1, p0, Lam0;->a:Lx10;

    .line 12
    .line 13
    iget v2, v1, Lq31;->Y:I

    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    if-nez v2, :cond_1

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_1
    iget-object v1, v1, Lq31;->V:Ln31;

    .line 20
    .line 21
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 22
    .line 23
    .line 24
    iget-object v1, v1, Ln31;->W:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v1, Lzl0;

    .line 27
    .line 28
    iget-object v1, v1, Lzl0;->a:Lkl0;

    .line 29
    .line 30
    iget-object v2, p0, Lam0;->a:Lx10;

    .line 31
    .line 32
    iget-object v2, v2, Lq31;->W:Ln31;

    .line 33
    .line 34
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    iget-object v2, v2, Ln31;->W:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast v2, Lzl0;

    .line 40
    .line 41
    iget-object v2, v2, Lzl0;->a:Lkl0;

    .line 42
    .line 43
    if-ne v1, v2, :cond_2

    .line 44
    .line 45
    iget-object v1, p0, Lam0;->b:Lkl0;

    .line 46
    .line 47
    if-ne v1, v2, :cond_2

    .line 48
    .line 49
    :goto_0
    iput-boolean v3, p0, Lam0;->f:Z

    .line 50
    .line 51
    iget-object v0, p0, Lam0;->h:Ltb1;

    .line 52
    .line 53
    iget-object p0, p0, Lam0;->b:Lkl0;

    .line 54
    .line 55
    invoke-virtual {v0, p0}, Ltb1;->j(Ljava/lang/Object;)V

    .line 56
    .line 57
    .line 58
    return-void

    .line 59
    :cond_2
    iput-boolean v3, p0, Lam0;->f:Z

    .line 60
    .line 61
    iget-object v1, p0, Lam0;->b:Lkl0;

    .line 62
    .line 63
    iget-object v2, p0, Lam0;->a:Lx10;

    .line 64
    .line 65
    iget-object v2, v2, Lq31;->V:Ln31;

    .line 66
    .line 67
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    iget-object v2, v2, Ln31;->W:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v2, Lzl0;

    .line 73
    .line 74
    iget-object v2, v2, Lzl0;->a:Lkl0;

    .line 75
    .line 76
    invoke-virtual {v1, v2}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 77
    .line 78
    .line 79
    move-result v1

    .line 80
    const/4 v2, 0x1

    .line 81
    iget-object v3, p0, Lam0;->g:Ljava/util/ArrayList;

    .line 82
    .line 83
    if-gez v1, :cond_8

    .line 84
    .line 85
    iget-object v1, p0, Lam0;->a:Lx10;

    .line 86
    .line 87
    new-instance v4, Lm31;

    .line 88
    .line 89
    iget-object v5, v1, Lq31;->W:Ln31;

    .line 90
    .line 91
    iget-object v6, v1, Lq31;->V:Ln31;

    .line 92
    .line 93
    invoke-direct {v4, v5, v6, v2}, Lm31;-><init>(Ln31;Ln31;I)V

    .line 94
    .line 95
    .line 96
    iget-object v1, v1, Lq31;->X:Ljava/util/WeakHashMap;

    .line 97
    .line 98
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 99
    .line 100
    invoke-virtual {v1, v4, v5}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    :cond_3
    invoke-virtual {v4}, Lm31;->hasNext()Z

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-eqz v1, :cond_8

    .line 108
    .line 109
    iget-boolean v1, p0, Lam0;->f:Z

    .line 110
    .line 111
    if-nez v1, :cond_8

    .line 112
    .line 113
    invoke-virtual {v4}, Lm31;->next()Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v1

    .line 117
    check-cast v1, Ljava/util/Map$Entry;

    .line 118
    .line 119
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 120
    .line 121
    .line 122
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v5

    .line 126
    check-cast v5, Lxl0;

    .line 127
    .line 128
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v1

    .line 132
    check-cast v1, Lzl0;

    .line 133
    .line 134
    :goto_1
    iget-object v6, v1, Lzl0;->a:Lkl0;

    .line 135
    .line 136
    iget-object v7, p0, Lam0;->b:Lkl0;

    .line 137
    .line 138
    invoke-virtual {v6, v7}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 139
    .line 140
    .line 141
    move-result v6

    .line 142
    if-lez v6, :cond_3

    .line 143
    .line 144
    iget-boolean v6, p0, Lam0;->f:Z

    .line 145
    .line 146
    if-nez v6, :cond_3

    .line 147
    .line 148
    iget-object v6, p0, Lam0;->a:Lx10;

    .line 149
    .line 150
    iget-object v6, v6, Lx10;->Z:Ljava/util/HashMap;

    .line 151
    .line 152
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 153
    .line 154
    .line 155
    move-result v6

    .line 156
    if-eqz v6, :cond_3

    .line 157
    .line 158
    sget-object v6, Ljl0;->Companion:Lhl0;

    .line 159
    .line 160
    iget-object v7, v1, Lzl0;->a:Lkl0;

    .line 161
    .line 162
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    .line 164
    .line 165
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 166
    .line 167
    .line 168
    sget-object v6, Lgl0;->a:[I

    .line 169
    .line 170
    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    .line 171
    .line 172
    .line 173
    move-result v7

    .line 174
    aget v6, v6, v7

    .line 175
    .line 176
    if-eq v6, v2, :cond_6

    .line 177
    .line 178
    const/4 v7, 0x2

    .line 179
    if-eq v6, v7, :cond_5

    .line 180
    .line 181
    const/4 v7, 0x3

    .line 182
    if-eq v6, v7, :cond_4

    .line 183
    .line 184
    const/4 v6, 0x0

    .line 185
    goto :goto_2

    .line 186
    :cond_4
    sget-object v6, Ljl0;->ON_PAUSE:Ljl0;

    .line 187
    .line 188
    goto :goto_2

    .line 189
    :cond_5
    sget-object v6, Ljl0;->ON_STOP:Ljl0;

    .line 190
    .line 191
    goto :goto_2

    .line 192
    :cond_6
    sget-object v6, Ljl0;->ON_DESTROY:Ljl0;

    .line 193
    .line 194
    :goto_2
    if-eqz v6, :cond_7

    .line 195
    .line 196
    invoke-virtual {v6}, Ljl0;->a()Lkl0;

    .line 197
    .line 198
    .line 199
    move-result-object v7

    .line 200
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 201
    .line 202
    .line 203
    invoke-virtual {v1, v0, v6}, Lzl0;->a(Lyl0;Ljl0;)V

    .line 204
    .line 205
    .line 206
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 207
    .line 208
    .line 209
    move-result v6

    .line 210
    sub-int/2addr v6, v2

    .line 211
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    goto :goto_1

    .line 215
    :cond_7
    const-string p0, "no event down from "

    .line 216
    .line 217
    iget-object v0, v1, Lzl0;->a:Lkl0;

    .line 218
    .line 219
    invoke-static {p0, v0}, Lb5;->x(Ljava/lang/String;Ljava/lang/Object;)V

    .line 220
    .line 221
    .line 222
    return-void

    .line 223
    :cond_8
    iget-object v1, p0, Lam0;->a:Lx10;

    .line 224
    .line 225
    iget-object v1, v1, Lq31;->W:Ln31;

    .line 226
    .line 227
    iget-boolean v4, p0, Lam0;->f:Z

    .line 228
    .line 229
    if-nez v4, :cond_0

    .line 230
    .line 231
    if-eqz v1, :cond_0

    .line 232
    .line 233
    iget-object v4, p0, Lam0;->b:Lkl0;

    .line 234
    .line 235
    iget-object v1, v1, Ln31;->W:Ljava/lang/Object;

    .line 236
    .line 237
    check-cast v1, Lzl0;

    .line 238
    .line 239
    iget-object v1, v1, Lzl0;->a:Lkl0;

    .line 240
    .line 241
    invoke-virtual {v4, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 242
    .line 243
    .line 244
    move-result v1

    .line 245
    if-lez v1, :cond_0

    .line 246
    .line 247
    iget-object v1, p0, Lam0;->a:Lx10;

    .line 248
    .line 249
    new-instance v4, Lo31;

    .line 250
    .line 251
    invoke-direct {v4, v1}, Lo31;-><init>(Lq31;)V

    .line 252
    .line 253
    .line 254
    iget-object v1, v1, Lq31;->X:Ljava/util/WeakHashMap;

    .line 255
    .line 256
    sget-object v5, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 257
    .line 258
    invoke-virtual {v1, v4, v5}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    .line 260
    .line 261
    :cond_9
    invoke-virtual {v4}, Lo31;->hasNext()Z

    .line 262
    .line 263
    .line 264
    move-result v1

    .line 265
    if-eqz v1, :cond_0

    .line 266
    .line 267
    iget-boolean v1, p0, Lam0;->f:Z

    .line 268
    .line 269
    if-nez v1, :cond_0

    .line 270
    .line 271
    invoke-virtual {v4}, Lo31;->next()Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    move-result-object v1

    .line 275
    check-cast v1, Ljava/util/Map$Entry;

    .line 276
    .line 277
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 278
    .line 279
    .line 280
    move-result-object v5

    .line 281
    check-cast v5, Lxl0;

    .line 282
    .line 283
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 284
    .line 285
    .line 286
    move-result-object v1

    .line 287
    check-cast v1, Lzl0;

    .line 288
    .line 289
    :goto_3
    iget-object v6, v1, Lzl0;->a:Lkl0;

    .line 290
    .line 291
    iget-object v7, p0, Lam0;->b:Lkl0;

    .line 292
    .line 293
    invoke-virtual {v6, v7}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 294
    .line 295
    .line 296
    move-result v6

    .line 297
    if-gez v6, :cond_9

    .line 298
    .line 299
    iget-boolean v6, p0, Lam0;->f:Z

    .line 300
    .line 301
    if-nez v6, :cond_9

    .line 302
    .line 303
    iget-object v6, p0, Lam0;->a:Lx10;

    .line 304
    .line 305
    iget-object v6, v6, Lx10;->Z:Ljava/util/HashMap;

    .line 306
    .line 307
    invoke-virtual {v6, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 308
    .line 309
    .line 310
    move-result v6

    .line 311
    if-eqz v6, :cond_9

    .line 312
    .line 313
    iget-object v6, v1, Lzl0;->a:Lkl0;

    .line 314
    .line 315
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 316
    .line 317
    .line 318
    sget-object v6, Ljl0;->Companion:Lhl0;

    .line 319
    .line 320
    iget-object v7, v1, Lzl0;->a:Lkl0;

    .line 321
    .line 322
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 323
    .line 324
    .line 325
    invoke-static {v7}, Lhl0;->a(Lkl0;)Ljl0;

    .line 326
    .line 327
    .line 328
    move-result-object v6

    .line 329
    if-eqz v6, :cond_a

    .line 330
    .line 331
    invoke-virtual {v1, v0, v6}, Lzl0;->a(Lyl0;Ljl0;)V

    .line 332
    .line 333
    .line 334
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 335
    .line 336
    .line 337
    move-result v6

    .line 338
    sub-int/2addr v6, v2

    .line 339
    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 340
    .line 341
    .line 342
    goto :goto_3

    .line 343
    :cond_a
    const-string p0, "no event up from "

    .line 344
    .line 345
    iget-object v0, v1, Lzl0;->a:Lkl0;

    .line 346
    .line 347
    invoke-static {p0, v0}, Lb5;->x(Ljava/lang/String;Ljava/lang/Object;)V

    .line 348
    .line 349
    .line 350
    return-void

    .line 351
    :cond_b
    const-string p0, "LifecycleOwner of this LifecycleRegistry is already garbage collected. It is too late to change lifecycle state."

    .line 352
    .line 353
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 354
    .line 355
    .line 356
    return-void
.end method
