.class public final Lzq0;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:Lm01;

.field public final synthetic a0:Ll61;

.field public final synthetic b0:Lbr0;

.field public final synthetic c0:Ljava/util/ArrayList;

.field public final synthetic d0:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Lm01;Ll61;Lbr0;Ljava/util/ArrayList;Ljava/util/concurrent/atomic/AtomicBoolean;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lzq0;->Z:Lm01;

    .line 2
    .line 3
    iput-object p2, p0, Lzq0;->a0:Ll61;

    .line 4
    .line 5
    iput-object p3, p0, Lzq0;->b0:Lbr0;

    .line 6
    .line 7
    iput-object p4, p0, Lzq0;->c0:Ljava/util/ArrayList;

    .line 8
    .line 9
    iput-object p5, p0, Lzq0;->d0:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 10
    .line 11
    const/4 p1, 0x2

    .line 12
    invoke-direct {p0, p1, p6}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    .line 1
    new-instance v0, Lzq0;

    .line 2
    .line 3
    iget-object v4, p0, Lzq0;->c0:Ljava/util/ArrayList;

    .line 4
    .line 5
    iget-object v5, p0, Lzq0;->d0:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 6
    .line 7
    iget-object v1, p0, Lzq0;->Z:Lm01;

    .line 8
    .line 9
    iget-object v2, p0, Lzq0;->a0:Ll61;

    .line 10
    .line 11
    iget-object v3, p0, Lzq0;->b0:Lbr0;

    .line 12
    .line 13
    move-object v6, p2

    .line 14
    invoke-direct/range {v0 .. v6}, Lzq0;-><init>(Lm01;Ll61;Lbr0;Ljava/util/ArrayList;Ljava/util/concurrent/atomic/AtomicBoolean;Lkotlin/coroutines/Continuation;)V

    .line 15
    .line 16
    .line 17
    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lup;

    .line 2
    .line 3
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lzq0;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lzq0;

    .line 10
    .line 11
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lzq0;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12

    .line 1
    iget-object v1, p0, Lzq0;->d0:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 2
    .line 3
    iget-object v2, p0, Lzq0;->b0:Lbr0;

    .line 4
    .line 5
    iget-object v3, p0, Lzq0;->a0:Ll61;

    .line 6
    .line 7
    iget-object v4, p0, Lzq0;->Z:Lm01;

    .line 8
    .line 9
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    :try_start_0
    iget-object v0, v4, Lm01;->V:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v0, Landroid/graphics/Bitmap;

    .line 19
    .line 20
    if-nez v0, :cond_0

    .line 21
    .line 22
    invoke-static {v3}, Lge2;->a(Lng0;)Landroid/graphics/Bitmap;

    .line 23
    .line 24
    .line 25
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    :cond_0
    move-object v5, v0

    .line 27
    goto :goto_0

    .line 28
    :catchall_0
    move-exception v0

    .line 29
    move-object p0, v0

    .line 30
    move-object v5, p1

    .line 31
    goto/16 :goto_6

    .line 32
    .line 33
    :catch_0
    move-exception v0

    .line 34
    move-object p0, v0

    .line 35
    move-object v5, p1

    .line 36
    goto/16 :goto_4

    .line 37
    .line 38
    :goto_0
    :try_start_1
    iget-object v0, v2, Lbr0;->i:Lml0;

    .line 39
    .line 40
    if-eqz v0, :cond_1

    .line 41
    .line 42
    invoke-virtual {v0}, Lml0;->a()Ltf;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    check-cast v0, Lp70;

    .line 49
    .line 50
    iget-object v0, v0, Lp70;->V:Ltf;

    .line 51
    .line 52
    invoke-interface {v0}, Ltf;->a()I

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    goto :goto_1

    .line 57
    :catchall_1
    move-exception v0

    .line 58
    move-object p0, v0

    .line 59
    goto/16 :goto_6

    .line 60
    .line 61
    :catch_1
    move-exception v0

    .line 62
    move-object p0, v0

    .line 63
    goto/16 :goto_4

    .line 64
    .line 65
    :cond_1
    const/16 v0, 0x5a

    .line 66
    .line 67
    :goto_1
    new-instance v10, Landroid/graphics/Matrix;

    .line 68
    .line 69
    invoke-direct {v10}, Landroid/graphics/Matrix;-><init>()V

    .line 70
    .line 71
    .line 72
    int-to-float v0, v0

    .line 73
    invoke-virtual {v10, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 74
    .line 75
    .line 76
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getWidth()I

    .line 77
    .line 78
    .line 79
    move-result v8

    .line 80
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    .line 81
    .line 82
    .line 83
    move-result v9

    .line 84
    const/4 v11, 0x1

    .line 85
    const/4 v6, 0x0

    .line 86
    const/4 v7, 0x0

    .line 87
    invoke-static/range {v5 .. v11}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    .line 88
    .line 89
    .line 90
    move-result-object v6

    .line 91
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 92
    .line 93
    .line 94
    :try_start_2
    iget-boolean p1, v2, Lbr0;->t:Z

    .line 95
    .line 96
    if-eqz p1, :cond_2

    .line 97
    .line 98
    invoke-static {v6}, Lfw1;->a(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    invoke-virtual {v6}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 103
    .line 104
    .line 105
    goto :goto_2

    .line 106
    :catchall_2
    move-exception v0

    .line 107
    move-object p0, v0

    .line 108
    move-object p1, v6

    .line 109
    goto/16 :goto_6

    .line 110
    .line 111
    :catch_2
    move-exception v0

    .line 112
    move-object p0, v0

    .line 113
    move-object p1, v6

    .line 114
    goto :goto_4

    .line 115
    :cond_2
    move-object p1, v6

    .line 116
    :goto_2
    :try_start_3
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 117
    .line 118
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 119
    .line 120
    .line 121
    sget-object v6, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    .line 122
    .line 123
    const/16 v7, 0x50

    .line 124
    .line 125
    invoke-virtual {p1, v6, v7, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 126
    .line 127
    .line 128
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 129
    .line 130
    .line 131
    move-result-object v0

    .line 132
    iget-object v6, v2, Lbr0;->c:Ler0;

    .line 133
    .line 134
    iget-object p0, p0, Lzq0;->c0:Ljava/util/ArrayList;

    .line 135
    .line 136
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    .line 137
    .line 138
    .line 139
    move-result v7

    .line 140
    new-instance v8, Ljava/lang/Integer;

    .line 141
    .line 142
    invoke-direct {v8, v7}, Ljava/lang/Integer;-><init>(I)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    .line 146
    .line 147
    .line 148
    move-result v7

    .line 149
    new-instance v9, Ljava/lang/Integer;

    .line 150
    .line 151
    invoke-direct {v9, v7}, Ljava/lang/Integer;-><init>(I)V

    .line 152
    .line 153
    .line 154
    invoke-virtual {v6, p0, v0, v8, v9}, Ler0;->c(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/Integer;Ljava/lang/Integer;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 155
    .line 156
    .line 157
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    .line 158
    .line 159
    .line 160
    move-result p0

    .line 161
    if-nez p0, :cond_3

    .line 162
    .line 163
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 164
    .line 165
    .line 166
    :cond_3
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    .line 167
    .line 168
    .line 169
    move-result p0

    .line 170
    if-nez p0, :cond_4

    .line 171
    .line 172
    :goto_3
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 173
    .line 174
    .line 175
    :cond_4
    invoke-static {v1, v4, v3}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 176
    .line 177
    .line 178
    goto :goto_5

    .line 179
    :goto_4
    :try_start_4
    iget-object v0, v2, Lbr0;->d:Ldr0;

    .line 180
    .line 181
    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    .line 182
    .line 183
    .line 184
    move-result-object v2

    .line 185
    if-nez v2, :cond_5

    .line 186
    .line 187
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v2

    .line 191
    :cond_5
    invoke-virtual {v0, v2}, Ldr0;->d(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 192
    .line 193
    .line 194
    if-eqz p1, :cond_6

    .line 195
    .line 196
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    .line 197
    .line 198
    .line 199
    move-result p0

    .line 200
    if-nez p0, :cond_6

    .line 201
    .line 202
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 203
    .line 204
    .line 205
    :cond_6
    if-eqz v5, :cond_4

    .line 206
    .line 207
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    .line 208
    .line 209
    .line 210
    move-result p0

    .line 211
    if-nez p0, :cond_4

    .line 212
    .line 213
    goto :goto_3

    .line 214
    :goto_5
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 215
    .line 216
    return-object p0

    .line 217
    :goto_6
    if-eqz p1, :cond_7

    .line 218
    .line 219
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->isRecycled()Z

    .line 220
    .line 221
    .line 222
    move-result v0

    .line 223
    if-nez v0, :cond_7

    .line 224
    .line 225
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V

    .line 226
    .line 227
    .line 228
    :cond_7
    if-eqz v5, :cond_8

    .line 229
    .line 230
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->isRecycled()Z

    .line 231
    .line 232
    .line 233
    move-result p1

    .line 234
    if-nez p1, :cond_8

    .line 235
    .line 236
    invoke-virtual {v5}, Landroid/graphics/Bitmap;->recycle()V

    .line 237
    .line 238
    .line 239
    :cond_8
    invoke-static {v1, v4, v3}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 240
    .line 241
    .line 242
    throw p0
.end method
