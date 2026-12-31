.class public final Lpc0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final synthetic a:Lpc0;

.field public static final b:Lcf1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lpc0;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lpc0;->a:Lpc0;

    .line 7
    .line 8
    new-instance v0, Lt1;

    .line 9
    .line 10
    const/4 v1, 0x4

    .line 11
    invoke-direct {v0, v1}, Lt1;-><init>(I)V

    .line 12
    .line 13
    .line 14
    new-instance v1, Lcf1;

    .line 15
    .line 16
    invoke-direct {v1, v0}, Lcf1;-><init>(Lj90;)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lpc0;->b:Lcf1;

    .line 20
    .line 21
    return-void
.end method

.method public static a()Lop0;
    .locals 1

    .line 1
    sget-object v0, Lpc0;->b:Lcf1;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Lop0;

    .line 8
    .line 9
    return-object v0
.end method

.method public static b(Lpc0;Lu9;Luc0;)V
    .locals 12

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    const-string p0, ""

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-lez v0, :cond_0

    .line 14
    .line 15
    const-string v0, "."

    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    :cond_0
    new-instance v0, Lx0;

    .line 22
    .line 23
    const-string v1, "dev.flutter.pigeon.google_sign_in_android.GoogleSignInApi.getGoogleServicesJsonServerClientId"

    .line 24
    .line 25
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-static {}, Lpc0;->a()Lop0;

    .line 30
    .line 31
    .line 32
    move-result-object v3

    .line 33
    const/4 v5, 0x2

    .line 34
    const/4 v10, 0x0

    .line 35
    move-object v1, p1

    .line 36
    move-object v4, v10

    .line 37
    invoke-direct/range {v0 .. v5}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 38
    .line 39
    .line 40
    move-object v7, v1

    .line 41
    if-eqz p2, :cond_1

    .line 42
    .line 43
    new-instance p1, Loc0;

    .line 44
    .line 45
    const/4 v1, 0x0

    .line 46
    invoke-direct {p1, p2, v1}, Loc0;-><init>(Lqc0;I)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, p1}, Lx0;->D(Li9;)V

    .line 50
    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    invoke-virtual {v0, v10}, Lx0;->D(Li9;)V

    .line 54
    .line 55
    .line 56
    :goto_0
    new-instance v6, Lx0;

    .line 57
    .line 58
    const-string p1, "dev.flutter.pigeon.google_sign_in_android.GoogleSignInApi.getCredential"

    .line 59
    .line 60
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v8

    .line 64
    invoke-static {}, Lpc0;->a()Lop0;

    .line 65
    .line 66
    .line 67
    move-result-object v9

    .line 68
    const/4 v11, 0x2

    .line 69
    invoke-direct/range {v6 .. v11}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 70
    .line 71
    .line 72
    if-eqz p2, :cond_2

    .line 73
    .line 74
    new-instance p1, Loc0;

    .line 75
    .line 76
    const/4 v0, 0x1

    .line 77
    invoke-direct {p1, p2, v0}, Loc0;-><init>(Lqc0;I)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v6, p1}, Lx0;->D(Li9;)V

    .line 81
    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_2
    invoke-virtual {v6, v10}, Lx0;->D(Li9;)V

    .line 85
    .line 86
    .line 87
    :goto_1
    new-instance v6, Lx0;

    .line 88
    .line 89
    const-string p1, "dev.flutter.pigeon.google_sign_in_android.GoogleSignInApi.clearCredentialState"

    .line 90
    .line 91
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v8

    .line 95
    invoke-static {}, Lpc0;->a()Lop0;

    .line 96
    .line 97
    .line 98
    move-result-object v9

    .line 99
    const/4 v11, 0x2

    .line 100
    invoke-direct/range {v6 .. v11}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 101
    .line 102
    .line 103
    if-eqz p2, :cond_3

    .line 104
    .line 105
    new-instance p1, Loc0;

    .line 106
    .line 107
    const/4 v0, 0x2

    .line 108
    invoke-direct {p1, p2, v0}, Loc0;-><init>(Lqc0;I)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {v6, p1}, Lx0;->D(Li9;)V

    .line 112
    .line 113
    .line 114
    goto :goto_2

    .line 115
    :cond_3
    invoke-virtual {v6, v10}, Lx0;->D(Li9;)V

    .line 116
    .line 117
    .line 118
    :goto_2
    new-instance v6, Lx0;

    .line 119
    .line 120
    const-string p1, "dev.flutter.pigeon.google_sign_in_android.GoogleSignInApi.clearAuthorizationToken"

    .line 121
    .line 122
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object v8

    .line 126
    invoke-static {}, Lpc0;->a()Lop0;

    .line 127
    .line 128
    .line 129
    move-result-object v9

    .line 130
    const/4 v11, 0x2

    .line 131
    invoke-direct/range {v6 .. v11}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 132
    .line 133
    .line 134
    if-eqz p2, :cond_4

    .line 135
    .line 136
    new-instance p1, Loc0;

    .line 137
    .line 138
    const/4 v0, 0x3

    .line 139
    invoke-direct {p1, p2, v0}, Loc0;-><init>(Lqc0;I)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {v6, p1}, Lx0;->D(Li9;)V

    .line 143
    .line 144
    .line 145
    goto :goto_3

    .line 146
    :cond_4
    invoke-virtual {v6, v10}, Lx0;->D(Li9;)V

    .line 147
    .line 148
    .line 149
    :goto_3
    new-instance v6, Lx0;

    .line 150
    .line 151
    const-string p1, "dev.flutter.pigeon.google_sign_in_android.GoogleSignInApi.authorize"

    .line 152
    .line 153
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v8

    .line 157
    invoke-static {}, Lpc0;->a()Lop0;

    .line 158
    .line 159
    .line 160
    move-result-object v9

    .line 161
    const/4 v11, 0x2

    .line 162
    invoke-direct/range {v6 .. v11}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 163
    .line 164
    .line 165
    if-eqz p2, :cond_5

    .line 166
    .line 167
    new-instance p1, Loc0;

    .line 168
    .line 169
    const/4 v0, 0x4

    .line 170
    invoke-direct {p1, p2, v0}, Loc0;-><init>(Lqc0;I)V

    .line 171
    .line 172
    .line 173
    invoke-virtual {v6, p1}, Lx0;->D(Li9;)V

    .line 174
    .line 175
    .line 176
    goto :goto_4

    .line 177
    :cond_5
    invoke-virtual {v6, v10}, Lx0;->D(Li9;)V

    .line 178
    .line 179
    .line 180
    :goto_4
    new-instance v6, Lx0;

    .line 181
    .line 182
    const-string p1, "dev.flutter.pigeon.google_sign_in_android.GoogleSignInApi.revokeAccess"

    .line 183
    .line 184
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v8

    .line 188
    invoke-static {}, Lpc0;->a()Lop0;

    .line 189
    .line 190
    .line 191
    move-result-object v9

    .line 192
    const/4 v11, 0x2

    .line 193
    invoke-direct/range {v6 .. v11}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 194
    .line 195
    .line 196
    if-eqz p2, :cond_6

    .line 197
    .line 198
    new-instance p0, Loc0;

    .line 199
    .line 200
    const/4 p1, 0x5

    .line 201
    invoke-direct {p0, p2, p1}, Loc0;-><init>(Lqc0;I)V

    .line 202
    .line 203
    .line 204
    invoke-virtual {v6, p0}, Lx0;->D(Li9;)V

    .line 205
    .line 206
    .line 207
    return-void

    .line 208
    :cond_6
    invoke-virtual {v6, v10}, Lx0;->D(Li9;)V

    .line 209
    .line 210
    .line 211
    return-void
.end method
