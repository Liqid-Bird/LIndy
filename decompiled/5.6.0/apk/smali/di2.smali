.class public abstract Ldi2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Landroid/content/Context;Lv40;)V
    .locals 7

    .line 1
    invoke-static {p0}, Ldi2;->b(Landroid/content/Context;)Landroid/app/Activity;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_b

    .line 6
    .line 7
    sget-object v1, Lwn1;->a:Lmo2;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    sget v1, Lxn1;->b:I

    .line 13
    .line 14
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 15
    .line 16
    const/16 v2, 0x1e

    .line 17
    .line 18
    const/4 v3, 0x0

    .line 19
    if-lt v1, v2, :cond_0

    .line 20
    .line 21
    const-class v4, Landroid/view/WindowManager;

    .line 22
    .line 23
    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v4

    .line 27
    check-cast v4, Landroid/view/WindowManager;

    .line 28
    .line 29
    invoke-static {v4}, Ln1;->m(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    invoke-static {v4}, Ln1;->g(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_0
    const-string v4, "window"

    .line 42
    .line 43
    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v4

    .line 47
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    check-cast v4, Landroid/view/WindowManager;

    .line 51
    .line 52
    invoke-interface {v4}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    new-instance v5, Landroid/graphics/Point;

    .line 60
    .line 61
    invoke-direct {v5}, Landroid/graphics/Point;-><init>()V

    .line 62
    .line 63
    .line 64
    invoke-virtual {v4, v5}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    .line 65
    .line 66
    .line 67
    new-instance v4, Landroid/graphics/Rect;

    .line 68
    .line 69
    iget v6, v5, Landroid/graphics/Point;->x:I

    .line 70
    .line 71
    iget v5, v5, Landroid/graphics/Point;->y:I

    .line 72
    .line 73
    invoke-direct {v4, v3, v3, v6, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 74
    .line 75
    .line 76
    :goto_0
    if-lt v1, v2, :cond_2

    .line 77
    .line 78
    if-lt v1, v2, :cond_1

    .line 79
    .line 80
    sget-object v1, Lvo;->a:Lvo;

    .line 81
    .line 82
    invoke-virtual {v1, v0}, Lvo;->a(Landroid/content/Context;)Lon1;

    .line 83
    .line 84
    .line 85
    move-result-object v0

    .line 86
    goto :goto_2

    .line 87
    :cond_1
    new-instance p0, Ljava/lang/Exception;

    .line 88
    .line 89
    const-string p1, "Incompatible SDK version"

    .line 90
    .line 91
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw p0

    .line 95
    :cond_2
    const/16 v0, 0x24

    .line 96
    .line 97
    if-lt v1, v0, :cond_3

    .line 98
    .line 99
    new-instance v0, Lbn1;

    .line 100
    .line 101
    invoke-direct {v0}, Lbn1;-><init>()V

    .line 102
    .line 103
    .line 104
    goto :goto_1

    .line 105
    :cond_3
    const/16 v0, 0x23

    .line 106
    .line 107
    if-lt v1, v0, :cond_4

    .line 108
    .line 109
    new-instance v0, Lan1;

    .line 110
    .line 111
    invoke-direct {v0}, Lan1;-><init>()V

    .line 112
    .line 113
    .line 114
    goto :goto_1

    .line 115
    :cond_4
    const/16 v0, 0x22

    .line 116
    .line 117
    if-lt v1, v0, :cond_5

    .line 118
    .line 119
    new-instance v0, Lzm1;

    .line 120
    .line 121
    invoke-direct {v0}, Lzm1;-><init>()V

    .line 122
    .line 123
    .line 124
    goto :goto_1

    .line 125
    :cond_5
    const/16 v0, 0x1f

    .line 126
    .line 127
    if-lt v1, v0, :cond_6

    .line 128
    .line 129
    new-instance v0, Lym1;

    .line 130
    .line 131
    invoke-direct {v0}, Lym1;-><init>()V

    .line 132
    .line 133
    .line 134
    goto :goto_1

    .line 135
    :cond_6
    if-lt v1, v2, :cond_7

    .line 136
    .line 137
    new-instance v0, Lxm1;

    .line 138
    .line 139
    invoke-direct {v0}, Lxm1;-><init>()V

    .line 140
    .line 141
    .line 142
    goto :goto_1

    .line 143
    :cond_7
    const/16 v0, 0x1d

    .line 144
    .line 145
    if-lt v1, v0, :cond_8

    .line 146
    .line 147
    new-instance v0, Lwm1;

    .line 148
    .line 149
    invoke-direct {v0}, Lwm1;-><init>()V

    .line 150
    .line 151
    .line 152
    goto :goto_1

    .line 153
    :cond_8
    new-instance v0, Lvm1;

    .line 154
    .line 155
    invoke-direct {v0}, Lvm1;-><init>()V

    .line 156
    .line 157
    .line 158
    :goto_1
    invoke-virtual {v0}, Lcn1;->b()Lon1;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 163
    .line 164
    .line 165
    :goto_2
    iget v1, v4, Landroid/graphics/Rect;->left:I

    .line 166
    .line 167
    iget v2, v4, Landroid/graphics/Rect;->top:I

    .line 168
    .line 169
    iget v5, v4, Landroid/graphics/Rect;->right:I

    .line 170
    .line 171
    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    .line 172
    .line 173
    if-gt v1, v5, :cond_a

    .line 174
    .line 175
    if-gt v2, v4, :cond_9

    .line 176
    .line 177
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 178
    .line 179
    .line 180
    new-instance v0, Landroid/graphics/Rect;

    .line 181
    .line 182
    invoke-direct {v0, v1, v2, v5, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 183
    .line 184
    .line 185
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    .line 186
    .line 187
    .line 188
    move-result v0

    .line 189
    int-to-float v0, v0

    .line 190
    new-instance v6, Landroid/graphics/Rect;

    .line 191
    .line 192
    invoke-direct {v6, v1, v2, v5, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 193
    .line 194
    .line 195
    invoke-virtual {v6}, Landroid/graphics/Rect;->height()I

    .line 196
    .line 197
    .line 198
    move-result v1

    .line 199
    int-to-float v1, v1

    .line 200
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 201
    .line 202
    .line 203
    move-result-object p0

    .line 204
    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 205
    .line 206
    .line 207
    move-result-object p0

    .line 208
    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    .line 209
    .line 210
    iget-object p1, p1, Lv40;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 211
    .line 212
    invoke-virtual {p1, v3, v0, v1, p0}, Lio/flutter/embedding/engine/FlutterJNI;->updateDisplayMetrics(IFFF)V

    .line 213
    .line 214
    .line 215
    return-void

    .line 216
    :cond_9
    const-string p0, "top must be less than or equal to bottom, top: "

    .line 217
    .line 218
    const-string p1, ", bottom: "

    .line 219
    .line 220
    invoke-static {p0, v2, p1, v4}, Lgp;->h(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 225
    .line 226
    .line 227
    return-void

    .line 228
    :cond_a
    const-string p0, "Left must be less than or equal to right, left: "

    .line 229
    .line 230
    const-string p1, ", right: "

    .line 231
    .line 232
    invoke-static {p0, v1, p1, v5}, Lgp;->h(Ljava/lang/String;ILjava/lang/String;I)Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object p0

    .line 236
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 237
    .line 238
    .line 239
    :cond_b
    return-void
.end method

.method public static b(Landroid/content/Context;)Landroid/app/Activity;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return-object v0

    .line 5
    :cond_0
    instance-of v1, p0, Landroid/app/Activity;

    .line 6
    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    check-cast p0, Landroid/app/Activity;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_1
    instance-of v1, p0, Landroid/content/ContextWrapper;

    .line 13
    .line 14
    if-eqz v1, :cond_2

    .line 15
    .line 16
    check-cast p0, Landroid/content/ContextWrapper;

    .line 17
    .line 18
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-static {p0}, Ldi2;->b(Landroid/content/Context;)Landroid/app/Activity;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    return-object p0

    .line 27
    :cond_2
    return-object v0
.end method
