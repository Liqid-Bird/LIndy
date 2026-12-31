.class public final Ld60;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lb51;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljavax/crypto/Cipher;

.field public final synthetic X:Landroid/content/SharedPreferences;

.field public final synthetic Y:Landroid/content/SharedPreferences;

.field public final synthetic Z:Ldk0;

.field public final synthetic a0:Lx0;

.field public final synthetic b0:Le60;


# direct methods
.method public synthetic constructor <init>(Le60;Ljavax/crypto/Cipher;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ldk0;Lx0;I)V
    .locals 0

    .line 1
    iput p7, p0, Ld60;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Ld60;->b0:Le60;

    .line 4
    .line 5
    iput-object p2, p0, Ld60;->W:Ljavax/crypto/Cipher;

    .line 6
    .line 7
    iput-object p3, p0, Ld60;->X:Landroid/content/SharedPreferences;

    .line 8
    .line 9
    iput-object p4, p0, Ld60;->Y:Landroid/content/SharedPreferences;

    .line 10
    .line 11
    iput-object p5, p0, Ld60;->Z:Ldk0;

    .line 12
    .line 13
    iput-object p6, p0, Ld60;->a0:Lx0;

    .line 14
    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 13

    .line 1
    iget v0, p0, Ld60;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Ld60;->a0:Lx0;

    .line 4
    .line 5
    iget-object v2, p0, Ld60;->X:Landroid/content/SharedPreferences;

    .line 6
    .line 7
    iget-object v3, p0, Ld60;->W:Ljavax/crypto/Cipher;

    .line 8
    .line 9
    const-string v4, "FlutterSecureStorage"

    .line 10
    .line 11
    iget-object v5, p0, Ld60;->b0:Le60;

    .line 12
    .line 13
    packed-switch v0, :pswitch_data_0

    .line 14
    .line 15
    .line 16
    invoke-static {p1}, Lf0;->w(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    const-string p1, "Found "

    .line 20
    .line 21
    :try_start_0
    const-string v0, "Step 2/8: Decrypting all data from _BACKUP with saved biometric cipher..."

    .line 22
    .line 23
    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    iget-object v0, v5, Le60;->e:Lec1;

    .line 27
    .line 28
    iget-object v6, v5, Le60;->b:Landroid/content/Context;

    .line 29
    .line 30
    invoke-virtual {v0, v6, v3}, Lec1;->f(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 31
    .line 32
    .line 33
    move-result-object v11

    .line 34
    invoke-virtual {v5, v2, v11}, Le60;->c(Landroid/content/SharedPreferences;Lgc1;)Ljava/util/HashMap;

    .line 35
    .line 36
    .line 37
    move-result-object v10

    .line 38
    invoke-virtual {v10}, Ljava/util/HashMap;->isEmpty()Z

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    if-eqz v0, :cond_0

    .line 43
    .line 44
    const-string p1, "No data found in _BACKUP keys to migrate"

    .line 45
    .line 46
    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 47
    .line 48
    .line 49
    goto :goto_0

    .line 50
    :catch_0
    move-exception v0

    .line 51
    move-object p0, v0

    .line 52
    goto :goto_1

    .line 53
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 54
    .line 55
    invoke-direct {v0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v10}, Ljava/util/HashMap;->size()I

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string p1, " items to migrate from _BACKUP keys"

    .line 66
    .line 67
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    :goto_0
    const-string p1, "Step 3/8: Getting current biometric cipher..."

    .line 78
    .line 79
    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    iget-object p1, v5, Le60;->e:Lec1;

    .line 83
    .line 84
    invoke-virtual {p1, v6}, Lec1;->c(Landroid/content/Context;)Lsj0;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-interface {p1, v6}, Lsj0;->i(Landroid/content/Context;)Ljavax/crypto/Cipher;

    .line 89
    .line 90
    .line 91
    move-result-object v9

    .line 92
    if-eqz v9, :cond_1

    .line 93
    .line 94
    const-string p1, "Authenticating with NEW biometric cipher to encrypt data..."

    .line 95
    .line 96
    invoke-static {v4, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    .line 98
    .line 99
    new-instance v7, Lx0;

    .line 100
    .line 101
    const/4 v12, 0x7

    .line 102
    move-object v8, p0

    .line 103
    invoke-direct/range {v7 .. v12}, Lx0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v5, v9, v7}, Le60;->a(Ljavax/crypto/Cipher;Lb51;)V

    .line 107
    .line 108
    .line 109
    goto :goto_2

    .line 110
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    .line 111
    .line 112
    const-string p1, "Failed to get current biometric cipher"

    .line 113
    .line 114
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 118
    :goto_1
    const-string p1, "Failed after first authentication"

    .line 119
    .line 120
    invoke-static {v4, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 121
    .line 122
    .line 123
    invoke-virtual {v1, p0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 124
    .line 125
    .line 126
    :goto_2
    return-void

    .line 127
    :pswitch_0
    move-object v8, p0

    .line 128
    invoke-static {p1}, Lf0;->w(Ljava/lang/Object;)V

    .line 129
    .line 130
    .line 131
    iget-object p0, v8, Ld60;->Z:Ldk0;

    .line 132
    .line 133
    :try_start_1
    const-string p1, "Step 2/7: Decrypting all data from _BACKUP with saved biometric cipher..."

    .line 134
    .line 135
    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 136
    .line 137
    .line 138
    iget-object p1, v5, Le60;->e:Lec1;

    .line 139
    .line 140
    iget-object v0, v5, Le60;->b:Landroid/content/Context;

    .line 141
    .line 142
    invoke-virtual {p1, v0, v3}, Lec1;->f(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 143
    .line 144
    .line 145
    move-result-object p1

    .line 146
    invoke-virtual {v5, v2, p1}, Le60;->c(Landroid/content/SharedPreferences;Lgc1;)Ljava/util/HashMap;

    .line 147
    .line 148
    .line 149
    move-result-object v3

    .line 150
    const-string v6, "Step 3/7: Initializing current non-biometric cipher..."

    .line 151
    .line 152
    invoke-static {v4, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 153
    .line 154
    .line 155
    iget-object v6, v5, Le60;->e:Lec1;

    .line 156
    .line 157
    const/4 v7, 0x0

    .line 158
    invoke-virtual {v6, v0, v7}, Lec1;->d(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 159
    .line 160
    .line 161
    move-result-object v6

    .line 162
    const-string v9, "Step 4/7: Encrypting all data with current cipher..."

    .line 163
    .line 164
    invoke-static {v4, v9}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 165
    .line 166
    .line 167
    invoke-static {v3, v2, v6}, Le60;->f(Ljava/util/HashMap;Landroid/content/SharedPreferences;Lgc1;)V

    .line 168
    .line 169
    .line 170
    const-string v3, "Step 5/7: Deleting backup after successful re-encryption..."

    .line 171
    .line 172
    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    .line 174
    .line 175
    iget-object v3, v8, Ld60;->Y:Landroid/content/SharedPreferences;

    .line 176
    .line 177
    iget-object v8, v5, Le60;->a:Lf60;

    .line 178
    .line 179
    iget-object v8, v8, Lf60;->c:Ljava/lang/String;

    .line 180
    .line 181
    invoke-static {v2, v3, p0, v8}, Lzf2;->b(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ldk0;Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    const-string v2, "Step 6/7: Updating algorithm markers to current..."

    .line 185
    .line 186
    invoke-static {v4, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 187
    .line 188
    .line 189
    invoke-virtual {v5, p0}, Le60;->x(Ldk0;)V

    .line 190
    .line 191
    .line 192
    const-string p0, "Step 7/7: Deleting old biometric AES key from Android KeyStore..."

    .line 193
    .line 194
    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 195
    .line 196
    .line 197
    iget-object p0, v5, Le60;->e:Lec1;

    .line 198
    .line 199
    invoke-virtual {p0}, Lec1;->a()Z

    .line 200
    .line 201
    .line 202
    move-result p0

    .line 203
    if-eqz p0, :cond_2

    .line 204
    .line 205
    iget-object p0, v5, Le60;->a:Lf60;

    .line 206
    .line 207
    invoke-virtual {p0}, Lf60;->f()Z

    .line 208
    .line 209
    .line 210
    move-result p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    .line 211
    if-eqz p0, :cond_2

    .line 212
    .line 213
    :try_start_2
    iget-object p0, v5, Le60;->e:Lec1;

    .line 214
    .line 215
    invoke-virtual {p0, v0}, Lec1;->e(Landroid/content/Context;)Lsj0;

    .line 216
    .line 217
    .line 218
    move-result-object p0

    .line 219
    invoke-interface {p0}, Lsj0;->q()V

    .line 220
    .line 221
    .line 222
    invoke-virtual {p1, v0}, Lgc1;->b(Landroid/content/Context;)V

    .line 223
    .line 224
    .line 225
    const-string p0, "Old key deleted from KeyStore"

    .line 226
    .line 227
    invoke-static {v4, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 228
    .line 229
    .line 230
    goto :goto_3

    .line 231
    :catch_1
    move-exception v0

    .line 232
    move-object p0, v0

    .line 233
    :try_start_3
    const-string p1, "Failed to delete old key from KeyStore (may not exist)"

    .line 234
    .line 235
    invoke-static {v4, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 236
    .line 237
    .line 238
    goto :goto_3

    .line 239
    :catch_2
    move-exception v0

    .line 240
    move-object p0, v0

    .line 241
    goto :goto_4

    .line 242
    :cond_2
    :goto_3
    iput-object v6, v5, Le60;->d:Lgc1;

    .line 243
    .line 244
    const-string p0, "Biometric\u2192Non-biometric migration WITH BACKUP completed! Data no longer requires biometric authentication."

    .line 245
    .line 246
    invoke-static {v4, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 247
    .line 248
    .line 249
    invoke-virtual {v1, v7}, Lx0;->a(Ljava/lang/Object;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    .line 250
    .line 251
    .line 252
    goto :goto_5

    .line 253
    :goto_4
    const-string p1, "Failed to complete migration after authentication"

    .line 254
    .line 255
    invoke-static {v4, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 256
    .line 257
    .line 258
    invoke-virtual {v1, p0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 259
    .line 260
    .line 261
    :goto_5
    return-void

    .line 262
    nop

    .line 263
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final v(Ljava/lang/Exception;)V
    .locals 2

    .line 1
    iget v0, p0, Ld60;->V:I

    .line 2
    .line 3
    iget-object p0, p0, Ld60;->a0:Lx0;

    .line 4
    .line 5
    const-string v1, "FlutterSecureStorage"

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    const-string v0, "First biometric authentication failed for migration"

    .line 11
    .line 12
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 13
    .line 14
    .line 15
    new-instance v0, Ljava/lang/Exception;

    .line 16
    .line 17
    const-string v1, "Migration cancelled: First biometric authentication failed"

    .line 18
    .line 19
    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {p0, v0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_0
    const-string v0, "Biometric authentication failed for migration"

    .line 27
    .line 28
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 29
    .line 30
    .line 31
    new-instance v0, Ljava/lang/Exception;

    .line 32
    .line 33
    const-string v1, "Migration cancelled: Biometric authentication failed"

    .line 34
    .line 35
    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, v0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    nop

    .line 43
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
