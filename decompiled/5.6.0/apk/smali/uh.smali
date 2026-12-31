.class public final Luh;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lb51;


# instance fields
.field public final V:Ljava/lang/Object;

.field public final W:Ljava/lang/Object;

.field public final X:Ljava/lang/Object;

.field public final Y:Ljava/lang/Object;

.field public final Z:Ljava/lang/Object;

.field public final a0:Ljava/lang/Object;

.field public final b0:Ljava/lang/Object;

.field public final c0:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lao;Lbd;Lyc;Ldd;Lff1;Leg;Log1;)V
    .locals 0

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-virtual {p7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Luh;->V:Ljava/lang/Object;

    .line 20
    .line 21
    iput-object p2, p0, Luh;->W:Ljava/lang/Object;

    .line 22
    .line 23
    iput-object p3, p0, Luh;->X:Ljava/lang/Object;

    .line 24
    .line 25
    iput-object p4, p0, Luh;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    iput-object p5, p0, Luh;->Z:Ljava/lang/Object;

    .line 28
    .line 29
    iput-object p6, p0, Luh;->a0:Ljava/lang/Object;

    .line 30
    .line 31
    iput-object p7, p0, Luh;->b0:Ljava/lang/Object;

    .line 32
    .line 33
    new-instance p1, Lzm;

    .line 34
    .line 35
    invoke-direct {p1}, Lzm;-><init>()V

    .line 36
    .line 37
    .line 38
    iput-object p1, p0, Luh;->c0:Ljava/lang/Object;

    .line 39
    .line 40
    return-void
.end method

.method public constructor <init>(Le60;Ljavax/crypto/Cipher;Ljava/util/HashMap;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ldk0;Lgc1;Lx0;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Luh;->c0:Ljava/lang/Object;

    iput-object p2, p0, Luh;->V:Ljava/lang/Object;

    iput-object p3, p0, Luh;->W:Ljava/lang/Object;

    iput-object p4, p0, Luh;->X:Ljava/lang/Object;

    iput-object p5, p0, Luh;->Y:Ljava/lang/Object;

    iput-object p6, p0, Luh;->Z:Ljava/lang/Object;

    iput-object p7, p0, Luh;->a0:Ljava/lang/Object;

    iput-object p8, p0, Luh;->b0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 8

    .line 1
    invoke-static {p1}, Lf0;->w(Ljava/lang/Object;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Luh;->b0:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast p1, Lx0;

    .line 7
    .line 8
    iget-object v0, p0, Luh;->Z:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Ldk0;

    .line 11
    .line 12
    iget-object v1, p0, Luh;->X:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v1, Landroid/content/SharedPreferences;

    .line 15
    .line 16
    iget-object v2, p0, Luh;->c0:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v2, Le60;

    .line 19
    .line 20
    const-string v3, "FlutterSecureStorage"

    .line 21
    .line 22
    :try_start_0
    const-string v4, "Step 3/7: Initializing current biometric cipher..."

    .line 23
    .line 24
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    iget-object v4, v2, Le60;->e:Lec1;

    .line 28
    .line 29
    iget-object v5, v2, Le60;->b:Landroid/content/Context;

    .line 30
    .line 31
    iget-object v6, p0, Luh;->V:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v6, Ljavax/crypto/Cipher;

    .line 34
    .line 35
    invoke-virtual {v4, v5, v6}, Lec1;->d(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    const-string v6, "Step 4/7: Encrypting all data with current biometric cipher..."

    .line 40
    .line 41
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 42
    .line 43
    .line 44
    iget-object v6, p0, Luh;->W:Ljava/lang/Object;

    .line 45
    .line 46
    check-cast v6, Ljava/util/HashMap;

    .line 47
    .line 48
    invoke-static {v6, v1, v4}, Le60;->f(Ljava/util/HashMap;Landroid/content/SharedPreferences;Lgc1;)V

    .line 49
    .line 50
    .line 51
    const-string v6, "Step 5/7: Deleting backup after successful re-encryption..."

    .line 52
    .line 53
    invoke-static {v3, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    iget-object v6, p0, Luh;->Y:Ljava/lang/Object;

    .line 57
    .line 58
    check-cast v6, Landroid/content/SharedPreferences;

    .line 59
    .line 60
    iget-object v7, v2, Le60;->a:Lf60;

    .line 61
    .line 62
    iget-object v7, v7, Lf60;->c:Ljava/lang/String;

    .line 63
    .line 64
    invoke-static {v1, v6, v0, v7}, Lzf2;->b(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ldk0;Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    const-string v1, "Step 6/7: Updating algorithm markers to current..."

    .line 68
    .line 69
    invoke-static {v3, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    .line 71
    .line 72
    invoke-virtual {v2, v0}, Le60;->x(Ldk0;)V

    .line 73
    .line 74
    .line 75
    const-string v0, "Step 7/7: Deleting old RSA key from Android KeyStore..."

    .line 76
    .line 77
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 78
    .line 79
    .line 80
    iget-object v0, v2, Le60;->e:Lec1;

    .line 81
    .line 82
    invoke-virtual {v0}, Lec1;->a()Z

    .line 83
    .line 84
    .line 85
    move-result v0

    .line 86
    if-eqz v0, :cond_0

    .line 87
    .line 88
    iget-object v0, v2, Le60;->a:Lf60;

    .line 89
    .line 90
    invoke-virtual {v0}, Lf60;->f()Z

    .line 91
    .line 92
    .line 93
    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 94
    if-eqz v0, :cond_0

    .line 95
    .line 96
    :try_start_1
    iget-object v0, v2, Le60;->e:Lec1;

    .line 97
    .line 98
    invoke-virtual {v0, v5}, Lec1;->e(Landroid/content/Context;)Lsj0;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-interface {v0}, Lsj0;->q()V

    .line 103
    .line 104
    .line 105
    iget-object p0, p0, Luh;->a0:Ljava/lang/Object;

    .line 106
    .line 107
    check-cast p0, Lgc1;

    .line 108
    .line 109
    invoke-virtual {p0, v5}, Lgc1;->b(Landroid/content/Context;)V

    .line 110
    .line 111
    .line 112
    const-string p0, "Old key deleted from KeyStore"

    .line 113
    .line 114
    invoke-static {v3, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 115
    .line 116
    .line 117
    goto :goto_0

    .line 118
    :catch_0
    move-exception p0

    .line 119
    :try_start_2
    const-string v0, "Failed to delete old key from KeyStore (may not exist)"

    .line 120
    .line 121
    invoke-static {v3, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    .line 123
    .line 124
    goto :goto_0

    .line 125
    :catch_1
    move-exception p0

    .line 126
    goto :goto_1

    .line 127
    :cond_0
    :goto_0
    iput-object v4, v2, Le60;->d:Lgc1;

    .line 128
    .line 129
    const-string p0, "Non-biometric\u2192Biometric migration WITH BACKUP completed! Data now requires biometric authentication."

    .line 130
    .line 131
    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 132
    .line 133
    .line 134
    const/4 p0, 0x0

    .line 135
    invoke-virtual {p1, p0}, Lx0;->a(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 136
    .line 137
    .line 138
    goto :goto_2

    .line 139
    :goto_1
    const-string v0, "Failed to complete migration after authentication"

    .line 140
    .line 141
    invoke-static {v3, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 142
    .line 143
    .line 144
    invoke-virtual {p1, p0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 145
    .line 146
    .line 147
    :goto_2
    return-void
.end method

.method public b(Ljava/lang/String;IJLwc;Lu5;Lap;)Ljava/lang/Object;
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p7

    .line 6
    .line 7
    instance-of v3, v2, Loh;

    .line 8
    .line 9
    if-eqz v3, :cond_0

    .line 10
    .line 11
    move-object v3, v2

    .line 12
    check-cast v3, Loh;

    .line 13
    .line 14
    iget v4, v3, Loh;->f0:I

    .line 15
    .line 16
    const/high16 v5, -0x80000000

    .line 17
    .line 18
    and-int v6, v4, v5

    .line 19
    .line 20
    if-eqz v6, :cond_0

    .line 21
    .line 22
    sub-int/2addr v4, v5

    .line 23
    iput v4, v3, Loh;->f0:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    new-instance v3, Loh;

    .line 27
    .line 28
    invoke-direct {v3, v0, v2}, Loh;-><init>(Luh;Lap;)V

    .line 29
    .line 30
    .line 31
    :goto_0
    iget-object v2, v3, Loh;->d0:Ljava/lang/Object;

    .line 32
    .line 33
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    iget v5, v3, Loh;->f0:I

    .line 38
    .line 39
    const/4 v6, 0x2

    .line 40
    const/4 v7, 0x1

    .line 41
    const/4 v8, 0x0

    .line 42
    if-eqz v5, :cond_3

    .line 43
    .line 44
    if-eq v5, v7, :cond_2

    .line 45
    .line 46
    if-ne v5, v6, :cond_1

    .line 47
    .line 48
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    return-object v2

    .line 52
    :cond_1
    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 53
    .line 54
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    return-object v8

    .line 58
    :cond_2
    iget-wide v9, v3, Loh;->c0:J

    .line 59
    .line 60
    iget v1, v3, Loh;->b0:I

    .line 61
    .line 62
    iget-object v5, v3, Loh;->a0:Lu5;

    .line 63
    .line 64
    iget-object v11, v3, Loh;->Z:Lwc;

    .line 65
    .line 66
    iget-object v12, v3, Loh;->Y:Ljava/lang/String;

    .line 67
    .line 68
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 69
    .line 70
    .line 71
    move-object/from16 v20, v5

    .line 72
    .line 73
    move-wide v13, v9

    .line 74
    move-object/from16 v17, v11

    .line 75
    .line 76
    move-object v10, v12

    .line 77
    move v12, v1

    .line 78
    goto :goto_2

    .line 79
    :cond_3
    invoke-static {v2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    iget-object v2, v0, Luh;->W:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast v2, Lbd;

    .line 85
    .line 86
    iput-object v1, v3, Loh;->Y:Ljava/lang/String;

    .line 87
    .line 88
    move-object/from16 v5, p5

    .line 89
    .line 90
    iput-object v5, v3, Loh;->Z:Lwc;

    .line 91
    .line 92
    move-object/from16 v9, p6

    .line 93
    .line 94
    iput-object v9, v3, Loh;->a0:Lu5;

    .line 95
    .line 96
    move/from16 v10, p2

    .line 97
    .line 98
    iput v10, v3, Loh;->b0:I

    .line 99
    .line 100
    move-wide/from16 v11, p3

    .line 101
    .line 102
    iput-wide v11, v3, Loh;->c0:J

    .line 103
    .line 104
    iput v7, v3, Loh;->f0:I

    .line 105
    .line 106
    iget-object v13, v2, Lbd;->f:Landroid/util/ArrayMap;

    .line 107
    .line 108
    monitor-enter v13

    .line 109
    :try_start_0
    iget-object v14, v2, Lbd;->f:Landroid/util/ArrayMap;

    .line 110
    .line 111
    invoke-virtual {v14, v1}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    move-result-object v14

    .line 115
    check-cast v14, Lcg;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 116
    .line 117
    if-eqz v14, :cond_4

    .line 118
    .line 119
    monitor-exit v13

    .line 120
    move-object v2, v14

    .line 121
    goto :goto_1

    .line 122
    :cond_4
    :try_start_1
    sget-object v14, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    .line 124
    monitor-exit v13

    .line 125
    iget-object v13, v2, Lbd;->b:Log1;

    .line 126
    .line 127
    iget-object v13, v13, Log1;->d:Lr00;

    .line 128
    .line 129
    new-instance v14, Lt5;

    .line 130
    .line 131
    const/4 v15, 0x3

    .line 132
    invoke-direct {v14, v2, v1, v8, v15}, Lt5;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 133
    .line 134
    .line 135
    invoke-static {v13, v14, v3}, Liw1;->c(Lkp;Lz90;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v2

    .line 139
    :goto_1
    if-ne v2, v4, :cond_5

    .line 140
    .line 141
    goto :goto_3

    .line 142
    :cond_5
    move-object/from16 v17, v5

    .line 143
    .line 144
    move-object/from16 v20, v9

    .line 145
    .line 146
    move-wide v13, v11

    .line 147
    move v12, v10

    .line 148
    move-object v10, v1

    .line 149
    :goto_2
    move-object v11, v2

    .line 150
    check-cast v11, Lcg;

    .line 151
    .line 152
    new-instance v9, Lo2;

    .line 153
    .line 154
    iget-object v1, v0, Luh;->Z:Ljava/lang/Object;

    .line 155
    .line 156
    move-object v15, v1

    .line 157
    check-cast v15, Lff1;

    .line 158
    .line 159
    iget-object v1, v0, Luh;->X:Ljava/lang/Object;

    .line 160
    .line 161
    move-object/from16 v16, v1

    .line 162
    .line 163
    check-cast v16, Lyc;

    .line 164
    .line 165
    iget-object v1, v0, Luh;->Y:Ljava/lang/Object;

    .line 166
    .line 167
    move-object/from16 v18, v1

    .line 168
    .line 169
    check-cast v18, Ldd;

    .line 170
    .line 171
    iget-object v1, v0, Luh;->b0:Ljava/lang/Object;

    .line 172
    .line 173
    move-object/from16 v19, v1

    .line 174
    .line 175
    check-cast v19, Log1;

    .line 176
    .line 177
    iget-object v1, v0, Luh;->a0:Ljava/lang/Object;

    .line 178
    .line 179
    check-cast v1, Leg;

    .line 180
    .line 181
    iget-object v2, v1, Leg;->a:Landroid/hardware/camera2/CameraDevice$StateCallback;

    .line 182
    .line 183
    iget-object v1, v1, Leg;->b:Lao;

    .line 184
    .line 185
    move-object/from16 v22, v1

    .line 186
    .line 187
    move-object/from16 v21, v2

    .line 188
    .line 189
    invoke-direct/range {v9 .. v22}, Lo2;-><init>(Ljava/lang/String;Lcg;IJLff1;Lyc;Lwc;Ldd;Log1;Lu5;Landroid/hardware/camera2/CameraDevice$StateCallback;Lao;)V

    .line 190
    .line 191
    .line 192
    new-instance v1, Lth;

    .line 193
    .line 194
    invoke-direct {v1, v0, v10, v9, v8}, Lth;-><init>(Luh;Ljava/lang/String;Lo2;Lkotlin/coroutines/Continuation;)V

    .line 195
    .line 196
    .line 197
    iput-object v8, v3, Loh;->Y:Ljava/lang/String;

    .line 198
    .line 199
    iput-object v8, v3, Loh;->Z:Lwc;

    .line 200
    .line 201
    iput-object v8, v3, Loh;->a0:Lu5;

    .line 202
    .line 203
    iput v6, v3, Loh;->f0:I

    .line 204
    .line 205
    new-instance v0, Lnd1;

    .line 206
    .line 207
    invoke-interface {v3}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 208
    .line 209
    .line 210
    move-result-object v2

    .line 211
    invoke-direct {v0, v2, v3}, Ln41;-><init>(Lkp;Lkotlin/coroutines/Continuation;)V

    .line 212
    .line 213
    .line 214
    invoke-static {v0, v7, v0, v1}, Lvh2;->a(Ln41;ZLn41;Lz90;)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    if-ne v0, v4, :cond_6

    .line 222
    .line 223
    :goto_3
    return-object v4

    .line 224
    :cond_6
    return-object v0

    .line 225
    :catchall_0
    move-exception v0

    .line 226
    monitor-exit v13

    .line 227
    throw v0
.end method

.method public v(Ljava/lang/Exception;)V
    .locals 2

    .line 1
    const-string v0, "FlutterSecureStorage"

    .line 2
    .line 3
    const-string v1, "Biometric authentication failed for migration"

    .line 4
    .line 5
    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Luh;->b0:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lx0;

    .line 11
    .line 12
    new-instance v0, Ljava/lang/Exception;

    .line 13
    .line 14
    const-string v1, "Migration cancelled: Biometric authentication failed"

    .line 15
    .line 16
    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method
