.class public final Lq12;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lit0;


# static fields
.field public static final a:Lq12;

.field public static final b:Li20;

.field public static final c:Li20;

.field public static final d:Li20;

.field public static final e:Li20;

.field public static final f:Li20;

.field public static final g:Li20;

.field public static final h:Li20;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lq12;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lq12;->a:Lq12;

    .line 7
    .line 8
    sget-object v0, Lks1;->zza:Lks1;

    .line 9
    .line 10
    new-instance v1, Lxr1;

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-direct {v1, v2, v0}, Lxr1;-><init>(ILks1;)V

    .line 14
    .line 15
    .line 16
    const-class v0, Lns1;

    .line 17
    .line 18
    invoke-static {v0, v1}, Lgp;->q(Ljava/lang/Class;Lxr1;)Ljava/util/HashMap;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    new-instance v2, Li20;

    .line 23
    .line 24
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    const-string v3, "durationMs"

    .line 29
    .line 30
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 31
    .line 32
    .line 33
    sput-object v2, Lq12;->b:Li20;

    .line 34
    .line 35
    sget-object v1, Lks1;->zza:Lks1;

    .line 36
    .line 37
    new-instance v2, Lxr1;

    .line 38
    .line 39
    const/4 v3, 0x2

    .line 40
    invoke-direct {v2, v3, v1}, Lxr1;-><init>(ILks1;)V

    .line 41
    .line 42
    .line 43
    invoke-static {v0, v2}, Lgp;->q(Ljava/lang/Class;Lxr1;)Ljava/util/HashMap;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    new-instance v2, Li20;

    .line 48
    .line 49
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    const-string v3, "imageSource"

    .line 54
    .line 55
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 56
    .line 57
    .line 58
    sput-object v2, Lq12;->c:Li20;

    .line 59
    .line 60
    sget-object v1, Lks1;->zza:Lks1;

    .line 61
    .line 62
    new-instance v2, Lxr1;

    .line 63
    .line 64
    const/4 v3, 0x3

    .line 65
    invoke-direct {v2, v3, v1}, Lxr1;-><init>(ILks1;)V

    .line 66
    .line 67
    .line 68
    invoke-static {v0, v2}, Lgp;->q(Ljava/lang/Class;Lxr1;)Ljava/util/HashMap;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    new-instance v2, Li20;

    .line 73
    .line 74
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    const-string v3, "imageFormat"

    .line 79
    .line 80
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 81
    .line 82
    .line 83
    sput-object v2, Lq12;->d:Li20;

    .line 84
    .line 85
    sget-object v1, Lks1;->zza:Lks1;

    .line 86
    .line 87
    new-instance v2, Lxr1;

    .line 88
    .line 89
    const/4 v3, 0x4

    .line 90
    invoke-direct {v2, v3, v1}, Lxr1;-><init>(ILks1;)V

    .line 91
    .line 92
    .line 93
    invoke-static {v0, v2}, Lgp;->q(Ljava/lang/Class;Lxr1;)Ljava/util/HashMap;

    .line 94
    .line 95
    .line 96
    move-result-object v1

    .line 97
    new-instance v2, Li20;

    .line 98
    .line 99
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    const-string v3, "imageByteSize"

    .line 104
    .line 105
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 106
    .line 107
    .line 108
    sput-object v2, Lq12;->e:Li20;

    .line 109
    .line 110
    sget-object v1, Lks1;->zza:Lks1;

    .line 111
    .line 112
    new-instance v2, Lxr1;

    .line 113
    .line 114
    const/4 v3, 0x5

    .line 115
    invoke-direct {v2, v3, v1}, Lxr1;-><init>(ILks1;)V

    .line 116
    .line 117
    .line 118
    invoke-static {v0, v2}, Lgp;->q(Ljava/lang/Class;Lxr1;)Ljava/util/HashMap;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    new-instance v2, Li20;

    .line 123
    .line 124
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 125
    .line 126
    .line 127
    move-result-object v1

    .line 128
    const-string v3, "imageWidth"

    .line 129
    .line 130
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 131
    .line 132
    .line 133
    sput-object v2, Lq12;->f:Li20;

    .line 134
    .line 135
    sget-object v1, Lks1;->zza:Lks1;

    .line 136
    .line 137
    new-instance v2, Lxr1;

    .line 138
    .line 139
    const/4 v3, 0x6

    .line 140
    invoke-direct {v2, v3, v1}, Lxr1;-><init>(ILks1;)V

    .line 141
    .line 142
    .line 143
    invoke-static {v0, v2}, Lgp;->q(Ljava/lang/Class;Lxr1;)Ljava/util/HashMap;

    .line 144
    .line 145
    .line 146
    move-result-object v1

    .line 147
    new-instance v2, Li20;

    .line 148
    .line 149
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 150
    .line 151
    .line 152
    move-result-object v1

    .line 153
    const-string v3, "imageHeight"

    .line 154
    .line 155
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 156
    .line 157
    .line 158
    sput-object v2, Lq12;->g:Li20;

    .line 159
    .line 160
    sget-object v1, Lks1;->zza:Lks1;

    .line 161
    .line 162
    new-instance v2, Lxr1;

    .line 163
    .line 164
    const/4 v3, 0x7

    .line 165
    invoke-direct {v2, v3, v1}, Lxr1;-><init>(ILks1;)V

    .line 166
    .line 167
    .line 168
    invoke-static {v0, v2}, Lgp;->q(Ljava/lang/Class;Lxr1;)Ljava/util/HashMap;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    new-instance v1, Li20;

    .line 173
    .line 174
    invoke-static {v0}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    const-string v2, "rotationDegrees"

    .line 179
    .line 180
    invoke-direct {v1, v2, v0}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 181
    .line 182
    .line 183
    sput-object v1, Lq12;->h:Li20;

    .line 184
    .line 185
    return-void
.end method


# virtual methods
.method public final encode(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 1
    check-cast p1, Lob2;

    .line 2
    .line 3
    check-cast p2, Ljt0;

    .line 4
    .line 5
    sget-object p0, Lq12;->b:Li20;

    .line 6
    .line 7
    iget-object v0, p1, Lob2;->a:Ljava/lang/Long;

    .line 8
    .line 9
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 10
    .line 11
    .line 12
    sget-object p0, Lq12;->c:Li20;

    .line 13
    .line 14
    iget-object v0, p1, Lob2;->b:Llb2;

    .line 15
    .line 16
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 17
    .line 18
    .line 19
    sget-object p0, Lq12;->d:Li20;

    .line 20
    .line 21
    iget-object v0, p1, Lob2;->c:Lab2;

    .line 22
    .line 23
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 24
    .line 25
    .line 26
    sget-object p0, Lq12;->e:Li20;

    .line 27
    .line 28
    iget-object v0, p1, Lob2;->d:Ljava/lang/Integer;

    .line 29
    .line 30
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 31
    .line 32
    .line 33
    sget-object p0, Lq12;->f:Li20;

    .line 34
    .line 35
    iget-object v0, p1, Lob2;->e:Ljava/lang/Integer;

    .line 36
    .line 37
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 38
    .line 39
    .line 40
    sget-object p0, Lq12;->g:Li20;

    .line 41
    .line 42
    iget-object v0, p1, Lob2;->f:Ljava/lang/Integer;

    .line 43
    .line 44
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 45
    .line 46
    .line 47
    sget-object p0, Lq12;->h:Li20;

    .line 48
    .line 49
    iget-object p1, p1, Lob2;->g:Ljava/lang/Integer;

    .line 50
    .line 51
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 52
    .line 53
    .line 54
    return-void
.end method
