.class public abstract Lum0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:[B

.field public static volatile b:[B

.field public static volatile c:J

.field public static volatile d:I

.field public static e:Lat/noah/mindy_glass/MainActivity;

.field public static final f:Ltg;

.field public static g:Lux;

.field public static h:Lg60;

.field public static final i:Landroid/os/Handler;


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
    sput-object v0, Lum0;->a:[B

    .line 8
    .line 9
    new-instance v0, Ltg;

    .line 10
    .line 11
    const/4 v1, 0x4

    .line 12
    invoke-direct {v0, v1}, Ltg;-><init>(I)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lum0;->f:Ltg;

    .line 16
    .line 17
    new-instance v0, Landroid/os/Handler;

    .line 18
    .line 19
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 24
    .line 25
    .line 26
    sput-object v0, Lum0;->i:Landroid/os/Handler;

    .line 27
    .line 28
    return-void

    .line 29
    :array_0
    .array-data 1
        -0x10t
        0x4ct
        0x49t
        0x4et
        0x44t
        0x59t
        0x31t
    .end array-data
.end method

.method public static a(Landroid/content/Context;)V
    .locals 3

    .line 1
    sget-object v0, Lum0;->b:[B

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-nez v0, :cond_1

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_1
    invoke-static {v0}, Landroid/nfc/cardemulation/CardEmulation;->getInstance(Landroid/nfc/NfcAdapter;)Landroid/nfc/cardemulation/CardEmulation;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    new-instance v1, Landroid/content/ComponentName;

    .line 18
    .line 19
    const-class v2, Lat/noah/mindy_glass/LindyHce;

    .line 20
    .line 21
    invoke-direct {v1, p0, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 22
    .line 23
    .line 24
    const-string p0, "other"

    .line 25
    .line 26
    invoke-virtual {v0, v1, p0}, Landroid/nfc/cardemulation/CardEmulation;->removeAidsForService(Landroid/content/ComponentName;Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    .line 28
    .line 29
    :catch_0
    :goto_0
    return-void
.end method

.method public static b(Landroid/nfc/tech/IsoDep;)Ljava/lang/String;
    .locals 14

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_0
    invoke-virtual {p0}, Landroid/nfc/tech/IsoDep;->connect()V

    .line 6
    .line 7
    .line 8
    const/16 v1, 0x7d0

    .line 9
    .line 10
    invoke-virtual {p0, v1}, Landroid/nfc/tech/IsoDep;->setTimeout(I)V

    .line 11
    .line 12
    .line 13
    :try_start_0
    sget-object v1, Lum0;->a:[B

    .line 14
    .line 15
    const/4 v2, 0x5

    .line 16
    new-array v3, v2, [B

    .line 17
    .line 18
    fill-array-data v3, :array_0

    .line 19
    .line 20
    .line 21
    invoke-static {v3, v1}, La5;->j([B[B)[B

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    const/4 v3, 0x1

    .line 26
    new-array v4, v3, [B

    .line 27
    .line 28
    const/4 v5, 0x0

    .line 29
    aput-byte v5, v4, v5

    .line 30
    .line 31
    invoke-static {v1, v4}, La5;->j([B[B)[B

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-virtual {p0, v1}, Landroid/nfc/tech/IsoDep;->transceive([B)[B

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 40
    .line 41
    .line 42
    array-length v4, v1

    .line 43
    const/16 v6, -0x70

    .line 44
    .line 45
    const/4 v7, 0x2

    .line 46
    if-lt v4, v7, :cond_1

    .line 47
    .line 48
    array-length v4, v1

    .line 49
    sub-int/2addr v4, v7

    .line 50
    aget-byte v4, v1, v4

    .line 51
    .line 52
    if-ne v4, v6, :cond_1

    .line 53
    .line 54
    array-length v4, v1

    .line 55
    sub-int/2addr v4, v3

    .line 56
    aget-byte v4, v1, v4

    .line 57
    .line 58
    if-nez v4, :cond_1

    .line 59
    .line 60
    move v4, v3

    .line 61
    goto :goto_0

    .line 62
    :cond_1
    move v4, v5

    .line 63
    :goto_0
    if-eqz v4, :cond_9

    .line 64
    .line 65
    array-length v4, v1

    .line 66
    const/4 v8, 0x4

    .line 67
    if-ge v4, v8, :cond_2

    .line 68
    .line 69
    goto/16 :goto_5

    .line 70
    .line 71
    :cond_2
    aget-byte v4, v1, v5

    .line 72
    .line 73
    and-int/lit16 v4, v4, 0xff

    .line 74
    .line 75
    shl-int/lit8 v4, v4, 0x8

    .line 76
    .line 77
    aget-byte v1, v1, v3

    .line 78
    .line 79
    and-int/lit16 v1, v1, 0xff

    .line 80
    .line 81
    or-int/2addr v1, v4

    .line 82
    if-lez v1, :cond_8

    .line 83
    .line 84
    const/16 v4, 0x1f40

    .line 85
    .line 86
    if-le v1, v4, :cond_3

    .line 87
    .line 88
    goto/16 :goto_4

    .line 89
    .line 90
    :cond_3
    new-instance v4, Ljava/io/ByteArrayOutputStream;

    .line 91
    .line 92
    invoke-direct {v4}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 93
    .line 94
    .line 95
    :goto_1
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 96
    .line 97
    .line 98
    move-result v9

    .line 99
    if-ge v9, v1, :cond_7

    .line 100
    .line 101
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 102
    .line 103
    .line 104
    move-result v9

    .line 105
    const/16 v10, 0xc8

    .line 106
    .line 107
    sub-int v11, v1, v9

    .line 108
    .line 109
    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    .line 110
    .line 111
    .line 112
    move-result v10

    .line 113
    shr-int/lit8 v11, v9, 0x8

    .line 114
    .line 115
    int-to-byte v11, v11

    .line 116
    and-int/lit16 v9, v9, 0xff

    .line 117
    .line 118
    int-to-byte v9, v9

    .line 119
    int-to-byte v10, v10

    .line 120
    new-array v12, v2, [B

    .line 121
    .line 122
    aput-byte v5, v12, v5

    .line 123
    .line 124
    const/16 v13, -0x50

    .line 125
    .line 126
    aput-byte v13, v12, v3

    .line 127
    .line 128
    aput-byte v11, v12, v7

    .line 129
    .line 130
    const/4 v11, 0x3

    .line 131
    aput-byte v9, v12, v11

    .line 132
    .line 133
    aput-byte v10, v12, v8

    .line 134
    .line 135
    invoke-virtual {p0, v12}, Landroid/nfc/tech/IsoDep;->transceive([B)[B

    .line 136
    .line 137
    .line 138
    move-result-object v9

    .line 139
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 140
    .line 141
    .line 142
    array-length v10, v9

    .line 143
    if-lt v10, v7, :cond_4

    .line 144
    .line 145
    array-length v10, v9

    .line 146
    sub-int/2addr v10, v7

    .line 147
    aget-byte v10, v9, v10

    .line 148
    .line 149
    if-ne v10, v6, :cond_4

    .line 150
    .line 151
    array-length v10, v9

    .line 152
    sub-int/2addr v10, v3

    .line 153
    aget-byte v10, v9, v10

    .line 154
    .line 155
    if-nez v10, :cond_4

    .line 156
    .line 157
    move v10, v3

    .line 158
    goto :goto_2

    .line 159
    :cond_4
    move v10, v5

    .line 160
    :goto_2
    if-eqz v10, :cond_6

    .line 161
    .line 162
    array-length v10, v9

    .line 163
    if-ge v10, v11, :cond_5

    .line 164
    .line 165
    goto :goto_3

    .line 166
    :cond_5
    array-length v10, v9

    .line 167
    sub-int/2addr v10, v7

    .line 168
    invoke-virtual {v4, v9, v5, v10}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    .line 170
    .line 171
    goto :goto_1

    .line 172
    :catchall_0
    move-exception v0

    .line 173
    goto :goto_6

    .line 174
    :cond_6
    :goto_3
    :try_start_1
    invoke-virtual {p0}, Landroid/nfc/tech/IsoDep;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 175
    .line 176
    .line 177
    :catch_0
    return-object v0

    .line 178
    :cond_7
    :try_start_2
    new-array v0, v2, [B

    .line 179
    .line 180
    fill-array-data v0, :array_1

    .line 181
    .line 182
    .line 183
    invoke-virtual {p0, v0}, Landroid/nfc/tech/IsoDep;->transceive([B)[B
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 184
    .line 185
    .line 186
    :catch_1
    :try_start_3
    invoke-virtual {v4}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 187
    .line 188
    .line 189
    move-result-object v0

    .line 190
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 191
    .line 192
    .line 193
    sget-object v1, Lyk;->a:Ljava/nio/charset/Charset;

    .line 194
    .line 195
    new-instance v2, Ljava/lang/String;

    .line 196
    .line 197
    invoke-direct {v2, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 198
    .line 199
    .line 200
    :try_start_4
    invoke-virtual {p0}, Landroid/nfc/tech/IsoDep;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 201
    .line 202
    .line 203
    :catch_2
    return-object v2

    .line 204
    :cond_8
    :goto_4
    :try_start_5
    invoke-virtual {p0}, Landroid/nfc/tech/IsoDep;->close()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 205
    .line 206
    .line 207
    :catch_3
    return-object v0

    .line 208
    :cond_9
    :goto_5
    :try_start_6
    invoke-virtual {p0}, Landroid/nfc/tech/IsoDep;->close()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 209
    .line 210
    .line 211
    :catch_4
    return-object v0

    .line 212
    :goto_6
    :try_start_7
    invoke-virtual {p0}, Landroid/nfc/tech/IsoDep;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    .line 213
    .line 214
    .line 215
    :catch_5
    throw v0

    .line 216
    nop

    .line 217
    :array_0
    .array-data 1
        0x0t
        -0x5ct
        0x4t
        0x0t
        0x7t
    .end array-data

    .line 218
    .line 219
    .line 220
    .line 221
    .line 222
    .line 223
    .line 224
    nop

    .line 225
    :array_1
    .array-data 1
        0x0t
        -0x30t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method public static c(Lat/noah/mindy_glass/MainActivity;Lg60;)V
    .locals 4

    .line 1
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p1, v1}, Lg60;->d(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    return-void

    .line 12
    :cond_0
    sget-object v2, Lum0;->h:Lg60;

    .line 13
    .line 14
    sput-object v1, Lum0;->h:Lg60;

    .line 15
    .line 16
    if-eqz v2, :cond_1

    .line 17
    .line 18
    invoke-virtual {v2, v1}, Lg60;->d(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    sget-object v2, Lum0;->g:Lux;

    .line 22
    .line 23
    if-eqz v2, :cond_2

    .line 24
    .line 25
    sget-object v3, Lum0;->i:Landroid/os/Handler;

    .line 26
    .line 27
    invoke-virtual {v3, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 28
    .line 29
    .line 30
    :cond_2
    sput-object v1, Lum0;->g:Lux;

    .line 31
    .line 32
    sput-object p1, Lum0;->h:Lg60;

    .line 33
    .line 34
    new-instance p1, Landroid/os/Bundle;

    .line 35
    .line 36
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 37
    .line 38
    .line 39
    const-string v1, "presence"

    .line 40
    .line 41
    const/16 v2, 0xfa

    .line 42
    .line 43
    invoke-virtual {p1, v1, v2}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 44
    .line 45
    .line 46
    new-instance v1, Ltm0;

    .line 47
    .line 48
    invoke-direct {v1, v0, p0}, Ltm0;-><init>(Landroid/nfc/NfcAdapter;Lat/noah/mindy_glass/MainActivity;)V

    .line 49
    .line 50
    .line 51
    const/16 v2, 0x183

    .line 52
    .line 53
    invoke-virtual {v0, p0, v1, v2, p1}, Landroid/nfc/NfcAdapter;->enableReaderMode(Landroid/app/Activity;Landroid/nfc/NfcAdapter$ReaderCallback;ILandroid/os/Bundle;)V

    .line 54
    .line 55
    .line 56
    return-void
.end method

.method public static d(Lat/noah/mindy_glass/MainActivity;Ljava/lang/String;)V
    .locals 7

    .line 1
    sget-object v0, Lyk;->a:Ljava/nio/charset/Charset;

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    sput-object p1, Lum0;->b:[B

    .line 11
    .line 12
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    const-wide/32 v2, 0x2bf20

    .line 17
    .line 18
    .line 19
    add-long/2addr v0, v2

    .line 20
    sput-wide v0, Lum0;->c:J

    .line 21
    .line 22
    sget-object p1, Lum0;->i:Landroid/os/Handler;

    .line 23
    .line 24
    sget-object v0, Lum0;->f:Ltg;

    .line 25
    .line 26
    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 27
    .line 28
    .line 29
    sput-object p0, Lum0;->e:Lat/noah/mindy_glass/MainActivity;

    .line 30
    .line 31
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    if-nez p1, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    new-instance v0, Landroid/content/ComponentName;

    .line 39
    .line 40
    const-class v1, Lat/noah/mindy_glass/LindyHce;

    .line 41
    .line 42
    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 43
    .line 44
    .line 45
    const/4 v1, 0x0

    .line 46
    :try_start_0
    invoke-static {p1}, Landroid/nfc/cardemulation/CardEmulation;->getInstance(Landroid/nfc/NfcAdapter;)Landroid/nfc/cardemulation/CardEmulation;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    const-string v3, "other"

    .line 51
    .line 52
    const/4 v4, 0x2

    .line 53
    new-array v4, v4, [Ljava/lang/String;

    .line 54
    .line 55
    const-string v5, "F04C494E445931"

    .line 56
    .line 57
    aput-object v5, v4, v1

    .line 58
    .line 59
    const-string v5, "D2760000850101"

    .line 60
    .line 61
    const/4 v6, 0x1

    .line 62
    aput-object v5, v4, v6

    .line 63
    .line 64
    invoke-static {v4}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    invoke-virtual {v2, v0, v3, v4}, Landroid/nfc/cardemulation/CardEmulation;->registerAidsForService(Landroid/content/ComponentName;Ljava/lang/String;Ljava/util/List;)Z

    .line 69
    .line 70
    .line 71
    invoke-virtual {v2, p0, v0}, Landroid/nfc/cardemulation/CardEmulation;->setPreferredService(Landroid/app/Activity;Landroid/content/ComponentName;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    .line 73
    .line 74
    :catch_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 75
    .line 76
    const/16 v2, 0x23

    .line 77
    .line 78
    if-lt v0, v2, :cond_1

    .line 79
    .line 80
    :try_start_1
    invoke-static {p1, p0}, Lu3;->m(Landroid/nfc/NfcAdapter;Lat/noah/mindy_glass/MainActivity;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 81
    .line 82
    .line 83
    goto :goto_0

    .line 84
    :catchall_0
    :cond_1
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    .line 85
    .line 86
    const-class v2, Lat/noah/mindy_glass/MainActivity;

    .line 87
    .line 88
    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 89
    .line 90
    .line 91
    const-string v2, "at.lindy.NFC_IGNORE"

    .line 92
    .line 93
    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    const/high16 v2, 0x20000000

    .line 98
    .line 99
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 107
    .line 108
    const/16 v3, 0x1f

    .line 109
    .line 110
    if-lt v2, v3, :cond_2

    .line 111
    .line 112
    const/high16 v1, 0x2000000

    .line 113
    .line 114
    :cond_2
    const/high16 v2, 0x8000000

    .line 115
    .line 116
    or-int/2addr v1, v2

    .line 117
    const/16 v2, 0x3d

    .line 118
    .line 119
    invoke-static {p0, v2, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 120
    .line 121
    .line 122
    move-result-object v0

    .line 123
    const/4 v1, 0x0

    .line 124
    invoke-virtual {p1, p0, v0, v1, v1}, Landroid/nfc/NfcAdapter;->enableForegroundDispatch(Landroid/app/Activity;Landroid/app/PendingIntent;[Landroid/content/IntentFilter;[[Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 125
    .line 126
    .line 127
    :catch_1
    :goto_0
    return-void
.end method

.method public static e(Lat/noah/mindy_glass/MainActivity;)V
    .locals 2

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "android.settings.NFC_SETTINGS"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, v0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public static f(Lat/noah/mindy_glass/MainActivity;)I
    .locals 0

    .line 1
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-nez p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return p0

    .line 9
    :cond_0
    invoke-virtual {p0}, Landroid/nfc/NfcAdapter;->isEnabled()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_1

    .line 14
    .line 15
    const/4 p0, 0x2

    .line 16
    return p0

    .line 17
    :cond_1
    const/4 p0, 0x1

    .line 18
    return p0
.end method

.method public static g(Lat/noah/mindy_glass/MainActivity;)V
    .locals 1

    .line 1
    sget-object v0, Lum0;->g:Lux;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    :try_start_0
    invoke-static {p0}, Landroid/nfc/NfcAdapter;->getDefaultAdapter(Landroid/content/Context;)Landroid/nfc/NfcAdapter;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {v0, p0}, Landroid/nfc/NfcAdapter;->disableReaderMode(Landroid/app/Activity;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 12
    .line 13
    .line 14
    :catch_0
    :cond_0
    sget-object p0, Lum0;->h:Lg60;

    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    sput-object v0, Lum0;->h:Lg60;

    .line 18
    .line 19
    if-eqz p0, :cond_1

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    :cond_1
    return-void
.end method

.method public static h(Lat/noah/mindy_glass/MainActivity;)V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-object v0, Lum0;->b:[B

    .line 3
    .line 4
    sput-object p0, Lum0;->e:Lat/noah/mindy_glass/MainActivity;

    .line 5
    .line 6
    sget-object p0, Lum0;->i:Landroid/os/Handler;

    .line 7
    .line 8
    sget-object v0, Lum0;->f:Ltg;

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 11
    .line 12
    .line 13
    const-wide/16 v1, 0x1770

    .line 14
    .line 15
    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 16
    .line 17
    .line 18
    return-void
.end method
