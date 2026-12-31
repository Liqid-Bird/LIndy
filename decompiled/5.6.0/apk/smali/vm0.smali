.class public abstract Lvm0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Landroid/os/Handler;

.field public static b:Lv40;

.field public static c:Lj90;

.field public static final d:Ltg;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Landroid/os/Handler;

    .line 2
    .line 3
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lvm0;->a:Landroid/os/Handler;

    .line 11
    .line 12
    new-instance v0, Ltg;

    .line 13
    .line 14
    const/4 v1, 0x5

    .line 15
    invoke-direct {v0, v1}, Ltg;-><init>(I)V

    .line 16
    .line 17
    .line 18
    sput-object v0, Lvm0;->d:Ltg;

    .line 19
    .line 20
    return-void
.end method

.method public static a(Landroid/content/Context;ZLj90;)V
    .locals 13

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object v0, Lvm0;->b:Lv40;

    .line 5
    .line 6
    if-nez v0, :cond_9

    .line 7
    .line 8
    const-string v0, "lindy_bg"

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    const-string v3, "enabled"

    .line 16
    .line 17
    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    const/4 v4, 0x5

    .line 22
    const-wide/32 v5, 0xea60

    .line 23
    .line 24
    .line 25
    const-string v7, "planAt"

    .line 26
    .line 27
    const-string v8, "planPush"

    .line 28
    .line 29
    if-eqz v3, :cond_6

    .line 30
    .line 31
    invoke-interface {v2, v8, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    if-eqz v3, :cond_6

    .line 36
    .line 37
    const-class v3, Landroid/app/NotificationManager;

    .line 38
    .line 39
    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v3

    .line 43
    check-cast v3, Landroid/app/NotificationManager;

    .line 44
    .line 45
    if-nez v3, :cond_0

    .line 46
    .line 47
    move v3, v1

    .line 48
    goto :goto_0

    .line 49
    :cond_0
    invoke-virtual {v3}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    :goto_0
    if-nez v3, :cond_1

    .line 54
    .line 55
    goto :goto_3

    .line 56
    :cond_1
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    const/16 v9, 0xb

    .line 61
    .line 62
    invoke-virtual {v3, v9}, Ljava/util/Calendar;->get(I)I

    .line 63
    .line 64
    .line 65
    move-result v9

    .line 66
    if-lt v9, v4, :cond_6

    .line 67
    .line 68
    const/16 v10, 0x16

    .line 69
    .line 70
    if-lt v9, v10, :cond_2

    .line 71
    .line 72
    goto :goto_3

    .line 73
    :cond_2
    const/4 v10, 0x7

    .line 74
    invoke-virtual {v3, v10}, Ljava/util/Calendar;->get(I)I

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    if-eq v3, v10, :cond_3

    .line 79
    .line 80
    const/4 v10, 0x1

    .line 81
    if-eq v3, v10, :cond_3

    .line 82
    .line 83
    const/4 v3, 0x6

    .line 84
    if-gt v3, v9, :cond_3

    .line 85
    .line 86
    const/16 v3, 0x11

    .line 87
    .line 88
    if-ge v9, v3, :cond_3

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_3
    move v10, v1

    .line 92
    :goto_1
    const-string v3, "planFree"

    .line 93
    .line 94
    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    if-eqz v3, :cond_4

    .line 99
    .line 100
    const/16 v3, 0x168

    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_4
    if-eqz v10, :cond_5

    .line 104
    .line 105
    const/16 v3, 0xd

    .line 106
    .line 107
    goto :goto_2

    .line 108
    :cond_5
    const/16 v3, 0x37

    .line 109
    .line 110
    :goto_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 111
    .line 112
    .line 113
    move-result-wide v9

    .line 114
    const-wide/16 v11, 0x0

    .line 115
    .line 116
    invoke-interface {v2, v7, v11, v12}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 117
    .line 118
    .line 119
    move-result-wide v11

    .line 120
    sub-long/2addr v9, v11

    .line 121
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    .line 122
    .line 123
    .line 124
    move-result-wide v9

    .line 125
    int-to-long v2, v3

    .line 126
    mul-long/2addr v2, v5

    .line 127
    cmp-long v2, v9, v2

    .line 128
    .line 129
    if-ltz v2, :cond_6

    .line 130
    .line 131
    goto :goto_4

    .line 132
    :cond_6
    :goto_3
    if-eqz p1, :cond_9

    .line 133
    .line 134
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 135
    .line 136
    .line 137
    move-result-object p1

    .line 138
    invoke-interface {p1, v8, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 139
    .line 140
    .line 141
    move-result p1

    .line 142
    if-nez p1, :cond_7

    .line 143
    .line 144
    goto/16 :goto_5

    .line 145
    .line 146
    :cond_7
    :goto_4
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 147
    .line 148
    .line 149
    move-result-object p1

    .line 150
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 151
    .line 152
    .line 153
    move-result-object v0

    .line 154
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 155
    .line 156
    .line 157
    move-result-wide v1

    .line 158
    invoke-interface {v0, v7, v1, v2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 163
    .line 164
    .line 165
    sput-object p2, Lvm0;->c:Lj90;

    .line 166
    .line 167
    :try_start_0
    new-instance v7, Lv40;

    .line 168
    .line 169
    new-instance v10, Llw0;

    .line 170
    .line 171
    invoke-direct {v10}, Llw0;-><init>()V

    .line 172
    .line 173
    .line 174
    const/4 v12, 0x0

    .line 175
    const/4 v9, 0x0

    .line 176
    const/4 v11, 0x1

    .line 177
    move-object v8, p0

    .line 178
    invoke-direct/range {v7 .. v12}, Lv40;-><init>(Landroid/content/Context;Lio/flutter/embedding/engine/FlutterJNI;Llw0;ZZ)V

    .line 179
    .line 180
    .line 181
    iget-object p0, v7, Lv40;->c:Llt;

    .line 182
    .line 183
    sput-object v7, Lvm0;->b:Lv40;

    .line 184
    .line 185
    new-instance p2, Lx0;

    .line 186
    .line 187
    iget-object v0, p0, Llt;->Z:Lv21;

    .line 188
    .line 189
    const-string v1, "lindy/plan"

    .line 190
    .line 191
    invoke-direct {p2, v0, v1}, Lx0;-><init>(Lu9;Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    new-instance v0, Lwj;

    .line 195
    .line 196
    invoke-direct {v0, v4, p1, v8}, Lwj;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 197
    .line 198
    .line 199
    invoke-virtual {p2, v0}, Lx0;->E(Lnq0;)V

    .line 200
    .line 201
    .line 202
    sget-object p2, Lvm0;->a:Landroid/os/Handler;

    .line 203
    .line 204
    sget-object v0, Lvm0;->d:Ltg;

    .line 205
    .line 206
    invoke-virtual {p2, v0, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 207
    .line 208
    .line 209
    invoke-static {}, Lo4;->t()Lo4;

    .line 210
    .line 211
    .line 212
    move-result-object p2

    .line 213
    iget-object p2, p2, Lo4;->W:Ljava/lang/Object;

    .line 214
    .line 215
    check-cast p2, Lp50;

    .line 216
    .line 217
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 218
    .line 219
    .line 220
    new-instance v0, Lkt;

    .line 221
    .line 222
    iget-object p2, p2, Lp50;->e:Lo4;

    .line 223
    .line 224
    iget-object p2, p2, Lo4;->X:Ljava/lang/Object;

    .line 225
    .line 226
    check-cast p2, Ljava/lang/String;

    .line 227
    .line 228
    const-string v1, "planCheckMain"

    .line 229
    .line 230
    invoke-direct {v0, p2, v1}, Lkt;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    const/4 p2, 0x0

    .line 234
    invoke-virtual {p0, v0, p2}, Llt;->a(Lkt;Ljava/util/List;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 235
    .line 236
    .line 237
    return-void

    .line 238
    :catch_0
    move-exception v0

    .line 239
    move-object p0, v0

    .line 240
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 241
    .line 242
    .line 243
    move-result-object p1

    .line 244
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object p2

    .line 248
    if-nez p2, :cond_8

    .line 249
    .line 250
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 251
    .line 252
    .line 253
    move-result-object p0

    .line 254
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object p2

    .line 258
    :cond_8
    const-string p0, "planError"

    .line 259
    .line 260
    invoke-interface {p1, p0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 261
    .line 262
    .line 263
    move-result-object p0

    .line 264
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 265
    .line 266
    .line 267
    invoke-static {}, Lvm0;->b()V

    .line 268
    .line 269
    .line 270
    return-void

    .line 271
    :cond_9
    :goto_5
    invoke-interface {p2}, Lj90;->a()Ljava/lang/Object;

    .line 272
    .line 273
    .line 274
    return-void
.end method

.method public static b()V
    .locals 2

    .line 1
    sget-object v0, Lvm0;->a:Landroid/os/Handler;

    .line 2
    .line 3
    sget-object v1, Lvm0;->d:Ltg;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 6
    .line 7
    .line 8
    sget-object v0, Lvm0;->b:Lv40;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0}, Lv40;->a()V

    .line 13
    .line 14
    .line 15
    :cond_0
    const/4 v0, 0x0

    .line 16
    sput-object v0, Lvm0;->b:Lv40;

    .line 17
    .line 18
    sget-object v1, Lvm0;->c:Lj90;

    .line 19
    .line 20
    sput-object v0, Lvm0;->c:Lj90;

    .line 21
    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-interface {v1}, Lj90;->a()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    :cond_1
    return-void
.end method
