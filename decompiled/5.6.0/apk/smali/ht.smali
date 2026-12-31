.class public final Lht;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:Landroid/content/Context;


# virtual methods
.method public a()Ljt;
    .locals 11

    .line 1
    iget-object p0, p0, Lht;->a:Landroid/content/Context;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    new-instance v0, Ljt;

    .line 6
    .line 7
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    sget-object v1, Lzs1;->a:Lo00;

    .line 11
    .line 12
    invoke-static {v1}, Lqx;->a(Lly0;)Lly0;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iput-object v1, v0, Ljt;->V:Lly0;

    .line 17
    .line 18
    new-instance v1, Llh0;

    .line 19
    .line 20
    const/4 v2, 0x0

    .line 21
    invoke-direct {v1, v2, p0}, Llh0;-><init>(ILjava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    iput-object v1, v0, Ljt;->W:Llh0;

    .line 25
    .line 26
    new-instance p0, Lmr1;

    .line 27
    .line 28
    const/4 v2, 0x6

    .line 29
    invoke-direct {p0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    new-instance v2, Ldk0;

    .line 33
    .line 34
    const/4 v3, 0x5

    .line 35
    invoke-direct {v2, v3, v1, p0}, Ldk0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 36
    .line 37
    .line 38
    invoke-static {v2}, Lqx;->a(Lly0;)Lly0;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    iput-object p0, v0, Ljt;->X:Lly0;

    .line 43
    .line 44
    iget-object p0, v0, Ljt;->W:Llh0;

    .line 45
    .line 46
    new-instance v1, Lyc0;

    .line 47
    .line 48
    const/16 v2, 0x1a

    .line 49
    .line 50
    invoke-direct {v1, v2, p0}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 51
    .line 52
    .line 53
    new-instance p0, Lmr1;

    .line 54
    .line 55
    const/16 v2, 0x14

    .line 56
    .line 57
    invoke-direct {p0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 58
    .line 59
    .line 60
    invoke-static {p0}, Lqx;->a(Lly0;)Lly0;

    .line 61
    .line 62
    .line 63
    move-result-object v5

    .line 64
    iput-object v5, v0, Ljt;->Y:Lly0;

    .line 65
    .line 66
    new-instance p0, Lo00;

    .line 67
    .line 68
    const/16 v1, 0x15

    .line 69
    .line 70
    invoke-direct {p0, v1}, Lo00;-><init>(I)V

    .line 71
    .line 72
    .line 73
    iget-object v1, v0, Ljt;->W:Llh0;

    .line 74
    .line 75
    new-instance v6, Le31;

    .line 76
    .line 77
    const/4 v2, 0x2

    .line 78
    invoke-direct {v6, v1, v5, p0, v2}, Le31;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 79
    .line 80
    .line 81
    iget-object v4, v0, Ljt;->V:Lly0;

    .line 82
    .line 83
    iget-object p0, v0, Ljt;->X:Lly0;

    .line 84
    .line 85
    new-instance v2, Le8;

    .line 86
    .line 87
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 88
    .line 89
    .line 90
    iput-object v4, v2, Le8;->V:Ljava/lang/Object;

    .line 91
    .line 92
    iput-object p0, v2, Le8;->W:Ljava/lang/Object;

    .line 93
    .line 94
    iput-object v6, v2, Le8;->X:Ljava/lang/Object;

    .line 95
    .line 96
    iput-object v5, v2, Le8;->Y:Ljava/lang/Object;

    .line 97
    .line 98
    iput-object v5, v2, Le8;->Z:Ljava/lang/Object;

    .line 99
    .line 100
    new-instance v10, Lb4;

    .line 101
    .line 102
    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    .line 103
    .line 104
    .line 105
    iput-object v1, v10, Lb4;->V:Ljava/lang/Object;

    .line 106
    .line 107
    iput-object p0, v10, Lb4;->W:Ljava/lang/Object;

    .line 108
    .line 109
    iput-object v5, v10, Lb4;->X:Ljava/lang/Object;

    .line 110
    .line 111
    iput-object v6, v10, Lb4;->Y:Ljava/lang/Object;

    .line 112
    .line 113
    iput-object v4, v10, Lb4;->Z:Ljava/lang/Object;

    .line 114
    .line 115
    iput-object v5, v10, Lb4;->a0:Ljava/lang/Object;

    .line 116
    .line 117
    new-instance v3, Lx0;

    .line 118
    .line 119
    const/16 v8, 0x13

    .line 120
    .line 121
    const/4 v9, 0x0

    .line 122
    move-object v7, v5

    .line 123
    invoke-direct/range {v3 .. v9}, Lx0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 124
    .line 125
    .line 126
    new-instance p0, Le31;

    .line 127
    .line 128
    const/16 v1, 0xd

    .line 129
    .line 130
    invoke-direct {p0, v2, v10, v3, v1}, Le31;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 131
    .line 132
    .line 133
    invoke-static {p0}, Lqx;->a(Lly0;)Lly0;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    iput-object p0, v0, Ljt;->Z:Lly0;

    .line 138
    .line 139
    return-object v0

    .line 140
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 141
    .line 142
    const-class v0, Landroid/content/Context;

    .line 143
    .line 144
    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    new-instance v1, Ljava/lang/StringBuilder;

    .line 149
    .line 150
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    const-string v0, " must be set"

    .line 157
    .line 158
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 159
    .line 160
    .line 161
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v0

    .line 165
    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    throw p0
.end method
