.class public final Lq92;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final V:Ljava/io/ByteArrayInputStream;

.field public W:Ln92;

.field public final X:[B

.field public final Y:Luh1;


# direct methods
.method public constructor <init>(Ljava/io/ByteArrayInputStream;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x8

    .line 5
    .line 6
    new-array v0, v0, [B

    .line 7
    .line 8
    iput-object v0, p0, Lq92;->X:[B

    .line 9
    .line 10
    new-instance v0, Luh1;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 13
    .line 14
    .line 15
    new-instance v1, Ljava/util/ArrayDeque;

    .line 16
    .line 17
    const/16 v2, 0x10

    .line 18
    .line 19
    invoke-direct {v1, v2}, Ljava/util/ArrayDeque;-><init>(I)V

    .line 20
    .line 21
    .line 22
    iput-object v1, v0, Luh1;->V:Ljava/lang/Object;

    .line 23
    .line 24
    iput-object v0, p0, Lq92;->Y:Luh1;

    .line 25
    .line 26
    iput-object p1, p0, Lq92;->V:Ljava/io/ByteArrayInputStream;

    .line 27
    .line 28
    return-void
.end method


# virtual methods
.method public final a()J
    .locals 4

    .line 1
    const/16 v0, -0x80

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lq92;->j(B)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lq92;->i()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lq92;->h()J

    .line 10
    .line 11
    .line 12
    move-result-wide v0

    .line 13
    const-wide/16 v2, 0x0

    .line 14
    .line 15
    cmp-long v2, v0, v2

    .line 16
    .line 17
    if-ltz v2, :cond_1

    .line 18
    .line 19
    if-lez v2, :cond_0

    .line 20
    .line 21
    iget-object p0, p0, Lq92;->Y:Luh1;

    .line 22
    .line 23
    iget-object p0, p0, Luh1;->V:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast p0, Ljava/util/ArrayDeque;

    .line 26
    .line 27
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-virtual {p0, v2}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    :cond_0
    return-wide v0

    .line 35
    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 36
    .line 37
    const-string v0, "the maximum supported array length is 9223372036854775807"

    .line 38
    .line 39
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    throw p0
.end method

.method public final b()J
    .locals 5

    .line 1
    invoke-virtual {p0}, Lq92;->e()Ln92;

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lq92;->W:Ln92;

    .line 5
    .line 6
    iget-byte v0, v0, Ln92;->a:B

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/16 v1, 0x20

    .line 13
    .line 14
    if-ne v0, v1, :cond_3

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    :goto_0
    invoke-virtual {p0}, Lq92;->h()J

    .line 18
    .line 19
    .line 20
    move-result-wide v1

    .line 21
    const-wide/16 v3, 0x0

    .line 22
    .line 23
    cmp-long p0, v1, v3

    .line 24
    .line 25
    if-ltz p0, :cond_2

    .line 26
    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    return-wide v1

    .line 30
    :cond_1
    not-long v0, v1

    .line 31
    return-wide v0

    .line 32
    :cond_2
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 33
    .line 34
    const-string v0, "the maximum supported unsigned/negative integer is 9223372036854775807"

    .line 35
    .line 36
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    throw p0

    .line 40
    :cond_3
    shr-int/lit8 p0, v0, 0x5

    .line 41
    .line 42
    and-int/lit8 p0, p0, 0x7

    .line 43
    .line 44
    const-string v0, "expected major type 0 or 1 but found "

    .line 45
    .line 46
    invoke-static {p0, v0}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p0

    .line 50
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    const-wide/16 v0, 0x0

    .line 54
    .line 55
    return-wide v0
.end method

.method public final close()V
    .locals 1

    .line 1
    iget-object v0, p0, Lq92;->V:Ljava/io/ByteArrayInputStream;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lq92;->Y:Luh1;

    .line 7
    .line 8
    invoke-virtual {p0}, Luh1;->b()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public final d()J
    .locals 5

    .line 1
    const/16 v0, -0x60

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lq92;->j(B)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lq92;->i()V

    .line 7
    .line 8
    .line 9
    invoke-virtual {p0}, Lq92;->h()J

    .line 10
    .line 11
    .line 12
    move-result-wide v0

    .line 13
    const-wide/16 v2, 0x0

    .line 14
    .line 15
    cmp-long v2, v0, v2

    .line 16
    .line 17
    if-ltz v2, :cond_1

    .line 18
    .line 19
    const-wide v3, 0x3fffffffffffffffL    # 1.9999999999999998

    .line 20
    .line 21
    .line 22
    .line 23
    .line 24
    cmp-long v3, v0, v3

    .line 25
    .line 26
    if-gtz v3, :cond_1

    .line 27
    .line 28
    if-lez v2, :cond_0

    .line 29
    .line 30
    add-long v2, v0, v0

    .line 31
    .line 32
    iget-object p0, p0, Lq92;->Y:Luh1;

    .line 33
    .line 34
    iget-object p0, p0, Luh1;->V:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p0, Ljava/util/ArrayDeque;

    .line 37
    .line 38
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-virtual {p0, v2}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    :cond_0
    return-wide v0

    .line 46
    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 47
    .line 48
    const-string v0, "the maximum supported map length is 4611686018427387903L"

    .line 49
    .line 50
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    throw p0
.end method

.method public final e()Ln92;
    .locals 12

    .line 1
    iget-object v0, p0, Lq92;->Y:Luh1;

    .line 2
    .line 3
    iget-object v1, v0, Luh1;->V:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Ljava/util/ArrayDeque;

    .line 6
    .line 7
    iget-object v2, p0, Lq92;->W:Ln92;

    .line 8
    .line 9
    if-nez v2, :cond_c

    .line 10
    .line 11
    iget-object v2, p0, Lq92;->V:Ljava/io/ByteArrayInputStream;

    .line 12
    .line 13
    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    const/4 v3, -0x1

    .line 18
    const/4 v4, 0x0

    .line 19
    if-ne v2, v3, :cond_0

    .line 20
    .line 21
    invoke-virtual {v0}, Luh1;->b()V

    .line 22
    .line 23
    .line 24
    return-object v4

    .line 25
    :cond_0
    new-instance v3, Ln92;

    .line 26
    .line 27
    invoke-direct {v3, v2}, Ln92;-><init>(I)V

    .line 28
    .line 29
    .line 30
    iput-object v3, p0, Lq92;->W:Ln92;

    .line 31
    .line 32
    const/16 v2, -0x80

    .line 33
    .line 34
    const-wide/16 v5, -0x5

    .line 35
    .line 36
    const-wide/16 v7, -0x2

    .line 37
    .line 38
    const-wide/16 v9, -0x1

    .line 39
    .line 40
    iget-byte v11, v3, Ln92;->a:B

    .line 41
    .line 42
    if-eq v11, v2, :cond_6

    .line 43
    .line 44
    const/16 v2, -0x60

    .line 45
    .line 46
    if-eq v11, v2, :cond_6

    .line 47
    .line 48
    const/16 v2, -0x40

    .line 49
    .line 50
    if-eq v11, v2, :cond_6

    .line 51
    .line 52
    const/16 v2, -0x20

    .line 53
    .line 54
    if-eq v11, v2, :cond_3

    .line 55
    .line 56
    if-eqz v11, :cond_6

    .line 57
    .line 58
    const/16 v2, 0x20

    .line 59
    .line 60
    if-eq v11, v2, :cond_6

    .line 61
    .line 62
    const/16 v2, 0x40

    .line 63
    .line 64
    if-eq v11, v2, :cond_2

    .line 65
    .line 66
    const/16 v2, 0x60

    .line 67
    .line 68
    if-ne v11, v2, :cond_1

    .line 69
    .line 70
    invoke-virtual {v0, v7, v8}, Luh1;->c(J)V

    .line 71
    .line 72
    .line 73
    goto :goto_0

    .line 74
    :cond_1
    shr-int/lit8 p0, v11, 0x5

    .line 75
    .line 76
    and-int/lit8 p0, p0, 0x7

    .line 77
    .line 78
    const-string v0, "invalid major type: "

    .line 79
    .line 80
    invoke-static {p0, v0}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p0

    .line 84
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    return-object v4

    .line 88
    :cond_2
    invoke-virtual {v0, v9, v10}, Luh1;->c(J)V

    .line 89
    .line 90
    .line 91
    goto :goto_0

    .line 92
    :cond_3
    iget-byte v2, v3, Ln92;->b:B

    .line 93
    .line 94
    const/16 v3, 0x1f

    .line 95
    .line 96
    if-ne v2, v3, :cond_6

    .line 97
    .line 98
    invoke-virtual {v0}, Luh1;->d()J

    .line 99
    .line 100
    .line 101
    move-result-wide v2

    .line 102
    const-wide/16 v7, 0x0

    .line 103
    .line 104
    cmp-long v0, v2, v7

    .line 105
    .line 106
    if-gez v0, :cond_5

    .line 107
    .line 108
    cmp-long v0, v2, v5

    .line 109
    .line 110
    if-eqz v0, :cond_4

    .line 111
    .line 112
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    goto/16 :goto_1

    .line 116
    .line 117
    :cond_4
    new-instance p0, Ljava/io/IOException;

    .line 118
    .line 119
    const-string v0, "expected a value for dangling key in indefinite-length map"

    .line 120
    .line 121
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    throw p0

    .line 125
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    const-string v0, "expected indefinite length scope but found "

    .line 128
    .line 129
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object p0

    .line 139
    new-instance v0, Ljava/io/IOException;

    .line 140
    .line 141
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    throw v0

    .line 145
    :cond_6
    invoke-virtual {v0}, Luh1;->d()J

    .line 146
    .line 147
    .line 148
    move-result-wide v2

    .line 149
    cmp-long v4, v2, v9

    .line 150
    .line 151
    if-eqz v4, :cond_a

    .line 152
    .line 153
    cmp-long v2, v2, v7

    .line 154
    .line 155
    if-eqz v2, :cond_b

    .line 156
    .line 157
    :goto_0
    invoke-virtual {v0}, Luh1;->d()J

    .line 158
    .line 159
    .line 160
    move-result-wide v2

    .line 161
    const-wide/16 v7, 0x1

    .line 162
    .line 163
    cmp-long v0, v2, v7

    .line 164
    .line 165
    if-nez v0, :cond_7

    .line 166
    .line 167
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 168
    .line 169
    .line 170
    goto :goto_1

    .line 171
    :cond_7
    if-lez v0, :cond_8

    .line 172
    .line 173
    add-long/2addr v2, v9

    .line 174
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 182
    .line 183
    .line 184
    goto :goto_1

    .line 185
    :cond_8
    const-wide/16 v7, -0x4

    .line 186
    .line 187
    cmp-long v0, v2, v7

    .line 188
    .line 189
    if-nez v0, :cond_9

    .line 190
    .line 191
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 192
    .line 193
    .line 194
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 199
    .line 200
    .line 201
    goto :goto_1

    .line 202
    :cond_9
    cmp-long v0, v2, v5

    .line 203
    .line 204
    if-nez v0, :cond_c

    .line 205
    .line 206
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pop()Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    invoke-virtual {v1, v0}, Ljava/util/ArrayDeque;->push(Ljava/lang/Object;)V

    .line 214
    .line 215
    .line 216
    goto :goto_1

    .line 217
    :cond_a
    move-wide v7, v2

    .line 218
    :cond_b
    new-instance p0, Ljava/lang/StringBuilder;

    .line 219
    .line 220
    const-string v0, "expected non-string scope but found "

    .line 221
    .line 222
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    invoke-virtual {p0, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 226
    .line 227
    .line 228
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object p0

    .line 232
    new-instance v0, Ljava/io/IOException;

    .line 233
    .line 234
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 235
    .line 236
    .line 237
    throw v0

    .line 238
    :cond_c
    :goto_1
    iget-object p0, p0, Lq92;->W:Ln92;

    .line 239
    .line 240
    return-object p0
.end method

.method public final g()Z
    .locals 2

    .line 1
    const/16 v0, -0x20

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lq92;->j(B)V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lq92;->W:Ln92;

    .line 7
    .line 8
    iget-byte v0, v0, Ln92;->b:B

    .line 9
    .line 10
    const/16 v1, 0x18

    .line 11
    .line 12
    if-gt v0, v1, :cond_2

    .line 13
    .line 14
    invoke-virtual {p0}, Lq92;->h()J

    .line 15
    .line 16
    .line 17
    move-result-wide v0

    .line 18
    long-to-int p0, v0

    .line 19
    const/16 v0, 0x14

    .line 20
    .line 21
    if-ne p0, v0, :cond_0

    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    return p0

    .line 25
    :cond_0
    const/16 v0, 0x15

    .line 26
    .line 27
    if-ne p0, v0, :cond_1

    .line 28
    .line 29
    const/4 p0, 0x1

    .line 30
    return p0

    .line 31
    :cond_1
    const-string p0, "expected FALSE or TRUE"

    .line 32
    .line 33
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    :goto_0
    const/4 p0, 0x0

    .line 37
    return p0

    .line 38
    :cond_2
    const-string p0, "expected simple value"

    .line 39
    .line 40
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    goto :goto_0
.end method

.method public final h()J
    .locals 24

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Lq92;->W:Ln92;

    .line 4
    .line 5
    iget-byte v2, v1, Ln92;->b:B

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    const/16 v4, 0x18

    .line 9
    .line 10
    if-ge v2, v4, :cond_0

    .line 11
    .line 12
    int-to-long v1, v2

    .line 13
    iput-object v3, v0, Lq92;->W:Ln92;

    .line 14
    .line 15
    return-wide v1

    .line 16
    :cond_0
    const-wide/16 v5, 0xff

    .line 17
    .line 18
    if-ne v2, v4, :cond_2

    .line 19
    .line 20
    iget-object v1, v0, Lq92;->V:Ljava/io/ByteArrayInputStream;

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/io/InputStream;->read()I

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    const/4 v2, -0x1

    .line 27
    if-eq v1, v2, :cond_1

    .line 28
    .line 29
    iput-object v3, v0, Lq92;->W:Ln92;

    .line 30
    .line 31
    int-to-long v0, v1

    .line 32
    and-long/2addr v0, v5

    .line 33
    return-wide v0

    .line 34
    :cond_1
    new-instance v0, Ljava/io/EOFException;

    .line 35
    .line 36
    invoke-direct {v0}, Ljava/io/EOFException;-><init>()V

    .line 37
    .line 38
    .line 39
    throw v0

    .line 40
    :cond_2
    const/16 v3, 0x19

    .line 41
    .line 42
    const/4 v7, 0x1

    .line 43
    const/4 v8, 0x0

    .line 44
    const/4 v9, 0x2

    .line 45
    const/16 v10, 0x8

    .line 46
    .line 47
    iget-object v11, v0, Lq92;->X:[B

    .line 48
    .line 49
    if-ne v2, v3, :cond_3

    .line 50
    .line 51
    invoke-virtual {v0, v11, v9}, Lq92;->l([BI)V

    .line 52
    .line 53
    .line 54
    aget-byte v0, v11, v8

    .line 55
    .line 56
    int-to-long v0, v0

    .line 57
    aget-byte v2, v11, v7

    .line 58
    .line 59
    int-to-long v2, v2

    .line 60
    and-long/2addr v0, v5

    .line 61
    shl-long/2addr v0, v10

    .line 62
    and-long/2addr v2, v5

    .line 63
    or-long/2addr v0, v2

    .line 64
    return-wide v0

    .line 65
    :cond_3
    const/16 v3, 0x1a

    .line 66
    .line 67
    const/16 v12, 0x10

    .line 68
    .line 69
    const/4 v13, 0x3

    .line 70
    const/4 v14, 0x4

    .line 71
    if-ne v2, v3, :cond_4

    .line 72
    .line 73
    invoke-virtual {v0, v11, v14}, Lq92;->l([BI)V

    .line 74
    .line 75
    .line 76
    aget-byte v0, v11, v8

    .line 77
    .line 78
    int-to-long v0, v0

    .line 79
    aget-byte v2, v11, v7

    .line 80
    .line 81
    int-to-long v2, v2

    .line 82
    aget-byte v7, v11, v9

    .line 83
    .line 84
    int-to-long v7, v7

    .line 85
    aget-byte v9, v11, v13

    .line 86
    .line 87
    int-to-long v13, v9

    .line 88
    and-long/2addr v0, v5

    .line 89
    shl-long/2addr v0, v4

    .line 90
    and-long/2addr v2, v5

    .line 91
    and-long/2addr v7, v5

    .line 92
    shl-long/2addr v2, v12

    .line 93
    or-long/2addr v0, v2

    .line 94
    shl-long v2, v7, v10

    .line 95
    .line 96
    or-long/2addr v0, v2

    .line 97
    and-long v2, v13, v5

    .line 98
    .line 99
    or-long/2addr v0, v2

    .line 100
    return-wide v0

    .line 101
    :cond_4
    const/16 v3, 0x1b

    .line 102
    .line 103
    const/16 v16, 0x5

    .line 104
    .line 105
    if-ne v2, v3, :cond_5

    .line 106
    .line 107
    invoke-virtual {v0, v11, v10}, Lq92;->l([BI)V

    .line 108
    .line 109
    .line 110
    aget-byte v0, v11, v8

    .line 111
    .line 112
    int-to-long v0, v0

    .line 113
    aget-byte v2, v11, v7

    .line 114
    .line 115
    int-to-long v2, v2

    .line 116
    aget-byte v7, v11, v9

    .line 117
    .line 118
    int-to-long v7, v7

    .line 119
    aget-byte v9, v11, v13

    .line 120
    .line 121
    move v13, v4

    .line 122
    move-wide/from16 v17, v5

    .line 123
    .line 124
    int-to-long v4, v9

    .line 125
    aget-byte v6, v11, v14

    .line 126
    .line 127
    move v14, v10

    .line 128
    move-object v9, v11

    .line 129
    int-to-long v10, v6

    .line 130
    aget-byte v6, v9, v16

    .line 131
    .line 132
    move/from16 v19, v12

    .line 133
    .line 134
    move/from16 p0, v13

    .line 135
    .line 136
    int-to-long v12, v6

    .line 137
    const/4 v6, 0x6

    .line 138
    aget-byte v6, v9, v6

    .line 139
    .line 140
    move/from16 v21, v14

    .line 141
    .line 142
    const/16 v20, 0x7

    .line 143
    .line 144
    int-to-long v14, v6

    .line 145
    aget-byte v6, v9, v20

    .line 146
    .line 147
    move-wide/from16 v22, v0

    .line 148
    .line 149
    int-to-long v0, v6

    .line 150
    and-long v9, v10, v17

    .line 151
    .line 152
    shl-long v9, v9, p0

    .line 153
    .line 154
    and-long v22, v22, v17

    .line 155
    .line 156
    and-long v2, v2, v17

    .line 157
    .line 158
    and-long v6, v7, v17

    .line 159
    .line 160
    and-long v4, v4, v17

    .line 161
    .line 162
    and-long v11, v12, v17

    .line 163
    .line 164
    and-long v13, v14, v17

    .line 165
    .line 166
    const/16 v8, 0x38

    .line 167
    .line 168
    shl-long v15, v22, v8

    .line 169
    .line 170
    const/16 v8, 0x30

    .line 171
    .line 172
    shl-long/2addr v2, v8

    .line 173
    or-long/2addr v2, v15

    .line 174
    const/16 v8, 0x28

    .line 175
    .line 176
    shl-long/2addr v6, v8

    .line 177
    or-long/2addr v2, v6

    .line 178
    const/16 v6, 0x20

    .line 179
    .line 180
    shl-long/2addr v4, v6

    .line 181
    or-long/2addr v2, v4

    .line 182
    or-long/2addr v2, v9

    .line 183
    shl-long v4, v11, v19

    .line 184
    .line 185
    or-long/2addr v2, v4

    .line 186
    shl-long v4, v13, v21

    .line 187
    .line 188
    or-long/2addr v2, v4

    .line 189
    and-long v0, v0, v17

    .line 190
    .line 191
    or-long/2addr v0, v2

    .line 192
    return-wide v0

    .line 193
    :cond_5
    const/16 v20, 0x7

    .line 194
    .line 195
    new-instance v0, Ljava/io/IOException;

    .line 196
    .line 197
    iget-byte v1, v1, Ln92;->a:B

    .line 198
    .line 199
    shr-int/lit8 v1, v1, 0x5

    .line 200
    .line 201
    and-int/lit8 v1, v1, 0x7

    .line 202
    .line 203
    const-string v3, "invalid additional information "

    .line 204
    .line 205
    const-string v4, " for major type "

    .line 206
    .line 207
    invoke-static {v3, v2, v4, v1}, Lgp;->h(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    .line 208
    .line 209
    .line 210
    move-result-object v1

    .line 211
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    throw v0
.end method

.method public final i()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lq92;->e()Ln92;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lq92;->W:Ln92;

    .line 5
    .line 6
    iget-byte p0, p0, Ln92;->b:B

    .line 7
    .line 8
    const/16 v0, 0x1f

    .line 9
    .line 10
    if-eq p0, v0, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "expected definite length but found "

    .line 14
    .line 15
    invoke-static {p0, v0}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public final j(B)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lq92;->e()Ln92;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lq92;->W:Ln92;

    .line 5
    .line 6
    iget-byte p0, p0, Ln92;->a:B

    .line 7
    .line 8
    if-ne p0, p1, :cond_0

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    shr-int/lit8 p1, p1, 0x5

    .line 12
    .line 13
    and-int/lit8 p1, p1, 0x7

    .line 14
    .line 15
    shr-int/lit8 p0, p0, 0x5

    .line 16
    .line 17
    and-int/lit8 p0, p0, 0x7

    .line 18
    .line 19
    const-string v0, "expected major type "

    .line 20
    .line 21
    const-string v1, " but found "

    .line 22
    .line 23
    invoke-static {v0, p1, v1, p0}, Lgp;->h(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void
.end method

.method public final l([BI)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :goto_0
    if-eq v0, p2, :cond_1

    .line 3
    .line 4
    iget-object v1, p0, Lq92;->V:Ljava/io/ByteArrayInputStream;

    .line 5
    .line 6
    sub-int v2, p2, v0

    .line 7
    .line 8
    invoke-virtual {v1, p1, v0, v2}, Ljava/io/InputStream;->read([BII)I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    const/4 v2, -0x1

    .line 13
    if-eq v1, v2, :cond_0

    .line 14
    .line 15
    add-int/2addr v0, v1

    .line 16
    goto :goto_0

    .line 17
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    .line 18
    .line 19
    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    .line 20
    .line 21
    .line 22
    throw p0

    .line 23
    :cond_1
    const/4 p1, 0x0

    .line 24
    iput-object p1, p0, Lq92;->W:Ln92;

    .line 25
    .line 26
    return-void
.end method

.method public final n()[B
    .locals 4

    .line 1
    invoke-virtual {p0}, Lq92;->i()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Lq92;->h()J

    .line 5
    .line 6
    .line 7
    move-result-wide v0

    .line 8
    const-wide/16 v2, 0x0

    .line 9
    .line 10
    cmp-long v2, v0, v2

    .line 11
    .line 12
    if-ltz v2, :cond_1

    .line 13
    .line 14
    const-wide/32 v2, 0x7fffffff

    .line 15
    .line 16
    .line 17
    cmp-long v2, v0, v2

    .line 18
    .line 19
    if-gtz v2, :cond_1

    .line 20
    .line 21
    iget-object v2, p0, Lq92;->V:Ljava/io/ByteArrayInputStream;

    .line 22
    .line 23
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    .line 24
    .line 25
    .line 26
    move-result v2

    .line 27
    int-to-long v2, v2

    .line 28
    cmp-long v2, v2, v0

    .line 29
    .line 30
    if-ltz v2, :cond_0

    .line 31
    .line 32
    long-to-int v0, v0

    .line 33
    new-array v1, v0, [B

    .line 34
    .line 35
    invoke-virtual {p0, v1, v0}, Lq92;->l([BI)V

    .line 36
    .line 37
    .line 38
    return-object v1

    .line 39
    :cond_0
    new-instance p0, Ljava/io/EOFException;

    .line 40
    .line 41
    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    .line 42
    .line 43
    .line 44
    throw p0

    .line 45
    :cond_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 46
    .line 47
    const-string v0, "the maximum supported byte/text string length is 2147483647 bytes"

    .line 48
    .line 49
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw p0
.end method
