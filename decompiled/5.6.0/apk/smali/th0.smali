.class public final Lth0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lth0;->a:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Landroid/os/Looper;Lb4;Ljava/lang/Object;Ljc0;Lkc0;)Lr3;
    .locals 8

    .line 1
    iget p0, p0, Lth0;->a:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    :pswitch_0
    move-object v5, p5

    .line 7
    check-cast v5, Lcp1;

    .line 8
    .line 9
    move-object v6, p6

    .line 10
    check-cast v6, Lcp1;

    .line 11
    .line 12
    packed-switch p0, :pswitch_data_1

    .line 13
    .line 14
    .line 15
    :pswitch_1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 16
    .line 17
    const-string p1, "buildClient must be implemented"

    .line 18
    .line 19
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    throw p0

    .line 23
    :pswitch_2
    check-cast p4, Lmq1;

    .line 24
    .line 25
    new-instance v0, Lir1;

    .line 26
    .line 27
    move-object v1, p1

    .line 28
    move-object v2, p2

    .line 29
    move-object v3, p3

    .line 30
    move-object v4, v5

    .line 31
    move-object v5, v6

    .line 32
    invoke-direct/range {v0 .. v5}, Lir1;-><init>(Landroid/content/Context;Landroid/os/Looper;Lb4;Lcp1;Lcp1;)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :pswitch_3
    check-cast p4, Lqr1;

    .line 37
    .line 38
    new-instance v0, Lrq1;

    .line 39
    .line 40
    move-object v1, p1

    .line 41
    move-object v2, p2

    .line 42
    move-object v3, p3

    .line 43
    move-object v4, v5

    .line 44
    move-object v5, v6

    .line 45
    invoke-direct/range {v0 .. v5}, Lrq1;-><init>(Landroid/content/Context;Landroid/os/Looper;Lb4;Lcp1;Lcp1;)V

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :pswitch_4
    check-cast p4, Lp3;

    .line 50
    .line 51
    new-instance v0, Llq1;

    .line 52
    .line 53
    const/16 v3, 0x134

    .line 54
    .line 55
    move-object v1, p1

    .line 56
    move-object v2, p2

    .line 57
    move-object v4, p3

    .line 58
    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/common/internal/a;-><init>(Landroid/content/Context;Landroid/os/Looper;ILb4;Ljc0;Lkc0;)V

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :pswitch_5
    move-object v4, p4

    .line 63
    check-cast v4, Lsf1;

    .line 64
    .line 65
    new-instance v0, Lfq1;

    .line 66
    .line 67
    move-object v1, p1

    .line 68
    move-object v2, p2

    .line 69
    move-object v3, p3

    .line 70
    invoke-direct/range {v0 .. v6}, Lfq1;-><init>(Landroid/content/Context;Landroid/os/Looper;Lb4;Lsf1;Lcp1;Lcp1;)V

    .line 71
    .line 72
    .line 73
    goto :goto_0

    .line 74
    :pswitch_6
    check-cast p4, Lp3;

    .line 75
    .line 76
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    new-instance v0, Le21;

    .line 86
    .line 87
    const/16 v3, 0x17d

    .line 88
    .line 89
    move-object v1, p1

    .line 90
    move-object v2, p2

    .line 91
    move-object v4, p3

    .line 92
    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/common/internal/a;-><init>(Landroid/content/Context;Landroid/os/Looper;ILb4;Ljc0;Lkc0;)V

    .line 93
    .line 94
    .line 95
    goto :goto_0

    .line 96
    :pswitch_7
    check-cast p4, Lp3;

    .line 97
    .line 98
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 99
    .line 100
    .line 101
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    .line 103
    .line 104
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 105
    .line 106
    .line 107
    new-instance v0, Lue0;

    .line 108
    .line 109
    const/16 v3, 0x160

    .line 110
    .line 111
    move-object v1, p1

    .line 112
    move-object v2, p2

    .line 113
    move-object v4, p3

    .line 114
    invoke-direct/range {v0 .. v6}, Lcom/google/android/gms/common/internal/a;-><init>(Landroid/content/Context;Landroid/os/Looper;ILb4;Ljc0;Lkc0;)V

    .line 115
    .line 116
    .line 117
    :goto_0
    return-object v0

    .line 118
    :pswitch_8
    move-object v5, p4

    .line 119
    check-cast v5, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    .line 120
    .line 121
    new-instance v1, Lcr1;

    .line 122
    .line 123
    move-object v6, p5

    .line 124
    check-cast v6, Lcp1;

    .line 125
    .line 126
    move-object v7, p6

    .line 127
    check-cast v7, Lcp1;

    .line 128
    .line 129
    move-object v2, p1

    .line 130
    move-object v3, p2

    .line 131
    move-object v4, p3

    .line 132
    invoke-direct/range {v1 .. v7}, Lcr1;-><init>(Landroid/content/Context;Landroid/os/Looper;Lb4;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;Lcp1;Lcp1;)V

    .line 133
    .line 134
    .line 135
    return-object v1

    .line 136
    :pswitch_9
    move-object v5, p4

    .line 137
    check-cast v5, Ler1;

    .line 138
    .line 139
    new-instance v1, Ldr1;

    .line 140
    .line 141
    move-object v6, p5

    .line 142
    check-cast v6, Lcp1;

    .line 143
    .line 144
    move-object v7, p6

    .line 145
    check-cast v7, Lcp1;

    .line 146
    .line 147
    move-object v2, p1

    .line 148
    move-object v3, p2

    .line 149
    move-object v4, p3

    .line 150
    invoke-direct/range {v1 .. v7}, Ldr1;-><init>(Landroid/content/Context;Landroid/os/Looper;Lb4;Ler1;Lcp1;Lcp1;)V

    .line 151
    .line 152
    .line 153
    return-object v1

    .line 154
    :pswitch_a
    invoke-static {p4}, Lgp;->f(Ljava/lang/Object;)Ljava/lang/ClassCastException;

    .line 155
    .line 156
    .line 157
    move-result-object p0

    .line 158
    throw p0

    .line 159
    :pswitch_b
    check-cast p4, Lt91;

    .line 160
    .line 161
    new-instance v1, Lr91;

    .line 162
    .line 163
    iget-object p0, p3, Lb4;->Z:Ljava/lang/Object;

    .line 164
    .line 165
    iget-object p0, p3, Lb4;->a0:Ljava/lang/Object;

    .line 166
    .line 167
    check-cast p0, Ljava/lang/Integer;

    .line 168
    .line 169
    new-instance v5, Landroid/os/Bundle;

    .line 170
    .line 171
    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 172
    .line 173
    .line 174
    const-string p4, "com.google.android.gms.signin.internal.clientRequestedAccount"

    .line 175
    .line 176
    const/4 v0, 0x0

    .line 177
    invoke-virtual {v5, p4, v0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 178
    .line 179
    .line 180
    if-eqz p0, :cond_0

    .line 181
    .line 182
    const-string p4, "com.google.android.gms.common.internal.ClientSettings.sessionId"

    .line 183
    .line 184
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 185
    .line 186
    .line 187
    move-result p0

    .line 188
    invoke-virtual {v5, p4, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 189
    .line 190
    .line 191
    :cond_0
    const-string p0, "com.google.android.gms.signin.internal.offlineAccessRequested"

    .line 192
    .line 193
    const/4 p4, 0x0

    .line 194
    invoke-virtual {v5, p0, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 195
    .line 196
    .line 197
    const-string p0, "com.google.android.gms.signin.internal.idTokenRequested"

    .line 198
    .line 199
    invoke-virtual {v5, p0, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 200
    .line 201
    .line 202
    const-string p0, "com.google.android.gms.signin.internal.serverClientId"

    .line 203
    .line 204
    invoke-virtual {v5, p0, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 205
    .line 206
    .line 207
    const-string p0, "com.google.android.gms.signin.internal.usePromptModeForAuthCode"

    .line 208
    .line 209
    const/4 v2, 0x1

    .line 210
    invoke-virtual {v5, p0, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 211
    .line 212
    .line 213
    const-string p0, "com.google.android.gms.signin.internal.forceCodeForRefreshToken"

    .line 214
    .line 215
    invoke-virtual {v5, p0, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 216
    .line 217
    .line 218
    const-string p0, "com.google.android.gms.signin.internal.hostedDomain"

    .line 219
    .line 220
    invoke-virtual {v5, p0, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    .line 222
    .line 223
    const-string p0, "com.google.android.gms.signin.internal.logSessionId"

    .line 224
    .line 225
    invoke-virtual {v5, p0, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    const-string p0, "com.google.android.gms.signin.internal.waitForAccessTokenRefresh"

    .line 229
    .line 230
    invoke-virtual {v5, p0, p4}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 231
    .line 232
    .line 233
    move-object v2, p1

    .line 234
    move-object v3, p2

    .line 235
    move-object v4, p3

    .line 236
    move-object v6, p5

    .line 237
    move-object v7, p6

    .line 238
    invoke-direct/range {v1 .. v7}, Lr91;-><init>(Landroid/content/Context;Landroid/os/Looper;Lb4;Landroid/os/Bundle;Ljc0;Lkc0;)V

    .line 239
    .line 240
    .line 241
    return-object v1

    .line 242
    nop

    .line 243
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_b
        :pswitch_a
        :pswitch_0
        :pswitch_0
        :pswitch_9
        :pswitch_0
        :pswitch_8
    .end packed-switch

    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    .line 260
    .line 261
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_1
        :pswitch_1
        :pswitch_5
        :pswitch_4
        :pswitch_1
        :pswitch_3
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
