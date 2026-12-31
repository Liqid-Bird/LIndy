.class public final Lnj1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic Z:I

.field public a0:I

.field public final synthetic b0:Ltj1;

.field public final synthetic c0:Ljava/lang/Object;

.field public final synthetic d0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ltj1;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V
    .locals 0

    .line 1
    iput p5, p0, Lnj1;->Z:I

    .line 2
    .line 3
    iput-object p1, p0, Lnj1;->b0:Ltj1;

    .line 4
    .line 5
    iput-object p2, p0, Lnj1;->c0:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lnj1;->d0:Ljava/lang/Object;

    .line 8
    .line 9
    const/4 p1, 0x1

    .line 10
    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lnj1;->Z:I

    .line 2
    .line 3
    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0, p1}, Lnj1;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Lnj1;

    .line 13
    .line 14
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Lnj1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    return-object p0

    .line 21
    :pswitch_0
    invoke-virtual {p0, p1}, Lnj1;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    check-cast p0, Lnj1;

    .line 26
    .line 27
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 28
    .line 29
    invoke-virtual {p0, p1}, Lnj1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    return-object p0

    .line 34
    nop

    .line 35
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 10

    .line 1
    iget v0, p0, Lnj1;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lnj1;->d0:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lnj1;->c0:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    new-instance v3, Lnj1;

    .line 11
    .line 12
    move-object v5, v2

    .line 13
    check-cast v5, Lzc;

    .line 14
    .line 15
    move-object v6, v1

    .line 16
    check-cast v6, Ljava/util/Map;

    .line 17
    .line 18
    const/4 v8, 0x1

    .line 19
    iget-object v4, p0, Lnj1;->b0:Ltj1;

    .line 20
    .line 21
    move-object v7, p1

    .line 22
    invoke-direct/range {v3 .. v8}, Lnj1;-><init>(Ltj1;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 23
    .line 24
    .line 25
    return-object v3

    .line 26
    :pswitch_0
    move-object v7, p1

    .line 27
    new-instance v4, Lnj1;

    .line 28
    .line 29
    move-object v6, v2

    .line 30
    check-cast v6, Ljj1;

    .line 31
    .line 32
    check-cast v1, Ljava/util/List;

    .line 33
    .line 34
    const/4 v9, 0x0

    .line 35
    iget-object v5, p0, Lnj1;->b0:Ltj1;

    .line 36
    .line 37
    move-object v8, v7

    .line 38
    move-object v7, v1

    .line 39
    invoke-direct/range {v4 .. v9}, Lnj1;-><init>(Ltj1;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 40
    .line 41
    .line 42
    return-object v4

    .line 43
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    .line 1
    iget v0, p0, Lnj1;->Z:I

    .line 2
    .line 3
    iget-object v1, p0, Lnj1;->d0:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lnj1;->c0:Ljava/lang/Object;

    .line 6
    .line 7
    const-string v3, "call to \'resume\' before \'invoke\' with coroutine"

    .line 8
    .line 9
    const/4 v4, 0x1

    .line 10
    const-string v5, "CXCP"

    .line 11
    .line 12
    iget-object v6, p0, Lnj1;->b0:Ltj1;

    .line 13
    .line 14
    const/4 v7, 0x0

    .line 15
    packed-switch v0, :pswitch_data_0

    .line 16
    .line 17
    .line 18
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iget v8, p0, Lnj1;->a0:I

    .line 23
    .line 24
    if-eqz v8, :cond_1

    .line 25
    .line 26
    if-ne v8, v4, :cond_0

    .line 27
    .line 28
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :cond_0
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    move-object p1, v7

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    invoke-static {v5}, Lnf2;->e(Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    if-eqz p1, :cond_2

    .line 45
    .line 46
    const-string p1, "UseCaseCameraRequestControlImpl#updateCamera2ConfigAsync"

    .line 47
    .line 48
    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    :cond_2
    iget-object p1, v6, Ltj1;->k:Ljava/util/LinkedHashMap;

    .line 52
    .line 53
    sget-object v3, Ljj1;->CAMERA2_CAMERA_CONTROL:Ljj1;

    .line 54
    .line 55
    new-instance v5, Lmj1;

    .line 56
    .line 57
    sget-object v8, Ltj1;->l:Lzm;

    .line 58
    .line 59
    check-cast v2, Lzc;

    .line 60
    .line 61
    new-instance v8, Lv21;

    .line 62
    .line 63
    invoke-direct {v8}, Lv21;-><init>()V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v8, v2}, Lv21;->z(Lio;)V

    .line 67
    .line 68
    .line 69
    check-cast v1, Ljava/util/Map;

    .line 70
    .line 71
    new-instance v2, Ljava/util/LinkedHashMap;

    .line 72
    .line 73
    invoke-direct {v2, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 74
    .line 75
    .line 76
    const/16 v1, 0xc

    .line 77
    .line 78
    invoke-direct {v5, v8, v2, v7, v1}, Lmj1;-><init>(Lv21;Ljava/util/LinkedHashMap;Ln11;I)V

    .line 79
    .line 80
    .line 81
    invoke-interface {p1, v3, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    iget-object p1, v6, Ltj1;->k:Ljava/util/LinkedHashMap;

    .line 85
    .line 86
    invoke-static {p1}, Ltj1;->m(Ljava/util/LinkedHashMap;)Lmj1;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    iput v4, p0, Lnj1;->a0:I

    .line 91
    .line 92
    invoke-virtual {v6, p1, v7, p0}, Ltj1;->p(Lmj1;Ljava/util/LinkedHashSet;Lap;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    if-ne p1, v0, :cond_3

    .line 97
    .line 98
    move-object p1, v0

    .line 99
    :cond_3
    :goto_0
    return-object p1

    .line 100
    :pswitch_0
    iget-object v0, v6, Ltj1;->k:Ljava/util/LinkedHashMap;

    .line 101
    .line 102
    check-cast v1, Ljava/util/List;

    .line 103
    .line 104
    check-cast v2, Ljj1;

    .line 105
    .line 106
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v8

    .line 110
    iget v9, p0, Lnj1;->a0:I

    .line 111
    .line 112
    if-eqz v9, :cond_5

    .line 113
    .line 114
    if-ne v9, v4, :cond_4

    .line 115
    .line 116
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    goto/16 :goto_2

    .line 120
    .line 121
    :cond_4
    invoke-static {v3}, Lb5;->g(Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    move-object p1, v7

    .line 125
    goto/16 :goto_2

    .line 126
    .line 127
    :cond_5
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 128
    .line 129
    .line 130
    invoke-static {v5}, Lnf2;->e(Ljava/lang/String;)Z

    .line 131
    .line 132
    .line 133
    move-result p1

    .line 134
    if-eqz p1, :cond_6

    .line 135
    .line 136
    new-instance p1, Ljava/lang/StringBuilder;

    .line 137
    .line 138
    const-string v3, "UseCaseCameraRequestControlImpl#removeParametersAsync: ["

    .line 139
    .line 140
    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 144
    .line 145
    .line 146
    const-string v3, "] keys = "

    .line 147
    .line 148
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 149
    .line 150
    .line 151
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 155
    .line 156
    .line 157
    move-result-object p1

    .line 158
    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 159
    .line 160
    .line 161
    :cond_6
    invoke-virtual {v0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    if-nez p1, :cond_7

    .line 166
    .line 167
    new-instance p1, Lmj1;

    .line 168
    .line 169
    const/16 v3, 0xf

    .line 170
    .line 171
    invoke-direct {p1, v7, v7, v7, v3}, Lmj1;-><init>(Lv21;Ljava/util/LinkedHashMap;Ln11;I)V

    .line 172
    .line 173
    .line 174
    invoke-interface {v0, v2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    .line 176
    .line 177
    :cond_7
    check-cast p1, Lmj1;

    .line 178
    .line 179
    new-instance v3, Lv21;

    .line 180
    .line 181
    invoke-direct {v3}, Lv21;-><init>()V

    .line 182
    .line 183
    .line 184
    iget-object v5, p1, Lmj1;->a:Lv21;

    .line 185
    .line 186
    iget-object v5, v5, Lv21;->W:Ljava/lang/Object;

    .line 187
    .line 188
    check-cast v5, Lzr0;

    .line 189
    .line 190
    invoke-virtual {v3, v5}, Lv21;->z(Lio;)V

    .line 191
    .line 192
    .line 193
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 194
    .line 195
    .line 196
    move-result-object v1

    .line 197
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 198
    .line 199
    .line 200
    move-result v5

    .line 201
    if-eqz v5, :cond_8

    .line 202
    .line 203
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 204
    .line 205
    .line 206
    move-result-object v5

    .line 207
    check-cast v5, Landroid/hardware/camera2/CaptureRequest$Key;

    .line 208
    .line 209
    invoke-static {v5}, Lvw1;->a(Landroid/hardware/camera2/CaptureRequest$Key;)Lf7;

    .line 210
    .line 211
    .line 212
    move-result-object v5

    .line 213
    iget-object v9, v3, Lv21;->W:Ljava/lang/Object;

    .line 214
    .line 215
    check-cast v9, Lzr0;

    .line 216
    .line 217
    invoke-virtual {v9, v5}, Lzr0;->v(Lf7;)V

    .line 218
    .line 219
    .line 220
    goto :goto_1

    .line 221
    :cond_8
    iget-object v1, p1, Lmj1;->b:Ljava/util/Map;

    .line 222
    .line 223
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 224
    .line 225
    .line 226
    new-instance v5, Ljava/util/LinkedHashMap;

    .line 227
    .line 228
    invoke-direct {v5, v1}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 229
    .line 230
    .line 231
    iget-object v1, p1, Lmj1;->c:Ljava/util/Set;

    .line 232
    .line 233
    invoke-static {v1}, Lfm;->D(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 234
    .line 235
    .line 236
    move-result-object v1

    .line 237
    iget-object p1, p1, Lmj1;->d:Ln11;

    .line 238
    .line 239
    new-instance v9, Lmj1;

    .line 240
    .line 241
    invoke-direct {v9, v3, v5, v1, p1}, Lmj1;-><init>(Lv21;Ljava/util/Map;Ljava/util/Set;Ln11;)V

    .line 242
    .line 243
    .line 244
    invoke-interface {v0, v2, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 245
    .line 246
    .line 247
    iget-object p1, v6, Ltj1;->k:Ljava/util/LinkedHashMap;

    .line 248
    .line 249
    invoke-static {p1}, Ltj1;->m(Ljava/util/LinkedHashMap;)Lmj1;

    .line 250
    .line 251
    .line 252
    move-result-object p1

    .line 253
    iput v4, p0, Lnj1;->a0:I

    .line 254
    .line 255
    invoke-virtual {v6, p1, v7, p0}, Ltj1;->p(Lmj1;Ljava/util/LinkedHashSet;Lap;)Ljava/lang/Object;

    .line 256
    .line 257
    .line 258
    move-result-object p1

    .line 259
    if-ne p1, v8, :cond_9

    .line 260
    .line 261
    move-object p1, v8

    .line 262
    :cond_9
    :goto_2
    return-object p1

    .line 263
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
