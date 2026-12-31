.class public final synthetic Lxe;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lj90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Landroid/content/Context;

.field public final synthetic X:Lc7;

.field public final synthetic Y:Ljava/lang/Object;

.field public final synthetic Z:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;Lc7;Lye;Lao;)V
    .locals 1

    .line 16
    const/4 v0, 0x0

    iput v0, p0, Lxe;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lxe;->W:Landroid/content/Context;

    iput-object p2, p0, Lxe;->X:Lc7;

    iput-object p3, p0, Lxe;->Y:Ljava/lang/Object;

    iput-object p4, p0, Lxe;->Z:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lze;Landroid/content/Context;Lc7;Lzx;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Lxe;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lxe;->Y:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lxe;->W:Landroid/content/Context;

    .line 10
    .line 11
    iput-object p3, p0, Lxe;->X:Lc7;

    .line 12
    .line 13
    iput-object p4, p0, Lxe;->Z:Ljava/lang/Object;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 15

    .line 1
    iget v0, p0, Lxe;->V:I

    .line 2
    .line 3
    const-wide v1, 0x412e848000000000L    # 1000000.0

    .line 4
    .line 5
    .line 6
    .line 7
    .line 8
    const/4 v3, 0x1

    .line 9
    const/4 v4, 0x0

    .line 10
    const-string v5, "%.3f ms"

    .line 11
    .line 12
    const-string v6, "CXCP"

    .line 13
    .line 14
    iget-object v7, p0, Lxe;->Z:Ljava/lang/Object;

    .line 15
    .line 16
    iget-object v8, p0, Lxe;->X:Lc7;

    .line 17
    .line 18
    iget-object v9, p0, Lxe;->W:Landroid/content/Context;

    .line 19
    .line 20
    iget-object p0, p0, Lxe;->Y:Ljava/lang/Object;

    .line 21
    .line 22
    packed-switch v0, :pswitch_data_0

    .line 23
    .line 24
    .line 25
    check-cast p0, Lze;

    .line 26
    .line 27
    check-cast v7, Lzx;

    .line 28
    .line 29
    const-string v0, "Created CameraPipe in "

    .line 30
    .line 31
    const-string v10, "Create CameraPipe"

    .line 32
    .line 33
    :try_start_0
    invoke-static {v10}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 37
    .line 38
    .line 39
    move-result-wide v10

    .line 40
    new-instance v12, Lfg;

    .line 41
    .line 42
    invoke-static {v9}, Lzo;->a(Landroid/content/Context;)Landroid/content/Context;

    .line 43
    .line 44
    .line 45
    move-result-object v9

    .line 46
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    new-instance v13, Lhg;

    .line 50
    .line 51
    iget-object v8, v8, Lc7;->a:Ljava/util/concurrent/Executor;

    .line 52
    .line 53
    new-instance v14, Lt51;

    .line 54
    .line 55
    invoke-direct {v14, v8}, Lt51;-><init>(Ljava/util/concurrent/Executor;)V

    .line 56
    .line 57
    .line 58
    const/16 v8, 0x77

    .line 59
    .line 60
    invoke-direct {v13, v14, v8}, Lhg;-><init>(Lt51;I)V

    .line 61
    .line 62
    .line 63
    new-instance v8, Leg;

    .line 64
    .line 65
    iget-object p0, p0, Lze;->a:Lao;

    .line 66
    .line 67
    iget-object v14, p0, Lao;->W:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v14, Lag;

    .line 70
    .line 71
    iget-object p0, p0, Lao;->X:Ljava/lang/Object;

    .line 72
    .line 73
    check-cast p0, Lao;

    .line 74
    .line 75
    invoke-direct {v8, v14, p0, v7}, Leg;-><init>(Landroid/hardware/camera2/CameraDevice$StateCallback;Lao;Lzx;)V

    .line 76
    .line 77
    .line 78
    invoke-direct {v12, v9, v13, v8}, Lfg;-><init>(Landroid/content/Context;Lhg;Leg;)V

    .line 79
    .line 80
    .line 81
    invoke-static {v12}, Llg;->a(Lfg;)Ljg;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-static {v6}, Lnf2;->e(Ljava/lang/String;)Z

    .line 86
    .line 87
    .line 88
    move-result v7

    .line 89
    if-eqz v7, :cond_0

    .line 90
    .line 91
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 92
    .line 93
    .line 94
    move-result-wide v7

    .line 95
    sub-long/2addr v7, v10

    .line 96
    long-to-double v7, v7

    .line 97
    div-double/2addr v7, v1

    .line 98
    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    filled-new-array {v1}, [Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-static {v1, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    invoke-static {v4, v5, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v1

    .line 114
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object v0

    .line 118
    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    .line 120
    .line 121
    :cond_0
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 122
    .line 123
    .line 124
    return-object p0

    .line 125
    :catchall_0
    move-exception p0

    .line 126
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 127
    .line 128
    .line 129
    throw p0

    .line 130
    :pswitch_0
    check-cast p0, Lye;

    .line 131
    .line 132
    check-cast v7, Lao;

    .line 133
    .line 134
    const-string v0, "CameraFactoryAdapter#appComponent"

    .line 135
    .line 136
    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 140
    .line 141
    .line 142
    move-result-wide v10

    .line 143
    new-instance v0, Lb4;

    .line 144
    .line 145
    iget-object v12, p0, Lye;->a:Lcf1;

    .line 146
    .line 147
    invoke-virtual {v12}, Lcf1;->getValue()Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v12

    .line 151
    check-cast v12, Ljg;

    .line 152
    .line 153
    iget-object v13, p0, Lye;->e:Lne;

    .line 154
    .line 155
    iget-object p0, p0, Lye;->d:Lbj;

    .line 156
    .line 157
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    .line 159
    .line 160
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 164
    .line 165
    .line 166
    iput-object v9, v0, Lb4;->V:Ljava/lang/Object;

    .line 167
    .line 168
    iput-object v8, v0, Lb4;->W:Ljava/lang/Object;

    .line 169
    .line 170
    iput-object v12, v0, Lb4;->X:Ljava/lang/Object;

    .line 171
    .line 172
    iput-object v7, v0, Lb4;->Y:Ljava/lang/Object;

    .line 173
    .line 174
    iput-object v13, v0, Lb4;->Z:Ljava/lang/Object;

    .line 175
    .line 176
    iput-object p0, v0, Lb4;->a0:Ljava/lang/Object;

    .line 177
    .line 178
    new-instance p0, Lzs;

    .line 179
    .line 180
    invoke-direct {p0, v0}, Lzs;-><init>(Lb4;)V

    .line 181
    .line 182
    .line 183
    invoke-static {v6}, Lnf2;->e(Ljava/lang/String;)Z

    .line 184
    .line 185
    .line 186
    move-result v0

    .line 187
    if-eqz v0, :cond_1

    .line 188
    .line 189
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 190
    .line 191
    .line 192
    move-result-wide v7

    .line 193
    sub-long/2addr v7, v10

    .line 194
    long-to-double v7, v7

    .line 195
    div-double/2addr v7, v1

    .line 196
    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 197
    .line 198
    .line 199
    move-result-object v0

    .line 200
    filled-new-array {v0}, [Ljava/lang/Object;

    .line 201
    .line 202
    .line 203
    move-result-object v0

    .line 204
    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 205
    .line 206
    .line 207
    move-result-object v0

    .line 208
    invoke-static {v4, v5, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object v0

    .line 212
    const-string v1, "Created CameraFactoryAdapter in "

    .line 213
    .line 214
    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    invoke-static {v6, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    .line 220
    .line 221
    :cond_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 222
    .line 223
    .line 224
    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
