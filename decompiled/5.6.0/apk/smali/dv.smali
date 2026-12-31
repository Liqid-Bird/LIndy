.class public final synthetic Ldv;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public W:Ljava/lang/Object;

.field public X:Ljava/lang/Object;

.field public Y:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 1

    .line 14
    const/4 v0, 0x2

    iput v0, p0, Ldv;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lfv;Lo8;Lo7;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Ldv;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Ldv;->W:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Ldv;->X:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p3, p0, Ldv;->Y:Ljava/lang/Object;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(Lh60;Lmq0;Lg60;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Ldv;->V:I

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldv;->Y:Ljava/lang/Object;

    .line 16
    iput-object p2, p0, Ldv;->W:Ljava/lang/Object;

    .line 17
    iput-object p3, p0, Ldv;->X:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    new-instance v0, Ljava/io/StringWriter;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Ljava/io/PrintWriter;

    .line 7
    .line 8
    invoke-direct {v1, v0}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    .line 9
    .line 10
    .line 11
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    const-string p1, "Unknown error"

    .line 26
    .line 27
    :goto_0
    iget-object p0, p0, Ldv;->X:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast p0, Lg60;

    .line 30
    .line 31
    const-string v1, "Exception encountered"

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/io/StringWriter;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-virtual {p0, v1, p1, v0}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    return-void
.end method

.method public final run()V
    .locals 9

    .line 1
    iget v0, p0, Ldv;->V:I

    .line 2
    .line 3
    const/16 v1, 0x8

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    :try_start_0
    iget-object v0, p0, Ldv;->W:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v0, Lg70;

    .line 11
    .line 12
    invoke-virtual {v0}, Lg70;->call()Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    goto :goto_0

    .line 17
    :catch_0
    const/4 v0, 0x0

    .line 18
    :goto_0
    iget-object v2, p0, Ldv;->X:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v2, Loy;

    .line 21
    .line 22
    iget-object p0, p0, Ldv;->Y:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast p0, Landroid/os/Handler;

    .line 25
    .line 26
    new-instance v3, Lna0;

    .line 27
    .line 28
    invoke-direct {v3, v1, v2, v0}, Lna0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :pswitch_0
    iget-object v0, p0, Ldv;->Y:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v0, Lh60;

    .line 38
    .line 39
    iget-object v1, p0, Ldv;->W:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast v1, Lmq0;

    .line 42
    .line 43
    if-eqz v1, :cond_0

    .line 44
    .line 45
    :try_start_1
    iget-object v2, v1, Lmq0;->b:Ljava/lang/Object;

    .line 46
    .line 47
    if-nez v2, :cond_1

    .line 48
    .line 49
    :cond_0
    move-object v4, p0

    .line 50
    goto :goto_2

    .line 51
    :cond_1
    instance-of v3, v2, Ljava/util/Map;

    .line 52
    .line 53
    if-nez v3, :cond_2

    .line 54
    .line 55
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 56
    .line 57
    const-string v1, "Method call arguments must be a Map"

    .line 58
    .line 59
    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0, v0}, Ldv;->a(Ljava/lang/Throwable;)V

    .line 63
    .line 64
    .line 65
    goto :goto_4

    .line 66
    :catchall_0
    move-exception v0

    .line 67
    move-object v4, p0

    .line 68
    goto :goto_3

    .line 69
    :cond_2
    check-cast v2, Ljava/util/Map;

    .line 70
    .line 71
    const-string v3, "options"

    .line 72
    .line 73
    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    instance-of v3, v2, Ljava/util/Map;

    .line 78
    .line 79
    if-eqz v3, :cond_3

    .line 80
    .line 81
    check-cast v2, Ljava/util/Map;

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_3
    new-instance v2, Ljava/util/HashMap;

    .line 85
    .line 86
    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 87
    .line 88
    .line 89
    :goto_1
    new-instance v6, Lf60;

    .line 90
    .line 91
    invoke-direct {v6, v2}, Lf60;-><init>(Ljava/util/Map;)V

    .line 92
    .line 93
    .line 94
    const-string v2, "checkUpgradeStatus"

    .line 95
    .line 96
    iget-object v1, v1, Lmq0;->a:Ljava/lang/String;

    .line 97
    .line 98
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 99
    .line 100
    .line 101
    move-result v1

    .line 102
    if-eqz v1, :cond_4

    .line 103
    .line 104
    iget-object v1, p0, Ldv;->X:Ljava/lang/Object;

    .line 105
    .line 106
    check-cast v1, Lg60;

    .line 107
    .line 108
    iget-object v0, v0, Lh60;->W:Landroid/content/Context;

    .line 109
    .line 110
    invoke-static {v0, v6}, Lwh2;->b(Landroid/content/Context;Lf60;)Ljava/util/HashMap;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    invoke-virtual {v1, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 115
    .line 116
    .line 117
    goto :goto_4

    .line 118
    :cond_4
    invoke-virtual {v0, v6}, Lh60;->b(Lf60;)Le60;

    .line 119
    .line 120
    .line 121
    move-result-object v5

    .line 122
    new-instance v3, Lo4;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    .line 124
    const/16 v7, 0x14

    .line 125
    .line 126
    const/4 v8, 0x0

    .line 127
    move-object v4, p0

    .line 128
    :try_start_2
    invoke-direct/range {v3 .. v8}, Lo4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v5, v6, v3}, Le60;->k(Lf60;Lo4;)V

    .line 132
    .line 133
    .line 134
    goto :goto_4

    .line 135
    :catchall_1
    move-exception v0

    .line 136
    goto :goto_3

    .line 137
    :goto_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 138
    .line 139
    const-string v0, "Method call arguments are null"

    .line 140
    .line 141
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v4, p0}, Ldv;->a(Ljava/lang/Throwable;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 145
    .line 146
    .line 147
    goto :goto_4

    .line 148
    :goto_3
    instance-of p0, v0, Ljava/lang/VirtualMachineError;

    .line 149
    .line 150
    if-nez p0, :cond_5

    .line 151
    .line 152
    invoke-virtual {v4, v0}, Ldv;->a(Ljava/lang/Throwable;)V

    .line 153
    .line 154
    .line 155
    :goto_4
    return-void

    .line 156
    :cond_5
    check-cast v0, Ljava/lang/VirtualMachineError;

    .line 157
    .line 158
    throw v0

    .line 159
    :pswitch_1
    move-object v4, p0

    .line 160
    iget-object p0, v4, Ldv;->W:Ljava/lang/Object;

    .line 161
    .line 162
    check-cast p0, Lfv;

    .line 163
    .line 164
    iget-object v0, v4, Ldv;->X:Ljava/lang/Object;

    .line 165
    .line 166
    check-cast v0, Lo8;

    .line 167
    .line 168
    iget-object v2, v0, Lo8;->a:Ljava/lang/String;

    .line 169
    .line 170
    iget-object v3, v4, Ldv;->Y:Ljava/lang/Object;

    .line 171
    .line 172
    check-cast v3, Lo7;

    .line 173
    .line 174
    sget-object v4, Lfv;->f:Ljava/util/logging/Logger;

    .line 175
    .line 176
    const-string v5, "Transport backend \'"

    .line 177
    .line 178
    :try_start_3
    iget-object v6, p0, Lfv;->c:Lcq0;

    .line 179
    .line 180
    invoke-virtual {v6, v2}, Lcq0;->a(Ljava/lang/String;)Lnh1;

    .line 181
    .line 182
    .line 183
    move-result-object v6

    .line 184
    if-nez v6, :cond_6

    .line 185
    .line 186
    new-instance p0, Ljava/lang/StringBuilder;

    .line 187
    .line 188
    invoke-direct {p0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 192
    .line 193
    .line 194
    const-string v0, "\' is not registered"

    .line 195
    .line 196
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    .line 198
    .line 199
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 200
    .line 201
    .line 202
    move-result-object p0

    .line 203
    invoke-virtual {v4, p0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 207
    .line 208
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 209
    .line 210
    .line 211
    goto :goto_6

    .line 212
    :catch_1
    move-exception v0

    .line 213
    move-object p0, v0

    .line 214
    goto :goto_5

    .line 215
    :cond_6
    check-cast v6, Lik;

    .line 216
    .line 217
    invoke-virtual {v6, v3}, Lik;->a(Lo7;)Lo7;

    .line 218
    .line 219
    .line 220
    move-result-object v2

    .line 221
    iget-object v3, p0, Lfv;->e:Lh31;

    .line 222
    .line 223
    new-instance v5, Lo4;

    .line 224
    .line 225
    invoke-direct {v5, p0, v0, v2, v1}, Lo4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 226
    .line 227
    .line 228
    invoke-virtual {v3, v5}, Lh31;->e(Lbf1;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    .line 229
    .line 230
    .line 231
    goto :goto_6

    .line 232
    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    .line 233
    .line 234
    const-string v1, "Error scheduling event "

    .line 235
    .line 236
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 237
    .line 238
    .line 239
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object p0

    .line 243
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    .line 245
    .line 246
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object p0

    .line 250
    invoke-virtual {v4, p0}, Ljava/util/logging/Logger;->warning(Ljava/lang/String;)V

    .line 251
    .line 252
    .line 253
    :goto_6
    return-void

    .line 254
    nop

    .line 255
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
