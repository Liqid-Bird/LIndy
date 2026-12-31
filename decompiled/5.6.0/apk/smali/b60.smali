.class public final Lb60;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lb51;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljavax/crypto/Cipher;

.field public final synthetic X:Landroid/content/SharedPreferences;

.field public final synthetic Y:Ldk0;

.field public final synthetic Z:Lx0;

.field public final synthetic a0:Le60;


# direct methods
.method public synthetic constructor <init>(Le60;Ljavax/crypto/Cipher;Landroid/content/SharedPreferences;Ldk0;Lx0;I)V
    .locals 0

    .line 1
    iput p6, p0, Lb60;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lb60;->a0:Le60;

    .line 4
    .line 5
    iput-object p2, p0, Lb60;->W:Ljavax/crypto/Cipher;

    .line 6
    .line 7
    iput-object p3, p0, Lb60;->X:Landroid/content/SharedPreferences;

    .line 8
    .line 9
    iput-object p4, p0, Lb60;->Y:Ldk0;

    .line 10
    .line 11
    iput-object p5, p0, Lb60;->Z:Lx0;

    .line 12
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .locals 9

    .line 1
    iget v0, p0, Lb60;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lb60;->Y:Ldk0;

    .line 4
    .line 5
    const-string v2, "Failed to delete old key from KeyStore (may not exist)"

    .line 6
    .line 7
    const-string v3, "Old key deleted from KeyStore"

    .line 8
    .line 9
    iget-object v4, p0, Lb60;->W:Ljavax/crypto/Cipher;

    .line 10
    .line 11
    iget-object v5, p0, Lb60;->a0:Le60;

    .line 12
    .line 13
    const-string v6, "FlutterSecureStorage"

    .line 14
    .line 15
    iget-object v7, p0, Lb60;->X:Landroid/content/SharedPreferences;

    .line 16
    .line 17
    iget-object v8, p0, Lb60;->Z:Lx0;

    .line 18
    .line 19
    packed-switch v0, :pswitch_data_0

    .line 20
    .line 21
    .line 22
    invoke-static {p1}, Lf0;->w(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    iget-object p0, v5, Le60;->b:Landroid/content/Context;

    .line 26
    .line 27
    :try_start_0
    const-string p1, "Step 2/6: Decrypting all data with saved biometric cipher..."

    .line 28
    .line 29
    invoke-static {v6, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    iget-object p1, v5, Le60;->e:Lec1;

    .line 33
    .line 34
    invoke-virtual {p1, p0, v4}, Lec1;->f(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {v5, v7, p1}, Le60;->b(Landroid/content/SharedPreferences;Lgc1;)Ljava/util/HashMap;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    const-string v4, "Step 3/6: Deleting old biometric AES key from Android KeyStore..."

    .line 43
    .line 44
    invoke-static {v6, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    iget-object v4, v5, Le60;->e:Lec1;

    .line 48
    .line 49
    invoke-virtual {v4}, Lec1;->a()Z

    .line 50
    .line 51
    .line 52
    move-result v4

    .line 53
    if-eqz v4, :cond_0

    .line 54
    .line 55
    iget-object v4, v5, Le60;->a:Lf60;

    .line 56
    .line 57
    invoke-virtual {v4}, Lf60;->f()Z

    .line 58
    .line 59
    .line 60
    move-result v4
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 61
    if-eqz v4, :cond_0

    .line 62
    .line 63
    :try_start_1
    iget-object v4, v5, Le60;->e:Lec1;

    .line 64
    .line 65
    invoke-virtual {v4, p0}, Lec1;->e(Landroid/content/Context;)Lsj0;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    invoke-interface {v4}, Lsj0;->q()V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p1, p0}, Lgc1;->b(Landroid/content/Context;)V

    .line 73
    .line 74
    .line 75
    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 76
    .line 77
    .line 78
    goto :goto_0

    .line 79
    :catch_0
    move-exception p1

    .line 80
    :try_start_2
    invoke-static {v6, v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 81
    .line 82
    .line 83
    goto :goto_0

    .line 84
    :catch_1
    move-exception p0

    .line 85
    goto :goto_1

    .line 86
    :cond_0
    :goto_0
    const-string p1, "Step 4/6: Updating algorithm markers to current..."

    .line 87
    .line 88
    invoke-static {v6, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    invoke-virtual {v5, v1}, Le60;->x(Ldk0;)V

    .line 92
    .line 93
    .line 94
    const-string p1, "Step 5/6: Initializing current non-biometric cipher..."

    .line 95
    .line 96
    invoke-static {v6, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    .line 98
    .line 99
    iget-object p1, v5, Le60;->e:Lec1;

    .line 100
    .line 101
    const/4 v1, 0x0

    .line 102
    invoke-virtual {p1, p0, v1}, Lec1;->d(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 103
    .line 104
    .line 105
    move-result-object p0

    .line 106
    const-string p1, "Step 6/6: Encrypting all data with current cipher..."

    .line 107
    .line 108
    invoke-static {v6, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    .line 110
    .line 111
    invoke-static {v0, v7, p0}, Le60;->f(Ljava/util/HashMap;Landroid/content/SharedPreferences;Lgc1;)V

    .line 112
    .line 113
    .line 114
    iput-object p0, v5, Le60;->d:Lgc1;

    .line 115
    .line 116
    const-string p0, "Biometric\u2192Non-biometric migration completed! Data no longer requires biometric authentication."

    .line 117
    .line 118
    invoke-static {v6, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    .line 120
    .line 121
    invoke-virtual {v8, v1}, Lx0;->a(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 122
    .line 123
    .line 124
    goto :goto_2

    .line 125
    :goto_1
    const-string p1, "Failed to complete migration after authentication"

    .line 126
    .line 127
    invoke-static {v6, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 128
    .line 129
    .line 130
    invoke-virtual {v8, p0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 131
    .line 132
    .line 133
    :goto_2
    return-void

    .line 134
    :pswitch_0
    invoke-static {p1}, Lf0;->w(Ljava/lang/Object;)V

    .line 135
    .line 136
    .line 137
    iget-object p1, v5, Le60;->b:Landroid/content/Context;

    .line 138
    .line 139
    :try_start_3
    const-string v0, "Step 2/7: Decrypting all data with saved biometric cipher..."

    .line 140
    .line 141
    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    .line 143
    .line 144
    iget-object v0, v5, Le60;->e:Lec1;

    .line 145
    .line 146
    invoke-virtual {v0, p1, v4}, Lec1;->f(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 147
    .line 148
    .line 149
    move-result-object v0

    .line 150
    invoke-virtual {v5, v7, v0}, Le60;->b(Landroid/content/SharedPreferences;Lgc1;)Ljava/util/HashMap;

    .line 151
    .line 152
    .line 153
    move-result-object v4

    .line 154
    const-string v7, "Step 3/7: Deleting old biometric AES key from Android KeyStore..."

    .line 155
    .line 156
    invoke-static {v6, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 157
    .line 158
    .line 159
    iget-object v7, v5, Le60;->e:Lec1;

    .line 160
    .line 161
    invoke-virtual {v7}, Lec1;->a()Z

    .line 162
    .line 163
    .line 164
    move-result v7

    .line 165
    if-eqz v7, :cond_1

    .line 166
    .line 167
    iget-object v7, v5, Le60;->a:Lf60;

    .line 168
    .line 169
    invoke-virtual {v7}, Lf60;->f()Z

    .line 170
    .line 171
    .line 172
    move-result v7
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 173
    if-eqz v7, :cond_1

    .line 174
    .line 175
    :try_start_4
    iget-object v7, v5, Le60;->e:Lec1;

    .line 176
    .line 177
    invoke-virtual {v7, p1}, Lec1;->e(Landroid/content/Context;)Lsj0;

    .line 178
    .line 179
    .line 180
    move-result-object v7

    .line 181
    invoke-interface {v7}, Lsj0;->q()V

    .line 182
    .line 183
    .line 184
    invoke-virtual {v0, p1}, Lgc1;->b(Landroid/content/Context;)V

    .line 185
    .line 186
    .line 187
    invoke-static {v6, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 188
    .line 189
    .line 190
    goto :goto_3

    .line 191
    :catch_2
    move-exception v0

    .line 192
    :try_start_5
    invoke-static {v6, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 193
    .line 194
    .line 195
    goto :goto_3

    .line 196
    :catch_3
    move-exception p0

    .line 197
    goto :goto_4

    .line 198
    :cond_1
    :goto_3
    const-string v0, "Step 4/7: Updating algorithm markers to current..."

    .line 199
    .line 200
    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    .line 202
    .line 203
    invoke-virtual {v5, v1}, Le60;->x(Ldk0;)V

    .line 204
    .line 205
    .line 206
    const-string v0, "Step 5/7: Getting current biometric cipher..."

    .line 207
    .line 208
    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    .line 210
    .line 211
    iget-object v0, v5, Le60;->e:Lec1;

    .line 212
    .line 213
    invoke-virtual {v0, p1}, Lec1;->c(Landroid/content/Context;)Lsj0;

    .line 214
    .line 215
    .line 216
    move-result-object v0

    .line 217
    invoke-interface {v0, p1}, Lsj0;->i(Landroid/content/Context;)Ljavax/crypto/Cipher;

    .line 218
    .line 219
    .line 220
    move-result-object p1

    .line 221
    if-eqz p1, :cond_2

    .line 222
    .line 223
    const-string v0, "Authenticating with NEW biometric cipher to encrypt data..."

    .line 224
    .line 225
    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    .line 227
    .line 228
    new-instance v0, Lo4;

    .line 229
    .line 230
    invoke-direct {v0, p0, p1, v4}, Lo4;-><init>(Lb60;Ljavax/crypto/Cipher;Ljava/util/HashMap;)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {v5, p1, v0}, Le60;->a(Ljavax/crypto/Cipher;Lb51;)V

    .line 234
    .line 235
    .line 236
    goto :goto_5

    .line 237
    :cond_2
    new-instance p0, Ljava/lang/Exception;

    .line 238
    .line 239
    const-string p1, "Failed to get current biometric cipher"

    .line 240
    .line 241
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    throw p0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_3

    .line 245
    :goto_4
    const-string p1, "Failed after first authentication"

    .line 246
    .line 247
    invoke-static {v6, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 248
    .line 249
    .line 250
    invoke-virtual {v8, p0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 251
    .line 252
    .line 253
    :goto_5
    return-void

    .line 254
    nop

    .line 255
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final v(Ljava/lang/Exception;)V
    .locals 2

    .line 1
    iget v0, p0, Lb60;->V:I

    .line 2
    .line 3
    iget-object p0, p0, Lb60;->Z:Lx0;

    .line 4
    .line 5
    const-string v1, "FlutterSecureStorage"

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    const-string v0, "Biometric authentication failed for migration"

    .line 11
    .line 12
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 13
    .line 14
    .line 15
    new-instance v0, Ljava/lang/Exception;

    .line 16
    .line 17
    const-string v1, "Migration cancelled: Biometric authentication failed"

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
    const-string v0, "First biometric authentication failed for migration"

    .line 27
    .line 28
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 29
    .line 30
    .line 31
    new-instance v0, Ljava/lang/Exception;

    .line 32
    .line 33
    const-string v1, "Migration cancelled: First biometric authentication failed"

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
