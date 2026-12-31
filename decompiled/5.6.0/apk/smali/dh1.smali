.class public final Ldh1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic a:I

.field public b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public d:Ljava/lang/Object;

.field public e:Ljava/lang/Object;

.field public f:Ljava/lang/Object;

.field public g:Ljava/lang/Object;

.field public h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 734
    iput p1, p0, Ldh1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 4

    const/4 v0, 0x0

    iput v0, p0, Ldh1;->a:I

    .line 718
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 719
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    invoke-direct {v0}, Landroid/view/WindowManager$LayoutParams;-><init>()V

    iput-object v0, p0, Ldh1;->e:Ljava/lang/Object;

    .line 720
    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    iput-object v1, p0, Ldh1;->f:Ljava/lang/Object;

    const/4 v1, 0x2

    .line 721
    new-array v2, v1, [I

    iput-object v2, p0, Ldh1;->g:Ljava/lang/Object;

    .line 722
    new-array v1, v1, [I

    iput-object v1, p0, Ldh1;->h:Ljava/lang/Object;

    .line 723
    iput-object p1, p0, Ldh1;->b:Ljava/lang/Object;

    .line 724
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0c001b

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Ldh1;->c:Ljava/lang/Object;

    const v2, 0x7f090086

    .line 725
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ldh1;->d:Ljava/lang/Object;

    .line 726
    const-class p0, Ldh1;

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    .line 727
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Landroid/view/WindowManager$LayoutParams;->packageName:Ljava/lang/String;

    const/16 p0, 0x3ea

    .line 728
    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->type:I

    const/4 p0, -0x2

    .line 729
    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->width:I

    .line 730
    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->height:I

    const/4 p0, -0x3

    .line 731
    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->format:I

    const p0, 0x7f100004

    .line 732
    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->windowAnimations:I

    const/16 p0, 0x18

    .line 733
    iput p0, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lq61;)V
    .locals 1

    const/4 v0, 0x6

    iput v0, p0, Ldh1;->a:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 700
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 701
    iput-object p1, p0, Ldh1;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 702
    iput-object p1, p0, Ldh1;->c:Ljava/lang/Object;

    .line 703
    iput-object p2, p0, Ldh1;->d:Ljava/lang/Object;

    .line 704
    invoke-static {}, Lfh2;->a()Lod1;

    move-result-object p1

    sget-object p2, Ldx;->a:Lev;

    .line 705
    sget-object p2, Lmo0;->a:Lbe0;

    .line 706
    iget-object p2, p2, Lbe0;->Z:Lbe0;

    .line 707
    invoke-static {p1, p2}, Lk92;->c(Lip;Lkp;)Lkp;

    move-result-object p1

    .line 708
    invoke-static {p1}, Lu92;->a(Lkp;)Lwo;

    move-result-object p1

    iput-object p1, p0, Ldh1;->e:Ljava/lang/Object;

    .line 709
    sget-object p1, Lav;->X:Lav;

    const/4 p2, 0x1

    .line 710
    invoke-virtual {p1, p2}, Lav;->z(I)Lnp;

    move-result-object p1

    .line 711
    iput-object p1, p0, Ldh1;->f:Ljava/lang/Object;

    .line 712
    new-instance p1, Ly1;

    const/16 p2, 0x12

    invoke-direct {p1, p2, p0}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 713
    new-instance p2, Lcf1;

    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 714
    iput-object p2, p0, Ldh1;->g:Ljava/lang/Object;

    .line 715
    new-instance p1, Lt1;

    const/16 p2, 0xc

    invoke-direct {p1, p2}, Lt1;-><init>(I)V

    .line 716
    new-instance p2, Lcf1;

    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 717
    iput-object p2, p0, Ldh1;->h:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 699
    iput p8, p0, Ldh1;->a:I

    iput-object p1, p0, Ldh1;->b:Ljava/lang/Object;

    iput-object p2, p0, Ldh1;->c:Ljava/lang/Object;

    iput-object p3, p0, Ldh1;->d:Ljava/lang/Object;

    iput-object p4, p0, Ldh1;->e:Ljava/lang/Object;

    iput-object p5, p0, Ldh1;->f:Ljava/lang/Object;

    iput-object p6, p0, Ldh1;->g:Ljava/lang/Object;

    iput-object p7, p0, Ldh1;->h:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/List;)V
    .locals 11

    .line 1
    const/4 v0, 0x4

    .line 2
    iput v0, p0, Ldh1;->a:I

    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    sget-object v1, Lh8;->h:Landroid/util/Range;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Ldh1;->b:Ljava/lang/Object;

    .line 16
    .line 17
    iput-object v1, p0, Ldh1;->c:Ljava/lang/Object;

    .line 18
    .line 19
    sget-object p2, Llz;->V:Llz;

    .line 20
    .line 21
    iput-object p2, p0, Ldh1;->d:Ljava/lang/Object;

    .line 22
    .line 23
    sget-object p2, Ljz;->V:Ljz;

    .line 24
    .line 25
    iput-object p2, p0, Ldh1;->e:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {p1}, Lfm;->D(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-static {p1}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    iput-object p1, p0, Ldh1;->f:Ljava/lang/Object;

    .line 36
    .line 37
    new-instance p2, Lnj;

    .line 38
    .line 39
    const/4 v2, 0x5

    .line 40
    invoke-direct {p2, v2}, Lnj;-><init>(I)V

    .line 41
    .line 42
    .line 43
    iput-object p2, p0, Ldh1;->g:Ljava/lang/Object;

    .line 44
    .line 45
    invoke-static {}, Loo0;->c()Ljava/util/concurrent/ScheduledExecutorService;

    .line 46
    .line 47
    .line 48
    move-result-object p2

    .line 49
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    iput-object p2, p0, Ldh1;->h:Ljava/lang/Object;

    .line 53
    .line 54
    invoke-virtual {v1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result p2

    .line 58
    const/4 v1, 0x0

    .line 59
    if-eqz p2, :cond_0

    .line 60
    .line 61
    goto :goto_1

    .line 62
    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 67
    .line 68
    .line 69
    move-result p2

    .line 70
    if-eqz p2, :cond_2

    .line 71
    .line 72
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p2

    .line 76
    check-cast p2, Laj1;

    .line 77
    .line 78
    iget-object p2, p2, Laj1;->f:Lbk1;

    .line 79
    .line 80
    sget-object v3, Lbk1;->J:Lf7;

    .line 81
    .line 82
    invoke-interface {p2, v3}, Ld01;->b(Lf7;)Z

    .line 83
    .line 84
    .line 85
    move-result p2

    .line 86
    if-nez p2, :cond_1

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_1
    const-string p0, "Can\'t set target frame rate on a UseCase (by Preview.Builder.setTargetFrameRate() or VideoCapture.Builder.setTargetFrameRate()) if the frame rate range has already been set in the SessionConfig."

    .line 90
    .line 91
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw v1

    .line 95
    :cond_2
    :goto_1
    iget-object p1, p0, Ldh1;->e:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast p1, Ljava/util/List;

    .line 98
    .line 99
    iget-object p2, p0, Ldh1;->d:Ljava/lang/Object;

    .line 100
    .line 101
    check-cast p2, Ljava/util/Set;

    .line 102
    .line 103
    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    .line 104
    .line 105
    .line 106
    move-result v3

    .line 107
    if-eqz v3, :cond_3

    .line 108
    .line 109
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 110
    .line 111
    .line 112
    move-result v3

    .line 113
    if-eqz v3, :cond_3

    .line 114
    .line 115
    goto/16 :goto_d

    .line 116
    .line 117
    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    .line 118
    .line 119
    invoke-static {p2}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 120
    .line 121
    .line 122
    move-result v4

    .line 123
    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    .line 124
    .line 125
    .line 126
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 127
    .line 128
    .line 129
    move-result-object v4

    .line 130
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 131
    .line 132
    .line 133
    move-result v5

    .line 134
    if-eqz v5, :cond_4

    .line 135
    .line 136
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v5

    .line 140
    check-cast v5, Lyd0;

    .line 141
    .line 142
    invoke-virtual {v5}, Lyd0;->a()Lg20;

    .line 143
    .line 144
    .line 145
    move-result-object v5

    .line 146
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_4
    invoke-static {v3}, Lfm;->D(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 151
    .line 152
    .line 153
    move-result-object v3

    .line 154
    invoke-static {v3}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 155
    .line 156
    .line 157
    move-result-object v3

    .line 158
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 159
    .line 160
    .line 161
    move-result-object v3

    .line 162
    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 163
    .line 164
    .line 165
    move-result v4

    .line 166
    const/4 v5, 0x1

    .line 167
    if-eqz v4, :cond_8

    .line 168
    .line 169
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    move-result-object v4

    .line 173
    check-cast v4, Lg20;

    .line 174
    .line 175
    new-instance v6, Ljava/util/ArrayList;

    .line 176
    .line 177
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 178
    .line 179
    .line 180
    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 181
    .line 182
    .line 183
    move-result-object v7

    .line 184
    :cond_5
    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    .line 185
    .line 186
    .line 187
    move-result v8

    .line 188
    if-eqz v8, :cond_6

    .line 189
    .line 190
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object v8

    .line 194
    move-object v9, v8

    .line 195
    check-cast v9, Lyd0;

    .line 196
    .line 197
    invoke-virtual {v9}, Lyd0;->a()Lg20;

    .line 198
    .line 199
    .line 200
    move-result-object v9

    .line 201
    if-ne v9, v4, :cond_5

    .line 202
    .line 203
    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 204
    .line 205
    .line 206
    goto :goto_4

    .line 207
    :cond_6
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    .line 208
    .line 209
    .line 210
    move-result v4

    .line 211
    if-gt v4, v5, :cond_7

    .line 212
    .line 213
    goto :goto_3

    .line 214
    :cond_7
    const-string p0, "requiredFeatures has conflicting feature values: "

    .line 215
    .line 216
    invoke-static {p0, v6}, Lox0;->i(Ljava/lang/String;Ljava/lang/Object;)V

    .line 217
    .line 218
    .line 219
    throw v1

    .line 220
    :cond_8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 221
    .line 222
    .line 223
    invoke-static {p1}, Lfm;->D(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 224
    .line 225
    .line 226
    move-result-object v3

    .line 227
    invoke-static {v3}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 228
    .line 229
    .line 230
    move-result-object v3

    .line 231
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 232
    .line 233
    .line 234
    move-result v3

    .line 235
    invoke-interface {p1}, Ljava/util/List;->size()I

    .line 236
    .line 237
    .line 238
    move-result v4

    .line 239
    if-ne v3, v4, :cond_2a

    .line 240
    .line 241
    invoke-static {p2, p1}, Lfm;->o(Ljava/lang/Iterable;Ljava/lang/Iterable;)Ljava/util/LinkedHashSet;

    .line 242
    .line 243
    .line 244
    move-result-object p1

    .line 245
    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    .line 246
    .line 247
    .line 248
    move-result p2

    .line 249
    if-eqz p2, :cond_29

    .line 250
    .line 251
    iget-object p0, p0, Ldh1;->f:Ljava/lang/Object;

    .line 252
    .line 253
    check-cast p0, Ljava/util/List;

    .line 254
    .line 255
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 256
    .line 257
    .line 258
    move-result-object p0

    .line 259
    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 260
    .line 261
    .line 262
    move-result p1

    .line 263
    if-eqz p1, :cond_28

    .line 264
    .line 265
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 266
    .line 267
    .line 268
    move-result-object p1

    .line 269
    check-cast p1, Laj1;

    .line 270
    .line 271
    sget-object p2, Lrk1;->Companion:Lpk1;

    .line 272
    .line 273
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 274
    .line 275
    .line 276
    invoke-static {p1}, Lpk1;->a(Laj1;)Lrk1;

    .line 277
    .line 278
    .line 279
    move-result-object p2

    .line 280
    sget-object v3, Lrk1;->UNDEFINED:Lrk1;

    .line 281
    .line 282
    if-eq p2, v3, :cond_27

    .line 283
    .line 284
    instance-of p2, p1, Ljx0;

    .line 285
    .line 286
    if-eqz p2, :cond_9

    .line 287
    .line 288
    const-string p2, "Preview"

    .line 289
    .line 290
    goto :goto_6

    .line 291
    :cond_9
    instance-of p2, p1, Llf0;

    .line 292
    .line 293
    if-eqz p2, :cond_a

    .line 294
    .line 295
    const-string p2, "ImageCapture"

    .line 296
    .line 297
    goto :goto_6

    .line 298
    :cond_a
    instance-of p2, p1, Laf0;

    .line 299
    .line 300
    if-eqz p2, :cond_b

    .line 301
    .line 302
    const-string p2, "ImageAnalysis"

    .line 303
    .line 304
    goto :goto_6

    .line 305
    :cond_b
    invoke-static {p1}, Lzh2;->b(Laj1;)Z

    .line 306
    .line 307
    .line 308
    move-result p2

    .line 309
    if-eqz p2, :cond_c

    .line 310
    .line 311
    const-string p2, "VideoCapture"

    .line 312
    .line 313
    goto :goto_6

    .line 314
    :cond_c
    const-string p2, "UseCase"

    .line 315
    .line 316
    :goto_6
    invoke-static {}, Lg20;->a()Luz;

    .line 317
    .line 318
    .line 319
    move-result-object v3

    .line 320
    check-cast v3, Lp;

    .line 321
    .line 322
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 323
    .line 324
    .line 325
    new-instance v4, Lm;

    .line 326
    .line 327
    invoke-direct {v4, v3}, Lm;-><init>(Lp;)V

    .line 328
    .line 329
    .line 330
    :cond_d
    invoke-virtual {v4}, Lm;->hasNext()Z

    .line 331
    .line 332
    .line 333
    move-result v3

    .line 334
    const/4 v6, 0x3

    .line 335
    const/4 v7, 0x2

    .line 336
    if-eqz v3, :cond_15

    .line 337
    .line 338
    invoke-virtual {v4}, Lm;->next()Ljava/lang/Object;

    .line 339
    .line 340
    .line 341
    move-result-object v3

    .line 342
    move-object v8, v3

    .line 343
    check-cast v8, Lg20;

    .line 344
    .line 345
    sget-object v9, Lrk1;->Companion:Lpk1;

    .line 346
    .line 347
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 348
    .line 349
    .line 350
    sget-object v9, Lok1;->b:[I

    .line 351
    .line 352
    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    .line 353
    .line 354
    .line 355
    move-result v8

    .line 356
    aget v8, v9, v8

    .line 357
    .line 358
    if-eq v8, v5, :cond_14

    .line 359
    .line 360
    if-eq v8, v7, :cond_13

    .line 361
    .line 362
    if-eq v8, v6, :cond_10

    .line 363
    .line 364
    if-eq v8, v0, :cond_f

    .line 365
    .line 366
    if-ne v8, v2, :cond_e

    .line 367
    .line 368
    iget-object v8, p1, Laj1;->f:Lbk1;

    .line 369
    .line 370
    sget-object v9, Lbk1;->R:Lf7;

    .line 371
    .line 372
    sget-object v10, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 373
    .line 374
    invoke-interface {v8, v9, v10}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    .line 376
    .line 377
    move-result-object v8

    .line 378
    sget-object v9, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 379
    .line 380
    invoke-static {v8, v9}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 381
    .line 382
    .line 383
    move-result v8

    .line 384
    goto :goto_8

    .line 385
    :cond_e
    invoke-static {}, Lb5;->m()V

    .line 386
    .line 387
    .line 388
    throw v1

    .line 389
    :cond_f
    iget-object v8, p1, Laj1;->f:Lbk1;

    .line 390
    .line 391
    sget-object v9, Lmf0;->Z:Lf7;

    .line 392
    .line 393
    invoke-interface {v8, v9}, Ld01;->b(Lf7;)Z

    .line 394
    .line 395
    .line 396
    move-result v8

    .line 397
    goto :goto_8

    .line 398
    :cond_10
    iget-object v8, p1, Laj1;->f:Lbk1;

    .line 399
    .line 400
    sget-object v9, Lbk1;->P:Lf7;

    .line 401
    .line 402
    invoke-interface {v8, v9}, Ld01;->b(Lf7;)Z

    .line 403
    .line 404
    .line 405
    move-result v8

    .line 406
    if-nez v8, :cond_12

    .line 407
    .line 408
    iget-object v8, p1, Laj1;->f:Lbk1;

    .line 409
    .line 410
    sget-object v9, Lbk1;->Q:Lf7;

    .line 411
    .line 412
    invoke-interface {v8, v9}, Ld01;->b(Lf7;)Z

    .line 413
    .line 414
    .line 415
    move-result v8

    .line 416
    if-eqz v8, :cond_11

    .line 417
    .line 418
    goto :goto_7

    .line 419
    :cond_11
    const/4 v8, 0x0

    .line 420
    goto :goto_8

    .line 421
    :cond_12
    :goto_7
    move v8, v5

    .line 422
    goto :goto_8

    .line 423
    :cond_13
    iget-object v8, p1, Laj1;->f:Lbk1;

    .line 424
    .line 425
    sget-object v9, Lbk1;->J:Lf7;

    .line 426
    .line 427
    invoke-interface {v8, v9}, Ld01;->b(Lf7;)Z

    .line 428
    .line 429
    .line 430
    move-result v8

    .line 431
    goto :goto_8

    .line 432
    :cond_14
    iget-object v8, p1, Laj1;->f:Lbk1;

    .line 433
    .line 434
    sget-object v9, Lsf0;->n:Lf7;

    .line 435
    .line 436
    invoke-interface {v8, v9}, Ld01;->b(Lf7;)Z

    .line 437
    .line 438
    .line 439
    move-result v8

    .line 440
    :goto_8
    if-eqz v8, :cond_d

    .line 441
    .line 442
    goto :goto_9

    .line 443
    :cond_15
    move-object v3, v1

    .line 444
    :goto_9
    check-cast v3, Lg20;

    .line 445
    .line 446
    if-nez v3, :cond_16

    .line 447
    .line 448
    goto/16 :goto_5

    .line 449
    .line 450
    :cond_16
    new-instance p0, Ljava/lang/StringBuilder;

    .line 451
    .line 452
    const-string v4, "A "

    .line 453
    .line 454
    invoke-direct {p0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 455
    .line 456
    .line 457
    invoke-virtual {v3}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 458
    .line 459
    .line 460
    move-result-object v4

    .line 461
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 462
    .line 463
    .line 464
    const-string v4, " value is set to "

    .line 465
    .line 466
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 467
    .line 468
    .line 469
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 470
    .line 471
    .line 472
    const-string v4, " despite using feature groups. Do not use APIs like "

    .line 473
    .line 474
    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 475
    .line 476
    .line 477
    sget-object v4, La61;->a:[I

    .line 478
    .line 479
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    .line 480
    .line 481
    .line 482
    move-result v8

    .line 483
    aget v8, v4, v8

    .line 484
    .line 485
    if-eq v8, v5, :cond_1c

    .line 486
    .line 487
    if-eq v8, v7, :cond_1b

    .line 488
    .line 489
    if-eq v8, v6, :cond_19

    .line 490
    .line 491
    if-eq v8, v0, :cond_18

    .line 492
    .line 493
    if-ne v8, v2, :cond_17

    .line 494
    .line 495
    const-string p1, "Recorder.Builder.setQualitySelector"

    .line 496
    .line 497
    goto :goto_a

    .line 498
    :cond_17
    invoke-static {}, Lb5;->m()V

    .line 499
    .line 500
    .line 501
    throw v1

    .line 502
    :cond_18
    const-string p1, ".Builder.setOutputFormat"

    .line 503
    .line 504
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 505
    .line 506
    .line 507
    move-result-object p1

    .line 508
    goto :goto_a

    .line 509
    :cond_19
    invoke-static {p1}, Lzh2;->b(Laj1;)Z

    .line 510
    .line 511
    .line 512
    move-result p1

    .line 513
    if-eqz p1, :cond_1a

    .line 514
    .line 515
    const-string p1, ".Builder.setVideoStabilizationEnabled"

    .line 516
    .line 517
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 518
    .line 519
    .line 520
    move-result-object p1

    .line 521
    goto :goto_a

    .line 522
    :cond_1a
    const-string p1, ".Builder.setPreviewStabilizationEnabled"

    .line 523
    .line 524
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 525
    .line 526
    .line 527
    move-result-object p1

    .line 528
    goto :goto_a

    .line 529
    :cond_1b
    const-string p1, ".Builder.setTargetFrameRateRange"

    .line 530
    .line 531
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 532
    .line 533
    .line 534
    move-result-object p1

    .line 535
    goto :goto_a

    .line 536
    :cond_1c
    const-string p1, ".Builder.setDynamicRange"

    .line 537
    .line 538
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 539
    .line 540
    .line 541
    move-result-object p1

    .line 542
    :goto_a
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 543
    .line 544
    .line 545
    const-string p1, " while using feature groups. If, for example, "

    .line 546
    .line 547
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 548
    .line 549
    .line 550
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    .line 551
    .line 552
    .line 553
    move-result p1

    .line 554
    aget p1, v4, p1

    .line 555
    .line 556
    if-eq p1, v5, :cond_21

    .line 557
    .line 558
    if-eq p1, v7, :cond_20

    .line 559
    .line 560
    if-eq p1, v6, :cond_1f

    .line 561
    .line 562
    if-eq p1, v0, :cond_1e

    .line 563
    .line 564
    if-ne p1, v2, :cond_1d

    .line 565
    .line 566
    const-string p1, "UHD recording quality"

    .line 567
    .line 568
    goto :goto_b

    .line 569
    :cond_1d
    invoke-static {}, Lb5;->m()V

    .line 570
    .line 571
    .line 572
    throw v1

    .line 573
    :cond_1e
    const-string p1, "JPEG_R output format"

    .line 574
    .line 575
    goto :goto_b

    .line 576
    :cond_1f
    const-string p1, "stabilization"

    .line 577
    .line 578
    goto :goto_b

    .line 579
    :cond_20
    const-string p1, "60 FPS"

    .line 580
    .line 581
    goto :goto_b

    .line 582
    :cond_21
    const-string p1, "HDR"

    .line 583
    .line 584
    :goto_b
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 585
    .line 586
    .line 587
    const-string p1, " is required, instead set "

    .line 588
    .line 589
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 590
    .line 591
    .line 592
    invoke-virtual {v3}, Ljava/lang/Enum;->ordinal()I

    .line 593
    .line 594
    .line 595
    move-result p1

    .line 596
    aget p1, v4, p1

    .line 597
    .line 598
    if-eq p1, v5, :cond_26

    .line 599
    .line 600
    if-eq p1, v7, :cond_25

    .line 601
    .line 602
    if-eq p1, v6, :cond_24

    .line 603
    .line 604
    if-eq p1, v0, :cond_23

    .line 605
    .line 606
    if-eq p1, v2, :cond_22

    .line 607
    .line 608
    invoke-static {}, Lb5;->m()V

    .line 609
    .line 610
    .line 611
    throw v1

    .line 612
    :cond_22
    const-string p1, "GroupableFeatures.UHD_RECORDING"

    .line 613
    .line 614
    goto :goto_c

    .line 615
    :cond_23
    const-string p1, "GroupableFeature.IMAGE_ULTRA_HDR"

    .line 616
    .line 617
    goto :goto_c

    .line 618
    :cond_24
    const-string p1, "GroupableFeature.PREVIEW_STABILIZATION"

    .line 619
    .line 620
    goto :goto_c

    .line 621
    :cond_25
    const-string p1, "GroupableFeature.FPS_60"

    .line 622
    .line 623
    goto :goto_c

    .line 624
    :cond_26
    const-string p1, "GroupableFeature.HDR_HLG10"

    .line 625
    .line 626
    :goto_c
    const-string p2, " as either a required or preferred feature."

    .line 627
    .line 628
    invoke-static {p0, p1, p2}, Lgp;->n(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 629
    .line 630
    .line 631
    move-result-object p0

    .line 632
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 633
    .line 634
    .line 635
    throw v1

    .line 636
    :cond_27
    new-instance p0, Ljava/lang/StringBuilder;

    .line 637
    .line 638
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 639
    .line 640
    .line 641
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 642
    .line 643
    .line 644
    const-string p1, " is not supported with feature group"

    .line 645
    .line 646
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 647
    .line 648
    .line 649
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 650
    .line 651
    .line 652
    move-result-object p0

    .line 653
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 654
    .line 655
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 656
    .line 657
    .line 658
    move-result-object p0

    .line 659
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 660
    .line 661
    .line 662
    throw p1

    .line 663
    :cond_28
    :goto_d
    return-void

    .line 664
    :cond_29
    const-string p0, "requiredFeatures and preferredFeatures have duplicate values: "

    .line 665
    .line 666
    invoke-static {p0, p1}, Lox0;->i(Ljava/lang/String;Ljava/lang/Object;)V

    .line 667
    .line 668
    .line 669
    throw v1

    .line 670
    :cond_2a
    new-instance p0, Ljava/lang/StringBuilder;

    .line 671
    .line 672
    const-string p2, "Duplicate values in preferredFeatures("

    .line 673
    .line 674
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 675
    .line 676
    .line 677
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 678
    .line 679
    .line 680
    const/16 p1, 0x29

    .line 681
    .line 682
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 683
    .line 684
    .line 685
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 686
    .line 687
    .line 688
    move-result-object p0

    .line 689
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 690
    .line 691
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 692
    .line 693
    .line 694
    move-result-object p0

    .line 695
    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 696
    .line 697
    .line 698
    throw p1
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const/4 v0, 0x2

    .line 4
    const-string v1, "/"

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    invoke-static {p0, v1, v2, v0}, Lgd1;->e(Ljava/lang/CharSequence;Ljava/lang/String;II)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-ltz v0, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x6

    .line 14
    invoke-static {p0, v1, v2, v0}, Lgd1;->e(Ljava/lang/CharSequence;Ljava/lang/String;II)I

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :cond_0
    const-string p0, "*"

    .line 24
    .line 25
    return-object p0
.end method


# virtual methods
.method public a()Lh8;
    .locals 10

    .line 1
    iget-object v0, p0, Ldh1;->b:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/util/Size;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const-string v0, " resolution"

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const-string v0, ""

    .line 11
    .line 12
    :goto_0
    iget-object v1, p0, Ldh1;->c:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Landroid/util/Size;

    .line 15
    .line 16
    if-nez v1, :cond_1

    .line 17
    .line 18
    const-string v1, " originalConfiguredResolution"

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    :cond_1
    iget-object v1, p0, Ldh1;->d:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v1, Lay;

    .line 27
    .line 28
    if-nez v1, :cond_2

    .line 29
    .line 30
    const-string v1, " dynamicRange"

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    :cond_2
    iget-object v1, p0, Ldh1;->e:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast v1, Ljava/lang/Integer;

    .line 39
    .line 40
    if-nez v1, :cond_3

    .line 41
    .line 42
    const-string v1, " sessionType"

    .line 43
    .line 44
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    :cond_3
    iget-object v1, p0, Ldh1;->f:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast v1, Landroid/util/Range;

    .line 51
    .line 52
    if-nez v1, :cond_4

    .line 53
    .line 54
    const-string v1, " expectedFrameRateRange"

    .line 55
    .line 56
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    :cond_4
    iget-object v1, p0, Ldh1;->h:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast v1, Ljava/lang/Boolean;

    .line 63
    .line 64
    if-nez v1, :cond_5

    .line 65
    .line 66
    const-string v1, " zslDisabled"

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    :cond_5
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 73
    .line 74
    .line 75
    move-result v1

    .line 76
    if-eqz v1, :cond_6

    .line 77
    .line 78
    new-instance v2, Lh8;

    .line 79
    .line 80
    iget-object v0, p0, Ldh1;->b:Ljava/lang/Object;

    .line 81
    .line 82
    move-object v3, v0

    .line 83
    check-cast v3, Landroid/util/Size;

    .line 84
    .line 85
    iget-object v0, p0, Ldh1;->c:Ljava/lang/Object;

    .line 86
    .line 87
    move-object v4, v0

    .line 88
    check-cast v4, Landroid/util/Size;

    .line 89
    .line 90
    iget-object v0, p0, Ldh1;->d:Ljava/lang/Object;

    .line 91
    .line 92
    move-object v5, v0

    .line 93
    check-cast v5, Lay;

    .line 94
    .line 95
    iget-object v0, p0, Ldh1;->e:Ljava/lang/Object;

    .line 96
    .line 97
    check-cast v0, Ljava/lang/Integer;

    .line 98
    .line 99
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 100
    .line 101
    .line 102
    move-result v6

    .line 103
    iget-object v0, p0, Ldh1;->f:Ljava/lang/Object;

    .line 104
    .line 105
    move-object v7, v0

    .line 106
    check-cast v7, Landroid/util/Range;

    .line 107
    .line 108
    iget-object v0, p0, Ldh1;->g:Ljava/lang/Object;

    .line 109
    .line 110
    move-object v8, v0

    .line 111
    check-cast v8, Lio;

    .line 112
    .line 113
    iget-object p0, p0, Ldh1;->h:Ljava/lang/Object;

    .line 114
    .line 115
    check-cast p0, Ljava/lang/Boolean;

    .line 116
    .line 117
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 118
    .line 119
    .line 120
    move-result v9

    .line 121
    invoke-direct/range {v2 .. v9}, Lh8;-><init>(Landroid/util/Size;Landroid/util/Size;Lay;ILandroid/util/Range;Lio;Z)V

    .line 122
    .line 123
    .line 124
    return-object v2

    .line 125
    :cond_6
    const-string p0, "Missing required properties:"

    .line 126
    .line 127
    invoke-virtual {p0, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    const/4 p0, 0x0

    .line 135
    return-object p0
.end method

.method public c()Ljava/io/File;
    .locals 2

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    iget-object v1, p0, Ldh1;->c:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lm40;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iget-object p0, p0, Ldh1;->b:Ljava/lang/Object;

    .line 11
    .line 12
    move-object v1, p0

    .line 13
    check-cast v1, Landroid/content/Context;

    .line 14
    .line 15
    :goto_0
    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    const-string v1, "share_plus"

    .line 20
    .line 21
    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 22
    .line 23
    .line 24
    return-object v0
.end method

.method public d(Lo8;I)V
    .locals 40

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v4, p1

    .line 4
    .line 5
    iget-object v0, v1, Ldh1;->c:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Lcq0;

    .line 8
    .line 9
    iget-object v2, v4, Lo8;->a:Ljava/lang/String;

    .line 10
    .line 11
    invoke-virtual {v0, v2}, Lcq0;->a(Ljava/lang/String;)Lnh1;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v2, v1, Ldh1;->g:Ljava/lang/Object;

    .line 16
    .line 17
    move-object v6, v2

    .line 18
    check-cast v6, Lh31;

    .line 19
    .line 20
    new-instance v2, Ldk0;

    .line 21
    .line 22
    const/16 v3, 0x1a

    .line 23
    .line 24
    invoke-direct {v2, v3, v1, v4}, Ldk0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {v6, v2}, Lh31;->e(Lbf1;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    move-object v3, v2

    .line 32
    check-cast v3, Ljava/lang/Iterable;

    .line 33
    .line 34
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-nez v2, :cond_0

    .line 43
    .line 44
    return-void

    .line 45
    :cond_0
    const-wide/16 v7, -0x1

    .line 46
    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    const-string v0, "Uploader"

    .line 50
    .line 51
    const-string v2, "Unknown backend for %s, deleting event batch for it..."

    .line 52
    .line 53
    invoke-static {v0, v2, v4}, Lpf2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    new-instance v0, Ly6;

    .line 57
    .line 58
    sget-object v2, Lw8;->FATAL_ERROR:Lw8;

    .line 59
    .line 60
    invoke-direct {v0, v2, v7, v8}, Ly6;-><init>(Lw8;J)V

    .line 61
    .line 62
    .line 63
    move-object/from16 v27, v3

    .line 64
    .line 65
    :goto_0
    move-object v2, v0

    .line 66
    goto/16 :goto_f

    .line 67
    .line 68
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    .line 69
    .line 70
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 71
    .line 72
    .line 73
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 74
    .line 75
    .line 76
    move-result-object v5

    .line 77
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 78
    .line 79
    .line 80
    move-result v9

    .line 81
    if-eqz v9, :cond_2

    .line 82
    .line 83
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object v9

    .line 87
    check-cast v9, La8;

    .line 88
    .line 89
    iget-object v9, v9, La8;->c:Lo7;

    .line 90
    .line 91
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    goto :goto_1

    .line 95
    :cond_2
    iget-object v5, v4, Lo8;->b:[B

    .line 96
    .line 97
    check-cast v0, Lik;

    .line 98
    .line 99
    new-instance v9, Ljava/util/HashMap;

    .line 100
    .line 101
    invoke-direct {v9}, Ljava/util/HashMap;-><init>()V

    .line 102
    .line 103
    .line 104
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 105
    .line 106
    .line 107
    move-result v10

    .line 108
    const/4 v11, 0x0

    .line 109
    move v12, v11

    .line 110
    :goto_2
    if-ge v12, v10, :cond_4

    .line 111
    .line 112
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object v13

    .line 116
    add-int/lit8 v12, v12, 0x1

    .line 117
    .line 118
    check-cast v13, Lo7;

    .line 119
    .line 120
    iget-object v14, v13, Lo7;->a:Ljava/lang/String;

    .line 121
    .line 122
    invoke-virtual {v9, v14}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result v15

    .line 126
    if-nez v15, :cond_3

    .line 127
    .line 128
    new-instance v15, Ljava/util/ArrayList;

    .line 129
    .line 130
    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v15, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    invoke-virtual {v9, v14, v15}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    goto :goto_2

    .line 140
    :cond_3
    invoke-virtual {v9, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    .line 142
    .line 143
    move-result-object v14

    .line 144
    check-cast v14, Ljava/util/List;

    .line 145
    .line 146
    invoke-interface {v14, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_4
    new-instance v2, Ljava/util/ArrayList;

    .line 151
    .line 152
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 153
    .line 154
    .line 155
    invoke-virtual {v9}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 156
    .line 157
    .line 158
    move-result-object v9

    .line 159
    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 160
    .line 161
    .line 162
    move-result-object v9

    .line 163
    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 164
    .line 165
    .line 166
    move-result v10

    .line 167
    const-string v12, "TransportRuntime."

    .line 168
    .line 169
    const-string v14, "CctTransportBackend"

    .line 170
    .line 171
    if-eqz v10, :cond_e

    .line 172
    .line 173
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    move-result-object v10

    .line 177
    check-cast v10, Ljava/util/Map$Entry;

    .line 178
    .line 179
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v16

    .line 183
    move-object/from16 v15, v16

    .line 184
    .line 185
    check-cast v15, Ljava/util/List;

    .line 186
    .line 187
    invoke-interface {v15, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v15

    .line 191
    check-cast v15, Lo7;

    .line 192
    .line 193
    sget-object v26, Lmz0;->DEFAULT:Lmz0;

    .line 194
    .line 195
    iget-object v11, v0, Lik;->f:Lo00;

    .line 196
    .line 197
    invoke-virtual {v11}, Lo00;->l()J

    .line 198
    .line 199
    .line 200
    move-result-wide v18

    .line 201
    iget-object v11, v0, Lik;->e:Lo00;

    .line 202
    .line 203
    invoke-virtual {v11}, Lo00;->l()J

    .line 204
    .line 205
    .line 206
    move-result-wide v20

    .line 207
    sget-object v11, Lrl;->ANDROID_FIREBASE:Lrl;

    .line 208
    .line 209
    const-string v7, "sdk-version"

    .line 210
    .line 211
    invoke-virtual {v15, v7}, Lo7;->b(Ljava/lang/String;)I

    .line 212
    .line 213
    .line 214
    move-result v7

    .line 215
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 216
    .line 217
    .line 218
    move-result-object v28

    .line 219
    const-string v7, "model"

    .line 220
    .line 221
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 222
    .line 223
    .line 224
    move-result-object v29

    .line 225
    const-string v7, "hardware"

    .line 226
    .line 227
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 228
    .line 229
    .line 230
    move-result-object v30

    .line 231
    const-string v7, "device"

    .line 232
    .line 233
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v31

    .line 237
    const-string v7, "product"

    .line 238
    .line 239
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v32

    .line 243
    const-string v7, "os-uild"

    .line 244
    .line 245
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v33

    .line 249
    const-string v7, "manufacturer"

    .line 250
    .line 251
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 252
    .line 253
    .line 254
    move-result-object v34

    .line 255
    const-string v7, "fingerprint"

    .line 256
    .line 257
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v35

    .line 261
    const-string v7, "country"

    .line 262
    .line 263
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 264
    .line 265
    .line 266
    move-result-object v37

    .line 267
    const-string v7, "locale"

    .line 268
    .line 269
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 270
    .line 271
    .line 272
    move-result-object v36

    .line 273
    const-string v7, "mcc_mnc"

    .line 274
    .line 275
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 276
    .line 277
    .line 278
    move-result-object v38

    .line 279
    const-string v7, "application_build"

    .line 280
    .line 281
    invoke-virtual {v15, v7}, Lo7;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v39

    .line 285
    new-instance v27, Lw6;

    .line 286
    .line 287
    invoke-direct/range {v27 .. v39}, Lw6;-><init>(Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 288
    .line 289
    .line 290
    move-object/from16 v7, v27

    .line 291
    .line 292
    new-instance v8, Le7;

    .line 293
    .line 294
    invoke-direct {v8, v11, v7}, Le7;-><init>(Lrl;Lw6;)V

    .line 295
    .line 296
    .line 297
    :try_start_0
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 298
    .line 299
    .line 300
    move-result-object v7

    .line 301
    check-cast v7, Ljava/lang/String;

    .line 302
    .line 303
    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 304
    .line 305
    .line 306
    move-result v7

    .line 307
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 308
    .line 309
    .line 310
    move-result-object v7
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 311
    move-object/from16 v23, v7

    .line 312
    .line 313
    const/16 v24, 0x0

    .line 314
    .line 315
    goto :goto_4

    .line 316
    :catch_0
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 317
    .line 318
    .line 319
    move-result-object v7

    .line 320
    check-cast v7, Ljava/lang/String;

    .line 321
    .line 322
    move-object/from16 v24, v7

    .line 323
    .line 324
    const/16 v23, 0x0

    .line 325
    .line 326
    :goto_4
    new-instance v7, Ljava/util/ArrayList;

    .line 327
    .line 328
    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 329
    .line 330
    .line 331
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 332
    .line 333
    .line 334
    move-result-object v10

    .line 335
    check-cast v10, Ljava/util/List;

    .line 336
    .line 337
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 338
    .line 339
    .line 340
    move-result-object v10

    .line 341
    :goto_5
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    .line 342
    .line 343
    .line 344
    move-result v11

    .line 345
    if-eqz v11, :cond_d

    .line 346
    .line 347
    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 348
    .line 349
    .line 350
    move-result-object v11

    .line 351
    check-cast v11, Lo7;

    .line 352
    .line 353
    iget-object v15, v11, Lo7;->c:Lmz;

    .line 354
    .line 355
    iget-object v13, v15, Lmz;->a:Lsz;

    .line 356
    .line 357
    iget-object v15, v15, Lmz;->b:[B

    .line 358
    .line 359
    new-instance v1, Lsz;

    .line 360
    .line 361
    move-object/from16 v27, v3

    .line 362
    .line 363
    const-string v3, "proto"

    .line 364
    .line 365
    invoke-direct {v1, v3}, Lsz;-><init>(Ljava/lang/String;)V

    .line 366
    .line 367
    .line 368
    invoke-virtual {v13, v1}, Lsz;->equals(Ljava/lang/Object;)Z

    .line 369
    .line 370
    .line 371
    move-result v1

    .line 372
    if-eqz v1, :cond_5

    .line 373
    .line 374
    new-instance v1, Ldh1;

    .line 375
    .line 376
    const/4 v3, 0x1

    .line 377
    invoke-direct {v1, v3}, Ldh1;-><init>(I)V

    .line 378
    .line 379
    .line 380
    iput-object v15, v1, Ldh1;->e:Ljava/lang/Object;

    .line 381
    .line 382
    goto :goto_6

    .line 383
    :cond_5
    new-instance v1, Lsz;

    .line 384
    .line 385
    const-string v3, "json"

    .line 386
    .line 387
    invoke-direct {v1, v3}, Lsz;-><init>(Ljava/lang/String;)V

    .line 388
    .line 389
    .line 390
    invoke-virtual {v13, v1}, Lsz;->equals(Ljava/lang/Object;)Z

    .line 391
    .line 392
    .line 393
    move-result v1

    .line 394
    if-eqz v1, :cond_c

    .line 395
    .line 396
    new-instance v1, Ljava/lang/String;

    .line 397
    .line 398
    const-string v3, "UTF-8"

    .line 399
    .line 400
    invoke-static {v3}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    .line 401
    .line 402
    .line 403
    move-result-object v3

    .line 404
    invoke-direct {v1, v15, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 405
    .line 406
    .line 407
    new-instance v3, Ldh1;

    .line 408
    .line 409
    const/4 v13, 0x1

    .line 410
    invoke-direct {v3, v13}, Ldh1;-><init>(I)V

    .line 411
    .line 412
    .line 413
    iput-object v1, v3, Ldh1;->f:Ljava/lang/Object;

    .line 414
    .line 415
    move-object v1, v3

    .line 416
    :goto_6
    iget-wide v3, v11, Lo7;->d:J

    .line 417
    .line 418
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 419
    .line 420
    .line 421
    move-result-object v3

    .line 422
    iput-object v3, v1, Ldh1;->b:Ljava/lang/Object;

    .line 423
    .line 424
    iget-wide v3, v11, Lo7;->e:J

    .line 425
    .line 426
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 427
    .line 428
    .line 429
    move-result-object v3

    .line 430
    iput-object v3, v1, Ldh1;->d:Ljava/lang/Object;

    .line 431
    .line 432
    const-string v3, "tz-offset"

    .line 433
    .line 434
    iget-object v4, v11, Lo7;->f:Ljava/util/Map;

    .line 435
    .line 436
    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    .line 438
    .line 439
    move-result-object v3

    .line 440
    check-cast v3, Ljava/lang/String;

    .line 441
    .line 442
    if-nez v3, :cond_6

    .line 443
    .line 444
    const-wide/16 v3, 0x0

    .line 445
    .line 446
    goto :goto_7

    .line 447
    :cond_6
    invoke-static {v3}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    .line 448
    .line 449
    .line 450
    move-result-object v3

    .line 451
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 452
    .line 453
    .line 454
    move-result-wide v3

    .line 455
    :goto_7
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 456
    .line 457
    .line 458
    move-result-object v3

    .line 459
    iput-object v3, v1, Ldh1;->g:Ljava/lang/Object;

    .line 460
    .line 461
    const-string v3, "net-type"

    .line 462
    .line 463
    invoke-virtual {v11, v3}, Lo7;->b(Ljava/lang/String;)I

    .line 464
    .line 465
    .line 466
    move-result v3

    .line 467
    invoke-static {v3}, Lqs0;->a(I)Lqs0;

    .line 468
    .line 469
    .line 470
    move-result-object v3

    .line 471
    const-string v4, "mobile-subtype"

    .line 472
    .line 473
    invoke-virtual {v11, v4}, Lo7;->b(Ljava/lang/String;)I

    .line 474
    .line 475
    .line 476
    move-result v4

    .line 477
    invoke-static {v4}, Lps0;->a(I)Lps0;

    .line 478
    .line 479
    .line 480
    move-result-object v4

    .line 481
    new-instance v13, Lx7;

    .line 482
    .line 483
    invoke-direct {v13, v3, v4}, Lx7;-><init>(Lqs0;Lps0;)V

    .line 484
    .line 485
    .line 486
    iput-object v13, v1, Ldh1;->h:Ljava/lang/Object;

    .line 487
    .line 488
    iget-object v3, v11, Lo7;->b:Ljava/lang/Integer;

    .line 489
    .line 490
    if-eqz v3, :cond_7

    .line 491
    .line 492
    iput-object v3, v1, Ldh1;->c:Ljava/lang/Object;

    .line 493
    .line 494
    :cond_7
    iget-object v3, v1, Ldh1;->b:Ljava/lang/Object;

    .line 495
    .line 496
    check-cast v3, Ljava/lang/Long;

    .line 497
    .line 498
    if-nez v3, :cond_8

    .line 499
    .line 500
    const-string v3, " eventTimeMs"

    .line 501
    .line 502
    goto :goto_8

    .line 503
    :cond_8
    const-string v3, ""

    .line 504
    .line 505
    :goto_8
    iget-object v4, v1, Ldh1;->d:Ljava/lang/Object;

    .line 506
    .line 507
    check-cast v4, Ljava/lang/Long;

    .line 508
    .line 509
    if-nez v4, :cond_9

    .line 510
    .line 511
    const-string v4, " eventUptimeMs"

    .line 512
    .line 513
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 514
    .line 515
    .line 516
    move-result-object v3

    .line 517
    :cond_9
    iget-object v4, v1, Ldh1;->g:Ljava/lang/Object;

    .line 518
    .line 519
    check-cast v4, Ljava/lang/Long;

    .line 520
    .line 521
    if-nez v4, :cond_a

    .line 522
    .line 523
    const-string v4, " timezoneOffsetSeconds"

    .line 524
    .line 525
    invoke-virtual {v3, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 526
    .line 527
    .line 528
    move-result-object v3

    .line 529
    :cond_a
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 530
    .line 531
    .line 532
    move-result v4

    .line 533
    if-eqz v4, :cond_b

    .line 534
    .line 535
    new-instance v28, Lu7;

    .line 536
    .line 537
    iget-object v3, v1, Ldh1;->b:Ljava/lang/Object;

    .line 538
    .line 539
    check-cast v3, Ljava/lang/Long;

    .line 540
    .line 541
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 542
    .line 543
    .line 544
    move-result-wide v29

    .line 545
    iget-object v3, v1, Ldh1;->c:Ljava/lang/Object;

    .line 546
    .line 547
    move-object/from16 v31, v3

    .line 548
    .line 549
    check-cast v31, Ljava/lang/Integer;

    .line 550
    .line 551
    iget-object v3, v1, Ldh1;->d:Ljava/lang/Object;

    .line 552
    .line 553
    check-cast v3, Ljava/lang/Long;

    .line 554
    .line 555
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 556
    .line 557
    .line 558
    move-result-wide v32

    .line 559
    iget-object v3, v1, Ldh1;->e:Ljava/lang/Object;

    .line 560
    .line 561
    move-object/from16 v34, v3

    .line 562
    .line 563
    check-cast v34, [B

    .line 564
    .line 565
    iget-object v3, v1, Ldh1;->f:Ljava/lang/Object;

    .line 566
    .line 567
    move-object/from16 v35, v3

    .line 568
    .line 569
    check-cast v35, Ljava/lang/String;

    .line 570
    .line 571
    iget-object v3, v1, Ldh1;->g:Ljava/lang/Object;

    .line 572
    .line 573
    check-cast v3, Ljava/lang/Long;

    .line 574
    .line 575
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 576
    .line 577
    .line 578
    move-result-wide v36

    .line 579
    iget-object v1, v1, Ldh1;->h:Ljava/lang/Object;

    .line 580
    .line 581
    move-object/from16 v38, v1

    .line 582
    .line 583
    check-cast v38, Lx7;

    .line 584
    .line 585
    invoke-direct/range {v28 .. v38}, Lu7;-><init>(JLjava/lang/Integer;J[BLjava/lang/String;JLrs0;)V

    .line 586
    .line 587
    .line 588
    move-object/from16 v1, v28

    .line 589
    .line 590
    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 591
    .line 592
    .line 593
    :goto_9
    move-object/from16 v1, p0

    .line 594
    .line 595
    move-object/from16 v4, p1

    .line 596
    .line 597
    move-object/from16 v3, v27

    .line 598
    .line 599
    goto/16 :goto_5

    .line 600
    .line 601
    :cond_b
    const-string v0, "Missing required properties:"

    .line 602
    .line 603
    invoke-virtual {v0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 604
    .line 605
    .line 606
    move-result-object v0

    .line 607
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 608
    .line 609
    .line 610
    return-void

    .line 611
    :cond_c
    invoke-virtual {v12, v14}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 612
    .line 613
    .line 614
    move-result-object v1

    .line 615
    new-instance v3, Ljava/lang/StringBuilder;

    .line 616
    .line 617
    const-string v4, "Received event of unsupported encoding "

    .line 618
    .line 619
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 620
    .line 621
    .line 622
    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 623
    .line 624
    .line 625
    const-string v4, ". Skipping..."

    .line 626
    .line 627
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 628
    .line 629
    .line 630
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 631
    .line 632
    .line 633
    move-result-object v3

    .line 634
    invoke-static {v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 635
    .line 636
    .line 637
    goto :goto_9

    .line 638
    :cond_d
    move-object/from16 v27, v3

    .line 639
    .line 640
    new-instance v17, Lv7;

    .line 641
    .line 642
    move-object/from16 v25, v7

    .line 643
    .line 644
    move-object/from16 v22, v8

    .line 645
    .line 646
    invoke-direct/range {v17 .. v26}, Lv7;-><init>(JJLe7;Ljava/lang/Integer;Ljava/lang/String;Ljava/util/ArrayList;Lmz0;)V

    .line 647
    .line 648
    .line 649
    move-object/from16 v1, v17

    .line 650
    .line 651
    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 652
    .line 653
    .line 654
    move-object/from16 v1, p0

    .line 655
    .line 656
    move-object/from16 v4, p1

    .line 657
    .line 658
    const-wide/16 v7, -0x1

    .line 659
    .line 660
    const/4 v11, 0x0

    .line 661
    goto/16 :goto_3

    .line 662
    .line 663
    :cond_e
    move-object/from16 v27, v3

    .line 664
    .line 665
    new-instance v1, Lz6;

    .line 666
    .line 667
    invoke-direct {v1, v2}, Lz6;-><init>(Ljava/util/ArrayList;)V

    .line 668
    .line 669
    .line 670
    iget-object v2, v0, Lik;->d:Ljava/net/URL;

    .line 671
    .line 672
    if-eqz v5, :cond_10

    .line 673
    .line 674
    :try_start_1
    invoke-static {v5}, Lra;->a([B)Lra;

    .line 675
    .line 676
    .line 677
    move-result-object v2

    .line 678
    iget-object v3, v2, Lra;->b:Ljava/lang/String;

    .line 679
    .line 680
    if-eqz v3, :cond_f

    .line 681
    .line 682
    goto :goto_a

    .line 683
    :cond_f
    const/4 v3, 0x0

    .line 684
    :goto_a
    iget-object v2, v2, Lra;->a:Ljava/lang/String;

    .line 685
    .line 686
    invoke-static {v2}, Lik;->b(Ljava/lang/String;)Ljava/net/URL;

    .line 687
    .line 688
    .line 689
    move-result-object v2
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 690
    goto :goto_b

    .line 691
    :catch_1
    new-instance v0, Ly6;

    .line 692
    .line 693
    sget-object v1, Lw8;->FATAL_ERROR:Lw8;

    .line 694
    .line 695
    const-wide/16 v2, -0x1

    .line 696
    .line 697
    invoke-direct {v0, v1, v2, v3}, Ly6;-><init>(Lw8;J)V

    .line 698
    .line 699
    .line 700
    goto/16 :goto_0

    .line 701
    .line 702
    :cond_10
    const/4 v3, 0x0

    .line 703
    :goto_b
    :try_start_2
    new-instance v4, Lo4;

    .line 704
    .line 705
    const/4 v5, 0x4

    .line 706
    invoke-direct {v4, v2, v1, v3, v5}, Lo4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 707
    .line 708
    .line 709
    new-instance v1, Lv21;

    .line 710
    .line 711
    const/4 v2, 0x6

    .line 712
    invoke-direct {v1, v2, v0}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 713
    .line 714
    .line 715
    const/4 v0, 0x5

    .line 716
    :cond_11
    invoke-virtual {v1, v4}, Lv21;->j(Lo4;)Lyg;

    .line 717
    .line 718
    .line 719
    move-result-object v2

    .line 720
    iget-object v3, v2, Lyg;->c:Ljava/io/Serializable;

    .line 721
    .line 722
    check-cast v3, Ljava/net/URL;

    .line 723
    .line 724
    if-eqz v3, :cond_12

    .line 725
    .line 726
    const-string v7, "Following redirect to: %s"

    .line 727
    .line 728
    invoke-static {v14, v7, v3}, Lpf2;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 729
    .line 730
    .line 731
    new-instance v7, Lo4;

    .line 732
    .line 733
    iget-object v8, v4, Lo4;->X:Ljava/lang/Object;

    .line 734
    .line 735
    check-cast v8, Lz6;

    .line 736
    .line 737
    iget-object v4, v4, Lo4;->Y:Ljava/lang/Object;

    .line 738
    .line 739
    check-cast v4, Ljava/lang/String;

    .line 740
    .line 741
    invoke-direct {v7, v3, v8, v4, v5}, Lo4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 742
    .line 743
    .line 744
    move-object v4, v7

    .line 745
    goto :goto_c

    .line 746
    :cond_12
    const/4 v4, 0x0

    .line 747
    :goto_c
    if-eqz v4, :cond_13

    .line 748
    .line 749
    add-int/lit8 v0, v0, -0x1

    .line 750
    .line 751
    const/4 v13, 0x1

    .line 752
    if-ge v0, v13, :cond_11

    .line 753
    .line 754
    :cond_13
    iget v0, v2, Lyg;->a:I

    .line 755
    .line 756
    const/16 v1, 0xc8

    .line 757
    .line 758
    if-ne v0, v1, :cond_14

    .line 759
    .line 760
    iget-wide v0, v2, Lyg;->b:J

    .line 761
    .line 762
    new-instance v2, Ly6;

    .line 763
    .line 764
    sget-object v3, Lw8;->OK:Lw8;

    .line 765
    .line 766
    invoke-direct {v2, v3, v0, v1}, Ly6;-><init>(Lw8;J)V

    .line 767
    .line 768
    .line 769
    move-object v0, v2

    .line 770
    goto/16 :goto_0

    .line 771
    .line 772
    :catch_2
    move-exception v0

    .line 773
    goto :goto_e

    .line 774
    :cond_14
    const/16 v1, 0x1f4

    .line 775
    .line 776
    if-ge v0, v1, :cond_16

    .line 777
    .line 778
    const/16 v1, 0x194

    .line 779
    .line 780
    if-ne v0, v1, :cond_15

    .line 781
    .line 782
    goto :goto_d

    .line 783
    :cond_15
    new-instance v0, Ly6;

    .line 784
    .line 785
    sget-object v1, Lw8;->FATAL_ERROR:Lw8;

    .line 786
    .line 787
    const-wide/16 v2, -0x1

    .line 788
    .line 789
    invoke-direct {v0, v1, v2, v3}, Ly6;-><init>(Lw8;J)V

    .line 790
    .line 791
    .line 792
    goto/16 :goto_0

    .line 793
    .line 794
    :cond_16
    :goto_d
    new-instance v0, Ly6;

    .line 795
    .line 796
    sget-object v1, Lw8;->TRANSIENT_ERROR:Lw8;

    .line 797
    .line 798
    const-wide/16 v2, -0x1

    .line 799
    .line 800
    invoke-direct {v0, v1, v2, v3}, Ly6;-><init>(Lw8;J)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2

    .line 801
    .line 802
    .line 803
    goto/16 :goto_0

    .line 804
    .line 805
    :goto_e
    const-string v1, "Could not make request to the backend"

    .line 806
    .line 807
    invoke-virtual {v12, v14}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 808
    .line 809
    .line 810
    move-result-object v2

    .line 811
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 812
    .line 813
    .line 814
    new-instance v0, Ly6;

    .line 815
    .line 816
    sget-object v1, Lw8;->TRANSIENT_ERROR:Lw8;

    .line 817
    .line 818
    const-wide/16 v2, -0x1

    .line 819
    .line 820
    invoke-direct {v0, v1, v2, v3}, Ly6;-><init>(Lw8;J)V

    .line 821
    .line 822
    .line 823
    goto/16 :goto_0

    .line 824
    .line 825
    :goto_f
    new-instance v0, Ljj;

    .line 826
    .line 827
    move-object/from16 v1, p0

    .line 828
    .line 829
    move-object/from16 v4, p1

    .line 830
    .line 831
    move/from16 v5, p2

    .line 832
    .line 833
    move-object/from16 v3, v27

    .line 834
    .line 835
    invoke-direct/range {v0 .. v5}, Ljj;-><init>(Ldh1;Ly6;Ljava/lang/Iterable;Lo8;I)V

    .line 836
    .line 837
    .line 838
    invoke-virtual {v6, v0}, Lh31;->e(Lbf1;)Ljava/lang/Object;

    .line 839
    .line 840
    .line 841
    return-void
.end method

.method public e(Landroid/content/Intent;)V
    .locals 4

    .line 1
    iget-object v0, p0, Ldh1;->c:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lm40;

    .line 4
    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const/16 p0, 0x5873

    .line 8
    .line 9
    invoke-virtual {v0, p1, p0}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const/high16 v0, 0x10000000

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Ldh1;->d:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Lq61;

    .line 21
    .line 22
    iget-object v1, v0, Lq61;->W:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 23
    .line 24
    const/4 v2, 0x0

    .line 25
    const/4 v3, 0x1

    .line 26
    invoke-virtual {v1, v2, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_1

    .line 31
    .line 32
    iget-object v1, v0, Lq61;->V:Lg60;

    .line 33
    .line 34
    if-eqz v1, :cond_1

    .line 35
    .line 36
    const-string v2, "dev.fluttercommunity.plus/share/unavailable"

    .line 37
    .line 38
    invoke-virtual {v1, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    const/4 v1, 0x0

    .line 42
    iput-object v1, v0, Lq61;->V:Lg60;

    .line 43
    .line 44
    :cond_1
    iget-object p0, p0, Ldh1;->b:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast p0, Landroid/content/Context;

    .line 47
    .line 48
    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 49
    .line 50
    .line 51
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, Ldh1;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v1, "SessionConfig@"

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string v1, " {useCases="

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    iget-object v1, p0, Ldh1;->f:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v1, Ljava/util/List;

    .line 37
    .line 38
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    const-string v1, ", frameRateRange="

    .line 42
    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    iget-object v1, p0, Ldh1;->c:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v1, Landroid/util/Range;

    .line 49
    .line 50
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v1, ", requiredFeatureGroup="

    .line 54
    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    iget-object v1, p0, Ldh1;->d:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v1, Ljava/util/Set;

    .line 61
    .line 62
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string v1, ", preferredFeatureGroup="

    .line 66
    .line 67
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    iget-object v1, p0, Ldh1;->e:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v1, Ljava/util/List;

    .line 73
    .line 74
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    const-string v1, ", effects="

    .line 78
    .line 79
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    iget-object p0, p0, Ldh1;->b:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast p0, Ljava/util/List;

    .line 85
    .line 86
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    const-string p0, ", viewPort=null}"

    .line 90
    .line 91
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 92
    .line 93
    .line 94
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    return-object p0

    .line 99
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method
