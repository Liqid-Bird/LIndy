.class public final Lgo0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public synthetic V:Z

.field public synthetic W:[J

.field public synthetic X:[Ljava/lang/Object;

.field public synthetic Y:I


# virtual methods
.method public final a(JLjava/lang/Object;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lgo0;->W:[J

    .line 2
    .line 3
    iget v1, p0, Lgo0;->Y:I

    .line 4
    .line 5
    invoke-static {v0, v1, p1, p2}, Loo0;->b([JIJ)I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-ltz v0, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 12
    .line 13
    aput-object p3, p0, v0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    not-int v0, v0

    .line 17
    iget v1, p0, Lgo0;->Y:I

    .line 18
    .line 19
    sget-object v2, Lgt1;->a:Ljava/lang/Object;

    .line 20
    .line 21
    if-ge v0, v1, :cond_1

    .line 22
    .line 23
    iget-object v3, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 24
    .line 25
    aget-object v4, v3, v0

    .line 26
    .line 27
    if-ne v4, v2, :cond_1

    .line 28
    .line 29
    iget-object p0, p0, Lgo0;->W:[J

    .line 30
    .line 31
    aput-wide p1, p0, v0

    .line 32
    .line 33
    aput-object p3, v3, v0

    .line 34
    .line 35
    return-void

    .line 36
    :cond_1
    iget-boolean v3, p0, Lgo0;->V:Z

    .line 37
    .line 38
    if-eqz v3, :cond_5

    .line 39
    .line 40
    iget-object v3, p0, Lgo0;->W:[J

    .line 41
    .line 42
    array-length v4, v3

    .line 43
    if-lt v1, v4, :cond_5

    .line 44
    .line 45
    iget-object v0, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 46
    .line 47
    const/4 v4, 0x0

    .line 48
    move v5, v4

    .line 49
    move v6, v5

    .line 50
    :goto_0
    if-ge v5, v1, :cond_4

    .line 51
    .line 52
    aget-object v7, v0, v5

    .line 53
    .line 54
    if-eq v7, v2, :cond_3

    .line 55
    .line 56
    if-eq v5, v6, :cond_2

    .line 57
    .line 58
    aget-wide v8, v3, v5

    .line 59
    .line 60
    aput-wide v8, v3, v6

    .line 61
    .line 62
    aput-object v7, v0, v6

    .line 63
    .line 64
    const/4 v7, 0x0

    .line 65
    aput-object v7, v0, v5

    .line 66
    .line 67
    :cond_2
    add-int/lit8 v6, v6, 0x1

    .line 68
    .line 69
    :cond_3
    add-int/lit8 v5, v5, 0x1

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_4
    iput-boolean v4, p0, Lgo0;->V:Z

    .line 73
    .line 74
    iput v6, p0, Lgo0;->Y:I

    .line 75
    .line 76
    iget-object v0, p0, Lgo0;->W:[J

    .line 77
    .line 78
    invoke-static {v0, v6, p1, p2}, Loo0;->b([JIJ)I

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    not-int v0, v0

    .line 83
    :cond_5
    iget v1, p0, Lgo0;->Y:I

    .line 84
    .line 85
    iget-object v2, p0, Lgo0;->W:[J

    .line 86
    .line 87
    array-length v2, v2

    .line 88
    const/4 v3, 0x1

    .line 89
    if-lt v1, v2, :cond_8

    .line 90
    .line 91
    add-int/2addr v1, v3

    .line 92
    mul-int/lit8 v1, v1, 0x8

    .line 93
    .line 94
    const/4 v2, 0x4

    .line 95
    :goto_1
    const/16 v4, 0x20

    .line 96
    .line 97
    if-ge v2, v4, :cond_7

    .line 98
    .line 99
    shl-int v4, v3, v2

    .line 100
    .line 101
    add-int/lit8 v4, v4, -0xc

    .line 102
    .line 103
    if-gt v1, v4, :cond_6

    .line 104
    .line 105
    move v1, v4

    .line 106
    goto :goto_2

    .line 107
    :cond_6
    add-int/lit8 v2, v2, 0x1

    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_7
    :goto_2
    div-int/lit8 v1, v1, 0x8

    .line 111
    .line 112
    iget-object v2, p0, Lgo0;->W:[J

    .line 113
    .line 114
    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([JI)[J

    .line 115
    .line 116
    .line 117
    move-result-object v2

    .line 118
    iput-object v2, p0, Lgo0;->W:[J

    .line 119
    .line 120
    iget-object v2, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 121
    .line 122
    invoke-static {v2, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v1

    .line 126
    iput-object v1, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 127
    .line 128
    :cond_8
    iget v1, p0, Lgo0;->Y:I

    .line 129
    .line 130
    sub-int/2addr v1, v0

    .line 131
    if-eqz v1, :cond_9

    .line 132
    .line 133
    iget-object v2, p0, Lgo0;->W:[J

    .line 134
    .line 135
    add-int/lit8 v4, v0, 0x1

    .line 136
    .line 137
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 138
    .line 139
    .line 140
    invoke-static {v2, v0, v2, v4, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 141
    .line 142
    .line 143
    iget-object v1, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 144
    .line 145
    iget v2, p0, Lgo0;->Y:I

    .line 146
    .line 147
    invoke-static {v4, v0, v2, v1, v1}, La5;->e(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    .line 148
    .line 149
    .line 150
    :cond_9
    iget-object v1, p0, Lgo0;->W:[J

    .line 151
    .line 152
    aput-wide p1, v1, v0

    .line 153
    .line 154
    iget-object p1, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 155
    .line 156
    aput-object p3, p1, v0

    .line 157
    .line 158
    iget p1, p0, Lgo0;->Y:I

    .line 159
    .line 160
    add-int/2addr p1, v3

    .line 161
    iput p1, p0, Lgo0;->Y:I

    .line 162
    .line 163
    return-void
.end method

.method public final clone()Ljava/lang/Object;
    .locals 2

    .line 1
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    check-cast v0, Lgo0;

    .line 9
    .line 10
    iget-object v1, p0, Lgo0;->W:[J

    .line 11
    .line 12
    invoke-virtual {v1}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    check-cast v1, [J

    .line 17
    .line 18
    iput-object v1, v0, Lgo0;->W:[J

    .line 19
    .line 20
    iget-object p0, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 21
    .line 22
    invoke-virtual {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    check-cast p0, [Ljava/lang/Object;

    .line 27
    .line 28
    iput-object p0, v0, Lgo0;->X:[Ljava/lang/Object;

    .line 29
    .line 30
    return-object v0
.end method

.method public final toString()Ljava/lang/String;
    .locals 15

    .line 1
    iget-boolean v0, p0, Lgo0;->V:Z

    .line 2
    .line 3
    sget-object v1, Lgt1;->a:Ljava/lang/Object;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x0

    .line 7
    if-eqz v0, :cond_3

    .line 8
    .line 9
    iget v0, p0, Lgo0;->Y:I

    .line 10
    .line 11
    iget-object v4, p0, Lgo0;->W:[J

    .line 12
    .line 13
    iget-object v5, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 14
    .line 15
    move v6, v3

    .line 16
    move v7, v6

    .line 17
    :goto_0
    if-ge v6, v0, :cond_2

    .line 18
    .line 19
    aget-object v8, v5, v6

    .line 20
    .line 21
    if-eq v8, v1, :cond_1

    .line 22
    .line 23
    if-eq v6, v7, :cond_0

    .line 24
    .line 25
    aget-wide v9, v4, v6

    .line 26
    .line 27
    aput-wide v9, v4, v7

    .line 28
    .line 29
    aput-object v8, v5, v7

    .line 30
    .line 31
    aput-object v2, v5, v6

    .line 32
    .line 33
    :cond_0
    add-int/lit8 v7, v7, 0x1

    .line 34
    .line 35
    :cond_1
    add-int/lit8 v6, v6, 0x1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_2
    iput-boolean v3, p0, Lgo0;->V:Z

    .line 39
    .line 40
    iput v7, p0, Lgo0;->Y:I

    .line 41
    .line 42
    :cond_3
    iget v0, p0, Lgo0;->Y:I

    .line 43
    .line 44
    if-gtz v0, :cond_4

    .line 45
    .line 46
    const-string p0, "{}"

    .line 47
    .line 48
    return-object p0

    .line 49
    :cond_4
    iget v0, p0, Lgo0;->Y:I

    .line 50
    .line 51
    mul-int/lit8 v0, v0, 0x1c

    .line 52
    .line 53
    new-instance v4, Ljava/lang/StringBuilder;

    .line 54
    .line 55
    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 56
    .line 57
    .line 58
    const/16 v0, 0x7b

    .line 59
    .line 60
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 61
    .line 62
    .line 63
    iget v0, p0, Lgo0;->Y:I

    .line 64
    .line 65
    move v5, v3

    .line 66
    :goto_1
    if-ge v5, v0, :cond_11

    .line 67
    .line 68
    if-lez v5, :cond_5

    .line 69
    .line 70
    const-string v6, ", "

    .line 71
    .line 72
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    :cond_5
    const-string v6, "Expected index to be within 0..size()-1, but was "

    .line 76
    .line 77
    if-ltz v5, :cond_10

    .line 78
    .line 79
    iget v7, p0, Lgo0;->Y:I

    .line 80
    .line 81
    if-ge v5, v7, :cond_10

    .line 82
    .line 83
    iget-boolean v8, p0, Lgo0;->V:Z

    .line 84
    .line 85
    if-eqz v8, :cond_9

    .line 86
    .line 87
    iget-object v8, p0, Lgo0;->W:[J

    .line 88
    .line 89
    iget-object v9, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 90
    .line 91
    move v10, v3

    .line 92
    move v11, v10

    .line 93
    :goto_2
    if-ge v10, v7, :cond_8

    .line 94
    .line 95
    aget-object v12, v9, v10

    .line 96
    .line 97
    if-eq v12, v1, :cond_7

    .line 98
    .line 99
    if-eq v10, v11, :cond_6

    .line 100
    .line 101
    aget-wide v13, v8, v10

    .line 102
    .line 103
    aput-wide v13, v8, v11

    .line 104
    .line 105
    aput-object v12, v9, v11

    .line 106
    .line 107
    aput-object v2, v9, v10

    .line 108
    .line 109
    :cond_6
    add-int/lit8 v11, v11, 0x1

    .line 110
    .line 111
    :cond_7
    add-int/lit8 v10, v10, 0x1

    .line 112
    .line 113
    goto :goto_2

    .line 114
    :cond_8
    iput-boolean v3, p0, Lgo0;->V:Z

    .line 115
    .line 116
    iput v11, p0, Lgo0;->Y:I

    .line 117
    .line 118
    :cond_9
    iget-object v7, p0, Lgo0;->W:[J

    .line 119
    .line 120
    aget-wide v8, v7, v5

    .line 121
    .line 122
    invoke-virtual {v4, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    const/16 v7, 0x3d

    .line 126
    .line 127
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    if-ltz v5, :cond_e

    .line 131
    .line 132
    iget v7, p0, Lgo0;->Y:I

    .line 133
    .line 134
    if-ge v5, v7, :cond_e

    .line 135
    .line 136
    iget-boolean v6, p0, Lgo0;->V:Z

    .line 137
    .line 138
    if-eqz v6, :cond_d

    .line 139
    .line 140
    iget-object v6, p0, Lgo0;->W:[J

    .line 141
    .line 142
    iget-object v8, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 143
    .line 144
    move v9, v3

    .line 145
    move v10, v9

    .line 146
    :goto_3
    if-ge v9, v7, :cond_c

    .line 147
    .line 148
    aget-object v11, v8, v9

    .line 149
    .line 150
    if-eq v11, v1, :cond_b

    .line 151
    .line 152
    if-eq v9, v10, :cond_a

    .line 153
    .line 154
    aget-wide v12, v6, v9

    .line 155
    .line 156
    aput-wide v12, v6, v10

    .line 157
    .line 158
    aput-object v11, v8, v10

    .line 159
    .line 160
    aput-object v2, v8, v9

    .line 161
    .line 162
    :cond_a
    add-int/lit8 v10, v10, 0x1

    .line 163
    .line 164
    :cond_b
    add-int/lit8 v9, v9, 0x1

    .line 165
    .line 166
    goto :goto_3

    .line 167
    :cond_c
    iput-boolean v3, p0, Lgo0;->V:Z

    .line 168
    .line 169
    iput v10, p0, Lgo0;->Y:I

    .line 170
    .line 171
    :cond_d
    iget-object v6, p0, Lgo0;->X:[Ljava/lang/Object;

    .line 172
    .line 173
    aget-object v6, v6, v5

    .line 174
    .line 175
    goto :goto_4

    .line 176
    :cond_e
    invoke-static {v5, v6}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 177
    .line 178
    .line 179
    move-result-object v6

    .line 180
    invoke-static {v6}, Lox0;->c(Ljava/lang/Object;)V

    .line 181
    .line 182
    .line 183
    move-object v6, v2

    .line 184
    :goto_4
    if-eq v6, v4, :cond_f

    .line 185
    .line 186
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 187
    .line 188
    .line 189
    goto :goto_5

    .line 190
    :cond_f
    const-string v6, "(this Map)"

    .line 191
    .line 192
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 193
    .line 194
    .line 195
    :goto_5
    add-int/lit8 v5, v5, 0x1

    .line 196
    .line 197
    goto/16 :goto_1

    .line 198
    .line 199
    :cond_10
    invoke-static {v5, v6}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 204
    .line 205
    .line 206
    return-object v2

    .line 207
    :cond_11
    const/16 p0, 0x7d

    .line 208
    .line 209
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 210
    .line 211
    .line 212
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 213
    .line 214
    .line 215
    move-result-object p0

    .line 216
    return-object p0
.end method
