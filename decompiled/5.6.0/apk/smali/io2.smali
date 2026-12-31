.class public final Lio2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Leo2;


# instance fields
.field public final a:Lpk0;

.field public final b:Lbo2;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lbo2;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lio2;->b:Lbo2;

    .line 5
    .line 6
    sget-object p2, Lra;->e:Lra;

    .line 7
    .line 8
    invoke-static {p1}, Lqh1;->b(Landroid/content/Context;)V

    .line 9
    .line 10
    .line 11
    invoke-static {}, Lqh1;->a()Lqh1;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    invoke-virtual {p1, p2}, Lqh1;->c(Lra;)Le31;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    sget-object p2, Lra;->d:Ljava/util/Set;

    .line 20
    .line 21
    new-instance v0, Lsz;

    .line 22
    .line 23
    const-string v1, "json"

    .line 24
    .line 25
    invoke-direct {v0, v1}, Lsz;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result p2

    .line 32
    if-eqz p2, :cond_0

    .line 33
    .line 34
    new-instance p2, Lpk0;

    .line 35
    .line 36
    new-instance v0, Lni2;

    .line 37
    .line 38
    const/4 v1, 0x2

    .line 39
    invoke-direct {v0, p1, v1}, Lni2;-><init>(Le31;I)V

    .line 40
    .line 41
    .line 42
    invoke-direct {p2, v0}, Lpk0;-><init>(Lmy0;)V

    .line 43
    .line 44
    .line 45
    :cond_0
    new-instance p2, Lpk0;

    .line 46
    .line 47
    new-instance v0, Lni2;

    .line 48
    .line 49
    const/4 v1, 0x3

    .line 50
    invoke-direct {v0, p1, v1}, Lni2;-><init>(Le31;I)V

    .line 51
    .line 52
    .line 53
    invoke-direct {p2, v0}, Lpk0;-><init>(Lmy0;)V

    .line 54
    .line 55
    .line 56
    iput-object p2, p0, Lio2;->a:Lpk0;

    .line 57
    .line 58
    return-void
.end method


# virtual methods
.method public final a(Lyo1;)V
    .locals 5

    .line 1
    iget-object v0, p0, Lio2;->b:Lbo2;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lio2;->a:Lpk0;

    .line 7
    .line 8
    invoke-virtual {p0}, Lpk0;->get()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    check-cast p0, Lph1;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    sget-object v0, Lmo2;->r0:Lmo2;

    .line 18
    .line 19
    iget-object v1, p1, Lyo1;->W:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v1, Lb4;

    .line 22
    .line 23
    iget-object v2, p1, Lyo1;->X:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v2, Let;

    .line 26
    .line 27
    const/4 v3, 0x0

    .line 28
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 29
    .line 30
    .line 31
    move-result-object v4

    .line 32
    iput-object v4, v2, Let;->i:Ljava/lang/Object;

    .line 33
    .line 34
    iget-object p1, p1, Lyo1;->X:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast p1, Let;

    .line 37
    .line 38
    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 39
    .line 40
    iput-object v2, p1, Let;->g:Ljava/lang/Object;

    .line 41
    .line 42
    new-instance v2, Lfn2;

    .line 43
    .line 44
    invoke-direct {v2, p1}, Lfn2;-><init>(Let;)V

    .line 45
    .line 46
    .line 47
    iput-object v2, v1, Lb4;->V:Ljava/lang/Object;

    .line 48
    .line 49
    :try_start_0
    invoke-static {}, Lmo2;->n()V

    .line 50
    .line 51
    .line 52
    new-instance p1, Lcj2;

    .line 53
    .line 54
    invoke-direct {p1, v1}, Lcj2;-><init>(Lb4;)V

    .line 55
    .line 56
    .line 57
    new-instance v1, Liu1;

    .line 58
    .line 59
    invoke-direct {v1, v3}, Liu1;-><init>(I)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, v1}, Lmo2;->configure(Loz;)V

    .line 63
    .line 64
    .line 65
    new-instance v0, Ljava/util/HashMap;

    .line 66
    .line 67
    iget-object v2, v1, Liu1;->b:Ljava/util/HashMap;

    .line 68
    .line 69
    invoke-direct {v0, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 70
    .line 71
    .line 72
    new-instance v2, Ljava/util/HashMap;

    .line 73
    .line 74
    iget-object v1, v1, Liu1;->c:Ljava/util/HashMap;

    .line 75
    .line 76
    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 77
    .line 78
    .line 79
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 80
    .line 81
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    .line 82
    .line 83
    .line 84
    :try_start_1
    new-instance v3, Leu1;

    .line 85
    .line 86
    invoke-direct {v3, v1, v0, v2}, Leu1;-><init>(Ljava/io/ByteArrayOutputStream;Ljava/util/HashMap;Ljava/util/HashMap;)V

    .line 87
    .line 88
    .line 89
    const-class v2, Lcj2;

    .line 90
    .line 91
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 92
    .line 93
    .line 94
    move-result-object v0

    .line 95
    check-cast v0, Lit0;

    .line 96
    .line 97
    if-eqz v0, :cond_0

    .line 98
    .line 99
    invoke-interface {v0, p1, v3}, Lnz;->encode(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 100
    .line 101
    .line 102
    goto :goto_0

    .line 103
    :cond_0
    new-instance p1, Ltz;

    .line 104
    .line 105
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v0

    .line 109
    const-string v2, "No encoder for "

    .line 110
    .line 111
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    throw p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 119
    :catch_0
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 120
    .line 121
    .line 122
    move-result-object p1
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_1

    .line 123
    new-instance v0, Ln7;

    .line 124
    .line 125
    sget-object v1, Lmx0;->VERY_LOW:Lmx0;

    .line 126
    .line 127
    invoke-direct {v0, p1, v1}, Ln7;-><init>(Ljava/lang/Object;Lmx0;)V

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0, v0}, Lph1;->a(Le00;)V

    .line 131
    .line 132
    .line 133
    return-void

    .line 134
    :catch_1
    move-exception p0

    .line 135
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 136
    .line 137
    const-string v0, "Failed to covert logging to UTF-8 byte array"

    .line 138
    .line 139
    invoke-direct {p1, v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 140
    .line 141
    .line 142
    throw p1
.end method
