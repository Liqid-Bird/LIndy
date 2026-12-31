.class public final Lye;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lcf1;

.field public final b:Leh;

.field public final c:Ldk0;

.field public final d:Lbj;

.field public final e:Lne;

.field public final f:Lkv0;

.field public final g:Lcf1;

.field public h:Ljava/util/Set;

.field public final i:Ljava/lang/Object;

.field public final j:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method public constructor <init>(Lcf1;Landroid/content/Context;Lc7;Lao;Leh;Ldk0;Lbj;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lye;->a:Lcf1;

    .line 5
    .line 6
    iput-object p5, p0, Lye;->b:Leh;

    .line 7
    .line 8
    iput-object p6, p0, Lye;->c:Ldk0;

    .line 9
    .line 10
    iput-object p7, p0, Lye;->d:Lbj;

    .line 11
    .line 12
    new-instance p5, Lne;

    .line 13
    .line 14
    invoke-virtual {p1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p6

    .line 18
    check-cast p6, Ljg;

    .line 19
    .line 20
    invoke-virtual {p1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    check-cast p1, Ljg;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljg;->b()Lre;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-direct {p5, p6, p1}, Lne;-><init>(Ljg;Lre;)V

    .line 31
    .line 32
    .line 33
    iput-object p5, p0, Lye;->e:Lne;

    .line 34
    .line 35
    new-instance p1, Lxe;

    .line 36
    .line 37
    invoke-direct {p1, p2, p3, p0, p4}, Lxe;-><init>(Landroid/content/Context;Lc7;Lye;Lao;)V

    .line 38
    .line 39
    .line 40
    new-instance p4, Lcf1;

    .line 41
    .line 42
    invoke-direct {p4, p1}, Lcf1;-><init>(Lj90;)V

    .line 43
    .line 44
    .line 45
    iput-object p4, p0, Lye;->g:Lcf1;

    .line 46
    .line 47
    sget-object p1, Llz;->V:Llz;

    .line 48
    .line 49
    iput-object p1, p0, Lye;->h:Ljava/util/Set;

    .line 50
    .line 51
    new-instance p1, Ljava/lang/Object;

    .line 52
    .line 53
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object p1, p0, Lye;->i:Ljava/lang/Object;

    .line 57
    .line 58
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 59
    .line 60
    const/4 p5, 0x0

    .line 61
    invoke-direct {p1, p5}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 62
    .line 63
    .line 64
    iput-object p1, p0, Lye;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 65
    .line 66
    invoke-virtual {p4}, Lcf1;->getValue()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    check-cast p1, Lzs;

    .line 71
    .line 72
    invoke-virtual {p1}, Lzs;->a()Lre;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-static {p1}, Lre;->a(Lre;)Ljava/util/ArrayList;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    if-eqz p1, :cond_0

    .line 81
    .line 82
    new-instance p4, Ljava/util/ArrayList;

    .line 83
    .line 84
    invoke-static {p1}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 85
    .line 86
    .line 87
    move-result p6

    .line 88
    invoke-direct {p4, p6}, Ljava/util/ArrayList;-><init>(I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    .line 92
    .line 93
    .line 94
    move-result p6

    .line 95
    :goto_0
    if-ge p5, p6, :cond_1

    .line 96
    .line 97
    invoke-virtual {p1, p5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object p7

    .line 101
    add-int/lit8 p5, p5, 0x1

    .line 102
    .line 103
    check-cast p7, Lqf;

    .line 104
    .line 105
    iget-object p7, p7, Lqf;->a:Ljava/lang/String;

    .line 106
    .line 107
    invoke-virtual {p4, p7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_0
    sget-object p4, Ljz;->V:Ljz;

    .line 112
    .line 113
    :cond_1
    new-instance p1, Lkv0;

    .line 114
    .line 115
    iget-object p5, p0, Lye;->a:Lcf1;

    .line 116
    .line 117
    invoke-virtual {p5}, Lcf1;->getValue()Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p5

    .line 121
    check-cast p5, Ljg;

    .line 122
    .line 123
    invoke-virtual {p5}, Ljg;->b()Lre;

    .line 124
    .line 125
    .line 126
    move-result-object p5

    .line 127
    invoke-virtual {p5}, Lre;->d()Lmb;

    .line 128
    .line 129
    .line 130
    move-result-object p5

    .line 131
    iget-object p5, p5, Lmb;->b:Ltc;

    .line 132
    .line 133
    iget-object p5, p5, Ltc;->k:Le01;

    .line 134
    .line 135
    iget-object p3, p3, Lc7;->a:Ljava/util/concurrent/Executor;

    .line 136
    .line 137
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    new-instance p6, Lr00;

    .line 141
    .line 142
    invoke-direct {p6, p3}, Lr00;-><init>(Ljava/util/concurrent/Executor;)V

    .line 143
    .line 144
    .line 145
    invoke-static {p6}, Lu92;->a(Lkp;)Lwo;

    .line 146
    .line 147
    .line 148
    move-result-object p3

    .line 149
    invoke-direct {p1, p5, p3, p4, p2}, Lkv0;-><init>(Le01;Lwo;Ljava/util/List;Landroid/content/Context;)V

    .line 150
    .line 151
    .line 152
    iput-object p1, p0, Lye;->f:Lkv0;

    .line 153
    .line 154
    invoke-virtual {p0, p4}, Lye;->d(Ljava/util/List;)V

    .line 155
    .line 156
    .line 157
    return-void
.end method


# virtual methods
.method public final a(Ljava/util/List;)Ljava/util/LinkedHashSet;
    .locals 11

    .line 1
    iget-object v0, p0, Lye;->g:Lcf1;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    check-cast v1, Lzs;

    .line 8
    .line 9
    invoke-static {p1}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    iget-object v2, p0, Lye;->c:Ldk0;

    .line 14
    .line 15
    const-string v3, "CXCP"

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    :try_start_0
    new-instance v4, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-virtual {v1}, Lzs;->a()Lre;

    .line 26
    .line 27
    .line 28
    move-result-object v5
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1

    .line 29
    iget-object p0, p0, Lye;->b:Leh;

    .line 30
    .line 31
    if-nez p0, :cond_0

    .line 32
    .line 33
    goto/16 :goto_4

    .line 34
    .line 35
    :cond_0
    :try_start_1
    invoke-virtual {p0}, Leh;->b()Ljava/lang/Integer;

    .line 36
    .line 37
    .line 38
    move-result-object v6

    .line 39
    invoke-static {v5, v6}, Lvx1;->a(Lre;Ljava/lang/Integer;)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v5
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    .line 43
    goto :goto_1

    .line 44
    :catch_0
    move-exception v5

    .line 45
    :try_start_2
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 46
    .line 47
    .line 48
    move-result v6

    .line 49
    if-eqz v6, :cond_1

    .line 50
    .line 51
    const-string v6, "Unable to get Metadata for cameraID 0 and/or 1"

    .line 52
    .line 53
    invoke-static {v3, v6, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :catch_1
    move-exception p0

    .line 58
    goto/16 :goto_7

    .line 59
    .line 60
    :cond_1
    :goto_0
    const/4 v5, 0x0

    .line 61
    :goto_1
    new-instance v6, Ljava/util/ArrayList;

    .line 62
    .line 63
    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 64
    .line 65
    .line 66
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 71
    .line 72
    .line 73
    move-result v7

    .line 74
    if-eqz v7, :cond_3

    .line 75
    .line 76
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v7

    .line 80
    check-cast v7, Ljava/lang/String;

    .line 81
    .line 82
    invoke-static {v7, v5}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result v8

    .line 86
    if-eqz v8, :cond_2

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_2
    iget-object v8, v1, Lzs;->b:Lzs;

    .line 90
    .line 91
    new-instance v9, Lz60;

    .line 92
    .line 93
    invoke-static {v7}, Lqf;->a(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    const/4 v10, 0x1

    .line 97
    invoke-direct {v9, v7, v10}, Lz60;-><init>(Ljava/lang/String;I)V

    .line 98
    .line 99
    .line 100
    new-instance v7, Lbt;

    .line 101
    .line 102
    invoke-direct {v7, v8, v9, v2}, Lbt;-><init>(Lzs;Lz60;Ldk0;)V

    .line 103
    .line 104
    .line 105
    iget-object v7, v7, Lbt;->z:Ld50;

    .line 106
    .line 107
    invoke-virtual {v7}, Ld50;->get()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v7

    .line 111
    check-cast v7, Lvf;

    .line 112
    .line 113
    invoke-interface {v7}, Lvf;->k()Ltf;

    .line 114
    .line 115
    .line 116
    move-result-object v7

    .line 117
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 121
    .line 122
    .line 123
    goto :goto_2

    .line 124
    :cond_3
    invoke-virtual {p0, v6}, Leh;->a(Ljava/util/ArrayList;)Ljava/util/List;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 129
    .line 130
    .line 131
    move-result-object p0

    .line 132
    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    if-eqz p1, :cond_4

    .line 137
    .line 138
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    move-result-object p1

    .line 142
    check-cast p1, Ltf;

    .line 143
    .line 144
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 145
    .line 146
    .line 147
    check-cast p1, Ltf;

    .line 148
    .line 149
    invoke-interface {p1}, Ltf;->f()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    .line 155
    .line 156
    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_1

    .line 157
    .line 158
    .line 159
    goto :goto_3

    .line 160
    :cond_4
    move-object p1, v4

    .line 161
    :goto_4
    new-instance p0, Ljava/util/LinkedHashSet;

    .line 162
    .line 163
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    move-result-object v0

    .line 167
    check-cast v0, Lzs;

    .line 168
    .line 169
    invoke-virtual {v0}, Lzs;->a()Lre;

    .line 170
    .line 171
    .line 172
    move-result-object v0

    .line 173
    new-instance v1, Ljava/util/ArrayList;

    .line 174
    .line 175
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 176
    .line 177
    .line 178
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 179
    .line 180
    .line 181
    move-result-object p1

    .line 182
    :cond_5
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 183
    .line 184
    .line 185
    move-result v2

    .line 186
    if-eqz v2, :cond_9

    .line 187
    .line 188
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 189
    .line 190
    .line 191
    move-result-object v2

    .line 192
    check-cast v2, Ljava/lang/String;

    .line 193
    .line 194
    const-string v4, "0"

    .line 195
    .line 196
    invoke-static {v2, v4}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 197
    .line 198
    .line 199
    move-result v4

    .line 200
    if-nez v4, :cond_8

    .line 201
    .line 202
    const-string v4, "1"

    .line 203
    .line 204
    invoke-static {v2, v4}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 205
    .line 206
    .line 207
    move-result v4

    .line 208
    if-eqz v4, :cond_6

    .line 209
    .line 210
    goto :goto_6

    .line 211
    :cond_6
    invoke-static {v0, v2}, Lbx1;->a(Lre;Ljava/lang/String;)Z

    .line 212
    .line 213
    .line 214
    move-result v4

    .line 215
    if-eqz v4, :cond_7

    .line 216
    .line 217
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 218
    .line 219
    .line 220
    goto :goto_5

    .line 221
    :cond_7
    invoke-static {v3}, Lnf2;->e(Ljava/lang/String;)Z

    .line 222
    .line 223
    .line 224
    move-result v4

    .line 225
    if-eqz v4, :cond_5

    .line 226
    .line 227
    new-instance v4, Ljava/lang/StringBuilder;

    .line 228
    .line 229
    const-string v5, "Camera "

    .line 230
    .line 231
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 232
    .line 233
    .line 234
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    const-string v2, " is filtered out because its capabilities do not contain REQUEST_AVAILABLE_CAPABILITIES_BACKWARD_COMPATIBLE."

    .line 238
    .line 239
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    .line 241
    .line 242
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v2

    .line 246
    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    .line 248
    .line 249
    goto :goto_5

    .line 250
    :cond_8
    :goto_6
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 251
    .line 252
    .line 253
    goto :goto_5

    .line 254
    :cond_9
    invoke-direct {p0, v1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    .line 255
    .line 256
    .line 257
    return-object p0

    .line 258
    :goto_7
    invoke-static {}, Lnf2;->f()Z

    .line 259
    .line 260
    .line 261
    move-result p1

    .line 262
    if-eqz p1, :cond_a

    .line 263
    .line 264
    const-string p1, "Error while accessing info about cameras."

    .line 265
    .line 266
    invoke-static {v3, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 267
    .line 268
    .line 269
    :cond_a
    new-instance p1, Lfh0;

    .line 270
    .line 271
    invoke-direct {p1, p0}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    .line 272
    .line 273
    .line 274
    throw p1
.end method

.method public final b()Ljava/util/Set;
    .locals 2

    .line 1
    iget-object v0, p0, Lye;->i:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object v1, p0, Lye;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5
    .line 6
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    sget-object p0, Llz;->V:Llz;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 13
    .line 14
    monitor-exit v0

    .line 15
    return-object p0

    .line 16
    :catchall_0
    move-exception p0

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    :try_start_1
    new-instance v1, Ljava/util/LinkedHashSet;

    .line 19
    .line 20
    iget-object p0, p0, Lye;->h:Ljava/util/Set;

    .line 21
    .line 22
    invoke-direct {v1, p0}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 23
    .line 24
    .line 25
    monitor-exit v0

    .line 26
    return-object v1

    .line 27
    :goto_0
    monitor-exit v0

    .line 28
    throw p0
.end method

.method public final c(Ljava/lang/String;)Lvf;
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lye;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lye;->g:Lcf1;

    .line 13
    .line 14
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    check-cast v0, Lzs;

    .line 19
    .line 20
    iget-object v0, v0, Lzs;->b:Lzs;

    .line 21
    .line 22
    new-instance v1, Lz60;

    .line 23
    .line 24
    invoke-static {p1}, Lqf;->a(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const/4 v2, 0x1

    .line 28
    invoke-direct {v1, p1, v2}, Lz60;-><init>(Ljava/lang/String;I)V

    .line 29
    .line 30
    .line 31
    new-instance p1, Lbt;

    .line 32
    .line 33
    iget-object p0, p0, Lye;->c:Ldk0;

    .line 34
    .line 35
    invoke-direct {p1, v0, v1, p0}, Lbt;-><init>(Lzs;Lz60;Ldk0;)V

    .line 36
    .line 37
    .line 38
    iget-object p0, p1, Lbt;->z:Ld50;

    .line 39
    .line 40
    invoke-virtual {p0}, Ld50;->get()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    check-cast p0, Lvf;

    .line 45
    .line 46
    return-object p0

    .line 47
    :cond_0
    new-instance p0, Lii;

    .line 48
    .line 49
    const-string p1, "CameraFactory has been shut down."

    .line 50
    .line 51
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p0
.end method

.method public final d(Ljava/util/List;)V
    .locals 4

    .line 1
    const-string v0, "Updated available camera list: "

    .line 2
    .line 3
    iget-object v1, p0, Lye;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4
    .line 5
    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    invoke-virtual {p0, p1}, Lye;->a(Ljava/util/List;)Ljava/util/LinkedHashSet;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iget-object v1, p0, Lye;->i:Ljava/lang/Object;

    .line 17
    .line 18
    monitor-enter v1

    .line 19
    :try_start_0
    iget-object v2, p0, Lye;->j:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 20
    .line 21
    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 22
    .line 23
    .line 24
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    monitor-exit v1

    .line 28
    return-void

    .line 29
    :cond_1
    :try_start_1
    iget-object v2, p0, Lye;->h:Ljava/util/Set;

    .line 30
    .line 31
    invoke-static {v2, p1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    if-eqz v2, :cond_2

    .line 36
    .line 37
    monitor-exit v1

    .line 38
    return-void

    .line 39
    :cond_2
    :try_start_2
    const-string v2, "CXCP"

    .line 40
    .line 41
    invoke-static {v2}, Lnf2;->e(Ljava/lang/String;)Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    if-eqz v2, :cond_3

    .line 46
    .line 47
    const-string v2, "CXCP"

    .line 48
    .line 49
    new-instance v3, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    iget-object v0, p0, Lye;->h:Ljava/util/Set;

    .line 55
    .line 56
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    const-string v0, " -> "

    .line 60
    .line 61
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 62
    .line 63
    .line 64
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    goto :goto_0

    .line 75
    :catchall_0
    move-exception p0

    .line 76
    goto :goto_1

    .line 77
    :cond_3
    :goto_0
    iput-object p1, p0, Lye;->h:Ljava/util/Set;

    .line 78
    .line 79
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 80
    .line 81
    monitor-exit v1

    .line 82
    return-void

    .line 83
    :goto_1
    monitor-exit v1

    .line 84
    throw p0
.end method
