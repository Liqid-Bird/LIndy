.class public final Lat;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lky0;
.implements Lbf1;


# instance fields
.field public final synthetic V:I

.field public W:I

.field public X:Ljava/lang/Object;

.field public Y:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    iput p1, p0, Lat;->V:I

    packed-switch p1, :pswitch_data_0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    .line 112
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 p1, 0x8

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lat;->X:Ljava/lang/Object;

    const/4 p1, 0x0

    iput p1, p0, Lat;->W:I

    return-void

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(ILm40;Lmr1;)V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, Lat;->V:I

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    iput-object p2, p0, Lat;->X:Ljava/lang/Object;

    .line 115
    iput p1, p0, Lat;->W:I

    .line 116
    iput-object p3, p0, Lat;->Y:Ljava/lang/Object;

    .line 117
    iput-object p0, p3, Lmr1;->W:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;II)V
    .locals 0

    .line 111
    iput p4, p0, Lat;->V:I

    iput-object p1, p0, Lat;->X:Ljava/lang/Object;

    iput-object p2, p0, Lat;->Y:Ljava/lang/Object;

    iput p3, p0, Lat;->W:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;)V
    .locals 7

    .line 1
    const/4 v0, 0x3

    .line 2
    iput v0, p0, Lat;->V:I

    .line 3
    .line 4
    array-length v0, p2

    .line 5
    const/4 v1, 0x0

    .line 6
    const/4 v2, 0x1

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const-string p2, ""

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 15
    .line 16
    .line 17
    const/16 v4, 0x5b

    .line 18
    .line 19
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    move v4, v1

    .line 23
    :goto_0
    if-ge v4, v0, :cond_2

    .line 24
    .line 25
    aget-object v5, p2, v4

    .line 26
    .line 27
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    .line 28
    .line 29
    .line 30
    move-result v6

    .line 31
    if-le v6, v2, :cond_1

    .line 32
    .line 33
    const-string v6, ","

    .line 34
    .line 35
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    :cond_1
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    add-int/lit8 v4, v4, 0x1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_2
    const-string p2, "] "

    .line 45
    .line 46
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p2

    .line 53
    :goto_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object p2, p0, Lat;->Y:Ljava/lang/Object;

    .line 57
    .line 58
    iput-object p1, p0, Lat;->X:Ljava/lang/Object;

    .line 59
    .line 60
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 61
    .line 62
    .line 63
    move-result p2

    .line 64
    const/16 v0, 0x17

    .line 65
    .line 66
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    filled-new-array {p1, v3}, [Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    if-gt p2, v0, :cond_3

    .line 75
    .line 76
    move v1, v2

    .line 77
    :cond_3
    if-eqz v1, :cond_5

    .line 78
    .line 79
    const/4 p1, 0x2

    .line 80
    :goto_2
    const/4 p2, 0x7

    .line 81
    if-gt p1, p2, :cond_4

    .line 82
    .line 83
    iget-object p2, p0, Lat;->X:Ljava/lang/Object;

    .line 84
    .line 85
    check-cast p2, Ljava/lang/String;

    .line 86
    .line 87
    invoke-static {p2, p1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    .line 88
    .line 89
    .line 90
    move-result p2

    .line 91
    if-nez p2, :cond_4

    .line 92
    .line 93
    add-int/lit8 p1, p1, 0x1

    .line 94
    .line 95
    goto :goto_2

    .line 96
    :cond_4
    iput p1, p0, Lat;->W:I

    .line 97
    .line 98
    return-void

    .line 99
    :cond_5
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 100
    .line 101
    const-string p2, "tag \"%s\" is longer than the %d character maximum"

    .line 102
    .line 103
    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object p1

    .line 107
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 108
    .line 109
    .line 110
    throw p0
.end method


# virtual methods
.method public a()I
    .locals 3

    .line 1
    iget v0, p0, Lat;->W:I

    .line 2
    .line 3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 4
    .line 5
    const/16 v2, 0x23

    .line 6
    .line 7
    if-lt v1, v2, :cond_1

    .line 8
    .line 9
    iget-object p0, p0, Lat;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lm40;

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    if-eqz p0, :cond_0

    .line 18
    .line 19
    invoke-static {p0}, Lu3;->a(Landroid/view/View;)I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    return p0

    .line 24
    :cond_0
    const-string p0, "FlutterView with ID "

    .line 25
    .line 26
    const-string v1, "not found"

    .line 27
    .line 28
    invoke-static {p0, v1, v0}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    const/4 p0, 0x0

    .line 36
    return p0

    .line 37
    :cond_1
    const/4 p0, 0x2

    .line 38
    return p0
.end method

.method public b(I)V
    .locals 3

    .line 1
    iget v0, p0, Lat;->W:I

    .line 2
    .line 3
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 4
    .line 5
    const/16 v2, 0x23

    .line 6
    .line 7
    if-lt v1, v2, :cond_2

    .line 8
    .line 9
    iget-object p0, p0, Lat;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lm40;

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    if-eqz p0, :cond_1

    .line 18
    .line 19
    invoke-static {p0}, Lu3;->a(Landroid/view/View;)I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-ne v0, p1, :cond_0

    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    invoke-static {p0, p1}, Lu3;->n(Landroid/view/View;I)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 30
    .line 31
    .line 32
    return-void

    .line 33
    :cond_1
    const-string p0, "FlutterView with ID "

    .line 34
    .line 35
    const-string p1, "not found"

    .line 36
    .line 37
    invoke-static {p0, p1, v0}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_2
    const-string p0, "isSupported() should be called before attempting to set content sensitivity as it is not supported on this device."

    .line 46
    .line 47
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-void
.end method

.method public c(Ljava/lang/String;Ly10;)V
    .locals 3

    .line 1
    iget v0, p0, Lat;->W:I

    .line 2
    .line 3
    add-int/lit8 v0, v0, 0x1

    .line 4
    .line 5
    iget-object v1, p0, Lat;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, [Ljava/lang/Object;

    .line 8
    .line 9
    array-length v2, v1

    .line 10
    add-int/2addr v0, v0

    .line 11
    if-le v0, v2, :cond_0

    .line 12
    .line 13
    invoke-static {v2, v0}, Lxi2;->a(II)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    iput-object v1, p0, Lat;->X:Ljava/lang/Object;

    .line 22
    .line 23
    :cond_0
    iget v0, p0, Lat;->W:I

    .line 24
    .line 25
    add-int v2, v0, v0

    .line 26
    .line 27
    aput-object p1, v1, v2

    .line 28
    .line 29
    add-int/lit8 v2, v2, 0x1

    .line 30
    .line 31
    aput-object p2, v1, v2

    .line 32
    .line 33
    add-int/lit8 v0, v0, 0x1

    .line 34
    .line 35
    iput v0, p0, Lat;->W:I

    .line 36
    .line 37
    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 22

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget v1, v0, Lat;->V:I

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x2

    .line 7
    const/4 v4, 0x0

    .line 8
    const/4 v5, 0x1

    .line 9
    packed-switch v1, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    iget v1, v0, Lat;->W:I

    .line 13
    .line 14
    const/4 v2, 0x7

    .line 15
    const/4 v6, 0x3

    .line 16
    packed-switch v1, :pswitch_data_1

    .line 17
    .line 18
    .line 19
    new-instance v0, Ljava/lang/AssertionError;

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(I)V

    .line 22
    .line 23
    .line 24
    throw v0

    .line 25
    :pswitch_0
    new-instance v0, Lvd0;

    .line 26
    .line 27
    invoke-direct {v0}, Lvd0;-><init>()V

    .line 28
    .line 29
    .line 30
    goto/16 :goto_5

    .line 31
    .line 32
    :pswitch_1
    new-instance v1, Lcp;

    .line 33
    .line 34
    iget-object v2, v0, Lat;->Y:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v2, Lft;

    .line 37
    .line 38
    iget-object v2, v2, Lft;->e:Ld50;

    .line 39
    .line 40
    invoke-virtual {v2}, Ld50;->get()Ljava/lang/Object;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    check-cast v2, Lnd0;

    .line 45
    .line 46
    iget-object v3, v0, Lat;->Y:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast v3, Lft;

    .line 49
    .line 50
    iget-object v3, v3, Lft;->c:Lky0;

    .line 51
    .line 52
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v3

    .line 56
    check-cast v3, Lcg;

    .line 57
    .line 58
    iget-object v4, v0, Lat;->Y:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast v4, Lft;

    .line 61
    .line 62
    iget-object v4, v4, Lft;->q:Lky0;

    .line 63
    .line 64
    invoke-interface {v4}, Lly0;->get()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object v4

    .line 68
    check-cast v4, Lvd0;

    .line 69
    .line 70
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v0, Lft;

    .line 73
    .line 74
    iget-object v0, v0, Lft;->d:Lky0;

    .line 75
    .line 76
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object v0

    .line 80
    check-cast v0, Lmn0;

    .line 81
    .line 82
    invoke-direct {v1, v2, v3, v4, v0}, Lcp;-><init>(Lnd0;Lcg;Lvd0;Lmn0;)V

    .line 83
    .line 84
    .line 85
    :goto_0
    move-object v0, v1

    .line 86
    goto/16 :goto_5

    .line 87
    .line 88
    :pswitch_2
    new-instance v1, Lnf;

    .line 89
    .line 90
    iget-object v2, v0, Lat;->Y:Ljava/lang/Object;

    .line 91
    .line 92
    check-cast v2, Lft;

    .line 93
    .line 94
    iget-object v2, v2, Lft;->m:Lky0;

    .line 95
    .line 96
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v2

    .line 100
    check-cast v2, Lqd0;

    .line 101
    .line 102
    iget-object v3, v0, Lat;->Y:Ljava/lang/Object;

    .line 103
    .line 104
    check-cast v3, Lft;

    .line 105
    .line 106
    iget-object v3, v3, Lft;->e:Ld50;

    .line 107
    .line 108
    invoke-virtual {v3}, Ld50;->get()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v3

    .line 112
    check-cast v3, Lnd0;

    .line 113
    .line 114
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 115
    .line 116
    check-cast v0, Lft;

    .line 117
    .line 118
    iget-object v0, v0, Lft;->n:Lky0;

    .line 119
    .line 120
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    check-cast v0, Lup;

    .line 125
    .line 126
    invoke-direct {v1, v2, v3, v0}, Lnf;-><init>(Lqd0;Lnd0;Lup;)V

    .line 127
    .line 128
    .line 129
    goto :goto_0

    .line 130
    :pswitch_3
    iget-object v1, v0, Lat;->X:Ljava/lang/Object;

    .line 131
    .line 132
    check-cast v1, Lgt;

    .line 133
    .line 134
    iget-object v1, v1, Lgt;->f:Lky0;

    .line 135
    .line 136
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v1

    .line 140
    check-cast v1, Log1;

    .line 141
    .line 142
    iget-object v0, v0, Lat;->X:Ljava/lang/Object;

    .line 143
    .line 144
    check-cast v0, Lgt;

    .line 145
    .line 146
    iget-object v0, v0, Lgt;->d:Lky0;

    .line 147
    .line 148
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 149
    .line 150
    .line 151
    move-result-object v0

    .line 152
    check-cast v0, Lsi0;

    .line 153
    .line 154
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 155
    .line 156
    .line 157
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 158
    .line 159
    .line 160
    new-instance v2, Lod1;

    .line 161
    .line 162
    invoke-direct {v2, v0}, Lui0;-><init>(Lsi0;)V

    .line 163
    .line 164
    .line 165
    iget-object v0, v1, Log1;->f:Lr00;

    .line 166
    .line 167
    new-instance v1, Lpp;

    .line 168
    .line 169
    const-string v3, "CXCP-Graph"

    .line 170
    .line 171
    invoke-direct {v1, v3}, Lpp;-><init>(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    invoke-static {v0, v1}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    invoke-static {v2, v0}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 179
    .line 180
    .line 181
    move-result-object v0

    .line 182
    invoke-static {v0}, Lu92;->a(Lkp;)Lwo;

    .line 183
    .line 184
    .line 185
    move-result-object v0

    .line 186
    goto/16 :goto_5

    .line 187
    .line 188
    :pswitch_4
    new-instance v0, Lqd0;

    .line 189
    .line 190
    invoke-direct {v0}, Lqd0;-><init>()V

    .line 191
    .line 192
    .line 193
    goto/16 :goto_5

    .line 194
    .line 195
    :pswitch_5
    new-instance v1, Lmf;

    .line 196
    .line 197
    iget-object v2, v0, Lat;->Y:Ljava/lang/Object;

    .line 198
    .line 199
    check-cast v2, Lft;

    .line 200
    .line 201
    iget-object v2, v2, Lft;->m:Lky0;

    .line 202
    .line 203
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 204
    .line 205
    .line 206
    move-result-object v2

    .line 207
    check-cast v2, Lqd0;

    .line 208
    .line 209
    iget-object v3, v0, Lat;->Y:Ljava/lang/Object;

    .line 210
    .line 211
    check-cast v3, Lft;

    .line 212
    .line 213
    iget-object v3, v3, Lft;->e:Ld50;

    .line 214
    .line 215
    invoke-virtual {v3}, Ld50;->get()Ljava/lang/Object;

    .line 216
    .line 217
    .line 218
    move-result-object v3

    .line 219
    check-cast v3, Lnd0;

    .line 220
    .line 221
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 222
    .line 223
    check-cast v0, Lft;

    .line 224
    .line 225
    iget-object v0, v0, Lft;->n:Lky0;

    .line 226
    .line 227
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v0

    .line 231
    check-cast v0, Lup;

    .line 232
    .line 233
    invoke-direct {v1, v2, v3, v0}, Lmf;-><init>(Lqd0;Lnd0;Lup;)V

    .line 234
    .line 235
    .line 236
    goto/16 :goto_0

    .line 237
    .line 238
    :pswitch_6
    const-wide v0, 0x7fffffffffffffffL

    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    move-wide v7, v0

    .line 244
    move v2, v4

    .line 245
    :goto_1
    if-ge v2, v6, :cond_1

    .line 246
    .line 247
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 248
    .line 249
    .line 250
    move-result-wide v9

    .line 251
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 252
    .line 253
    .line 254
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 255
    .line 256
    .line 257
    move-result-wide v11

    .line 258
    sub-long/2addr v11, v9

    .line 259
    cmp-long v3, v11, v7

    .line 260
    .line 261
    if-gez v3, :cond_0

    .line 262
    .line 263
    move-wide v7, v11

    .line 264
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 265
    .line 266
    goto :goto_1

    .line 267
    :cond_1
    :goto_2
    if-ge v4, v6, :cond_3

    .line 268
    .line 269
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 270
    .line 271
    .line 272
    move-result-wide v2

    .line 273
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    .line 274
    .line 275
    .line 276
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 277
    .line 278
    .line 279
    move-result-wide v7

    .line 280
    sub-long/2addr v7, v2

    .line 281
    cmp-long v2, v7, v0

    .line 282
    .line 283
    if-gez v2, :cond_2

    .line 284
    .line 285
    move-wide v0, v7

    .line 286
    :cond_2
    add-int/lit8 v4, v4, 0x1

    .line 287
    .line 288
    goto :goto_2

    .line 289
    :cond_3
    new-instance v0, Ldf1;

    .line 290
    .line 291
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 292
    .line 293
    .line 294
    goto/16 :goto_5

    .line 295
    .line 296
    :pswitch_7
    new-instance v0, Lx80;

    .line 297
    .line 298
    invoke-direct {v0}, Lx80;-><init>()V

    .line 299
    .line 300
    .line 301
    goto/16 :goto_5

    .line 302
    .line 303
    :pswitch_8
    iget-object v1, v0, Lat;->Y:Ljava/lang/Object;

    .line 304
    .line 305
    check-cast v1, Lft;

    .line 306
    .line 307
    iget-object v1, v1, Lft;->f:Ld50;

    .line 308
    .line 309
    invoke-virtual {v1}, Ld50;->get()Ljava/lang/Object;

    .line 310
    .line 311
    .line 312
    move-result-object v1

    .line 313
    check-cast v1, Lnc1;

    .line 314
    .line 315
    iget-object v2, v0, Lat;->Y:Ljava/lang/Object;

    .line 316
    .line 317
    check-cast v2, Lft;

    .line 318
    .line 319
    iget-object v2, v2, Lft;->g:Ld50;

    .line 320
    .line 321
    iget-object v0, v0, Lat;->X:Ljava/lang/Object;

    .line 322
    .line 323
    check-cast v0, Lgt;

    .line 324
    .line 325
    iget-object v0, v0, Lgt;->z:Lky0;

    .line 326
    .line 327
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 328
    .line 329
    .line 330
    move-result-object v0

    .line 331
    check-cast v0, Lgi;

    .line 332
    .line 333
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 334
    .line 335
    .line 336
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 337
    .line 338
    .line 339
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 340
    .line 341
    .line 342
    new-instance v3, Lle1;

    .line 343
    .line 344
    iget-object v4, v1, Lnc1;->Z:Luo0;

    .line 345
    .line 346
    invoke-direct {v3, v1, v2, v0, v4}, Lle1;-><init>(Lnc1;Ld50;Lgi;Ljava/util/Map;)V

    .line 347
    .line 348
    .line 349
    :goto_3
    move-object v0, v3

    .line 350
    goto/16 :goto_5

    .line 351
    .line 352
    :pswitch_9
    iget-object v1, v0, Lat;->Y:Ljava/lang/Object;

    .line 353
    .line 354
    check-cast v1, Lft;

    .line 355
    .line 356
    iget-object v7, v1, Lft;->a:Lao;

    .line 357
    .line 358
    iget-object v8, v7, Lao;->X:Ljava/lang/Object;

    .line 359
    .line 360
    check-cast v8, Ljf;

    .line 361
    .line 362
    iget-object v7, v7, Lao;->W:Ljava/lang/Object;

    .line 363
    .line 364
    check-cast v7, Lbf;

    .line 365
    .line 366
    iget-object v1, v1, Lft;->b:Lky0;

    .line 367
    .line 368
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 369
    .line 370
    .line 371
    move-result-object v1

    .line 372
    check-cast v1, Lmb;

    .line 373
    .line 374
    iget-object v9, v0, Lat;->X:Ljava/lang/Object;

    .line 375
    .line 376
    check-cast v9, Lgt;

    .line 377
    .line 378
    iget-object v9, v9, Lgt;->y:Lky0;

    .line 379
    .line 380
    invoke-interface {v9}, Lly0;->get()Ljava/lang/Object;

    .line 381
    .line 382
    .line 383
    move-result-object v9

    .line 384
    check-cast v9, Lrg;

    .line 385
    .line 386
    iget-object v10, v0, Lat;->Y:Ljava/lang/Object;

    .line 387
    .line 388
    check-cast v10, Lft;

    .line 389
    .line 390
    iget-object v10, v10, Lft;->e:Ld50;

    .line 391
    .line 392
    invoke-virtual {v10}, Ld50;->get()Ljava/lang/Object;

    .line 393
    .line 394
    .line 395
    move-result-object v10

    .line 396
    check-cast v10, Lnd0;

    .line 397
    .line 398
    iget-object v11, v0, Lat;->Y:Ljava/lang/Object;

    .line 399
    .line 400
    check-cast v11, Lft;

    .line 401
    .line 402
    iget-object v11, v11, Lft;->f:Ld50;

    .line 403
    .line 404
    invoke-virtual {v11}, Ld50;->get()Ljava/lang/Object;

    .line 405
    .line 406
    .line 407
    move-result-object v11

    .line 408
    check-cast v11, Lnc1;

    .line 409
    .line 410
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 411
    .line 412
    check-cast v0, Lft;

    .line 413
    .line 414
    iget-object v0, v0, Lft;->h:Lky0;

    .line 415
    .line 416
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 417
    .line 418
    .line 419
    move-result-object v0

    .line 420
    check-cast v0, Lle1;

    .line 421
    .line 422
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 423
    .line 424
    .line 425
    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 426
    .line 427
    .line 428
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 429
    .line 430
    .line 431
    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 432
    .line 433
    .line 434
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 435
    .line 436
    .line 437
    iget-object v9, v1, Lmb;->e:Lyc0;

    .line 438
    .line 439
    new-instance v12, Lb4;

    .line 440
    .line 441
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 442
    .line 443
    .line 444
    iput-object v8, v12, Lb4;->V:Ljava/lang/Object;

    .line 445
    .line 446
    iput-object v7, v12, Lb4;->W:Ljava/lang/Object;

    .line 447
    .line 448
    iput-object v10, v12, Lb4;->X:Ljava/lang/Object;

    .line 449
    .line 450
    iput-object v11, v12, Lb4;->Y:Ljava/lang/Object;

    .line 451
    .line 452
    iput-object v0, v12, Lb4;->Z:Ljava/lang/Object;

    .line 453
    .line 454
    iput-object v1, v12, Lb4;->a0:Ljava/lang/Object;

    .line 455
    .line 456
    new-instance v0, Let;

    .line 457
    .line 458
    iget-object v7, v9, Lyc0;->W:Ljava/lang/Object;

    .line 459
    .line 460
    check-cast v7, Lgt;

    .line 461
    .line 462
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 463
    .line 464
    .line 465
    iput-object v7, v0, Let;->b:Ljava/lang/Object;

    .line 466
    .line 467
    iput-object v12, v0, Let;->a:Ljava/lang/Object;

    .line 468
    .line 469
    new-instance v8, Lat;

    .line 470
    .line 471
    invoke-direct {v8, v7, v0, v5, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 472
    .line 473
    .line 474
    invoke-static {v8}, Lpx;->a(Lky0;)Lky0;

    .line 475
    .line 476
    .line 477
    move-result-object v8

    .line 478
    iput-object v8, v0, Let;->c:Ljava/lang/Object;

    .line 479
    .line 480
    new-instance v8, Lat;

    .line 481
    .line 482
    invoke-direct {v8, v7, v0, v3, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 483
    .line 484
    .line 485
    invoke-static {v8}, Lpx;->a(Lky0;)Lky0;

    .line 486
    .line 487
    .line 488
    move-result-object v3

    .line 489
    iput-object v3, v0, Let;->d:Ljava/lang/Object;

    .line 490
    .line 491
    new-instance v3, Lat;

    .line 492
    .line 493
    const/4 v8, 0x4

    .line 494
    invoke-direct {v3, v7, v0, v8, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 495
    .line 496
    .line 497
    iput-object v3, v0, Let;->g:Ljava/lang/Object;

    .line 498
    .line 499
    new-instance v3, Lat;

    .line 500
    .line 501
    const/4 v8, 0x5

    .line 502
    invoke-direct {v3, v7, v0, v8, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 503
    .line 504
    .line 505
    iput-object v3, v0, Let;->h:Ljava/lang/Object;

    .line 506
    .line 507
    new-instance v3, Lat;

    .line 508
    .line 509
    const/4 v8, 0x6

    .line 510
    invoke-direct {v3, v7, v0, v8, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 511
    .line 512
    .line 513
    iput-object v3, v0, Let;->i:Ljava/lang/Object;

    .line 514
    .line 515
    new-instance v3, Lat;

    .line 516
    .line 517
    invoke-direct {v3, v7, v0, v2, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 518
    .line 519
    .line 520
    iput-object v3, v0, Let;->j:Ljava/lang/Object;

    .line 521
    .line 522
    new-instance v2, Lat;

    .line 523
    .line 524
    const/16 v3, 0x8

    .line 525
    .line 526
    invoke-direct {v2, v7, v0, v3, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 527
    .line 528
    .line 529
    iput-object v2, v0, Let;->k:Ljava/lang/Object;

    .line 530
    .line 531
    new-instance v2, Lat;

    .line 532
    .line 533
    invoke-direct {v2, v7, v0, v6, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 534
    .line 535
    .line 536
    invoke-static {v2}, Lpx;->a(Lky0;)Lky0;

    .line 537
    .line 538
    .line 539
    move-result-object v2

    .line 540
    iput-object v2, v0, Let;->e:Ljava/lang/Object;

    .line 541
    .line 542
    new-instance v2, Lat;

    .line 543
    .line 544
    invoke-direct {v2, v7, v0, v4, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 545
    .line 546
    .line 547
    invoke-static {v2}, Lpx;->a(Lky0;)Lky0;

    .line 548
    .line 549
    .line 550
    move-result-object v2

    .line 551
    iput-object v2, v0, Let;->f:Ljava/lang/Object;

    .line 552
    .line 553
    iget-object v0, v0, Let;->f:Ljava/lang/Object;

    .line 554
    .line 555
    check-cast v0, Lky0;

    .line 556
    .line 557
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 558
    .line 559
    .line 560
    move-result-object v0

    .line 561
    check-cast v0, Lzb;

    .line 562
    .line 563
    iget-object v2, v1, Lmb;->f:Ljava/lang/Object;

    .line 564
    .line 565
    monitor-enter v2

    .line 566
    :try_start_0
    iget-object v1, v1, Lmb;->g:Ljava/util/LinkedHashSet;

    .line 567
    .line 568
    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 569
    .line 570
    .line 571
    monitor-exit v2

    .line 572
    invoke-static {v0}, Lmg2;->a(Ljava/lang/Object;)V

    .line 573
    .line 574
    .line 575
    goto/16 :goto_5

    .line 576
    .line 577
    :catchall_0
    move-exception v0

    .line 578
    monitor-exit v2

    .line 579
    throw v0

    .line 580
    :pswitch_a
    new-instance v1, Lnc1;

    .line 581
    .line 582
    iget-object v3, v0, Lat;->Y:Ljava/lang/Object;

    .line 583
    .line 584
    check-cast v3, Lft;

    .line 585
    .line 586
    iget-object v3, v3, Lft;->c:Lky0;

    .line 587
    .line 588
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 589
    .line 590
    .line 591
    move-result-object v3

    .line 592
    check-cast v3, Lcg;

    .line 593
    .line 594
    iget-object v4, v0, Lat;->Y:Ljava/lang/Object;

    .line 595
    .line 596
    check-cast v4, Lft;

    .line 597
    .line 598
    iget-object v4, v4, Lft;->a:Lao;

    .line 599
    .line 600
    iget-object v4, v4, Lao;->W:Ljava/lang/Object;

    .line 601
    .line 602
    check-cast v4, Lbf;

    .line 603
    .line 604
    iget-object v5, v0, Lat;->X:Ljava/lang/Object;

    .line 605
    .line 606
    check-cast v5, Lgt;

    .line 607
    .line 608
    new-instance v6, Ls00;

    .line 609
    .line 610
    iget-object v5, v5, Lgt;->f:Lky0;

    .line 611
    .line 612
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 613
    .line 614
    .line 615
    move-result-object v5

    .line 616
    check-cast v5, Log1;

    .line 617
    .line 618
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 619
    .line 620
    .line 621
    invoke-direct {v6, v2}, Ls00;-><init>(I)V

    .line 622
    .line 623
    .line 624
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 625
    .line 626
    check-cast v0, Lft;

    .line 627
    .line 628
    iget-object v0, v0, Lft;->g:Ld50;

    .line 629
    .line 630
    invoke-direct {v1, v3, v4, v6, v0}, Lnc1;-><init>(Lcg;Lbf;Ls00;Ld50;)V

    .line 631
    .line 632
    .line 633
    goto/16 :goto_0

    .line 634
    .line 635
    :pswitch_b
    iget-object v1, v0, Lat;->Y:Ljava/lang/Object;

    .line 636
    .line 637
    check-cast v1, Lft;

    .line 638
    .line 639
    iget-object v1, v1, Lft;->f:Ld50;

    .line 640
    .line 641
    invoke-virtual {v1}, Ld50;->get()Ljava/lang/Object;

    .line 642
    .line 643
    .line 644
    move-result-object v1

    .line 645
    check-cast v1, Lnc1;

    .line 646
    .line 647
    iget-object v2, v0, Lat;->Y:Ljava/lang/Object;

    .line 648
    .line 649
    check-cast v2, Lft;

    .line 650
    .line 651
    iget-object v2, v2, Lft;->i:Lky0;

    .line 652
    .line 653
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 654
    .line 655
    .line 656
    move-result-object v2

    .line 657
    check-cast v2, Lx80;

    .line 658
    .line 659
    iget-object v3, v0, Lat;->Y:Ljava/lang/Object;

    .line 660
    .line 661
    check-cast v3, Lft;

    .line 662
    .line 663
    iget-object v3, v3, Lft;->c:Lky0;

    .line 664
    .line 665
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 666
    .line 667
    .line 668
    move-result-object v3

    .line 669
    check-cast v3, Lcg;

    .line 670
    .line 671
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 672
    .line 673
    check-cast v0, Lft;

    .line 674
    .line 675
    iget-object v0, v0, Lft;->j:Lky0;

    .line 676
    .line 677
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 678
    .line 679
    .line 680
    move-result-object v0

    .line 681
    check-cast v0, Ldf1;

    .line 682
    .line 683
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 684
    .line 685
    .line 686
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 687
    .line 688
    .line 689
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 690
    .line 691
    .line 692
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 693
    .line 694
    .line 695
    sget-object v0, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_TIMESTAMP_SOURCE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 696
    .line 697
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 698
    .line 699
    .line 700
    check-cast v3, Lfc;

    .line 701
    .line 702
    invoke-virtual {v3, v0}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 703
    .line 704
    .line 705
    move-result-object v0

    .line 706
    check-cast v0, Ljava/lang/Integer;

    .line 707
    .line 708
    if-nez v0, :cond_4

    .line 709
    .line 710
    goto :goto_4

    .line 711
    :cond_4
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 712
    .line 713
    .line 714
    move-result v0

    .line 715
    :goto_4
    new-instance v0, Ly80;

    .line 716
    .line 717
    invoke-direct {v0, v1, v2}, Ly80;-><init>(Lnc1;Lx80;)V

    .line 718
    .line 719
    .line 720
    goto/16 :goto_5

    .line 721
    .line 722
    :pswitch_c
    iget-object v1, v0, Lat;->Y:Ljava/lang/Object;

    .line 723
    .line 724
    check-cast v1, Lft;

    .line 725
    .line 726
    iget-object v2, v1, Lft;->a:Lao;

    .line 727
    .line 728
    iget-object v2, v2, Lao;->W:Ljava/lang/Object;

    .line 729
    .line 730
    check-cast v2, Lbf;

    .line 731
    .line 732
    iget-object v1, v1, Lft;->d:Lky0;

    .line 733
    .line 734
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 735
    .line 736
    .line 737
    move-result-object v1

    .line 738
    check-cast v1, Lmn0;

    .line 739
    .line 740
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 741
    .line 742
    check-cast v0, Lft;

    .line 743
    .line 744
    iget-object v0, v0, Lft;->k:Lky0;

    .line 745
    .line 746
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 747
    .line 748
    .line 749
    move-result-object v0

    .line 750
    check-cast v0, Ly80;

    .line 751
    .line 752
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 753
    .line 754
    .line 755
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 756
    .line 757
    .line 758
    new-array v3, v5, [Ld11;

    .line 759
    .line 760
    aput-object v1, v3, v4

    .line 761
    .line 762
    invoke-static {v3}, Lgm;->d([Ljava/lang/Object;)Ljava/util/ArrayList;

    .line 763
    .line 764
    .line 765
    move-result-object v3

    .line 766
    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 767
    .line 768
    .line 769
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 770
    .line 771
    .line 772
    iget-object v0, v2, Lbf;->j:Ljava/util/List;

    .line 773
    .line 774
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 775
    .line 776
    .line 777
    goto/16 :goto_3

    .line 778
    .line 779
    :pswitch_d
    new-instance v0, Lmn0;

    .line 780
    .line 781
    invoke-direct {v0}, Lmn0;-><init>()V

    .line 782
    .line 783
    .line 784
    goto/16 :goto_5

    .line 785
    .line 786
    :pswitch_e
    new-instance v1, Lnd0;

    .line 787
    .line 788
    iget-object v2, v0, Lat;->X:Ljava/lang/Object;

    .line 789
    .line 790
    check-cast v2, Lgt;

    .line 791
    .line 792
    iget-object v2, v2, Lgt;->f:Lky0;

    .line 793
    .line 794
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 795
    .line 796
    .line 797
    move-result-object v2

    .line 798
    check-cast v2, Log1;

    .line 799
    .line 800
    iget-object v3, v0, Lat;->Y:Ljava/lang/Object;

    .line 801
    .line 802
    check-cast v3, Lft;

    .line 803
    .line 804
    iget-object v4, v3, Lft;->a:Lao;

    .line 805
    .line 806
    iget-object v5, v4, Lao;->X:Ljava/lang/Object;

    .line 807
    .line 808
    check-cast v5, Ljf;

    .line 809
    .line 810
    iget-object v4, v4, Lao;->W:Ljava/lang/Object;

    .line 811
    .line 812
    check-cast v4, Lbf;

    .line 813
    .line 814
    iget-object v3, v3, Lft;->d:Lky0;

    .line 815
    .line 816
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 817
    .line 818
    .line 819
    move-result-object v3

    .line 820
    check-cast v3, Lmn0;

    .line 821
    .line 822
    iget-object v6, v0, Lat;->Y:Ljava/lang/Object;

    .line 823
    .line 824
    check-cast v6, Lft;

    .line 825
    .line 826
    iget-object v6, v6, Lft;->l:Lky0;

    .line 827
    .line 828
    invoke-interface {v6}, Lly0;->get()Ljava/lang/Object;

    .line 829
    .line 830
    .line 831
    move-result-object v6

    .line 832
    check-cast v6, Ljava/util/List;

    .line 833
    .line 834
    iget-object v0, v0, Lat;->X:Ljava/lang/Object;

    .line 835
    .line 836
    check-cast v0, Lgt;

    .line 837
    .line 838
    iget-object v0, v0, Lgt;->p:Lky0;

    .line 839
    .line 840
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 841
    .line 842
    .line 843
    move-result-object v0

    .line 844
    move-object v7, v0

    .line 845
    check-cast v7, Ldd;

    .line 846
    .line 847
    move-object/from16 v21, v5

    .line 848
    .line 849
    move-object v5, v3

    .line 850
    move-object/from16 v3, v21

    .line 851
    .line 852
    invoke-direct/range {v1 .. v7}, Lnd0;-><init>(Log1;Ljf;Lbf;Lmn0;Ljava/util/List;Ldd;)V

    .line 853
    .line 854
    .line 855
    goto/16 :goto_0

    .line 856
    .line 857
    :pswitch_f
    iget-object v1, v0, Lat;->X:Ljava/lang/Object;

    .line 858
    .line 859
    check-cast v1, Lgt;

    .line 860
    .line 861
    iget-object v1, v1, Lgt;->w:Lky0;

    .line 862
    .line 863
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 864
    .line 865
    .line 866
    move-result-object v1

    .line 867
    check-cast v1, Lhd;

    .line 868
    .line 869
    iget-object v2, v0, Lat;->Y:Ljava/lang/Object;

    .line 870
    .line 871
    check-cast v2, Lft;

    .line 872
    .line 873
    iget-object v2, v2, Lft;->a:Lao;

    .line 874
    .line 875
    iget-object v0, v0, Lat;->X:Ljava/lang/Object;

    .line 876
    .line 877
    check-cast v0, Lgt;

    .line 878
    .line 879
    iget-object v0, v0, Lgt;->y:Lky0;

    .line 880
    .line 881
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 882
    .line 883
    .line 884
    move-result-object v0

    .line 885
    check-cast v0, Lrg;

    .line 886
    .line 887
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 888
    .line 889
    .line 890
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 891
    .line 892
    .line 893
    iget-object v0, v1, Lhd;->d:Lmb;

    .line 894
    .line 895
    invoke-static {v0}, Lmg2;->a(Ljava/lang/Object;)V

    .line 896
    .line 897
    .line 898
    goto/16 :goto_5

    .line 899
    .line 900
    :pswitch_10
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 901
    .line 902
    check-cast v0, Lft;

    .line 903
    .line 904
    iget-object v1, v0, Lft;->a:Lao;

    .line 905
    .line 906
    iget-object v1, v1, Lao;->W:Ljava/lang/Object;

    .line 907
    .line 908
    check-cast v1, Lbf;

    .line 909
    .line 910
    iget-object v0, v0, Lft;->b:Lky0;

    .line 911
    .line 912
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 913
    .line 914
    .line 915
    move-result-object v0

    .line 916
    check-cast v0, Lmb;

    .line 917
    .line 918
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 919
    .line 920
    .line 921
    iget-object v1, v1, Lbf;->a:Ljava/lang/String;

    .line 922
    .line 923
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 924
    .line 925
    .line 926
    iget-object v0, v0, Lmb;->c:Lbd;

    .line 927
    .line 928
    invoke-virtual {v0, v1}, Lbd;->a(Ljava/lang/String;)Lcg;

    .line 929
    .line 930
    .line 931
    move-result-object v0

    .line 932
    goto/16 :goto_5

    .line 933
    .line 934
    :pswitch_11
    new-instance v1, Llf;

    .line 935
    .line 936
    iget-object v2, v0, Lat;->Y:Ljava/lang/Object;

    .line 937
    .line 938
    check-cast v2, Lft;

    .line 939
    .line 940
    iget-object v3, v2, Lft;->a:Lao;

    .line 941
    .line 942
    iget-object v3, v3, Lao;->W:Ljava/lang/Object;

    .line 943
    .line 944
    check-cast v3, Lbf;

    .line 945
    .line 946
    iget-object v2, v2, Lft;->c:Lky0;

    .line 947
    .line 948
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 949
    .line 950
    .line 951
    move-result-object v2

    .line 952
    check-cast v2, Lcg;

    .line 953
    .line 954
    iget-object v4, v0, Lat;->Y:Ljava/lang/Object;

    .line 955
    .line 956
    check-cast v4, Lft;

    .line 957
    .line 958
    iget-object v4, v4, Lft;->e:Ld50;

    .line 959
    .line 960
    invoke-virtual {v4}, Ld50;->get()Ljava/lang/Object;

    .line 961
    .line 962
    .line 963
    move-result-object v4

    .line 964
    check-cast v4, Lnd0;

    .line 965
    .line 966
    iget-object v5, v0, Lat;->Y:Ljava/lang/Object;

    .line 967
    .line 968
    check-cast v5, Lft;

    .line 969
    .line 970
    iget-object v5, v5, Lft;->e:Ld50;

    .line 971
    .line 972
    invoke-virtual {v5}, Ld50;->get()Ljava/lang/Object;

    .line 973
    .line 974
    .line 975
    move-result-object v5

    .line 976
    check-cast v5, Lnd0;

    .line 977
    .line 978
    iget-object v6, v0, Lat;->Y:Ljava/lang/Object;

    .line 979
    .line 980
    check-cast v6, Lft;

    .line 981
    .line 982
    iget-object v6, v6, Lft;->f:Ld50;

    .line 983
    .line 984
    invoke-virtual {v6}, Ld50;->get()Ljava/lang/Object;

    .line 985
    .line 986
    .line 987
    move-result-object v6

    .line 988
    check-cast v6, Lnc1;

    .line 989
    .line 990
    iget-object v7, v0, Lat;->Y:Ljava/lang/Object;

    .line 991
    .line 992
    check-cast v7, Lft;

    .line 993
    .line 994
    iget-object v7, v7, Lft;->h:Lky0;

    .line 995
    .line 996
    invoke-interface {v7}, Lly0;->get()Ljava/lang/Object;

    .line 997
    .line 998
    .line 999
    move-result-object v7

    .line 1000
    check-cast v7, Lle1;

    .line 1001
    .line 1002
    iget-object v8, v0, Lat;->Y:Ljava/lang/Object;

    .line 1003
    .line 1004
    check-cast v8, Lft;

    .line 1005
    .line 1006
    iget-object v8, v8, Lft;->g:Ld50;

    .line 1007
    .line 1008
    invoke-virtual {v8}, Ld50;->get()Ljava/lang/Object;

    .line 1009
    .line 1010
    .line 1011
    move-result-object v8

    .line 1012
    check-cast v8, Lzb;

    .line 1013
    .line 1014
    iget-object v9, v0, Lat;->Y:Ljava/lang/Object;

    .line 1015
    .line 1016
    check-cast v9, Lft;

    .line 1017
    .line 1018
    iget-object v9, v9, Lft;->k:Lky0;

    .line 1019
    .line 1020
    invoke-interface {v9}, Lly0;->get()Ljava/lang/Object;

    .line 1021
    .line 1022
    .line 1023
    move-result-object v9

    .line 1024
    check-cast v9, Ly80;

    .line 1025
    .line 1026
    iget-object v10, v0, Lat;->Y:Ljava/lang/Object;

    .line 1027
    .line 1028
    check-cast v10, Lft;

    .line 1029
    .line 1030
    iget-object v10, v10, Lft;->i:Lky0;

    .line 1031
    .line 1032
    invoke-interface {v10}, Lly0;->get()Ljava/lang/Object;

    .line 1033
    .line 1034
    .line 1035
    move-result-object v10

    .line 1036
    check-cast v10, Lx80;

    .line 1037
    .line 1038
    iget-object v11, v0, Lat;->X:Ljava/lang/Object;

    .line 1039
    .line 1040
    check-cast v11, Lgt;

    .line 1041
    .line 1042
    iget-object v11, v11, Lgt;->r:Lky0;

    .line 1043
    .line 1044
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 1045
    .line 1046
    .line 1047
    move-result-object v11

    .line 1048
    check-cast v11, Lu5;

    .line 1049
    .line 1050
    iget-object v12, v0, Lat;->Y:Ljava/lang/Object;

    .line 1051
    .line 1052
    check-cast v12, Lft;

    .line 1053
    .line 1054
    iget-object v13, v12, Lft;->a:Lao;

    .line 1055
    .line 1056
    iget-object v13, v13, Lao;->X:Ljava/lang/Object;

    .line 1057
    .line 1058
    check-cast v13, Ljf;

    .line 1059
    .line 1060
    iget-object v12, v12, Lft;->o:Lky0;

    .line 1061
    .line 1062
    invoke-interface {v12}, Lly0;->get()Ljava/lang/Object;

    .line 1063
    .line 1064
    .line 1065
    move-result-object v12

    .line 1066
    check-cast v12, Lmf;

    .line 1067
    .line 1068
    iget-object v14, v0, Lat;->Y:Ljava/lang/Object;

    .line 1069
    .line 1070
    check-cast v14, Lft;

    .line 1071
    .line 1072
    iget-object v14, v14, Lft;->p:Lky0;

    .line 1073
    .line 1074
    invoke-interface {v14}, Lly0;->get()Ljava/lang/Object;

    .line 1075
    .line 1076
    .line 1077
    move-result-object v14

    .line 1078
    check-cast v14, Lnf;

    .line 1079
    .line 1080
    iget-object v15, v0, Lat;->Y:Ljava/lang/Object;

    .line 1081
    .line 1082
    check-cast v15, Lft;

    .line 1083
    .line 1084
    iget-object v15, v15, Lft;->m:Lky0;

    .line 1085
    .line 1086
    invoke-interface {v15}, Lly0;->get()Ljava/lang/Object;

    .line 1087
    .line 1088
    .line 1089
    move-result-object v15

    .line 1090
    check-cast v15, Lqd0;

    .line 1091
    .line 1092
    move-object/from16 v16, v1

    .line 1093
    .line 1094
    iget-object v1, v0, Lat;->Y:Ljava/lang/Object;

    .line 1095
    .line 1096
    check-cast v1, Lft;

    .line 1097
    .line 1098
    iget-object v1, v1, Lft;->n:Lky0;

    .line 1099
    .line 1100
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1101
    .line 1102
    .line 1103
    move-result-object v1

    .line 1104
    check-cast v1, Lup;

    .line 1105
    .line 1106
    iget-object v0, v0, Lat;->Y:Ljava/lang/Object;

    .line 1107
    .line 1108
    check-cast v0, Lft;

    .line 1109
    .line 1110
    iget-object v0, v0, Lft;->r:Lky0;

    .line 1111
    .line 1112
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1113
    .line 1114
    .line 1115
    move-result-object v0

    .line 1116
    move-object/from16 v17, v0

    .line 1117
    .line 1118
    check-cast v17, Lcp;

    .line 1119
    .line 1120
    move-object/from16 v21, v16

    .line 1121
    .line 1122
    move-object/from16 v16, v1

    .line 1123
    .line 1124
    move-object/from16 v1, v21

    .line 1125
    .line 1126
    move-object/from16 v21, v3

    .line 1127
    .line 1128
    move-object v3, v2

    .line 1129
    move-object/from16 v2, v21

    .line 1130
    .line 1131
    move-object/from16 v21, v13

    .line 1132
    .line 1133
    move-object v13, v12

    .line 1134
    move-object/from16 v12, v21

    .line 1135
    .line 1136
    invoke-direct/range {v1 .. v17}, Llf;-><init>(Lbf;Lcg;Lnd0;Lnd0;Lnc1;Lle1;Lzb;Ly80;Lx80;Lu5;Ljf;Lmf;Lnf;Lqd0;Lup;Lcp;)V

    .line 1137
    .line 1138
    .line 1139
    move-object/from16 v16, v1

    .line 1140
    .line 1141
    move-object/from16 v0, v16

    .line 1142
    .line 1143
    :goto_5
    return-object v0

    .line 1144
    :pswitch_12
    iget-object v1, v0, Lat;->X:Ljava/lang/Object;

    .line 1145
    .line 1146
    check-cast v1, Lgt;

    .line 1147
    .line 1148
    iget-object v6, v0, Lat;->Y:Ljava/lang/Object;

    .line 1149
    .line 1150
    check-cast v6, Let;

    .line 1151
    .line 1152
    iget-object v7, v6, Let;->a:Ljava/lang/Object;

    .line 1153
    .line 1154
    check-cast v7, Lb4;

    .line 1155
    .line 1156
    iget v0, v0, Lat;->W:I

    .line 1157
    .line 1158
    packed-switch v0, :pswitch_data_2

    .line 1159
    .line 1160
    .line 1161
    new-instance v1, Ljava/lang/AssertionError;

    .line 1162
    .line 1163
    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(I)V

    .line 1164
    .line 1165
    .line 1166
    throw v1

    .line 1167
    :pswitch_13
    new-instance v2, Lv2;

    .line 1168
    .line 1169
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 1170
    .line 1171
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1172
    .line 1173
    .line 1174
    move-result-object v0

    .line 1175
    move-object v3, v0

    .line 1176
    check-cast v3, Log1;

    .line 1177
    .line 1178
    iget-object v0, v7, Lb4;->W:Ljava/lang/Object;

    .line 1179
    .line 1180
    move-object v4, v0

    .line 1181
    check-cast v4, Lbf;

    .line 1182
    .line 1183
    iget-object v0, v7, Lb4;->Y:Ljava/lang/Object;

    .line 1184
    .line 1185
    move-object v5, v0

    .line 1186
    check-cast v5, Lnc1;

    .line 1187
    .line 1188
    iget-object v0, v1, Lgt;->n:Lky0;

    .line 1189
    .line 1190
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1191
    .line 1192
    .line 1193
    move-result-object v0

    .line 1194
    move-object v6, v0

    .line 1195
    check-cast v6, Lbd;

    .line 1196
    .line 1197
    iget-object v0, v1, Lgt;->o:Lky0;

    .line 1198
    .line 1199
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1200
    .line 1201
    .line 1202
    move-result-object v0

    .line 1203
    move-object v7, v0

    .line 1204
    check-cast v7, Lwc1;

    .line 1205
    .line 1206
    invoke-direct/range {v2 .. v7}, Lv2;-><init>(Log1;Lbf;Lnc1;Lbd;Lwc1;)V

    .line 1207
    .line 1208
    .line 1209
    goto/16 :goto_6

    .line 1210
    .line 1211
    :pswitch_14
    new-instance v2, Lj3;

    .line 1212
    .line 1213
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 1214
    .line 1215
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1216
    .line 1217
    .line 1218
    move-result-object v0

    .line 1219
    check-cast v0, Log1;

    .line 1220
    .line 1221
    iget-object v1, v7, Lb4;->W:Ljava/lang/Object;

    .line 1222
    .line 1223
    check-cast v1, Lbf;

    .line 1224
    .line 1225
    iget-object v3, v7, Lb4;->Y:Ljava/lang/Object;

    .line 1226
    .line 1227
    check-cast v3, Lnc1;

    .line 1228
    .line 1229
    invoke-direct {v2, v0, v1, v3}, Lj3;-><init>(Log1;Lbf;Lnc1;)V

    .line 1230
    .line 1231
    .line 1232
    goto/16 :goto_6

    .line 1233
    .line 1234
    :pswitch_15
    new-instance v2, Lg3;

    .line 1235
    .line 1236
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 1237
    .line 1238
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1239
    .line 1240
    .line 1241
    move-result-object v0

    .line 1242
    check-cast v0, Log1;

    .line 1243
    .line 1244
    iget-object v1, v7, Lb4;->Y:Ljava/lang/Object;

    .line 1245
    .line 1246
    check-cast v1, Lnc1;

    .line 1247
    .line 1248
    iget-object v3, v7, Lb4;->W:Ljava/lang/Object;

    .line 1249
    .line 1250
    check-cast v3, Lbf;

    .line 1251
    .line 1252
    invoke-direct {v2, v0, v1, v3, v5}, Lg3;-><init>(Log1;Lnc1;Lbf;I)V

    .line 1253
    .line 1254
    .line 1255
    goto/16 :goto_6

    .line 1256
    .line 1257
    :pswitch_16
    new-instance v2, Lf3;

    .line 1258
    .line 1259
    iget-object v0, v7, Lb4;->Y:Ljava/lang/Object;

    .line 1260
    .line 1261
    check-cast v0, Lnc1;

    .line 1262
    .line 1263
    iget-object v1, v1, Lgt;->f:Lky0;

    .line 1264
    .line 1265
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1266
    .line 1267
    .line 1268
    move-result-object v1

    .line 1269
    check-cast v1, Log1;

    .line 1270
    .line 1271
    invoke-direct {v2, v0, v1}, Lf3;-><init>(Lnc1;Log1;)V

    .line 1272
    .line 1273
    .line 1274
    goto/16 :goto_6

    .line 1275
    .line 1276
    :pswitch_17
    new-instance v2, Lg3;

    .line 1277
    .line 1278
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 1279
    .line 1280
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1281
    .line 1282
    .line 1283
    move-result-object v0

    .line 1284
    check-cast v0, Log1;

    .line 1285
    .line 1286
    iget-object v1, v7, Lb4;->Y:Ljava/lang/Object;

    .line 1287
    .line 1288
    check-cast v1, Lnc1;

    .line 1289
    .line 1290
    iget-object v3, v7, Lb4;->W:Ljava/lang/Object;

    .line 1291
    .line 1292
    check-cast v3, Lbf;

    .line 1293
    .line 1294
    invoke-direct {v2, v0, v1, v3, v4}, Lg3;-><init>(Log1;Lnc1;Lbf;I)V

    .line 1295
    .line 1296
    .line 1297
    goto/16 :goto_6

    .line 1298
    .line 1299
    :pswitch_18
    iget-object v0, v6, Let;->g:Ljava/lang/Object;

    .line 1300
    .line 1301
    check-cast v0, Lat;

    .line 1302
    .line 1303
    iget-object v1, v6, Let;->h:Ljava/lang/Object;

    .line 1304
    .line 1305
    check-cast v1, Lat;

    .line 1306
    .line 1307
    iget-object v4, v6, Let;->i:Ljava/lang/Object;

    .line 1308
    .line 1309
    check-cast v4, Lat;

    .line 1310
    .line 1311
    iget-object v8, v6, Let;->j:Ljava/lang/Object;

    .line 1312
    .line 1313
    check-cast v8, Lat;

    .line 1314
    .line 1315
    iget-object v6, v6, Let;->k:Ljava/lang/Object;

    .line 1316
    .line 1317
    check-cast v6, Lat;

    .line 1318
    .line 1319
    iget-object v7, v7, Lb4;->W:Ljava/lang/Object;

    .line 1320
    .line 1321
    check-cast v7, Lbf;

    .line 1322
    .line 1323
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1324
    .line 1325
    .line 1326
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1327
    .line 1328
    .line 1329
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1330
    .line 1331
    .line 1332
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1333
    .line 1334
    .line 1335
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1336
    .line 1337
    .line 1338
    iget v0, v7, Lbf;->h:I

    .line 1339
    .line 1340
    if-ne v0, v3, :cond_6

    .line 1341
    .line 1342
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1343
    .line 1344
    const/16 v1, 0x1f

    .line 1345
    .line 1346
    if-lt v0, v1, :cond_5

    .line 1347
    .line 1348
    invoke-virtual {v6}, Lat;->get()Ljava/lang/Object;

    .line 1349
    .line 1350
    .line 1351
    move-result-object v0

    .line 1352
    move-object v2, v0

    .line 1353
    check-cast v2, Lzj;

    .line 1354
    .line 1355
    goto/16 :goto_6

    .line 1356
    .line 1357
    :cond_5
    const-string v0, "Cannot use Extension sessions below Android S"

    .line 1358
    .line 1359
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1360
    .line 1361
    .line 1362
    goto/16 :goto_6

    .line 1363
    .line 1364
    :cond_6
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1365
    .line 1366
    const/16 v3, 0x1c

    .line 1367
    .line 1368
    if-lt v2, v3, :cond_7

    .line 1369
    .line 1370
    invoke-virtual {v8}, Lat;->get()Ljava/lang/Object;

    .line 1371
    .line 1372
    .line 1373
    move-result-object v0

    .line 1374
    move-object v2, v0

    .line 1375
    check-cast v2, Lzj;

    .line 1376
    .line 1377
    goto/16 :goto_6

    .line 1378
    .line 1379
    :cond_7
    if-ne v0, v5, :cond_8

    .line 1380
    .line 1381
    invoke-virtual {v1}, Lat;->get()Ljava/lang/Object;

    .line 1382
    .line 1383
    .line 1384
    move-result-object v0

    .line 1385
    move-object v2, v0

    .line 1386
    check-cast v2, Lzj;

    .line 1387
    .line 1388
    goto/16 :goto_6

    .line 1389
    .line 1390
    :cond_8
    invoke-virtual {v4}, Lat;->get()Ljava/lang/Object;

    .line 1391
    .line 1392
    .line 1393
    move-result-object v0

    .line 1394
    move-object v2, v0

    .line 1395
    check-cast v2, Lzj;

    .line 1396
    .line 1397
    goto/16 :goto_6

    .line 1398
    .line 1399
    :pswitch_19
    iget-object v0, v1, Lgt;->g:Lky0;

    .line 1400
    .line 1401
    iget-object v2, v1, Lgt;->f:Lky0;

    .line 1402
    .line 1403
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 1404
    .line 1405
    .line 1406
    move-result-object v2

    .line 1407
    check-cast v2, Log1;

    .line 1408
    .line 1409
    iget-object v3, v7, Lb4;->W:Ljava/lang/Object;

    .line 1410
    .line 1411
    check-cast v3, Lbf;

    .line 1412
    .line 1413
    iget-object v1, v1, Lgt;->d:Lky0;

    .line 1414
    .line 1415
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1416
    .line 1417
    .line 1418
    move-result-object v1

    .line 1419
    check-cast v1, Lsi0;

    .line 1420
    .line 1421
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1422
    .line 1423
    .line 1424
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1425
    .line 1426
    .line 1427
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1428
    .line 1429
    .line 1430
    new-instance v4, Lhc;

    .line 1431
    .line 1432
    iget-object v3, v3, Lbf;->a:Ljava/lang/String;

    .line 1433
    .line 1434
    invoke-direct {v4, v0, v2, v3, v1}, Lhc;-><init>(Lly0;Log1;Ljava/lang/String;Lsi0;)V

    .line 1435
    .line 1436
    .line 1437
    move-object v2, v4

    .line 1438
    goto/16 :goto_6

    .line 1439
    .line 1440
    :pswitch_1a
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 1441
    .line 1442
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1443
    .line 1444
    .line 1445
    move-result-object v0

    .line 1446
    check-cast v0, Log1;

    .line 1447
    .line 1448
    iget-object v1, v1, Lgt;->d:Lky0;

    .line 1449
    .line 1450
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1451
    .line 1452
    .line 1453
    move-result-object v1

    .line 1454
    check-cast v1, Lsi0;

    .line 1455
    .line 1456
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1457
    .line 1458
    .line 1459
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1460
    .line 1461
    .line 1462
    new-instance v2, Lod1;

    .line 1463
    .line 1464
    invoke-direct {v2, v1}, Lui0;-><init>(Lsi0;)V

    .line 1465
    .line 1466
    .line 1467
    iget-object v0, v0, Log1;->f:Lr00;

    .line 1468
    .line 1469
    new-instance v1, Lpp;

    .line 1470
    .line 1471
    const-string v3, "CXCP-Camera2Controller"

    .line 1472
    .line 1473
    invoke-direct {v1, v3}, Lpp;-><init>(Ljava/lang/String;)V

    .line 1474
    .line 1475
    .line 1476
    invoke-static {v0, v1}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 1477
    .line 1478
    .line 1479
    move-result-object v0

    .line 1480
    invoke-static {v2, v0}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 1481
    .line 1482
    .line 1483
    move-result-object v0

    .line 1484
    invoke-static {v0}, Lu92;->a(Lkp;)Lwo;

    .line 1485
    .line 1486
    .line 1487
    move-result-object v2

    .line 1488
    goto/16 :goto_6

    .line 1489
    .line 1490
    :pswitch_1b
    new-instance v3, Lzb;

    .line 1491
    .line 1492
    iget-object v0, v6, Let;->c:Ljava/lang/Object;

    .line 1493
    .line 1494
    check-cast v0, Lky0;

    .line 1495
    .line 1496
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1497
    .line 1498
    .line 1499
    move-result-object v0

    .line 1500
    move-object v4, v0

    .line 1501
    check-cast v4, Lup;

    .line 1502
    .line 1503
    iget-object v0, v1, Lgt;->f:Lky0;

    .line 1504
    .line 1505
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1506
    .line 1507
    .line 1508
    move-result-object v0

    .line 1509
    move-object v5, v0

    .line 1510
    check-cast v5, Log1;

    .line 1511
    .line 1512
    iget-object v0, v1, Lgt;->o:Lky0;

    .line 1513
    .line 1514
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1515
    .line 1516
    .line 1517
    move-result-object v0

    .line 1518
    check-cast v0, Lwc1;

    .line 1519
    .line 1520
    iget-object v2, v7, Lb4;->W:Ljava/lang/Object;

    .line 1521
    .line 1522
    check-cast v2, Lbf;

    .line 1523
    .line 1524
    iget-object v8, v7, Lb4;->X:Ljava/lang/Object;

    .line 1525
    .line 1526
    check-cast v8, Lnd0;

    .line 1527
    .line 1528
    iget-object v9, v7, Lb4;->Z:Ljava/lang/Object;

    .line 1529
    .line 1530
    check-cast v9, Lle1;

    .line 1531
    .line 1532
    iget-object v10, v6, Let;->d:Ljava/lang/Object;

    .line 1533
    .line 1534
    check-cast v10, Lky0;

    .line 1535
    .line 1536
    invoke-interface {v10}, Lly0;->get()Ljava/lang/Object;

    .line 1537
    .line 1538
    .line 1539
    move-result-object v10

    .line 1540
    check-cast v10, Lhc;

    .line 1541
    .line 1542
    iget-object v11, v6, Let;->e:Ljava/lang/Object;

    .line 1543
    .line 1544
    check-cast v11, Lky0;

    .line 1545
    .line 1546
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 1547
    .line 1548
    .line 1549
    move-result-object v11

    .line 1550
    check-cast v11, Lzj;

    .line 1551
    .line 1552
    new-instance v12, Le8;

    .line 1553
    .line 1554
    iget-object v6, v6, Let;->b:Ljava/lang/Object;

    .line 1555
    .line 1556
    check-cast v6, Lgt;

    .line 1557
    .line 1558
    iget-object v13, v6, Lgt;->f:Lky0;

    .line 1559
    .line 1560
    invoke-interface {v13}, Lly0;->get()Ljava/lang/Object;

    .line 1561
    .line 1562
    .line 1563
    move-result-object v13

    .line 1564
    check-cast v13, Log1;

    .line 1565
    .line 1566
    iget-object v14, v7, Lb4;->W:Ljava/lang/Object;

    .line 1567
    .line 1568
    check-cast v14, Lbf;

    .line 1569
    .line 1570
    iget-object v15, v7, Lb4;->Y:Ljava/lang/Object;

    .line 1571
    .line 1572
    check-cast v15, Lnc1;

    .line 1573
    .line 1574
    move-object/from16 p0, v0

    .line 1575
    .line 1576
    iget-object v0, v6, Lgt;->p:Lky0;

    .line 1577
    .line 1578
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1579
    .line 1580
    .line 1581
    move-result-object v0

    .line 1582
    check-cast v0, Ldd;

    .line 1583
    .line 1584
    iget-object v6, v6, Lgt;->o:Lky0;

    .line 1585
    .line 1586
    invoke-interface {v6}, Lly0;->get()Ljava/lang/Object;

    .line 1587
    .line 1588
    .line 1589
    move-result-object v6

    .line 1590
    check-cast v6, Lwc1;

    .line 1591
    .line 1592
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1593
    .line 1594
    .line 1595
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1596
    .line 1597
    .line 1598
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1599
    .line 1600
    .line 1601
    invoke-direct {v12}, Ljava/lang/Object;-><init>()V

    .line 1602
    .line 1603
    .line 1604
    iput-object v13, v12, Le8;->V:Ljava/lang/Object;

    .line 1605
    .line 1606
    iput-object v14, v12, Le8;->W:Ljava/lang/Object;

    .line 1607
    .line 1608
    iput-object v15, v12, Le8;->X:Ljava/lang/Object;

    .line 1609
    .line 1610
    iput-object v0, v12, Le8;->Y:Ljava/lang/Object;

    .line 1611
    .line 1612
    iput-object v6, v12, Le8;->Z:Ljava/lang/Object;

    .line 1613
    .line 1614
    iget-object v0, v1, Lgt;->u:Lky0;

    .line 1615
    .line 1616
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1617
    .line 1618
    .line 1619
    move-result-object v0

    .line 1620
    move-object v13, v0

    .line 1621
    check-cast v13, Lbz0;

    .line 1622
    .line 1623
    iget-object v0, v1, Lgt;->z:Lky0;

    .line 1624
    .line 1625
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1626
    .line 1627
    .line 1628
    move-result-object v0

    .line 1629
    move-object v14, v0

    .line 1630
    check-cast v14, Lgi;

    .line 1631
    .line 1632
    iget-object v0, v1, Lgt;->p:Lky0;

    .line 1633
    .line 1634
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1635
    .line 1636
    .line 1637
    move-result-object v0

    .line 1638
    move-object v15, v0

    .line 1639
    check-cast v15, Ldd;

    .line 1640
    .line 1641
    iget-object v0, v1, Lgt;->m:Lky0;

    .line 1642
    .line 1643
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1644
    .line 1645
    .line 1646
    move-result-object v0

    .line 1647
    move-object/from16 v16, v0

    .line 1648
    .line 1649
    check-cast v16, Lff1;

    .line 1650
    .line 1651
    iget-object v0, v7, Lb4;->V:Ljava/lang/Object;

    .line 1652
    .line 1653
    move-object/from16 v17, v0

    .line 1654
    .line 1655
    check-cast v17, Ljf;

    .line 1656
    .line 1657
    iget-object v0, v7, Lb4;->a0:Ljava/lang/Object;

    .line 1658
    .line 1659
    move-object/from16 v18, v0

    .line 1660
    .line 1661
    check-cast v18, Lmb;

    .line 1662
    .line 1663
    iget-object v0, v7, Lb4;->Y:Ljava/lang/Object;

    .line 1664
    .line 1665
    move-object/from16 v19, v0

    .line 1666
    .line 1667
    check-cast v19, Lnc1;

    .line 1668
    .line 1669
    iget-object v0, v1, Lgt;->A:Lky0;

    .line 1670
    .line 1671
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1672
    .line 1673
    .line 1674
    move-result-object v0

    .line 1675
    move-object/from16 v20, v0

    .line 1676
    .line 1677
    check-cast v20, Lgo;

    .line 1678
    .line 1679
    move-object/from16 v6, p0

    .line 1680
    .line 1681
    move-object v7, v2

    .line 1682
    invoke-direct/range {v3 .. v20}, Lzb;-><init>(Lup;Log1;Lwc1;Lbf;Lnd0;Lle1;Lhc;Lzj;Le8;Lbz0;Lgi;Ldd;Lff1;Ljf;Lmb;Lnc1;Lgo;)V

    .line 1683
    .line 1684
    .line 1685
    move-object v2, v3

    .line 1686
    :goto_6
    return-object v2

    .line 1687
    :pswitch_1c
    iget-object v1, v0, Lat;->X:Ljava/lang/Object;

    .line 1688
    .line 1689
    check-cast v1, Lzs;

    .line 1690
    .line 1691
    iget-object v3, v0, Lat;->Y:Ljava/lang/Object;

    .line 1692
    .line 1693
    check-cast v3, Lbt;

    .line 1694
    .line 1695
    iget v0, v0, Lat;->W:I

    .line 1696
    .line 1697
    packed-switch v0, :pswitch_data_3

    .line 1698
    .line 1699
    .line 1700
    new-instance v1, Ljava/lang/AssertionError;

    .line 1701
    .line 1702
    invoke-direct {v1, v0}, Ljava/lang/AssertionError;-><init>(I)V

    .line 1703
    .line 1704
    .line 1705
    throw v1

    .line 1706
    :pswitch_1d
    new-instance v2, Lhe;

    .line 1707
    .line 1708
    iget-object v0, v3, Lbt;->e:Lky0;

    .line 1709
    .line 1710
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1711
    .line 1712
    .line 1713
    move-result-object v0

    .line 1714
    check-cast v0, Lig;

    .line 1715
    .line 1716
    iget-object v1, v3, Lbt;->p:Lky0;

    .line 1717
    .line 1718
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1719
    .line 1720
    .line 1721
    move-result-object v1

    .line 1722
    move-object v4, v1

    .line 1723
    check-cast v4, La00;

    .line 1724
    .line 1725
    iget-object v1, v3, Lbt;->r:Lky0;

    .line 1726
    .line 1727
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1728
    .line 1729
    .line 1730
    move-result-object v1

    .line 1731
    move-object v5, v1

    .line 1732
    check-cast v5, Lo30;

    .line 1733
    .line 1734
    iget-object v1, v3, Lbt;->s:Lky0;

    .line 1735
    .line 1736
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1737
    .line 1738
    .line 1739
    move-result-object v1

    .line 1740
    move-object v6, v1

    .line 1741
    check-cast v6, Ly60;

    .line 1742
    .line 1743
    iget-object v1, v3, Lbt;->t:Lky0;

    .line 1744
    .line 1745
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1746
    .line 1747
    .line 1748
    move-result-object v1

    .line 1749
    move-object v7, v1

    .line 1750
    check-cast v7, Lbc1;

    .line 1751
    .line 1752
    iget-object v1, v3, Lbt;->q:Lky0;

    .line 1753
    .line 1754
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1755
    .line 1756
    .line 1757
    move-result-object v1

    .line 1758
    move-object v8, v1

    .line 1759
    check-cast v8, Lfh1;

    .line 1760
    .line 1761
    iget-object v1, v3, Lbt;->n:Lky0;

    .line 1762
    .line 1763
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1764
    .line 1765
    .line 1766
    move-result-object v1

    .line 1767
    move-object v9, v1

    .line 1768
    check-cast v9, Lko0;

    .line 1769
    .line 1770
    iget-object v1, v3, Lbt;->v:Lky0;

    .line 1771
    .line 1772
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1773
    .line 1774
    .line 1775
    move-result-object v1

    .line 1776
    move-object v10, v1

    .line 1777
    check-cast v10, Lmo1;

    .line 1778
    .line 1779
    iget-object v1, v3, Lbt;->f:Lky0;

    .line 1780
    .line 1781
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1782
    .line 1783
    .line 1784
    move-result-object v1

    .line 1785
    move-object v11, v1

    .line 1786
    check-cast v11, Lqo1;

    .line 1787
    .line 1788
    iget-object v1, v3, Lbt;->x:Lky0;

    .line 1789
    .line 1790
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1791
    .line 1792
    .line 1793
    move-result-object v1

    .line 1794
    move-object v12, v1

    .line 1795
    check-cast v12, Lsb;

    .line 1796
    .line 1797
    iget-object v1, v3, Lbt;->H:Lky0;

    .line 1798
    .line 1799
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1800
    .line 1801
    .line 1802
    move-result-object v1

    .line 1803
    move-object v13, v1

    .line 1804
    check-cast v13, Lik1;

    .line 1805
    .line 1806
    iget-object v1, v3, Lbt;->k:Lky0;

    .line 1807
    .line 1808
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1809
    .line 1810
    .line 1811
    move-result-object v1

    .line 1812
    move-object v14, v1

    .line 1813
    check-cast v14, Lnk1;

    .line 1814
    .line 1815
    iget-object v1, v3, Lbt;->u:Lky0;

    .line 1816
    .line 1817
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1818
    .line 1819
    .line 1820
    move-result-object v1

    .line 1821
    move-object v15, v1

    .line 1822
    check-cast v15, Lol1;

    .line 1823
    .line 1824
    move-object v3, v0

    .line 1825
    invoke-direct/range {v2 .. v15}, Lhe;-><init>(Lig;La00;Lo30;Ly60;Lbc1;Lfh1;Lko0;Lmo1;Lqo1;Lsb;Lik1;Lnk1;Lol1;)V

    .line 1826
    .line 1827
    .line 1828
    goto/16 :goto_10

    .line 1829
    .line 1830
    :pswitch_1e
    new-instance v0, Lhf;

    .line 1831
    .line 1832
    iget-object v2, v3, Lbt;->B:Lky0;

    .line 1833
    .line 1834
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 1835
    .line 1836
    .line 1837
    move-result-object v2

    .line 1838
    move-object v4, v2

    .line 1839
    check-cast v4, Lpd;

    .line 1840
    .line 1841
    iget-object v2, v3, Lbt;->m:Lky0;

    .line 1842
    .line 1843
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 1844
    .line 1845
    .line 1846
    move-result-object v2

    .line 1847
    move-object v5, v2

    .line 1848
    check-cast v5, Lxm;

    .line 1849
    .line 1850
    iget-object v6, v3, Lbt;->a:Lz60;

    .line 1851
    .line 1852
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1853
    .line 1854
    .line 1855
    iget-object v2, v3, Lbt;->j:Lky0;

    .line 1856
    .line 1857
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 1858
    .line 1859
    .line 1860
    move-result-object v2

    .line 1861
    move-object v7, v2

    .line 1862
    check-cast v7, Lbh;

    .line 1863
    .line 1864
    iget-object v2, v3, Lbt;->f:Lky0;

    .line 1865
    .line 1866
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 1867
    .line 1868
    .line 1869
    move-result-object v2

    .line 1870
    move-object v8, v2

    .line 1871
    check-cast v8, Lqo1;

    .line 1872
    .line 1873
    invoke-virtual {v3}, Lbt;->a()Ltf1;

    .line 1874
    .line 1875
    .line 1876
    move-result-object v9

    .line 1877
    iget-object v2, v3, Lbt;->d:Lky0;

    .line 1878
    .line 1879
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 1880
    .line 1881
    .line 1882
    move-result-object v2

    .line 1883
    move-object v10, v2

    .line 1884
    check-cast v10, Lcg;

    .line 1885
    .line 1886
    iget-object v1, v1, Lzs;->a:Lb4;

    .line 1887
    .line 1888
    iget-object v2, v1, Lb4;->a0:Ljava/lang/Object;

    .line 1889
    .line 1890
    move-object v11, v2

    .line 1891
    check-cast v11, Lbj;

    .line 1892
    .line 1893
    iget-object v1, v1, Lb4;->Y:Ljava/lang/Object;

    .line 1894
    .line 1895
    move-object v12, v1

    .line 1896
    check-cast v12, Lao;

    .line 1897
    .line 1898
    move-object v3, v0

    .line 1899
    invoke-direct/range {v3 .. v12}, Lhf;-><init>(Lpd;Lxm;Lz60;Lbh;Lqo1;Ltf1;Lcg;Lbj;Lao;)V

    .line 1900
    .line 1901
    .line 1902
    :goto_7
    move-object v2, v3

    .line 1903
    goto/16 :goto_10

    .line 1904
    .line 1905
    :pswitch_1f
    new-instance v2, Lxh0;

    .line 1906
    .line 1907
    invoke-virtual {v1}, Lzs;->a()Lre;

    .line 1908
    .line 1909
    .line 1910
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 1911
    .line 1912
    .line 1913
    goto/16 :goto_10

    .line 1914
    .line 1915
    :pswitch_20
    iget-object v0, v3, Lbt;->a:Lz60;

    .line 1916
    .line 1917
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1918
    .line 1919
    .line 1920
    iget-object v2, v0, Lz60;->b:Ljava/lang/String;

    .line 1921
    .line 1922
    invoke-static {v2}, Lmg2;->a(Ljava/lang/Object;)V

    .line 1923
    .line 1924
    .line 1925
    goto/16 :goto_10

    .line 1926
    .line 1927
    :pswitch_21
    iget-object v0, v3, Lbt;->C:Lky0;

    .line 1928
    .line 1929
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1930
    .line 1931
    .line 1932
    move-result-object v0

    .line 1933
    check-cast v0, Ljava/lang/String;

    .line 1934
    .line 1935
    iget-object v1, v3, Lbt;->j:Lky0;

    .line 1936
    .line 1937
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1938
    .line 1939
    .line 1940
    move-result-object v1

    .line 1941
    check-cast v1, Lbh;

    .line 1942
    .line 1943
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1944
    .line 1945
    .line 1946
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1947
    .line 1948
    .line 1949
    new-instance v2, Lrz;

    .line 1950
    .line 1951
    invoke-virtual {v1}, Lbh;->a()Lrz0;

    .line 1952
    .line 1953
    .line 1954
    move-result-object v1

    .line 1955
    invoke-direct {v2, v0, v1}, Lrz;-><init>(Ljava/lang/String;Lrz0;)V

    .line 1956
    .line 1957
    .line 1958
    goto/16 :goto_10

    .line 1959
    .line 1960
    :pswitch_22
    new-instance v2, Lpd;

    .line 1961
    .line 1962
    invoke-direct {v2}, Lpd;-><init>()V

    .line 1963
    .line 1964
    .line 1965
    goto/16 :goto_10

    .line 1966
    .line 1967
    :pswitch_23
    new-instance v2, Lke;

    .line 1968
    .line 1969
    iget-object v0, v3, Lbt;->v:Lky0;

    .line 1970
    .line 1971
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 1972
    .line 1973
    .line 1974
    move-result-object v0

    .line 1975
    check-cast v0, Lmo1;

    .line 1976
    .line 1977
    iget-object v1, v3, Lbt;->p:Lky0;

    .line 1978
    .line 1979
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 1980
    .line 1981
    .line 1982
    move-result-object v1

    .line 1983
    check-cast v1, La00;

    .line 1984
    .line 1985
    iget-object v4, v3, Lbt;->q:Lky0;

    .line 1986
    .line 1987
    invoke-interface {v4}, Lly0;->get()Ljava/lang/Object;

    .line 1988
    .line 1989
    .line 1990
    move-result-object v4

    .line 1991
    check-cast v4, Lfh1;

    .line 1992
    .line 1993
    iget-object v3, v3, Lbt;->n:Lky0;

    .line 1994
    .line 1995
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 1996
    .line 1997
    .line 1998
    move-result-object v3

    .line 1999
    check-cast v3, Lko0;

    .line 2000
    .line 2001
    invoke-direct {v2, v0, v1, v4, v3}, Lke;-><init>(Lmo1;La00;Lfh1;Lko0;)V

    .line 2002
    .line 2003
    .line 2004
    goto/16 :goto_10

    .line 2005
    .line 2006
    :pswitch_24
    new-instance v5, Lsf;

    .line 2007
    .line 2008
    iget-object v0, v3, Lbt;->e:Lky0;

    .line 2009
    .line 2010
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2011
    .line 2012
    .line 2013
    move-result-object v0

    .line 2014
    move-object v6, v0

    .line 2015
    check-cast v6, Lig;

    .line 2016
    .line 2017
    iget-object v7, v3, Lbt;->a:Lz60;

    .line 2018
    .line 2019
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2020
    .line 2021
    .line 2022
    iget-object v0, v3, Lbt;->y:Lky0;

    .line 2023
    .line 2024
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2025
    .line 2026
    .line 2027
    move-result-object v0

    .line 2028
    move-object v8, v0

    .line 2029
    check-cast v8, Lkh;

    .line 2030
    .line 2031
    iget-object v0, v3, Lbt;->A:Lky0;

    .line 2032
    .line 2033
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2034
    .line 2035
    .line 2036
    move-result-object v0

    .line 2037
    move-object v9, v0

    .line 2038
    check-cast v9, Lke;

    .line 2039
    .line 2040
    iget-object v0, v3, Lbt;->B:Lky0;

    .line 2041
    .line 2042
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2043
    .line 2044
    .line 2045
    move-result-object v0

    .line 2046
    move-object v10, v0

    .line 2047
    check-cast v10, Lpd;

    .line 2048
    .line 2049
    iget-object v0, v3, Lbt;->s:Lky0;

    .line 2050
    .line 2051
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2052
    .line 2053
    .line 2054
    move-result-object v0

    .line 2055
    move-object v11, v0

    .line 2056
    check-cast v11, Ly60;

    .line 2057
    .line 2058
    iget-object v0, v3, Lbt;->j:Lky0;

    .line 2059
    .line 2060
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2061
    .line 2062
    .line 2063
    move-result-object v0

    .line 2064
    move-object v12, v0

    .line 2065
    check-cast v12, Lbh;

    .line 2066
    .line 2067
    iget-object v0, v3, Lbt;->D:Lky0;

    .line 2068
    .line 2069
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2070
    .line 2071
    .line 2072
    move-result-object v0

    .line 2073
    move-object v13, v0

    .line 2074
    check-cast v13, Lpz;

    .line 2075
    .line 2076
    iget-object v0, v3, Lbt;->i:Lky0;

    .line 2077
    .line 2078
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2079
    .line 2080
    .line 2081
    move-result-object v0

    .line 2082
    move-object v14, v0

    .line 2083
    check-cast v14, Lhc1;

    .line 2084
    .line 2085
    iget-object v0, v3, Lbt;->E:Lky0;

    .line 2086
    .line 2087
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2088
    .line 2089
    .line 2090
    move-result-object v0

    .line 2091
    move-object v15, v0

    .line 2092
    check-cast v15, Lxh0;

    .line 2093
    .line 2094
    iget-object v0, v3, Lbt;->b:Ldk0;

    .line 2095
    .line 2096
    move-object/from16 v16, v0

    .line 2097
    .line 2098
    invoke-direct/range {v5 .. v16}, Lsf;-><init>(Lig;Lz60;Lkh;Lke;Lpd;Ly60;Lbh;Lpz;Lhc1;Lxh0;Ldk0;)V

    .line 2099
    .line 2100
    .line 2101
    move-object v2, v5

    .line 2102
    goto/16 :goto_10

    .line 2103
    .line 2104
    :pswitch_25
    new-instance v2, Lkh;

    .line 2105
    .line 2106
    invoke-direct {v2}, Lkh;-><init>()V

    .line 2107
    .line 2108
    .line 2109
    goto/16 :goto_10

    .line 2110
    .line 2111
    :pswitch_26
    new-instance v2, Ltb;

    .line 2112
    .line 2113
    invoke-direct {v2}, Ltb;-><init>()V

    .line 2114
    .line 2115
    .line 2116
    goto/16 :goto_10

    .line 2117
    .line 2118
    :pswitch_27
    iget-object v0, v3, Lbt;->w:Lky0;

    .line 2119
    .line 2120
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2121
    .line 2122
    .line 2123
    move-result-object v0

    .line 2124
    check-cast v0, Ltb;

    .line 2125
    .line 2126
    iget-object v1, v3, Lbt;->k:Lky0;

    .line 2127
    .line 2128
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2129
    .line 2130
    .line 2131
    move-result-object v1

    .line 2132
    check-cast v1, Lnk1;

    .line 2133
    .line 2134
    iget-object v2, v3, Lbt;->m:Lky0;

    .line 2135
    .line 2136
    invoke-interface {v2}, Lly0;->get()Ljava/lang/Object;

    .line 2137
    .line 2138
    .line 2139
    move-result-object v2

    .line 2140
    check-cast v2, Lxm;

    .line 2141
    .line 2142
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2143
    .line 2144
    .line 2145
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2146
    .line 2147
    .line 2148
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2149
    .line 2150
    .line 2151
    new-instance v3, Lsb;

    .line 2152
    .line 2153
    invoke-direct {v3, v0, v1, v2}, Lsb;-><init>(Ltb;Lnk1;Lxm;)V

    .line 2154
    .line 2155
    .line 2156
    goto/16 :goto_7

    .line 2157
    .line 2158
    :pswitch_28
    new-instance v2, Lmo1;

    .line 2159
    .line 2160
    invoke-virtual {v3}, Lbt;->b()Lko1;

    .line 2161
    .line 2162
    .line 2163
    move-result-object v0

    .line 2164
    invoke-direct {v2, v0}, Lmo1;-><init>(Lko1;)V

    .line 2165
    .line 2166
    .line 2167
    goto/16 :goto_10

    .line 2168
    .line 2169
    :pswitch_29
    new-instance v2, Lol1;

    .line 2170
    .line 2171
    invoke-direct {v2}, Lol1;-><init>()V

    .line 2172
    .line 2173
    .line 2174
    goto/16 :goto_10

    .line 2175
    .line 2176
    :pswitch_2a
    new-instance v2, Lbc1;

    .line 2177
    .line 2178
    iget-object v0, v3, Lbt;->r:Lky0;

    .line 2179
    .line 2180
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2181
    .line 2182
    .line 2183
    move-result-object v0

    .line 2184
    check-cast v0, Lo30;

    .line 2185
    .line 2186
    iget-object v1, v3, Lbt;->k:Lky0;

    .line 2187
    .line 2188
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2189
    .line 2190
    .line 2191
    move-result-object v1

    .line 2192
    check-cast v1, Lnk1;

    .line 2193
    .line 2194
    invoke-direct {v2, v0, v1}, Lbc1;-><init>(Lo30;Lnk1;)V

    .line 2195
    .line 2196
    .line 2197
    goto/16 :goto_10

    .line 2198
    .line 2199
    :pswitch_2b
    new-instance v0, Ly60;

    .line 2200
    .line 2201
    iget-object v1, v3, Lbt;->e:Lky0;

    .line 2202
    .line 2203
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2204
    .line 2205
    .line 2206
    move-result-object v1

    .line 2207
    move-object v4, v1

    .line 2208
    check-cast v4, Lig;

    .line 2209
    .line 2210
    iget-object v1, v3, Lbt;->j:Lky0;

    .line 2211
    .line 2212
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2213
    .line 2214
    .line 2215
    move-result-object v1

    .line 2216
    check-cast v1, Lbh;

    .line 2217
    .line 2218
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2219
    .line 2220
    .line 2221
    invoke-virtual {v1}, Lbh;->a()Lrz0;

    .line 2222
    .line 2223
    .line 2224
    move-result-object v1

    .line 2225
    const-class v2, Landroidx/camera/camera2/compat/quirk/AfRegionFlipHorizontallyQuirk;

    .line 2226
    .line 2227
    invoke-virtual {v1, v2}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 2228
    .line 2229
    .line 2230
    move-result v1

    .line 2231
    if-eqz v1, :cond_9

    .line 2232
    .line 2233
    sget-object v1, Lbj2;->e0:Lbj2;

    .line 2234
    .line 2235
    :goto_8
    move-object v5, v1

    .line 2236
    goto :goto_9

    .line 2237
    :cond_9
    sget-object v1, Lbj2;->g0:Lbj2;

    .line 2238
    .line 2239
    goto :goto_8

    .line 2240
    :goto_9
    iget-object v1, v3, Lbt;->l:Lky0;

    .line 2241
    .line 2242
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2243
    .line 2244
    .line 2245
    move-result-object v1

    .line 2246
    move-object v6, v1

    .line 2247
    check-cast v6, Lpb1;

    .line 2248
    .line 2249
    iget-object v1, v3, Lbt;->k:Lky0;

    .line 2250
    .line 2251
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2252
    .line 2253
    .line 2254
    move-result-object v1

    .line 2255
    move-object v7, v1

    .line 2256
    check-cast v7, Lnk1;

    .line 2257
    .line 2258
    invoke-virtual {v3}, Lbt;->b()Lko1;

    .line 2259
    .line 2260
    .line 2261
    move-result-object v8

    .line 2262
    move-object v3, v0

    .line 2263
    invoke-direct/range {v3 .. v8}, Ly60;-><init>(Lig;Lbj2;Lpb1;Lnk1;Lko1;)V

    .line 2264
    .line 2265
    .line 2266
    goto/16 :goto_7

    .line 2267
    .line 2268
    :pswitch_2c
    new-instance v2, Lfh1;

    .line 2269
    .line 2270
    iget-object v0, v3, Lbt;->e:Lky0;

    .line 2271
    .line 2272
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2273
    .line 2274
    .line 2275
    move-result-object v0

    .line 2276
    check-cast v0, Lig;

    .line 2277
    .line 2278
    iget-object v1, v3, Lbt;->l:Lky0;

    .line 2279
    .line 2280
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2281
    .line 2282
    .line 2283
    move-result-object v1

    .line 2284
    check-cast v1, Lpb1;

    .line 2285
    .line 2286
    iget-object v3, v3, Lbt;->k:Lky0;

    .line 2287
    .line 2288
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 2289
    .line 2290
    .line 2291
    move-result-object v3

    .line 2292
    check-cast v3, Lnk1;

    .line 2293
    .line 2294
    invoke-direct {v2, v0, v1, v3}, Lfh1;-><init>(Lig;Lpb1;Lnk1;)V

    .line 2295
    .line 2296
    .line 2297
    goto/16 :goto_10

    .line 2298
    .line 2299
    :pswitch_2d
    new-instance v4, Lo30;

    .line 2300
    .line 2301
    iget-object v0, v3, Lbt;->e:Lky0;

    .line 2302
    .line 2303
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2304
    .line 2305
    .line 2306
    move-result-object v0

    .line 2307
    move-object v5, v0

    .line 2308
    check-cast v5, Lig;

    .line 2309
    .line 2310
    iget-object v0, v3, Lbt;->l:Lky0;

    .line 2311
    .line 2312
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2313
    .line 2314
    .line 2315
    move-result-object v0

    .line 2316
    move-object v6, v0

    .line 2317
    check-cast v6, Lpb1;

    .line 2318
    .line 2319
    iget-object v0, v3, Lbt;->k:Lky0;

    .line 2320
    .line 2321
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2322
    .line 2323
    .line 2324
    move-result-object v0

    .line 2325
    move-object v7, v0

    .line 2326
    check-cast v7, Lnk1;

    .line 2327
    .line 2328
    iget-object v0, v3, Lbt;->q:Lky0;

    .line 2329
    .line 2330
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2331
    .line 2332
    .line 2333
    move-result-object v0

    .line 2334
    move-object v8, v0

    .line 2335
    check-cast v8, Lfh1;

    .line 2336
    .line 2337
    iget-object v0, v3, Lbt;->j:Lky0;

    .line 2338
    .line 2339
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2340
    .line 2341
    .line 2342
    move-result-object v0

    .line 2343
    check-cast v0, Lbh;

    .line 2344
    .line 2345
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2346
    .line 2347
    .line 2348
    invoke-virtual {v0}, Lbh;->a()Lrz0;

    .line 2349
    .line 2350
    .line 2351
    move-result-object v0

    .line 2352
    const-class v1, Landroidx/camera/camera2/compat/quirk/TorchFlashRequiredFor3aUpdateQuirk;

    .line 2353
    .line 2354
    invoke-virtual {v0, v1}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 2355
    .line 2356
    .line 2357
    move-result v0

    .line 2358
    if-eqz v0, :cond_a

    .line 2359
    .line 2360
    sget-object v0, Lbj2;->k0:Lbj2;

    .line 2361
    .line 2362
    :goto_a
    move-object v9, v0

    .line 2363
    goto :goto_b

    .line 2364
    :cond_a
    sget-object v0, Lbj2;->h0:Lbj2;

    .line 2365
    .line 2366
    goto :goto_a

    .line 2367
    :goto_b
    invoke-direct/range {v4 .. v9}, Lo30;-><init>(Lig;Lpb1;Lnk1;Lfh1;Lbj2;)V

    .line 2368
    .line 2369
    .line 2370
    :goto_c
    move-object v2, v4

    .line 2371
    goto/16 :goto_10

    .line 2372
    .line 2373
    :pswitch_2e
    new-instance v2, Lc00;

    .line 2374
    .line 2375
    iget-object v0, v3, Lbt;->e:Lky0;

    .line 2376
    .line 2377
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2378
    .line 2379
    .line 2380
    move-result-object v0

    .line 2381
    check-cast v0, Lig;

    .line 2382
    .line 2383
    iget-object v1, v3, Lbt;->k:Lky0;

    .line 2384
    .line 2385
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2386
    .line 2387
    .line 2388
    move-result-object v1

    .line 2389
    check-cast v1, Lnk1;

    .line 2390
    .line 2391
    iget-object v3, v3, Lbt;->m:Lky0;

    .line 2392
    .line 2393
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 2394
    .line 2395
    .line 2396
    move-result-object v3

    .line 2397
    check-cast v3, Lxm;

    .line 2398
    .line 2399
    invoke-direct {v2, v0, v1, v3}, Lc00;-><init>(Lig;Lnk1;Lxm;)V

    .line 2400
    .line 2401
    .line 2402
    goto/16 :goto_10

    .line 2403
    .line 2404
    :pswitch_2f
    new-instance v2, La00;

    .line 2405
    .line 2406
    iget-object v0, v3, Lbt;->o:Lky0;

    .line 2407
    .line 2408
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2409
    .line 2410
    .line 2411
    move-result-object v0

    .line 2412
    check-cast v0, Lc00;

    .line 2413
    .line 2414
    invoke-direct {v2, v0}, La00;-><init>(Lc00;)V

    .line 2415
    .line 2416
    .line 2417
    goto/16 :goto_10

    .line 2418
    .line 2419
    :pswitch_30
    new-instance v2, Lxm;

    .line 2420
    .line 2421
    invoke-direct {v2}, Lxm;-><init>()V

    .line 2422
    .line 2423
    .line 2424
    goto/16 :goto_10

    .line 2425
    .line 2426
    :pswitch_31
    iget-object v0, v3, Lbt;->a:Lz60;

    .line 2427
    .line 2428
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2429
    .line 2430
    .line 2431
    iget-object v1, v1, Lzs;->a:Lb4;

    .line 2432
    .line 2433
    iget-object v1, v1, Lb4;->W:Ljava/lang/Object;

    .line 2434
    .line 2435
    check-cast v1, Lc7;

    .line 2436
    .line 2437
    iget-object v1, v1, Lc7;->a:Ljava/util/concurrent/Executor;

    .line 2438
    .line 2439
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2440
    .line 2441
    .line 2442
    new-instance v2, Lr00;

    .line 2443
    .line 2444
    invoke-direct {v2, v1}, Lr00;-><init>(Ljava/util/concurrent/Executor;)V

    .line 2445
    .line 2446
    .line 2447
    invoke-static {}, Lfh2;->a()Lod1;

    .line 2448
    .line 2449
    .line 2450
    move-result-object v3

    .line 2451
    invoke-static {v3, v2}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 2452
    .line 2453
    .line 2454
    move-result-object v3

    .line 2455
    new-instance v4, Lpp;

    .line 2456
    .line 2457
    new-instance v5, Ljava/lang/StringBuilder;

    .line 2458
    .line 2459
    const-string v6, "CXCP-UseCase-"

    .line 2460
    .line 2461
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2462
    .line 2463
    .line 2464
    iget-object v0, v0, Lz60;->b:Ljava/lang/String;

    .line 2465
    .line 2466
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2467
    .line 2468
    .line 2469
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 2470
    .line 2471
    .line 2472
    move-result-object v0

    .line 2473
    invoke-direct {v4, v0}, Lpp;-><init>(Ljava/lang/String;)V

    .line 2474
    .line 2475
    .line 2476
    invoke-interface {v3, v4}, Lkp;->l(Lkp;)Lkp;

    .line 2477
    .line 2478
    .line 2479
    move-result-object v0

    .line 2480
    invoke-static {v0}, Lu92;->a(Lkp;)Lwo;

    .line 2481
    .line 2482
    .line 2483
    move-result-object v0

    .line 2484
    new-instance v3, Lnk1;

    .line 2485
    .line 2486
    invoke-direct {v3, v0, v1, v2}, Lnk1;-><init>(Lwo;Ljava/util/concurrent/Executor;Lr00;)V

    .line 2487
    .line 2488
    .line 2489
    goto/16 :goto_7

    .line 2490
    .line 2491
    :pswitch_32
    new-instance v2, Lru0;

    .line 2492
    .line 2493
    iget-object v0, v3, Lbt;->d:Lky0;

    .line 2494
    .line 2495
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2496
    .line 2497
    .line 2498
    move-result-object v0

    .line 2499
    check-cast v0, Lcg;

    .line 2500
    .line 2501
    iget-object v1, v3, Lbt;->g:Lky0;

    .line 2502
    .line 2503
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2504
    .line 2505
    .line 2506
    move-result-object v1

    .line 2507
    check-cast v1, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 2508
    .line 2509
    invoke-direct {v2, v0}, Lru0;-><init>(Lcg;)V

    .line 2510
    .line 2511
    .line 2512
    goto/16 :goto_10

    .line 2513
    .line 2514
    :pswitch_33
    iget-object v0, v3, Lbt;->d:Lky0;

    .line 2515
    .line 2516
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2517
    .line 2518
    .line 2519
    move-result-object v0

    .line 2520
    check-cast v0, Lcg;

    .line 2521
    .line 2522
    if-eqz v0, :cond_f

    .line 2523
    .line 2524
    sget-object v1, Landroid/hardware/camera2/CameraCharacteristics;->SCALER_STREAM_CONFIGURATION_MAP:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 2525
    .line 2526
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2527
    .line 2528
    .line 2529
    check-cast v0, Lfc;

    .line 2530
    .line 2531
    invoke-virtual {v0, v1}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 2532
    .line 2533
    .line 2534
    move-result-object v0

    .line 2535
    move-object v2, v0

    .line 2536
    check-cast v2, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 2537
    .line 2538
    goto/16 :goto_10

    .line 2539
    .line 2540
    :pswitch_34
    new-instance v2, Lhc1;

    .line 2541
    .line 2542
    iget-object v0, v3, Lbt;->g:Lky0;

    .line 2543
    .line 2544
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2545
    .line 2546
    .line 2547
    move-result-object v0

    .line 2548
    check-cast v0, Landroid/hardware/camera2/params/StreamConfigurationMap;

    .line 2549
    .line 2550
    iget-object v1, v3, Lbt;->h:Lky0;

    .line 2551
    .line 2552
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2553
    .line 2554
    .line 2555
    move-result-object v1

    .line 2556
    check-cast v1, Lru0;

    .line 2557
    .line 2558
    invoke-direct {v2, v0, v1}, Lhc1;-><init>(Landroid/hardware/camera2/params/StreamConfigurationMap;Lru0;)V

    .line 2559
    .line 2560
    .line 2561
    goto/16 :goto_10

    .line 2562
    .line 2563
    :pswitch_35
    new-instance v2, Lbh;

    .line 2564
    .line 2565
    iget-object v0, v3, Lbt;->d:Lky0;

    .line 2566
    .line 2567
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2568
    .line 2569
    .line 2570
    move-result-object v0

    .line 2571
    check-cast v0, Lcg;

    .line 2572
    .line 2573
    iget-object v1, v3, Lbt;->i:Lky0;

    .line 2574
    .line 2575
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2576
    .line 2577
    .line 2578
    move-result-object v1

    .line 2579
    check-cast v1, Lhc1;

    .line 2580
    .line 2581
    invoke-direct {v2, v0, v1}, Lbh;-><init>(Lcg;Lhc1;)V

    .line 2582
    .line 2583
    .line 2584
    goto/16 :goto_10

    .line 2585
    .line 2586
    :pswitch_36
    new-instance v2, Lpb1;

    .line 2587
    .line 2588
    iget-object v0, v3, Lbt;->e:Lky0;

    .line 2589
    .line 2590
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2591
    .line 2592
    .line 2593
    move-result-object v0

    .line 2594
    check-cast v0, Lig;

    .line 2595
    .line 2596
    iget-object v1, v3, Lbt;->j:Lky0;

    .line 2597
    .line 2598
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2599
    .line 2600
    .line 2601
    move-result-object v1

    .line 2602
    check-cast v1, Lbh;

    .line 2603
    .line 2604
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2605
    .line 2606
    .line 2607
    invoke-virtual {v1}, Lbh;->a()Lrz0;

    .line 2608
    .line 2609
    .line 2610
    move-result-object v1

    .line 2611
    const-class v4, Landroidx/camera/camera2/compat/quirk/ImageCaptureFailWithAutoFlashQuirk;

    .line 2612
    .line 2613
    invoke-virtual {v1, v4}, Lrz0;->a(Ljava/lang/Class;)Z

    .line 2614
    .line 2615
    .line 2616
    move-result v1

    .line 2617
    const-class v4, Landroidx/camera/camera2/compat/quirk/CrashWhenTakingPhotoWithAutoFlashAEModeQuirk;

    .line 2618
    .line 2619
    invoke-static {}, Llw;->a()Lrz0;

    .line 2620
    .line 2621
    .line 2622
    move-result-object v5

    .line 2623
    invoke-virtual {v5, v4}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 2624
    .line 2625
    .line 2626
    move-result-object v4

    .line 2627
    if-eqz v4, :cond_b

    .line 2628
    .line 2629
    goto :goto_d

    .line 2630
    :cond_b
    if-eqz v1, :cond_c

    .line 2631
    .line 2632
    :goto_d
    sget-object v1, Lbj2;->Z:Lbj2;

    .line 2633
    .line 2634
    goto :goto_e

    .line 2635
    :cond_c
    sget-object v1, Lbj2;->f0:Lbj2;

    .line 2636
    .line 2637
    :goto_e
    iget-object v3, v3, Lbt;->k:Lky0;

    .line 2638
    .line 2639
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 2640
    .line 2641
    .line 2642
    move-result-object v3

    .line 2643
    check-cast v3, Lnk1;

    .line 2644
    .line 2645
    invoke-direct {v2, v0, v1, v3}, Lpb1;-><init>(Lig;Lbj2;Lnk1;)V

    .line 2646
    .line 2647
    .line 2648
    goto/16 :goto_10

    .line 2649
    .line 2650
    :pswitch_37
    new-instance v2, Lko0;

    .line 2651
    .line 2652
    iget-object v0, v3, Lbt;->d:Lky0;

    .line 2653
    .line 2654
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2655
    .line 2656
    .line 2657
    move-result-object v0

    .line 2658
    check-cast v0, Lcg;

    .line 2659
    .line 2660
    iget-object v1, v3, Lbt;->l:Lky0;

    .line 2661
    .line 2662
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2663
    .line 2664
    .line 2665
    move-result-object v1

    .line 2666
    check-cast v1, Lpb1;

    .line 2667
    .line 2668
    iget-object v4, v3, Lbt;->k:Lky0;

    .line 2669
    .line 2670
    invoke-interface {v4}, Lly0;->get()Ljava/lang/Object;

    .line 2671
    .line 2672
    .line 2673
    move-result-object v4

    .line 2674
    check-cast v4, Lnk1;

    .line 2675
    .line 2676
    iget-object v3, v3, Lbt;->m:Lky0;

    .line 2677
    .line 2678
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 2679
    .line 2680
    .line 2681
    move-result-object v3

    .line 2682
    check-cast v3, Lxm;

    .line 2683
    .line 2684
    invoke-direct {v2, v0, v1, v4, v3}, Lko0;-><init>(Lcg;Lpb1;Lnk1;Lxm;)V

    .line 2685
    .line 2686
    .line 2687
    goto/16 :goto_10

    .line 2688
    .line 2689
    :pswitch_38
    iget-object v0, v1, Lzs;->a:Lb4;

    .line 2690
    .line 2691
    iget-object v0, v0, Lb4;->X:Ljava/lang/Object;

    .line 2692
    .line 2693
    check-cast v0, Ljg;

    .line 2694
    .line 2695
    invoke-static {v0}, Lmg2;->a(Ljava/lang/Object;)V

    .line 2696
    .line 2697
    .line 2698
    iget-object v1, v3, Lbt;->a:Lz60;

    .line 2699
    .line 2700
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2701
    .line 2702
    .line 2703
    const-string v3, "CXCP"

    .line 2704
    .line 2705
    :try_start_1
    invoke-virtual {v0}, Ljg;->b()Lre;

    .line 2706
    .line 2707
    .line 2708
    move-result-object v0

    .line 2709
    iget-object v1, v1, Lz60;->b:Ljava/lang/String;

    .line 2710
    .line 2711
    invoke-static {v0, v1}, Lre;->b(Lre;Ljava/lang/String;)Lcg;

    .line 2712
    .line 2713
    .line 2714
    move-result-object v2
    :try_end_1
    .catch Lox; {:try_start_1 .. :try_end_1} :catch_0

    .line 2715
    goto/16 :goto_10

    .line 2716
    .line 2717
    :catch_0
    invoke-static {}, Lnf2;->f()Z

    .line 2718
    .line 2719
    .line 2720
    move-result v0

    .line 2721
    if-eqz v0, :cond_f

    .line 2722
    .line 2723
    const-string v0, "Failed to inject camera metadata: Do Not Disturb mode is on."

    .line 2724
    .line 2725
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2726
    .line 2727
    .line 2728
    goto/16 :goto_10

    .line 2729
    .line 2730
    :pswitch_39
    new-instance v2, Lig;

    .line 2731
    .line 2732
    iget-object v0, v3, Lbt;->a:Lz60;

    .line 2733
    .line 2734
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2735
    .line 2736
    .line 2737
    iget-object v1, v3, Lbt;->d:Lky0;

    .line 2738
    .line 2739
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2740
    .line 2741
    .line 2742
    move-result-object v1

    .line 2743
    check-cast v1, Lcg;

    .line 2744
    .line 2745
    invoke-direct {v2, v0, v1}, Lig;-><init>(Lz60;Lcg;)V

    .line 2746
    .line 2747
    .line 2748
    goto/16 :goto_10

    .line 2749
    .line 2750
    :pswitch_3a
    iget-object v0, v3, Lbt;->e:Lky0;

    .line 2751
    .line 2752
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 2753
    .line 2754
    .line 2755
    move-result-object v0

    .line 2756
    check-cast v0, Lig;

    .line 2757
    .line 2758
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2759
    .line 2760
    .line 2761
    new-instance v2, Lro1;

    .line 2762
    .line 2763
    invoke-direct {v2, v0}, Lro1;-><init>(Lig;)V

    .line 2764
    .line 2765
    .line 2766
    goto/16 :goto_10

    .line 2767
    .line 2768
    :pswitch_3b
    new-instance v0, Lik1;

    .line 2769
    .line 2770
    iget-object v2, v1, Lzs;->a:Lb4;

    .line 2771
    .line 2772
    iget-object v6, v1, Lzs;->a:Lb4;

    .line 2773
    .line 2774
    iget-object v2, v2, Lb4;->X:Ljava/lang/Object;

    .line 2775
    .line 2776
    check-cast v2, Ljg;

    .line 2777
    .line 2778
    invoke-static {v2}, Lmg2;->a(Ljava/lang/Object;)V

    .line 2779
    .line 2780
    .line 2781
    iget-object v7, v6, Lb4;->Z:Ljava/lang/Object;

    .line 2782
    .line 2783
    check-cast v7, Lne;

    .line 2784
    .line 2785
    invoke-static {v7}, Lmg2;->a(Ljava/lang/Object;)V

    .line 2786
    .line 2787
    .line 2788
    new-instance v8, Lao;

    .line 2789
    .line 2790
    const/16 v9, 0xe

    .line 2791
    .line 2792
    invoke-direct {v8, v9, v1, v3}, Lao;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 2793
    .line 2794
    .line 2795
    iget-object v1, v3, Lbt;->f:Lky0;

    .line 2796
    .line 2797
    invoke-interface {v1}, Lly0;->get()Ljava/lang/Object;

    .line 2798
    .line 2799
    .line 2800
    move-result-object v1

    .line 2801
    check-cast v1, Lqo1;

    .line 2802
    .line 2803
    iget-object v9, v3, Lbt;->n:Lky0;

    .line 2804
    .line 2805
    invoke-interface {v9}, Lly0;->get()Ljava/lang/Object;

    .line 2806
    .line 2807
    .line 2808
    move-result-object v9

    .line 2809
    check-cast v9, Lko0;

    .line 2810
    .line 2811
    new-instance v10, Ld50;

    .line 2812
    .line 2813
    const/16 v11, 0x1a

    .line 2814
    .line 2815
    invoke-direct {v10, v11}, Ld50;-><init>(I)V

    .line 2816
    .line 2817
    .line 2818
    iget-object v11, v3, Lbt;->p:Lky0;

    .line 2819
    .line 2820
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2821
    .line 2822
    .line 2823
    move-result-object v11

    .line 2824
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2825
    .line 2826
    .line 2827
    iget-object v11, v3, Lbt;->r:Lky0;

    .line 2828
    .line 2829
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2830
    .line 2831
    .line 2832
    move-result-object v11

    .line 2833
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2834
    .line 2835
    .line 2836
    iget-object v11, v3, Lbt;->s:Lky0;

    .line 2837
    .line 2838
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2839
    .line 2840
    .line 2841
    move-result-object v11

    .line 2842
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2843
    .line 2844
    .line 2845
    iget-object v11, v3, Lbt;->l:Lky0;

    .line 2846
    .line 2847
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2848
    .line 2849
    .line 2850
    move-result-object v11

    .line 2851
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2852
    .line 2853
    .line 2854
    iget-object v11, v3, Lbt;->t:Lky0;

    .line 2855
    .line 2856
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2857
    .line 2858
    .line 2859
    move-result-object v11

    .line 2860
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2861
    .line 2862
    .line 2863
    iget-object v11, v3, Lbt;->q:Lky0;

    .line 2864
    .line 2865
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2866
    .line 2867
    .line 2868
    move-result-object v11

    .line 2869
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2870
    .line 2871
    .line 2872
    iget-object v11, v3, Lbt;->n:Lky0;

    .line 2873
    .line 2874
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2875
    .line 2876
    .line 2877
    move-result-object v11

    .line 2878
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2879
    .line 2880
    .line 2881
    iget-object v11, v3, Lbt;->u:Lky0;

    .line 2882
    .line 2883
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2884
    .line 2885
    .line 2886
    move-result-object v11

    .line 2887
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2888
    .line 2889
    .line 2890
    iget-object v11, v3, Lbt;->v:Lky0;

    .line 2891
    .line 2892
    invoke-interface {v11}, Lly0;->get()Ljava/lang/Object;

    .line 2893
    .line 2894
    .line 2895
    move-result-object v11

    .line 2896
    invoke-virtual {v10, v11}, Ld50;->j(Ljava/lang/Object;)V

    .line 2897
    .line 2898
    .line 2899
    iget-object v10, v10, Ld50;->W:Ljava/lang/Object;

    .line 2900
    .line 2901
    check-cast v10, Ljava/util/ArrayList;

    .line 2902
    .line 2903
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    .line 2904
    .line 2905
    .line 2906
    move-result v11

    .line 2907
    if-eqz v11, :cond_d

    .line 2908
    .line 2909
    sget-object v4, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 2910
    .line 2911
    goto :goto_f

    .line 2912
    :cond_d
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 2913
    .line 2914
    .line 2915
    move-result v11

    .line 2916
    if-ne v11, v5, :cond_e

    .line 2917
    .line 2918
    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 2919
    .line 2920
    .line 2921
    move-result-object v4

    .line 2922
    invoke-static {v4}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    .line 2923
    .line 2924
    .line 2925
    move-result-object v4

    .line 2926
    goto :goto_f

    .line 2927
    :cond_e
    new-instance v4, Ljava/util/HashSet;

    .line 2928
    .line 2929
    invoke-direct {v4, v10}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 2930
    .line 2931
    .line 2932
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    .line 2933
    .line 2934
    .line 2935
    move-result-object v4

    .line 2936
    :goto_f
    iget-object v5, v3, Lbt;->x:Lky0;

    .line 2937
    .line 2938
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 2939
    .line 2940
    .line 2941
    move-result-object v5

    .line 2942
    move-object v10, v5

    .line 2943
    check-cast v10, Lsb;

    .line 2944
    .line 2945
    iget-object v5, v3, Lbt;->y:Lky0;

    .line 2946
    .line 2947
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 2948
    .line 2949
    .line 2950
    move-result-object v5

    .line 2951
    move-object v11, v5

    .line 2952
    check-cast v11, Lkh;

    .line 2953
    .line 2954
    iget-object v12, v3, Lbt;->z:Ld50;

    .line 2955
    .line 2956
    iget-object v13, v3, Lbt;->k:Lky0;

    .line 2957
    .line 2958
    iget-object v14, v3, Lbt;->F:Lky0;

    .line 2959
    .line 2960
    iget-object v5, v3, Lbt;->D:Lky0;

    .line 2961
    .line 2962
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 2963
    .line 2964
    .line 2965
    move-result-object v5

    .line 2966
    move-object v15, v5

    .line 2967
    check-cast v15, Lpz;

    .line 2968
    .line 2969
    iget-object v5, v3, Lbt;->e:Lky0;

    .line 2970
    .line 2971
    invoke-interface {v5}, Lly0;->get()Ljava/lang/Object;

    .line 2972
    .line 2973
    .line 2974
    move-result-object v5

    .line 2975
    move-object/from16 v16, v5

    .line 2976
    .line 2977
    check-cast v16, Lig;

    .line 2978
    .line 2979
    iget-object v5, v6, Lb4;->a0:Ljava/lang/Object;

    .line 2980
    .line 2981
    move-object/from16 v17, v5

    .line 2982
    .line 2983
    check-cast v17, Lbj;

    .line 2984
    .line 2985
    iget-object v3, v3, Lbt;->G:Lky0;

    .line 2986
    .line 2987
    invoke-interface {v3}, Lly0;->get()Ljava/lang/Object;

    .line 2988
    .line 2989
    .line 2990
    move-result-object v3

    .line 2991
    move-object/from16 v18, v3

    .line 2992
    .line 2993
    check-cast v18, Lhf;

    .line 2994
    .line 2995
    iget-object v3, v6, Lb4;->V:Ljava/lang/Object;

    .line 2996
    .line 2997
    check-cast v3, Landroid/content/Context;

    .line 2998
    .line 2999
    sget-object v5, Lfx;->g:Lmo2;

    .line 3000
    .line 3001
    invoke-virtual {v5, v3}, Lmo2;->i(Landroid/content/Context;)Lfx;

    .line 3002
    .line 3003
    .line 3004
    move-result-object v20

    .line 3005
    move-object/from16 v19, v3

    .line 3006
    .line 3007
    move-object v5, v7

    .line 3008
    move-object v6, v8

    .line 3009
    move-object v8, v9

    .line 3010
    move-object v3, v0

    .line 3011
    move-object v7, v1

    .line 3012
    move-object v9, v4

    .line 3013
    move-object v4, v2

    .line 3014
    invoke-direct/range {v3 .. v20}, Lik1;-><init>(Ljg;Lne;Lao;Lqo1;Lko0;Ljava/util/Set;Lsb;Lkh;Ld50;Lly0;Lly0;Lpz;Lig;Lbj;Lhf;Landroid/content/Context;Lfx;)V

    .line 3015
    .line 3016
    .line 3017
    goto/16 :goto_7

    .line 3018
    .line 3019
    :pswitch_3c
    new-instance v4, Lxf;

    .line 3020
    .line 3021
    iget-object v5, v3, Lbt;->a:Lz60;

    .line 3022
    .line 3023
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 3024
    .line 3025
    .line 3026
    iget-object v0, v3, Lbt;->H:Lky0;

    .line 3027
    .line 3028
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 3029
    .line 3030
    .line 3031
    move-result-object v0

    .line 3032
    move-object v6, v0

    .line 3033
    check-cast v6, Lik1;

    .line 3034
    .line 3035
    iget-object v0, v3, Lbt;->F:Lky0;

    .line 3036
    .line 3037
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 3038
    .line 3039
    .line 3040
    move-result-object v0

    .line 3041
    move-object v7, v0

    .line 3042
    check-cast v7, Ltf;

    .line 3043
    .line 3044
    iget-object v0, v3, Lbt;->I:Lky0;

    .line 3045
    .line 3046
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 3047
    .line 3048
    .line 3049
    move-result-object v0

    .line 3050
    move-object v8, v0

    .line 3051
    check-cast v8, Lje;

    .line 3052
    .line 3053
    iget-object v0, v3, Lbt;->k:Lky0;

    .line 3054
    .line 3055
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 3056
    .line 3057
    .line 3058
    move-result-object v0

    .line 3059
    move-object v9, v0

    .line 3060
    check-cast v9, Lnk1;

    .line 3061
    .line 3062
    iget-object v0, v3, Lbt;->y:Lky0;

    .line 3063
    .line 3064
    invoke-interface {v0}, Lly0;->get()Ljava/lang/Object;

    .line 3065
    .line 3066
    .line 3067
    move-result-object v0

    .line 3068
    move-object v10, v0

    .line 3069
    check-cast v10, Lkh;

    .line 3070
    .line 3071
    invoke-direct/range {v4 .. v10}, Lxf;-><init>(Lz60;Lik1;Ltf;Lje;Lnk1;Lkh;)V

    .line 3072
    .line 3073
    .line 3074
    goto/16 :goto_c

    .line 3075
    .line 3076
    :cond_f
    :goto_10
    return-object v2

    .line 3077
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_12
    .end packed-switch

    .line 3078
    .line 3079
    .line 3080
    .line 3081
    .line 3082
    .line 3083
    .line 3084
    .line 3085
    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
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

    .line 3086
    .line 3087
    .line 3088
    .line 3089
    .line 3090
    .line 3091
    .line 3092
    .line 3093
    .line 3094
    .line 3095
    .line 3096
    .line 3097
    .line 3098
    .line 3099
    .line 3100
    .line 3101
    .line 3102
    .line 3103
    .line 3104
    .line 3105
    .line 3106
    .line 3107
    .line 3108
    .line 3109
    .line 3110
    .line 3111
    .line 3112
    .line 3113
    .line 3114
    .line 3115
    .line 3116
    .line 3117
    .line 3118
    .line 3119
    .line 3120
    .line 3121
    .line 3122
    .line 3123
    .line 3124
    .line 3125
    :pswitch_data_2
    .packed-switch 0x0
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
    .end packed-switch

    .line 3126
    .line 3127
    .line 3128
    .line 3129
    .line 3130
    .line 3131
    .line 3132
    .line 3133
    .line 3134
    .line 3135
    .line 3136
    .line 3137
    .line 3138
    .line 3139
    .line 3140
    .line 3141
    .line 3142
    .line 3143
    .line 3144
    .line 3145
    .line 3146
    .line 3147
    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_3c
        :pswitch_3b
        :pswitch_3a
        :pswitch_39
        :pswitch_38
        :pswitch_37
        :pswitch_36
        :pswitch_35
        :pswitch_34
        :pswitch_33
        :pswitch_32
        :pswitch_31
        :pswitch_30
        :pswitch_2f
        :pswitch_2e
        :pswitch_2d
        :pswitch_2c
        :pswitch_2b
        :pswitch_2a
        :pswitch_29
        :pswitch_28
        :pswitch_27
        :pswitch_26
        :pswitch_25
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
    .end packed-switch
.end method

.method public q()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Lat;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ldh1;

    .line 4
    .line 5
    iget-object v1, p0, Lat;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lo8;

    .line 8
    .line 9
    iget p0, p0, Lat;->W:I

    .line 10
    .line 11
    iget-object v0, v0, Ldh1;->e:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v0, Lo4;

    .line 14
    .line 15
    add-int/lit8 p0, p0, 0x1

    .line 16
    .line 17
    const/4 v2, 0x0

    .line 18
    invoke-virtual {v0, v1, p0, v2}, Lo4;->w(Lo8;IZ)V

    .line 19
    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0
.end method
