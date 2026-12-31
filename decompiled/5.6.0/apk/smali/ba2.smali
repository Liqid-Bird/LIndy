.class public abstract Lba2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Ljava/lang/String;Landroid/os/Bundle;)Lhr;
    .locals 5

    .line 1
    const-string v0, "androidx.credentials.TYPE_RESTORE_CREDENTIAL"

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 7
    .line 8
    .line 9
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    sparse-switch v1, :sswitch_data_0

    .line 14
    .line 15
    .line 16
    goto/16 :goto_0

    .line 17
    .line 18
    :sswitch_0
    const-string v0, "androidx.credentials.TYPE_PUBLIC_KEY_CREDENTIAL"

    .line 19
    .line 20
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v0
    :try_end_0
    .catch Lh90; {:try_start_0 .. :try_end_0} :catch_4

    .line 24
    if-eqz v0, :cond_3

    .line 25
    .line 26
    :try_start_1
    const-string v0, "androidx.credentials.BUNDLE_KEY_AUTHENTICATION_RESPONSE_JSON"

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    new-instance v1, Luw;

    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    const/4 v2, 0x2

    .line 38
    invoke-direct {v1, v0, p1, v2}, Luw;-><init>(Ljava/lang/String;Landroid/os/Bundle;I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 39
    .line 40
    .line 41
    return-object v1

    .line 42
    :catch_0
    :try_start_2
    new-instance v0, Lh90;

    .line 43
    .line 44
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 45
    .line 46
    .line 47
    throw v0

    .line 48
    :sswitch_1
    const-string v0, "android.credentials.TYPE_PASSWORD_CREDENTIAL"

    .line 49
    .line 50
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v0
    :try_end_2
    .catch Lh90; {:try_start_2 .. :try_end_2} :catch_4

    .line 54
    if-eqz v0, :cond_3

    .line 55
    .line 56
    :try_start_3
    const-string v0, "androidx.credentials.BUNDLE_KEY_ID"

    .line 57
    .line 58
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    const-string v1, "androidx.credentials.BUNDLE_KEY_PASSWORD"

    .line 63
    .line 64
    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    new-instance v2, Luw;

    .line 69
    .line 70
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    const/4 v0, 0x1

    .line 77
    invoke-direct {v2, v1, p1, v0}, Luw;-><init>(Ljava/lang/String;Landroid/os/Bundle;I)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 78
    .line 79
    .line 80
    return-object v2

    .line 81
    :catch_1
    :try_start_4
    new-instance v0, Lh90;

    .line 82
    .line 83
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 84
    .line 85
    .line 86
    throw v0

    .line 87
    :sswitch_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v1

    .line 91
    if-eqz v1, :cond_3

    .line 92
    .line 93
    const-string v1, "androidx.credentials.BUNDLE_KEY_GET_RESTORE_CREDENTIAL_RESPONSE"

    .line 94
    .line 95
    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v1

    .line 99
    if-eqz v1, :cond_1

    .line 100
    .line 101
    new-instance v2, Luw;

    .line 102
    .line 103
    invoke-direct {v2, v0, p1}, Lhr;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 107
    .line 108
    .line 109
    move-result v0
    :try_end_4
    .catch Lh90; {:try_start_4 .. :try_end_4} :catch_4

    .line 110
    if-eqz v0, :cond_0

    .line 111
    .line 112
    :try_start_5
    new-instance v0, Lorg/json/JSONObject;

    .line 113
    .line 114
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2

    .line 115
    .line 116
    .line 117
    return-object v2

    .line 118
    :catch_2
    :cond_0
    :try_start_6
    const-string v0, "authenticationResponseJson must not be empty, and must be a valid JSON"

    .line 119
    .line 120
    new-instance v1, Ljava/lang/IllegalArgumentException;

    .line 121
    .line 122
    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    throw v1

    .line 126
    :cond_1
    new-instance v0, Lvs0;

    .line 127
    .line 128
    const-string v1, "The device does not contain a restore credential."

    .line 129
    .line 130
    invoke-direct {v0, v1}, Lvs0;-><init>(Ljava/lang/CharSequence;)V

    .line 131
    .line 132
    .line 133
    throw v0

    .line 134
    :sswitch_3
    const-string v0, "androidx.credentials.TYPE_DIGITAL_CREDENTIAL"

    .line 135
    .line 136
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 137
    .line 138
    .line 139
    move-result v0
    :try_end_6
    .catch Lh90; {:try_start_6 .. :try_end_6} :catch_4

    .line 140
    if-eqz v0, :cond_3

    .line 141
    .line 142
    :try_start_7
    const-string v0, "androidx.credentials.BUNDLE_KEY_REQUEST_JSON"

    .line 143
    .line 144
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 149
    .line 150
    .line 151
    instance-of v1, v0, [B

    .line 152
    .line 153
    const/4 v2, 0x0

    .line 154
    if-eqz v1, :cond_2

    .line 155
    .line 156
    new-instance v1, Luw;

    .line 157
    .line 158
    new-instance v3, Ljava/lang/String;

    .line 159
    .line 160
    check-cast v0, [B

    .line 161
    .line 162
    sget-object v4, Lyk;->a:Ljava/nio/charset/Charset;

    .line 163
    .line 164
    invoke-direct {v3, v0, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 165
    .line 166
    .line 167
    invoke-direct {v1, v3, p1, v2}, Luw;-><init>(Ljava/lang/String;Landroid/os/Bundle;I)V

    .line 168
    .line 169
    .line 170
    return-object v1

    .line 171
    :cond_2
    new-instance v1, Luw;

    .line 172
    .line 173
    check-cast v0, Ljava/lang/String;

    .line 174
    .line 175
    invoke-direct {v1, v0, p1, v2}, Luw;-><init>(Ljava/lang/String;Landroid/os/Bundle;I)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_3

    .line 176
    .line 177
    .line 178
    return-object v1

    .line 179
    :catch_3
    :try_start_8
    new-instance v0, Lh90;

    .line 180
    .line 181
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 182
    .line 183
    .line 184
    throw v0

    .line 185
    :cond_3
    :goto_0
    new-instance v0, Lh90;

    .line 186
    .line 187
    invoke-direct {v0}, Ljava/lang/Exception;-><init>()V

    .line 188
    .line 189
    .line 190
    throw v0
    :try_end_8
    .catch Lh90; {:try_start_8 .. :try_end_8} :catch_4

    .line 191
    :catch_4
    new-instance v0, Lws;

    .line 192
    .line 193
    invoke-direct {v0, p0, p1}, Lws;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 194
    .line 195
    .line 196
    return-object v0

    .line 197
    :sswitch_data_0
    .sparse-switch
        -0x640a7654 -> :sswitch_3
        -0x3ff0a08a -> :sswitch_2
        -0x20663139 -> :sswitch_1
        -0x5aa2881 -> :sswitch_0
    .end sparse-switch
.end method
