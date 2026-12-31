.class public abstract Luo;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static A(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    invoke-static {p0}, Luo;->y(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "on"

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const-string v1, "briefOn"

    .line 17
    .line 18
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 19
    .line 20
    .line 21
    const-string v0, "min"

    .line 22
    .line 23
    const/16 v1, 0x186

    .line 24
    .line 25
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    const-string v1, "briefMin"

    .line 30
    .line 31
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 32
    .line 33
    .line 34
    const-string v0, "days"

    .line 35
    .line 36
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    if-eqz v1, :cond_1

    .line 41
    .line 42
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    if-nez p1, :cond_0

    .line 47
    .line 48
    new-instance p1, Lorg/json/JSONObject;

    .line 49
    .line 50
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 51
    .line 52
    .line 53
    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    const-string v0, "briefDays"

    .line 58
    .line 59
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 60
    .line 61
    .line 62
    const-string p1, "briefSync"

    .line 63
    .line 64
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 65
    .line 66
    .line 67
    move-result-wide v0

    .line 68
    invoke-interface {p0, p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 69
    .line 70
    .line 71
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    .line 73
    .line 74
    return-void
.end method

.method public static B(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 5

    .line 1
    invoke-static {p0}, Luo;->y(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "base"

    .line 10
    .line 11
    const-string v1, ""

    .line 12
    .line 13
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 18
    .line 19
    .line 20
    const-string v0, "access"

    .line 21
    .line 22
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_0

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-nez v2, :cond_0

    .line 33
    .line 34
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 39
    .line 40
    .line 41
    :cond_0
    const-string v2, "refresh"

    .line 42
    .line 43
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 44
    .line 45
    .line 46
    move-result v3

    .line 47
    if-eqz v3, :cond_1

    .line 48
    .line 49
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-nez v3, :cond_1

    .line 54
    .line 55
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 60
    .line 61
    .line 62
    :cond_1
    const-string v3, "logout"

    .line 63
    .line 64
    const/4 v4, 0x0

    .line 65
    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 66
    .line 67
    .line 68
    move-result v3

    .line 69
    if-eqz v3, :cond_2

    .line 70
    .line 71
    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 76
    .line 77
    .line 78
    :cond_2
    const-string v0, "watches"

    .line 79
    .line 80
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    if-nez v2, :cond_3

    .line 85
    .line 86
    new-instance v2, Lorg/json/JSONArray;

    .line 87
    .line 88
    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 89
    .line 90
    .line 91
    :cond_3
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v2

    .line 95
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 96
    .line 97
    .line 98
    const-string v0, "remindTomorrow"

    .line 99
    .line 100
    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 101
    .line 102
    .line 103
    move-result v2

    .line 104
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 105
    .line 106
    .line 107
    const/16 v0, 0x12

    .line 108
    .line 109
    const-string v2, "remindHour"

    .line 110
    .line 111
    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 112
    .line 113
    .line 114
    move-result v0

    .line 115
    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 116
    .line 117
    .line 118
    const-string v0, "remindUnsigned"

    .line 119
    .line 120
    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 121
    .line 122
    .line 123
    move-result v2

    .line 124
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 125
    .line 126
    .line 127
    const-string v0, "unsignedText"

    .line 128
    .line 129
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v2

    .line 133
    invoke-interface {p0, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 134
    .line 135
    .line 136
    const-string v0, "updateSource"

    .line 137
    .line 138
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v1

    .line 142
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 143
    .line 144
    .line 145
    const/4 v0, 0x1

    .line 146
    const-string v1, "updatePush"

    .line 147
    .line 148
    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 149
    .line 150
    .line 151
    move-result v0

    .line 152
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 153
    .line 154
    .line 155
    const-string v0, "planPush"

    .line 156
    .line 157
    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 158
    .line 159
    .line 160
    move-result v1

    .line 161
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 162
    .line 163
    .line 164
    const-string v0, "build"

    .line 165
    .line 166
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 167
    .line 168
    .line 169
    move-result v1

    .line 170
    if-eqz v1, :cond_4

    .line 171
    .line 172
    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 173
    .line 174
    .line 175
    move-result v1

    .line 176
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 177
    .line 178
    .line 179
    :cond_4
    const-string v0, "enabled"

    .line 180
    .line 181
    invoke-virtual {p1, v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 182
    .line 183
    .line 184
    move-result p1

    .line 185
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 186
    .line 187
    .line 188
    const-string p1, "authFailed"

    .line 189
    .line 190
    invoke-interface {p0, p1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 191
    .line 192
    .line 193
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 194
    .line 195
    .line 196
    return-void
.end method

.method public static C(Landroid/content/Context;Lorg/json/JSONObject;)V
    .locals 3

    .line 1
    invoke-static {p0}, Luo;->y(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const-string v0, "on"

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    const-string v2, "pauseOn"

    .line 17
    .line 18
    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 19
    .line 20
    .line 21
    const-string v0, "live"

    .line 22
    .line 23
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    const-string v1, "pauseLive"

    .line 28
    .line 29
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 30
    .line 31
    .line 32
    const-string v0, "phases"

    .line 33
    .line 34
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_1

    .line 39
    .line 40
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    if-nez p1, :cond_0

    .line 45
    .line 46
    new-instance p1, Lorg/json/JSONArray;

    .line 47
    .line 48
    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 49
    .line 50
    .line 51
    :cond_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    const-string v0, "pausePhases"

    .line 56
    .line 57
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 58
    .line 59
    .line 60
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 61
    .line 62
    .line 63
    return-void
.end method

.method public static D(Landroid/content/Context;)V
    .locals 10

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-class v0, Landroid/app/job/JobScheduler;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    check-cast v0, Landroid/app/job/JobScheduler;

    .line 11
    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    goto/16 :goto_4

    .line 15
    .line 16
    :cond_0
    const-string v1, "lindy_bg"

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    new-instance v3, Lorg/json/JSONArray;

    .line 24
    .line 25
    const-string v4, "watches"

    .line 26
    .line 27
    const-string v5, "[]"

    .line 28
    .line 29
    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    if-nez v4, :cond_1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    move-object v5, v4

    .line 37
    :goto_0
    invoke-direct {v3, v5}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    const-string v4, "refresh"

    .line 41
    .line 42
    const/4 v5, 0x0

    .line 43
    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    const/4 v5, 0x1

    .line 48
    if-eqz v4, :cond_3

    .line 49
    .line 50
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    if-gtz v3, :cond_2

    .line 55
    .line 56
    const-string v3, "remindTomorrow"

    .line 57
    .line 58
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    if-nez v3, :cond_2

    .line 63
    .line 64
    const-string v3, "remindUnsigned"

    .line 65
    .line 66
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 67
    .line 68
    .line 69
    move-result v3

    .line 70
    if-eqz v3, :cond_3

    .line 71
    .line 72
    :cond_2
    move v3, v5

    .line 73
    goto :goto_1

    .line 74
    :cond_3
    move v3, v2

    .line 75
    :goto_1
    const-string v4, "updatePush"

    .line 76
    .line 77
    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 78
    .line 79
    .line 80
    move-result v4

    .line 81
    if-eqz v4, :cond_5

    .line 82
    .line 83
    const-string v4, "updateSource"

    .line 84
    .line 85
    const-string v6, ""

    .line 86
    .line 87
    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    if-nez v4, :cond_4

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :cond_4
    move-object v6, v4

    .line 95
    :goto_2
    invoke-static {v6}, Lgd1;->f(Ljava/lang/CharSequence;)Z

    .line 96
    .line 97
    .line 98
    move-result v4

    .line 99
    if-nez v4, :cond_5

    .line 100
    .line 101
    move v4, v5

    .line 102
    goto :goto_3

    .line 103
    :cond_5
    move v4, v2

    .line 104
    :goto_3
    const-string v6, "enabled"

    .line 105
    .line 106
    invoke-interface {v1, v6, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 107
    .line 108
    .line 109
    move-result v6

    .line 110
    const v7, 0xb806

    .line 111
    .line 112
    .line 113
    if-eqz v6, :cond_8

    .line 114
    .line 115
    if-nez v3, :cond_6

    .line 116
    .line 117
    if-nez v4, :cond_6

    .line 118
    .line 119
    const-string v3, "planPush"

    .line 120
    .line 121
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 122
    .line 123
    .line 124
    move-result v1

    .line 125
    if-eqz v1, :cond_8

    .line 126
    .line 127
    :cond_6
    invoke-virtual {v0, v7}, Landroid/app/job/JobScheduler;->getPendingJob(I)Landroid/app/job/JobInfo;

    .line 128
    .line 129
    .line 130
    move-result-object v1

    .line 131
    const-wide/32 v2, 0xdbba0

    .line 132
    .line 133
    .line 134
    if-eqz v1, :cond_7

    .line 135
    .line 136
    invoke-virtual {v1}, Landroid/app/job/JobInfo;->getIntervalMillis()J

    .line 137
    .line 138
    .line 139
    move-result-wide v8

    .line 140
    cmp-long v1, v8, v2

    .line 141
    .line 142
    if-nez v1, :cond_7

    .line 143
    .line 144
    :goto_4
    return-void

    .line 145
    :cond_7
    new-instance v1, Landroid/app/job/JobInfo$Builder;

    .line 146
    .line 147
    new-instance v4, Landroid/content/ComponentName;

    .line 148
    .line 149
    const-class v6, Lat/noah/mindy_glass/LindyBgJob;

    .line 150
    .line 151
    invoke-direct {v4, p0, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 152
    .line 153
    .line 154
    invoke-direct {v1, v7, v4}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {v1, v5}, Landroid/app/job/JobInfo$Builder;->setRequiredNetworkType(I)Landroid/app/job/JobInfo$Builder;

    .line 158
    .line 159
    .line 160
    move-result-object p0

    .line 161
    invoke-virtual {p0, v5}, Landroid/app/job/JobInfo$Builder;->setPersisted(Z)Landroid/app/job/JobInfo$Builder;

    .line 162
    .line 163
    .line 164
    move-result-object p0

    .line 165
    invoke-virtual {p0, v2, v3}, Landroid/app/job/JobInfo$Builder;->setPeriodic(J)Landroid/app/job/JobInfo$Builder;

    .line 166
    .line 167
    .line 168
    move-result-object p0

    .line 169
    invoke-virtual {p0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    .line 170
    .line 171
    .line 172
    move-result-object p0

    .line 173
    invoke-virtual {v0, p0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I

    .line 174
    .line 175
    .line 176
    return-void

    .line 177
    :cond_8
    invoke-virtual {v0, v7}, Landroid/app/job/JobScheduler;->cancel(I)V

    .line 178
    .line 179
    .line 180
    return-void
.end method

.method public static E(Landroid/content/Context;)V
    .locals 11

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-class v0, Landroid/app/AlarmManager;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    check-cast v0, Landroid/app/AlarmManager;

    .line 11
    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const-string v1, "lindy_bg"

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    new-instance v3, Landroid/content/Intent;

    .line 23
    .line 24
    const-class v4, Lat/noah/mindy_glass/LindyBriefReceiver;

    .line 25
    .line 26
    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 27
    .line 28
    .line 29
    const-string v4, "at.noah.mindy_glass.BRIEF"

    .line 30
    .line 31
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 32
    .line 33
    .line 34
    move-result-object v3

    .line 35
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 36
    .line 37
    .line 38
    const/16 v4, 0xfa1

    .line 39
    .line 40
    const/high16 v5, 0xc000000

    .line 41
    .line 42
    invoke-static {p0, v4, v3, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 50
    .line 51
    .line 52
    const-string v3, "briefOn"

    .line 53
    .line 54
    const/4 v4, 0x1

    .line 55
    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    if-nez v3, :cond_1

    .line 60
    .line 61
    :goto_0
    return-void

    .line 62
    :cond_1
    const-string v3, "briefMin"

    .line 63
    .line 64
    const/16 v5, 0x186

    .line 65
    .line 66
    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 67
    .line 68
    .line 69
    move-result v1

    .line 70
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    div-int/lit8 v5, v1, 0x3c

    .line 75
    .line 76
    const/16 v6, 0xb

    .line 77
    .line 78
    invoke-virtual {v3, v6, v5}, Ljava/util/Calendar;->set(II)V

    .line 79
    .line 80
    .line 81
    const/16 v5, 0xc

    .line 82
    .line 83
    rem-int/lit8 v1, v1, 0x3c

    .line 84
    .line 85
    invoke-virtual {v3, v5, v1}, Ljava/util/Calendar;->set(II)V

    .line 86
    .line 87
    .line 88
    const/16 v1, 0xd

    .line 89
    .line 90
    invoke-virtual {v3, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 91
    .line 92
    .line 93
    const/16 v1, 0xe

    .line 94
    .line 95
    invoke-virtual {v3, v1, v2}, Ljava/util/Calendar;->set(II)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 99
    .line 100
    .line 101
    move-result-wide v5

    .line 102
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 103
    .line 104
    .line 105
    move-result-wide v7

    .line 106
    const-wide/16 v9, 0x1388

    .line 107
    .line 108
    add-long/2addr v7, v9

    .line 109
    cmp-long v1, v5, v7

    .line 110
    .line 111
    if-gtz v1, :cond_2

    .line 112
    .line 113
    const/4 v1, 0x5

    .line 114
    invoke-virtual {v3, v1, v4}, Ljava/util/Calendar;->add(II)V

    .line 115
    .line 116
    .line 117
    :cond_2
    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    .line 118
    .line 119
    .line 120
    move-result-wide v3

    .line 121
    invoke-virtual {v0, v2, v3, v4, p0}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 122
    .line 123
    .line 124
    return-void
.end method

.method public static F(Lz3;I)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setFirstBaselineToTopHeight(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static G(Lat/noah/mindy_glass/MainActivity;I)V
    .locals 2

    .line 1
    new-instance v0, Lm3;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    invoke-direct {v0, p0, p1, v1}, Lm3;-><init>(Ljava/lang/Object;II)V

    .line 5
    .line 6
    .line 7
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static H(Landroid/app/Notification$Action$Builder;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/Notification$Action$Builder;->setSemanticAction(I)Landroid/app/Notification$Action$Builder;

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static I(Landroid/content/Context;Ljava/util/List;)V
    .locals 8

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x19

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const-class v0, Landroid/content/pm/ShortcutManager;

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    check-cast v0, Landroid/content/pm/ShortcutManager;

    .line 15
    .line 16
    if-nez v0, :cond_1

    .line 17
    .line 18
    :goto_0
    return-void

    .line 19
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    :cond_2
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-eqz v2, :cond_8

    .line 33
    .line 34
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    instance-of v3, v2, Ljava/util/List;

    .line 39
    .line 40
    const/4 v4, 0x0

    .line 41
    if-eqz v3, :cond_3

    .line 42
    .line 43
    check-cast v2, Ljava/util/List;

    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_3
    move-object v2, v4

    .line 47
    :goto_2
    if-eqz v2, :cond_7

    .line 48
    .line 49
    new-instance v3, Ljava/util/ArrayList;

    .line 50
    .line 51
    invoke-static {v2}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 56
    .line 57
    .line 58
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 59
    .line 60
    .line 61
    move-result-object v2

    .line 62
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 63
    .line 64
    .line 65
    move-result v5

    .line 66
    if-eqz v5, :cond_4

    .line 67
    .line 68
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v5

    .line 72
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v5

    .line 76
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    goto :goto_3

    .line 80
    :cond_4
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 81
    .line 82
    .line 83
    move-result v2

    .line 84
    const/4 v5, 0x4

    .line 85
    if-ne v2, v5, :cond_5

    .line 86
    .line 87
    goto :goto_4

    .line 88
    :cond_5
    move-object v3, v4

    .line 89
    :goto_4
    if-nez v3, :cond_6

    .line 90
    .line 91
    goto :goto_5

    .line 92
    :cond_6
    const/4 v2, 0x0

    .line 93
    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    check-cast v2, Ljava/lang/String;

    .line 98
    .line 99
    const/4 v4, 0x1

    .line 100
    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v4

    .line 104
    check-cast v4, Ljava/lang/String;

    .line 105
    .line 106
    const/4 v5, 0x2

    .line 107
    invoke-interface {v3, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v5

    .line 111
    check-cast v5, Ljava/lang/String;

    .line 112
    .line 113
    const/4 v6, 0x3

    .line 114
    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v3

    .line 118
    check-cast v3, Ljava/lang/String;

    .line 119
    .line 120
    new-instance v6, Landroid/content/pm/ShortcutInfo$Builder;

    .line 121
    .line 122
    invoke-direct {v6, p0, v2}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v6, v4}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    .line 126
    .line 127
    .line 128
    move-result-object v2

    .line 129
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 133
    .line 134
    .line 135
    move-result-object v4

    .line 136
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 137
    .line 138
    .line 139
    move-result-object v6

    .line 140
    const-string v7, "drawable"

    .line 141
    .line 142
    invoke-virtual {v4, v3, v7, v6}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 143
    .line 144
    .line 145
    move-result v3

    .line 146
    invoke-static {p0, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 147
    .line 148
    .line 149
    move-result-object v3

    .line 150
    invoke-virtual {v2, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    .line 151
    .line 152
    .line 153
    move-result-object v2

    .line 154
    new-instance v3, Landroid/content/Intent;

    .line 155
    .line 156
    const-class v4, Lat/noah/mindy_glass/MainActivity;

    .line 157
    .line 158
    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 159
    .line 160
    .line 161
    const-string v4, "at.lindy.WIDGET_ACTION"

    .line 162
    .line 163
    invoke-virtual {v3, v4}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 164
    .line 165
    .line 166
    move-result-object v3

    .line 167
    const-string v4, "lindy_action"

    .line 168
    .line 169
    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 170
    .line 171
    .line 172
    move-result-object v3

    .line 173
    const/high16 v4, 0x34000000

    .line 174
    .line 175
    invoke-virtual {v3, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 176
    .line 177
    .line 178
    move-result-object v3

    .line 179
    invoke-virtual {v2, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    .line 180
    .line 181
    .line 182
    move-result-object v2

    .line 183
    invoke-virtual {v2}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    .line 184
    .line 185
    .line 186
    move-result-object v4

    .line 187
    :cond_7
    :goto_5
    if-eqz v4, :cond_2

    .line 188
    .line 189
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 190
    .line 191
    .line 192
    goto/16 :goto_1

    .line 193
    .line 194
    :cond_8
    invoke-virtual {v0, v1}, Landroid/content/pm/ShortcutManager;->setDynamicShortcuts(Ljava/util/List;)Z

    .line 195
    .line 196
    .line 197
    return-void
.end method

.method public static J(Lat/noah/mindy_glass/MainActivity;)Ljava/util/ArrayList;
    .locals 7

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1f

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    const v0, 0x1060058

    .line 10
    .line 11
    .line 12
    const v1, 0x1060028

    .line 13
    .line 14
    .line 15
    const v2, 0x106003e

    .line 16
    .line 17
    .line 18
    const v3, 0x106003b

    .line 19
    .line 20
    .line 21
    const v4, 0x106004b

    .line 22
    .line 23
    .line 24
    filled-new-array {v2, v3, v4, v0, v1}, [I

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    new-instance v1, Ljava/util/ArrayList;

    .line 29
    .line 30
    const/4 v2, 0x5

    .line 31
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 32
    .line 33
    .line 34
    const/4 v3, 0x0

    .line 35
    :goto_0
    if-ge v3, v2, :cond_1

    .line 36
    .line 37
    aget v4, v0, v3

    .line 38
    .line 39
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 40
    .line 41
    .line 42
    move-result-object v5

    .line 43
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    .line 44
    .line 45
    .line 46
    move-result-object v6

    .line 47
    invoke-virtual {v5, v4, v6}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v4

    .line 55
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    add-int/lit8 v3, v3, 0x1

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_1
    return-object v1
.end method

.method public static K(Landroid/content/Context;)V
    .locals 23

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    const-string v1, "[]"

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const-string v2, "lindy_bg"

    .line 9
    .line 10
    const/4 v3, 0x0

    .line 11
    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    const-class v4, Landroid/app/NotificationManager;

    .line 16
    .line 17
    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    check-cast v4, Landroid/app/NotificationManager;

    .line 22
    .line 23
    if-nez v4, :cond_0

    .line 24
    .line 25
    goto/16 :goto_8

    .line 26
    .line 27
    :cond_0
    const-class v5, Landroid/app/AlarmManager;

    .line 28
    .line 29
    invoke-virtual {v0, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v5

    .line 33
    check-cast v5, Landroid/app/AlarmManager;

    .line 34
    .line 35
    if-nez v5, :cond_1

    .line 36
    .line 37
    goto/16 :goto_8

    .line 38
    .line 39
    :cond_1
    new-instance v6, Landroid/content/Intent;

    .line 40
    .line 41
    const-class v7, Lat/noah/mindy_glass/LindyBriefReceiver;

    .line 42
    .line 43
    invoke-direct {v6, v0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 44
    .line 45
    .line 46
    const-string v7, "at.noah.mindy_glass.PAUSE"

    .line 47
    .line 48
    invoke-virtual {v6, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 53
    .line 54
    .line 55
    const/16 v7, 0xfa2

    .line 56
    .line 57
    const/high16 v8, 0xc000000

    .line 58
    .line 59
    invoke-static {v0, v7, v6, v8}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 60
    .line 61
    .line 62
    move-result-object v6

    .line 63
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v5, v6}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 67
    .line 68
    .line 69
    const-string v7, "pauseOn"

    .line 70
    .line 71
    invoke-interface {v2, v7, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 72
    .line 73
    .line 74
    move-result v7

    .line 75
    const/16 v9, 0x1069

    .line 76
    .line 77
    if-eqz v7, :cond_2

    .line 78
    .line 79
    invoke-static {v0}, Luo;->t(Landroid/content/Context;)Z

    .line 80
    .line 81
    .line 82
    move-result v7

    .line 83
    if-nez v7, :cond_3

    .line 84
    .line 85
    :cond_2
    move-object v1, v4

    .line 86
    goto/16 :goto_9

    .line 87
    .line 88
    :cond_3
    :try_start_0
    new-instance v7, Lorg/json/JSONArray;

    .line 89
    .line 90
    const-string v10, "pausePhases"

    .line 91
    .line 92
    invoke-interface {v2, v10, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v10

    .line 96
    if-nez v10, :cond_4

    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_4
    move-object v1, v10

    .line 100
    :goto_0
    invoke-direct {v7, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    .line 102
    .line 103
    goto :goto_1

    .line 104
    :catch_0
    new-instance v7, Lorg/json/JSONArray;

    .line 105
    .line 106
    invoke-direct {v7}, Lorg/json/JSONArray;-><init>()V

    .line 107
    .line 108
    .line 109
    :goto_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 110
    .line 111
    .line 112
    move-result-wide v10

    .line 113
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    .line 114
    .line 115
    .line 116
    move-result v1

    .line 117
    const/4 v14, 0x0

    .line 118
    move v15, v3

    .line 119
    const-wide v16, 0x7fffffffffffffffL

    .line 120
    .line 121
    .line 122
    .line 123
    .line 124
    const-wide v18, 0x7fffffffffffffffL

    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    :goto_2
    const-string v12, "t"

    .line 130
    .line 131
    move-object/from16 v20, v4

    .line 132
    .line 133
    const-wide/16 v3, 0x0

    .line 134
    .line 135
    if-ge v15, v1, :cond_9

    .line 136
    .line 137
    invoke-virtual {v7, v15}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 138
    .line 139
    .line 140
    move-result-object v13

    .line 141
    if-nez v13, :cond_5

    .line 142
    .line 143
    goto :goto_3

    .line 144
    :cond_5
    const-string v8, "f"

    .line 145
    .line 146
    invoke-virtual {v13, v8, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 147
    .line 148
    .line 149
    move-result-wide v21

    .line 150
    invoke-virtual {v13, v12, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 151
    .line 152
    .line 153
    move-result-wide v3

    .line 154
    cmp-long v8, v21, v10

    .line 155
    .line 156
    if-gtz v8, :cond_7

    .line 157
    .line 158
    cmp-long v12, v10, v3

    .line 159
    .line 160
    if-gez v12, :cond_7

    .line 161
    .line 162
    if-nez v14, :cond_6

    .line 163
    .line 164
    move-object v14, v13

    .line 165
    :cond_6
    cmp-long v8, v3, v16

    .line 166
    .line 167
    if-gez v8, :cond_8

    .line 168
    .line 169
    move-wide/from16 v16, v3

    .line 170
    .line 171
    goto :goto_3

    .line 172
    :cond_7
    if-lez v8, :cond_8

    .line 173
    .line 174
    cmp-long v3, v21, v16

    .line 175
    .line 176
    if-gez v3, :cond_8

    .line 177
    .line 178
    move-wide/from16 v16, v21

    .line 179
    .line 180
    :cond_8
    :goto_3
    add-int/lit8 v15, v15, 0x1

    .line 181
    .line 182
    move-object/from16 v4, v20

    .line 183
    .line 184
    const/4 v3, 0x0

    .line 185
    const/high16 v8, 0xc000000

    .line 186
    .line 187
    goto :goto_2

    .line 188
    :cond_9
    move-object/from16 v1, v20

    .line 189
    .line 190
    if-nez v14, :cond_a

    .line 191
    .line 192
    invoke-virtual {v1, v9}, Landroid/app/NotificationManager;->cancel(I)V

    .line 193
    .line 194
    .line 195
    goto/16 :goto_6

    .line 196
    .line 197
    :cond_a
    const-string v7, "pauseLive"

    .line 198
    .line 199
    const/4 v13, 0x0

    .line 200
    invoke-interface {v2, v7, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 201
    .line 202
    .line 203
    move-result v2

    .line 204
    invoke-static {v0}, Luo;->d(Landroid/content/Context;)V

    .line 205
    .line 206
    .line 207
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 208
    .line 209
    .line 210
    move-result-object v7

    .line 211
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object v8

    .line 215
    const-string v10, "lindy_n_icon"

    .line 216
    .line 217
    const-string v11, "drawable"

    .line 218
    .line 219
    invoke-virtual {v7, v10, v11, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    .line 221
    .line 222
    move-result v7

    .line 223
    if-eqz v7, :cond_b

    .line 224
    .line 225
    goto :goto_4

    .line 226
    :cond_b
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 227
    .line 228
    .line 229
    move-result-object v7

    .line 230
    iget v7, v7, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 231
    .line 232
    :goto_4
    const-string v8, "w"

    .line 233
    .line 234
    invoke-virtual {v14, v12, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 235
    .line 236
    .line 237
    move-result-wide v3

    .line 238
    invoke-virtual {v14, v8, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 239
    .line 240
    .line 241
    move-result-wide v3

    .line 242
    const-string v8, "title"

    .line 243
    .line 244
    const-string v10, "Pause in"

    .line 245
    .line 246
    invoke-virtual {v14, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object v8

    .line 250
    const-string v10, "text"

    .line 251
    .line 252
    const-string v11, ""

    .line 253
    .line 254
    invoke-virtual {v14, v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 255
    .line 256
    .line 257
    move-result-object v10

    .line 258
    sget v11, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 259
    .line 260
    const/16 v12, 0x1a

    .line 261
    .line 262
    if-lt v11, v12, :cond_c

    .line 263
    .line 264
    invoke-static {v0}, Ly0;->c(Landroid/content/Context;)Landroid/app/Notification$Builder;

    .line 265
    .line 266
    .line 267
    move-result-object v11

    .line 268
    goto :goto_5

    .line 269
    :cond_c
    new-instance v11, Landroid/app/Notification$Builder;

    .line 270
    .line 271
    invoke-direct {v11, v0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 272
    .line 273
    .line 274
    :goto_5
    invoke-virtual {v11, v7}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 275
    .line 276
    .line 277
    move-result-object v7

    .line 278
    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 279
    .line 280
    .line 281
    move-result-object v7

    .line 282
    invoke-virtual {v7, v10}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 283
    .line 284
    .line 285
    move-result-object v7

    .line 286
    const/4 v8, 0x1

    .line 287
    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    .line 288
    .line 289
    .line 290
    move-result-object v7

    .line 291
    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    .line 292
    .line 293
    .line 294
    move-result-object v7

    .line 295
    invoke-virtual {v7, v8}, Landroid/app/Notification$Builder;->setShowWhen(Z)Landroid/app/Notification$Builder;

    .line 296
    .line 297
    .line 298
    move-result-object v7

    .line 299
    invoke-virtual {v7, v3, v4}, Landroid/app/Notification$Builder;->setWhen(J)Landroid/app/Notification$Builder;

    .line 300
    .line 301
    .line 302
    move-result-object v3

    .line 303
    invoke-virtual {v3, v8}, Landroid/app/Notification$Builder;->setUsesChronometer(Z)Landroid/app/Notification$Builder;

    .line 304
    .line 305
    .line 306
    move-result-object v3

    .line 307
    const-string v4, "progress"

    .line 308
    .line 309
    invoke-virtual {v3, v4}, Landroid/app/Notification$Builder;->setCategory(Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 310
    .line 311
    .line 312
    move-result-object v3

    .line 313
    invoke-virtual {v3, v8}, Landroid/app/Notification$Builder;->setVisibility(I)Landroid/app/Notification$Builder;

    .line 314
    .line 315
    .line 316
    move-result-object v3

    .line 317
    new-instance v4, Landroid/content/Intent;

    .line 318
    .line 319
    const-class v7, Lat/noah/mindy_glass/MainActivity;

    .line 320
    .line 321
    invoke-direct {v4, v0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 322
    .line 323
    .line 324
    const-string v7, "at.lindy.WIDGET_ACTION"

    .line 325
    .line 326
    invoke-virtual {v4, v7}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 327
    .line 328
    .line 329
    const-string v7, "lindy_action"

    .line 330
    .line 331
    const-string v12, "tab:start"

    .line 332
    .line 333
    invoke-virtual {v4, v7, v12}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 334
    .line 335
    .line 336
    const/high16 v7, 0x34000000

    .line 337
    .line 338
    invoke-virtual {v4, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 339
    .line 340
    .line 341
    const/16 v7, 0x24e

    .line 342
    .line 343
    const/high16 v12, 0xc000000

    .line 344
    .line 345
    invoke-static {v0, v7, v4, v12}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 346
    .line 347
    .line 348
    move-result-object v0

    .line 349
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 350
    .line 351
    .line 352
    invoke-virtual {v3, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 353
    .line 354
    .line 355
    invoke-virtual {v11, v8}, Landroid/app/Notification$Builder;->setChronometerCountDown(Z)Landroid/app/Notification$Builder;

    .line 356
    .line 357
    .line 358
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 359
    .line 360
    .line 361
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 362
    .line 363
    .line 364
    move-result v0

    .line 365
    if-lez v0, :cond_d

    .line 366
    .line 367
    new-instance v0, Landroid/app/Notification$BigTextStyle;

    .line 368
    .line 369
    invoke-direct {v0}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 370
    .line 371
    .line 372
    invoke-virtual {v0, v10}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    .line 373
    .line 374
    .line 375
    move-result-object v0

    .line 376
    invoke-virtual {v11, v0}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 377
    .line 378
    .line 379
    :cond_d
    if-eqz v2, :cond_e

    .line 380
    .line 381
    new-instance v0, Landroid/os/Bundle;

    .line 382
    .line 383
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 384
    .line 385
    .line 386
    const-string v2, "android.requestPromotedOngoing"

    .line 387
    .line 388
    invoke-virtual {v0, v2, v8}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 389
    .line 390
    .line 391
    invoke-virtual {v11, v0}, Landroid/app/Notification$Builder;->addExtras(Landroid/os/Bundle;)Landroid/app/Notification$Builder;

    .line 392
    .line 393
    .line 394
    :cond_e
    invoke-virtual {v11}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 395
    .line 396
    .line 397
    move-result-object v0

    .line 398
    invoke-virtual {v1, v9, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 399
    .line 400
    .line 401
    :goto_6
    cmp-long v0, v16, v18

    .line 402
    .line 403
    if-eqz v0, :cond_11

    .line 404
    .line 405
    const-wide/16 v0, 0x12c

    .line 406
    .line 407
    add-long v0, v16, v0

    .line 408
    .line 409
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 410
    .line 411
    const/16 v3, 0x1f

    .line 412
    .line 413
    if-lt v2, v3, :cond_f

    .line 414
    .line 415
    invoke-static {v5}, Lk0;->w(Landroid/app/AlarmManager;)Z

    .line 416
    .line 417
    .line 418
    move-result v2

    .line 419
    if-eqz v2, :cond_10

    .line 420
    .line 421
    :cond_f
    const/4 v13, 0x0

    .line 422
    goto :goto_7

    .line 423
    :cond_10
    const/4 v13, 0x0

    .line 424
    invoke-virtual {v5, v13, v0, v1, v6}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 425
    .line 426
    .line 427
    goto :goto_8

    .line 428
    :goto_7
    invoke-virtual {v5, v13, v0, v1, v6}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    .line 429
    .line 430
    .line 431
    :cond_11
    :goto_8
    return-void

    .line 432
    :goto_9
    invoke-virtual {v1, v9}, Landroid/app/NotificationManager;->cancel(I)V

    .line 433
    .line 434
    .line 435
    return-void
.end method

.method public static a(Lat/noah/mindy_glass/MainActivity;Ljava/lang/String;Ljava/lang/String;Lg60;)V
    .locals 4

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1c

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {p3, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    new-instance v1, Lj01;

    .line 14
    .line 15
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 16
    .line 17
    .line 18
    invoke-static {}, Lo60;->n()V

    .line 19
    .line 20
    .line 21
    new-instance v2, Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 22
    .line 23
    invoke-direct {v2, p0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;-><init>(Landroid/content/Context;)V

    .line 24
    .line 25
    .line 26
    const-string v3, "LIndy entsperren"

    .line 27
    .line 28
    invoke-virtual {v2, v3}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-virtual {v2, p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setSubtitle(Ljava/lang/CharSequence;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    const-string v2, "bio"

    .line 40
    .line 41
    invoke-virtual {p2, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result p2

    .line 45
    const/16 v2, 0x1e

    .line 46
    .line 47
    if-eqz p2, :cond_2

    .line 48
    .line 49
    if-lt v0, v2, :cond_1

    .line 50
    .line 51
    invoke-static {p1}, Ln1;->r(Landroid/hardware/biometrics/BiometricPrompt$Builder;)V

    .line 52
    .line 53
    .line 54
    :cond_1
    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    .line 55
    .line 56
    .line 57
    move-result-object p2

    .line 58
    new-instance v0, Lrm0;

    .line 59
    .line 60
    const/4 v2, 0x0

    .line 61
    invoke-direct {v0, v1, p3, v2}, Lrm0;-><init>(Lj01;Lg60;I)V

    .line 62
    .line 63
    .line 64
    const-string v2, "LIndy-PIN"

    .line 65
    .line 66
    invoke-virtual {p1, v2, p2, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 67
    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_2
    if-lt v0, v2, :cond_3

    .line 71
    .line 72
    invoke-static {p1}, Lkm0;->f(Landroid/hardware/biometrics/BiometricPrompt$Builder;)V

    .line 73
    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_3
    const/16 p2, 0x1d

    .line 77
    .line 78
    if-lt v0, p2, :cond_4

    .line 79
    .line 80
    invoke-static {p1}, Lt3;->j(Landroid/hardware/biometrics/BiometricPrompt$Builder;)V

    .line 81
    .line 82
    .line 83
    goto :goto_0

    .line 84
    :cond_4
    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    .line 85
    .line 86
    .line 87
    move-result-object p2

    .line 88
    new-instance v0, Lrm0;

    .line 89
    .line 90
    const/4 v2, 0x1

    .line 91
    invoke-direct {v0, v1, p3, v2}, Lrm0;-><init>(Lj01;Lg60;I)V

    .line 92
    .line 93
    .line 94
    const-string v2, "Abbrechen"

    .line 95
    .line 96
    invoke-virtual {p1, v2, p2, v0}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->setNegativeButton(Ljava/lang/CharSequence;Ljava/util/concurrent/Executor;Landroid/content/DialogInterface$OnClickListener;)Landroid/hardware/biometrics/BiometricPrompt$Builder;

    .line 97
    .line 98
    .line 99
    :goto_0
    invoke-virtual {p1}, Landroid/hardware/biometrics/BiometricPrompt$Builder;->build()Landroid/hardware/biometrics/BiometricPrompt;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    new-instance p2, Landroid/os/CancellationSignal;

    .line 104
    .line 105
    invoke-direct {p2}, Landroid/os/CancellationSignal;-><init>()V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    .line 109
    .line 110
    .line 111
    move-result-object p0

    .line 112
    new-instance v0, Lsm0;

    .line 113
    .line 114
    invoke-direct {v0, v1, p3}, Lsm0;-><init>(Lj01;Lg60;)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {p1, p2, p0, v0}, Landroid/hardware/biometrics/BiometricPrompt;->authenticate(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;)V

    .line 118
    .line 119
    .line 120
    return-void
.end method

.method public static final b(Lj01;Lg60;Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lj01;->V:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lj01;->V:Z

    .line 8
    .line 9
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p1, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public static c(Lat/noah/mindy_glass/MainActivity;)Z
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1e

    .line 4
    .line 5
    if-lt v0, v1, :cond_1

    .line 6
    .line 7
    invoke-static {}, Lt3;->i()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    invoke-static {p0}, Lt3;->e(Ljava/lang/Object;)Landroid/hardware/biometrics/BiometricManager;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    if-nez p0, :cond_0

    .line 20
    .line 21
    goto :goto_1

    .line 22
    :cond_0
    invoke-static {p0}, Ln1;->b(Landroid/hardware/biometrics/BiometricManager;)I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    if-nez p0, :cond_3

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    const-class v1, Landroid/app/KeyguardManager;

    .line 30
    .line 31
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    check-cast p0, Landroid/app/KeyguardManager;

    .line 36
    .line 37
    if-nez p0, :cond_2

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_2
    const/16 v1, 0x1c

    .line 41
    .line 42
    if-lt v0, v1, :cond_3

    .line 43
    .line 44
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    .line 45
    .line 46
    .line 47
    move-result p0

    .line 48
    if-eqz p0, :cond_3

    .line 49
    .line 50
    :goto_0
    const/4 p0, 0x1

    .line 51
    return p0

    .line 52
    :cond_3
    :goto_1
    const/4 p0, 0x0

    .line 53
    return p0
.end method

.method public static d(Landroid/content/Context;)V
    .locals 5

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1a

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    goto/16 :goto_0

    .line 8
    .line 9
    :cond_0
    const-class v0, Landroid/app/NotificationManager;

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    check-cast p0, Landroid/app/NotificationManager;

    .line 16
    .line 17
    if-nez p0, :cond_1

    .line 18
    .line 19
    goto/16 :goto_0

    .line 20
    .line 21
    :cond_1
    const-string v0, "lindy_watch"

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    .line 24
    .line 25
    .line 26
    move-result-object v1

    .line 27
    const/4 v2, 0x4

    .line 28
    if-nez v1, :cond_2

    .line 29
    .line 30
    invoke-static {}, Ly0;->m()V

    .line 31
    .line 32
    .line 33
    new-instance v1, Landroid/app/NotificationChannel;

    .line 34
    .line 35
    const-string v3, "Platz frei"

    .line 36
    .line 37
    invoke-direct {v1, v0, v3, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 38
    .line 39
    .line 40
    const-string v0, "Meldet, wenn in einer vollen IndY-Stunde ein Platz frei wird"

    .line 41
    .line 42
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 46
    .line 47
    .line 48
    :cond_2
    const-string v0, "lindy_remind"

    .line 49
    .line 50
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    .line 51
    .line 52
    .line 53
    move-result-object v1

    .line 54
    const/4 v3, 0x3

    .line 55
    if-nez v1, :cond_3

    .line 56
    .line 57
    invoke-static {}, Ly0;->m()V

    .line 58
    .line 59
    .line 60
    new-instance v1, Landroid/app/NotificationChannel;

    .line 61
    .line 62
    const-string v4, "Erinnerungen"

    .line 63
    .line 64
    invoke-direct {v1, v0, v4, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 65
    .line 66
    .line 67
    const-string v0, "Eintr\u00e4ge f\u00fcr morgen, fehlende Unterschriften"

    .line 68
    .line 69
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 73
    .line 74
    .line 75
    :cond_3
    const-string v0, "lindy_plan"

    .line 76
    .line 77
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    .line 78
    .line 79
    .line 80
    move-result-object v1

    .line 81
    if-nez v1, :cond_4

    .line 82
    .line 83
    invoke-static {}, Ly0;->m()V

    .line 84
    .line 85
    .line 86
    new-instance v1, Landroid/app/NotificationChannel;

    .line 87
    .line 88
    const-string v4, "Stundenplan"

    .line 89
    .line 90
    invoke-direct {v1, v0, v4, v2}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 91
    .line 92
    .line 93
    const-string v0, "Entfall, Supplierung, neuer Lehrer oder Raum"

    .line 94
    .line 95
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 99
    .line 100
    .line 101
    :cond_4
    const-string v0, "lindy_brief"

    .line 102
    .line 103
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    if-nez v1, :cond_5

    .line 108
    .line 109
    invoke-static {}, Ly0;->m()V

    .line 110
    .line 111
    .line 112
    new-instance v1, Landroid/app/NotificationChannel;

    .line 113
    .line 114
    const-string v2, "Tages\u00fcbersicht"

    .line 115
    .line 116
    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 117
    .line 118
    .line 119
    const-string v0, "Morgens: was heute ansteht (Tests, Haus\u00fcbungen, \u00c4nderungen, IndY)"

    .line 120
    .line 121
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 125
    .line 126
    .line 127
    :cond_5
    const-string v0, "lindy_pause"

    .line 128
    .line 129
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    .line 130
    .line 131
    .line 132
    move-result-object v1

    .line 133
    if-nez v1, :cond_6

    .line 134
    .line 135
    invoke-static {}, Ly0;->m()V

    .line 136
    .line 137
    .line 138
    new-instance v1, Landroid/app/NotificationChannel;

    .line 139
    .line 140
    const-string v2, "Pausen-Countdown"

    .line 141
    .line 142
    const/4 v4, 0x2

    .line 143
    invoke-direct {v1, v0, v2, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 144
    .line 145
    .line 146
    const-string v0, "Dauerhafte Benachrichtigung mit dem Countdown bis zur Pause (auch Samsung Now Bar)"

    .line 147
    .line 148
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    const/4 v0, 0x0

    .line 152
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 153
    .line 154
    .line 155
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 156
    .line 157
    .line 158
    :cond_6
    const-string v0, "lindy_update"

    .line 159
    .line 160
    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    if-nez v1, :cond_7

    .line 165
    .line 166
    invoke-static {}, Ly0;->m()V

    .line 167
    .line 168
    .line 169
    new-instance v1, Landroid/app/NotificationChannel;

    .line 170
    .line 171
    const-string v2, "Updates"

    .line 172
    .line 173
    invoke-direct {v1, v0, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 174
    .line 175
    .line 176
    const-string v0, "Meldet, sobald eine neue LIndy-Version da ist"

    .line 177
    .line 178
    invoke-virtual {v1, v0}, Landroid/app/NotificationChannel;->setDescription(Ljava/lang/String;)V

    .line 179
    .line 180
    .line 181
    invoke-virtual {p0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 182
    .line 183
    .line 184
    :cond_7
    :goto_0
    return-void
.end method

.method public static e(Landroid/os/Looper;)Landroid/os/Handler;
    .locals 0

    .line 1
    invoke-static {p0}, Landroid/os/Handler;->createAsync(Landroid/os/Looper;)Landroid/os/Handler;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static f(Landroid/os/Looper;)Landroid/os/Handler;
    .locals 0

    .line 1
    invoke-static {p0}, Landroid/os/Handler;->createAsync(Landroid/os/Looper;)Landroid/os/Handler;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static g(Landroid/content/Context;)Ljava/util/concurrent/Executor;
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static h(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p0, Landroid/graphics/drawable/Icon;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getResId()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public static i(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 1
    check-cast p0, Landroid/graphics/drawable/Icon;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getResPackage()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public static j(Landroid/view/DisplayCutout;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetBottom()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static k(Landroid/view/DisplayCutout;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static l(Landroid/view/DisplayCutout;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static m(Landroid/view/DisplayCutout;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/view/DisplayCutout;->getSafeInsetTop()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static n(Landroid/view/ViewConfiguration;)I
    .locals 0

    .line 1
    invoke-virtual {p0}, Landroid/view/ViewConfiguration;->getScaledHoverSlop()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static o(Ljava/lang/Object;)I
    .locals 0

    .line 1
    check-cast p0, Landroid/graphics/drawable/Icon;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getType()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public static p(Ljava/lang/Object;)Landroid/net/Uri;
    .locals 0

    .line 1
    check-cast p0, Landroid/graphics/drawable/Icon;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/graphics/drawable/Icon;->getUri()Landroid/net/Uri;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public static q(Landroid/content/Context;)Ljava/lang/Boolean;
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 5
    .line 6
    const/16 v1, 0x24

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    if-ge v0, v1, :cond_0

    .line 10
    .line 11
    goto :goto_2

    .line 12
    :cond_0
    const-class v0, Landroid/app/NotificationManager;

    .line 13
    .line 14
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Landroid/app/NotificationManager;

    .line 19
    .line 20
    if-nez p0, :cond_1

    .line 21
    .line 22
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 23
    .line 24
    return-object p0

    .line 25
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    const-string v1, "canPostPromotedNotifications"

    .line 30
    .line 31
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {v0, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    instance-of v0, p0, Ljava/lang/Boolean;

    .line 40
    .line 41
    if-eqz v0, :cond_2

    .line 42
    .line 43
    check-cast p0, Ljava/lang/Boolean;

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    move-object p0, v2

    .line 47
    :goto_0
    if-eqz p0, :cond_3

    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    goto :goto_1

    .line 54
    :cond_3
    const/4 p0, 0x0

    .line 55
    :goto_1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 56
    .line 57
    .line 58
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 59
    return-object p0

    .line 60
    :catch_0
    :goto_2
    return-object v2
.end method

.method public static r(Lat/noah/mindy_glass/MainActivity;)Ljava/lang/String;
    .locals 8

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Lorg/json/JSONObject;

    .line 6
    .line 7
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 8
    .line 9
    .line 10
    const-string v2, "android.hardware.fingerprint"

    .line 11
    .line 12
    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const-string v3, "fingerprint"

    .line 17
    .line 18
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 19
    .line 20
    .line 21
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 22
    .line 23
    const/4 v3, 0x1

    .line 24
    const/4 v4, 0x0

    .line 25
    const/16 v5, 0x1d

    .line 26
    .line 27
    if-lt v2, v5, :cond_0

    .line 28
    .line 29
    const-string v6, "android.hardware.biometrics.face"

    .line 30
    .line 31
    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result v6

    .line 35
    if-eqz v6, :cond_0

    .line 36
    .line 37
    move v6, v3

    .line 38
    goto :goto_0

    .line 39
    :cond_0
    move v6, v4

    .line 40
    :goto_0
    const-string v7, "face"

    .line 41
    .line 42
    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 43
    .line 44
    .line 45
    if-lt v2, v5, :cond_1

    .line 46
    .line 47
    const-string v6, "android.hardware.biometrics.iris"

    .line 48
    .line 49
    invoke-virtual {v0, v6}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_1

    .line 54
    .line 55
    move v0, v3

    .line 56
    goto :goto_1

    .line 57
    :cond_1
    move v0, v4

    .line 58
    :goto_1
    const-string v6, "iris"

    .line 59
    .line 60
    invoke-virtual {v1, v6, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 61
    .line 62
    .line 63
    const/16 v0, 0x1e

    .line 64
    .line 65
    if-lt v2, v0, :cond_2

    .line 66
    .line 67
    invoke-static {}, Lt3;->i()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    invoke-static {v0}, Lt3;->e(Ljava/lang/Object;)Landroid/hardware/biometrics/BiometricManager;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    if-eqz v0, :cond_3

    .line 80
    .line 81
    invoke-static {v0}, Ln1;->z(Landroid/hardware/biometrics/BiometricManager;)I

    .line 82
    .line 83
    .line 84
    move-result v0

    .line 85
    if-nez v0, :cond_3

    .line 86
    .line 87
    :goto_2
    move v0, v3

    .line 88
    goto :goto_3

    .line 89
    :cond_2
    if-lt v2, v5, :cond_3

    .line 90
    .line 91
    invoke-static {}, Lt3;->i()Ljava/lang/Class;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v0

    .line 99
    invoke-static {v0}, Lt3;->e(Ljava/lang/Object;)Landroid/hardware/biometrics/BiometricManager;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    if-eqz v0, :cond_3

    .line 104
    .line 105
    invoke-static {v0}, Lt3;->b(Landroid/hardware/biometrics/BiometricManager;)I

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    if-nez v0, :cond_3

    .line 110
    .line 111
    goto :goto_2

    .line 112
    :cond_3
    move v0, v4

    .line 113
    :goto_3
    const-string v2, "bio"

    .line 114
    .line 115
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 116
    .line 117
    .line 118
    const-class v0, Landroid/app/KeyguardManager;

    .line 119
    .line 120
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    check-cast p0, Landroid/app/KeyguardManager;

    .line 125
    .line 126
    if-eqz p0, :cond_4

    .line 127
    .line 128
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->isDeviceSecure()Z

    .line 129
    .line 130
    .line 131
    move-result p0

    .line 132
    if-eqz p0, :cond_4

    .line 133
    .line 134
    goto :goto_4

    .line 135
    :cond_4
    move v3, v4

    .line 136
    :goto_4
    const-string p0, "device"

    .line 137
    .line 138
    invoke-virtual {v1, p0, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 139
    .line 140
    .line 141
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 146
    .line 147
    .line 148
    return-object p0
.end method

.method public static s(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-static {p0}, Luo;->t(Landroid/content/Context;)Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    goto/16 :goto_2

    .line 11
    .line 12
    :cond_0
    invoke-static {p0}, Luo;->d(Landroid/content/Context;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    const-string v2, "lindy_n_icon"

    .line 24
    .line 25
    const-string v3, "drawable"

    .line 26
    .line 27
    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-eqz v0, :cond_1

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->icon:I

    .line 39
    .line 40
    :goto_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 41
    .line 42
    const/16 v2, 0x1a

    .line 43
    .line 44
    if-lt v1, v2, :cond_2

    .line 45
    .line 46
    invoke-static {p0, p1}, Ly0;->d(Landroid/content/Context;Ljava/lang/String;)Landroid/app/Notification$Builder;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    goto :goto_1

    .line 51
    :cond_2
    new-instance p1, Landroid/app/Notification$Builder;

    .line 52
    .line 53
    invoke-direct {p1, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 54
    .line 55
    .line 56
    :goto_1
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-virtual {v0, p3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 61
    .line 62
    .line 63
    move-result-object p3

    .line 64
    invoke-virtual {p3, p4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    .line 65
    .line 66
    .line 67
    move-result-object p3

    .line 68
    new-instance v0, Landroid/app/Notification$BigTextStyle;

    .line 69
    .line 70
    invoke-direct {v0}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 71
    .line 72
    .line 73
    invoke-virtual {v0, p4}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    .line 74
    .line 75
    .line 76
    move-result-object p4

    .line 77
    invoke-virtual {p3, p4}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    .line 78
    .line 79
    .line 80
    move-result-object p3

    .line 81
    const/4 p4, 0x1

    .line 82
    invoke-virtual {p3, p4}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    .line 83
    .line 84
    .line 85
    move-result-object p3

    .line 86
    rem-int/lit8 p4, p2, 0x64

    .line 87
    .line 88
    add-int/lit16 p4, p4, 0x1f4

    .line 89
    .line 90
    new-instance v0, Landroid/content/Intent;

    .line 91
    .line 92
    const-class v1, Lat/noah/mindy_glass/MainActivity;

    .line 93
    .line 94
    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 95
    .line 96
    .line 97
    const-string v1, "at.lindy.WIDGET_ACTION"

    .line 98
    .line 99
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 100
    .line 101
    .line 102
    const-string v1, "lindy_action"

    .line 103
    .line 104
    invoke-virtual {v0, v1, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 105
    .line 106
    .line 107
    const/high16 p5, 0x34000000

    .line 108
    .line 109
    invoke-virtual {v0, p5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 110
    .line 111
    .line 112
    const/high16 p5, 0xc000000

    .line 113
    .line 114
    invoke-static {p0, p4, v0, p5}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    .line 115
    .line 116
    .line 117
    move-result-object p4

    .line 118
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 119
    .line 120
    .line 121
    invoke-virtual {p3, p4}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 122
    .line 123
    .line 124
    const-class p3, Landroid/app/NotificationManager;

    .line 125
    .line 126
    invoke-virtual {p0, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 127
    .line 128
    .line 129
    move-result-object p0

    .line 130
    check-cast p0, Landroid/app/NotificationManager;

    .line 131
    .line 132
    if-nez p0, :cond_3

    .line 133
    .line 134
    :goto_2
    return-void

    .line 135
    :cond_3
    invoke-virtual {p1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    invoke-virtual {p0, p2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 140
    .line 141
    .line 142
    return-void
.end method

.method public static t(Landroid/content/Context;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-class v0, Landroid/app/NotificationManager;

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    check-cast p0, Landroid/app/NotificationManager;

    .line 11
    .line 12
    if-nez p0, :cond_0

    .line 13
    .line 14
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_0
    invoke-virtual {p0}, Landroid/app/NotificationManager;->areNotificationsEnabled()Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    return p0
.end method

.method public static u(Lat/noah/mindy_glass/MainActivity;Ljava/lang/String;Lg60;)V
    .locals 8

    .line 1
    const-string v0, "lindy_"

    .line 2
    .line 3
    new-instance v1, Lj01;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    :try_start_0
    invoke-static {}, Lo4;->t()Lo4;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    iget-object v2, v2, Lo4;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v2, Lp50;

    .line 15
    .line 16
    new-instance v3, Ljava/lang/StringBuilder;

    .line 17
    .line 18
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 19
    .line 20
    .line 21
    iget-object v2, v2, Lp50;->e:Lo4;

    .line 22
    .line 23
    iget-object v2, v2, Lo4;->X:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v2, Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    .line 31
    .line 32
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    new-instance v3, Ljava/io/File;

    .line 43
    .line 44
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 45
    .line 46
    .line 47
    move-result-object v4

    .line 48
    const/16 v5, 0x2f

    .line 49
    .line 50
    invoke-static {p1, v5}, Lgd1;->g(Ljava/lang/String;C)I

    .line 51
    .line 52
    .line 53
    move-result v5

    .line 54
    const/4 v6, -0x1

    .line 55
    if-ne v5, v6, :cond_0

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_0
    add-int/lit8 v5, v5, 0x1

    .line 59
    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 61
    .line 62
    .line 63
    move-result v7

    .line 64
    invoke-virtual {p1, v5, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    invoke-direct {v3, v4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    invoke-virtual {p1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    .line 80
    .line 81
    .line 82
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    .line 83
    :try_start_1
    new-instance v0, Ljava/io/FileOutputStream;

    .line 84
    .line 85
    invoke-direct {v0, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    .line 87
    .line 88
    :try_start_2
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 89
    .line 90
    .line 91
    invoke-static {p1, v0}, Lqw1;->a(Ljava/io/InputStream;Ljava/io/OutputStream;)J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 92
    .line 93
    .line 94
    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 95
    .line 96
    .line 97
    :try_start_4
    invoke-interface {p1}, Ljava/io/Closeable;->close()V

    .line 98
    .line 99
    .line 100
    new-instance p1, Landroid/app/Dialog;

    .line 101
    .line 102
    const v0, 0x103000a

    .line 103
    .line 104
    .line 105
    invoke-direct {p1, p0, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 106
    .line 107
    .line 108
    new-instance v0, Landroid/widget/FrameLayout;

    .line 109
    .line 110
    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 111
    .line 112
    .line 113
    const/high16 v2, -0x1000000

    .line 114
    .line 115
    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 116
    .line 117
    .line 118
    new-instance v2, Landroid/widget/VideoView;

    .line 119
    .line 120
    invoke-direct {v2, p0}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    .line 121
    .line 122
    .line 123
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    .line 124
    .line 125
    const/16 v4, 0x11

    .line 126
    .line 127
    invoke-direct {p0, v6, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v0, v2, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    .line 132
    .line 133
    invoke-virtual {p1, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 134
    .line 135
    .line 136
    new-instance p0, Lom0;

    .line 137
    .line 138
    invoke-direct {p0, p1, v1, p2}, Lom0;-><init>(Landroid/app/Dialog;Lj01;Lg60;)V

    .line 139
    .line 140
    .line 141
    invoke-virtual {v2, p0}, Landroid/widget/VideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 142
    .line 143
    .line 144
    new-instance p0, Lpm0;

    .line 145
    .line 146
    invoke-direct {p0, p1, v1, p2}, Lpm0;-><init>(Landroid/app/Dialog;Lj01;Lg60;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v2, p0}, Landroid/widget/VideoView;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 150
    .line 151
    .line 152
    new-instance p0, Lqm0;

    .line 153
    .line 154
    invoke-direct {p0, v1, p2}, Lqm0;-><init>(Lj01;Lg60;)V

    .line 155
    .line 156
    .line 157
    invoke-virtual {p1, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    invoke-virtual {v2, p0}, Landroid/widget/VideoView;->setVideoPath(Ljava/lang/String;)V

    .line 165
    .line 166
    .line 167
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 168
    .line 169
    .line 170
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    .line 171
    .line 172
    .line 173
    move-result-object p0

    .line 174
    if-eqz p0, :cond_1

    .line 175
    .line 176
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    if-eqz p0, :cond_1

    .line 181
    .line 182
    const/16 p1, 0x1106

    .line 183
    .line 184
    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 185
    .line 186
    .line 187
    :cond_1
    invoke-virtual {v2}, Landroid/widget/VideoView;->start()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 188
    .line 189
    .line 190
    return-void

    .line 191
    :catchall_0
    move-exception p0

    .line 192
    goto :goto_1

    .line 193
    :catchall_1
    move-exception p0

    .line 194
    :try_start_5
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 195
    :catchall_2
    move-exception v2

    .line 196
    :try_start_6
    invoke-static {v0, p0}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 197
    .line 198
    .line 199
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 200
    :goto_1
    :try_start_7
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 201
    :catchall_3
    move-exception v0

    .line 202
    :try_start_8
    invoke-static {p1, p0}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 203
    .line 204
    .line 205
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 206
    :catchall_4
    const/4 p0, 0x0

    .line 207
    invoke-static {v1, p2, p0}, Luo;->v(Lj01;Lg60;Z)V

    .line 208
    .line 209
    .line 210
    return-void
.end method

.method public static final v(Lj01;Lg60;Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lj01;->V:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x1

    .line 7
    iput-boolean v0, p0, Lj01;->V:Z

    .line 8
    .line 9
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p1, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public static w(Landroid/content/Context;Z)V
    .locals 11

    .line 1
    const-string v0, "{}"

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    const-string v1, "lindy_bg"

    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    const/4 v4, 0x1

    .line 14
    if-nez p1, :cond_0

    .line 15
    .line 16
    const-string v5, "briefOn"

    .line 17
    .line 18
    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 19
    .line 20
    .line 21
    move-result v5

    .line 22
    if-nez v5, :cond_0

    .line 23
    .line 24
    goto/16 :goto_4

    .line 25
    .line 26
    :cond_0
    new-instance v5, Ljava/text/SimpleDateFormat;

    .line 27
    .line 28
    const-string v6, "yyyy-MM-dd"

    .line 29
    .line 30
    sget-object v7, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 31
    .line 32
    invoke-direct {v5, v6, v7}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    .line 33
    .line 34
    .line 35
    new-instance v6, Ljava/util/Date;

    .line 36
    .line 37
    invoke-direct {v6}, Ljava/util/Date;-><init>()V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v5, v6}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v5

    .line 44
    :try_start_0
    new-instance v6, Lorg/json/JSONObject;

    .line 45
    .line 46
    const-string v7, "briefDays"

    .line 47
    .line 48
    invoke-interface {v1, v7, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v7

    .line 52
    if-nez v7, :cond_1

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_1
    move-object v0, v7

    .line 56
    :goto_0
    invoke-direct {v6, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    .line 58
    .line 59
    goto :goto_1

    .line 60
    :catch_0
    new-instance v6, Lorg/json/JSONObject;

    .line 61
    .line 62
    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    .line 63
    .line 64
    .line 65
    :goto_1
    invoke-virtual {v6, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 70
    .line 71
    .line 72
    move-result-wide v5

    .line 73
    const-string v7, "briefSync"

    .line 74
    .line 75
    const-wide/16 v8, 0x0

    .line 76
    .line 77
    invoke-interface {v1, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 78
    .line 79
    .line 80
    move-result-wide v7

    .line 81
    sub-long/2addr v5, v7

    .line 82
    const-wide/32 v7, 0x2932e000

    .line 83
    .line 84
    .line 85
    cmp-long v1, v5, v7

    .line 86
    .line 87
    if-gez v1, :cond_2

    .line 88
    .line 89
    goto :goto_2

    .line 90
    :cond_2
    move v4, v2

    .line 91
    :goto_2
    if-eqz v0, :cond_6

    .line 92
    .line 93
    if-nez v4, :cond_3

    .line 94
    .line 95
    goto :goto_3

    .line 96
    :cond_3
    const-string v1, "skip"

    .line 97
    .line 98
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    if-eqz v1, :cond_4

    .line 103
    .line 104
    if-nez p1, :cond_4

    .line 105
    .line 106
    goto :goto_4

    .line 107
    :cond_4
    const-string v1, "l"

    .line 108
    .line 109
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 110
    .line 111
    .line 112
    move-result-object v1

    .line 113
    if-nez v1, :cond_5

    .line 114
    .line 115
    new-instance v1, Lorg/json/JSONArray;

    .line 116
    .line 117
    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 118
    .line 119
    .line 120
    :cond_5
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 121
    .line 122
    .line 123
    move-result v4

    .line 124
    invoke-static {v2, v4}, Lrg2;->b(II)Loh0;

    .line 125
    .line 126
    .line 127
    move-result-object v5

    .line 128
    new-instance v9, Lh;

    .line 129
    .line 130
    const/16 v2, 0xd

    .line 131
    .line 132
    invoke-direct {v9, v2, v1}, Lh;-><init>(ILjava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    const/16 v10, 0x1e

    .line 136
    .line 137
    const-string v6, "\n"

    .line 138
    .line 139
    const/4 v7, 0x0

    .line 140
    const/4 v8, 0x0

    .line 141
    invoke-static/range {v5 .. v10}, Lfm;->q(Ljava/lang/Iterable;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ll90;I)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v7

    .line 145
    const-string v1, "t"

    .line 146
    .line 147
    const-string v2, "Dein Tag"

    .line 148
    .line 149
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v6

    .line 153
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    .line 155
    .line 156
    const-string v8, "tab:start"

    .line 157
    .line 158
    const-string v4, "lindy_brief"

    .line 159
    .line 160
    const/16 v5, 0x1005

    .line 161
    .line 162
    move-object v3, p0

    .line 163
    invoke-static/range {v3 .. v8}, Luo;->s(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    return-void

    .line 167
    :cond_6
    :goto_3
    if-eqz p1, :cond_7

    .line 168
    .line 169
    const-string v7, "F\u00fcr heute hat LIndy noch keine \u00dcbersicht. \u00d6ffne kurz die App, dann ist sie da."

    .line 170
    .line 171
    const-string v8, "tab:start"

    .line 172
    .line 173
    const-string v4, "lindy_brief"

    .line 174
    .line 175
    const/16 v5, 0x1005

    .line 176
    .line 177
    const-string v6, "Tages\u00fcbersicht"

    .line 178
    .line 179
    move-object v3, p0

    .line 180
    invoke-static/range {v3 .. v8}, Luo;->s(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    .line 182
    .line 183
    :cond_7
    :goto_4
    return-void
.end method

.method public static x(Landroid/os/Handler;Lxi;J)Z
    .locals 1

    .line 1
    const-string v0, "retry_token"

    .line 2
    .line 3
    invoke-virtual {p0, p1, v0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public static y(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string v0, "lindy_bg"

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public static final z(Lat/noah/mindy_glass/MainActivity;Landroid/content/Context;Lmq0;Lg60;)V
    .locals 26

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v6, p3

    .line 8
    .line 9
    const-string v3, "android.provider.extra.APP_PACKAGE"

    .line 10
    .line 11
    const-string v4, "planError"

    .line 12
    .line 13
    const-string v5, "watches"

    .line 14
    .line 15
    const-string v7, "authFailed"

    .line 16
    .line 17
    const-string v8, "lastError"

    .line 18
    .line 19
    const-string v9, "lastRun"

    .line 20
    .line 21
    const-string v10, "refresh"

    .line 22
    .line 23
    const-string v11, "access"

    .line 24
    .line 25
    const-string v12, "dirty"

    .line 26
    .line 27
    const-string v13, "android.permission.POST_NOTIFICATIONS"

    .line 28
    .line 29
    sget-object v14, Ljz;->V:Ljz;

    .line 30
    .line 31
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 32
    .line 33
    .line 34
    :try_start_0
    iget-object v15, v2, Lmq0;->a:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v15}, Ljava/lang/String;->hashCode()I

    .line 37
    .line 38
    .line 39
    move-result v16
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    move-object/from16 v17, v14

    .line 41
    .line 42
    const-string v14, "android.intent.action.VIEW"

    .line 43
    .line 44
    move-object/from16 v18, v3

    .line 45
    .line 46
    const-string v3, "path"

    .line 47
    .line 48
    move-object/from16 v19, v4

    .line 49
    .line 50
    const-class v4, Landroid/os/PowerManager;

    .line 51
    .line 52
    move-object/from16 v20, v5

    .line 53
    .line 54
    const-string v21, "{}"

    .line 55
    .line 56
    const-string v5, "android.permission.ACCESS_COARSE_LOCATION"

    .line 57
    .line 58
    const-string v22, ""

    .line 59
    .line 60
    move-object/from16 v23, v7

    .line 61
    .line 62
    const-string v7, "package:"

    .line 63
    .line 64
    sparse-switch v16, :sswitch_data_0

    .line 65
    .line 66
    .line 67
    goto/16 :goto_1c

    .line 68
    .line 69
    :sswitch_0
    :try_start_1
    const-string v0, "batteryFree"

    .line 70
    .line 71
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v0

    .line 75
    if-nez v0, :cond_0

    .line 76
    .line 77
    goto/16 :goto_1c

    .line 78
    .line 79
    :cond_0
    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v0

    .line 83
    check-cast v0, Landroid/os/PowerManager;

    .line 84
    .line 85
    if-eqz v0, :cond_1

    .line 86
    .line 87
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->isIgnoringBatteryOptimizations(Ljava/lang/String;)Z

    .line 92
    .line 93
    .line 94
    move-result v7

    .line 95
    goto :goto_0

    .line 96
    :catch_0
    move-exception v0

    .line 97
    goto/16 :goto_1d

    .line 98
    .line 99
    :cond_1
    const/4 v7, 0x1

    .line 100
    :goto_0
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    return-void

    .line 108
    :sswitch_1
    const-string v1, "lockCaps"

    .line 109
    .line 110
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v1

    .line 114
    if-nez v1, :cond_2

    .line 115
    .line 116
    goto/16 :goto_1c

    .line 117
    .line 118
    :cond_2
    invoke-static {v0}, Luo;->r(Lat/noah/mindy_glass/MainActivity;)Ljava/lang/String;

    .line 119
    .line 120
    .line 121
    move-result-object v0

    .line 122
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    :sswitch_2
    const-string v2, "location"

    .line 127
    .line 128
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 129
    .line 130
    .line 131
    move-result v2

    .line 132
    if-nez v2, :cond_3

    .line 133
    .line 134
    goto/16 :goto_1c

    .line 135
    .line 136
    :cond_3
    invoke-virtual {v0, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    .line 137
    .line 138
    .line 139
    move-result v0

    .line 140
    if-eqz v0, :cond_4

    .line 141
    .line 142
    const/4 v2, 0x0

    .line 143
    invoke-virtual {v6, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 144
    .line 145
    .line 146
    return-void

    .line 147
    :cond_4
    const-class v0, Landroid/location/LocationManager;

    .line 148
    .line 149
    invoke-virtual {v1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    check-cast v0, Landroid/location/LocationManager;

    .line 154
    .line 155
    if-eqz v0, :cond_6

    .line 156
    .line 157
    const/4 v2, 0x1

    .line 158
    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->getProviders(Z)Ljava/util/List;

    .line 159
    .line 160
    .line 161
    move-result-object v3

    .line 162
    if-nez v3, :cond_5

    .line 163
    .line 164
    goto :goto_1

    .line 165
    :cond_5
    move-object v14, v3

    .line 166
    goto :goto_2

    .line 167
    :cond_6
    :goto_1
    move-object/from16 v14, v17

    .line 168
    .line 169
    :goto_2
    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 170
    .line 171
    .line 172
    move-result-object v2

    .line 173
    const/4 v3, 0x0

    .line 174
    :cond_7
    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 175
    .line 176
    .line 177
    move-result v4

    .line 178
    if-eqz v4, :cond_b

    .line 179
    .line 180
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    move-result-object v4

    .line 184
    check-cast v4, Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 185
    .line 186
    if-eqz v0, :cond_8

    .line 187
    .line 188
    :try_start_2
    invoke-virtual {v0, v4}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    .line 189
    .line 190
    .line 191
    move-result-object v4
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 192
    goto :goto_4

    .line 193
    :catch_1
    :cond_8
    const/4 v4, 0x0

    .line 194
    :goto_4
    if-nez v4, :cond_9

    .line 195
    .line 196
    goto :goto_3

    .line 197
    :cond_9
    if-eqz v3, :cond_a

    .line 198
    .line 199
    :try_start_3
    invoke-virtual {v4}, Landroid/location/Location;->getTime()J

    .line 200
    .line 201
    .line 202
    move-result-wide v7

    .line 203
    invoke-virtual {v3}, Landroid/location/Location;->getTime()J

    .line 204
    .line 205
    .line 206
    move-result-wide v9

    .line 207
    cmp-long v5, v7, v9

    .line 208
    .line 209
    if-lez v5, :cond_7

    .line 210
    .line 211
    :cond_a
    move-object v3, v4

    .line 212
    goto :goto_3

    .line 213
    :cond_b
    if-eqz v3, :cond_c

    .line 214
    .line 215
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 216
    .line 217
    .line 218
    move-result-wide v4

    .line 219
    invoke-virtual {v3}, Landroid/location/Location;->getTime()J

    .line 220
    .line 221
    .line 222
    move-result-wide v7

    .line 223
    sub-long/2addr v4, v7

    .line 224
    const-wide/32 v7, 0xa4cb80

    .line 225
    .line 226
    .line 227
    cmp-long v2, v4, v7

    .line 228
    .line 229
    if-gez v2, :cond_c

    .line 230
    .line 231
    const/4 v2, 0x1

    .line 232
    goto :goto_5

    .line 233
    :cond_c
    const/4 v2, 0x0

    .line 234
    :goto_5
    const-string v4, "network"

    .line 235
    .line 236
    if-eqz v3, :cond_d

    .line 237
    .line 238
    invoke-virtual {v3}, Landroid/location/Location;->getLatitude()D

    .line 239
    .line 240
    .line 241
    move-result-wide v7

    .line 242
    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 243
    .line 244
    .line 245
    move-result-object v5

    .line 246
    invoke-virtual {v3}, Landroid/location/Location;->getLongitude()D

    .line 247
    .line 248
    .line 249
    move-result-wide v7

    .line 250
    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 251
    .line 252
    .line 253
    move-result-object v3

    .line 254
    filled-new-array {v5, v3}, [Ljava/lang/Double;

    .line 255
    .line 256
    .line 257
    move-result-object v3

    .line 258
    invoke-static {v3}, Lgm;->c([Ljava/lang/Object;)Ljava/util/List;

    .line 259
    .line 260
    .line 261
    move-result-object v3

    .line 262
    goto :goto_6

    .line 263
    :cond_d
    const/4 v3, 0x0

    .line 264
    :goto_6
    if-nez v2, :cond_f

    .line 265
    .line 266
    if-eqz v0, :cond_f

    .line 267
    .line 268
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 269
    .line 270
    const/16 v5, 0x1e

    .line 271
    .line 272
    if-lt v2, v5, :cond_f

    .line 273
    .line 274
    invoke-virtual {v0, v4}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    .line 275
    .line 276
    .line 277
    move-result v2

    .line 278
    if-nez v2, :cond_e

    .line 279
    .line 280
    goto :goto_7

    .line 281
    :cond_e
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 282
    .line 283
    const/4 v4, 0x0

    .line 284
    invoke-direct {v2, v4}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    .line 285
    .line 286
    .line 287
    new-instance v4, Landroid/os/Handler;

    .line 288
    .line 289
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 290
    .line 291
    .line 292
    move-result-object v5

    .line 293
    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 294
    .line 295
    .line 296
    new-instance v5, Lf;

    .line 297
    .line 298
    const/16 v7, 0xa

    .line 299
    .line 300
    invoke-direct {v5, v2, v6, v3, v7}, Lf;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 301
    .line 302
    .line 303
    const-wide/16 v7, 0x2710

    .line 304
    .line 305
    invoke-virtual {v4, v5, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 306
    .line 307
    .line 308
    :try_start_4
    invoke-static {v1}, Lo60;->l(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    .line 309
    .line 310
    .line 311
    move-result-object v1

    .line 312
    new-instance v4, Lnm0;

    .line 313
    .line 314
    invoke-direct {v4, v2, v6, v3}, Lnm0;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Lg60;Ljava/util/List;)V

    .line 315
    .line 316
    .line 317
    invoke-static {v0, v1, v4}, Lkm0;->g(Landroid/location/LocationManager;Ljava/util/concurrent/Executor;Lnm0;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 318
    .line 319
    .line 320
    goto/16 :goto_1e

    .line 321
    .line 322
    :catch_2
    const/4 v0, 0x1

    .line 323
    const/4 v4, 0x0

    .line 324
    :try_start_5
    invoke-virtual {v2, v4, v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 325
    .line 326
    .line 327
    move-result v0

    .line 328
    if-eqz v0, :cond_55

    .line 329
    .line 330
    invoke-virtual {v6, v3}, Lg60;->d(Ljava/lang/Object;)V

    .line 331
    .line 332
    .line 333
    goto/16 :goto_1e

    .line 334
    .line 335
    :cond_f
    :goto_7
    invoke-virtual {v6, v3}, Lg60;->d(Ljava/lang/Object;)V

    .line 336
    .line 337
    .line 338
    goto/16 :goto_1e

    .line 339
    .line 340
    :sswitch_3
    const-string v0, "nfcSent"

    .line 341
    .line 342
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 343
    .line 344
    .line 345
    move-result v0

    .line 346
    if-nez v0, :cond_10

    .line 347
    .line 348
    goto/16 :goto_1c

    .line 349
    .line 350
    :cond_10
    sget-object v0, Lum0;->a:[B

    .line 351
    .line 352
    sget v0, Lum0;->d:I

    .line 353
    .line 354
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 355
    .line 356
    .line 357
    move-result-object v0

    .line 358
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 359
    .line 360
    .line 361
    return-void

    .line 362
    :sswitch_4
    const-string v1, "nfcSend"

    .line 363
    .line 364
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 365
    .line 366
    .line 367
    move-result v1

    .line 368
    if-nez v1, :cond_11

    .line 369
    .line 370
    goto/16 :goto_1c

    .line 371
    .line 372
    :cond_11
    sget-object v1, Lum0;->a:[B

    .line 373
    .line 374
    iget-object v1, v2, Lmq0;->b:Ljava/lang/Object;

    .line 375
    .line 376
    instance-of v2, v1, Ljava/lang/String;

    .line 377
    .line 378
    if-eqz v2, :cond_12

    .line 379
    .line 380
    check-cast v1, Ljava/lang/String;

    .line 381
    .line 382
    goto :goto_8

    .line 383
    :cond_12
    const/4 v1, 0x0

    .line 384
    :goto_8
    if-nez v1, :cond_13

    .line 385
    .line 386
    move-object/from16 v1, v22

    .line 387
    .line 388
    :cond_13
    invoke-static {v0, v1}, Lum0;->d(Lat/noah/mindy_glass/MainActivity;Ljava/lang/String;)V

    .line 389
    .line 390
    .line 391
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 392
    .line 393
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 394
    .line 395
    .line 396
    return-void

    .line 397
    :sswitch_5
    const-string v0, "briefTest"

    .line 398
    .line 399
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 400
    .line 401
    .line 402
    move-result v0

    .line 403
    if-nez v0, :cond_14

    .line 404
    .line 405
    goto/16 :goto_1c

    .line 406
    .line 407
    :cond_14
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 408
    .line 409
    .line 410
    const/4 v0, 0x1

    .line 411
    invoke-static {v1, v0}, Luo;->w(Landroid/content/Context;Z)V

    .line 412
    .line 413
    .line 414
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 415
    .line 416
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 417
    .line 418
    .line 419
    return-void

    .line 420
    :sswitch_6
    const-string v1, "authenticate"

    .line 421
    .line 422
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 423
    .line 424
    .line 425
    move-result v1

    .line 426
    if-nez v1, :cond_15

    .line 427
    .line 428
    goto/16 :goto_1c

    .line 429
    .line 430
    :cond_15
    const-string v1, "reason"

    .line 431
    .line 432
    invoke-virtual {v2, v1}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 433
    .line 434
    .line 435
    move-result-object v1

    .line 436
    check-cast v1, Ljava/lang/String;

    .line 437
    .line 438
    if-nez v1, :cond_16

    .line 439
    .line 440
    const-string v1, "LIndy entsperren"

    .line 441
    .line 442
    :cond_16
    const-string v3, "mode"

    .line 443
    .line 444
    invoke-virtual {v2, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 445
    .line 446
    .line 447
    move-result-object v2

    .line 448
    check-cast v2, Ljava/lang/String;

    .line 449
    .line 450
    if-nez v2, :cond_17

    .line 451
    .line 452
    const-string v2, "device"

    .line 453
    .line 454
    :cond_17
    invoke-static {v0, v1, v2, v6}, Luo;->a(Lat/noah/mindy_glass/MainActivity;Ljava/lang/String;Ljava/lang/String;Lg60;)V

    .line 455
    .line 456
    .line 457
    return-void

    .line 458
    :sswitch_7
    const-string v1, "nfcState"

    .line 459
    .line 460
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 461
    .line 462
    .line 463
    move-result v1

    .line 464
    if-nez v1, :cond_18

    .line 465
    .line 466
    goto/16 :goto_1c

    .line 467
    .line 468
    :cond_18
    invoke-static {v0}, Lum0;->f(Lat/noah/mindy_glass/MainActivity;)I

    .line 469
    .line 470
    .line 471
    move-result v0

    .line 472
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 473
    .line 474
    .line 475
    move-result-object v0

    .line 476
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 477
    .line 478
    .line 479
    return-void

    .line 480
    :sswitch_8
    const-string v0, "testNotify"

    .line 481
    .line 482
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 483
    .line 484
    .line 485
    move-result v0

    .line 486
    if-nez v0, :cond_19

    .line 487
    .line 488
    goto/16 :goto_1c

    .line 489
    .line 490
    :cond_19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 491
    .line 492
    .line 493
    const-string v1, "lindy_remind"

    .line 494
    .line 495
    const-string v3, "LIndy"

    .line 496
    .line 497
    const-string v4, "So sehen Benachrichtigungen von LIndy aus. \ud83d\udc4b"

    .line 498
    .line 499
    const-string v5, "tab:untis"

    .line 500
    .line 501
    const/16 v2, 0x2329

    .line 502
    .line 503
    move-object/from16 v0, p1

    .line 504
    .line 505
    invoke-static/range {v0 .. v5}, Luo;->s(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    .line 507
    .line 508
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 509
    .line 510
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 511
    .line 512
    .line 513
    return-void

    .line 514
    :sswitch_9
    const-string v0, "pauseSet"

    .line 515
    .line 516
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 517
    .line 518
    .line 519
    move-result v0

    .line 520
    if-nez v0, :cond_1a

    .line 521
    .line 522
    goto/16 :goto_1c

    .line 523
    .line 524
    :cond_1a
    iget-object v0, v2, Lmq0;->b:Ljava/lang/Object;

    .line 525
    .line 526
    instance-of v2, v0, Ljava/lang/String;

    .line 527
    .line 528
    if-eqz v2, :cond_1b

    .line 529
    .line 530
    check-cast v0, Ljava/lang/String;

    .line 531
    .line 532
    goto :goto_9

    .line 533
    :cond_1b
    const/4 v0, 0x0

    .line 534
    :goto_9
    if-nez v0, :cond_1c

    .line 535
    .line 536
    move-object/from16 v0, v21

    .line 537
    .line 538
    :cond_1c
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 539
    .line 540
    .line 541
    new-instance v2, Lorg/json/JSONObject;

    .line 542
    .line 543
    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 544
    .line 545
    .line 546
    invoke-static {v1, v2}, Luo;->C(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 547
    .line 548
    .line 549
    invoke-static {v1}, Luo;->K(Landroid/content/Context;)V

    .line 550
    .line 551
    .line 552
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 553
    .line 554
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 555
    .line 556
    .line 557
    return-void

    .line 558
    :sswitch_a
    const-string v2, "requestNotify"

    .line 559
    .line 560
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 561
    .line 562
    .line 563
    move-result v2

    .line 564
    if-nez v2, :cond_1d

    .line 565
    .line 566
    goto/16 :goto_1c

    .line 567
    .line 568
    :cond_1d
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 569
    .line 570
    const/16 v3, 0x21

    .line 571
    .line 572
    if-lt v2, v3, :cond_1e

    .line 573
    .line 574
    invoke-virtual {v0, v13}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    .line 575
    .line 576
    .line 577
    move-result v2

    .line 578
    if-eqz v2, :cond_1e

    .line 579
    .line 580
    filled-new-array {v13}, [Ljava/lang/String;

    .line 581
    .line 582
    .line 583
    move-result-object v2

    .line 584
    const/4 v3, 0x7

    .line 585
    invoke-virtual {v0, v2, v3}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    .line 586
    .line 587
    .line 588
    :cond_1e
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 589
    .line 590
    .line 591
    invoke-static {v1}, Luo;->t(Landroid/content/Context;)Z

    .line 592
    .line 593
    .line 594
    move-result v0

    .line 595
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 596
    .line 597
    .line 598
    move-result-object v0

    .line 599
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 600
    .line 601
    .line 602
    return-void

    .line 603
    :sswitch_b
    const-string v0, "installApk"

    .line 604
    .line 605
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 606
    .line 607
    .line 608
    move-result v0

    .line 609
    if-nez v0, :cond_1f

    .line 610
    .line 611
    goto/16 :goto_1c

    .line 612
    .line 613
    :cond_1f
    invoke-virtual {v2, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 614
    .line 615
    .line 616
    move-result-object v0

    .line 617
    check-cast v0, Ljava/lang/String;

    .line 618
    .line 619
    if-nez v0, :cond_20

    .line 620
    .line 621
    move-object/from16 v0, v22

    .line 622
    .line 623
    :cond_20
    new-instance v2, Ljava/lang/Thread;

    .line 624
    .line 625
    new-instance v3, Lf;

    .line 626
    .line 627
    const/16 v4, 0x9

    .line 628
    .line 629
    invoke-direct {v3, v1, v0, v6, v4}, Lf;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 630
    .line 631
    .line 632
    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 633
    .line 634
    .line 635
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 636
    .line 637
    .line 638
    return-void

    .line 639
    :sswitch_c
    const-string v0, "powerSave"

    .line 640
    .line 641
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 642
    .line 643
    .line 644
    move-result v0

    .line 645
    if-nez v0, :cond_21

    .line 646
    .line 647
    goto/16 :goto_1c

    .line 648
    .line 649
    :cond_21
    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 650
    .line 651
    .line 652
    move-result-object v0

    .line 653
    check-cast v0, Landroid/os/PowerManager;

    .line 654
    .line 655
    if-eqz v0, :cond_22

    .line 656
    .line 657
    invoke-virtual {v0}, Landroid/os/PowerManager;->isPowerSaveMode()Z

    .line 658
    .line 659
    .line 660
    move-result v7

    .line 661
    goto :goto_a

    .line 662
    :cond_22
    const/4 v7, 0x0

    .line 663
    :goto_a
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 664
    .line 665
    .line 666
    move-result-object v0

    .line 667
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 668
    .line 669
    .line 670
    return-void

    .line 671
    :sswitch_d
    const-string v0, "canInstall"

    .line 672
    .line 673
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 674
    .line 675
    .line 676
    move-result v0

    .line 677
    if-nez v0, :cond_23

    .line 678
    .line 679
    goto/16 :goto_1c

    .line 680
    .line 681
    :cond_23
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 682
    .line 683
    const/16 v2, 0x1a

    .line 684
    .line 685
    if-lt v0, v2, :cond_25

    .line 686
    .line 687
    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 688
    .line 689
    .line 690
    move-result-object v0

    .line 691
    invoke-static {v0}, Ly0;->B(Landroid/content/pm/PackageManager;)Z

    .line 692
    .line 693
    .line 694
    move-result v0

    .line 695
    if-eqz v0, :cond_24

    .line 696
    .line 697
    goto :goto_b

    .line 698
    :cond_24
    const/4 v7, 0x0

    .line 699
    goto :goto_c

    .line 700
    :cond_25
    :goto_b
    const/4 v7, 0x1

    .line 701
    :goto_c
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 702
    .line 703
    .line 704
    move-result-object v0

    .line 705
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 706
    .line 707
    .line 708
    return-void

    .line 709
    :sswitch_e
    const-string v0, "bgTakeTokens"

    .line 710
    .line 711
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 712
    .line 713
    .line 714
    move-result v0

    .line 715
    if-nez v0, :cond_26

    .line 716
    .line 717
    goto/16 :goto_1c

    .line 718
    .line 719
    :cond_26
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 720
    .line 721
    .line 722
    invoke-static {v1}, Luo;->y(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 723
    .line 724
    .line 725
    move-result-object v0

    .line 726
    const/4 v4, 0x0

    .line 727
    invoke-interface {v0, v12, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 728
    .line 729
    .line 730
    move-result v1

    .line 731
    if-eqz v1, :cond_27

    .line 732
    .line 733
    new-instance v1, Lorg/json/JSONObject;

    .line 734
    .line 735
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 736
    .line 737
    .line 738
    const/4 v2, 0x0

    .line 739
    invoke-interface {v0, v11, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 740
    .line 741
    .line 742
    move-result-object v3

    .line 743
    invoke-virtual {v1, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 744
    .line 745
    .line 746
    invoke-interface {v0, v10, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 747
    .line 748
    .line 749
    move-result-object v3

    .line 750
    invoke-virtual {v1, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 751
    .line 752
    .line 753
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 754
    .line 755
    .line 756
    move-result-object v0

    .line 757
    const/4 v4, 0x0

    .line 758
    invoke-interface {v0, v12, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 759
    .line 760
    .line 761
    move-result-object v0

    .line 762
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 763
    .line 764
    .line 765
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 766
    .line 767
    .line 768
    move-result-object v0

    .line 769
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 770
    .line 771
    .line 772
    return-void

    .line 773
    :cond_27
    const/4 v2, 0x0

    .line 774
    invoke-virtual {v6, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 775
    .line 776
    .line 777
    return-void

    .line 778
    :sswitch_f
    const-string v0, "briefSet"

    .line 779
    .line 780
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 781
    .line 782
    .line 783
    move-result v0

    .line 784
    if-nez v0, :cond_28

    .line 785
    .line 786
    goto/16 :goto_1c

    .line 787
    .line 788
    :cond_28
    iget-object v0, v2, Lmq0;->b:Ljava/lang/Object;

    .line 789
    .line 790
    instance-of v2, v0, Ljava/lang/String;

    .line 791
    .line 792
    if-eqz v2, :cond_29

    .line 793
    .line 794
    check-cast v0, Ljava/lang/String;

    .line 795
    .line 796
    goto :goto_d

    .line 797
    :cond_29
    const/4 v0, 0x0

    .line 798
    :goto_d
    if-nez v0, :cond_2a

    .line 799
    .line 800
    move-object/from16 v0, v21

    .line 801
    .line 802
    :cond_2a
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 803
    .line 804
    .line 805
    new-instance v2, Lorg/json/JSONObject;

    .line 806
    .line 807
    invoke-direct {v2, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 808
    .line 809
    .line 810
    invoke-static {v1, v2}, Luo;->A(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 811
    .line 812
    .line 813
    invoke-static {v1}, Luo;->E(Landroid/content/Context;)V

    .line 814
    .line 815
    .line 816
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 817
    .line 818
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 819
    .line 820
    .line 821
    return-void

    .line 822
    :sswitch_10
    const-string v1, "requestLocation"

    .line 823
    .line 824
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 825
    .line 826
    .line 827
    move-result v1

    .line 828
    if-nez v1, :cond_2b

    .line 829
    .line 830
    goto/16 :goto_1c

    .line 831
    .line 832
    :cond_2b
    invoke-virtual {v0, v5}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    .line 833
    .line 834
    .line 835
    move-result v1

    .line 836
    if-nez v1, :cond_2c

    .line 837
    .line 838
    const/4 v7, 0x1

    .line 839
    goto :goto_e

    .line 840
    :cond_2c
    const/4 v7, 0x0

    .line 841
    :goto_e
    if-nez v7, :cond_2d

    .line 842
    .line 843
    filled-new-array {v5}, [Ljava/lang/String;

    .line 844
    .line 845
    .line 846
    move-result-object v1

    .line 847
    const/16 v2, 0x8

    .line 848
    .line 849
    invoke-virtual {v0, v1, v2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    .line 850
    .line 851
    .line 852
    :cond_2d
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 853
    .line 854
    .line 855
    move-result-object v0

    .line 856
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 857
    .line 858
    .line 859
    return-void

    .line 860
    :sswitch_11
    const-string v1, "nfcSettings"

    .line 861
    .line 862
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 863
    .line 864
    .line 865
    move-result v1

    .line 866
    if-nez v1, :cond_2e

    .line 867
    .line 868
    goto/16 :goto_1c

    .line 869
    .line 870
    :cond_2e
    invoke-static {v0}, Lum0;->e(Lat/noah/mindy_glass/MainActivity;)V

    .line 871
    .line 872
    .line 873
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 874
    .line 875
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 876
    .line 877
    .line 878
    return-void

    .line 879
    :sswitch_12
    const-string v1, "nfcReceiveStop"

    .line 880
    .line 881
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 882
    .line 883
    .line 884
    move-result v1

    .line 885
    if-nez v1, :cond_2f

    .line 886
    .line 887
    goto/16 :goto_1c

    .line 888
    .line 889
    :cond_2f
    invoke-static {v0}, Lum0;->g(Lat/noah/mindy_glass/MainActivity;)V

    .line 890
    .line 891
    .line 892
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 893
    .line 894
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 895
    .line 896
    .line 897
    return-void

    .line 898
    :sswitch_13
    const-string v1, "nfcSendStop"

    .line 899
    .line 900
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 901
    .line 902
    .line 903
    move-result v1

    .line 904
    if-nez v1, :cond_30

    .line 905
    .line 906
    goto/16 :goto_1c

    .line 907
    .line 908
    :cond_30
    invoke-static {v0}, Lum0;->h(Lat/noah/mindy_glass/MainActivity;)V

    .line 909
    .line 910
    .line 911
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 912
    .line 913
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 914
    .line 915
    .line 916
    return-void

    .line 917
    :sswitch_14
    const-string v1, "setRefresh"

    .line 918
    .line 919
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 920
    .line 921
    .line 922
    move-result v1

    .line 923
    if-nez v1, :cond_31

    .line 924
    .line 925
    goto/16 :goto_1c

    .line 926
    .line 927
    :cond_31
    const-string v1, "hz"

    .line 928
    .line 929
    invoke-virtual {v2, v1}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 930
    .line 931
    .line 932
    move-result-object v1

    .line 933
    check-cast v1, Ljava/lang/Integer;

    .line 934
    .line 935
    if-eqz v1, :cond_32

    .line 936
    .line 937
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 938
    .line 939
    .line 940
    move-result v7

    .line 941
    goto :goto_f

    .line 942
    :cond_32
    const/4 v7, 0x0

    .line 943
    :goto_f
    invoke-static {v0, v7}, Luo;->G(Lat/noah/mindy_glass/MainActivity;I)V

    .line 944
    .line 945
    .line 946
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 947
    .line 948
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 949
    .line 950
    .line 951
    return-void

    .line 952
    :sswitch_15
    const-string v4, "openFile"

    .line 953
    .line 954
    invoke-virtual {v15, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 955
    .line 956
    .line 957
    move-result v4
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 958
    if-nez v4, :cond_33

    .line 959
    .line 960
    goto/16 :goto_1c

    .line 961
    .line 962
    :cond_33
    :try_start_6
    new-instance v4, Ljava/io/File;

    .line 963
    .line 964
    invoke-virtual {v2, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 965
    .line 966
    .line 967
    move-result-object v3

    .line 968
    check-cast v3, Ljava/lang/String;

    .line 969
    .line 970
    if-nez v3, :cond_34

    .line 971
    .line 972
    move-object/from16 v3, v22

    .line 973
    .line 974
    :cond_34
    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 975
    .line 976
    .line 977
    const-string v3, "mime"

    .line 978
    .line 979
    invoke-virtual {v2, v3}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 980
    .line 981
    .line 982
    move-result-object v2

    .line 983
    check-cast v2, Ljava/lang/String;

    .line 984
    .line 985
    if-nez v2, :cond_35

    .line 986
    .line 987
    const-string v2, "*/*"

    .line 988
    .line 989
    :cond_35
    const-class v3, Landroidx/core/content/FileProvider;

    .line 990
    .line 991
    sget v5, Landroidx/core/content/FileProvider;->V:I

    .line 992
    .line 993
    const-string v5, "getUriForFile"

    .line 994
    .line 995
    const/4 v7, 0x3

    .line 996
    new-array v8, v7, [Ljava/lang/Class;

    .line 997
    .line 998
    const-class v9, Landroid/content/Context;

    .line 999
    .line 1000
    const/16 v25, 0x0

    .line 1001
    .line 1002
    aput-object v9, v8, v25

    .line 1003
    .line 1004
    const-class v9, Ljava/lang/String;

    .line 1005
    .line 1006
    const/16 v24, 0x1

    .line 1007
    .line 1008
    aput-object v9, v8, v24

    .line 1009
    .line 1010
    const-class v9, Ljava/io/File;

    .line 1011
    .line 1012
    const/4 v10, 0x2

    .line 1013
    aput-object v9, v8, v10

    .line 1014
    .line 1015
    invoke-virtual {v3, v5, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 1016
    .line 1017
    .line 1018
    move-result-object v3

    .line 1019
    new-array v5, v7, [Ljava/lang/Object;

    .line 1020
    .line 1021
    const/16 v25, 0x0

    .line 1022
    .line 1023
    aput-object v1, v5, v25

    .line 1024
    .line 1025
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 1026
    .line 1027
    .line 1028
    move-result-object v1

    .line 1029
    new-instance v7, Ljava/lang/StringBuilder;

    .line 1030
    .line 1031
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 1032
    .line 1033
    .line 1034
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1035
    .line 1036
    .line 1037
    const-string v1, ".lindyfiles"

    .line 1038
    .line 1039
    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1040
    .line 1041
    .line 1042
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1043
    .line 1044
    .line 1045
    move-result-object v1

    .line 1046
    const/16 v24, 0x1

    .line 1047
    .line 1048
    aput-object v1, v5, v24

    .line 1049
    .line 1050
    aput-object v4, v5, v10

    .line 1051
    .line 1052
    const/4 v1, 0x0

    .line 1053
    invoke-virtual {v3, v1, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 1054
    .line 1055
    .line 1056
    move-result-object v3

    .line 1057
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1058
    .line 1059
    .line 1060
    check-cast v3, Landroid/net/Uri;

    .line 1061
    .line 1062
    new-instance v1, Landroid/content/Intent;

    .line 1063
    .line 1064
    invoke-direct {v1, v14}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1065
    .line 1066
    .line 1067
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 1068
    .line 1069
    .line 1070
    move-result-object v1

    .line 1071
    const v2, 0x10000001

    .line 1072
    .line 1073
    .line 1074
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1075
    .line 1076
    .line 1077
    move-result-object v1

    .line 1078
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1079
    .line 1080
    .line 1081
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 1082
    .line 1083
    .line 1084
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1085
    .line 1086
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3

    .line 1087
    .line 1088
    .line 1089
    return-void

    .line 1090
    :catch_3
    :try_start_7
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 1091
    .line 1092
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1093
    .line 1094
    .line 1095
    goto/16 :goto_1e

    .line 1096
    .line 1097
    :sswitch_16
    const-string v1, "nfcReceive"

    .line 1098
    .line 1099
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1100
    .line 1101
    .line 1102
    move-result v1

    .line 1103
    if-nez v1, :cond_36

    .line 1104
    .line 1105
    goto/16 :goto_1c

    .line 1106
    .line 1107
    :cond_36
    invoke-static {v0, v6}, Lum0;->c(Lat/noah/mindy_glass/MainActivity;Lg60;)V

    .line 1108
    .line 1109
    .line 1110
    return-void

    .line 1111
    :sswitch_17
    const-string v1, "biometricAvailable"

    .line 1112
    .line 1113
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1114
    .line 1115
    .line 1116
    move-result v1

    .line 1117
    if-nez v1, :cond_37

    .line 1118
    .line 1119
    goto/16 :goto_1c

    .line 1120
    .line 1121
    :cond_37
    invoke-static {v0}, Luo;->c(Lat/noah/mindy_glass/MainActivity;)Z

    .line 1122
    .line 1123
    .line 1124
    move-result v0

    .line 1125
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1126
    .line 1127
    .line 1128
    move-result-object v0

    .line 1129
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1130
    .line 1131
    .line 1132
    return-void

    .line 1133
    :sswitch_18
    const-string v0, "notifyAllowed"

    .line 1134
    .line 1135
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1136
    .line 1137
    .line 1138
    move-result v0

    .line 1139
    if-nez v0, :cond_38

    .line 1140
    .line 1141
    goto/16 :goto_1c

    .line 1142
    .line 1143
    :cond_38
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1144
    .line 1145
    .line 1146
    invoke-static {v1}, Luo;->t(Landroid/content/Context;)Z

    .line 1147
    .line 1148
    .line 1149
    move-result v0

    .line 1150
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1151
    .line 1152
    .line 1153
    move-result-object v0

    .line 1154
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1155
    .line 1156
    .line 1157
    return-void

    .line 1158
    :sswitch_19
    const-string v1, "keepOn"

    .line 1159
    .line 1160
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1161
    .line 1162
    .line 1163
    move-result v1

    .line 1164
    if-nez v1, :cond_39

    .line 1165
    .line 1166
    goto/16 :goto_1c

    .line 1167
    .line 1168
    :cond_39
    iget-object v1, v2, Lmq0;->b:Ljava/lang/Object;

    .line 1169
    .line 1170
    instance-of v2, v1, Ljava/lang/Boolean;

    .line 1171
    .line 1172
    if-eqz v2, :cond_3a

    .line 1173
    .line 1174
    check-cast v1, Ljava/lang/Boolean;

    .line 1175
    .line 1176
    goto :goto_10

    .line 1177
    :cond_3a
    const/4 v1, 0x0

    .line 1178
    :goto_10
    if-eqz v1, :cond_3b

    .line 1179
    .line 1180
    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1181
    .line 1182
    .line 1183
    move-result v7

    .line 1184
    goto :goto_11

    .line 1185
    :cond_3b
    const/4 v7, 0x0

    .line 1186
    :goto_11
    const/16 v1, 0x80

    .line 1187
    .line 1188
    if-eqz v7, :cond_3c

    .line 1189
    .line 1190
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 1191
    .line 1192
    .line 1193
    move-result-object v0

    .line 1194
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1195
    .line 1196
    .line 1197
    goto :goto_12

    .line 1198
    :cond_3c
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 1199
    .line 1200
    .line 1201
    move-result-object v0

    .line 1202
    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 1203
    .line 1204
    .line 1205
    :goto_12
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1206
    .line 1207
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1208
    .line 1209
    .line 1210
    return-void

    .line 1211
    :sswitch_1a
    const-string v2, "addTile"

    .line 1212
    .line 1213
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1214
    .line 1215
    .line 1216
    move-result v2

    .line 1217
    if-nez v2, :cond_3d

    .line 1218
    .line 1219
    goto/16 :goto_1c

    .line 1220
    .line 1221
    :cond_3d
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1222
    .line 1223
    const/16 v3, 0x21

    .line 1224
    .line 1225
    if-lt v2, v3, :cond_3f

    .line 1226
    .line 1227
    invoke-static {}, Lt3;->s()Ljava/lang/Class;

    .line 1228
    .line 1229
    .line 1230
    move-result-object v3

    .line 1231
    invoke-virtual {v1, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 1232
    .line 1233
    .line 1234
    move-result-object v3

    .line 1235
    invoke-static {v3}, Lt3;->c(Ljava/lang/Object;)Landroid/app/StatusBarManager;

    .line 1236
    .line 1237
    .line 1238
    move-result-object v7

    .line 1239
    if-eqz v7, :cond_3e

    .line 1240
    .line 1241
    new-instance v8, Landroid/content/ComponentName;

    .line 1242
    .line 1243
    const-class v3, Lat/noah/mindy_glass/LindyTile;

    .line 1244
    .line 1245
    invoke-direct {v8, v1, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 1246
    .line 1247
    .line 1248
    const-string v3, "string"

    .line 1249
    .line 1250
    const-string v4, "lindy_tile_name"

    .line 1251
    .line 1252
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 1253
    .line 1254
    .line 1255
    move-result-object v5

    .line 1256
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 1257
    .line 1258
    .line 1259
    move-result-object v9

    .line 1260
    invoke-virtual {v5, v4, v3, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 1261
    .line 1262
    .line 1263
    move-result v3

    .line 1264
    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    .line 1265
    .line 1266
    .line 1267
    move-result-object v9

    .line 1268
    const-string v3, "drawable"

    .line 1269
    .line 1270
    const-string v4, "lindy_t_lesson"

    .line 1271
    .line 1272
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 1273
    .line 1274
    .line 1275
    move-result-object v5

    .line 1276
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 1277
    .line 1278
    .line 1279
    move-result-object v10

    .line 1280
    invoke-virtual {v5, v4, v3, v10}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 1281
    .line 1282
    .line 1283
    move-result v3

    .line 1284
    invoke-static {v1, v3}, Landroid/graphics/drawable/Icon;->createWithResource(Landroid/content/Context;I)Landroid/graphics/drawable/Icon;

    .line 1285
    .line 1286
    .line 1287
    move-result-object v10

    .line 1288
    invoke-static {v0}, Lo60;->m(Lat/noah/mindy_glass/MainActivity;)Ljava/util/concurrent/Executor;

    .line 1289
    .line 1290
    .line 1291
    move-result-object v11

    .line 1292
    new-instance v12, Lmm0;

    .line 1293
    .line 1294
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 1295
    .line 1296
    .line 1297
    invoke-static/range {v7 .. v12}, Ll1;->o(Landroid/app/StatusBarManager;Landroid/content/ComponentName;Ljava/lang/String;Landroid/graphics/drawable/Icon;Ljava/util/concurrent/Executor;Lmm0;)V

    .line 1298
    .line 1299
    .line 1300
    :cond_3e
    const/16 v3, 0x21

    .line 1301
    .line 1302
    :cond_3f
    if-lt v2, v3, :cond_40

    .line 1303
    .line 1304
    const/4 v7, 0x1

    .line 1305
    goto :goto_13

    .line 1306
    :cond_40
    const/4 v7, 0x0

    .line 1307
    :goto_13
    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1308
    .line 1309
    .line 1310
    move-result-object v0

    .line 1311
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1312
    .line 1313
    .line 1314
    return-void

    .line 1315
    :sswitch_1b
    const-string v1, "systemColors"

    .line 1316
    .line 1317
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1318
    .line 1319
    .line 1320
    move-result v1

    .line 1321
    if-nez v1, :cond_41

    .line 1322
    .line 1323
    goto/16 :goto_1c

    .line 1324
    .line 1325
    :cond_41
    invoke-static {v0}, Luo;->J(Lat/noah/mindy_glass/MainActivity;)Ljava/util/ArrayList;

    .line 1326
    .line 1327
    .line 1328
    move-result-object v0

    .line 1329
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1330
    .line 1331
    .line 1332
    return-void

    .line 1333
    :sswitch_1c
    const-string v1, "openUrl"

    .line 1334
    .line 1335
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1336
    .line 1337
    .line 1338
    move-result v1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    .line 1339
    if-nez v1, :cond_42

    .line 1340
    .line 1341
    goto/16 :goto_1c

    .line 1342
    .line 1343
    :cond_42
    :try_start_8
    new-instance v1, Landroid/content/Intent;

    .line 1344
    .line 1345
    iget-object v2, v2, Lmq0;->b:Ljava/lang/Object;

    .line 1346
    .line 1347
    instance-of v3, v2, Ljava/lang/String;

    .line 1348
    .line 1349
    if-eqz v3, :cond_43

    .line 1350
    .line 1351
    check-cast v2, Ljava/lang/String;

    .line 1352
    .line 1353
    goto :goto_14

    .line 1354
    :cond_43
    const/4 v2, 0x0

    .line 1355
    :goto_14
    if-nez v2, :cond_44

    .line 1356
    .line 1357
    goto :goto_15

    .line 1358
    :cond_44
    move-object/from16 v22, v2

    .line 1359
    .line 1360
    :goto_15
    invoke-static/range {v22 .. v22}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 1361
    .line 1362
    .line 1363
    move-result-object v2

    .line 1364
    invoke-direct {v1, v14, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1365
    .line 1366
    .line 1367
    const/high16 v2, 0x10000000

    .line 1368
    .line 1369
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1370
    .line 1371
    .line 1372
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 1373
    .line 1374
    .line 1375
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1376
    .line 1377
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_4

    .line 1378
    .line 1379
    .line 1380
    return-void

    .line 1381
    :catch_4
    :try_start_9
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 1382
    .line 1383
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1384
    .line 1385
    .line 1386
    goto/16 :goto_1e

    .line 1387
    .line 1388
    :sswitch_1d
    const-string v0, "bgStatus"

    .line 1389
    .line 1390
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1391
    .line 1392
    .line 1393
    move-result v0

    .line 1394
    if-nez v0, :cond_45

    .line 1395
    .line 1396
    goto/16 :goto_1c

    .line 1397
    .line 1398
    :cond_45
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1399
    .line 1400
    .line 1401
    invoke-static {v1}, Luo;->y(Landroid/content/Context;)Landroid/content/SharedPreferences;

    .line 1402
    .line 1403
    .line 1404
    move-result-object v0

    .line 1405
    new-instance v1, Lorg/json/JSONObject;

    .line 1406
    .line 1407
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1408
    .line 1409
    .line 1410
    const-wide/16 v2, 0x0

    .line 1411
    .line 1412
    invoke-interface {v0, v9, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 1413
    .line 1414
    .line 1415
    move-result-wide v2

    .line 1416
    invoke-virtual {v1, v9, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 1417
    .line 1418
    .line 1419
    const/4 v2, 0x0

    .line 1420
    invoke-interface {v0, v8, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1421
    .line 1422
    .line 1423
    move-result-object v3

    .line 1424
    invoke-virtual {v1, v8, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1425
    .line 1426
    .line 1427
    move-object/from16 v2, v23

    .line 1428
    .line 1429
    const/4 v4, 0x0

    .line 1430
    invoke-interface {v0, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    .line 1431
    .line 1432
    .line 1433
    move-result v3

    .line 1434
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1435
    .line 1436
    .line 1437
    new-instance v2, Lorg/json/JSONArray;

    .line 1438
    .line 1439
    const-string v3, "[]"

    .line 1440
    .line 1441
    move-object/from16 v4, v20

    .line 1442
    .line 1443
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1444
    .line 1445
    .line 1446
    move-result-object v3

    .line 1447
    invoke-direct {v2, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 1448
    .line 1449
    .line 1450
    invoke-virtual {v1, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1451
    .line 1452
    .line 1453
    move-object/from16 v2, v19

    .line 1454
    .line 1455
    const/4 v3, 0x0

    .line 1456
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1457
    .line 1458
    .line 1459
    move-result-object v0

    .line 1460
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1461
    .line 1462
    .line 1463
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 1464
    .line 1465
    .line 1466
    move-result-object v0

    .line 1467
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1468
    .line 1469
    .line 1470
    return-void

    .line 1471
    :sswitch_1e
    const-string v0, "bgRunNow"

    .line 1472
    .line 1473
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1474
    .line 1475
    .line 1476
    move-result v0

    .line 1477
    if-nez v0, :cond_46

    .line 1478
    .line 1479
    goto/16 :goto_1c

    .line 1480
    .line 1481
    :cond_46
    new-instance v0, Ljava/lang/Thread;

    .line 1482
    .line 1483
    new-instance v2, Llm0;

    .line 1484
    .line 1485
    const/4 v4, 0x0

    .line 1486
    invoke-direct {v2, v1, v4}, Llm0;-><init>(Landroid/content/Context;I)V

    .line 1487
    .line 1488
    .line 1489
    invoke-direct {v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1490
    .line 1491
    .line 1492
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 1493
    .line 1494
    .line 1495
    sget-object v0, Lvm0;->a:Landroid/os/Handler;

    .line 1496
    .line 1497
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1498
    .line 1499
    .line 1500
    new-instance v0, Lt1;

    .line 1501
    .line 1502
    const/16 v4, 0x9

    .line 1503
    .line 1504
    invoke-direct {v0, v4}, Lt1;-><init>(I)V

    .line 1505
    .line 1506
    .line 1507
    const/4 v2, 0x1

    .line 1508
    invoke-static {v1, v2, v0}, Lvm0;->a(Landroid/content/Context;ZLj90;)V

    .line 1509
    .line 1510
    .line 1511
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1512
    .line 1513
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1514
    .line 1515
    .line 1516
    return-void

    .line 1517
    :sswitch_1f
    const-string v2, "openInstallSettings"

    .line 1518
    .line 1519
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1520
    .line 1521
    .line 1522
    move-result v2

    .line 1523
    if-nez v2, :cond_47

    .line 1524
    .line 1525
    goto/16 :goto_1c

    .line 1526
    .line 1527
    :cond_47
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1528
    .line 1529
    const/16 v3, 0x1a

    .line 1530
    .line 1531
    if-lt v2, v3, :cond_48

    .line 1532
    .line 1533
    new-instance v2, Landroid/content/Intent;

    .line 1534
    .line 1535
    const-string v3, "android.settings.MANAGE_UNKNOWN_APP_SOURCES"

    .line 1536
    .line 1537
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 1538
    .line 1539
    .line 1540
    move-result-object v1

    .line 1541
    new-instance v4, Ljava/lang/StringBuilder;

    .line 1542
    .line 1543
    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1544
    .line 1545
    .line 1546
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1547
    .line 1548
    .line 1549
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1550
    .line 1551
    .line 1552
    move-result-object v1

    .line 1553
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 1554
    .line 1555
    .line 1556
    move-result-object v1

    .line 1557
    invoke-direct {v2, v3, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 1558
    .line 1559
    .line 1560
    const/high16 v1, 0x10000000

    .line 1561
    .line 1562
    invoke-virtual {v2, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 1563
    .line 1564
    .line 1565
    invoke-virtual {v0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 1566
    .line 1567
    .line 1568
    :cond_48
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1569
    .line 1570
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1571
    .line 1572
    .line 1573
    return-void

    .line 1574
    :sswitch_20
    const-string v2, "requestBatteryFree"

    .line 1575
    .line 1576
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1577
    .line 1578
    .line 1579
    move-result v2
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 1580
    if-nez v2, :cond_49

    .line 1581
    .line 1582
    goto/16 :goto_1c

    .line 1583
    .line 1584
    :cond_49
    :try_start_a
    new-instance v2, Landroid/content/Intent;

    .line 1585
    .line 1586
    const-string v3, "android.settings.REQUEST_IGNORE_BATTERY_OPTIMIZATIONS"

    .line 1587
    .line 1588
    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1589
    .line 1590
    .line 1591
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 1592
    .line 1593
    .line 1594
    move-result-object v1

    .line 1595
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1596
    .line 1597
    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1598
    .line 1599
    .line 1600
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1601
    .line 1602
    .line 1603
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1604
    .line 1605
    .line 1606
    move-result-object v1

    .line 1607
    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 1608
    .line 1609
    .line 1610
    move-result-object v1

    .line 1611
    invoke-virtual {v2, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 1612
    .line 1613
    .line 1614
    invoke-virtual {v0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_5

    .line 1615
    .line 1616
    .line 1617
    goto :goto_16

    .line 1618
    :catch_5
    :try_start_b
    new-instance v1, Landroid/content/Intent;

    .line 1619
    .line 1620
    const-string v2, "android.settings.IGNORE_BATTERY_OPTIMIZATION_SETTINGS"

    .line 1621
    .line 1622
    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1623
    .line 1624
    .line 1625
    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_6

    .line 1626
    .line 1627
    .line 1628
    :catch_6
    :goto_16
    :try_start_c
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1629
    .line 1630
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1631
    .line 1632
    .line 1633
    goto/16 :goto_1e

    .line 1634
    .line 1635
    :sswitch_21
    const-string v1, "playVideo"

    .line 1636
    .line 1637
    invoke-virtual {v15, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1638
    .line 1639
    .line 1640
    move-result v1

    .line 1641
    if-nez v1, :cond_4a

    .line 1642
    .line 1643
    goto/16 :goto_1c

    .line 1644
    .line 1645
    :cond_4a
    iget-object v1, v2, Lmq0;->b:Ljava/lang/Object;

    .line 1646
    .line 1647
    instance-of v2, v1, Ljava/lang/String;

    .line 1648
    .line 1649
    if-eqz v2, :cond_4b

    .line 1650
    .line 1651
    move-object v2, v1

    .line 1652
    check-cast v2, Ljava/lang/String;

    .line 1653
    .line 1654
    goto :goto_17

    .line 1655
    :cond_4b
    const/4 v2, 0x0

    .line 1656
    :goto_17
    if-nez v2, :cond_4c

    .line 1657
    .line 1658
    const-string v2, "assets/fx/p5.mp4"

    .line 1659
    .line 1660
    :cond_4c
    invoke-static {v0, v2, v6}, Luo;->u(Lat/noah/mindy_glass/MainActivity;Ljava/lang/String;Lg60;)V

    .line 1661
    .line 1662
    .line 1663
    return-void

    .line 1664
    :sswitch_22
    const-string v0, "shortcuts"

    .line 1665
    .line 1666
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1667
    .line 1668
    .line 1669
    move-result v0

    .line 1670
    if-nez v0, :cond_4d

    .line 1671
    .line 1672
    goto/16 :goto_1c

    .line 1673
    .line 1674
    :cond_4d
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1675
    .line 1676
    .line 1677
    iget-object v0, v2, Lmq0;->b:Ljava/lang/Object;

    .line 1678
    .line 1679
    instance-of v2, v0, Ljava/util/List;

    .line 1680
    .line 1681
    if-eqz v2, :cond_4e

    .line 1682
    .line 1683
    move-object v2, v0

    .line 1684
    check-cast v2, Ljava/util/List;

    .line 1685
    .line 1686
    goto :goto_18

    .line 1687
    :cond_4e
    const/4 v2, 0x0

    .line 1688
    :goto_18
    if-nez v2, :cond_4f

    .line 1689
    .line 1690
    move-object/from16 v14, v17

    .line 1691
    .line 1692
    goto :goto_19

    .line 1693
    :cond_4f
    move-object v14, v2

    .line 1694
    :goto_19
    invoke-static {v1, v14}, Luo;->I(Landroid/content/Context;Ljava/util/List;)V

    .line 1695
    .line 1696
    .line 1697
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1698
    .line 1699
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1700
    .line 1701
    .line 1702
    return-void

    .line 1703
    :sswitch_23
    const-string v0, "bgConfig"

    .line 1704
    .line 1705
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1706
    .line 1707
    .line 1708
    move-result v0

    .line 1709
    if-nez v0, :cond_50

    .line 1710
    .line 1711
    goto :goto_1c

    .line 1712
    :cond_50
    iget-object v0, v2, Lmq0;->b:Ljava/lang/Object;

    .line 1713
    .line 1714
    instance-of v2, v0, Ljava/lang/String;

    .line 1715
    .line 1716
    if-eqz v2, :cond_51

    .line 1717
    .line 1718
    move-object v2, v0

    .line 1719
    check-cast v2, Ljava/lang/String;

    .line 1720
    .line 1721
    goto :goto_1a

    .line 1722
    :cond_51
    const/4 v2, 0x0

    .line 1723
    :goto_1a
    if-nez v2, :cond_52

    .line 1724
    .line 1725
    move-object/from16 v2, v21

    .line 1726
    .line 1727
    :cond_52
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1728
    .line 1729
    .line 1730
    new-instance v0, Lorg/json/JSONObject;

    .line 1731
    .line 1732
    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1733
    .line 1734
    .line 1735
    invoke-static {v1, v0}, Luo;->B(Landroid/content/Context;Lorg/json/JSONObject;)V

    .line 1736
    .line 1737
    .line 1738
    invoke-static {v1}, Luo;->D(Landroid/content/Context;)V

    .line 1739
    .line 1740
    .line 1741
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1742
    .line 1743
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1744
    .line 1745
    .line 1746
    return-void

    .line 1747
    :sswitch_24
    const-string v2, "openLiveSettings"

    .line 1748
    .line 1749
    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1750
    .line 1751
    .line 1752
    move-result v2
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0

    .line 1753
    if-nez v2, :cond_53

    .line 1754
    .line 1755
    goto :goto_1c

    .line 1756
    :cond_53
    :try_start_d
    new-instance v2, Landroid/content/Intent;

    .line 1757
    .line 1758
    const-string v3, "android.settings.MANAGE_APP_PROMOTED_NOTIFICATIONS"

    .line 1759
    .line 1760
    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1761
    .line 1762
    .line 1763
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 1764
    .line 1765
    .line 1766
    move-result-object v3
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_7

    .line 1767
    move-object/from16 v4, v18

    .line 1768
    .line 1769
    :try_start_e
    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1770
    .line 1771
    .line 1772
    invoke-virtual {v0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_8

    .line 1773
    .line 1774
    .line 1775
    goto :goto_1b

    .line 1776
    :catch_7
    move-object/from16 v4, v18

    .line 1777
    .line 1778
    :catch_8
    :try_start_f
    new-instance v2, Landroid/content/Intent;

    .line 1779
    .line 1780
    const-string v3, "android.settings.APP_NOTIFICATION_SETTINGS"

    .line 1781
    .line 1782
    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1783
    .line 1784
    .line 1785
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 1786
    .line 1787
    .line 1788
    move-result-object v1

    .line 1789
    invoke-virtual {v2, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1790
    .line 1791
    .line 1792
    invoke-virtual {v0, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_9

    .line 1793
    .line 1794
    .line 1795
    :catch_9
    :goto_1b
    :try_start_10
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 1796
    .line 1797
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 1798
    .line 1799
    .line 1800
    goto :goto_1e

    .line 1801
    :sswitch_25
    const-string v0, "liveAllowed"

    .line 1802
    .line 1803
    invoke-virtual {v15, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 1804
    .line 1805
    .line 1806
    move-result v0

    .line 1807
    if-nez v0, :cond_54

    .line 1808
    .line 1809
    :goto_1c
    invoke-virtual {v6}, Lg60;->b()V

    .line 1810
    .line 1811
    .line 1812
    return-void

    .line 1813
    :cond_54
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1814
    .line 1815
    .line 1816
    invoke-static {v1}, Luo;->q(Landroid/content/Context;)Ljava/lang/Boolean;

    .line 1817
    .line 1818
    .line 1819
    move-result-object v0

    .line 1820
    invoke-virtual {v6, v0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_0

    .line 1821
    .line 1822
    .line 1823
    return-void

    .line 1824
    :goto_1d
    const-string v1, "lindy"

    .line 1825
    .line 1826
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 1827
    .line 1828
    .line 1829
    move-result-object v0

    .line 1830
    const/4 v2, 0x0

    .line 1831
    invoke-virtual {v6, v1, v0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 1832
    .line 1833
    .line 1834
    :cond_55
    :goto_1e
    return-void

    .line 1835
    :sswitch_data_0
    .sparse-switch
        -0x7d1cb8e4 -> :sswitch_25
        -0x7c337f67 -> :sswitch_24
        -0x7a868c19 -> :sswitch_23
        -0x78da5313 -> :sswitch_22
        -0x706c8659 -> :sswitch_21
        -0x6781bff6 -> :sswitch_20
        -0x658290cc -> :sswitch_1f
        -0x6099a710 -> :sswitch_1e
        -0x5ef83f69 -> :sswitch_1d
        -0x4b4af53b -> :sswitch_1c
        -0x44988381 -> :sswitch_1b
        -0x4475f911 -> :sswitch_1a
        -0x43aa97bc -> :sswitch_19
        -0x2a5311e1 -> :sswitch_18
        -0x26ed130f -> :sswitch_17
        -0x255dc548 -> :sswitch_16
        -0x1e1aa51a -> :sswitch_15
        -0xe0ee3e7 -> :sswitch_14
        -0xbcc858b -> :sswitch_13
        -0xac26526 -> :sswitch_12
        -0xa41112 -> :sswitch_11
        0xba0f764 -> :sswitch_10
        0xba55188 -> :sswitch_f
        0xfa4fb26 -> :sswitch_e
        0x20fcd3ab -> :sswitch_d
        0x325fb422 -> :sswitch_c
        0x35ab3281 -> :sswitch_b
        0x4ad90eb8 -> :sswitch_a
        0x4bead28c -> :sswitch_9
        0x5e2d927b -> :sswitch_8
        0x64347da6 -> :sswitch_7
        0x669626d5 -> :sswitch_6
        0x6905542c -> :sswitch_5
        0x6e961fd3 -> :sswitch_4
        0x6e961fe3 -> :sswitch_3
        0x714f9fb5 -> :sswitch_2
        0x71c626ac -> :sswitch_1
        0x78936a19 -> :sswitch_0
    .end sparse-switch
.end method
