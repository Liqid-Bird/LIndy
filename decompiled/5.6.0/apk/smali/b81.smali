.class public final Lb81;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public final synthetic Z:I

.field public final synthetic a0:J

.field public final synthetic b0:Ljava/lang/Object;

.field public final synthetic c0:Ljava/lang/Object;

.field public final synthetic d0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p7, p0, Lb81;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Lb81;->b0:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lb81;->c0:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lb81;->d0:Ljava/lang/Object;

    .line 8
    .line 9
    iput-wide p4, p0, Lb81;->a0:J

    .line 10
    .line 11
    const/4 p1, 0x2

    .line 12
    invoke-direct {p0, p1, p6}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 12

    .line 1
    iget p1, p0, Lb81;->Z:I

    .line 2
    .line 3
    iget-object v0, p0, Lb81;->d0:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v1, p0, Lb81;->c0:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v2, p0, Lb81;->b0:Ljava/lang/Object;

    .line 8
    .line 9
    packed-switch p1, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    new-instance v3, Lb81;

    .line 13
    .line 14
    move-object v4, v2

    .line 15
    check-cast v4, Lwi1;

    .line 16
    .line 17
    move-object v5, v1

    .line 18
    check-cast v5, Lra1;

    .line 19
    .line 20
    move-object v6, v0

    .line 21
    check-cast v6, Lra1;

    .line 22
    .line 23
    iget-wide v7, p0, Lb81;->a0:J

    .line 24
    .line 25
    const/4 v10, 0x1

    .line 26
    move-object v9, p2

    .line 27
    invoke-direct/range {v3 .. v10}, Lb81;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLkotlin/coroutines/Continuation;I)V

    .line 28
    .line 29
    .line 30
    return-object v3

    .line 31
    :pswitch_0
    move-object v9, p2

    .line 32
    new-instance v4, Lb81;

    .line 33
    .line 34
    move-object v5, v2

    .line 35
    check-cast v5, Le31;

    .line 36
    .line 37
    move-object v6, v1

    .line 38
    check-cast v6, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 39
    .line 40
    move-object v7, v0

    .line 41
    check-cast v7, Ljava/lang/String;

    .line 42
    .line 43
    iget-wide p0, p0, Lb81;->a0:J

    .line 44
    .line 45
    const/4 v11, 0x0

    .line 46
    move-object v10, v9

    .line 47
    move-wide v8, p0

    .line 48
    invoke-direct/range {v4 .. v11}, Lb81;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;JLkotlin/coroutines/Continuation;I)V

    .line 49
    .line 50
    .line 51
    return-object v4

    .line 52
    nop

    .line 53
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lb81;->Z:I

    .line 2
    .line 3
    check-cast p1, Lup;

    .line 4
    .line 5
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1, p2}, Lb81;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lb81;

    .line 15
    .line 16
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Lb81;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_0
    invoke-virtual {p0, p1, p2}, Lb81;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lb81;

    .line 28
    .line 29
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 30
    .line 31
    invoke-virtual {p0, p1}, Lb81;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    return-object p0

    .line 36
    nop

    .line 37
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 13

    .line 1
    iget v0, p0, Lb81;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lb81;->d0:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lb81;->c0:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v3, p0, Lb81;->b0:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    packed-switch v0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    move-object p1, v3

    .line 19
    check-cast p1, Lwi1;

    .line 20
    .line 21
    iget-boolean v0, p1, Lwi1;->b:Z

    .line 22
    .line 23
    iget-object p1, p1, Lwi1;->a:Ljava/lang/String;

    .line 24
    .line 25
    const/4 v4, 0x0

    .line 26
    if-eqz v0, :cond_0

    .line 27
    .line 28
    const-string v0, "file://"

    .line 29
    .line 30
    invoke-static {p1, v0}, Lgd1;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    :goto_0
    move-object v7, p1

    .line 35
    goto :goto_3

    .line 36
    :cond_0
    invoke-static {p1}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-virtual {p1}, Ljava/net/URI;->toURL()Ljava/net/URL;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 45
    .line 46
    .line 47
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 48
    .line 49
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p1}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    .line 53
    .line 54
    .line 55
    move-result-object p1

    .line 56
    const/16 v5, 0x1000

    .line 57
    .line 58
    :try_start_0
    new-array v5, v5, [B

    .line 59
    .line 60
    :goto_1
    invoke-virtual {p1, v5}, Ljava/io/InputStream;->read([B)I

    .line 61
    .line 62
    .line 63
    move-result v6

    .line 64
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 65
    .line 66
    .line 67
    move-result-object v7

    .line 68
    if-lez v6, :cond_1

    .line 69
    .line 70
    goto :goto_2

    .line 71
    :cond_1
    move-object v7, v4

    .line 72
    :goto_2
    if-eqz v7, :cond_2

    .line 73
    .line 74
    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    const/4 v7, 0x0

    .line 79
    invoke-virtual {v0, v5, v7, v6}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 80
    .line 81
    .line 82
    goto :goto_1

    .line 83
    :catchall_0
    move-exception v0

    .line 84
    move-object p0, v0

    .line 85
    goto :goto_4

    .line 86
    :cond_2
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    .line 88
    invoke-interface {p1}, Ljava/io/Closeable;->close()V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 92
    .line 93
    .line 94
    move-result-object p1

    .line 95
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 96
    .line 97
    .line 98
    const-string v0, "sound"

    .line 99
    .line 100
    const-string v5, ""

    .line 101
    .line 102
    invoke-static {v0, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    new-instance v5, Ljava/io/FileOutputStream;

    .line 107
    .line 108
    invoke-direct {v5, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 109
    .line 110
    .line 111
    :try_start_1
    invoke-virtual {v5, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v0}, Ljava/io/File;->deleteOnExit()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 115
    .line 116
    .line 117
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object p1

    .line 124
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 125
    .line 126
    .line 127
    goto :goto_0

    .line 128
    :goto_3
    move-object v6, v2

    .line 129
    check-cast v6, Lra1;

    .line 130
    .line 131
    iget-object p1, v6, Lra1;->X:Lwo;

    .line 132
    .line 133
    sget-object v0, Ldx;->a:Lev;

    .line 134
    .line 135
    sget-object v0, Lmo0;->a:Lbe0;

    .line 136
    .line 137
    new-instance v5, Lqa1;

    .line 138
    .line 139
    move-object v8, v1

    .line 140
    check-cast v8, Lra1;

    .line 141
    .line 142
    move-object v9, v3

    .line 143
    check-cast v9, Lwi1;

    .line 144
    .line 145
    iget-wide v10, p0, Lb81;->a0:J

    .line 146
    .line 147
    const/4 v12, 0x0

    .line 148
    invoke-direct/range {v5 .. v12}, Lqa1;-><init>(Lra1;Ljava/lang/String;Lra1;Lwi1;JLkotlin/coroutines/Continuation;)V

    .line 149
    .line 150
    .line 151
    const/4 p0, 0x2

    .line 152
    invoke-static {p1, v0, v4, v5, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 153
    .line 154
    .line 155
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 156
    .line 157
    return-object p0

    .line 158
    :catchall_1
    move-exception v0

    .line 159
    move-object p0, v0

    .line 160
    :try_start_2
    throw p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 161
    :catchall_2
    move-exception v0

    .line 162
    move-object p1, v0

    .line 163
    invoke-static {v5, p0}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 164
    .line 165
    .line 166
    throw p1

    .line 167
    :goto_4
    :try_start_3
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 168
    :catchall_3
    move-exception v0

    .line 169
    invoke-static {p1, p0}, Lo82;->a(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 170
    .line 171
    .line 172
    throw v0

    .line 173
    :pswitch_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 174
    .line 175
    .line 176
    check-cast v3, Le31;

    .line 177
    .line 178
    check-cast v2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 179
    .line 180
    invoke-virtual {v3, v2}, Le31;->c(Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;)Landroid/content/SharedPreferences;

    .line 181
    .line 182
    .line 183
    move-result-object p1

    .line 184
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 185
    .line 186
    .line 187
    move-result-object p1

    .line 188
    check-cast v1, Ljava/lang/String;

    .line 189
    .line 190
    iget-wide v2, p0, Lb81;->a0:J

    .line 191
    .line 192
    invoke-interface {p1, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    .line 193
    .line 194
    .line 195
    move-result-object p0

    .line 196
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 197
    .line 198
    .line 199
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 200
    .line 201
    return-object p0

    .line 202
    nop

    .line 203
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
