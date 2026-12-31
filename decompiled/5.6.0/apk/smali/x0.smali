.class public final Lx0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lb51;
.implements Liw0;
.implements Lly0;


# instance fields
.field public final synthetic V:I

.field public W:Ljava/lang/Object;

.field public X:Ljava/lang/Object;

.field public Y:Ljava/lang/Object;

.field public Z:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, Lx0;->V:I

    .line 230
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 231
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 232
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 233
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lx0;->Y:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(I)V
    .locals 0

    .line 247
    iput p1, p0, Lx0;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Typeface;Lfq0;)V
    .locals 7

    .line 1
    const/16 v0, 0xb

    .line 2
    .line 3
    iput v0, p0, Lx0;->V:I

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    iput-object p1, p0, Lx0;->Z:Ljava/lang/Object;

    .line 9
    .line 10
    iput-object p2, p0, Lx0;->W:Ljava/lang/Object;

    .line 11
    .line 12
    new-instance p1, Lgq0;

    .line 13
    .line 14
    const/16 v0, 0x400

    .line 15
    .line 16
    invoke-direct {p1, v0}, Lgq0;-><init>(I)V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Lx0;->Y:Ljava/lang/Object;

    .line 20
    .line 21
    const/4 p1, 0x6

    .line 22
    invoke-virtual {p2, p1}, Lto0;->a(I)I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    const/4 v1, 0x0

    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    iget v2, p2, Lto0;->V:I

    .line 30
    .line 31
    add-int/2addr v0, v2

    .line 32
    iget-object v2, p2, Lto0;->Y:Ljava/lang/Object;

    .line 33
    .line 34
    check-cast v2, Ljava/nio/ByteBuffer;

    .line 35
    .line 36
    invoke-virtual {v2, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 37
    .line 38
    .line 39
    move-result v2

    .line 40
    add-int/2addr v2, v0

    .line 41
    iget-object v0, p2, Lto0;->Y:Ljava/lang/Object;

    .line 42
    .line 43
    check-cast v0, Ljava/nio/ByteBuffer;

    .line 44
    .line 45
    invoke-virtual {v0, v2}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 46
    .line 47
    .line 48
    move-result v0

    .line 49
    goto :goto_0

    .line 50
    :cond_0
    move v0, v1

    .line 51
    :goto_0
    mul-int/lit8 v0, v0, 0x2

    .line 52
    .line 53
    new-array v0, v0, [C

    .line 54
    .line 55
    iput-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 56
    .line 57
    invoke-virtual {p2, p1}, Lto0;->a(I)I

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_1

    .line 62
    .line 63
    iget v0, p2, Lto0;->V:I

    .line 64
    .line 65
    add-int/2addr p1, v0

    .line 66
    iget-object v0, p2, Lto0;->Y:Ljava/lang/Object;

    .line 67
    .line 68
    check-cast v0, Ljava/nio/ByteBuffer;

    .line 69
    .line 70
    invoke-virtual {v0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    add-int/2addr v0, p1

    .line 75
    iget-object p1, p2, Lto0;->Y:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast p1, Ljava/nio/ByteBuffer;

    .line 78
    .line 79
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 80
    .line 81
    .line 82
    move-result p1

    .line 83
    goto :goto_1

    .line 84
    :cond_1
    move p1, v1

    .line 85
    :goto_1
    move p2, v1

    .line 86
    :goto_2
    if-ge p2, p1, :cond_6

    .line 87
    .line 88
    new-instance v0, Lbz;

    .line 89
    .line 90
    invoke-direct {v0, p0, p2}, Lbz;-><init>(Lx0;I)V

    .line 91
    .line 92
    .line 93
    invoke-virtual {v0}, Lbz;->b()Leq0;

    .line 94
    .line 95
    .line 96
    move-result-object v2

    .line 97
    const/4 v3, 0x4

    .line 98
    invoke-virtual {v2, v3}, Lto0;->a(I)I

    .line 99
    .line 100
    .line 101
    move-result v3

    .line 102
    if-eqz v3, :cond_2

    .line 103
    .line 104
    iget-object v4, v2, Lto0;->Y:Ljava/lang/Object;

    .line 105
    .line 106
    check-cast v4, Ljava/nio/ByteBuffer;

    .line 107
    .line 108
    iget v2, v2, Lto0;->V:I

    .line 109
    .line 110
    add-int/2addr v3, v2

    .line 111
    invoke-virtual {v4, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 112
    .line 113
    .line 114
    move-result v2

    .line 115
    goto :goto_3

    .line 116
    :cond_2
    move v2, v1

    .line 117
    :goto_3
    iget-object v3, p0, Lx0;->X:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast v3, [C

    .line 120
    .line 121
    mul-int/lit8 v4, p2, 0x2

    .line 122
    .line 123
    invoke-static {v2, v3, v4}, Ljava/lang/Character;->toChars(I[CI)I

    .line 124
    .line 125
    .line 126
    invoke-virtual {v0}, Lbz;->b()Leq0;

    .line 127
    .line 128
    .line 129
    move-result-object v2

    .line 130
    const/16 v3, 0x10

    .line 131
    .line 132
    invoke-virtual {v2, v3}, Lto0;->a(I)I

    .line 133
    .line 134
    .line 135
    move-result v4

    .line 136
    if-eqz v4, :cond_3

    .line 137
    .line 138
    iget v5, v2, Lto0;->V:I

    .line 139
    .line 140
    add-int/2addr v4, v5

    .line 141
    iget-object v5, v2, Lto0;->Y:Ljava/lang/Object;

    .line 142
    .line 143
    check-cast v5, Ljava/nio/ByteBuffer;

    .line 144
    .line 145
    invoke-virtual {v5, v4}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 146
    .line 147
    .line 148
    move-result v5

    .line 149
    add-int/2addr v5, v4

    .line 150
    iget-object v2, v2, Lto0;->Y:Ljava/lang/Object;

    .line 151
    .line 152
    check-cast v2, Ljava/nio/ByteBuffer;

    .line 153
    .line 154
    invoke-virtual {v2, v5}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 155
    .line 156
    .line 157
    move-result v2

    .line 158
    goto :goto_4

    .line 159
    :cond_3
    move v2, v1

    .line 160
    :goto_4
    const/4 v4, 0x1

    .line 161
    if-lez v2, :cond_4

    .line 162
    .line 163
    move v2, v4

    .line 164
    goto :goto_5

    .line 165
    :cond_4
    move v2, v1

    .line 166
    :goto_5
    const-string v5, "invalid metadata codepoint length"

    .line 167
    .line 168
    invoke-static {v5, v2}, Lng2;->a(Ljava/lang/String;Z)V

    .line 169
    .line 170
    .line 171
    iget-object v2, p0, Lx0;->Y:Ljava/lang/Object;

    .line 172
    .line 173
    check-cast v2, Lgq0;

    .line 174
    .line 175
    invoke-virtual {v0}, Lbz;->b()Leq0;

    .line 176
    .line 177
    .line 178
    move-result-object v5

    .line 179
    invoke-virtual {v5, v3}, Lto0;->a(I)I

    .line 180
    .line 181
    .line 182
    move-result v3

    .line 183
    if-eqz v3, :cond_5

    .line 184
    .line 185
    iget v6, v5, Lto0;->V:I

    .line 186
    .line 187
    add-int/2addr v3, v6

    .line 188
    iget-object v6, v5, Lto0;->Y:Ljava/lang/Object;

    .line 189
    .line 190
    check-cast v6, Ljava/nio/ByteBuffer;

    .line 191
    .line 192
    invoke-virtual {v6, v3}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 193
    .line 194
    .line 195
    move-result v6

    .line 196
    add-int/2addr v6, v3

    .line 197
    iget-object v3, v5, Lto0;->Y:Ljava/lang/Object;

    .line 198
    .line 199
    check-cast v3, Ljava/nio/ByteBuffer;

    .line 200
    .line 201
    invoke-virtual {v3, v6}, Ljava/nio/ByteBuffer;->getInt(I)I

    .line 202
    .line 203
    .line 204
    move-result v3

    .line 205
    goto :goto_6

    .line 206
    :cond_5
    move v3, v1

    .line 207
    :goto_6
    sub-int/2addr v3, v4

    .line 208
    invoke-virtual {v2, v0, v1, v3}, Lgq0;->a(Lbz;II)V

    .line 209
    .line 210
    .line 211
    add-int/lit8 p2, p2, 0x1

    .line 212
    .line 213
    goto :goto_2

    .line 214
    :cond_6
    return-void
.end method

.method public constructor <init>(Lch;Lne;Lsi;Ldk0;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Lx0;->V:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 243
    iput-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 244
    iput-object p2, p0, Lx0;->X:Ljava/lang/Object;

    .line 245
    iput-object p3, p0, Lx0;->Y:Ljava/lang/Object;

    .line 246
    iput-object p4, p0, Lx0;->Z:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Le60;Lb51;Ldk0;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x6

    iput v0, p0, Lx0;->V:I

    .line 269
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx0;->Z:Ljava/lang/Object;

    iput-object p2, p0, Lx0;->X:Ljava/lang/Object;

    iput-object p3, p0, Lx0;->Y:Ljava/lang/Object;

    iput-object p4, p0, Lx0;->W:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 216
    iput p5, p0, Lx0;->V:I

    iput-object p1, p0, Lx0;->Z:Ljava/lang/Object;

    iput-object p2, p0, Lx0;->W:Ljava/lang/Object;

    iput-object p3, p0, Lx0;->X:Ljava/lang/Object;

    iput-object p4, p0, Lx0;->Y:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V
    .locals 0

    .line 217
    iput p5, p0, Lx0;->V:I

    iput-object p1, p0, Lx0;->W:Ljava/lang/Object;

    iput-object p2, p0, Lx0;->X:Ljava/lang/Object;

    iput-object p3, p0, Lx0;->Y:Ljava/lang/Object;

    iput-object p4, p0, Lx0;->Z:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Lzf1;)V
    .locals 1

    const/16 v0, 0x11

    iput v0, p0, Lx0;->V:I

    .line 264
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 265
    iput-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 266
    iput-object p2, p0, Lx0;->Y:Ljava/lang/Object;

    .line 267
    iput-object p3, p0, Lx0;->X:Ljava/lang/Object;

    .line 268
    iput-object p4, p0, Lx0;->Z:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Llw0;Lkw0;)V
    .locals 2

    const/16 v0, 0xe

    iput v0, p0, Lx0;->V:I

    .line 224
    iget-object v0, p1, Llw0;->p0:Lv21;

    iget-object v1, p2, Lkw0;->m0:Ld50;

    .line 225
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 226
    iput-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 227
    iput-object p2, p0, Lx0;->X:Ljava/lang/Object;

    .line 228
    iput-object v0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 229
    iput-object v1, p0, Lx0;->Z:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lly0;Log1;Lsi0;)V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, Lx0;->V:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 248
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 249
    iput-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 250
    iput-object p2, p0, Lx0;->X:Ljava/lang/Object;

    .line 251
    iput-object p3, p0, Lx0;->Y:Ljava/lang/Object;

    .line 252
    new-instance p1, Leb;

    const/4 p2, 0x0

    const/4 p3, 0x1

    invoke-direct {p1, p0, p2, p3}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 253
    new-instance p2, Lcb;

    const/4 p3, -0x2

    .line 254
    sget-object v0, Ly9;->SUSPEND:Ly9;

    .line 255
    sget-object v1, Lhz;->V:Lhz;

    invoke-direct {p2, p1, v1, p3, v0}, Lcb;-><init>(Lz90;Lkp;ILy9;)V

    .line 256
    iput-object p2, p0, Lx0;->Z:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lrt0;)V
    .locals 1

    const/16 v0, 0xd

    iput v0, p0, Lx0;->V:I

    .line 236
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 237
    iput-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 238
    new-instance p1, Lms0;

    invoke-direct {p1}, Lms0;-><init>()V

    iput-object p1, p0, Lx0;->X:Ljava/lang/Object;

    .line 239
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    .line 240
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lx0;->Y:Ljava/lang/Object;

    .line 241
    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Lx0;->Z:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lru;Ljava/util/List;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, Lx0;->V:I

    .line 257
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 258
    iput-object p1, p0, Lx0;->Y:Ljava/lang/Object;

    .line 259
    new-instance p1, Lfs0;

    invoke-direct {p1}, Lfs0;-><init>()V

    .line 260
    iput-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 261
    new-instance p1, Lzm;

    invoke-direct {p1}, Lzm;-><init>()V

    .line 262
    iput-object p1, p0, Lx0;->X:Ljava/lang/Object;

    .line 263
    invoke-static {p2}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lx0;->Z:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lu9;Ljava/lang/String;)V
    .locals 7

    const/16 v0, 0xc

    iput v0, p0, Lx0;->V:I

    .line 234
    sget-object v4, Llb1;->V:Llb1;

    const/4 v5, 0x0

    const/16 v6, 0xc

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    .line 235
    invoke-direct/range {v1 .. v6}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    return-void
.end method

.method public synthetic constructor <init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V
    .locals 0

    .line 215
    iput p5, p0, Lx0;->V:I

    iput-object p1, p0, Lx0;->X:Ljava/lang/Object;

    iput-object p2, p0, Lx0;->W:Ljava/lang/Object;

    iput-object p3, p0, Lx0;->Y:Ljava/lang/Object;

    iput-object p4, p0, Lx0;->Z:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lup;Lh;Lpm;Leb;)V
    .locals 2

    const/16 v0, 0x10

    iput v0, p0, Lx0;->V:I

    .line 218
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 219
    iput-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 220
    iput-object p4, p0, Lx0;->X:Ljava/lang/Object;

    const/4 p4, 0x0

    const/4 v0, 0x6

    const v1, 0x7fffffff

    .line 221
    invoke-static {v1, p4, p4, v0}, Lky1;->a(ILy9;Ll90;I)Lga;

    move-result-object p4

    iput-object p4, p0, Lx0;->Y:Ljava/lang/Object;

    .line 222
    new-instance p4, Ld50;

    const/4 v0, 0x2

    invoke-direct {p4, v0}, Ld50;-><init>(I)V

    iput-object p4, p0, Lx0;->Z:Ljava/lang/Object;

    .line 223
    invoke-interface {p1}, Lup;->e()Lkp;

    move-result-object p1

    sget-object p4, Lmo2;->c0:Lmo2;

    invoke-interface {p1, p4}, Lkp;->o(Ljp;)Lip;

    move-result-object p1

    check-cast p1, Lsi0;

    if-eqz p1, :cond_0

    new-instance p4, Lhp;

    invoke-direct {p4, p2, p0, p3, v0}, Lhp;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-interface {p1, p4}, Lsi0;->t(Ll90;)Ljx;

    :cond_0
    return-void
.end method


# virtual methods
.method public A(Lap;)Ljava/lang/Object;
    .locals 8

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lzm;

    .line 4
    .line 5
    instance-of v1, p1, Lb31;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    move-object v1, p1

    .line 10
    check-cast v1, Lb31;

    .line 11
    .line 12
    iget v2, v1, Lb31;->b0:I

    .line 13
    .line 14
    const/high16 v3, -0x80000000

    .line 15
    .line 16
    and-int v4, v2, v3

    .line 17
    .line 18
    if-eqz v4, :cond_0

    .line 19
    .line 20
    sub-int/2addr v2, v3

    .line 21
    iput v2, v1, Lb31;->b0:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v1, Lb31;

    .line 25
    .line 26
    invoke-direct {v1, p0, p1}, Lb31;-><init>(Lx0;Lap;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object p1, v1, Lb31;->Z:Ljava/lang/Object;

    .line 30
    .line 31
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    iget v3, v1, Lb31;->b0:I

    .line 36
    .line 37
    const/4 v4, 0x2

    .line 38
    const/4 v5, 0x1

    .line 39
    const/4 v6, 0x0

    .line 40
    if-eqz v3, :cond_3

    .line 41
    .line 42
    if-eq v3, v5, :cond_2

    .line 43
    .line 44
    if-ne v3, v4, :cond_1

    .line 45
    .line 46
    iget-object p0, v1, Lb31;->Y:Lds0;

    .line 47
    .line 48
    :try_start_0
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    .line 50
    .line 51
    goto :goto_3

    .line 52
    :catchall_0
    move-exception p1

    .line 53
    goto :goto_4

    .line 54
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 55
    .line 56
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    return-object v6

    .line 60
    :cond_2
    iget-object v3, v1, Lb31;->Y:Lds0;

    .line 61
    .line 62
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 63
    .line 64
    .line 65
    move-object p1, v3

    .line 66
    goto :goto_1

    .line 67
    :cond_3
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Lej0;->Q()Z

    .line 71
    .line 72
    .line 73
    move-result p1

    .line 74
    if-eqz p1, :cond_4

    .line 75
    .line 76
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 77
    .line 78
    return-object p0

    .line 79
    :cond_4
    iget-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 80
    .line 81
    check-cast p1, Lfs0;

    .line 82
    .line 83
    iput-object p1, v1, Lb31;->Y:Lds0;

    .line 84
    .line 85
    iput v5, v1, Lb31;->b0:I

    .line 86
    .line 87
    invoke-virtual {p1, v1}, Lfs0;->d(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object v3

    .line 91
    if-ne v3, v2, :cond_5

    .line 92
    .line 93
    goto :goto_2

    .line 94
    :cond_5
    :goto_1
    :try_start_1
    invoke-virtual {v0}, Lej0;->Q()Z

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    if-eqz v3, :cond_6

    .line 99
    .line 100
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 101
    .line 102
    check-cast p1, Lfs0;

    .line 103
    .line 104
    invoke-virtual {p1, v6}, Lfs0;->f(Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    return-object p0

    .line 108
    :catchall_1
    move-exception p0

    .line 109
    move-object v7, p1

    .line 110
    move-object p1, p0

    .line 111
    move-object p0, v7

    .line 112
    goto :goto_4

    .line 113
    :cond_6
    :try_start_2
    iput-object p1, v1, Lb31;->Y:Lds0;

    .line 114
    .line 115
    iput v4, v1, Lb31;->b0:I

    .line 116
    .line 117
    invoke-virtual {p0, v1}, Lx0;->m(Lap;)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 121
    if-ne p0, v2, :cond_7

    .line 122
    .line 123
    :goto_2
    return-object v2

    .line 124
    :cond_7
    move-object p0, p1

    .line 125
    :goto_3
    :try_start_3
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 126
    .line 127
    invoke-virtual {v0, p1}, Lej0;->S(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 128
    .line 129
    .line 130
    check-cast p0, Lfs0;

    .line 131
    .line 132
    invoke-virtual {p0, v6}, Lfs0;->f(Ljava/lang/Object;)V

    .line 133
    .line 134
    .line 135
    return-object p1

    .line 136
    :goto_4
    check-cast p0, Lfs0;

    .line 137
    .line 138
    invoke-virtual {p0, v6}, Lfs0;->f(Ljava/lang/Object;)V

    .line 139
    .line 140
    .line 141
    throw p1
.end method

.method public B(Ljava/io/Serializable;Lj9;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lu9;

    .line 4
    .line 5
    iget-object v1, p0, Lx0;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ljava/lang/String;

    .line 8
    .line 9
    iget-object v2, p0, Lx0;->Y:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Lop0;

    .line 12
    .line 13
    invoke-interface {v2, p1}, Lop0;->a(Ljava/lang/Object;)Ljava/nio/ByteBuffer;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    if-nez p2, :cond_0

    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    goto :goto_0

    .line 21
    :cond_0
    new-instance v2, Lh9;

    .line 22
    .line 23
    const/4 v3, 0x0

    .line 24
    invoke-direct {v2, v3, p0, p2}, Lh9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    move-object p0, v2

    .line 28
    :goto_0
    invoke-interface {v0, v1, p1, p0}, Lu9;->f(Ljava/lang/String;Ljava/nio/ByteBuffer;Lt9;)V

    .line 29
    .line 30
    .line 31
    return-void
.end method

.method public C(II)V
    .locals 2

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lkw0;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lkw0;->d(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lv21;

    .line 11
    .line 12
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Llw0;

    .line 15
    .line 16
    if-eqz p2, :cond_1

    .line 17
    .line 18
    const/4 v0, 0x1

    .line 19
    if-ne p2, v0, :cond_0

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 23
    .line 24
    new-instance v0, Ljava/lang/StringBuilder;

    .line 25
    .line 26
    const-string v1, "Trying to set unknown direction value: "

    .line 27
    .line 28
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const-string p2, "(view id: "

    .line 35
    .line 36
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    const-string p1, ")"

    .line 43
    .line 44
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p0

    .line 55
    :cond_1
    :goto_0
    invoke-virtual {p0, p1}, Llw0;->c(I)Z

    .line 56
    .line 57
    .line 58
    move-result p2

    .line 59
    const-string v0, "PlatformViewsController"

    .line 60
    .line 61
    if-eqz p2, :cond_2

    .line 62
    .line 63
    iget-object p0, p0, Llw0;->d0:Ljava/util/HashMap;

    .line 64
    .line 65
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    check-cast p0, Llm1;

    .line 74
    .line 75
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    .line 77
    .line 78
    new-instance p0, Ljava/lang/StringBuilder;

    .line 79
    .line 80
    const-string p2, "Setting direction to a null view with id: "

    .line 81
    .line 82
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :cond_2
    iget-object p0, p0, Llw0;->f0:Landroid/util/SparseArray;

    .line 97
    .line 98
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object p0

    .line 102
    if-nez p0, :cond_3

    .line 103
    .line 104
    new-instance p0, Ljava/lang/StringBuilder;

    .line 105
    .line 106
    const-string p2, "Setting direction to an unknown view with id: "

    .line 107
    .line 108
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 112
    .line 113
    .line 114
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 115
    .line 116
    .line 117
    move-result-object p0

    .line 118
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :cond_3
    invoke-static {}, Lox0;->a()V

    .line 123
    .line 124
    .line 125
    return-void
.end method

.method public D(Li9;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/lang/String;

    .line 4
    .line 5
    iget-object v1, p0, Lx0;->Z:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lbj2;

    .line 8
    .line 9
    iget-object v2, p0, Lx0;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Lu9;

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    const/4 v4, 0x6

    .line 15
    const/4 v5, 0x0

    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    if-nez p1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    new-instance v5, Lao;

    .line 22
    .line 23
    invoke-direct {v5, p0, p1, v4, v3}, Lao;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 24
    .line 25
    .line 26
    :goto_0
    invoke-interface {v2, v0, v5, v1}, Lu9;->h(Ljava/lang/String;Ls9;Lbj2;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1
    if-nez p1, :cond_2

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_2
    new-instance v5, Lao;

    .line 34
    .line 35
    invoke-direct {v5, p0, p1, v4, v3}, Lao;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 36
    .line 37
    .line 38
    :goto_1
    invoke-interface {v2, v0, v5}, Lu9;->c(Ljava/lang/String;Ls9;)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public E(Lnq0;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/lang/String;

    .line 4
    .line 5
    iget-object v1, p0, Lx0;->Z:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lbj2;

    .line 8
    .line 9
    iget-object v2, p0, Lx0;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Lu9;

    .line 12
    .line 13
    const/4 v3, 0x0

    .line 14
    const/4 v4, 0x7

    .line 15
    const/4 v5, 0x0

    .line 16
    if-eqz v1, :cond_1

    .line 17
    .line 18
    if-nez p1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    new-instance v5, Ldk0;

    .line 22
    .line 23
    invoke-direct {v5, p0, p1, v4, v3}, Ldk0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 24
    .line 25
    .line 26
    :goto_0
    invoke-interface {v2, v0, v5, v1}, Lu9;->h(Ljava/lang/String;Ls9;Lbj2;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    :cond_1
    if-nez p1, :cond_2

    .line 31
    .line 32
    goto :goto_1

    .line 33
    :cond_2
    new-instance v5, Ldk0;

    .line 34
    .line 35
    invoke-direct {v5, p0, p1, v4, v3}, Ldk0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 36
    .line 37
    .line 38
    :goto_1
    invoke-interface {v2, v0, v5}, Lu9;->c(Ljava/lang/String;Ls9;)V

    .line 39
    .line 40
    .line 41
    return-void
.end method

.method public F(Ljava/lang/String;Landroid/os/Bundle;)Landroid/os/Bundle;
    .locals 0

    .line 1
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/HashMap;

    .line 4
    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    check-cast p0, Landroid/os/Bundle;

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    check-cast p0, Landroid/os/Bundle;

    .line 19
    .line 20
    return-object p0
.end method

.method public a(Ljava/lang/Object;)V
    .locals 12

    .line 1
    iget v0, p0, Lx0;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "FlutterSecureStorage"

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {p1}, Lf0;->w(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    iget-object p1, p0, Lx0;->W:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p1, Lf60;

    .line 16
    .line 17
    iget-object v0, p0, Lx0;->Z:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v0, Le60;

    .line 20
    .line 21
    :try_start_0
    iget-object v4, v0, Le60;->b:Landroid/content/Context;

    .line 22
    .line 23
    iget-object v5, p0, Lx0;->X:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v5, Ljavax/crypto/Cipher;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 26
    .line 27
    :try_start_1
    invoke-virtual {p1}, Lf60;->b()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v6

    .line 31
    invoke-virtual {p1}, Lf60;->f()Z

    .line 32
    .line 33
    .line 34
    move-result v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    .line 35
    if-eqz v7, :cond_0

    .line 36
    .line 37
    :try_start_2
    invoke-virtual {p1}, Lf60;->h()Lf60;

    .line 38
    .line 39
    .line 40
    move-result-object v6
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 41
    goto :goto_0

    .line 42
    :catch_0
    move-exception v0

    .line 43
    move-object p1, v0

    .line 44
    move-object v7, p0

    .line 45
    goto :goto_2

    .line 46
    :cond_0
    :try_start_3
    invoke-virtual {p1, v6}, Lf60;->g(Ljava/lang/String;)Lf60;

    .line 47
    .line 48
    .line 49
    move-result-object v6
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    .line 50
    :goto_0
    :try_start_4
    invoke-virtual {v6}, Lf60;->c()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object v6

    .line 54
    invoke-virtual {v4, v6, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    const-string v7, "BVGhpcyBpcyB0aGUga2V5IGZvciBhIHNlY3VyZSBzdG9yYWdlIEFFUyBLZXkK"

    .line 59
    .line 60
    invoke-interface {v6, v7, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    if-eqz v3, :cond_1

    .line 65
    .line 66
    invoke-static {v3, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    invoke-virtual {v5, v1}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 71
    .line 72
    .line 73
    move-result-object v9

    .line 74
    sget-object v1, Ltj0;->AES_GCM_NoPadding:Ltj0;

    .line 75
    .line 76
    iget-object v1, v1, Ltj0;->keyCipher:Luj0;

    .line 77
    .line 78
    invoke-interface {v1, v4, p1}, Luj0;->a(Landroid/content/Context;Lf60;)Lsj0;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-interface {p1, v4}, Lsj0;->i(Landroid/content/Context;)Ljavax/crypto/Cipher;

    .line 83
    .line 84
    .line 85
    move-result-object v8

    .line 86
    new-instance v6, Lo4;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2

    .line 87
    .line 88
    const/16 v10, 0x12

    .line 89
    .line 90
    const/4 v11, 0x0

    .line 91
    move-object v7, p0

    .line 92
    :try_start_5
    invoke-direct/range {v6 .. v11}, Lo4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 93
    .line 94
    .line 95
    invoke-virtual {v0, v8, v6}, Le60;->a(Ljavax/crypto/Cipher;Lb51;)V

    .line 96
    .line 97
    .line 98
    goto :goto_4

    .line 99
    :catch_1
    move-exception v0

    .line 100
    :goto_1
    move-object p0, v0

    .line 101
    goto :goto_3

    .line 102
    :catch_2
    move-exception v0

    .line 103
    move-object v7, p0

    .line 104
    goto :goto_1

    .line 105
    :cond_1
    move-object v7, p0

    .line 106
    new-instance p0, Ljava/lang/Exception;

    .line 107
    .line 108
    const-string p1, "No biometric app key found to recover"

    .line 109
    .line 110
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    throw p0
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1

    .line 114
    :catch_3
    move-exception v0

    .line 115
    move-object v7, p0

    .line 116
    move-object p1, v0

    .line 117
    :goto_2
    move-object p0, p1

    .line 118
    :goto_3
    const-string p1, "Failed to decrypt biometric app key during relocation"

    .line 119
    .line 120
    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 121
    .line 122
    .line 123
    iget-object p1, v7, Lx0;->Y:Ljava/lang/Object;

    .line 124
    .line 125
    check-cast p1, Lo4;

    .line 126
    .line 127
    invoke-virtual {p1, p0}, Lo4;->v(Ljava/lang/Exception;)V

    .line 128
    .line 129
    .line 130
    :goto_4
    return-void

    .line 131
    :pswitch_0
    move-object v7, p0

    .line 132
    check-cast p1, Lgc1;

    .line 133
    .line 134
    iget-object p0, v7, Lx0;->X:Ljava/lang/Object;

    .line 135
    .line 136
    check-cast p0, Ljava/lang/String;

    .line 137
    .line 138
    iget-object v0, v7, Lx0;->W:Ljava/lang/Object;

    .line 139
    .line 140
    move-object v2, v0

    .line 141
    check-cast v2, Ljava/lang/String;

    .line 142
    .line 143
    iget-object v0, v7, Lx0;->Z:Ljava/lang/Object;

    .line 144
    .line 145
    move-object v4, v0

    .line 146
    check-cast v4, Le60;

    .line 147
    .line 148
    iget-object v0, v7, Lx0;->Y:Ljava/lang/Object;

    .line 149
    .line 150
    move-object v5, v0

    .line 151
    check-cast v5, Ld50;

    .line 152
    .line 153
    :try_start_6
    iget-object v0, v4, Le60;->c:Landroid/content/SharedPreferences;

    .line 154
    .line 155
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    sget-object v6, Le60;->f:Ljava/nio/charset/Charset;

    .line 160
    .line 161
    invoke-virtual {p0, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 162
    .line 163
    .line 164
    move-result-object v6

    .line 165
    invoke-virtual {p1, v6}, Lgc1;->c([B)[B

    .line 166
    .line 167
    .line 168
    move-result-object v6

    .line 169
    invoke-static {v6, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object v6

    .line 173
    invoke-interface {v0, v2, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 174
    .line 175
    .line 176
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v5, v3}, Ld50;->a(Ljava/lang/Object;)V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 180
    .line 181
    .line 182
    goto :goto_5

    .line 183
    :catch_4
    move-exception v0

    .line 184
    const-string v6, "write"

    .line 185
    .line 186
    invoke-virtual {v4, v6, v2, v0}, Le60;->j(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)Z

    .line 187
    .line 188
    .line 189
    move-result v6

    .line 190
    if-eqz v6, :cond_2

    .line 191
    .line 192
    :try_start_7
    iget-object v0, v4, Le60;->c:Landroid/content/SharedPreferences;

    .line 193
    .line 194
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    sget-object v4, Le60;->f:Ljava/nio/charset/Charset;

    .line 199
    .line 200
    invoke-virtual {p0, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 201
    .line 202
    .line 203
    move-result-object p0

    .line 204
    invoke-virtual {p1, p0}, Lgc1;->c([B)[B

    .line 205
    .line 206
    .line 207
    move-result-object p0

    .line 208
    invoke-static {p0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    .line 209
    .line 210
    .line 211
    move-result-object p0

    .line 212
    invoke-interface {v0, v2, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 213
    .line 214
    .line 215
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 216
    .line 217
    .line 218
    invoke-virtual {v5, v3}, Ld50;->a(Ljava/lang/Object;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    .line 219
    .line 220
    .line 221
    goto :goto_5

    .line 222
    :catch_5
    move-exception v0

    .line 223
    move-object p0, v0

    .line 224
    invoke-virtual {v5, p0}, Ld50;->v(Ljava/lang/Exception;)V

    .line 225
    .line 226
    .line 227
    goto :goto_5

    .line 228
    :cond_2
    invoke-virtual {v5, v0}, Ld50;->v(Ljava/lang/Exception;)V

    .line 229
    .line 230
    .line 231
    :goto_5
    return-void

    .line 232
    :pswitch_1
    move-object v7, p0

    .line 233
    invoke-static {p1}, Lf0;->w(Ljava/lang/Object;)V

    .line 234
    .line 235
    .line 236
    iget-object p0, v7, Lx0;->X:Ljava/lang/Object;

    .line 237
    .line 238
    check-cast p0, Ljava/util/HashMap;

    .line 239
    .line 240
    iget-object p1, v7, Lx0;->Z:Ljava/lang/Object;

    .line 241
    .line 242
    check-cast p1, Ld60;

    .line 243
    .line 244
    iget-object v1, p1, Ld60;->a0:Lx0;

    .line 245
    .line 246
    iget-object v4, p1, Ld60;->b0:Le60;

    .line 247
    .line 248
    const-string v5, "Migrated "

    .line 249
    .line 250
    :try_start_8
    const-string v0, "Step 4/8: Initializing current biometric cipher..."

    .line 251
    .line 252
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 253
    .line 254
    .line 255
    iget-object v0, p1, Ld60;->Z:Ldk0;

    .line 256
    .line 257
    iget-object v6, p1, Ld60;->X:Landroid/content/SharedPreferences;

    .line 258
    .line 259
    iget-object v8, v4, Le60;->b:Landroid/content/Context;

    .line 260
    .line 261
    iget-object v9, v4, Le60;->e:Lec1;

    .line 262
    .line 263
    iget-object v10, v4, Le60;->b:Landroid/content/Context;

    .line 264
    .line 265
    iget-object v11, v7, Lx0;->W:Ljava/lang/Object;

    .line 266
    .line 267
    check-cast v11, Ljavax/crypto/Cipher;

    .line 268
    .line 269
    invoke-virtual {v9, v10, v11}, Lec1;->d(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;

    .line 270
    .line 271
    .line 272
    move-result-object v9

    .line 273
    invoke-virtual {p0}, Ljava/util/HashMap;->isEmpty()Z

    .line 274
    .line 275
    .line 276
    move-result v10

    .line 277
    if-eqz v10, :cond_3

    .line 278
    .line 279
    const-string v10, "Step 5/8: No data to encrypt, skipping..."

    .line 280
    .line 281
    invoke-static {v2, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    .line 283
    .line 284
    goto :goto_6

    .line 285
    :catch_6
    move-exception v0

    .line 286
    move-object p0, v0

    .line 287
    goto :goto_8

    .line 288
    :cond_3
    const-string v10, "Step 5/8: Encrypting all data with current biometric cipher..."

    .line 289
    .line 290
    invoke-static {v2, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    .line 292
    .line 293
    invoke-static {p0, v6, v9}, Le60;->f(Ljava/util/HashMap;Landroid/content/SharedPreferences;Lgc1;)V

    .line 294
    .line 295
    .line 296
    :goto_6
    const-string v10, "Step 6/8: Deleting backup after successful re-encryption..."

    .line 297
    .line 298
    invoke-static {v2, v10}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 299
    .line 300
    .line 301
    iget-object p1, p1, Ld60;->Y:Landroid/content/SharedPreferences;

    .line 302
    .line 303
    iget-object v10, v4, Le60;->a:Lf60;

    .line 304
    .line 305
    iget-object v10, v10, Lf60;->c:Ljava/lang/String;

    .line 306
    .line 307
    invoke-static {v6, p1, v0, v10}, Lzf2;->b(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences;Ldk0;Ljava/lang/String;)V

    .line 308
    .line 309
    .line 310
    const-string p1, "Step 7/8: Updating algorithm markers to current..."

    .line 311
    .line 312
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 313
    .line 314
    .line 315
    invoke-virtual {v4, v0}, Le60;->x(Ldk0;)V

    .line 316
    .line 317
    .line 318
    const-string p1, "Step 8/8: Deleting old biometric AES key from Android KeyStore..."

    .line 319
    .line 320
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 321
    .line 322
    .line 323
    iget-object p1, v4, Le60;->e:Lec1;

    .line 324
    .line 325
    invoke-virtual {p1}, Lec1;->a()Z

    .line 326
    .line 327
    .line 328
    move-result p1

    .line 329
    if-eqz p1, :cond_4

    .line 330
    .line 331
    iget-object p1, v4, Le60;->a:Lf60;

    .line 332
    .line 333
    invoke-virtual {p1}, Lf60;->f()Z

    .line 334
    .line 335
    .line 336
    move-result p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_6

    .line 337
    if-eqz p1, :cond_4

    .line 338
    .line 339
    :try_start_9
    iget-object p1, v4, Le60;->e:Lec1;

    .line 340
    .line 341
    invoke-virtual {p1, v8}, Lec1;->e(Landroid/content/Context;)Lsj0;

    .line 342
    .line 343
    .line 344
    move-result-object p1

    .line 345
    invoke-interface {p1}, Lsj0;->q()V

    .line 346
    .line 347
    .line 348
    iget-object p1, v7, Lx0;->Y:Ljava/lang/Object;

    .line 349
    .line 350
    check-cast p1, Lgc1;

    .line 351
    .line 352
    invoke-virtual {p1, v8}, Lgc1;->b(Landroid/content/Context;)V

    .line 353
    .line 354
    .line 355
    const-string p1, "Old key deleted from KeyStore"

    .line 356
    .line 357
    invoke-static {v2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_7

    .line 358
    .line 359
    .line 360
    goto :goto_7

    .line 361
    :catch_7
    move-exception v0

    .line 362
    move-object p1, v0

    .line 363
    :try_start_a
    const-string v0, "Failed to delete old key from KeyStore (may not exist)"

    .line 364
    .line 365
    invoke-static {v2, v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 366
    .line 367
    .line 368
    :cond_4
    :goto_7
    iput-object v9, v4, Le60;->d:Lgc1;

    .line 369
    .line 370
    const-string p1, "Biometric\u2192Biometric migration WITH BACKUP completed! Data now uses new biometric cipher."

    .line 371
    .line 372
    invoke-static {v2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 373
    .line 374
    .line 375
    new-instance p1, Ljava/lang/StringBuilder;

    .line 376
    .line 377
    invoke-direct {p1, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 378
    .line 379
    .line 380
    invoke-virtual {p0}, Ljava/util/HashMap;->size()I

    .line 381
    .line 382
    .line 383
    move-result p0

    .line 384
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 385
    .line 386
    .line 387
    const-string p0, " data items with new biometric algorithm."

    .line 388
    .line 389
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 390
    .line 391
    .line 392
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 393
    .line 394
    .line 395
    move-result-object p0

    .line 396
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 397
    .line 398
    .line 399
    invoke-virtual {v1, v3}, Lx0;->a(Ljava/lang/Object;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_6

    .line 400
    .line 401
    .line 402
    goto :goto_9

    .line 403
    :goto_8
    const-string p1, "Failed to complete migration after second authentication"

    .line 404
    .line 405
    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 406
    .line 407
    .line 408
    invoke-virtual {v1, p0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 409
    .line 410
    .line 411
    :goto_9
    return-void

    .line 412
    :pswitch_2
    move-object v7, p0

    .line 413
    check-cast p1, Ljava/lang/Void;

    .line 414
    .line 415
    const-string p0, "Data migration completed successfully!"

    .line 416
    .line 417
    invoke-static {v2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 418
    .line 419
    .line 420
    iget-object p0, v7, Lx0;->X:Ljava/lang/Object;

    .line 421
    .line 422
    check-cast p0, Lb51;

    .line 423
    .line 424
    invoke-interface {p0, v3}, Lb51;->a(Ljava/lang/Object;)V

    .line 425
    .line 426
    .line 427
    return-void

    .line 428
    nop

    .line 429
    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public b(Lio/flutter/view/e;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Llw0;

    .line 4
    .line 5
    iget-object v0, v0, Llw0;->c0:Ls0;

    .line 6
    .line 7
    iput-object p1, v0, Ls0;->a:Lio/flutter/view/e;

    .line 8
    .line 9
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lkw0;

    .line 12
    .line 13
    iget-object p0, p0, Lkw0;->a0:Ls0;

    .line 14
    .line 15
    iput-object p1, p0, Ls0;->a:Lio/flutter/view/e;

    .line 16
    .line 17
    return-void
.end method

.method public c(I)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lkw0;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lkw0;->d(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lx0;->W:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Llw0;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Llw0;->c(I)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    return p0
.end method

.method public d(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lkw0;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lkw0;->d(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lx0;->W:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Llw0;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Llw0;->d(I)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public e()V
    .locals 1

    .line 1
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Llw0;

    .line 4
    .line 5
    invoke-virtual {v0}, Llw0;->e()V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lkw0;

    .line 11
    .line 12
    invoke-virtual {p0}, Lkw0;->e()V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public f(Lw70;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Ljava/util/ArrayList;

    .line 14
    .line 15
    monitor-enter v0

    .line 16
    :try_start_0
    iget-object p0, p0, Lx0;->W:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast p0, Ljava/util/ArrayList;

    .line 19
    .line 20
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    const/4 p0, 0x1

    .line 25
    iput-boolean p0, p1, Lw70;->f0:Z

    .line 26
    .line 27
    return-void

    .line 28
    :catchall_0
    move-exception p0

    .line 29
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 30
    throw p0

    .line 31
    :cond_0
    const-string p0, "Fragment already added: "

    .line 32
    .line 33
    invoke-static {p0, p1}, Lb5;->t(Ljava/lang/String;Ljava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public g(Lls0;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lx0;->Z:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/LinkedHashSet;

    .line 4
    .line 5
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Lms0;

    .line 14
    .line 15
    const/4 v1, -0x1

    .line 16
    invoke-virtual {v0, p0, p1, v1}, Lms0;->a(Lx0;Lls0;I)V

    .line 17
    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 8

    .line 1
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lly0;

    .line 4
    .line 5
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    move-object v2, v0

    .line 10
    check-cast v2, Ljava/util/concurrent/Executor;

    .line 11
    .line 12
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast v0, Lly0;

    .line 15
    .line 16
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    move-object v3, v0

    .line 21
    check-cast v3, Lh31;

    .line 22
    .line 23
    iget-object v0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v0, Le31;

    .line 26
    .line 27
    invoke-virtual {v0}, Le31;->get()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    move-object v4, v0

    .line 32
    check-cast v4, Lo4;

    .line 33
    .line 34
    iget-object p0, p0, Lx0;->Z:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p0, Lly0;

    .line 37
    .line 38
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    move-object v5, p0

    .line 43
    check-cast v5, Lh31;

    .line 44
    .line 45
    new-instance v1, Lx0;

    .line 46
    .line 47
    const/16 v6, 0x12

    .line 48
    .line 49
    const/4 v7, 0x0

    .line 50
    invoke-direct/range {v1 .. v7}, Lx0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 51
    .line 52
    .line 53
    return-object v1
.end method

.method public h(Lnt0;I)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p2, v0, :cond_1

    .line 3
    .line 4
    if-nez p2, :cond_0

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const-string p0, "Unsupported priority value: "

    .line 8
    .line 9
    invoke-static {p2, p0}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_1
    :goto_0
    iget-object v0, p0, Lx0;->Z:Ljava/lang/Object;

    .line 18
    .line 19
    check-cast v0, Ljava/util/LinkedHashSet;

    .line 20
    .line 21
    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_2

    .line 26
    .line 27
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast v0, Lms0;

    .line 30
    .line 31
    invoke-virtual {v0, p0, p1, p2}, Lms0;->a(Lx0;Lls0;I)V

    .line 32
    .line 33
    .line 34
    :cond_2
    return-void
.end method

.method public i()Landroid/text/SpannableString;
    .locals 6

    .line 1
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/lang/String;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    new-instance v0, Landroid/text/SpannableString;

    .line 10
    .line 11
    iget-object v1, p0, Lx0;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v1, Ljava/lang/String;

    .line 14
    .line 15
    invoke-direct {v0, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Lx0;->Z:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v1, Ljava/util/List;

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    if-eqz v1, :cond_3

    .line 24
    .line 25
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 26
    .line 27
    .line 28
    move-result-object v1

    .line 29
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-eqz v3, :cond_3

    .line 34
    .line 35
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    check-cast v3, Lv0;

    .line 40
    .line 41
    iget-object v4, v3, Lv0;->c:Lw0;

    .line 42
    .line 43
    invoke-virtual {v4}, Ljava/lang/Enum;->ordinal()I

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    if-eqz v4, :cond_2

    .line 48
    .line 49
    const/4 v5, 0x1

    .line 50
    if-eq v4, v5, :cond_1

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    move-object v4, v3

    .line 54
    check-cast v4, Lt0;

    .line 55
    .line 56
    iget-object v4, v4, Lt0;->d:Ljava/lang/String;

    .line 57
    .line 58
    invoke-static {v4}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    new-instance v5, Landroid/text/style/LocaleSpan;

    .line 63
    .line 64
    invoke-direct {v5, v4}, Landroid/text/style/LocaleSpan;-><init>(Ljava/util/Locale;)V

    .line 65
    .line 66
    .line 67
    iget v4, v3, Lv0;->a:I

    .line 68
    .line 69
    iget v3, v3, Lv0;->b:I

    .line 70
    .line 71
    invoke-virtual {v0, v5, v4, v3, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 72
    .line 73
    .line 74
    goto :goto_0

    .line 75
    :cond_2
    new-instance v4, Landroid/text/style/TtsSpan$Builder;

    .line 76
    .line 77
    const-string v5, "android.type.verbatim"

    .line 78
    .line 79
    invoke-direct {v4, v5}, Landroid/text/style/TtsSpan$Builder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v4}, Landroid/text/style/TtsSpan$Builder;->build()Landroid/text/style/TtsSpan;

    .line 83
    .line 84
    .line 85
    move-result-object v4

    .line 86
    iget v5, v3, Lv0;->a:I

    .line 87
    .line 88
    iget v3, v3, Lv0;->b:I

    .line 89
    .line 90
    invoke-virtual {v0, v4, v5, v3, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 91
    .line 92
    .line 93
    goto :goto_0

    .line 94
    :cond_3
    iget-object v1, p0, Lx0;->Y:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v1, Ljava/lang/String;

    .line 97
    .line 98
    if-eqz v1, :cond_4

    .line 99
    .line 100
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 101
    .line 102
    .line 103
    move-result v1

    .line 104
    if-nez v1, :cond_4

    .line 105
    .line 106
    new-instance v1, Landroid/text/style/URLSpan;

    .line 107
    .line 108
    iget-object v3, p0, Lx0;->Y:Ljava/lang/Object;

    .line 109
    .line 110
    check-cast v3, Ljava/lang/String;

    .line 111
    .line 112
    invoke-direct {v1, v3}, Landroid/text/style/URLSpan;-><init>(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    iget-object v3, p0, Lx0;->W:Ljava/lang/Object;

    .line 116
    .line 117
    check-cast v3, Ljava/lang/String;

    .line 118
    .line 119
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    .line 120
    .line 121
    .line 122
    move-result v3

    .line 123
    invoke-virtual {v0, v1, v2, v3, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 124
    .line 125
    .line 126
    :cond_4
    iget-object v1, p0, Lx0;->X:Ljava/lang/Object;

    .line 127
    .line 128
    check-cast v1, Ljava/lang/String;

    .line 129
    .line 130
    if-eqz v1, :cond_5

    .line 131
    .line 132
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 133
    .line 134
    .line 135
    move-result v1

    .line 136
    if-nez v1, :cond_5

    .line 137
    .line 138
    iget-object v1, p0, Lx0;->X:Ljava/lang/Object;

    .line 139
    .line 140
    check-cast v1, Ljava/lang/String;

    .line 141
    .line 142
    invoke-static {v1}, Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;

    .line 143
    .line 144
    .line 145
    move-result-object v1

    .line 146
    new-instance v3, Landroid/text/style/LocaleSpan;

    .line 147
    .line 148
    invoke-direct {v3, v1}, Landroid/text/style/LocaleSpan;-><init>(Ljava/util/Locale;)V

    .line 149
    .line 150
    .line 151
    iget-object p0, p0, Lx0;->W:Ljava/lang/Object;

    .line 152
    .line 153
    check-cast p0, Ljava/lang/String;

    .line 154
    .line 155
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 156
    .line 157
    .line 158
    move-result p0

    .line 159
    invoke-virtual {v0, v3, v2, p0, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 160
    .line 161
    .line 162
    :cond_5
    return-object v0
.end method

.method public j(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lkw0;

    .line 4
    .line 5
    invoke-virtual {v0, p1}, Lkw0;->d(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lv21;

    .line 11
    .line 12
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Llw0;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Llw0;->c(I)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    const-string v1, "PlatformViewsController"

    .line 21
    .line 22
    if-eqz v0, :cond_0

    .line 23
    .line 24
    iget-object p0, p0, Llw0;->d0:Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    check-cast p0, Llm1;

    .line 35
    .line 36
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 37
    .line 38
    .line 39
    new-instance p0, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    const-string v0, "Clearing focus on a null view with id: "

    .line 42
    .line 43
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_0
    iget-object p0, p0, Llw0;->f0:Landroid/util/SparseArray;

    .line 58
    .line 59
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    if-nez p0, :cond_1

    .line 64
    .line 65
    new-instance p0, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    const-string v0, "Clearing focus on an unknown view with id: "

    .line 68
    .line 69
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_1
    invoke-static {}, Lox0;->a()V

    .line 84
    .line 85
    .line 86
    return-void
.end method

.method public k(Lfw0;)V
    .locals 1

    .line 1
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lv21;

    .line 4
    .line 5
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Llw0;

    .line 8
    .line 9
    invoke-static {p1}, Llw0;->f(Lfw0;)V

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Llw0;->Y:Lio/flutter/embedding/engine/FlutterJNI;

    .line 13
    .line 14
    invoke-virtual {v0}, Lio/flutter/embedding/engine/FlutterJNI;->IsSurfaceControlEnabled()Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    iget-object p0, p0, Llw0;->V:Lw40;

    .line 21
    .line 22
    iget-object p1, p1, Lfw0;->b:Ljava/lang/String;

    .line 23
    .line 24
    iget-object p0, p0, Lw40;->a:Ljava/util/HashMap;

    .line 25
    .line 26
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    if-nez p0, :cond_0

    .line 31
    .line 32
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 33
    .line 34
    const-string v0, "Trying to create a platform view of unregistered type: "

    .line 35
    .line 36
    invoke-static {v0, p1}, Lgp;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    throw p0

    .line 44
    :cond_0
    new-instance p0, Ljava/lang/ClassCastException;

    .line 45
    .line 46
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 47
    .line 48
    .line 49
    throw p0

    .line 50
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 51
    .line 52
    const-string p1, "Trying to create a Hybrid Composition view with HC++ enabled."

    .line 53
    .line 54
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    throw p0
.end method

.method public l(Lls0;Ljs0;)V
    .locals 2

    .line 1
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lms0;

    .line 4
    .line 5
    iget v0, p0, Lms0;->g:I

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    const/4 v0, -0x1

    .line 11
    invoke-virtual {p0, v0}, Lms0;->c(I)Lot0;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    iput-object v1, p0, Lms0;->f:Lot0;

    .line 16
    .line 17
    iput v0, p0, Lms0;->g:I

    .line 18
    .line 19
    iput-object p1, p0, Lms0;->h:Lls0;

    .line 20
    .line 21
    if-eqz p2, :cond_3

    .line 22
    .line 23
    if-eqz v1, :cond_2

    .line 24
    .line 25
    iget-object p1, v1, Lot0;->d:Lc80;

    .line 26
    .line 27
    iget-object p1, p1, Lc80;->d:Ljava/lang/Object;

    .line 28
    .line 29
    check-cast p1, Lk80;

    .line 30
    .line 31
    const/4 v0, 0x3

    .line 32
    invoke-static {v0}, Lk80;->I(I)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_1

    .line 37
    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    const-string v1, "handleOnBackStarted. PREDICTIVE_BACK = true fragment manager "

    .line 41
    .line 42
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    const-string v1, "FragmentManager"

    .line 53
    .line 54
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 55
    .line 56
    .line 57
    :cond_1
    invoke-virtual {p1}, Lk80;->w()V

    .line 58
    .line 59
    .line 60
    new-instance v0, Lj80;

    .line 61
    .line 62
    invoke-direct {v0, p1}, Lj80;-><init>(Lk80;)V

    .line 63
    .line 64
    .line 65
    const/4 v1, 0x0

    .line 66
    invoke-virtual {p1, v0, v1}, Lk80;->x(Lh80;Z)V

    .line 67
    .line 68
    .line 69
    :cond_2
    iget-object p0, p0, Lms0;->a:Ltb1;

    .line 70
    .line 71
    new-instance p1, Los0;

    .line 72
    .line 73
    invoke-direct {p1, p2}, Los0;-><init>(Ljs0;)V

    .line 74
    .line 75
    .line 76
    const/4 p2, 0x0

    .line 77
    invoke-virtual {p0, p2, p1}, Ltb1;->k(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    :cond_3
    :goto_0
    return-void
.end method

.method public m(Lap;)Ljava/lang/Object;
    .locals 7

    .line 1
    iget-object v0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lru;

    .line 4
    .line 5
    instance-of v1, p1, Lyt;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    move-object v1, p1

    .line 10
    check-cast v1, Lyt;

    .line 11
    .line 12
    iget v2, v1, Lyt;->a0:I

    .line 13
    .line 14
    const/high16 v3, -0x80000000

    .line 15
    .line 16
    and-int v4, v2, v3

    .line 17
    .line 18
    if-eqz v4, :cond_0

    .line 19
    .line 20
    sub-int/2addr v2, v3

    .line 21
    iput v2, v1, Lyt;->a0:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    new-instance v1, Lyt;

    .line 25
    .line 26
    invoke-direct {v1, p0, p1}, Lyt;-><init>(Lx0;Lap;)V

    .line 27
    .line 28
    .line 29
    :goto_0
    iget-object p1, v1, Lyt;->Y:Ljava/lang/Object;

    .line 30
    .line 31
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    iget v3, v1, Lyt;->a0:I

    .line 36
    .line 37
    const/4 v4, 0x0

    .line 38
    const/4 v5, 0x2

    .line 39
    const/4 v6, 0x1

    .line 40
    if-eqz v3, :cond_3

    .line 41
    .line 42
    if-eq v3, v6, :cond_2

    .line 43
    .line 44
    if-ne v3, v5, :cond_1

    .line 45
    .line 46
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 51
    .line 52
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    return-object v4

    .line 56
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    goto :goto_4

    .line 60
    :cond_3
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 61
    .line 62
    .line 63
    iget-object p1, p0, Lx0;->Z:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast p1, Ljava/util/List;

    .line 66
    .line 67
    if-eqz p1, :cond_6

    .line 68
    .line 69
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 70
    .line 71
    .line 72
    move-result p1

    .line 73
    if-eqz p1, :cond_4

    .line 74
    .line 75
    goto :goto_2

    .line 76
    :cond_4
    invoke-virtual {v0}, Lru;->b()Lfa1;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    new-instance v3, Lbu;

    .line 81
    .line 82
    invoke-direct {v3, v0, p0, v4}, Lbu;-><init>(Lru;Lx0;Lkotlin/coroutines/Continuation;)V

    .line 83
    .line 84
    .line 85
    iput v5, v1, Lyt;->a0:I

    .line 86
    .line 87
    invoke-virtual {p1, v3, v1}, Lfa1;->b(Ll90;Lap;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    if-ne p1, v2, :cond_5

    .line 92
    .line 93
    goto :goto_3

    .line 94
    :cond_5
    :goto_1
    check-cast p1, Lst;

    .line 95
    .line 96
    goto :goto_5

    .line 97
    :cond_6
    :goto_2
    iput v6, v1, Lyt;->a0:I

    .line 98
    .line 99
    const/4 p0, 0x0

    .line 100
    invoke-virtual {v0, p0, v1}, Lru;->g(ZLap;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    if-ne p1, v2, :cond_7

    .line 105
    .line 106
    :goto_3
    return-object v2

    .line 107
    :cond_7
    :goto_4
    check-cast p1, Lst;

    .line 108
    .line 109
    :goto_5
    iget-object p0, v0, Lru;->b0:Lmr1;

    .line 110
    .line 111
    invoke-virtual {p0, p1}, Lmr1;->G(Lqb1;)V

    .line 112
    .line 113
    .line 114
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 115
    .line 116
    return-object p0
.end method

.method public n(Ljava/lang/String;)Lw70;
    .locals 0

    .line 1
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Ls80;

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    iget-object p0, p0, Ls80;->c:Lw70;

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return-object p0
.end method

.method public o(Ljava/lang/String;)Lw70;
    .locals 2

    .line 1
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/HashMap;

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_2

    .line 18
    .line 19
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    check-cast v0, Ls80;

    .line 24
    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    iget-object v0, v0, Ls80;->c:Lw70;

    .line 28
    .line 29
    iget-object v1, v0, Lw70;->Z:Ljava/lang/String;

    .line 30
    .line 31
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    if-eqz v1, :cond_1

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_1
    iget-object v0, v0, Lw70;->p0:Lk80;

    .line 39
    .line 40
    iget-object v0, v0, Lk80;->c:Lx0;

    .line 41
    .line 42
    invoke-virtual {v0, p1}, Lx0;->o(Ljava/lang/String;)Lw70;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    :goto_0
    if-eqz v0, :cond_0

    .line 47
    .line 48
    return-object v0

    .line 49
    :cond_2
    const/4 p0, 0x0

    .line 50
    return-object p0
.end method

.method public p()Ljava/util/ArrayList;
    .locals 2

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Ls80;

    .line 29
    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    return-object v0
.end method

.method public q()Ljava/util/ArrayList;
    .locals 2

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Ljava/util/HashMap;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 19
    .line 20
    .line 21
    move-result v1

    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    check-cast v1, Ls80;

    .line 29
    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    iget-object v1, v1, Ls80;->c:Lw70;

    .line 33
    .line 34
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    const/4 v1, 0x0

    .line 39
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    return-object v0
.end method

.method public r()Ljava/util/List;
    .locals 2

    .line 1
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/ArrayList;

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    sget-object p0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    iget-object v0, p0, Lx0;->W:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Ljava/util/ArrayList;

    .line 17
    .line 18
    monitor-enter v0

    .line 19
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    .line 20
    .line 21
    iget-object p0, p0, Lx0;->W:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p0, Ljava/util/ArrayList;

    .line 24
    .line 25
    invoke-direct {v1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 26
    .line 27
    .line 28
    monitor-exit v0

    .line 29
    return-object v1

    .line 30
    :catchall_0
    move-exception p0

    .line 31
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    throw p0
.end method

.method public s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lu9;

    .line 4
    .line 5
    iget-object v1, p0, Lx0;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ljava/lang/String;

    .line 8
    .line 9
    iget-object v2, p0, Lx0;->Y:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Loq0;

    .line 12
    .line 13
    new-instance v3, Lmq0;

    .line 14
    .line 15
    invoke-direct {v3, p1, p2}, Lmq0;-><init>(Ljava/lang/String;Ljava/lang/Object;)V

    .line 16
    .line 17
    .line 18
    invoke-interface {v2, v3}, Loq0;->b(Lmq0;)Ljava/nio/ByteBuffer;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    if-nez p3, :cond_0

    .line 23
    .line 24
    const/4 p0, 0x0

    .line 25
    goto :goto_0

    .line 26
    :cond_0
    new-instance p2, Lh9;

    .line 27
    .line 28
    const/4 v2, 0x1

    .line 29
    invoke-direct {p2, v2, p0, p3}, Lh9;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    move-object p0, p2

    .line 33
    :goto_0
    invoke-interface {v0, v1, p1, p0}, Lu9;->f(Ljava/lang/String;Ljava/nio/ByteBuffer;Lt9;)V

    .line 34
    .line 35
    .line 36
    return-void
.end method

.method public t(Ls80;)V
    .locals 2

    .line 1
    iget-object v0, p1, Ls80;->c:Lw70;

    .line 2
    .line 3
    iget-object v1, v0, Lw70;->Z:Ljava/lang/String;

    .line 4
    .line 5
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-virtual {p0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    iget-object v1, v0, Lw70;->Z:Ljava/lang/String;

    .line 17
    .line 18
    invoke-virtual {p0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x2

    .line 22
    invoke-static {p0}, Lk80;->I(I)Z

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    if-eqz p0, :cond_1

    .line 27
    .line 28
    new-instance p0, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    const-string p1, "Added fragment to active set "

    .line 31
    .line 32
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    const-string p1, "FragmentManager"

    .line 43
    .line 44
    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 45
    .line 46
    .line 47
    :cond_1
    return-void
.end method

.method public u(Ls80;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/HashMap;

    .line 4
    .line 5
    iget-object v1, p1, Ls80;->c:Lw70;

    .line 6
    .line 7
    iget-boolean v2, v1, Lw70;->w0:Z

    .line 8
    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    iget-object p0, p0, Lx0;->Z:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Ln80;

    .line 14
    .line 15
    invoke-virtual {p0, v1}, Ln80;->f(Lw70;)V

    .line 16
    .line 17
    .line 18
    :cond_0
    iget-object p0, v1, Lw70;->Z:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, p0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    if-eq p0, p1, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    iget-object p0, v1, Lw70;->Z:Ljava/lang/String;

    .line 28
    .line 29
    const/4 p1, 0x0

    .line 30
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    check-cast p0, Ls80;

    .line 35
    .line 36
    if-nez p0, :cond_2

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_2
    const/4 p0, 0x2

    .line 40
    invoke-static {p0}, Lk80;->I(I)Z

    .line 41
    .line 42
    .line 43
    move-result p0

    .line 44
    if-eqz p0, :cond_3

    .line 45
    .line 46
    new-instance p0, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    const-string p1, "Removed fragment from active set "

    .line 49
    .line 50
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    const-string p1, "FragmentManager"

    .line 61
    .line 62
    invoke-static {p1, p0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 63
    .line 64
    .line 65
    :cond_3
    :goto_0
    return-void
.end method

.method public v(Ljava/lang/Exception;)V
    .locals 4

    .line 1
    iget v0, p0, Lx0;->V:I

    .line 2
    .line 3
    const-string v1, "FlutterSecureStorage"

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    const-string v0, "Authentication failed while relocating biometric app key (old location)"

    .line 9
    .line 10
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 11
    .line 12
    .line 13
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p0, Lo4;

    .line 16
    .line 17
    invoke-virtual {p0, p1}, Lo4;->v(Ljava/lang/Exception;)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :pswitch_0
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 22
    .line 23
    check-cast p0, Ld50;

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Ld50;->v(Ljava/lang/Exception;)V

    .line 26
    .line 27
    .line 28
    return-void

    .line 29
    :pswitch_1
    const-string v0, "Second biometric authentication failed for migration"

    .line 30
    .line 31
    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 32
    .line 33
    .line 34
    iget-object p0, p0, Lx0;->Z:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p0, Ld60;

    .line 37
    .line 38
    iget-object p0, p0, Ld60;->a0:Lx0;

    .line 39
    .line 40
    new-instance v0, Ljava/lang/Exception;

    .line 41
    .line 42
    const-string v1, "Migration cancelled: Second biometric authentication failed"

    .line 43
    .line 44
    invoke-direct {v0, v1, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, v0}, Lx0;->v(Ljava/lang/Exception;)V

    .line 48
    .line 49
    .line 50
    return-void

    .line 51
    :pswitch_2
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast v0, Lb51;

    .line 54
    .line 55
    new-instance v2, Ljava/lang/StringBuilder;

    .line 56
    .line 57
    const-string v3, "Data migration failed: "

    .line 58
    .line 59
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v3

    .line 66
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 67
    .line 68
    .line 69
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object v2

    .line 73
    invoke-static {v1, v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 74
    .line 75
    .line 76
    iget-object v2, p0, Lx0;->Z:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast v2, Le60;

    .line 79
    .line 80
    iget-object v3, v2, Le60;->a:Lf60;

    .line 81
    .line 82
    iget-boolean v3, v3, Lf60;->d:Z

    .line 83
    .line 84
    if-eqz v3, :cond_0

    .line 85
    .line 86
    const-string p1, "resetOnError is enabled. Deleting all data as fallback..."

    .line 87
    .line 88
    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 92
    .line 93
    check-cast p0, Ldk0;

    .line 94
    .line 95
    invoke-virtual {v2, p0, v0}, Le60;->e(Ldk0;Lb51;)V

    .line 96
    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_0
    const-string v2, "Set resetOnError=true to automatically delete data after migration failure."

    .line 100
    .line 101
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 102
    .line 103
    .line 104
    iget-object p0, p0, Lx0;->W:Ljava/lang/Object;

    .line 105
    .line 106
    check-cast p0, Ljava/lang/String;

    .line 107
    .line 108
    const-string v1, "Migration failed after algorithm change ("

    .line 109
    .line 110
    const-string v2, "). Enable resetOnError=true or call deleteAll()."

    .line 111
    .line 112
    invoke-static {v1, p0, v2}, Lgp;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    new-instance v1, Ljava/lang/Exception;

    .line 117
    .line 118
    invoke-direct {v1, p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 119
    .line 120
    .line 121
    invoke-interface {v0, v1}, Lb51;->v(Ljava/lang/Exception;)V

    .line 122
    .line 123
    .line 124
    :goto_0
    return-void

    .line 125
    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public w(IDD)V
    .locals 0

    .line 1
    iget-object p2, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p2, Lkw0;

    .line 4
    .line 5
    invoke-virtual {p2, p1}, Lkw0;->d(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lv21;

    .line 11
    .line 12
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Llw0;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Llw0;->c(I)Z

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    if-eqz p2, :cond_0

    .line 21
    .line 22
    return-void

    .line 23
    :cond_0
    iget-object p0, p0, Llw0;->i0:Landroid/util/SparseArray;

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    check-cast p0, Lhw0;

    .line 30
    .line 31
    new-instance p0, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    const-string p2, "Setting offset for unknown platform view with id: "

    .line 34
    .line 35
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    const-string p1, "PlatformViewsController"

    .line 46
    .line 47
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    return-void
.end method

.method public x(JI)V
    .locals 2

    .line 1
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lkw0;

    .line 4
    .line 5
    invoke-virtual {v0, p3}, Lkw0;->d(I)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lv21;

    .line 11
    .line 12
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Llw0;

    .line 15
    .line 16
    iget-object v0, p0, Llw0;->o0:Ldk0;

    .line 17
    .line 18
    new-instance v1, Ltr0;

    .line 19
    .line 20
    iget-object v0, v0, Ldk0;->W:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast v0, Landroid/util/LongSparseArray;

    .line 23
    .line 24
    invoke-virtual {v0, p1, p2}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    check-cast p1, Landroid/view/MotionEvent;

    .line 29
    .line 30
    if-nez p1, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDownTime()J

    .line 34
    .line 35
    .line 36
    iget-object p1, p0, Llw0;->g0:Landroid/util/SparseArray;

    .line 37
    .line 38
    invoke-virtual {p1, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-static {p1}, Lgp;->A(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    iget-object p0, p0, Llw0;->i0:Landroid/util/SparseArray;

    .line 46
    .line 47
    invoke-virtual {p0, p3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    check-cast p0, Lhw0;

    .line 52
    .line 53
    :goto_0
    return-void
.end method

.method public y(Lgw0;)V
    .locals 25

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    iget-object v2, v0, Lx0;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Lkw0;

    .line 8
    .line 9
    iget v3, v1, Lgw0;->a:I

    .line 10
    .line 11
    invoke-virtual {v2, v3}, Lkw0;->d(I)V

    .line 12
    .line 13
    .line 14
    iget-object v0, v0, Lx0;->Y:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Lv21;

    .line 17
    .line 18
    iget-object v0, v0, Lv21;->W:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v0, Llw0;

    .line 21
    .line 22
    iget-object v2, v0, Llw0;->W:Lm40;

    .line 23
    .line 24
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 33
    .line 34
    invoke-virtual {v0, v3}, Llw0;->c(I)Z

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-eqz v4, :cond_4

    .line 39
    .line 40
    iget-object v4, v0, Llw0;->d0:Ljava/util/HashMap;

    .line 41
    .line 42
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 43
    .line 44
    .line 45
    move-result-object v3

    .line 46
    invoke-virtual {v4, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    check-cast v3, Llm1;

    .line 51
    .line 52
    iget-wide v4, v1, Lgw0;->p:J

    .line 53
    .line 54
    iget v6, v1, Lgw0;->e:I

    .line 55
    .line 56
    new-instance v7, Ltr0;

    .line 57
    .line 58
    iget-object v0, v0, Llw0;->o0:Ldk0;

    .line 59
    .line 60
    iget-object v7, v0, Ldk0;->W:Ljava/lang/Object;

    .line 61
    .line 62
    check-cast v7, Landroid/util/LongSparseArray;

    .line 63
    .line 64
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v0, Ljava/util/PriorityQueue;

    .line 67
    .line 68
    :goto_0
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 69
    .line 70
    .line 71
    move-result v8

    .line 72
    if-nez v8, :cond_0

    .line 73
    .line 74
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v8

    .line 78
    check-cast v8, Ljava/lang/Long;

    .line 79
    .line 80
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 81
    .line 82
    .line 83
    move-result-wide v8

    .line 84
    cmp-long v8, v8, v4

    .line 85
    .line 86
    if-gez v8, :cond_0

    .line 87
    .line 88
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    .line 89
    .line 90
    .line 91
    move-result-object v8

    .line 92
    check-cast v8, Ljava/lang/Long;

    .line 93
    .line 94
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 95
    .line 96
    .line 97
    move-result-wide v8

    .line 98
    invoke-virtual {v7, v8, v9}, Landroid/util/LongSparseArray;->remove(J)V

    .line 99
    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_0
    invoke-virtual {v0}, Ljava/util/AbstractCollection;->isEmpty()Z

    .line 103
    .line 104
    .line 105
    move-result v8

    .line 106
    if-nez v8, :cond_1

    .line 107
    .line 108
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->peek()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v8

    .line 112
    check-cast v8, Ljava/lang/Long;

    .line 113
    .line 114
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    .line 115
    .line 116
    .line 117
    move-result-wide v8

    .line 118
    cmp-long v8, v8, v4

    .line 119
    .line 120
    if-nez v8, :cond_1

    .line 121
    .line 122
    invoke-virtual {v0}, Ljava/util/PriorityQueue;->poll()Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    :cond_1
    invoke-virtual {v7, v4, v5}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    .line 126
    .line 127
    .line 128
    move-result-object v0

    .line 129
    check-cast v0, Landroid/view/MotionEvent;

    .line 130
    .line 131
    invoke-virtual {v7, v4, v5}, Landroid/util/LongSparseArray;->remove(J)V

    .line 132
    .line 133
    .line 134
    iget-object v0, v1, Lgw0;->g:Ljava/lang/Object;

    .line 135
    .line 136
    check-cast v0, Ljava/util/List;

    .line 137
    .line 138
    new-instance v4, Ljava/util/ArrayList;

    .line 139
    .line 140
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 141
    .line 142
    .line 143
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 144
    .line 145
    .line 146
    move-result-object v0

    .line 147
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 148
    .line 149
    .line 150
    move-result v5

    .line 151
    const/4 v7, 0x1

    .line 152
    const/4 v8, 0x0

    .line 153
    if-eqz v5, :cond_2

    .line 154
    .line 155
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 156
    .line 157
    .line 158
    move-result-object v5

    .line 159
    check-cast v5, Ljava/util/List;

    .line 160
    .line 161
    new-instance v9, Landroid/view/MotionEvent$PointerCoords;

    .line 162
    .line 163
    invoke-direct {v9}, Landroid/view/MotionEvent$PointerCoords;-><init>()V

    .line 164
    .line 165
    .line 166
    invoke-interface {v5, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v8

    .line 170
    check-cast v8, Ljava/lang/Double;

    .line 171
    .line 172
    invoke-virtual {v8}, Ljava/lang/Double;->doubleValue()D

    .line 173
    .line 174
    .line 175
    move-result-wide v10

    .line 176
    double-to-float v8, v10

    .line 177
    iput v8, v9, Landroid/view/MotionEvent$PointerCoords;->orientation:F

    .line 178
    .line 179
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 180
    .line 181
    .line 182
    move-result-object v7

    .line 183
    check-cast v7, Ljava/lang/Double;

    .line 184
    .line 185
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    .line 186
    .line 187
    .line 188
    move-result-wide v7

    .line 189
    double-to-float v7, v7

    .line 190
    iput v7, v9, Landroid/view/MotionEvent$PointerCoords;->pressure:F

    .line 191
    .line 192
    const/4 v7, 0x2

    .line 193
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 194
    .line 195
    .line 196
    move-result-object v7

    .line 197
    check-cast v7, Ljava/lang/Double;

    .line 198
    .line 199
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    .line 200
    .line 201
    .line 202
    move-result-wide v7

    .line 203
    double-to-float v7, v7

    .line 204
    iput v7, v9, Landroid/view/MotionEvent$PointerCoords;->size:F

    .line 205
    .line 206
    const/4 v7, 0x3

    .line 207
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object v7

    .line 211
    check-cast v7, Ljava/lang/Double;

    .line 212
    .line 213
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    .line 214
    .line 215
    .line 216
    move-result-wide v7

    .line 217
    float-to-double v10, v2

    .line 218
    mul-double/2addr v7, v10

    .line 219
    double-to-float v7, v7

    .line 220
    iput v7, v9, Landroid/view/MotionEvent$PointerCoords;->toolMajor:F

    .line 221
    .line 222
    const/4 v7, 0x4

    .line 223
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 224
    .line 225
    .line 226
    move-result-object v7

    .line 227
    check-cast v7, Ljava/lang/Double;

    .line 228
    .line 229
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    .line 230
    .line 231
    .line 232
    move-result-wide v7

    .line 233
    mul-double/2addr v7, v10

    .line 234
    double-to-float v7, v7

    .line 235
    iput v7, v9, Landroid/view/MotionEvent$PointerCoords;->toolMinor:F

    .line 236
    .line 237
    const/4 v7, 0x5

    .line 238
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 239
    .line 240
    .line 241
    move-result-object v7

    .line 242
    check-cast v7, Ljava/lang/Double;

    .line 243
    .line 244
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    .line 245
    .line 246
    .line 247
    move-result-wide v7

    .line 248
    mul-double/2addr v7, v10

    .line 249
    double-to-float v7, v7

    .line 250
    iput v7, v9, Landroid/view/MotionEvent$PointerCoords;->touchMajor:F

    .line 251
    .line 252
    const/4 v7, 0x6

    .line 253
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 254
    .line 255
    .line 256
    move-result-object v7

    .line 257
    check-cast v7, Ljava/lang/Double;

    .line 258
    .line 259
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    .line 260
    .line 261
    .line 262
    move-result-wide v7

    .line 263
    mul-double/2addr v7, v10

    .line 264
    double-to-float v7, v7

    .line 265
    iput v7, v9, Landroid/view/MotionEvent$PointerCoords;->touchMinor:F

    .line 266
    .line 267
    const/4 v7, 0x7

    .line 268
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 269
    .line 270
    .line 271
    move-result-object v7

    .line 272
    check-cast v7, Ljava/lang/Double;

    .line 273
    .line 274
    invoke-virtual {v7}, Ljava/lang/Double;->doubleValue()D

    .line 275
    .line 276
    .line 277
    move-result-wide v7

    .line 278
    mul-double/2addr v7, v10

    .line 279
    double-to-float v7, v7

    .line 280
    iput v7, v9, Landroid/view/MotionEvent$PointerCoords;->x:F

    .line 281
    .line 282
    const/16 v7, 0x8

    .line 283
    .line 284
    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 285
    .line 286
    .line 287
    move-result-object v5

    .line 288
    check-cast v5, Ljava/lang/Double;

    .line 289
    .line 290
    invoke-virtual {v5}, Ljava/lang/Double;->doubleValue()D

    .line 291
    .line 292
    .line 293
    move-result-wide v7

    .line 294
    mul-double/2addr v7, v10

    .line 295
    double-to-float v5, v7

    .line 296
    iput v5, v9, Landroid/view/MotionEvent$PointerCoords;->y:F

    .line 297
    .line 298
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 299
    .line 300
    .line 301
    goto/16 :goto_1

    .line 302
    .line 303
    :cond_2
    new-array v0, v6, [Landroid/view/MotionEvent$PointerCoords;

    .line 304
    .line 305
    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 306
    .line 307
    .line 308
    move-result-object v0

    .line 309
    move-object/from16 v16, v0

    .line 310
    .line 311
    check-cast v16, [Landroid/view/MotionEvent$PointerCoords;

    .line 312
    .line 313
    iget-object v0, v1, Lgw0;->f:Ljava/lang/Object;

    .line 314
    .line 315
    check-cast v0, Ljava/util/List;

    .line 316
    .line 317
    new-instance v2, Ljava/util/ArrayList;

    .line 318
    .line 319
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 320
    .line 321
    .line 322
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 323
    .line 324
    .line 325
    move-result-object v0

    .line 326
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 327
    .line 328
    .line 329
    move-result v4

    .line 330
    if-eqz v4, :cond_3

    .line 331
    .line 332
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 333
    .line 334
    .line 335
    move-result-object v4

    .line 336
    check-cast v4, Ljava/util/List;

    .line 337
    .line 338
    new-instance v5, Landroid/view/MotionEvent$PointerProperties;

    .line 339
    .line 340
    invoke-direct {v5}, Landroid/view/MotionEvent$PointerProperties;-><init>()V

    .line 341
    .line 342
    .line 343
    invoke-interface {v4, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 344
    .line 345
    .line 346
    move-result-object v9

    .line 347
    check-cast v9, Ljava/lang/Integer;

    .line 348
    .line 349
    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    .line 350
    .line 351
    .line 352
    move-result v9

    .line 353
    iput v9, v5, Landroid/view/MotionEvent$PointerProperties;->id:I

    .line 354
    .line 355
    invoke-interface {v4, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 356
    .line 357
    .line 358
    move-result-object v4

    .line 359
    check-cast v4, Ljava/lang/Integer;

    .line 360
    .line 361
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 362
    .line 363
    .line 364
    move-result v4

    .line 365
    iput v4, v5, Landroid/view/MotionEvent$PointerProperties;->toolType:I

    .line 366
    .line 367
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 368
    .line 369
    .line 370
    goto :goto_2

    .line 371
    :cond_3
    new-array v0, v6, [Landroid/view/MotionEvent$PointerProperties;

    .line 372
    .line 373
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 374
    .line 375
    .line 376
    move-result-object v0

    .line 377
    move-object v15, v0

    .line 378
    check-cast v15, [Landroid/view/MotionEvent$PointerProperties;

    .line 379
    .line 380
    iget-object v0, v1, Lgw0;->b:Ljava/lang/Number;

    .line 381
    .line 382
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 383
    .line 384
    .line 385
    move-result-wide v9

    .line 386
    iget-object v0, v1, Lgw0;->c:Ljava/lang/Number;

    .line 387
    .line 388
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 389
    .line 390
    .line 391
    move-result-wide v11

    .line 392
    iget v13, v1, Lgw0;->d:I

    .line 393
    .line 394
    iget v14, v1, Lgw0;->e:I

    .line 395
    .line 396
    iget v0, v1, Lgw0;->h:I

    .line 397
    .line 398
    iget v2, v1, Lgw0;->i:I

    .line 399
    .line 400
    iget v4, v1, Lgw0;->j:F

    .line 401
    .line 402
    iget v5, v1, Lgw0;->k:F

    .line 403
    .line 404
    iget v6, v1, Lgw0;->l:I

    .line 405
    .line 406
    iget v7, v1, Lgw0;->m:I

    .line 407
    .line 408
    iget v8, v1, Lgw0;->n:I

    .line 409
    .line 410
    iget v1, v1, Lgw0;->o:I

    .line 411
    .line 412
    move/from16 v17, v0

    .line 413
    .line 414
    move/from16 v24, v1

    .line 415
    .line 416
    move/from16 v18, v2

    .line 417
    .line 418
    move/from16 v19, v4

    .line 419
    .line 420
    move/from16 v20, v5

    .line 421
    .line 422
    move/from16 v21, v6

    .line 423
    .line 424
    move/from16 v22, v7

    .line 425
    .line 426
    move/from16 v23, v8

    .line 427
    .line 428
    invoke-static/range {v9 .. v24}, Landroid/view/MotionEvent;->obtain(JJII[Landroid/view/MotionEvent$PointerProperties;[Landroid/view/MotionEvent$PointerCoords;IIFFIIII)Landroid/view/MotionEvent;

    .line 429
    .line 430
    .line 431
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 432
    .line 433
    .line 434
    return-void

    .line 435
    :cond_4
    iget-object v0, v0, Llw0;->f0:Landroid/util/SparseArray;

    .line 436
    .line 437
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 438
    .line 439
    .line 440
    move-result-object v0

    .line 441
    if-nez v0, :cond_5

    .line 442
    .line 443
    new-instance v0, Ljava/lang/StringBuilder;

    .line 444
    .line 445
    const-string v1, "Sending touch to an unknown view with id: "

    .line 446
    .line 447
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 448
    .line 449
    .line 450
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 451
    .line 452
    .line 453
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 454
    .line 455
    .line 456
    move-result-object v0

    .line 457
    const-string v1, "PlatformViewsController"

    .line 458
    .line 459
    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    .line 461
    .line 462
    return-void

    .line 463
    :cond_5
    invoke-static {}, Lox0;->a()V

    .line 464
    .line 465
    .line 466
    return-void
.end method

.method public z(Ljw0;Lb5;)V
    .locals 5

    .line 1
    iget-object p2, p0, Lx0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p2, Lkw0;

    .line 4
    .line 5
    iget v0, p1, Ljw0;->a:I

    .line 6
    .line 7
    invoke-virtual {p2, v0}, Lkw0;->d(I)V

    .line 8
    .line 9
    .line 10
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Lv21;

    .line 13
    .line 14
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Llw0;

    .line 17
    .line 18
    iget-wide v1, p1, Ljw0;->b:D

    .line 19
    .line 20
    iget-object p2, p0, Llw0;->W:Lm40;

    .line 21
    .line 22
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 23
    .line 24
    .line 25
    move-result-object p2

    .line 26
    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    .line 31
    .line 32
    float-to-double v3, p2

    .line 33
    mul-double/2addr v1, v3

    .line 34
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    .line 35
    .line 36
    .line 37
    move-result-wide v1

    .line 38
    long-to-int p2, v1

    .line 39
    iget-wide v1, p1, Ljw0;->c:D

    .line 40
    .line 41
    iget-object p1, p0, Llw0;->W:Lm40;

    .line 42
    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 48
    .line 49
    .line 50
    move-result-object p1

    .line 51
    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 52
    .line 53
    float-to-double v3, p1

    .line 54
    mul-double/2addr v1, v3

    .line 55
    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    .line 56
    .line 57
    .line 58
    move-result-wide v1

    .line 59
    long-to-int p1, v1

    .line 60
    invoke-virtual {p0, v0}, Llw0;->c(I)Z

    .line 61
    .line 62
    .line 63
    move-result v1

    .line 64
    if-eqz v1, :cond_5

    .line 65
    .line 66
    iget-object v1, p0, Llw0;->d0:Ljava/util/HashMap;

    .line 67
    .line 68
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    check-cast v0, Llm1;

    .line 77
    .line 78
    iget-object p0, p0, Llw0;->a0:Lio/flutter/plugin/editing/b;

    .line 79
    .line 80
    if-nez p0, :cond_0

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_0
    iget-object v1, p0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 84
    .line 85
    iget-object v1, v1, Lff;->W:Ljava/lang/Object;

    .line 86
    .line 87
    check-cast v1, Lcg1;

    .line 88
    .line 89
    sget-object v2, Lcg1;->VIRTUAL_DISPLAY_PLATFORM_VIEW:Lcg1;

    .line 90
    .line 91
    if-ne v1, v2, :cond_1

    .line 92
    .line 93
    const/4 v1, 0x1

    .line 94
    iput-boolean v1, p0, Lio/flutter/plugin/editing/b;->p:Z

    .line 95
    .line 96
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 97
    .line 98
    .line 99
    :goto_0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 100
    .line 101
    .line 102
    const/4 p0, 0x0

    .line 103
    if-nez p2, :cond_3

    .line 104
    .line 105
    if-eqz p1, :cond_2

    .line 106
    .line 107
    goto :goto_1

    .line 108
    :cond_2
    throw p0

    .line 109
    :cond_3
    :goto_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 110
    .line 111
    const/16 p2, 0x1f

    .line 112
    .line 113
    if-lt p1, p2, :cond_4

    .line 114
    .line 115
    throw p0

    .line 116
    :cond_4
    throw p0

    .line 117
    :cond_5
    iget-object p1, p0, Llw0;->f0:Landroid/util/SparseArray;

    .line 118
    .line 119
    invoke-virtual {p1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    move-result-object p1

    .line 123
    if-nez p1, :cond_6

    .line 124
    .line 125
    iget-object p0, p0, Llw0;->i0:Landroid/util/SparseArray;

    .line 126
    .line 127
    invoke-virtual {p0, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    check-cast p0, Lhw0;

    .line 132
    .line 133
    new-instance p0, Ljava/lang/StringBuilder;

    .line 134
    .line 135
    const-string p1, "Resizing unknown platform view with id: "

    .line 136
    .line 137
    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 138
    .line 139
    .line 140
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 141
    .line 142
    .line 143
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object p0

    .line 147
    const-string p1, "PlatformViewsController"

    .line 148
    .line 149
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    .line 151
    .line 152
    return-void

    .line 153
    :cond_6
    invoke-static {}, Lox0;->a()V

    .line 154
    .line 155
    .line 156
    return-void
.end method
