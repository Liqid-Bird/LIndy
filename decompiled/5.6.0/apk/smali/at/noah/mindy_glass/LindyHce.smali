.class public final Lat/noah/mindy_glass/LindyHce;
.super Landroid/nfc/cardemulation/HostApduService;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final X:[B

.field public static final Y:[B

.field public static final Z:[B

.field public static final a0:[B

.field public static final b0:[B

.field public static final c0:[B


# instance fields
.field public V:[B

.field public W:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const/4 v0, 0x7

    .line 2
    new-array v0, v0, [B

    .line 3
    .line 4
    fill-array-data v0, :array_0

    .line 5
    .line 6
    .line 7
    sput-object v0, Lat/noah/mindy_glass/LindyHce;->X:[B

    .line 8
    .line 9
    const/4 v0, 0x2

    .line 10
    new-array v1, v0, [B

    .line 11
    .line 12
    fill-array-data v1, :array_1

    .line 13
    .line 14
    .line 15
    sput-object v1, Lat/noah/mindy_glass/LindyHce;->Y:[B

    .line 16
    .line 17
    new-array v1, v0, [B

    .line 18
    .line 19
    fill-array-data v1, :array_2

    .line 20
    .line 21
    .line 22
    sput-object v1, Lat/noah/mindy_glass/LindyHce;->Z:[B

    .line 23
    .line 24
    const/16 v1, 0xf

    .line 25
    .line 26
    new-array v1, v1, [B

    .line 27
    .line 28
    fill-array-data v1, :array_3

    .line 29
    .line 30
    .line 31
    sput-object v1, Lat/noah/mindy_glass/LindyHce;->a0:[B

    .line 32
    .line 33
    new-array v1, v0, [B

    .line 34
    .line 35
    fill-array-data v1, :array_4

    .line 36
    .line 37
    .line 38
    sput-object v1, Lat/noah/mindy_glass/LindyHce;->b0:[B

    .line 39
    .line 40
    new-array v0, v0, [B

    .line 41
    .line 42
    fill-array-data v0, :array_5

    .line 43
    .line 44
    .line 45
    sput-object v0, Lat/noah/mindy_glass/LindyHce;->c0:[B

    .line 46
    .line 47
    return-void

    .line 48
    nop

    .line 49
    :array_0
    .array-data 1
        -0x2et
        0x76t
        0x0t
        0x0t
        -0x7bt
        0x1t
        0x1t
    .end array-data

    .line 50
    .line 51
    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    .line 57
    :array_1
    .array-data 1
        -0x1ft
        0x3t
    .end array-data

    .line 58
    .line 59
    .line 60
    .line 61
    .line 62
    nop

    .line 63
    :array_2
    .array-data 1
        -0x1ft
        0x4t
    .end array-data

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    nop

    .line 69
    :array_3
    .array-data 1
        0x0t
        0xft
        0x20t
        0x0t
        -0x10t
        0x0t
        -0x10t
        0x4t
        0x6t
        -0x1ft
        0x4t
        0x1ft
        -0x2t
        0x0t
        -0x1t
    .end array-data

    .line 70
    .line 71
    .line 72
    .line 73
    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    .line 81
    :array_4
    .array-data 1
        -0x70t
        0x0t
    .end array-data

    .line 82
    .line 83
    .line 84
    .line 85
    .line 86
    nop

    .line 87
    :array_5
    .array-data 1
        0x6at
        -0x7et
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/nfc/cardemulation/HostApduService;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final onDeactivated(I)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Lat/noah/mindy_glass/LindyHce;->V:[B

    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    iput-boolean p1, p0, Lat/noah/mindy_glass/LindyHce;->W:Z

    .line 6
    .line 7
    return-void
.end method

.method public final processCommandApdu([BLandroid/os/Bundle;)[B
    .locals 10

    .line 1
    sget-object p2, Lat/noah/mindy_glass/LindyHce;->a0:[B

    .line 2
    .line 3
    sget-object v0, Lat/noah/mindy_glass/LindyHce;->b0:[B

    .line 4
    .line 5
    sget-object v1, Lat/noah/mindy_glass/LindyHce;->c0:[B

    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    sget-object v2, Lum0;->a:[B

    .line 11
    .line 12
    sget-object v2, Lum0;->b:[B

    .line 13
    .line 14
    if-eqz v2, :cond_11

    .line 15
    .line 16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 17
    .line 18
    .line 19
    move-result-wide v3

    .line 20
    sget-wide v5, Lum0;->c:J

    .line 21
    .line 22
    cmp-long v3, v3, v5

    .line 23
    .line 24
    if-gtz v3, :cond_11

    .line 25
    .line 26
    array-length v3, p1

    .line 27
    const/4 v4, 0x2

    .line 28
    if-ge v3, v4, :cond_0

    .line 29
    .line 30
    goto/16 :goto_4

    .line 31
    .line 32
    :cond_0
    const/4 v3, 0x1

    .line 33
    aget-byte v5, p1, v3

    .line 34
    .line 35
    const/16 v6, -0x5c

    .line 36
    .line 37
    const/4 v7, 0x5

    .line 38
    const/4 v8, 0x4

    .line 39
    if-ne v5, v6, :cond_a

    .line 40
    .line 41
    array-length v5, p1

    .line 42
    const/4 v6, 0x0

    .line 43
    if-le v5, v8, :cond_1

    .line 44
    .line 45
    aget-byte v5, p1, v8

    .line 46
    .line 47
    and-int/lit16 v5, v5, 0xff

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    move v5, v6

    .line 51
    :goto_0
    array-length v9, p1

    .line 52
    add-int/2addr v5, v7

    .line 53
    if-ge v9, v5, :cond_2

    .line 54
    .line 55
    goto/16 :goto_4

    .line 56
    .line 57
    :cond_2
    array-length v9, p1

    .line 58
    invoke-static {v5, v9}, Lkv1;->a(II)V

    .line 59
    .line 60
    .line 61
    invoke-static {p1, v7, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 62
    .line 63
    .line 64
    move-result-object v5

    .line 65
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 66
    .line 67
    .line 68
    aget-byte p1, p1, v4

    .line 69
    .line 70
    const/4 v7, 0x0

    .line 71
    if-ne p1, v8, :cond_5

    .line 72
    .line 73
    sget-object p1, Lat/noah/mindy_glass/LindyHce;->X:[B

    .line 74
    .line 75
    invoke-static {v5, p1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 76
    .line 77
    .line 78
    move-result p1

    .line 79
    iput-boolean p1, p0, Lat/noah/mindy_glass/LindyHce;->W:Z

    .line 80
    .line 81
    if-eqz p1, :cond_3

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_3
    move-object v7, v2

    .line 85
    :goto_1
    iput-object v7, p0, Lat/noah/mindy_glass/LindyHce;->V:[B

    .line 86
    .line 87
    if-eqz p1, :cond_4

    .line 88
    .line 89
    goto :goto_3

    .line 90
    :cond_4
    array-length p0, v2

    .line 91
    shr-int/lit8 p0, p0, 0x8

    .line 92
    .line 93
    int-to-byte p0, p0

    .line 94
    array-length p1, v2

    .line 95
    and-int/lit16 p1, p1, 0xff

    .line 96
    .line 97
    int-to-byte p1, p1

    .line 98
    new-array p2, v4, [B

    .line 99
    .line 100
    aput-byte p0, p2, v6

    .line 101
    .line 102
    aput-byte p1, p2, v3

    .line 103
    .line 104
    invoke-static {p2, v0}, La5;->j([B[B)[B

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    return-object p0

    .line 109
    :cond_5
    iget-boolean p1, p0, Lat/noah/mindy_glass/LindyHce;->W:Z

    .line 110
    .line 111
    if-nez p1, :cond_7

    .line 112
    .line 113
    :cond_6
    move-object p2, v7

    .line 114
    goto :goto_2

    .line 115
    :cond_7
    sget-object p1, Lat/noah/mindy_glass/LindyHce;->Y:[B

    .line 116
    .line 117
    invoke-static {v5, p1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 118
    .line 119
    .line 120
    move-result p1

    .line 121
    if-eqz p1, :cond_8

    .line 122
    .line 123
    goto :goto_2

    .line 124
    :cond_8
    sget-object p1, Lat/noah/mindy_glass/LindyHce;->Z:[B

    .line 125
    .line 126
    invoke-static {v5, p1}, Ljava/util/Arrays;->equals([B[B)Z

    .line 127
    .line 128
    .line 129
    move-result p1

    .line 130
    if-eqz p1, :cond_6

    .line 131
    .line 132
    new-instance p1, Landroid/nfc/NdefMessage;

    .line 133
    .line 134
    new-instance p2, Ljava/lang/String;

    .line 135
    .line 136
    sget-object v5, Lyk;->a:Ljava/nio/charset/Charset;

    .line 137
    .line 138
    invoke-direct {p2, v2, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 139
    .line 140
    .line 141
    invoke-static {p2}, Landroid/nfc/NdefRecord;->createUri(Ljava/lang/String;)Landroid/nfc/NdefRecord;

    .line 142
    .line 143
    .line 144
    move-result-object p2

    .line 145
    new-array v2, v6, [Landroid/nfc/NdefRecord;

    .line 146
    .line 147
    invoke-direct {p1, p2, v2}, Landroid/nfc/NdefMessage;-><init>(Landroid/nfc/NdefRecord;[Landroid/nfc/NdefRecord;)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {p1}, Landroid/nfc/NdefMessage;->toByteArray()[B

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    array-length p2, p1

    .line 155
    shr-int/lit8 p2, p2, 0x8

    .line 156
    .line 157
    int-to-byte p2, p2

    .line 158
    array-length v2, p1

    .line 159
    int-to-byte v2, v2

    .line 160
    new-array v4, v4, [B

    .line 161
    .line 162
    aput-byte p2, v4, v6

    .line 163
    .line 164
    aput-byte v2, v4, v3

    .line 165
    .line 166
    invoke-static {v4, p1}, La5;->j([B[B)[B

    .line 167
    .line 168
    .line 169
    move-result-object p2

    .line 170
    :goto_2
    iput-object p2, p0, Lat/noah/mindy_glass/LindyHce;->V:[B

    .line 171
    .line 172
    if-nez p2, :cond_9

    .line 173
    .line 174
    goto :goto_4

    .line 175
    :cond_9
    :goto_3
    return-object v0

    .line 176
    :cond_a
    const/16 v2, -0x50

    .line 177
    .line 178
    if-ne v5, v2, :cond_10

    .line 179
    .line 180
    array-length v2, p1

    .line 181
    if-ge v2, v7, :cond_b

    .line 182
    .line 183
    goto :goto_4

    .line 184
    :cond_b
    aget-byte v2, p1, v4

    .line 185
    .line 186
    and-int/lit16 v2, v2, 0xff

    .line 187
    .line 188
    shl-int/lit8 v2, v2, 0x8

    .line 189
    .line 190
    const/4 v4, 0x3

    .line 191
    aget-byte v4, p1, v4

    .line 192
    .line 193
    and-int/lit16 v4, v4, 0xff

    .line 194
    .line 195
    or-int/2addr v2, v4

    .line 196
    aget-byte p1, p1, v8

    .line 197
    .line 198
    and-int/lit16 p1, p1, 0xff

    .line 199
    .line 200
    iget-object v4, p0, Lat/noah/mindy_glass/LindyHce;->V:[B

    .line 201
    .line 202
    if-nez v4, :cond_c

    .line 203
    .line 204
    goto :goto_4

    .line 205
    :cond_c
    array-length v5, v4

    .line 206
    if-lt v2, v5, :cond_d

    .line 207
    .line 208
    goto :goto_4

    .line 209
    :cond_d
    array-length v1, v4

    .line 210
    if-nez p1, :cond_e

    .line 211
    .line 212
    const/16 p1, 0x100

    .line 213
    .line 214
    :cond_e
    add-int/2addr p1, v2

    .line 215
    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    .line 216
    .line 217
    .line 218
    move-result p1

    .line 219
    iget-boolean p0, p0, Lat/noah/mindy_glass/LindyHce;->W:Z

    .line 220
    .line 221
    if-eqz p0, :cond_f

    .line 222
    .line 223
    if-eq v4, p2, :cond_f

    .line 224
    .line 225
    array-length p0, v4

    .line 226
    if-ne p1, p0, :cond_f

    .line 227
    .line 228
    sget p0, Lum0;->d:I

    .line 229
    .line 230
    add-int/2addr p0, v3

    .line 231
    sput p0, Lum0;->d:I

    .line 232
    .line 233
    :cond_f
    array-length p0, v4

    .line 234
    invoke-static {p1, p0}, Lkv1;->a(II)V

    .line 235
    .line 236
    .line 237
    invoke-static {v4, v2, p1}, Ljava/util/Arrays;->copyOfRange([BII)[B

    .line 238
    .line 239
    .line 240
    move-result-object p0

    .line 241
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    .line 243
    .line 244
    invoke-static {p0, v0}, La5;->j([B[B)[B

    .line 245
    .line 246
    .line 247
    move-result-object p0

    .line 248
    return-object p0

    .line 249
    :cond_10
    const/16 p0, -0x30

    .line 250
    .line 251
    if-ne v5, p0, :cond_11

    .line 252
    .line 253
    sget p0, Lum0;->d:I

    .line 254
    .line 255
    add-int/2addr p0, v3

    .line 256
    sput p0, Lum0;->d:I

    .line 257
    .line 258
    return-object v0

    .line 259
    :cond_11
    :goto_4
    return-object v1
.end method
