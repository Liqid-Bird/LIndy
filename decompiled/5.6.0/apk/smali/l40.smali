.class public final Ll40;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/window/OnBackAnimationCallback;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ll40;->a:I

    .line 2
    .line 3
    iput-object p2, p0, Ll40;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onBackCancelled()V
    .locals 5

    .line 1
    iget v0, p0, Ll40;->a:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    iget-object p0, p0, Ll40;->b:Ljava/lang/Object;

    .line 5
    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    check-cast p0, Lnt0;

    .line 10
    .line 11
    iget-object v0, p0, Lls0;->a:Lx0;

    .line 12
    .line 13
    if-eqz v0, :cond_5

    .line 14
    .line 15
    iget-boolean v2, p0, Lls0;->b:Z

    .line 16
    .line 17
    if-nez v2, :cond_0

    .line 18
    .line 19
    invoke-virtual {v0, p0, v1}, Lx0;->l(Lls0;Ljs0;)V

    .line 20
    .line 21
    .line 22
    :cond_0
    iget-object v0, v0, Lx0;->X:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v0, Lms0;

    .line 25
    .line 26
    iget-object v2, v0, Lms0;->h:Lls0;

    .line 27
    .line 28
    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    const/4 v3, 0x0

    .line 33
    if-eqz v2, :cond_4

    .line 34
    .line 35
    iget v2, v0, Lms0;->g:I

    .line 36
    .line 37
    const/4 v4, -0x1

    .line 38
    if-eq v4, v2, :cond_1

    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    iget-object v2, v0, Lms0;->f:Lot0;

    .line 42
    .line 43
    if-nez v2, :cond_2

    .line 44
    .line 45
    invoke-virtual {v0, v4}, Lms0;->c(I)Lot0;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    :cond_2
    iput-object v1, v0, Lms0;->f:Lot0;

    .line 50
    .line 51
    iput v3, v0, Lms0;->g:I

    .line 52
    .line 53
    iput-object v1, v0, Lms0;->h:Lls0;

    .line 54
    .line 55
    if-eqz v2, :cond_3

    .line 56
    .line 57
    invoke-virtual {v2}, Lot0;->a()V

    .line 58
    .line 59
    .line 60
    :cond_3
    iget-object v0, v0, Lms0;->a:Ltb1;

    .line 61
    .line 62
    sget-object v2, Lns0;->a:Lns0;

    .line 63
    .line 64
    invoke-virtual {v0, v1, v2}, Ltb1;->k(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    :cond_4
    :goto_0
    iput-boolean v3, p0, Lls0;->b:Z

    .line 68
    .line 69
    goto :goto_1

    .line 70
    :cond_5
    const-string p0, "This input is not added to any dispatcher."

    .line 71
    .line 72
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    :goto_1
    return-void

    .line 76
    :pswitch_0
    check-cast p0, Lm40;

    .line 77
    .line 78
    const-string v0, "cancelBackGesture"

    .line 79
    .line 80
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    if-eqz v2, :cond_7

    .line 85
    .line 86
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 87
    .line 88
    invoke-virtual {p0}, Lp40;->c()V

    .line 89
    .line 90
    .line 91
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 92
    .line 93
    if-eqz p0, :cond_6

    .line 94
    .line 95
    iget-object p0, p0, Lv40;->j:Lyc0;

    .line 96
    .line 97
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 98
    .line 99
    check-cast p0, Lx0;

    .line 100
    .line 101
    invoke-virtual {p0, v0, v1, v1}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 102
    .line 103
    .line 104
    goto :goto_2

    .line 105
    :cond_6
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 106
    .line 107
    const-string v0, "Invoked cancelBackGesture() before FlutterFragment was attached to an Activity."

    .line 108
    .line 109
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    :cond_7
    :goto_2
    return-void

    .line 113
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onBackInvoked()V
    .locals 2

    .line 1
    iget v0, p0, Ll40;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Ll40;->b:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lnt0;

    .line 9
    .line 10
    invoke-virtual {p0}, Lls0;->a()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    check-cast p0, Lm40;

    .line 15
    .line 16
    const-string v0, "commitBackGesture"

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 25
    .line 26
    invoke-virtual {p0}, Lp40;->c()V

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 30
    .line 31
    if-eqz p0, :cond_0

    .line 32
    .line 33
    iget-object p0, p0, Lv40;->j:Lyc0;

    .line 34
    .line 35
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast p0, Lx0;

    .line 38
    .line 39
    const/4 v1, 0x0

    .line 40
    invoke-virtual {p0, v0, v1, v1}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_0
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 45
    .line 46
    const-string v0, "Invoked commitBackGesture() before FlutterFragment was attached to an Activity."

    .line 47
    .line 48
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    :cond_1
    :goto_0
    return-void

    .line 52
    nop

    .line 53
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onBackProgressed(Landroid/window/BackEvent;)V
    .locals 13

    .line 1
    iget v0, p0, Ll40;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Ll40;->b:Ljava/lang/Object;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    check-cast p0, Lnt0;

    .line 13
    .line 14
    invoke-static {p1}, Lcg2;->a(Landroid/window/BackEvent;)Ljs0;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iget-object v0, p0, Lls0;->a:Lx0;

    .line 19
    .line 20
    if-eqz v0, :cond_9

    .line 21
    .line 22
    iget-boolean v2, p0, Lls0;->b:Z

    .line 23
    .line 24
    if-eqz v2, :cond_a

    .line 25
    .line 26
    iget-object v0, v0, Lx0;->X:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Lms0;

    .line 29
    .line 30
    iget-object v2, v0, Lms0;->h:Lls0;

    .line 31
    .line 32
    invoke-virtual {p0, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    if-eqz p0, :cond_a

    .line 37
    .line 38
    iget p0, v0, Lms0;->g:I

    .line 39
    .line 40
    const/4 v2, -0x1

    .line 41
    if-eq v2, p0, :cond_0

    .line 42
    .line 43
    goto/16 :goto_3

    .line 44
    .line 45
    :cond_0
    iget-object p0, v0, Lms0;->f:Lot0;

    .line 46
    .line 47
    if-nez p0, :cond_1

    .line 48
    .line 49
    invoke-virtual {v0, v2}, Lms0;->c(I)Lot0;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    :cond_1
    if-eqz p0, :cond_8

    .line 54
    .line 55
    iget-object p0, p0, Lot0;->d:Lc80;

    .line 56
    .line 57
    new-instance v2, Ls8;

    .line 58
    .line 59
    invoke-direct {v2, p1}, Ls8;-><init>(Ljs0;)V

    .line 60
    .line 61
    .line 62
    iget-object p0, p0, Lc80;->d:Ljava/lang/Object;

    .line 63
    .line 64
    check-cast p0, Lk80;

    .line 65
    .line 66
    const/4 v3, 0x2

    .line 67
    invoke-static {v3}, Lk80;->I(I)Z

    .line 68
    .line 69
    .line 70
    move-result v4

    .line 71
    const-string v5, "FragmentManager"

    .line 72
    .line 73
    if-eqz v4, :cond_2

    .line 74
    .line 75
    new-instance v4, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    const-string v6, "handleOnBackProgressed. PREDICTIVE_BACK = true fragment manager "

    .line 78
    .line 79
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v4

    .line 89
    invoke-static {v5, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    .line 91
    .line 92
    :cond_2
    iget-object v4, p0, Lk80;->h:Lt8;

    .line 93
    .line 94
    if-eqz v4, :cond_8

    .line 95
    .line 96
    new-instance v4, Ljava/util/ArrayList;

    .line 97
    .line 98
    iget-object v6, p0, Lk80;->h:Lt8;

    .line 99
    .line 100
    invoke-static {v6}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    .line 101
    .line 102
    .line 103
    move-result-object v6

    .line 104
    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 105
    .line 106
    .line 107
    const/4 v6, 0x0

    .line 108
    const/4 v7, 0x1

    .line 109
    invoke-virtual {p0, v4, v6, v7}, Lk80;->f(Ljava/util/ArrayList;II)Ljava/util/HashSet;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    invoke-virtual {v4}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 114
    .line 115
    .line 116
    move-result-object v4

    .line 117
    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 118
    .line 119
    .line 120
    move-result v7

    .line 121
    if-eqz v7, :cond_6

    .line 122
    .line 123
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object v7

    .line 127
    check-cast v7, Lgv;

    .line 128
    .line 129
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    .line 131
    .line 132
    invoke-static {v3}, Lk80;->I(I)Z

    .line 133
    .line 134
    .line 135
    move-result v8

    .line 136
    if-eqz v8, :cond_4

    .line 137
    .line 138
    new-instance v8, Ljava/lang/StringBuilder;

    .line 139
    .line 140
    const-string v9, "SpecialEffectsController: Processing Progress "

    .line 141
    .line 142
    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    iget v9, v2, Ls8;->c:F

    .line 146
    .line 147
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object v8

    .line 154
    invoke-static {v5, v8}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 155
    .line 156
    .line 157
    :cond_4
    iget-object v8, v7, Lgv;->c:Ljava/util/ArrayList;

    .line 158
    .line 159
    new-instance v9, Ljava/util/ArrayList;

    .line 160
    .line 161
    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 162
    .line 163
    .line 164
    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    .line 165
    .line 166
    .line 167
    move-result v10

    .line 168
    move v11, v6

    .line 169
    :goto_0
    if-ge v11, v10, :cond_5

    .line 170
    .line 171
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    move-result-object v12

    .line 175
    add-int/lit8 v11, v11, 0x1

    .line 176
    .line 177
    check-cast v12, Leb1;

    .line 178
    .line 179
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 180
    .line 181
    .line 182
    invoke-static {v1, v9}, Llm;->h(Ljava/lang/Iterable;Ljava/util/AbstractCollection;)V

    .line 183
    .line 184
    .line 185
    goto :goto_0

    .line 186
    :cond_5
    invoke-static {v9}, Lfm;->E(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 187
    .line 188
    .line 189
    move-result-object v8

    .line 190
    invoke-static {v8}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 191
    .line 192
    .line 193
    move-result-object v8

    .line 194
    invoke-interface {v8}, Ljava/util/List;->size()I

    .line 195
    .line 196
    .line 197
    move-result v9

    .line 198
    move v10, v6

    .line 199
    :goto_1
    if-ge v10, v9, :cond_3

    .line 200
    .line 201
    invoke-interface {v8, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v11

    .line 205
    check-cast v11, Lcb1;

    .line 206
    .line 207
    iget-object v12, v7, Lgv;->a:Landroid/view/ViewGroup;

    .line 208
    .line 209
    invoke-virtual {v11, v2, v12}, Lcb1;->b(Ls8;Landroid/view/ViewGroup;)V

    .line 210
    .line 211
    .line 212
    add-int/lit8 v10, v10, 0x1

    .line 213
    .line 214
    goto :goto_1

    .line 215
    :cond_6
    iget-object p0, p0, Lk80;->m:Ljava/util/ArrayList;

    .line 216
    .line 217
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 218
    .line 219
    .line 220
    move-result-object p0

    .line 221
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 222
    .line 223
    .line 224
    move-result v2

    .line 225
    if-nez v2, :cond_7

    .line 226
    .line 227
    goto :goto_2

    .line 228
    :cond_7
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    move-result-object p0

    .line 232
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 233
    .line 234
    .line 235
    invoke-static {}, Lox0;->a()V

    .line 236
    .line 237
    .line 238
    goto :goto_3

    .line 239
    :cond_8
    :goto_2
    iget-object p0, v0, Lms0;->a:Ltb1;

    .line 240
    .line 241
    new-instance v0, Los0;

    .line 242
    .line 243
    invoke-direct {v0, p1}, Los0;-><init>(Ljs0;)V

    .line 244
    .line 245
    .line 246
    invoke-virtual {p0, v1, v0}, Ltb1;->k(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 247
    .line 248
    .line 249
    goto :goto_3

    .line 250
    :cond_9
    const-string p0, "This input is not added to any dispatcher."

    .line 251
    .line 252
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    :cond_a
    :goto_3
    return-void

    .line 256
    :pswitch_0
    check-cast p0, Lm40;

    .line 257
    .line 258
    const-string v0, "updateBackGestureProgress"

    .line 259
    .line 260
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 261
    .line 262
    .line 263
    move-result v2

    .line 264
    if-eqz v2, :cond_c

    .line 265
    .line 266
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 267
    .line 268
    invoke-virtual {p0}, Lp40;->c()V

    .line 269
    .line 270
    .line 271
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 272
    .line 273
    if-eqz p0, :cond_b

    .line 274
    .line 275
    iget-object p0, p0, Lv40;->j:Lyc0;

    .line 276
    .line 277
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 278
    .line 279
    check-cast p0, Lx0;

    .line 280
    .line 281
    invoke-static {p1}, Lyc0;->q(Landroid/window/BackEvent;)Ljava/util/HashMap;

    .line 282
    .line 283
    .line 284
    move-result-object p1

    .line 285
    invoke-virtual {p0, v0, p1, v1}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 286
    .line 287
    .line 288
    goto :goto_4

    .line 289
    :cond_b
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 290
    .line 291
    const-string p1, "Invoked updateBackGestureProgress() before FlutterFragment was attached to an Activity."

    .line 292
    .line 293
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    .line 295
    .line 296
    :cond_c
    :goto_4
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onBackStarted(Landroid/window/BackEvent;)V
    .locals 2

    .line 1
    iget v0, p0, Ll40;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Ll40;->b:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    check-cast p0, Lnt0;

    .line 12
    .line 13
    invoke-static {p1}, Lcg2;->a(Landroid/window/BackEvent;)Ljs0;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    iget-object v0, p0, Lls0;->a:Lx0;

    .line 18
    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    iget-boolean v1, p0, Lls0;->b:Z

    .line 22
    .line 23
    if-nez v1, :cond_1

    .line 24
    .line 25
    invoke-virtual {v0, p0, p1}, Lx0;->l(Lls0;Ljs0;)V

    .line 26
    .line 27
    .line 28
    const/4 p1, 0x1

    .line 29
    iput-boolean p1, p0, Lls0;->b:Z

    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    const-string p0, "This input is not added to any dispatcher."

    .line 33
    .line 34
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    :cond_1
    :goto_0
    return-void

    .line 38
    :pswitch_0
    check-cast p0, Lm40;

    .line 39
    .line 40
    const-string v0, "startBackGesture"

    .line 41
    .line 42
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    if-eqz v1, :cond_3

    .line 47
    .line 48
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 49
    .line 50
    invoke-virtual {p0}, Lp40;->c()V

    .line 51
    .line 52
    .line 53
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 54
    .line 55
    if-eqz p0, :cond_2

    .line 56
    .line 57
    iget-object p0, p0, Lv40;->j:Lyc0;

    .line 58
    .line 59
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast p0, Lx0;

    .line 62
    .line 63
    invoke-static {p1}, Lyc0;->q(Landroid/window/BackEvent;)Ljava/util/HashMap;

    .line 64
    .line 65
    .line 66
    move-result-object p1

    .line 67
    const/4 v1, 0x0

    .line 68
    invoke-virtual {p0, v0, p1, v1}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 69
    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_2
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 73
    .line 74
    const-string p1, "Invoked startBackGesture() before FlutterFragment was attached to an Activity."

    .line 75
    .line 76
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    :cond_3
    :goto_1
    return-void

    .line 80
    nop

    .line 81
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
