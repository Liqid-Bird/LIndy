.class public final synthetic Lpm;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic V:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lpm;->V:I

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 1
    iget p0, p0, Lpm;->V:I

    .line 2
    .line 3
    packed-switch p0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Lng1;

    .line 7
    .line 8
    check-cast p2, Lip;

    .line 9
    .line 10
    return-object p1

    .line 11
    :pswitch_0
    if-nez p1, :cond_0

    .line 12
    .line 13
    check-cast p2, Lip;

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    invoke-static {}, Lox0;->a()V

    .line 17
    .line 18
    .line 19
    :goto_0
    const/4 p0, 0x0

    .line 20
    return-object p0

    .line 21
    :pswitch_1
    check-cast p2, Lip;

    .line 22
    .line 23
    return-object p1

    .line 24
    :pswitch_2
    check-cast p1, Ljava/lang/Integer;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 27
    .line 28
    .line 29
    move-result p0

    .line 30
    check-cast p2, Lip;

    .line 31
    .line 32
    add-int/lit8 p0, p0, 0x1

    .line 33
    .line 34
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0

    .line 39
    :pswitch_3
    check-cast p1, Landroid/os/CancellationSignal;

    .line 40
    .line 41
    check-cast p2, Lj90;

    .line 42
    .line 43
    invoke-static {p1, p2}, Landroidx/credentials/playservices/controllers/ResponseUtils$Companion;->$r8$lambda$4xDG5tuFzF9vPvJ3Fz0XD1ZPNoc(Landroid/os/CancellationSignal;Lj90;)Lkotlin/Unit;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    return-object p0

    .line 48
    :pswitch_4
    invoke-static {p1, p2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    return-object p0

    .line 57
    :pswitch_5
    check-cast p1, Lnp0;

    .line 58
    .line 59
    check-cast p2, Ljava/lang/Throwable;

    .line 60
    .line 61
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    iget-object p0, p1, Lnp0;->b:Lzm;

    .line 65
    .line 66
    if-nez p2, :cond_1

    .line 67
    .line 68
    new-instance p2, Ljava/util/concurrent/CancellationException;

    .line 69
    .line 70
    const-string p1, "DataStore scope was cancelled before updateData could complete"

    .line 71
    .line 72
    invoke-direct {p2, p1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    :cond_1
    invoke-virtual {p0, p2}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 76
    .line 77
    .line 78
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 79
    .line 80
    return-object p0

    .line 81
    :pswitch_6
    check-cast p1, Landroid/os/CancellationSignal;

    .line 82
    .line 83
    check-cast p2, Lj90;

    .line 84
    .line 85
    invoke-static {p1, p2}, Landroidx/credentials/playservices/controllers/identityauth/getsigninintent/CredentialProviderGetSignInIntentController;->$r8$lambda$QAXEu4vtBxNBX57LzdN07tc4wAE(Landroid/os/CancellationSignal;Lj90;)Lkotlin/Unit;

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0

    .line 90
    :pswitch_7
    check-cast p1, Landroid/os/CancellationSignal;

    .line 91
    .line 92
    check-cast p2, Lj90;

    .line 93
    .line 94
    invoke-static {p1, p2}, Landroidx/credentials/playservices/controllers/identityauth/createpublickeycredential/CredentialProviderCreatePublicKeyCredentialController;->$r8$lambda$99zoIljkziZQzqdKcgsI2u3UXZA(Landroid/os/CancellationSignal;Lj90;)Lkotlin/Unit;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    return-object p0

    .line 99
    :pswitch_8
    check-cast p1, Landroid/os/CancellationSignal;

    .line 100
    .line 101
    check-cast p2, Lj90;

    .line 102
    .line 103
    invoke-static {p1, p2}, Landroidx/credentials/playservices/controllers/identityauth/createpassword/CredentialProviderCreatePasswordController;->$r8$lambda$DM2uT7CPAdg4UQqSfNuODAhystY(Landroid/os/CancellationSignal;Lj90;)Lkotlin/Unit;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    return-object p0

    .line 108
    :pswitch_9
    check-cast p1, Landroid/os/CancellationSignal;

    .line 109
    .line 110
    check-cast p2, Lj90;

    .line 111
    .line 112
    invoke-static {p1, p2}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/CredentialProviderBeginSignInController;->$r8$lambda$yDFkb80k0YyfTzmOhBbyapDaNhs(Landroid/os/CancellationSignal;Lj90;)Lkotlin/Unit;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    return-object p0

    .line 117
    :pswitch_a
    check-cast p1, Landroid/os/CancellationSignal;

    .line 118
    .line 119
    check-cast p2, Lj90;

    .line 120
    .line 121
    invoke-static {p1, p2}, Landroidx/credentials/playservices/controllers/identitycredentials/createpublickeycredential/CreatePublicKeyCredentialController;->$r8$lambda$tYbf8Lmz5Gwdn2OkpxSCygD-a34(Landroid/os/CancellationSignal;Lj90;)Lkotlin/Unit;

    .line 122
    .line 123
    .line 124
    move-result-object p0

    .line 125
    return-object p0

    .line 126
    :pswitch_b
    check-cast p1, Landroid/os/CancellationSignal;

    .line 127
    .line 128
    check-cast p2, Lj90;

    .line 129
    .line 130
    invoke-static {p1, p2}, Landroidx/credentials/playservices/controllers/identitycredentials/createpasswordcredential/CreatePasswordCredentialController;->$r8$lambda$mA34QPzQkqAxxlL7Ec_C-PwO0jA(Landroid/os/CancellationSignal;Lj90;)Lkotlin/Unit;

    .line 131
    .line 132
    .line 133
    move-result-object p0

    .line 134
    return-object p0

    .line 135
    :pswitch_c
    check-cast p1, Landroid/os/CancellationSignal;

    .line 136
    .line 137
    check-cast p2, Lj90;

    .line 138
    .line 139
    invoke-static {p1, p2}, Landroidx/credentials/playservices/controllers/identitycredentials/createdigitalcredential/CreateDigitalCredentialController;->$r8$lambda$J1htrB2uNdrJnHrX43CVgGEgs7o(Landroid/os/CancellationSignal;Lj90;)Lkotlin/Unit;

    .line 140
    .line 141
    .line 142
    move-result-object p0

    .line 143
    return-object p0

    .line 144
    :pswitch_d
    check-cast p1, Lkp;

    .line 145
    .line 146
    check-cast p2, Lip;

    .line 147
    .line 148
    invoke-interface {p1, p2}, Lkp;->l(Lkp;)Lkp;

    .line 149
    .line 150
    .line 151
    move-result-object p0

    .line 152
    return-object p0

    .line 153
    :pswitch_e
    check-cast p1, Lkp;

    .line 154
    .line 155
    check-cast p2, Lip;

    .line 156
    .line 157
    invoke-interface {p1, p2}, Lkp;->l(Lkp;)Lkp;

    .line 158
    .line 159
    .line 160
    move-result-object p0

    .line 161
    return-object p0

    .line 162
    :pswitch_f
    check-cast p1, Ljava/lang/Boolean;

    .line 163
    .line 164
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 165
    .line 166
    .line 167
    move-result p0

    .line 168
    check-cast p2, Lip;

    .line 169
    .line 170
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 171
    .line 172
    .line 173
    move-result-object p0

    .line 174
    return-object p0

    .line 175
    :pswitch_10
    check-cast p1, Lkp;

    .line 176
    .line 177
    check-cast p2, Lip;

    .line 178
    .line 179
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 180
    .line 181
    .line 182
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 183
    .line 184
    .line 185
    invoke-interface {p2}, Lip;->getKey()Ljp;

    .line 186
    .line 187
    .line 188
    move-result-object p0

    .line 189
    invoke-interface {p1, p0}, Lkp;->u(Ljp;)Lkp;

    .line 190
    .line 191
    .line 192
    move-result-object p0

    .line 193
    sget-object p1, Lhz;->V:Lhz;

    .line 194
    .line 195
    if-ne p0, p1, :cond_2

    .line 196
    .line 197
    goto :goto_2

    .line 198
    :cond_2
    sget-object v0, Lmo2;->a0:Lmo2;

    .line 199
    .line 200
    invoke-interface {p0, v0}, Lkp;->o(Ljp;)Lip;

    .line 201
    .line 202
    .line 203
    move-result-object v1

    .line 204
    check-cast v1, Lnp;

    .line 205
    .line 206
    if-nez v1, :cond_3

    .line 207
    .line 208
    new-instance p1, Lqm;

    .line 209
    .line 210
    invoke-direct {p1, p2, p0}, Lqm;-><init>(Lip;Lkp;)V

    .line 211
    .line 212
    .line 213
    :goto_1
    move-object p2, p1

    .line 214
    goto :goto_2

    .line 215
    :cond_3
    invoke-interface {p0, v0}, Lkp;->u(Ljp;)Lkp;

    .line 216
    .line 217
    .line 218
    move-result-object p0

    .line 219
    if-ne p0, p1, :cond_4

    .line 220
    .line 221
    new-instance p0, Lqm;

    .line 222
    .line 223
    invoke-direct {p0, v1, p2}, Lqm;-><init>(Lip;Lkp;)V

    .line 224
    .line 225
    .line 226
    move-object p2, p0

    .line 227
    goto :goto_2

    .line 228
    :cond_4
    new-instance p1, Lqm;

    .line 229
    .line 230
    new-instance v0, Lqm;

    .line 231
    .line 232
    invoke-direct {v0, p2, p0}, Lqm;-><init>(Lip;Lkp;)V

    .line 233
    .line 234
    .line 235
    invoke-direct {p1, v1, v0}, Lqm;-><init>(Lip;Lkp;)V

    .line 236
    .line 237
    .line 238
    goto :goto_1

    .line 239
    :goto_2
    return-object p2

    .line 240
    :pswitch_11
    check-cast p1, Ljava/lang/String;

    .line 241
    .line 242
    check-cast p2, Lip;

    .line 243
    .line 244
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 245
    .line 246
    .line 247
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 248
    .line 249
    .line 250
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 251
    .line 252
    .line 253
    move-result p0

    .line 254
    if-nez p0, :cond_5

    .line 255
    .line 256
    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 257
    .line 258
    .line 259
    move-result-object p0

    .line 260
    goto :goto_3

    .line 261
    :cond_5
    new-instance p0, Ljava/lang/StringBuilder;

    .line 262
    .line 263
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 264
    .line 265
    .line 266
    const-string p1, ", "

    .line 267
    .line 268
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    .line 270
    .line 271
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 272
    .line 273
    .line 274
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 275
    .line 276
    .line 277
    move-result-object p0

    .line 278
    :goto_3
    return-object p0

    .line 279
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
