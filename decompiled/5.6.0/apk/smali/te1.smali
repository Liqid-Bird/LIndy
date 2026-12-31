.class public final Lte1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lla0;
.implements Lnq0;
.implements Lbf1;
.implements Ltm1;
.implements Lv01;
.implements Lbu0;
.implements Lzt0;
.implements Lwt0;


# instance fields
.field public final synthetic V:I

.field public final W:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>()V
    .locals 2

    .line 1
    const/4 v0, 0x6

    .line 2
    iput v0, p0, Lte1;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    new-instance v0, Ljava/util/concurrent/CountDownLatch;

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    invoke-direct {v0, v1}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 11
    .line 12
    .line 13
    iput-object v0, p0, Lte1;->W:Ljava/lang/Object;

    .line 14
    .line 15
    return-void
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 17
    iput p1, p0, Lte1;->V:I

    iput-object p2, p0, Lte1;->W:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lqm1;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lte1;->V:I

    sget v0, Lxn1;->b:I

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput-object p1, p0, Lte1;->W:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lvh0;Lw3;)V
    .locals 0

    const/4 p1, 0x5

    iput p1, p0, Lte1;->V:I

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lte1;->W:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lte1;->V:I

    .line 2
    .line 3
    iget-object p0, p0, Lte1;->W:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Ljava/util/concurrent/CountDownLatch;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    check-cast p1, Ljava/lang/Void;

    .line 15
    .line 16
    check-cast p0, Lfe1;

    .line 17
    .line 18
    invoke-virtual {p0}, Lfe1;->run()V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    nop

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    .line 1
    iget v0, p0, Lte1;->V:I

    .line 2
    .line 3
    iget-object p0, p0, Lte1;->W:Ljava/lang/Object;

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    packed-switch v0, :pswitch_data_0

    .line 7
    .line 8
    .line 9
    check-cast p2, Lmf1;

    .line 10
    .line 11
    check-cast p0, Lcom/google/android/gms/identitycredentials/GetCredentialRequest;

    .line 12
    .line 13
    check-cast p1, Lue0;

    .line 14
    .line 15
    new-instance v0, Luh0;

    .line 16
    .line 17
    invoke-direct {v0, p2, v1}, Luh0;-><init>(Lmf1;I)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->p()Landroid/os/IInterface;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    check-cast p1, Loe0;

    .line 25
    .line 26
    new-instance p2, Len;

    .line 27
    .line 28
    const/4 v2, -0x1

    .line 29
    const/4 v3, 0x0

    .line 30
    invoke-direct {p2, v2, v2, v3, v1}, Len;-><init>(IIIZ)V

    .line 31
    .line 32
    .line 33
    new-instance v2, Ly3;

    .line 34
    .line 35
    invoke-direct {v2, p2, v3}, Ly3;-><init>(Len;Z)V

    .line 36
    .line 37
    .line 38
    iput-boolean v3, v2, Ly3;->X:Z

    .line 39
    .line 40
    check-cast p1, Lme0;

    .line 41
    .line 42
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 43
    .line 44
    .line 45
    move-result-object p2

    .line 46
    const-string v3, "com.google.android.gms.identitycredentials.internal.IIdentityCredentialService"

    .line 47
    .line 48
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    sget v3, Lbw1;->a:I

    .line 52
    .line 53
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 54
    .line 55
    .line 56
    invoke-static {p2, p0}, Lbw1;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 57
    .line 58
    .line 59
    invoke-static {p2, v2}, Lbw1;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p1, v1, p2}, Lme0;->a(ILandroid/os/Parcel;)V

    .line 63
    .line 64
    .line 65
    return-void

    .line 66
    :pswitch_0
    check-cast p1, Llq1;

    .line 67
    .line 68
    check-cast p2, Lmf1;

    .line 69
    .line 70
    new-instance v0, Lhq1;

    .line 71
    .line 72
    invoke-direct {v0, p2, v1}, Lhq1;-><init>(Lmf1;I)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->p()Landroid/os/IInterface;

    .line 76
    .line 77
    .line 78
    move-result-object p1

    .line 79
    check-cast p1, Ltp1;

    .line 80
    .line 81
    check-cast p0, Lw3;

    .line 82
    .line 83
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 84
    .line 85
    .line 86
    move-result-object p2

    .line 87
    iget-object v1, p1, Luo1;->c:Ljava/lang/String;

    .line 88
    .line 89
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    sget v1, Ljp1;->a:I

    .line 93
    .line 94
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 95
    .line 96
    .line 97
    invoke-static {p2, p0}, Ljp1;->c(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 98
    .line 99
    .line 100
    const/4 p0, 0x0

    .line 101
    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 102
    .line 103
    .line 104
    const/4 p0, 0x2

    .line 105
    invoke-virtual {p1, p0, p2}, Luo1;->a(ILandroid/os/Parcel;)V

    .line 106
    .line 107
    .line 108
    return-void

    .line 109
    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public b()V
    .locals 0

    .line 1
    iget-object p0, p0, Lte1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/concurrent/CountDownLatch;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public onFailure(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lte1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/concurrent/CountDownLatch;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public q()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object p0, p0, Lte1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lh31;

    .line 4
    .line 5
    iget-object v0, p0, Lh31;->W:Lo00;

    .line 6
    .line 7
    invoke-virtual {v0}, Lo00;->l()J

    .line 8
    .line 9
    .line 10
    move-result-wide v0

    .line 11
    iget-object v2, p0, Lh31;->Y:Lp7;

    .line 12
    .line 13
    iget-wide v2, v2, Lp7;->d:J

    .line 14
    .line 15
    sub-long/2addr v0, v2

    .line 16
    invoke-virtual {p0}, Lh31;->a()Landroid/database/sqlite/SQLiteDatabase;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 21
    .line 22
    .line 23
    :try_start_0
    const-string v2, "events"

    .line 24
    .line 25
    const-string v3, "timestamp_ms < ?"

    .line 26
    .line 27
    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    filled-new-array {v0}, [Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    invoke-virtual {p0, v2, v3, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    .line 41
    .line 42
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 43
    .line 44
    .line 45
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    return-object p0

    .line 50
    :catchall_0
    move-exception v0

    .line 51
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 52
    .line 53
    .line 54
    throw v0
.end method

.method public t(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    return-void
.end method

.method public w(Lmq0;Lg60;)V
    .locals 19

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    const-string v2, "data"

    .line 6
    .line 7
    move-object/from16 v3, p0

    .line 8
    .line 9
    iget-object v3, v3, Lte1;->W:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v3, Ldk0;

    .line 12
    .line 13
    iget-object v4, v3, Ldk0;->X:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v4, Loe1;

    .line 16
    .line 17
    if-nez v4, :cond_0

    .line 18
    .line 19
    goto/16 :goto_b

    .line 20
    .line 21
    :cond_0
    iget-object v5, v0, Lmq0;->a:Ljava/lang/String;

    .line 22
    .line 23
    iget-object v0, v0, Lmq0;->b:Ljava/lang/Object;

    .line 24
    .line 25
    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    .line 26
    .line 27
    .line 28
    move-result v6

    .line 29
    const/16 v7, 0x8

    .line 30
    .line 31
    const/4 v8, 0x2

    .line 32
    const/4 v9, 0x1

    .line 33
    const/4 v10, 0x0

    .line 34
    const/4 v11, -0x1

    .line 35
    sparse-switch v6, :sswitch_data_0

    .line 36
    .line 37
    .line 38
    goto/16 :goto_0

    .line 39
    .line 40
    :sswitch_0
    const-string v6, "TextInput.requestAutofill"

    .line 41
    .line 42
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v5

    .line 46
    if-nez v5, :cond_1

    .line 47
    .line 48
    goto/16 :goto_0

    .line 49
    .line 50
    :cond_1
    const/16 v11, 0x9

    .line 51
    .line 52
    goto/16 :goto_0

    .line 53
    .line 54
    :sswitch_1
    const-string v6, "TextInput.clearClient"

    .line 55
    .line 56
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result v5

    .line 60
    if-nez v5, :cond_2

    .line 61
    .line 62
    goto/16 :goto_0

    .line 63
    .line 64
    :cond_2
    move v11, v7

    .line 65
    goto/16 :goto_0

    .line 66
    .line 67
    :sswitch_2
    const-string v6, "TextInput.finishAutofillContext"

    .line 68
    .line 69
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v5

    .line 73
    if-nez v5, :cond_3

    .line 74
    .line 75
    goto :goto_0

    .line 76
    :cond_3
    const/4 v11, 0x7

    .line 77
    goto :goto_0

    .line 78
    :sswitch_3
    const-string v6, "TextInput.setEditableSizeAndTransform"

    .line 79
    .line 80
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result v5

    .line 84
    if-nez v5, :cond_4

    .line 85
    .line 86
    goto :goto_0

    .line 87
    :cond_4
    const/4 v11, 0x6

    .line 88
    goto :goto_0

    .line 89
    :sswitch_4
    const-string v6, "TextInput.sendAppPrivateCommand"

    .line 90
    .line 91
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 92
    .line 93
    .line 94
    move-result v5

    .line 95
    if-nez v5, :cond_5

    .line 96
    .line 97
    goto :goto_0

    .line 98
    :cond_5
    const/4 v11, 0x5

    .line 99
    goto :goto_0

    .line 100
    :sswitch_5
    const-string v6, "TextInput.show"

    .line 101
    .line 102
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v5

    .line 106
    if-nez v5, :cond_6

    .line 107
    .line 108
    goto :goto_0

    .line 109
    :cond_6
    const/4 v11, 0x4

    .line 110
    goto :goto_0

    .line 111
    :sswitch_6
    const-string v6, "TextInput.hide"

    .line 112
    .line 113
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    move-result v5

    .line 117
    if-nez v5, :cond_7

    .line 118
    .line 119
    goto :goto_0

    .line 120
    :cond_7
    const/4 v11, 0x3

    .line 121
    goto :goto_0

    .line 122
    :sswitch_7
    const-string v6, "TextInput.setClient"

    .line 123
    .line 124
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    move-result v5

    .line 128
    if-nez v5, :cond_8

    .line 129
    .line 130
    goto :goto_0

    .line 131
    :cond_8
    move v11, v8

    .line 132
    goto :goto_0

    .line 133
    :sswitch_8
    const-string v6, "TextInput.setEditingState"

    .line 134
    .line 135
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    move-result v5

    .line 139
    if-nez v5, :cond_9

    .line 140
    .line 141
    goto :goto_0

    .line 142
    :cond_9
    move v11, v9

    .line 143
    goto :goto_0

    .line 144
    :sswitch_9
    const-string v6, "TextInput.setPlatformViewClient"

    .line 145
    .line 146
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 147
    .line 148
    .line 149
    move-result v5

    .line 150
    if-nez v5, :cond_a

    .line 151
    .line 152
    goto :goto_0

    .line 153
    :cond_a
    move v11, v10

    .line 154
    :goto_0
    const/16 v5, 0x1a

    .line 155
    .line 156
    const-string v6, "error"

    .line 157
    .line 158
    const/4 v12, 0x0

    .line 159
    packed-switch v11, :pswitch_data_0

    .line 160
    .line 161
    .line 162
    invoke-virtual {v1}, Lg60;->b()V

    .line 163
    .line 164
    .line 165
    return-void

    .line 166
    :pswitch_0
    iget-object v0, v4, Loe1;->V:Ljava/lang/Object;

    .line 167
    .line 168
    check-cast v0, Lio/flutter/plugin/editing/b;

    .line 169
    .line 170
    iget-object v2, v0, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 171
    .line 172
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 173
    .line 174
    if-lt v3, v5, :cond_b

    .line 175
    .line 176
    iget-object v3, v0, Lio/flutter/plugin/editing/b;->c:Landroid/view/autofill/AutofillManager;

    .line 177
    .line 178
    if-eqz v3, :cond_b

    .line 179
    .line 180
    iget-object v3, v0, Lio/flutter/plugin/editing/b;->g:Landroid/util/SparseArray;

    .line 181
    .line 182
    if-eqz v3, :cond_b

    .line 183
    .line 184
    iget-object v3, v0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 185
    .line 186
    iget-object v3, v3, Lwf1;->j:Lx0;

    .line 187
    .line 188
    iget-object v3, v3, Lx0;->W:Ljava/lang/Object;

    .line 189
    .line 190
    check-cast v3, Ljava/lang/String;

    .line 191
    .line 192
    new-array v4, v8, [I

    .line 193
    .line 194
    invoke-virtual {v2, v4}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 195
    .line 196
    .line 197
    new-instance v5, Landroid/graphics/Rect;

    .line 198
    .line 199
    iget-object v6, v0, Lio/flutter/plugin/editing/b;->m:Landroid/graphics/Rect;

    .line 200
    .line 201
    invoke-direct {v5, v6}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 202
    .line 203
    .line 204
    aget v6, v4, v10

    .line 205
    .line 206
    aget v4, v4, v9

    .line 207
    .line 208
    invoke-virtual {v5, v6, v4}, Landroid/graphics/Rect;->offset(II)V

    .line 209
    .line 210
    .line 211
    iget-object v0, v0, Lio/flutter/plugin/editing/b;->c:Landroid/view/autofill/AutofillManager;

    .line 212
    .line 213
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    .line 214
    .line 215
    .line 216
    move-result v3

    .line 217
    invoke-static {v0, v2, v3, v5}, Lbg1;->j(Landroid/view/autofill/AutofillManager;Landroid/view/View;ILandroid/graphics/Rect;)V

    .line 218
    .line 219
    .line 220
    :cond_b
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V

    .line 221
    .line 222
    .line 223
    return-void

    .line 224
    :pswitch_1
    iget-object v0, v4, Loe1;->V:Ljava/lang/Object;

    .line 225
    .line 226
    check-cast v0, Lio/flutter/plugin/editing/b;

    .line 227
    .line 228
    iget-object v2, v0, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 229
    .line 230
    iget-object v3, v0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 231
    .line 232
    iget-object v3, v3, Lff;->W:Ljava/lang/Object;

    .line 233
    .line 234
    check-cast v3, Lcg1;

    .line 235
    .line 236
    sget-object v4, Lcg1;->VIRTUAL_DISPLAY_PLATFORM_VIEW:Lcg1;

    .line 237
    .line 238
    if-ne v3, v4, :cond_c

    .line 239
    .line 240
    goto :goto_1

    .line 241
    :cond_c
    iget-object v3, v0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 242
    .line 243
    invoke-virtual {v3, v0}, Ljn0;->e(Lin0;)V

    .line 244
    .line 245
    .line 246
    invoke-virtual {v0}, Lio/flutter/plugin/editing/b;->c()V

    .line 247
    .line 248
    .line 249
    iput-object v12, v0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 250
    .line 251
    invoke-virtual {v0, v12}, Lio/flutter/plugin/editing/b;->d(Lwf1;)V

    .line 252
    .line 253
    .line 254
    new-instance v3, Lff;

    .line 255
    .line 256
    sget-object v5, Lcg1;->NO_TARGET:Lcg1;

    .line 257
    .line 258
    invoke-direct {v3, v10, v5}, Lff;-><init>(ILjava/lang/Object;)V

    .line 259
    .line 260
    .line 261
    iput-object v3, v0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 262
    .line 263
    if-ne v5, v4, :cond_d

    .line 264
    .line 265
    iput-boolean v10, v0, Lio/flutter/plugin/editing/b;->p:Z

    .line 266
    .line 267
    :cond_d
    iput-object v12, v0, Lio/flutter/plugin/editing/b;->m:Landroid/graphics/Rect;

    .line 268
    .line 269
    sget v3, Lul1;->a:I

    .line 270
    .line 271
    invoke-static {v2}, Lql1;->a(Landroid/view/View;)Lon1;

    .line 272
    .line 273
    .line 274
    move-result-object v3

    .line 275
    if-eqz v3, :cond_e

    .line 276
    .line 277
    iget-object v3, v3, Lon1;->a:Lln1;

    .line 278
    .line 279
    invoke-virtual {v3, v7}, Lln1;->q(I)Z

    .line 280
    .line 281
    .line 282
    move-result v3

    .line 283
    if-nez v3, :cond_e

    .line 284
    .line 285
    iget-object v0, v0, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 286
    .line 287
    invoke-virtual {v0, v2}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 288
    .line 289
    .line 290
    :cond_e
    :goto_1
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V

    .line 291
    .line 292
    .line 293
    return-void

    .line 294
    :pswitch_2
    check-cast v0, Ljava/lang/Boolean;

    .line 295
    .line 296
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 297
    .line 298
    .line 299
    move-result v0

    .line 300
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 301
    .line 302
    if-lt v2, v5, :cond_11

    .line 303
    .line 304
    iget-object v2, v4, Loe1;->V:Ljava/lang/Object;

    .line 305
    .line 306
    check-cast v2, Lio/flutter/plugin/editing/b;

    .line 307
    .line 308
    iget-object v2, v2, Lio/flutter/plugin/editing/b;->c:Landroid/view/autofill/AutofillManager;

    .line 309
    .line 310
    if-nez v2, :cond_f

    .line 311
    .line 312
    goto :goto_2

    .line 313
    :cond_f
    if-eqz v0, :cond_10

    .line 314
    .line 315
    invoke-static {v2}, Lbg1;->h(Landroid/view/autofill/AutofillManager;)V

    .line 316
    .line 317
    .line 318
    goto :goto_2

    .line 319
    :cond_10
    invoke-static {v2}, Lbg1;->l(Landroid/view/autofill/AutofillManager;)V

    .line 320
    .line 321
    .line 322
    goto :goto_2

    .line 323
    :cond_11
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 324
    .line 325
    .line 326
    :goto_2
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V

    .line 327
    .line 328
    .line 329
    return-void

    .line 330
    :pswitch_3
    :try_start_0
    check-cast v0, Lorg/json/JSONObject;

    .line 331
    .line 332
    const-string v2, "width"

    .line 333
    .line 334
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    .line 335
    .line 336
    .line 337
    move-result-wide v14

    .line 338
    const-string v2, "height"

    .line 339
    .line 340
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    .line 341
    .line 342
    .line 343
    move-result-wide v16

    .line 344
    const-string v2, "transform"

    .line 345
    .line 346
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 347
    .line 348
    .line 349
    move-result-object v0

    .line 350
    const/16 v2, 0x10

    .line 351
    .line 352
    new-array v4, v2, [D

    .line 353
    .line 354
    :goto_3
    if-ge v10, v2, :cond_12

    .line 355
    .line 356
    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getDouble(I)D

    .line 357
    .line 358
    .line 359
    move-result-wide v7

    .line 360
    aput-wide v7, v4, v10

    .line 361
    .line 362
    add-int/lit8 v10, v10, 0x1

    .line 363
    .line 364
    goto :goto_3

    .line 365
    :catch_0
    move-exception v0

    .line 366
    goto :goto_4

    .line 367
    :cond_12
    iget-object v0, v3, Ldk0;->X:Ljava/lang/Object;

    .line 368
    .line 369
    move-object v13, v0

    .line 370
    check-cast v13, Loe1;

    .line 371
    .line 372
    move-object/from16 v18, v4

    .line 373
    .line 374
    invoke-virtual/range {v13 .. v18}, Loe1;->b(DD[D)V

    .line 375
    .line 376
    .line 377
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    .line 378
    .line 379
    .line 380
    return-void

    .line 381
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 382
    .line 383
    .line 384
    move-result-object v0

    .line 385
    invoke-virtual {v1, v6, v0, v12}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 386
    .line 387
    .line 388
    goto/16 :goto_b

    .line 389
    .line 390
    :pswitch_4
    :try_start_1
    check-cast v0, Lorg/json/JSONObject;

    .line 391
    .line 392
    const-string v4, "action"

    .line 393
    .line 394
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 395
    .line 396
    .line 397
    move-result-object v4

    .line 398
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 399
    .line 400
    .line 401
    move-result-object v0

    .line 402
    if-eqz v0, :cond_13

    .line 403
    .line 404
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 405
    .line 406
    .line 407
    move-result v5

    .line 408
    if-nez v5, :cond_13

    .line 409
    .line 410
    new-instance v5, Landroid/os/Bundle;

    .line 411
    .line 412
    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 413
    .line 414
    .line 415
    invoke-virtual {v5, v2, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    .line 417
    .line 418
    goto :goto_5

    .line 419
    :catch_1
    move-exception v0

    .line 420
    goto :goto_6

    .line 421
    :cond_13
    move-object v5, v12

    .line 422
    :goto_5
    iget-object v0, v3, Ldk0;->X:Ljava/lang/Object;

    .line 423
    .line 424
    check-cast v0, Loe1;

    .line 425
    .line 426
    iget-object v0, v0, Loe1;->V:Ljava/lang/Object;

    .line 427
    .line 428
    check-cast v0, Lio/flutter/plugin/editing/b;

    .line 429
    .line 430
    iget-object v2, v0, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 431
    .line 432
    iget-object v0, v0, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 433
    .line 434
    invoke-virtual {v2, v0, v4, v5}, Landroid/view/inputmethod/InputMethodManager;->sendAppPrivateCommand(Landroid/view/View;Ljava/lang/String;Landroid/os/Bundle;)V

    .line 435
    .line 436
    .line 437
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    .line 438
    .line 439
    .line 440
    return-void

    .line 441
    :goto_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 442
    .line 443
    .line 444
    move-result-object v0

    .line 445
    invoke-virtual {v1, v6, v0, v12}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 446
    .line 447
    .line 448
    goto/16 :goto_b

    .line 449
    .line 450
    :pswitch_5
    iget-object v0, v4, Loe1;->V:Ljava/lang/Object;

    .line 451
    .line 452
    check-cast v0, Lio/flutter/plugin/editing/b;

    .line 453
    .line 454
    iget-object v2, v0, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 455
    .line 456
    iget-object v3, v0, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 457
    .line 458
    iget-object v4, v0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 459
    .line 460
    if-eqz v4, :cond_15

    .line 461
    .line 462
    iget-object v4, v4, Lwf1;->g:Lxf1;

    .line 463
    .line 464
    iget-object v4, v4, Lxf1;->a:Lag1;

    .line 465
    .line 466
    sget-object v5, Lag1;->NONE:Lag1;

    .line 467
    .line 468
    if-eq v4, v5, :cond_14

    .line 469
    .line 470
    goto :goto_7

    .line 471
    :cond_14
    invoke-virtual {v0}, Lio/flutter/plugin/editing/b;->c()V

    .line 472
    .line 473
    .line 474
    invoke-virtual {v3}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    .line 475
    .line 476
    .line 477
    move-result-object v0

    .line 478
    invoke-virtual {v2, v0, v10}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 479
    .line 480
    .line 481
    goto :goto_8

    .line 482
    :cond_15
    :goto_7
    invoke-virtual {v3}, Landroid/view/View;->requestFocus()Z

    .line 483
    .line 484
    .line 485
    invoke-virtual {v2, v3, v10}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 486
    .line 487
    .line 488
    :goto_8
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V

    .line 489
    .line 490
    .line 491
    return-void

    .line 492
    :pswitch_6
    iget-object v0, v4, Loe1;->V:Ljava/lang/Object;

    .line 493
    .line 494
    check-cast v0, Lio/flutter/plugin/editing/b;

    .line 495
    .line 496
    iget-object v2, v0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 497
    .line 498
    iget-object v2, v2, Lff;->W:Ljava/lang/Object;

    .line 499
    .line 500
    check-cast v2, Lcg1;

    .line 501
    .line 502
    sget-object v3, Lcg1;->PHYSICAL_DISPLAY_PLATFORM_VIEW:Lcg1;

    .line 503
    .line 504
    if-ne v2, v3, :cond_16

    .line 505
    .line 506
    invoke-virtual {v0}, Lio/flutter/plugin/editing/b;->c()V

    .line 507
    .line 508
    .line 509
    goto :goto_9

    .line 510
    :cond_16
    iget-object v2, v0, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 511
    .line 512
    invoke-virtual {v0}, Lio/flutter/plugin/editing/b;->c()V

    .line 513
    .line 514
    .line 515
    iget-object v0, v0, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 516
    .line 517
    invoke-virtual {v2}, Landroid/view/View;->getApplicationWindowToken()Landroid/os/IBinder;

    .line 518
    .line 519
    .line 520
    move-result-object v2

    .line 521
    invoke-virtual {v0, v2, v10}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 522
    .line 523
    .line 524
    :goto_9
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V

    .line 525
    .line 526
    .line 527
    return-void

    .line 528
    :pswitch_7
    :try_start_2
    check-cast v0, Lorg/json/JSONArray;

    .line 529
    .line 530
    invoke-virtual {v0, v10}, Lorg/json/JSONArray;->getInt(I)I

    .line 531
    .line 532
    .line 533
    move-result v2

    .line 534
    invoke-virtual {v0, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 535
    .line 536
    .line 537
    move-result-object v0

    .line 538
    iget-object v3, v3, Ldk0;->X:Ljava/lang/Object;

    .line 539
    .line 540
    check-cast v3, Loe1;

    .line 541
    .line 542
    invoke-static {v0}, Lwf1;->a(Lorg/json/JSONObject;)Lwf1;

    .line 543
    .line 544
    .line 545
    move-result-object v0

    .line 546
    invoke-virtual {v3, v2, v0}, Loe1;->a(ILwf1;)V

    .line 547
    .line 548
    .line 549
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_2

    .line 550
    .line 551
    .line 552
    return-void

    .line 553
    :catch_2
    move-exception v0

    .line 554
    goto :goto_a

    .line 555
    :catch_3
    move-exception v0

    .line 556
    :goto_a
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 557
    .line 558
    .line 559
    move-result-object v0

    .line 560
    invoke-virtual {v1, v6, v0, v12}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 561
    .line 562
    .line 563
    goto :goto_b

    .line 564
    :pswitch_8
    :try_start_3
    check-cast v0, Lorg/json/JSONObject;

    .line 565
    .line 566
    invoke-static {v0}, Lzf1;->a(Lorg/json/JSONObject;)Lzf1;

    .line 567
    .line 568
    .line 569
    move-result-object v0

    .line 570
    invoke-virtual {v4, v0}, Loe1;->e(Lzf1;)V

    .line 571
    .line 572
    .line 573
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_4

    .line 574
    .line 575
    .line 576
    return-void

    .line 577
    :catch_4
    move-exception v0

    .line 578
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 579
    .line 580
    .line 581
    move-result-object v0

    .line 582
    invoke-virtual {v1, v6, v0, v12}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 583
    .line 584
    .line 585
    goto :goto_b

    .line 586
    :pswitch_9
    :try_start_4
    check-cast v0, Lorg/json/JSONObject;

    .line 587
    .line 588
    const-string v2, "platformViewId"

    .line 589
    .line 590
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 591
    .line 592
    .line 593
    move-result v2

    .line 594
    const-string v4, "usesVirtualDisplay"

    .line 595
    .line 596
    invoke-virtual {v0, v4, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 597
    .line 598
    .line 599
    move-result v0

    .line 600
    iget-object v3, v3, Ldk0;->X:Ljava/lang/Object;

    .line 601
    .line 602
    check-cast v3, Loe1;

    .line 603
    .line 604
    invoke-virtual {v3, v2, v0}, Loe1;->g(IZ)V

    .line 605
    .line 606
    .line 607
    invoke-virtual {v1, v12}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_5

    .line 608
    .line 609
    .line 610
    return-void

    .line 611
    :catch_5
    move-exception v0

    .line 612
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 613
    .line 614
    .line 615
    move-result-object v0

    .line 616
    invoke-virtual {v1, v6, v0, v12}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 617
    .line 618
    .line 619
    :goto_b
    return-void

    .line 620
    nop

    .line 621
    :sswitch_data_0
    .sparse-switch
        -0x6a0a6d0c -> :sswitch_9
        -0x3c861a16 -> :sswitch_8
        -0x23d2364 -> :sswitch_7
        0x101f2613 -> :sswitch_6
        0x102423ce -> :sswitch_5
        0x26b1e570 -> :sswitch_4
        0x47cf0f0b -> :sswitch_3
        0x66f8a3d9 -> :sswitch_2
        0x71834287 -> :sswitch_1
        0x7df775f0 -> :sswitch_0
    .end sparse-switch

    .line 622
    .line 623
    .line 624
    .line 625
    .line 626
    .line 627
    .line 628
    .line 629
    .line 630
    .line 631
    .line 632
    .line 633
    .line 634
    .line 635
    .line 636
    .line 637
    .line 638
    .line 639
    .line 640
    .line 641
    .line 642
    .line 643
    .line 644
    .line 645
    .line 646
    .line 647
    .line 648
    .line 649
    .line 650
    .line 651
    .line 652
    .line 653
    .line 654
    .line 655
    .line 656
    .line 657
    .line 658
    .line 659
    .line 660
    .line 661
    .line 662
    .line 663
    :pswitch_data_0
    .packed-switch 0x0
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
