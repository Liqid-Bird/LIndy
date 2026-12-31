.class public final synthetic Lwj;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lzt0;
.implements Lnq0;
.implements Lix0;
.implements Lpg0;
.implements Lgb;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lwj;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Lwj;->W:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p3, p0, Lwj;->X:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public a(Ll8;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lwj;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljv;

    .line 4
    .line 5
    iget-object p0, p0, Lwj;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lve1;

    .line 8
    .line 9
    sget-object v1, Lqa0;->DEFAULT:Lqa0;

    .line 10
    .line 11
    iget-object p0, p0, Lve1;->c:Lay;

    .line 12
    .line 13
    invoke-virtual {p0}, Lay;->a()Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    if-eqz p0, :cond_0

    .line 18
    .line 19
    iget-boolean p0, p1, Ll8;->d:Z

    .line 20
    .line 21
    if-eqz p0, :cond_0

    .line 22
    .line 23
    sget-object v1, Lqa0;->YUV:Lqa0;

    .line 24
    .line 25
    :cond_0
    iget-object p0, v0, Ljv;->a:Ldu0;

    .line 26
    .line 27
    iget-object p1, p0, Ldu0;->a:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 28
    .line 29
    const/4 v0, 0x1

    .line 30
    invoke-static {p1, v0}, Lta0;->d(Ljava/util/concurrent/atomic/AtomicBoolean;Z)V

    .line 31
    .line 32
    .line 33
    iget-object p1, p0, Ldu0;->c:Ljava/lang/Thread;

    .line 34
    .line 35
    invoke-static {p1}, Lta0;->c(Ljava/lang/Thread;)V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Ldu0;->l:Lqa0;

    .line 39
    .line 40
    if-eq p1, v1, :cond_1

    .line 41
    .line 42
    iput-object v1, p0, Ldu0;->l:Lqa0;

    .line 43
    .line 44
    iget p1, p0, Ldu0;->m:I

    .line 45
    .line 46
    invoke-virtual {p0, p1}, Ldu0;->l(I)V

    .line 47
    .line 48
    .line 49
    :cond_1
    return-void
.end method

.method public b(Lve1;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lwj;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lbr0;

    .line 4
    .line 5
    iget-object p0, p0, Lwj;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 8
    .line 9
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    iget-object v1, p1, Lve1;->b:Landroid/util/Size;

    .line 13
    .line 14
    iget-object v0, v0, Lbr0;->k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 15
    .line 16
    if-eq v0, p0, :cond_0

    .line 17
    .line 18
    invoke-virtual {p1}, Lve1;->b()V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_0
    new-instance v0, Lv21;

    .line 23
    .line 24
    const/16 v2, 0x13

    .line 25
    .line 26
    invoke-direct {v0, v2, p1}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    invoke-interface {p0, v0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->setCallback(Lhg1;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v1}, Landroid/util/Size;->getWidth()I

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    invoke-virtual {v1}, Landroid/util/Size;->getHeight()I

    .line 37
    .line 38
    .line 39
    move-result v1

    .line 40
    invoke-interface {p0, v0, v1}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->setSize(II)V

    .line 41
    .line 42
    .line 43
    invoke-interface {p0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->getSurface()Landroid/view/Surface;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    new-instance v1, Lp60;

    .line 55
    .line 56
    const/4 v2, 0x1

    .line 57
    invoke-direct {v1, v2, p0}, Lp60;-><init>(ILjava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {p1, p0, v0, v1}, Lve1;->a(Landroid/view/Surface;Ljava/util/concurrent/Executor;Lpo;)V

    .line 61
    .line 62
    .line 63
    return-void
.end method

.method public c(Lqg0;)V
    .locals 1

    .line 1
    iget p1, p0, Lwj;->V:I

    .line 2
    .line 3
    iget-object v0, p0, Lwj;->X:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object p0, p0, Lwj;->W:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch p1, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Li31;

    .line 11
    .line 12
    check-cast v0, Lpg0;

    .line 13
    .line 14
    invoke-interface {v0, p0}, Lpg0;->c(Lqg0;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    check-cast p0, Lyc0;

    .line 19
    .line 20
    check-cast v0, Lpg0;

    .line 21
    .line 22
    invoke-interface {v0, p0}, Lpg0;->c(Lqg0;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public i(Lfb;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lwj;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lve1;

    .line 4
    .line 5
    iget-object p0, p0, Lwj;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    new-instance p0, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    const-string p1, "SurfaceRequest-surface-recreation("

    .line 15
    .line 16
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    .line 20
    .line 21
    .line 22
    move-result p1

    .line 23
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    const-string p1, ")"

    .line 27
    .line 28
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0
.end method

.method public onFailure(Ljava/lang/Exception;)V
    .locals 2

    .line 1
    iget v0, p0, Lwj;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lwj;->X:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object p0, p0, Lwj;->W:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;

    .line 11
    .line 12
    check-cast v1, Landroid/os/CancellationSignal;

    .line 13
    .line 14
    invoke-static {p0, v1, p1}, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;->$r8$lambda$a0GrM5QukP6bmXo0cH2qcS-PXsk(Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;Landroid/os/CancellationSignal;Ljava/lang/Exception;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    check-cast p0, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;

    .line 19
    .line 20
    check-cast v1, Landroid/os/CancellationSignal;

    .line 21
    .line 22
    invoke-static {p0, v1, p1}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;->$r8$lambda$X7C_ZlfIYxWiFWlSmjScArT1Nl0(Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;Landroid/os/CancellationSignal;Ljava/lang/Exception;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public w(Lmq0;Lg60;)V
    .locals 8

    .line 1
    iget v0, p0, Lwj;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lwj;->X:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object p0, p0, Lwj;->W:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Landroid/content/SharedPreferences;

    .line 11
    .line 12
    move-object v2, v1

    .line 13
    check-cast v2, Landroid/content/Context;

    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    iget-object v0, p1, Lmq0;->a:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 21
    .line 22
    .line 23
    move-result v1

    .line 24
    const v3, -0x3df868b7

    .line 25
    .line 26
    .line 27
    const/4 v4, 0x0

    .line 28
    if-eq v1, v3, :cond_7

    .line 29
    .line 30
    const v3, 0x2f2382

    .line 31
    .line 32
    .line 33
    if-eq v1, v3, :cond_4

    .line 34
    .line 35
    const p0, 0x404fa3b

    .line 36
    .line 37
    .line 38
    if-eq v1, p0, :cond_0

    .line 39
    .line 40
    goto/16 :goto_1

    .line 41
    .line 42
    :cond_0
    const-string p0, "lessons"

    .line 43
    .line 44
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 45
    .line 46
    .line 47
    move-result v0

    .line 48
    if-nez v0, :cond_1

    .line 49
    .line 50
    goto/16 :goto_1

    .line 51
    .line 52
    :cond_1
    invoke-static {v2}, Lhf2;->b(Landroid/content/Context;)Lorg/json/JSONObject;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    new-instance v1, Lorg/json/JSONArray;

    .line 57
    .line 58
    iget-object p1, p1, Lmq0;->b:Ljava/lang/Object;

    .line 59
    .line 60
    instance-of v3, p1, Ljava/lang/String;

    .line 61
    .line 62
    if-eqz v3, :cond_2

    .line 63
    .line 64
    check-cast p1, Ljava/lang/String;

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :cond_2
    const/4 p1, 0x0

    .line 68
    :goto_0
    if-nez p1, :cond_3

    .line 69
    .line 70
    const-string p1, "[]"

    .line 71
    .line 72
    :cond_3
    invoke-direct {v1, p1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0, p0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    const-string p1, "lindy_widget"

    .line 86
    .line 87
    invoke-virtual {v2, p1, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    const-string v0, "data"

    .line 96
    .line 97
    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 102
    .line 103
    .line 104
    invoke-static {v2}, Lhf2;->e(Landroid/content/Context;)V

    .line 105
    .line 106
    .line 107
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 108
    .line 109
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 110
    .line 111
    .line 112
    goto/16 :goto_2

    .line 113
    .line 114
    :cond_4
    const-string v1, "done"

    .line 115
    .line 116
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 117
    .line 118
    .line 119
    move-result v0

    .line 120
    if-nez v0, :cond_5

    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_5
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 124
    .line 125
    .line 126
    move-result-object p0

    .line 127
    const-string v0, "free"

    .line 128
    .line 129
    invoke-virtual {p1, v0}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    check-cast v0, Ljava/lang/Boolean;

    .line 134
    .line 135
    if-eqz v0, :cond_6

    .line 136
    .line 137
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 138
    .line 139
    .line 140
    move-result v4

    .line 141
    :cond_6
    const-string v0, "planFree"

    .line 142
    .line 143
    invoke-interface {p0, v0, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    const-string v0, "error"

    .line 148
    .line 149
    invoke-virtual {p1, v0}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    move-result-object p1

    .line 153
    check-cast p1, Ljava/lang/String;

    .line 154
    .line 155
    const-string v0, "planError"

    .line 156
    .line 157
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 158
    .line 159
    .line 160
    move-result-object p0

    .line 161
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 162
    .line 163
    .line 164
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 165
    .line 166
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 167
    .line 168
    .line 169
    sget-object p0, Lvm0;->a:Landroid/os/Handler;

    .line 170
    .line 171
    new-instance p1, Ltg;

    .line 172
    .line 173
    const/4 p2, 0x6

    .line 174
    invoke-direct {p1, p2}, Ltg;-><init>(I)V

    .line 175
    .line 176
    .line 177
    invoke-virtual {p0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 178
    .line 179
    .line 180
    goto :goto_2

    .line 181
    :cond_7
    const-string v1, "notify"

    .line 182
    .line 183
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 184
    .line 185
    .line 186
    move-result v0

    .line 187
    if-nez v0, :cond_8

    .line 188
    .line 189
    :goto_1
    invoke-virtual {p2}, Lg60;->b()V

    .line 190
    .line 191
    .line 192
    goto :goto_2

    .line 193
    :cond_8
    const-string v0, "planNo"

    .line 194
    .line 195
    invoke-interface {p0, v0, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 196
    .line 197
    .line 198
    move-result v1

    .line 199
    rem-int/lit8 v1, v1, 0x14

    .line 200
    .line 201
    add-int/lit16 v4, v1, 0x13ec

    .line 202
    .line 203
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 204
    .line 205
    .line 206
    move-result-object p0

    .line 207
    add-int/lit8 v1, v1, 0x1

    .line 208
    .line 209
    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 210
    .line 211
    .line 212
    move-result-object p0

    .line 213
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 214
    .line 215
    .line 216
    const-string p0, "title"

    .line 217
    .line 218
    invoke-virtual {p1, p0}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 219
    .line 220
    .line 221
    move-result-object p0

    .line 222
    check-cast p0, Ljava/lang/String;

    .line 223
    .line 224
    if-nez p0, :cond_9

    .line 225
    .line 226
    const-string p0, "Stundenplan"

    .line 227
    .line 228
    :cond_9
    move-object v5, p0

    .line 229
    const-string p0, "text"

    .line 230
    .line 231
    invoke-virtual {p1, p0}, Lmq0;->a(Ljava/lang/String;)Ljava/lang/Object;

    .line 232
    .line 233
    .line 234
    move-result-object p0

    .line 235
    check-cast p0, Ljava/lang/String;

    .line 236
    .line 237
    if-nez p0, :cond_a

    .line 238
    .line 239
    const-string p0, ""

    .line 240
    .line 241
    :cond_a
    move-object v6, p0

    .line 242
    const-string v7, "tab:untis"

    .line 243
    .line 244
    const-string v3, "lindy_plan"

    .line 245
    .line 246
    invoke-static/range {v2 .. v7}, Luo;->s(Landroid/content/Context;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 247
    .line 248
    .line 249
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 250
    .line 251
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 252
    .line 253
    .line 254
    :goto_2
    return-void

    .line 255
    :pswitch_0
    check-cast p0, Lat/noah/mindy_glass/MainActivity;

    .line 256
    .line 257
    check-cast v1, Landroid/content/Context;

    .line 258
    .line 259
    invoke-static {p0, v1, p1, p2}, Luo;->z(Lat/noah/mindy_glass/MainActivity;Landroid/content/Context;Lmq0;Lg60;)V

    .line 260
    .line 261
    .line 262
    return-void

    .line 263
    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method
