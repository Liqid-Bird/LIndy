.class public final Lat/noah/mindy_glass/LindyTeacherWidget;
.super Ldm0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:Ljava/lang/String;

.field public final f:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ldm0;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "lindy_w_teacher"

    .line 5
    .line 6
    iput-object v0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->b:Ljava/lang/String;

    .line 7
    .line 8
    const/16 v0, 0x96

    .line 9
    .line 10
    iput v0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->c:I

    .line 11
    .line 12
    iput v0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->d:I

    .line 13
    .line 14
    const-string v0, "tab:profile"

    .line 15
    .line 16
    iput-object v0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->e:Ljava/lang/String;

    .line 17
    .line 18
    const/16 v0, 0x2a

    .line 19
    .line 20
    iput v0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->f:I

    .line 21
    .line 22
    return-void
.end method


# virtual methods
.method public final b(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;I)V
    .locals 16

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    const-string v3, "fav"

    .line 8
    .line 9
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    const/4 v5, 0x0

    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    move-result-object v6

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    const/4 v6, 0x0

    .line 22
    :goto_0
    if-nez v6, :cond_1

    .line 23
    .line 24
    const-string v2, "\u00d6ffne dein Profil, dann wird die Statistik berechnet"

    .line 25
    .line 26
    invoke-static {v0, v1, v2}, Ldm0;->h(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1
    invoke-static {v2}, Lhf2;->a(Lorg/json/JSONObject;)I

    .line 31
    .line 32
    .line 33
    move-result v7

    .line 34
    const-string v8, "favTotal"

    .line 35
    .line 36
    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    const-string v8, "c"

    .line 41
    .line 42
    invoke-virtual {v6, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 43
    .line 44
    .line 45
    move-result v9

    .line 46
    const-string v10, "tk"

    .line 47
    .line 48
    invoke-static {v0, v10}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    move-result v10

    .line 52
    const-string v11, "k"

    .line 53
    .line 54
    invoke-virtual {v6, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v12

    .line 58
    invoke-virtual {v1, v10, v12}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 59
    .line 60
    .line 61
    const-string v10, "n"

    .line 62
    .line 63
    const-string v12, ""

    .line 64
    .line 65
    invoke-virtual {v6, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v6

    .line 69
    const-string v10, "tn"

    .line 70
    .line 71
    invoke-static {v0, v10}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    move-result v13

    .line 75
    invoke-virtual {v1, v13, v6}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 76
    .line 77
    .line 78
    invoke-static {v0, v10}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 79
    .line 80
    .line 81
    move-result v10

    .line 82
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 86
    .line 87
    .line 88
    move-result v6

    .line 89
    const/16 v13, 0x8

    .line 90
    .line 91
    if-nez v6, :cond_2

    .line 92
    .line 93
    move v6, v13

    .line 94
    goto :goto_1

    .line 95
    :cond_2
    move v6, v5

    .line 96
    :goto_1
    invoke-virtual {v1, v10, v6}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 97
    .line 98
    .line 99
    const-string v6, " \u00b7 "

    .line 100
    .line 101
    if-lez v2, :cond_3

    .line 102
    .line 103
    int-to-float v10, v9

    .line 104
    const/high16 v12, 0x42c80000    # 100.0f

    .line 105
    .line 106
    mul-float/2addr v10, v12

    .line 107
    int-to-float v2, v2

    .line 108
    div-float/2addr v10, v2

    .line 109
    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    .line 110
    .line 111
    .line 112
    move-result v2

    .line 113
    const-string v10, " %"

    .line 114
    .line 115
    invoke-static {v6, v10, v2}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 116
    .line 117
    .line 118
    move-result-object v12

    .line 119
    :cond_3
    const-string v2, "tc"

    .line 120
    .line 121
    invoke-static {v0, v2}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 122
    .line 123
    .line 124
    move-result v10

    .line 125
    new-instance v14, Ljava/lang/StringBuilder;

    .line 126
    .line 127
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 128
    .line 129
    .line 130
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    const-string v9, " Std."

    .line 134
    .line 135
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v12

    .line 145
    invoke-virtual {v1, v10, v12}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 146
    .line 147
    .line 148
    const-string v10, "tcb"

    .line 149
    .line 150
    invoke-static {v0, v10}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 151
    .line 152
    .line 153
    move-result v10

    .line 154
    const-string v12, "setColorFilter"

    .line 155
    .line 156
    invoke-virtual {v1, v10, v12, v7}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 157
    .line 158
    .line 159
    invoke-static {v0, v2}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 160
    .line 161
    .line 162
    move-result v2

    .line 163
    invoke-static {v7}, Lhf2;->c(I)I

    .line 164
    .line 165
    .line 166
    move-result v7

    .line 167
    invoke-virtual {v1, v2, v7}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 168
    .line 169
    .line 170
    const/4 v2, 0x1

    .line 171
    :goto_2
    const/4 v7, 0x3

    .line 172
    if-ge v2, v7, :cond_7

    .line 173
    .line 174
    add-int/lit8 v7, v2, 0x1

    .line 175
    .line 176
    new-instance v10, Ljava/lang/StringBuilder;

    .line 177
    .line 178
    const-string v12, "t"

    .line 179
    .line 180
    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 181
    .line 182
    .line 183
    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 184
    .line 185
    .line 186
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 187
    .line 188
    .line 189
    move-result-object v10

    .line 190
    invoke-static {v0, v10}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 191
    .line 192
    .line 193
    move-result v10

    .line 194
    if-eqz v3, :cond_4

    .line 195
    .line 196
    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 197
    .line 198
    .line 199
    move-result-object v2

    .line 200
    goto :goto_3

    .line 201
    :cond_4
    const/4 v2, 0x0

    .line 202
    :goto_3
    if-eqz v2, :cond_5

    .line 203
    .line 204
    const/16 v12, 0xa5

    .line 205
    .line 206
    move/from16 v14, p4

    .line 207
    .line 208
    if-lt v14, v12, :cond_6

    .line 209
    .line 210
    invoke-virtual {v1, v10, v5}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 211
    .line 212
    .line 213
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v12

    .line 217
    invoke-virtual {v2, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 218
    .line 219
    .line 220
    move-result v2

    .line 221
    new-instance v15, Ljava/lang/StringBuilder;

    .line 222
    .line 223
    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 224
    .line 225
    .line 226
    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 227
    .line 228
    .line 229
    const-string v4, ".  "

    .line 230
    .line 231
    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 232
    .line 233
    .line 234
    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    .line 236
    .line 237
    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 238
    .line 239
    .line 240
    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 241
    .line 242
    .line 243
    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 244
    .line 245
    .line 246
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 247
    .line 248
    .line 249
    move-result-object v2

    .line 250
    invoke-virtual {v1, v10, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 251
    .line 252
    .line 253
    goto :goto_4

    .line 254
    :cond_5
    move/from16 v14, p4

    .line 255
    .line 256
    :cond_6
    invoke-virtual {v1, v10, v13}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 257
    .line 258
    .line 259
    :goto_4
    move v2, v7

    .line 260
    goto :goto_2

    .line 261
    :cond_7
    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->e:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->d:I

    .line 2
    .line 3
    return p0
.end method

.method public final e()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->c:I

    .line 2
    .line 3
    return p0
.end method

.method public final f()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->b:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final g()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyTeacherWidget;->f:I

    .line 2
    .line 3
    return p0
.end method
