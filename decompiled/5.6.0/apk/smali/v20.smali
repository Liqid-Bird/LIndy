.class public final synthetic Lv20;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Li9;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ly20;


# direct methods
.method public synthetic constructor <init>(Ly20;I)V
    .locals 0

    .line 1
    iput p2, p0, Lv20;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lv20;->W:Ly20;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;Lao;)V
    .locals 6

    .line 1
    iget v0, p0, Lv20;->V:I

    .line 2
    .line 3
    const-string v1, "android.intent.category.OPENABLE"

    .line 4
    .line 5
    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    .line 6
    .line 7
    const/4 v3, 0x2

    .line 8
    const/4 v4, 0x1

    .line 9
    iget-object p0, p0, Lv20;->W:Ly20;

    .line 10
    .line 11
    const/4 v5, 0x0

    .line 12
    packed-switch v0, :pswitch_data_0

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    check-cast p1, Ljava/util/List;

    .line 19
    .line 20
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    check-cast p1, Ljava/lang/String;

    .line 25
    .line 26
    new-instance v0, Lw20;

    .line 27
    .line 28
    invoke-direct {v0, v5, p2}, Lw20;-><init>(ILao;)V

    .line 29
    .line 30
    .line 31
    check-cast p0, Lyc0;

    .line 32
    .line 33
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    new-instance p2, Landroid/content/Intent;

    .line 37
    .line 38
    const-string v1, "android.intent.action.OPEN_DOCUMENT_TREE"

    .line 39
    .line 40
    invoke-direct {p2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-static {p2, p1}, Lyc0;->K(Landroid/content/Intent;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    :try_start_0
    new-instance p1, Lz20;

    .line 47
    .line 48
    invoke-direct {p1, p0, v0, v3}, Lz20;-><init>(Lyc0;Ll90;I)V

    .line 49
    .line 50
    .line 51
    const/16 v1, 0xdf

    .line 52
    .line 53
    invoke-virtual {p0, p2, v1, p1}, Lyc0;->I(Landroid/content/Intent;ILz90;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :catch_0
    move-exception p0

    .line 58
    new-instance p1, Lkotlin/Result$Failure;

    .line 59
    .line 60
    invoke-direct {p1, p0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 61
    .line 62
    .line 63
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    invoke-virtual {v0, p0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    :goto_0
    return-void

    .line 75
    :pswitch_0
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    .line 77
    .line 78
    check-cast p1, Ljava/util/List;

    .line 79
    .line 80
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    check-cast v0, Ljava/lang/String;

    .line 85
    .line 86
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 91
    .line 92
    .line 93
    check-cast p1, Lj30;

    .line 94
    .line 95
    new-instance v5, Lw20;

    .line 96
    .line 97
    invoke-direct {v5, v3, p2}, Lw20;-><init>(ILao;)V

    .line 98
    .line 99
    .line 100
    check-cast p0, Lyc0;

    .line 101
    .line 102
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 103
    .line 104
    .line 105
    new-instance p2, Landroid/content/Intent;

    .line 106
    .line 107
    invoke-direct {p2, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p2, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 111
    .line 112
    .line 113
    const-string v1, "android.intent.extra.ALLOW_MULTIPLE"

    .line 114
    .line 115
    invoke-virtual {p2, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 116
    .line 117
    .line 118
    invoke-static {p2, p1}, Lyc0;->F(Landroid/content/Intent;Lj30;)V

    .line 119
    .line 120
    .line 121
    invoke-static {p2, v0}, Lyc0;->K(Landroid/content/Intent;Ljava/lang/String;)V

    .line 122
    .line 123
    .line 124
    :try_start_1
    new-instance p1, Lz20;

    .line 125
    .line 126
    invoke-direct {p1, v5, p0}, Lz20;-><init>(Lw20;Lyc0;)V

    .line 127
    .line 128
    .line 129
    const/16 v0, 0xde

    .line 130
    .line 131
    invoke-virtual {p0, p2, v0, p1}, Lyc0;->I(Landroid/content/Intent;ILz90;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 132
    .line 133
    .line 134
    goto :goto_1

    .line 135
    :catch_1
    move-exception p0

    .line 136
    new-instance p1, Lkotlin/Result$Failure;

    .line 137
    .line 138
    invoke-direct {p1, p0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 139
    .line 140
    .line 141
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 146
    .line 147
    .line 148
    move-result-object p0

    .line 149
    invoke-virtual {v5, p0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 150
    .line 151
    .line 152
    :goto_1
    return-void

    .line 153
    :pswitch_1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 154
    .line 155
    .line 156
    check-cast p1, Ljava/util/List;

    .line 157
    .line 158
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 159
    .line 160
    .line 161
    move-result-object v0

    .line 162
    check-cast v0, Ljava/lang/String;

    .line 163
    .line 164
    invoke-interface {p1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 165
    .line 166
    .line 167
    move-result-object p1

    .line 168
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 169
    .line 170
    .line 171
    check-cast p1, Lj30;

    .line 172
    .line 173
    new-instance v3, Lw20;

    .line 174
    .line 175
    invoke-direct {v3, v4, p2}, Lw20;-><init>(ILao;)V

    .line 176
    .line 177
    .line 178
    check-cast p0, Lyc0;

    .line 179
    .line 180
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 181
    .line 182
    .line 183
    new-instance p2, Landroid/content/Intent;

    .line 184
    .line 185
    invoke-direct {p2, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    invoke-virtual {p2, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 189
    .line 190
    .line 191
    invoke-static {p2, p1}, Lyc0;->F(Landroid/content/Intent;Lj30;)V

    .line 192
    .line 193
    .line 194
    invoke-static {p2, v0}, Lyc0;->K(Landroid/content/Intent;Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    :try_start_2
    new-instance p1, Lz20;

    .line 198
    .line 199
    invoke-direct {p1, p0, v3, v5}, Lz20;-><init>(Lyc0;Ll90;I)V

    .line 200
    .line 201
    .line 202
    const/16 v0, 0xdd

    .line 203
    .line 204
    invoke-virtual {p0, p2, v0, p1}, Lyc0;->I(Landroid/content/Intent;ILz90;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    .line 205
    .line 206
    .line 207
    goto :goto_2

    .line 208
    :catch_2
    move-exception p0

    .line 209
    new-instance p1, Lkotlin/Result$Failure;

    .line 210
    .line 211
    invoke-direct {p1, p0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 212
    .line 213
    .line 214
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object p0

    .line 218
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 219
    .line 220
    .line 221
    move-result-object p0

    .line 222
    invoke-virtual {v3, p0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 223
    .line 224
    .line 225
    :goto_2
    return-void

    .line 226
    nop

    .line 227
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
