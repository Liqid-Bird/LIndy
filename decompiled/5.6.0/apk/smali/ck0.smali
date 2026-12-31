.class public final Lck0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lfk0;


# instance fields
.field public final V:Lu9;

.field public final W:Ljava/util/HashMap;

.field public final X:Ljava/util/HashMap;

.field public final Y:Loe;


# direct methods
.method public constructor <init>(Lu9;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lck0;->W:Ljava/util/HashMap;

    .line 10
    .line 11
    new-instance v0, Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lck0;->X:Ljava/util/HashMap;

    .line 17
    .line 18
    new-instance v1, Loe;

    .line 19
    .line 20
    invoke-direct {v1}, Loe;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lck0;->Y:Loe;

    .line 24
    .line 25
    iput-object p1, p0, Lck0;->V:Lu9;

    .line 26
    .line 27
    sget-object p0, Ljk0;->a:Lyx;

    .line 28
    .line 29
    new-instance p0, Lik0;

    .line 30
    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    .line 33
    .line 34
    const/4 p1, 0x0

    .line 35
    iput-boolean p1, p0, Lik0;->a:Z

    .line 36
    .line 37
    filled-new-array {p0}, [Lik0;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    aget-object p0, p0, p1

    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    const-wide v1, 0x100000104L

    .line 47
    .line 48
    .line 49
    .line 50
    .line 51
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-virtual {v0, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    return-void
.end method


# virtual methods
.method public final a(Lyj0;Lvi;)V
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p2, :cond_0

    .line 3
    .line 4
    move-object v1, v0

    .line 5
    goto :goto_0

    .line 6
    :cond_0
    new-instance v1, Lzj0;

    .line 7
    .line 8
    invoke-direct {v1, p2}, Lzj0;-><init>(Lvi;)V

    .line 9
    .line 10
    .line 11
    :goto_0
    :try_start_0
    iget-object p2, p1, Lyj0;->g:Ljava/lang/String;

    .line 12
    .line 13
    if-nez p2, :cond_1

    .line 14
    .line 15
    goto :goto_1

    .line 16
    :cond_1
    const-string v0, "UTF-8"

    .line 17
    .line 18
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    .line 19
    .line 20
    .line 21
    move-result-object v0
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    :goto_1
    if-nez v0, :cond_2

    .line 23
    .line 24
    const/4 p2, 0x0

    .line 25
    goto :goto_2

    .line 26
    :cond_2
    array-length p2, v0

    .line 27
    :goto_2
    add-int/lit8 v2, p2, 0x38

    .line 28
    .line 29
    invoke-static {v2}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    sget-object v3, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 34
    .line 35
    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 36
    .line 37
    .line 38
    int-to-long v3, p2

    .line 39
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 40
    .line 41
    .line 42
    iget-wide v3, p1, Lyj0;->a:J

    .line 43
    .line 44
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 45
    .line 46
    .line 47
    iget-object p2, p1, Lyj0;->b:Lxj0;

    .line 48
    .line 49
    invoke-virtual {p2}, Lxj0;->a()J

    .line 50
    .line 51
    .line 52
    move-result-wide v3

    .line 53
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 54
    .line 55
    .line 56
    iget-wide v3, p1, Lyj0;->c:J

    .line 57
    .line 58
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 59
    .line 60
    .line 61
    iget-wide v3, p1, Lyj0;->d:J

    .line 62
    .line 63
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 64
    .line 65
    .line 66
    iget-boolean p2, p1, Lyj0;->e:Z

    .line 67
    .line 68
    if-eqz p2, :cond_3

    .line 69
    .line 70
    const-wide/16 v3, 0x1

    .line 71
    .line 72
    goto :goto_3

    .line 73
    :cond_3
    const-wide/16 v3, 0x0

    .line 74
    .line 75
    :goto_3
    invoke-virtual {v2, v3, v4}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 76
    .line 77
    .line 78
    iget-object p1, p1, Lyj0;->f:Lwj0;

    .line 79
    .line 80
    invoke-virtual {p1}, Lwj0;->a()J

    .line 81
    .line 82
    .line 83
    move-result-wide p1

    .line 84
    invoke-virtual {v2, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 85
    .line 86
    .line 87
    if-eqz v0, :cond_4

    .line 88
    .line 89
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 90
    .line 91
    .line 92
    :cond_4
    iget-object p0, p0, Lck0;->V:Lu9;

    .line 93
    .line 94
    const-string p1, "flutter/keydata"

    .line 95
    .line 96
    invoke-interface {p0, p1, v2, v1}, Lu9;->f(Ljava/lang/String;Ljava/nio/ByteBuffer;Lt9;)V

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :catch_0
    new-instance p0, Ljava/lang/AssertionError;

    .line 101
    .line 102
    const-string p1, "UTF-8 not supported"

    .line 103
    .line 104
    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    throw p0
.end method

.method public final b(ZLjava/lang/Long;Ljava/lang/Long;J)V
    .locals 5

    .line 1
    new-instance v0, Lyj0;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-wide p4, v0, Lyj0;->a:J

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    sget-object p4, Lxj0;->kDown:Lxj0;

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    sget-object p4, Lxj0;->kUp:Lxj0;

    .line 14
    .line 15
    :goto_0
    iput-object p4, v0, Lyj0;->b:Lxj0;

    .line 16
    .line 17
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 18
    .line 19
    .line 20
    move-result-wide p4

    .line 21
    iput-wide p4, v0, Lyj0;->d:J

    .line 22
    .line 23
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 24
    .line 25
    .line 26
    move-result-wide p4

    .line 27
    iput-wide p4, v0, Lyj0;->c:J

    .line 28
    .line 29
    const/4 p4, 0x0

    .line 30
    iput-object p4, v0, Lyj0;->g:Ljava/lang/String;

    .line 31
    .line 32
    const/4 p5, 0x1

    .line 33
    iput-boolean p5, v0, Lyj0;->e:Z

    .line 34
    .line 35
    sget-object p5, Lwj0;->kKeyboard:Lwj0;

    .line 36
    .line 37
    iput-object p5, v0, Lyj0;->f:Lwj0;

    .line 38
    .line 39
    invoke-virtual {p3}, Ljava/lang/Long;->longValue()J

    .line 40
    .line 41
    .line 42
    move-result-wide v1

    .line 43
    const-wide/16 v3, 0x0

    .line 44
    .line 45
    cmp-long p5, v1, v3

    .line 46
    .line 47
    if-eqz p5, :cond_2

    .line 48
    .line 49
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 50
    .line 51
    .line 52
    move-result-wide v1

    .line 53
    cmp-long p5, v1, v3

    .line 54
    .line 55
    if-eqz p5, :cond_2

    .line 56
    .line 57
    if-eqz p1, :cond_1

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_1
    move-object p2, p4

    .line 61
    :goto_1
    invoke-virtual {p0, p3, p2}, Lck0;->d(Ljava/lang/Long;Ljava/lang/Long;)V

    .line 62
    .line 63
    .line 64
    :cond_2
    invoke-virtual {p0, v0, p4}, Lck0;->a(Lyj0;Lvi;)V

    .line 65
    .line 66
    .line 67
    return-void
.end method

.method public final c(Landroid/view/KeyEvent;Lvi;)V
    .locals 27

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v7, p2

    .line 4
    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 8
    .line 9
    .line 10
    move-result-object v8

    .line 11
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getScanCode()I

    .line 12
    .line 13
    .line 14
    move-result v3

    .line 15
    if-nez v3, :cond_0

    .line 16
    .line 17
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-nez v3, :cond_0

    .line 22
    .line 23
    move-object/from16 v26, v8

    .line 24
    .line 25
    goto/16 :goto_20

    .line 26
    .line 27
    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getScanCode()I

    .line 28
    .line 29
    .line 30
    move-result v3

    .line 31
    int-to-long v3, v3

    .line 32
    cmp-long v1, v3, v1

    .line 33
    .line 34
    const-wide v5, 0xffffffffL

    .line 35
    .line 36
    .line 37
    .line 38
    .line 39
    const-wide v10, 0x1100000000L

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    if-nez v1, :cond_1

    .line 45
    .line 46
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 47
    .line 48
    .line 49
    move-result v1

    .line 50
    int-to-long v1, v1

    .line 51
    and-long/2addr v1, v5

    .line 52
    or-long/2addr v1, v10

    .line 53
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    :goto_0
    move-object v12, v1

    .line 58
    goto :goto_1

    .line 59
    :cond_1
    sget-object v1, Ljk0;->a:Lyx;

    .line 60
    .line 61
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 62
    .line 63
    .line 64
    move-result-object v2

    .line 65
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    check-cast v1, Ljava/lang/Long;

    .line 70
    .line 71
    if-eqz v1, :cond_2

    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_2
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getScanCode()I

    .line 75
    .line 76
    .line 77
    move-result v1

    .line 78
    int-to-long v1, v1

    .line 79
    and-long/2addr v1, v5

    .line 80
    or-long/2addr v1, v10

    .line 81
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    goto :goto_0

    .line 86
    :goto_1
    sget-object v1, Ljk0;->b:Lyx;

    .line 87
    .line 88
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    int-to-long v2, v2

    .line 93
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object v1

    .line 101
    check-cast v1, Ljava/lang/Long;

    .line 102
    .line 103
    if-eqz v1, :cond_3

    .line 104
    .line 105
    :goto_2
    move-object v10, v1

    .line 106
    goto :goto_3

    .line 107
    :cond_3
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 108
    .line 109
    .line 110
    move-result v1

    .line 111
    int-to-long v1, v1

    .line 112
    and-long/2addr v1, v5

    .line 113
    or-long/2addr v1, v10

    .line 114
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 115
    .line 116
    .line 117
    move-result-object v1

    .line 118
    goto :goto_2

    .line 119
    :goto_3
    new-instance v11, Ljava/util/ArrayList;

    .line 120
    .line 121
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 122
    .line 123
    .line 124
    sget-object v13, Ljk0;->c:[Lff;

    .line 125
    .line 126
    array-length v14, v13

    .line 127
    const/4 v1, 0x0

    .line 128
    :goto_4
    iget-object v2, v0, Lck0;->W:Ljava/util/HashMap;

    .line 129
    .line 130
    if-ge v1, v14, :cond_1c

    .line 131
    .line 132
    aget-object v3, v13, v1

    .line 133
    .line 134
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getMetaState()I

    .line 135
    .line 136
    .line 137
    move-result v4

    .line 138
    iget v5, v3, Lff;->V:I

    .line 139
    .line 140
    and-int/2addr v4, v5

    .line 141
    if-eqz v4, :cond_4

    .line 142
    .line 143
    const/16 v16, 0x1

    .line 144
    .line 145
    goto :goto_5

    .line 146
    :cond_4
    const/16 v16, 0x0

    .line 147
    .line 148
    :goto_5
    invoke-virtual {v10}, Ljava/lang/Long;->longValue()J

    .line 149
    .line 150
    .line 151
    move-result-wide v17

    .line 152
    invoke-virtual {v12}, Ljava/lang/Long;->longValue()J

    .line 153
    .line 154
    .line 155
    move-result-wide v4

    .line 156
    iget-object v3, v3, Lff;->W:Ljava/lang/Object;

    .line 157
    .line 158
    move-object/from16 v19, v3

    .line 159
    .line 160
    check-cast v19, [Lhk0;

    .line 161
    .line 162
    const/4 v3, 0x2

    .line 163
    new-array v6, v3, [Z

    .line 164
    .line 165
    const/16 v20, 0x0

    .line 166
    .line 167
    new-array v15, v3, [Ljava/lang/Boolean;

    .line 168
    .line 169
    move-object/from16 v21, v6

    .line 170
    .line 171
    move/from16 v6, v20

    .line 172
    .line 173
    move/from16 v22, v6

    .line 174
    .line 175
    :goto_6
    if-ge v6, v3, :cond_11

    .line 176
    .line 177
    aget-object v3, v19, v6

    .line 178
    .line 179
    move-object/from16 v25, v10

    .line 180
    .line 181
    iget-wide v9, v3, Lhk0;->a:J

    .line 182
    .line 183
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 184
    .line 185
    .line 186
    move-result-object v9

    .line 187
    invoke-virtual {v2, v9}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 188
    .line 189
    .line 190
    move-result v9

    .line 191
    aput-boolean v9, v21, v6

    .line 192
    .line 193
    move v10, v1

    .line 194
    iget-wide v0, v3, Lhk0;->b:J

    .line 195
    .line 196
    cmp-long v0, v0, v17

    .line 197
    .line 198
    if-nez v0, :cond_e

    .line 199
    .line 200
    sget-object v0, Lbk0;->a:[I

    .line 201
    .line 202
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 203
    .line 204
    .line 205
    move-result v1

    .line 206
    if-lez v1, :cond_5

    .line 207
    .line 208
    const/4 v1, 0x1

    .line 209
    goto :goto_7

    .line 210
    :cond_5
    move/from16 v1, v20

    .line 211
    .line 212
    :goto_7
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getAction()I

    .line 213
    .line 214
    .line 215
    move-result v9

    .line 216
    if-eqz v9, :cond_7

    .line 217
    .line 218
    move-object/from16 v26, v0

    .line 219
    .line 220
    const/4 v0, 0x1

    .line 221
    if-ne v9, v0, :cond_6

    .line 222
    .line 223
    sget-object v0, Lxj0;->kUp:Lxj0;

    .line 224
    .line 225
    goto :goto_8

    .line 226
    :cond_6
    new-instance v0, Ljava/lang/AssertionError;

    .line 227
    .line 228
    const-string v1, "Unexpected event type"

    .line 229
    .line 230
    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    throw v0

    .line 234
    :cond_7
    move-object/from16 v26, v0

    .line 235
    .line 236
    if-eqz v1, :cond_8

    .line 237
    .line 238
    sget-object v0, Lxj0;->kRepeat:Lxj0;

    .line 239
    .line 240
    goto :goto_8

    .line 241
    :cond_8
    sget-object v0, Lxj0;->kDown:Lxj0;

    .line 242
    .line 243
    :goto_8
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 244
    .line 245
    .line 246
    move-result v0

    .line 247
    aget v0, v26, v0

    .line 248
    .line 249
    const/4 v1, 0x1

    .line 250
    if-eq v0, v1, :cond_d

    .line 251
    .line 252
    const/4 v1, 0x2

    .line 253
    if-eq v0, v1, :cond_c

    .line 254
    .line 255
    const/4 v9, 0x3

    .line 256
    if-eq v0, v9, :cond_9

    .line 257
    .line 258
    move-object v9, v2

    .line 259
    move-wide v3, v4

    .line 260
    move/from16 v23, v6

    .line 261
    .line 262
    move-object/from16 v26, v8

    .line 263
    .line 264
    move v8, v1

    .line 265
    goto/16 :goto_b

    .line 266
    .line 267
    :cond_9
    if-nez v16, :cond_a

    .line 268
    .line 269
    new-instance v0, Lak0;

    .line 270
    .line 271
    move v9, v6

    .line 272
    const/4 v6, 0x1

    .line 273
    move-object/from16 v26, v8

    .line 274
    .line 275
    move/from16 v23, v9

    .line 276
    .line 277
    move v8, v1

    .line 278
    move-object v9, v2

    .line 279
    move-object v2, v3

    .line 280
    move-wide v3, v4

    .line 281
    move-object/from16 v1, p0

    .line 282
    .line 283
    move-object/from16 v5, p1

    .line 284
    .line 285
    invoke-direct/range {v0 .. v6}, Lak0;-><init>(Lck0;Lhk0;JLandroid/view/KeyEvent;I)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    goto :goto_9

    .line 292
    :cond_a
    move-object v9, v2

    .line 293
    move-wide v3, v4

    .line 294
    move/from16 v23, v6

    .line 295
    .line 296
    move-object/from16 v26, v8

    .line 297
    .line 298
    move v8, v1

    .line 299
    :goto_9
    aget-boolean v0, v21, v23

    .line 300
    .line 301
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 302
    .line 303
    .line 304
    move-result-object v0

    .line 305
    aput-object v0, v15, v23

    .line 306
    .line 307
    :cond_b
    :goto_a
    const/16 v22, 0x1

    .line 308
    .line 309
    goto :goto_b

    .line 310
    :cond_c
    move-object v9, v2

    .line 311
    move-wide v3, v4

    .line 312
    move/from16 v23, v6

    .line 313
    .line 314
    move-object/from16 v26, v8

    .line 315
    .line 316
    move v8, v1

    .line 317
    aget-boolean v0, v21, v23

    .line 318
    .line 319
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 320
    .line 321
    .line 322
    move-result-object v0

    .line 323
    aput-object v0, v15, v23

    .line 324
    .line 325
    goto :goto_b

    .line 326
    :cond_d
    move-object v9, v2

    .line 327
    move-object v2, v3

    .line 328
    move-wide v3, v4

    .line 329
    move/from16 v23, v6

    .line 330
    .line 331
    move-object/from16 v26, v8

    .line 332
    .line 333
    const/4 v8, 0x2

    .line 334
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 335
    .line 336
    aput-object v0, v15, v23

    .line 337
    .line 338
    if-nez v16, :cond_b

    .line 339
    .line 340
    new-instance v0, Lak0;

    .line 341
    .line 342
    const/4 v6, 0x0

    .line 343
    move-object/from16 v1, p0

    .line 344
    .line 345
    move-object/from16 v5, p1

    .line 346
    .line 347
    invoke-direct/range {v0 .. v6}, Lak0;-><init>(Lck0;Lhk0;JLandroid/view/KeyEvent;I)V

    .line 348
    .line 349
    .line 350
    invoke-virtual {v11, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 351
    .line 352
    .line 353
    goto :goto_a

    .line 354
    :goto_b
    move-object v6, v9

    .line 355
    goto :goto_e

    .line 356
    :cond_e
    move-wide v3, v4

    .line 357
    move/from16 v23, v6

    .line 358
    .line 359
    move-object/from16 v26, v8

    .line 360
    .line 361
    const/4 v8, 0x2

    .line 362
    move-object v6, v2

    .line 363
    if-nez v22, :cond_10

    .line 364
    .line 365
    if-eqz v9, :cond_f

    .line 366
    .line 367
    goto :goto_c

    .line 368
    :cond_f
    move/from16 v0, v20

    .line 369
    .line 370
    goto :goto_d

    .line 371
    :cond_10
    :goto_c
    const/4 v0, 0x1

    .line 372
    :goto_d
    move/from16 v22, v0

    .line 373
    .line 374
    :goto_e
    add-int/lit8 v0, v23, 0x1

    .line 375
    .line 376
    move-wide v4, v3

    .line 377
    move-object v2, v6

    .line 378
    move v3, v8

    .line 379
    move v1, v10

    .line 380
    move-object/from16 v10, v25

    .line 381
    .line 382
    move-object/from16 v8, v26

    .line 383
    .line 384
    move v6, v0

    .line 385
    move-object/from16 v0, p0

    .line 386
    .line 387
    goto/16 :goto_6

    .line 388
    .line 389
    :cond_11
    move-object/from16 v26, v8

    .line 390
    .line 391
    move-object/from16 v25, v10

    .line 392
    .line 393
    move v10, v1

    .line 394
    move v8, v3

    .line 395
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getDeviceId()I

    .line 396
    .line 397
    .line 398
    move-result v0

    .line 399
    const/4 v1, -0x1

    .line 400
    if-ne v0, v1, :cond_12

    .line 401
    .line 402
    const/4 v0, 0x1

    .line 403
    goto :goto_f

    .line 404
    :cond_12
    move/from16 v0, v20

    .line 405
    .line 406
    :goto_f
    if-eqz v16, :cond_17

    .line 407
    .line 408
    move/from16 v1, v20

    .line 409
    .line 410
    :goto_10
    if-ge v1, v8, :cond_16

    .line 411
    .line 412
    aget-object v2, v15, v1

    .line 413
    .line 414
    if-eqz v2, :cond_13

    .line 415
    .line 416
    goto :goto_12

    .line 417
    :cond_13
    if-nez v22, :cond_15

    .line 418
    .line 419
    if-eqz v0, :cond_14

    .line 420
    .line 421
    goto :goto_11

    .line 422
    :cond_14
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 423
    .line 424
    aput-object v2, v15, v1

    .line 425
    .line 426
    const/16 v22, 0x1

    .line 427
    .line 428
    goto :goto_12

    .line 429
    :cond_15
    :goto_11
    aget-boolean v2, v21, v1

    .line 430
    .line 431
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 432
    .line 433
    .line 434
    move-result-object v2

    .line 435
    aput-object v2, v15, v1

    .line 436
    .line 437
    :goto_12
    add-int/lit8 v1, v1, 0x1

    .line 438
    .line 439
    goto :goto_10

    .line 440
    :cond_16
    if-nez v22, :cond_19

    .line 441
    .line 442
    if-nez v0, :cond_19

    .line 443
    .line 444
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 445
    .line 446
    aput-object v0, v15, v20

    .line 447
    .line 448
    goto :goto_15

    .line 449
    :cond_17
    move/from16 v0, v20

    .line 450
    .line 451
    :goto_13
    if-ge v0, v8, :cond_19

    .line 452
    .line 453
    aget-object v1, v15, v0

    .line 454
    .line 455
    if-eqz v1, :cond_18

    .line 456
    .line 457
    goto :goto_14

    .line 458
    :cond_18
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 459
    .line 460
    aput-object v1, v15, v0

    .line 461
    .line 462
    :goto_14
    add-int/lit8 v0, v0, 0x1

    .line 463
    .line 464
    goto :goto_13

    .line 465
    :cond_19
    :goto_15
    move/from16 v6, v20

    .line 466
    .line 467
    :goto_16
    if-ge v6, v8, :cond_1b

    .line 468
    .line 469
    aget-boolean v0, v21, v6

    .line 470
    .line 471
    aget-object v1, v15, v6

    .line 472
    .line 473
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 474
    .line 475
    .line 476
    move-result v1

    .line 477
    if-eq v0, v1, :cond_1a

    .line 478
    .line 479
    aget-object v0, v19, v6

    .line 480
    .line 481
    aget-object v1, v15, v6

    .line 482
    .line 483
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 484
    .line 485
    .line 486
    move-result v1

    .line 487
    iget-wide v2, v0, Lhk0;->b:J

    .line 488
    .line 489
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 490
    .line 491
    .line 492
    move-result-object v2

    .line 493
    iget-wide v3, v0, Lhk0;->a:J

    .line 494
    .line 495
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 496
    .line 497
    .line 498
    move-result-object v3

    .line 499
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getEventTime()J

    .line 500
    .line 501
    .line 502
    move-result-wide v4

    .line 503
    move-object/from16 v0, p0

    .line 504
    .line 505
    invoke-virtual/range {v0 .. v5}, Lck0;->b(ZLjava/lang/Long;Ljava/lang/Long;J)V

    .line 506
    .line 507
    .line 508
    goto :goto_17

    .line 509
    :cond_1a
    move-object/from16 v0, p0

    .line 510
    .line 511
    :goto_17
    add-int/lit8 v6, v6, 0x1

    .line 512
    .line 513
    goto :goto_16

    .line 514
    :cond_1b
    move-object/from16 v0, p0

    .line 515
    .line 516
    add-int/lit8 v1, v10, 0x1

    .line 517
    .line 518
    move-object/from16 v10, v25

    .line 519
    .line 520
    move-object/from16 v8, v26

    .line 521
    .line 522
    goto/16 :goto_4

    .line 523
    .line 524
    :cond_1c
    move-object v6, v2

    .line 525
    move-object/from16 v26, v8

    .line 526
    .line 527
    move-object/from16 v25, v10

    .line 528
    .line 529
    const/16 v20, 0x0

    .line 530
    .line 531
    iget-object v8, v0, Lck0;->X:Ljava/util/HashMap;

    .line 532
    .line 533
    invoke-virtual {v8}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 534
    .line 535
    .line 536
    move-result-object v1

    .line 537
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 538
    .line 539
    .line 540
    move-result-object v9

    .line 541
    :goto_18
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    .line 542
    .line 543
    .line 544
    move-result v1

    .line 545
    if-eqz v1, :cond_22

    .line 546
    .line 547
    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 548
    .line 549
    .line 550
    move-result-object v1

    .line 551
    move-object v10, v1

    .line 552
    check-cast v10, Lik0;

    .line 553
    .line 554
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getMetaState()I

    .line 555
    .line 556
    .line 557
    move-result v1

    .line 558
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 559
    .line 560
    .line 561
    const/high16 v2, 0x100000

    .line 562
    .line 563
    and-int/2addr v1, v2

    .line 564
    if-eqz v1, :cond_1d

    .line 565
    .line 566
    const/4 v1, 0x1

    .line 567
    goto :goto_19

    .line 568
    :cond_1d
    move/from16 v1, v20

    .line 569
    .line 570
    :goto_19
    invoke-virtual/range {v25 .. v25}, Ljava/lang/Long;->longValue()J

    .line 571
    .line 572
    .line 573
    move-result-wide v2

    .line 574
    const-wide/32 v4, 0x70039

    .line 575
    .line 576
    .line 577
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 578
    .line 579
    .line 580
    move-result-object v4

    .line 581
    const-wide v13, 0x100000104L

    .line 582
    .line 583
    .line 584
    .line 585
    .line 586
    move-wide v15, v2

    .line 587
    invoke-static {v13, v14}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 588
    .line 589
    .line 590
    move-result-object v2

    .line 591
    cmp-long v3, v13, v15

    .line 592
    .line 593
    if-nez v3, :cond_1e

    .line 594
    .line 595
    goto :goto_1c

    .line 596
    :cond_1e
    iget-boolean v3, v10, Lik0;->a:Z

    .line 597
    .line 598
    if-eq v3, v1, :cond_21

    .line 599
    .line 600
    invoke-virtual {v6, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 601
    .line 602
    .line 603
    move-result v13

    .line 604
    xor-int/lit8 v1, v13, 0x1

    .line 605
    .line 606
    if-nez v13, :cond_1f

    .line 607
    .line 608
    iget-boolean v3, v10, Lik0;->a:Z

    .line 609
    .line 610
    const/16 v24, 0x1

    .line 611
    .line 612
    xor-int/lit8 v3, v3, 0x1

    .line 613
    .line 614
    iput-boolean v3, v10, Lik0;->a:Z

    .line 615
    .line 616
    :goto_1a
    move-object v3, v4

    .line 617
    goto :goto_1b

    .line 618
    :cond_1f
    const/16 v24, 0x1

    .line 619
    .line 620
    goto :goto_1a

    .line 621
    :goto_1b
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getEventTime()J

    .line 622
    .line 623
    .line 624
    move-result-wide v4

    .line 625
    invoke-virtual/range {v0 .. v5}, Lck0;->b(ZLjava/lang/Long;Ljava/lang/Long;J)V

    .line 626
    .line 627
    .line 628
    if-eqz v13, :cond_20

    .line 629
    .line 630
    iget-boolean v0, v10, Lik0;->a:Z

    .line 631
    .line 632
    xor-int/lit8 v0, v0, 0x1

    .line 633
    .line 634
    iput-boolean v0, v10, Lik0;->a:Z

    .line 635
    .line 636
    :cond_20
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getEventTime()J

    .line 637
    .line 638
    .line 639
    move-result-wide v4

    .line 640
    move-object/from16 v0, p0

    .line 641
    .line 642
    move v1, v13

    .line 643
    invoke-virtual/range {v0 .. v5}, Lck0;->b(ZLjava/lang/Long;Ljava/lang/Long;J)V

    .line 644
    .line 645
    .line 646
    :cond_21
    :goto_1c
    move-object/from16 v0, p0

    .line 647
    .line 648
    goto :goto_18

    .line 649
    :cond_22
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getAction()I

    .line 650
    .line 651
    .line 652
    move-result v0

    .line 653
    if-eqz v0, :cond_24

    .line 654
    .line 655
    const/4 v1, 0x1

    .line 656
    if-eq v0, v1, :cond_23

    .line 657
    .line 658
    move-object/from16 v0, p0

    .line 659
    .line 660
    goto :goto_20

    .line 661
    :cond_23
    move/from16 v9, v20

    .line 662
    .line 663
    goto :goto_1d

    .line 664
    :cond_24
    const/4 v9, 0x1

    .line 665
    :goto_1d
    invoke-virtual {v6, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 666
    .line 667
    .line 668
    move-result-object v0

    .line 669
    move-object v2, v0

    .line 670
    check-cast v2, Ljava/lang/Long;

    .line 671
    .line 672
    const/4 v6, 0x0

    .line 673
    if-eqz v9, :cond_27

    .line 674
    .line 675
    if-nez v2, :cond_25

    .line 676
    .line 677
    sget-object v0, Lxj0;->kDown:Lxj0;

    .line 678
    .line 679
    :goto_1e
    move-object v1, v0

    .line 680
    move-object v3, v12

    .line 681
    move-object/from16 v0, p0

    .line 682
    .line 683
    goto :goto_1f

    .line 684
    :cond_25
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 685
    .line 686
    .line 687
    move-result v0

    .line 688
    if-lez v0, :cond_26

    .line 689
    .line 690
    sget-object v0, Lxj0;->kRepeat:Lxj0;

    .line 691
    .line 692
    goto :goto_1e

    .line 693
    :cond_26
    const/4 v1, 0x0

    .line 694
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getEventTime()J

    .line 695
    .line 696
    .line 697
    move-result-wide v4

    .line 698
    move-object/from16 v0, p0

    .line 699
    .line 700
    move-object v3, v12

    .line 701
    invoke-virtual/range {v0 .. v5}, Lck0;->b(ZLjava/lang/Long;Ljava/lang/Long;J)V

    .line 702
    .line 703
    .line 704
    sget-object v1, Lxj0;->kDown:Lxj0;

    .line 705
    .line 706
    :goto_1f
    iget-object v2, v0, Lck0;->Y:Loe;

    .line 707
    .line 708
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getUnicodeChar()I

    .line 709
    .line 710
    .line 711
    move-result v4

    .line 712
    invoke-virtual {v2, v4}, Loe;->b(I)Ljava/lang/Character;

    .line 713
    .line 714
    .line 715
    move-result-object v2

    .line 716
    invoke-virtual {v2}, Ljava/lang/Character;->charValue()C

    .line 717
    .line 718
    .line 719
    move-result v2

    .line 720
    if-eqz v2, :cond_29

    .line 721
    .line 722
    new-instance v4, Ljava/lang/StringBuilder;

    .line 723
    .line 724
    const-string v5, ""

    .line 725
    .line 726
    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 727
    .line 728
    .line 729
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 730
    .line 731
    .line 732
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 733
    .line 734
    .line 735
    move-result-object v2

    .line 736
    goto :goto_21

    .line 737
    :cond_27
    move-object/from16 v0, p0

    .line 738
    .line 739
    move-object v3, v12

    .line 740
    if-nez v2, :cond_28

    .line 741
    .line 742
    :goto_20
    const/4 v1, 0x1

    .line 743
    const-wide/16 v4, 0x0

    .line 744
    .line 745
    move-object/from16 v3, v26

    .line 746
    .line 747
    move-object/from16 v2, v26

    .line 748
    .line 749
    invoke-virtual/range {v0 .. v5}, Lck0;->b(ZLjava/lang/Long;Ljava/lang/Long;J)V

    .line 750
    .line 751
    .line 752
    const/4 v1, 0x1

    .line 753
    invoke-virtual {v7, v1}, Lvi;->c(Z)V

    .line 754
    .line 755
    .line 756
    return-void

    .line 757
    :cond_28
    sget-object v1, Lxj0;->kUp:Lxj0;

    .line 758
    .line 759
    :cond_29
    move-object v2, v6

    .line 760
    :goto_21
    sget-object v4, Lxj0;->kRepeat:Lxj0;

    .line 761
    .line 762
    if-eq v1, v4, :cond_2b

    .line 763
    .line 764
    if-eqz v9, :cond_2a

    .line 765
    .line 766
    move-object/from16 v6, v25

    .line 767
    .line 768
    :cond_2a
    invoke-virtual {v0, v3, v6}, Lck0;->d(Ljava/lang/Long;Ljava/lang/Long;)V

    .line 769
    .line 770
    .line 771
    :cond_2b
    sget-object v4, Lxj0;->kDown:Lxj0;

    .line 772
    .line 773
    if-ne v1, v4, :cond_2c

    .line 774
    .line 775
    move-object/from16 v4, v25

    .line 776
    .line 777
    invoke-virtual {v8, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 778
    .line 779
    .line 780
    move-result-object v5

    .line 781
    check-cast v5, Lik0;

    .line 782
    .line 783
    if-eqz v5, :cond_2d

    .line 784
    .line 785
    iget-boolean v6, v5, Lik0;->a:Z

    .line 786
    .line 787
    const/16 v24, 0x1

    .line 788
    .line 789
    xor-int/lit8 v6, v6, 0x1

    .line 790
    .line 791
    iput-boolean v6, v5, Lik0;->a:Z

    .line 792
    .line 793
    goto :goto_22

    .line 794
    :cond_2c
    move-object/from16 v4, v25

    .line 795
    .line 796
    :cond_2d
    :goto_22
    new-instance v5, Lyj0;

    .line 797
    .line 798
    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    .line 799
    .line 800
    .line 801
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getSource()I

    .line 802
    .line 803
    .line 804
    move-result v6

    .line 805
    const/16 v8, 0x201

    .line 806
    .line 807
    if-eq v6, v8, :cond_31

    .line 808
    .line 809
    const/16 v8, 0x401

    .line 810
    .line 811
    if-eq v6, v8, :cond_30

    .line 812
    .line 813
    const v8, 0x1000010

    .line 814
    .line 815
    .line 816
    if-eq v6, v8, :cond_2f

    .line 817
    .line 818
    const v8, 0x2000001

    .line 819
    .line 820
    .line 821
    if-eq v6, v8, :cond_2e

    .line 822
    .line 823
    sget-object v6, Lwj0;->kKeyboard:Lwj0;

    .line 824
    .line 825
    iput-object v6, v5, Lyj0;->f:Lwj0;

    .line 826
    .line 827
    goto :goto_23

    .line 828
    :cond_2e
    sget-object v6, Lwj0;->kHdmi:Lwj0;

    .line 829
    .line 830
    iput-object v6, v5, Lyj0;->f:Lwj0;

    .line 831
    .line 832
    goto :goto_23

    .line 833
    :cond_2f
    sget-object v6, Lwj0;->kJoystick:Lwj0;

    .line 834
    .line 835
    iput-object v6, v5, Lyj0;->f:Lwj0;

    .line 836
    .line 837
    goto :goto_23

    .line 838
    :cond_30
    sget-object v6, Lwj0;->kGamepad:Lwj0;

    .line 839
    .line 840
    iput-object v6, v5, Lyj0;->f:Lwj0;

    .line 841
    .line 842
    goto :goto_23

    .line 843
    :cond_31
    sget-object v6, Lwj0;->kDirectionalPad:Lwj0;

    .line 844
    .line 845
    iput-object v6, v5, Lyj0;->f:Lwj0;

    .line 846
    .line 847
    :goto_23
    invoke-virtual/range {p1 .. p1}, Landroid/view/KeyEvent;->getEventTime()J

    .line 848
    .line 849
    .line 850
    move-result-wide v8

    .line 851
    iput-wide v8, v5, Lyj0;->a:J

    .line 852
    .line 853
    iput-object v1, v5, Lyj0;->b:Lxj0;

    .line 854
    .line 855
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    .line 856
    .line 857
    .line 858
    move-result-wide v8

    .line 859
    iput-wide v8, v5, Lyj0;->d:J

    .line 860
    .line 861
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 862
    .line 863
    .line 864
    move-result-wide v3

    .line 865
    iput-wide v3, v5, Lyj0;->c:J

    .line 866
    .line 867
    iput-object v2, v5, Lyj0;->g:Ljava/lang/String;

    .line 868
    .line 869
    move/from16 v1, v20

    .line 870
    .line 871
    iput-boolean v1, v5, Lyj0;->e:Z

    .line 872
    .line 873
    invoke-virtual {v0, v5, v7}, Lck0;->a(Lyj0;Lvi;)V

    .line 874
    .line 875
    .line 876
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 877
    .line 878
    .line 879
    move-result v0

    .line 880
    move v15, v1

    .line 881
    :goto_24
    if-ge v15, v0, :cond_32

    .line 882
    .line 883
    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 884
    .line 885
    .line 886
    move-result-object v1

    .line 887
    add-int/lit8 v15, v15, 0x1

    .line 888
    .line 889
    check-cast v1, Ljava/lang/Runnable;

    .line 890
    .line 891
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 892
    .line 893
    .line 894
    goto :goto_24

    .line 895
    :cond_32
    return-void
.end method

.method public final d(Ljava/lang/Long;Ljava/lang/Long;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lck0;->W:Ljava/util/HashMap;

    .line 2
    .line 3
    if-eqz p2, :cond_1

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Ljava/lang/Long;

    .line 10
    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    new-instance p0, Ljava/lang/AssertionError;

    .line 15
    .line 16
    const-string p1, "The key was not empty"

    .line 17
    .line 18
    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    throw p0

    .line 22
    :cond_1
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, Ljava/lang/Long;

    .line 27
    .line 28
    if-eqz p0, :cond_2

    .line 29
    .line 30
    :goto_0
    return-void

    .line 31
    :cond_2
    new-instance p0, Ljava/lang/AssertionError;

    .line 32
    .line 33
    const-string p1, "The key was empty"

    .line 34
    .line 35
    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    throw p0
.end method
