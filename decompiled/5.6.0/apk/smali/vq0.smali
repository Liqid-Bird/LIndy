.class public final synthetic Lvq0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic V:Lbr0;

.field public final synthetic W:Ll61;

.field public final synthetic X:Lcom/google/mlkit/vision/common/InputImage;

.field public final synthetic Y:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final synthetic Z:Lm01;


# direct methods
.method public synthetic constructor <init>(Lbr0;Ll61;Lcom/google/mlkit/vision/common/InputImage;Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lvq0;->V:Lbr0;

    .line 5
    .line 6
    iput-object p2, p0, Lvq0;->W:Ll61;

    .line 7
    .line 8
    iput-object p3, p0, Lvq0;->X:Lcom/google/mlkit/vision/common/InputImage;

    .line 9
    .line 10
    iput-object p4, p0, Lvq0;->Y:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 11
    .line 12
    iput-object p5, p0, Lvq0;->Z:Lm01;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget-object v3, p0, Lvq0;->V:Lbr0;

    .line 2
    .line 3
    iget-object v2, p0, Lvq0;->W:Ll61;

    .line 4
    .line 5
    iget-object v5, p0, Lvq0;->Y:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 6
    .line 7
    iget-object v1, p0, Lvq0;->Z:Lm01;

    .line 8
    .line 9
    check-cast p1, Ljava/util/List;

    .line 10
    .line 11
    :try_start_0
    iget-object v0, v3, Lbr0;->u:Ldw;

    .line 12
    .line 13
    sget-object v4, Ldw;->NO_DUPLICATES:Ldw;

    .line 14
    .line 15
    if-ne v0, v4, :cond_3

    .line 16
    .line 17
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    new-instance v0, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 26
    .line 27
    .line 28
    move-result-object v4

    .line 29
    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 30
    .line 31
    .line 32
    move-result v6

    .line 33
    if-eqz v6, :cond_1

    .line 34
    .line 35
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    check-cast v6, Lcom/google/mlkit/vision/barcode/common/Barcode;

    .line 40
    .line 41
    invoke-virtual {v6}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getRawValue()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v6

    .line 45
    if-eqz v6, :cond_0

    .line 46
    .line 47
    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    goto :goto_0

    .line 51
    :catch_0
    move-exception v0

    .line 52
    move-object p0, v0

    .line 53
    goto/16 :goto_6

    .line 54
    .line 55
    :cond_1
    invoke-static {v0}, Lfm;->x(Ljava/util/AbstractCollection;)Ljava/util/List;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    iget-object v4, v3, Lbr0;->m:Ljava/util/List;

    .line 60
    .line 61
    invoke-virtual {v0, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    if-eqz v4, :cond_2

    .line 66
    .line 67
    invoke-static {v5, v1, v2}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 68
    .line 69
    .line 70
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 71
    .line 72
    return-object p0

    .line 73
    :cond_2
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 74
    .line 75
    .line 76
    move-result v4

    .line 77
    if-nez v4, :cond_3

    .line 78
    .line 79
    iput-object v0, v3, Lbr0;->m:Ljava/util/List;

    .line 80
    .line 81
    :cond_3
    new-instance v4, Ljava/util/ArrayList;

    .line 82
    .line 83
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 84
    .line 85
    .line 86
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 91
    .line 92
    .line 93
    move-result v0

    .line 94
    if-eqz v0, :cond_6

    .line 95
    .line 96
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    check-cast v0, Lcom/google/mlkit/vision/barcode/common/Barcode;

    .line 101
    .line 102
    iget-object v6, v3, Lbr0;->s:Ljava/util/List;

    .line 103
    .line 104
    if-nez v6, :cond_5

    .line 105
    .line 106
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 107
    .line 108
    .line 109
    invoke-static {v0}, Lkr0;->c(Lcom/google/mlkit/vision/barcode/common/Barcode;)Ljava/util/Map;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    goto :goto_1

    .line 117
    :cond_5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    .line 119
    .line 120
    invoke-static {v6, v0, v2}, Lbr0;->b(Ljava/util/List;Lcom/google/mlkit/vision/barcode/common/Barcode;Ll61;)Z

    .line 121
    .line 122
    .line 123
    move-result v6

    .line 124
    if-eqz v6, :cond_4

    .line 125
    .line 126
    invoke-static {v0}, Lkr0;->c(Lcom/google/mlkit/vision/barcode/common/Barcode;)Ljava/util/Map;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 131
    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_6
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    .line 135
    .line 136
    .line 137
    move-result p1

    .line 138
    if-eqz p1, :cond_7

    .line 139
    .line 140
    invoke-static {v5, v1, v2}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 141
    .line 142
    .line 143
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 144
    .line 145
    return-object p0

    .line 146
    :cond_7
    iget-object p1, v3, Lbr0;->i:Lml0;

    .line 147
    .line 148
    const/4 v0, 0x0

    .line 149
    if-eqz p1, :cond_8

    .line 150
    .line 151
    invoke-virtual {p1}, Lml0;->a()Ltf;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    if-eqz p1, :cond_8

    .line 156
    .line 157
    check-cast p1, Lp70;

    .line 158
    .line 159
    invoke-virtual {p1}, Lp70;->a()I

    .line 160
    .line 161
    .line 162
    move-result p1

    .line 163
    goto :goto_2

    .line 164
    :cond_8
    move p1, v0

    .line 165
    :goto_2
    rem-int/lit16 p1, p1, 0xb4

    .line 166
    .line 167
    if-nez p1, :cond_9

    .line 168
    .line 169
    const/4 v0, 0x1

    .line 170
    :cond_9
    iget-boolean p1, v3, Lbr0;->w:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 171
    .line 172
    const/4 v7, 0x0

    .line 173
    if-nez p1, :cond_c

    .line 174
    .line 175
    :try_start_1
    iget-object p1, v3, Lbr0;->c:Ler0;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    .line 177
    iget-object p0, p0, Lvq0;->X:Lcom/google/mlkit/vision/common/InputImage;

    .line 178
    .line 179
    if-eqz v0, :cond_a

    .line 180
    .line 181
    :try_start_2
    invoke-virtual {p0}, Lcom/google/mlkit/vision/common/InputImage;->getWidth()I

    .line 182
    .line 183
    .line 184
    move-result v6

    .line 185
    goto :goto_3

    .line 186
    :catchall_0
    move-exception v0

    .line 187
    move-object p0, v0

    .line 188
    goto :goto_5

    .line 189
    :cond_a
    invoke-virtual {p0}, Lcom/google/mlkit/vision/common/InputImage;->getHeight()I

    .line 190
    .line 191
    .line 192
    move-result v6

    .line 193
    :goto_3
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 194
    .line 195
    .line 196
    move-result-object v6

    .line 197
    if-eqz v0, :cond_b

    .line 198
    .line 199
    invoke-virtual {p0}, Lcom/google/mlkit/vision/common/InputImage;->getHeight()I

    .line 200
    .line 201
    .line 202
    move-result p0

    .line 203
    goto :goto_4

    .line 204
    :cond_b
    invoke-virtual {p0}, Lcom/google/mlkit/vision/common/InputImage;->getWidth()I

    .line 205
    .line 206
    .line 207
    move-result p0

    .line 208
    :goto_4
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    invoke-virtual {p1, v4, v7, v6, p0}, Ler0;->c(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/Integer;Ljava/lang/Integer;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 213
    .line 214
    .line 215
    :try_start_3
    invoke-static {v5, v1, v2}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 216
    .line 217
    .line 218
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 219
    .line 220
    return-object p0

    .line 221
    :goto_5
    invoke-static {v5, v1, v2}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 222
    .line 223
    .line 224
    throw p0

    .line 225
    :cond_c
    sget-object p0, Ldx;->a:Lev;

    .line 226
    .line 227
    sget-object p0, Lav;->X:Lav;

    .line 228
    .line 229
    invoke-static {p0}, Lu92;->a(Lkp;)Lwo;

    .line 230
    .line 231
    .line 232
    move-result-object p0

    .line 233
    new-instance v0, Lzq0;

    .line 234
    .line 235
    const/4 v6, 0x0

    .line 236
    invoke-direct/range {v0 .. v6}, Lzq0;-><init>(Lm01;Ll61;Lbr0;Ljava/util/ArrayList;Ljava/util/concurrent/atomic/AtomicBoolean;Lkotlin/coroutines/Continuation;)V

    .line 237
    .line 238
    .line 239
    const/4 p1, 0x3

    .line 240
    invoke-static {p0, v7, v7, v0, p1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 241
    .line 242
    .line 243
    goto :goto_7

    .line 244
    :goto_6
    invoke-static {v5, v1, v2}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 245
    .line 246
    .line 247
    iget-object p1, v3, Lbr0;->d:Ldr0;

    .line 248
    .line 249
    invoke-virtual {p0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    .line 250
    .line 251
    .line 252
    move-result-object v0

    .line 253
    if-nez v0, :cond_d

    .line 254
    .line 255
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 256
    .line 257
    .line 258
    move-result-object v0

    .line 259
    :cond_d
    invoke-virtual {p1, v0}, Ldr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 260
    .line 261
    .line 262
    :goto_7
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 263
    .line 264
    return-object p0
.end method
