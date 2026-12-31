.class public Lhg0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ls50;
.implements Lh1;
.implements Lwf0;


# instance fields
.field public V:Lr50;

.field public W:Ldh1;


# virtual methods
.method public final a()Lva;
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v0, v0, Lhg0;->W:Ldh1;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_1

    .line 7
    .line 8
    iget-object v2, v0, Ldh1;->c:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast v2, Lm40;

    .line 11
    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    iget-object v0, v0, Ldh1;->d:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v0, Leg0;

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_1
    :goto_0
    move-object v0, v1

    .line 21
    :goto_1
    if-eqz v0, :cond_e

    .line 22
    .line 23
    iget-object v2, v0, Leg0;->Y:Lyc0;

    .line 24
    .line 25
    new-instance v3, Ljava/util/HashMap;

    .line 26
    .line 27
    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 28
    .line 29
    .line 30
    iget-object v4, v2, Lyc0;->W:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v4, Lm40;

    .line 33
    .line 34
    const-string v5, "flutter_image_picker_shared_preference"

    .line 35
    .line 36
    const/4 v6, 0x0

    .line 37
    invoke-virtual {v4, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 38
    .line 39
    .line 40
    move-result-object v4

    .line 41
    const-string v5, "flutter_image_picker_image_path"

    .line 42
    .line 43
    invoke-interface {v4, v5}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 44
    .line 45
    .line 46
    move-result v7

    .line 47
    const-string v8, "pathList"

    .line 48
    .line 49
    const/4 v9, 0x1

    .line 50
    if-eqz v7, :cond_2

    .line 51
    .line 52
    invoke-interface {v4, v5, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    .line 53
    .line 54
    .line 55
    move-result-object v5

    .line 56
    if-eqz v5, :cond_2

    .line 57
    .line 58
    new-instance v7, Ljava/util/ArrayList;

    .line 59
    .line 60
    invoke-direct {v7, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v3, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move v5, v9

    .line 67
    goto :goto_2

    .line 68
    :cond_2
    move v5, v6

    .line 69
    :goto_2
    const-string v7, "flutter_image_picker_error_code"

    .line 70
    .line 71
    invoke-interface {v4, v7}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 72
    .line 73
    .line 74
    move-result v10

    .line 75
    const-string v11, "error"

    .line 76
    .line 77
    const-string v12, ""

    .line 78
    .line 79
    if-eqz v10, :cond_3

    .line 80
    .line 81
    new-instance v5, Lua;

    .line 82
    .line 83
    invoke-interface {v4, v7, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v7

    .line 87
    const-string v10, "flutter_image_picker_error_message"

    .line 88
    .line 89
    invoke-interface {v4, v10, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v10

    .line 93
    invoke-direct {v5, v7, v10}, Lua;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    invoke-virtual {v3, v11, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    goto :goto_3

    .line 100
    :cond_3
    move v9, v5

    .line 101
    :goto_3
    const-string v5, "imageQuality"

    .line 102
    .line 103
    const/16 v7, 0x64

    .line 104
    .line 105
    const-string v10, "maxHeight"

    .line 106
    .line 107
    const-string v13, "maxWidth"

    .line 108
    .line 109
    const-string v14, "type"

    .line 110
    .line 111
    if-eqz v9, :cond_8

    .line 112
    .line 113
    const-string v9, "flutter_image_picker_type"

    .line 114
    .line 115
    invoke-interface {v4, v9}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 116
    .line 117
    .line 118
    move-result v15

    .line 119
    if-eqz v15, :cond_5

    .line 120
    .line 121
    invoke-interface {v4, v9, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v9

    .line 125
    const-string v12, "video"

    .line 126
    .line 127
    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    move-result v9

    .line 131
    if-eqz v9, :cond_4

    .line 132
    .line 133
    sget-object v9, Lxa;->VIDEO:Lxa;

    .line 134
    .line 135
    goto :goto_4

    .line 136
    :cond_4
    sget-object v9, Lxa;->IMAGE:Lxa;

    .line 137
    .line 138
    :goto_4
    invoke-virtual {v3, v14, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    .line 140
    .line 141
    :cond_5
    const-string v9, "flutter_image_picker_max_width"

    .line 142
    .line 143
    invoke-interface {v4, v9}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 144
    .line 145
    .line 146
    move-result v12

    .line 147
    move-object/from16 p0, v1

    .line 148
    .line 149
    move-object v15, v2

    .line 150
    const-wide/16 v1, 0x0

    .line 151
    .line 152
    if-eqz v12, :cond_6

    .line 153
    .line 154
    invoke-interface {v4, v9, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 155
    .line 156
    .line 157
    move-result-wide v16

    .line 158
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->longBitsToDouble(J)D

    .line 159
    .line 160
    .line 161
    move-result-wide v16

    .line 162
    invoke-static/range {v16 .. v17}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 163
    .line 164
    .line 165
    move-result-object v9

    .line 166
    invoke-virtual {v3, v13, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    :cond_6
    const-string v9, "flutter_image_picker_max_height"

    .line 170
    .line 171
    invoke-interface {v4, v9}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    .line 172
    .line 173
    .line 174
    move-result v12

    .line 175
    if-eqz v12, :cond_7

    .line 176
    .line 177
    invoke-interface {v4, v9, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    .line 178
    .line 179
    .line 180
    move-result-wide v1

    .line 181
    invoke-static {v1, v2}, Ljava/lang/Double;->longBitsToDouble(J)D

    .line 182
    .line 183
    .line 184
    move-result-wide v1

    .line 185
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 186
    .line 187
    .line 188
    move-result-object v1

    .line 189
    invoke-virtual {v3, v10, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    :cond_7
    const-string v1, "flutter_image_picker_image_quality"

    .line 193
    .line 194
    invoke-interface {v4, v1, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    .line 195
    .line 196
    .line 197
    move-result v1

    .line 198
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 199
    .line 200
    .line 201
    move-result-object v1

    .line 202
    invoke-virtual {v3, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    goto :goto_5

    .line 206
    :cond_8
    move-object/from16 p0, v1

    .line 207
    .line 208
    move-object v15, v2

    .line 209
    :goto_5
    invoke-virtual {v3}, Ljava/util/HashMap;->isEmpty()Z

    .line 210
    .line 211
    .line 212
    move-result v1

    .line 213
    if-eqz v1, :cond_9

    .line 214
    .line 215
    return-object p0

    .line 216
    :cond_9
    invoke-virtual {v3, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v1

    .line 220
    check-cast v1, Lxa;

    .line 221
    .line 222
    invoke-virtual {v3, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    .line 224
    .line 225
    move-result-object v2

    .line 226
    check-cast v2, Ljava/util/ArrayList;

    .line 227
    .line 228
    if-eqz v1, :cond_d

    .line 229
    .line 230
    if-nez v2, :cond_a

    .line 231
    .line 232
    goto :goto_9

    .line 233
    :cond_a
    new-instance v4, Ljava/util/ArrayList;

    .line 234
    .line 235
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 236
    .line 237
    .line 238
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 239
    .line 240
    .line 241
    move-result v8

    .line 242
    :goto_6
    if-ge v6, v8, :cond_c

    .line 243
    .line 244
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 245
    .line 246
    .line 247
    move-result-object v9

    .line 248
    add-int/lit8 v6, v6, 0x1

    .line 249
    .line 250
    check-cast v9, Ljava/lang/String;

    .line 251
    .line 252
    invoke-virtual {v3, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    move-result-object v12

    .line 256
    check-cast v12, Ljava/lang/Double;

    .line 257
    .line 258
    invoke-virtual {v3, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 259
    .line 260
    .line 261
    move-result-object v14

    .line 262
    check-cast v14, Ljava/lang/Double;

    .line 263
    .line 264
    invoke-virtual {v3, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 265
    .line 266
    .line 267
    move-result-object v16

    .line 268
    check-cast v16, Ljava/lang/Integer;

    .line 269
    .line 270
    if-nez v16, :cond_b

    .line 271
    .line 272
    :goto_7
    move-object/from16 v16, v2

    .line 273
    .line 274
    goto :goto_8

    .line 275
    :cond_b
    invoke-virtual/range {v16 .. v16}, Ljava/lang/Integer;->intValue()I

    .line 276
    .line 277
    .line 278
    move-result v16

    .line 279
    move/from16 v7, v16

    .line 280
    .line 281
    goto :goto_7

    .line 282
    :goto_8
    iget-object v2, v0, Leg0;->X:Ld50;

    .line 283
    .line 284
    invoke-virtual {v2, v9, v12, v14, v7}, Ld50;->s(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/String;

    .line 285
    .line 286
    .line 287
    move-result-object v2

    .line 288
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 289
    .line 290
    .line 291
    move-object/from16 v2, v16

    .line 292
    .line 293
    const/16 v7, 0x64

    .line 294
    .line 295
    goto :goto_6

    .line 296
    :cond_c
    invoke-virtual {v15}, Lyc0;->r()V

    .line 297
    .line 298
    .line 299
    new-instance v0, Lva;

    .line 300
    .line 301
    invoke-virtual {v3, v11}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    .line 303
    .line 304
    move-result-object v2

    .line 305
    check-cast v2, Lua;

    .line 306
    .line 307
    invoke-direct {v0, v1, v2, v4}, Lva;-><init>(Lxa;Lua;Ljava/util/List;)V

    .line 308
    .line 309
    .line 310
    return-object v0

    .line 311
    :cond_d
    :goto_9
    invoke-virtual {v15}, Lyc0;->r()V

    .line 312
    .line 313
    .line 314
    return-object p0

    .line 315
    :cond_e
    new-instance v0, Le50;

    .line 316
    .line 317
    const-string v1, "no_activity"

    .line 318
    .line 319
    const-string v2, "image_picker plugin requires a foreground activity."

    .line 320
    .line 321
    invoke-direct {v0, v1, v2}, Le50;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    .line 323
    .line 324
    throw v0
.end method

.method public final onAttachedToActivity(Li1;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lhg0;->V:Lr50;

    .line 2
    .line 3
    iget-object v1, v0, Lr50;->c:Lu9;

    .line 4
    .line 5
    iget-object v0, v0, Lr50;->a:Landroid/content/Context;

    .line 6
    .line 7
    check-cast v0, Landroid/app/Application;

    .line 8
    .line 9
    move-object v2, p1

    .line 10
    check-cast v2, Lx40;

    .line 11
    .line 12
    iget-object v2, v2, Lx40;->a:Lm40;

    .line 13
    .line 14
    new-instance v3, Ldh1;

    .line 15
    .line 16
    const/4 v4, 0x3

    .line 17
    invoke-direct {v3, v4}, Ldh1;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iput-object v0, v3, Ldh1;->b:Ljava/lang/Object;

    .line 21
    .line 22
    iput-object v2, v3, Ldh1;->c:Ljava/lang/Object;

    .line 23
    .line 24
    iput-object p1, v3, Ldh1;->f:Ljava/lang/Object;

    .line 25
    .line 26
    iput-object v1, v3, Ldh1;->g:Ljava/lang/Object;

    .line 27
    .line 28
    new-instance v0, Lyc0;

    .line 29
    .line 30
    const/16 v4, 0x10

    .line 31
    .line 32
    invoke-direct {v0, v4, v2}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    new-instance v4, Ls00;

    .line 36
    .line 37
    const/4 v5, 0x0

    .line 38
    invoke-direct {v4, v5}, Ls00;-><init>(I)V

    .line 39
    .line 40
    .line 41
    new-instance v5, Ld50;

    .line 42
    .line 43
    invoke-direct {v5, v2, v4}, Ld50;-><init>(Lm40;Ls00;)V

    .line 44
    .line 45
    .line 46
    new-instance v4, Leg0;

    .line 47
    .line 48
    invoke-direct {v4, v2, v5, v0}, Leg0;-><init>(Lm40;Ld50;Lyc0;)V

    .line 49
    .line 50
    .line 51
    iput-object v4, v3, Ldh1;->d:Ljava/lang/Object;

    .line 52
    .line 53
    sget-object v0, Lwf0;->y:Lvf0;

    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    invoke-static {v1, p0}, Lvf0;->a(Lu9;Lhg0;)V

    .line 59
    .line 60
    .line 61
    new-instance v0, Lgg0;

    .line 62
    .line 63
    invoke-direct {v0, p0, v2}, Lgg0;-><init>(Lhg0;Lm40;)V

    .line 64
    .line 65
    .line 66
    iput-object v0, v3, Ldh1;->e:Ljava/lang/Object;

    .line 67
    .line 68
    iget-object v0, v3, Ldh1;->d:Ljava/lang/Object;

    .line 69
    .line 70
    check-cast v0, Leg0;

    .line 71
    .line 72
    check-cast p1, Lx40;

    .line 73
    .line 74
    invoke-virtual {p1, v0}, Lx40;->a(Low0;)V

    .line 75
    .line 76
    .line 77
    iget-object v0, v3, Ldh1;->d:Ljava/lang/Object;

    .line 78
    .line 79
    check-cast v0, Leg0;

    .line 80
    .line 81
    iget-object v1, p1, Lx40;->c:Ljava/util/HashSet;

    .line 82
    .line 83
    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    iget-object p1, p1, Lx40;->b:Lio/flutter/embedding/engine/plugins/lifecycle/HiddenLifecycleReference;

    .line 87
    .line 88
    invoke-virtual {p1}, Lio/flutter/embedding/engine/plugins/lifecycle/HiddenLifecycleReference;->getLifecycle()Lll0;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    iput-object p1, v3, Ldh1;->h:Ljava/lang/Object;

    .line 93
    .line 94
    iget-object v0, v3, Ldh1;->e:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v0, Lgg0;

    .line 97
    .line 98
    invoke-virtual {p1, v0}, Lll0;->a(Lxl0;)V

    .line 99
    .line 100
    .line 101
    iput-object v3, p0, Lhg0;->W:Ldh1;

    .line 102
    .line 103
    return-void
.end method

.method public final onAttachedToEngine(Lr50;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lhg0;->V:Lr50;

    .line 2
    .line 3
    return-void
.end method

.method public final onDetachedFromActivity()V
    .locals 4

    .line 1
    iget-object v0, p0, Lhg0;->W:Ldh1;

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    iget-object v1, v0, Ldh1;->f:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Li1;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    iget-object v3, v0, Ldh1;->d:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v3, Leg0;

    .line 15
    .line 16
    check-cast v1, Lx40;

    .line 17
    .line 18
    iget-object v1, v1, Lx40;->d:Ljava/util/HashSet;

    .line 19
    .line 20
    invoke-virtual {v1, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    iget-object v1, v0, Ldh1;->f:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v1, Li1;

    .line 26
    .line 27
    iget-object v3, v0, Ldh1;->d:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v3, Leg0;

    .line 30
    .line 31
    check-cast v1, Lx40;

    .line 32
    .line 33
    iget-object v1, v1, Lx40;->c:Ljava/util/HashSet;

    .line 34
    .line 35
    invoke-virtual {v1, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    iput-object v2, v0, Ldh1;->f:Ljava/lang/Object;

    .line 39
    .line 40
    :cond_0
    iget-object v1, v0, Ldh1;->h:Ljava/lang/Object;

    .line 41
    .line 42
    check-cast v1, Lll0;

    .line 43
    .line 44
    if-eqz v1, :cond_1

    .line 45
    .line 46
    iget-object v3, v0, Ldh1;->e:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v3, Lgg0;

    .line 49
    .line 50
    invoke-virtual {v1, v3}, Lll0;->b(Lxl0;)V

    .line 51
    .line 52
    .line 53
    iput-object v2, v0, Ldh1;->h:Ljava/lang/Object;

    .line 54
    .line 55
    :cond_1
    iget-object v1, v0, Ldh1;->g:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v1, Lu9;

    .line 58
    .line 59
    sget-object v3, Lwf0;->y:Lvf0;

    .line 60
    .line 61
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 62
    .line 63
    .line 64
    invoke-static {v1, v2}, Lvf0;->a(Lu9;Lhg0;)V

    .line 65
    .line 66
    .line 67
    iget-object v1, v0, Ldh1;->b:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast v1, Landroid/app/Application;

    .line 70
    .line 71
    if-eqz v1, :cond_2

    .line 72
    .line 73
    iget-object v3, v0, Ldh1;->e:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast v3, Lgg0;

    .line 76
    .line 77
    invoke-virtual {v1, v3}, Landroid/app/Application;->unregisterActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    .line 78
    .line 79
    .line 80
    iput-object v2, v0, Ldh1;->b:Ljava/lang/Object;

    .line 81
    .line 82
    :cond_2
    iput-object v2, v0, Ldh1;->c:Ljava/lang/Object;

    .line 83
    .line 84
    iput-object v2, v0, Ldh1;->e:Ljava/lang/Object;

    .line 85
    .line 86
    iput-object v2, v0, Ldh1;->d:Ljava/lang/Object;

    .line 87
    .line 88
    iput-object v2, p0, Lhg0;->W:Ldh1;

    .line 89
    .line 90
    :cond_3
    return-void
.end method

.method public final onDetachedFromActivityForConfigChanges()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lhg0;->onDetachedFromActivity()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public final onDetachedFromEngine(Lr50;)V
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    iput-object p1, p0, Lhg0;->V:Lr50;

    .line 3
    .line 4
    return-void
.end method

.method public final onReattachedToActivityForConfigChanges(Li1;)V
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Lhg0;->onAttachedToActivity(Li1;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
