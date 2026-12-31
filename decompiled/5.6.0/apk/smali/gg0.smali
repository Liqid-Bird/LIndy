.class public final Lgg0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Landroidx/lifecycle/DefaultLifecycleObserver;


# instance fields
.field public final V:Lm40;

.field public final synthetic W:Lhg0;


# direct methods
.method public constructor <init>(Lhg0;Lm40;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgg0;->W:Lhg0;

    .line 5
    .line 6
    iput-object p2, p0, Lgg0;->V:Lm40;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final l(Lyl0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onActivityDestroyed(Landroid/app/Activity;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lgg0;->V:Lm40;

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    check-cast p1, Landroid/app/Application;

    .line 16
    .line 17
    invoke-virtual {p1, p0}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final onActivityPaused(Landroid/app/Activity;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onActivityResumed(Landroid/app/Activity;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onActivityStarted(Landroid/app/Activity;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onActivityStopped(Landroid/app/Activity;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lgg0;->V:Lm40;

    .line 2
    .line 3
    if-ne v0, p1, :cond_7

    .line 4
    .line 5
    iget-object p0, p0, Lgg0;->W:Lhg0;

    .line 6
    .line 7
    iget-object p0, p0, Lhg0;->W:Ldh1;

    .line 8
    .line 9
    iget-object p0, p0, Ldh1;->d:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Leg0;

    .line 12
    .line 13
    iget-object p1, p0, Leg0;->f0:Ljava/lang/Object;

    .line 14
    .line 15
    monitor-enter p1

    .line 16
    :try_start_0
    iget-object v0, p0, Leg0;->e0:Lo4;

    .line 17
    .line 18
    if-nez v0, :cond_0

    .line 19
    .line 20
    monitor-exit p1

    .line 21
    return-void

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto/16 :goto_2

    .line 24
    .line 25
    :cond_0
    iget-object v0, v0, Lo4;->W:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast v0, Lsg0;

    .line 28
    .line 29
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    iget-object p1, p0, Leg0;->Y:Lyc0;

    .line 31
    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    sget-object v1, Lxf0;->IMAGE:Lxf0;

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    sget-object v1, Lxf0;->VIDEO:Lxf0;

    .line 38
    .line 39
    :goto_0
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    const/4 v2, 0x0

    .line 44
    if-eqz v1, :cond_3

    .line 45
    .line 46
    const/4 v3, 0x1

    .line 47
    if-eq v1, v3, :cond_2

    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_2
    const-string v1, "video"

    .line 51
    .line 52
    iget-object p1, p1, Lyc0;->W:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p1, Lm40;

    .line 55
    .line 56
    const-string v3, "flutter_image_picker_shared_preference"

    .line 57
    .line 58
    invoke-virtual {p1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    const-string v3, "flutter_image_picker_type"

    .line 67
    .line 68
    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 73
    .line 74
    .line 75
    goto :goto_1

    .line 76
    :cond_3
    const-string v1, "image"

    .line 77
    .line 78
    iget-object p1, p1, Lyc0;->W:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast p1, Lm40;

    .line 81
    .line 82
    const-string v3, "flutter_image_picker_shared_preference"

    .line 83
    .line 84
    invoke-virtual {p1, v3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 85
    .line 86
    .line 87
    move-result-object p1

    .line 88
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    const-string v3, "flutter_image_picker_type"

    .line 93
    .line 94
    invoke-interface {p1, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 99
    .line 100
    .line 101
    :goto_1
    if-eqz v0, :cond_6

    .line 102
    .line 103
    iget-object p1, p0, Leg0;->Y:Lyc0;

    .line 104
    .line 105
    iget-object p1, p1, Lyc0;->W:Ljava/lang/Object;

    .line 106
    .line 107
    check-cast p1, Lm40;

    .line 108
    .line 109
    const-string v1, "flutter_image_picker_shared_preference"

    .line 110
    .line 111
    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 116
    .line 117
    .line 118
    move-result-object p1

    .line 119
    iget-object v1, v0, Lsg0;->a:Ljava/lang/Double;

    .line 120
    .line 121
    if-eqz v1, :cond_4

    .line 122
    .line 123
    const-string v3, "flutter_image_picker_max_width"

    .line 124
    .line 125
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 126
    .line 127
    .line 128
    move-result-wide v4

    .line 129
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 130
    .line 131
    .line 132
    move-result-wide v4

    .line 133
    invoke-interface {p1, v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 134
    .line 135
    .line 136
    :cond_4
    iget-object v1, v0, Lsg0;->b:Ljava/lang/Double;

    .line 137
    .line 138
    if-eqz v1, :cond_5

    .line 139
    .line 140
    const-string v3, "flutter_image_picker_max_height"

    .line 141
    .line 142
    invoke-virtual {v1}, Ljava/lang/Double;->doubleValue()D

    .line 143
    .line 144
    .line 145
    move-result-wide v4

    .line 146
    invoke-static {v4, v5}, Ljava/lang/Double;->doubleToRawLongBits(D)J

    .line 147
    .line 148
    .line 149
    move-result-wide v4

    .line 150
    invoke-interface {p1, v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 151
    .line 152
    .line 153
    :cond_5
    const-string v1, "flutter_image_picker_image_quality"

    .line 154
    .line 155
    iget-wide v3, v0, Lsg0;->c:J

    .line 156
    .line 157
    long-to-int v0, v3

    .line 158
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 159
    .line 160
    .line 161
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 162
    .line 163
    .line 164
    :cond_6
    iget-object p1, p0, Leg0;->d0:Landroid/net/Uri;

    .line 165
    .line 166
    if-eqz p1, :cond_7

    .line 167
    .line 168
    iget-object p0, p0, Leg0;->Y:Lyc0;

    .line 169
    .line 170
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 171
    .line 172
    check-cast p0, Lm40;

    .line 173
    .line 174
    const-string v0, "flutter_image_picker_shared_preference"

    .line 175
    .line 176
    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 177
    .line 178
    .line 179
    move-result-object p0

    .line 180
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 181
    .line 182
    .line 183
    move-result-object p0

    .line 184
    const-string v0, "flutter_image_picker_pending_image_uri"

    .line 185
    .line 186
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object p1

    .line 190
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    :goto_2
    :try_start_1
    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 199
    throw p0

    .line 200
    :cond_7
    return-void
.end method

.method public final onDestroy(Lyl0;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lgg0;->V:Lm40;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lgg0;->onActivityDestroyed(Landroid/app/Activity;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onPause(Lyl0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onResume(Lyl0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onStart(Lyl0;)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onStop(Lyl0;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lgg0;->V:Lm40;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lgg0;->onActivityStopped(Landroid/app/Activity;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
