.class public final Lpi2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lbi2;


# instance fields
.field public final a:Lpk0;

.field public final b:Lyh2;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lyh2;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lpi2;->b:Lyh2;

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
    const/4 v1, 0x0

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
    const/4 v1, 0x1

    .line 50
    invoke-direct {v0, p1, v1}, Lni2;-><init>(Le31;I)V

    .line 51
    .line 52
    .line 53
    invoke-direct {p2, v0}, Lpk0;-><init>(Lmy0;)V

    .line 54
    .line 55
    .line 56
    iput-object p2, p0, Lpi2;->a:Lpk0;

    .line 57
    .line 58
    return-void
.end method


# virtual methods
.method public final a(Lyo1;)V
    .locals 4

    .line 1
    iget-object v0, p0, Lpi2;->b:Lyh2;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Lpi2;->a:Lpk0;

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
    sget-object v0, Lbj2;->m0:Lbj2;

    .line 18
    .line 19
    iget-object v1, p1, Lyo1;->W:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast v1, Le31;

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
    move-result-object v3

    .line 32
    iput-object v3, v2, Let;->i:Ljava/lang/Object;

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
    new-instance v2, Lgg2;

    .line 43
    .line 44
    invoke-direct {v2, p1}, Lgg2;-><init>(Let;)V

    .line 45
    .line 46
    .line 47
    iput-object v2, v1, Le31;->W:Ljava/lang/Object;

    .line 48
    .line 49
    :try_start_0
    invoke-static {}, Lbj2;->n()V

    .line 50
    .line 51
    .line 52
    new-instance p1, Lcc2;

    .line 53
    .line 54
    invoke-direct {p1, v1}, Lcc2;-><init>(Le31;)V

    .line 55
    .line 56
    .line 57
    new-instance v1, Liu1;

    .line 58
    .line 59
    const/4 v2, 0x1

    .line 60
    invoke-direct {v1, v2}, Liu1;-><init>(I)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v1}, Lbj2;->configure(Loz;)V

    .line 64
    .line 65
    .line 66
    new-instance v0, Ljava/util/HashMap;

    .line 67
    .line 68
    iget-object v2, v1, Liu1;->b:Ljava/util/HashMap;

    .line 69
    .line 70
    invoke-direct {v0, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 71
    .line 72
    .line 73
    new-instance v2, Ljava/util/HashMap;

    .line 74
    .line 75
    iget-object v1, v1, Liu1;->c:Ljava/util/HashMap;

    .line 76
    .line 77
    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 78
    .line 79
    .line 80
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    .line 81
    .line 82
    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    .line 83
    .line 84
    .line 85
    :try_start_1
    new-instance v3, Lrs1;

    .line 86
    .line 87
    invoke-direct {v3, v1, v0, v2}, Lrs1;-><init>(Ljava/io/ByteArrayOutputStream;Ljava/util/HashMap;Ljava/util/HashMap;)V

    .line 88
    .line 89
    .line 90
    const-class v2, Lcc2;

    .line 91
    .line 92
    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    check-cast v0, Lit0;

    .line 97
    .line 98
    if-eqz v0, :cond_0

    .line 99
    .line 100
    invoke-interface {v0, p1, v3}, Lnz;->encode(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 101
    .line 102
    .line 103
    goto :goto_0

    .line 104
    :cond_0
    new-instance p1, Ltz;

    .line 105
    .line 106
    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    const-string v2, "No encoder for "

    .line 111
    .line 112
    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 117
    .line 118
    .line 119
    throw p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 120
    :catch_0
    :goto_0
    :try_start_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 121
    .line 122
    .line 123
    move-result-object p1
    :try_end_2
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_2 .. :try_end_2} :catch_1

    .line 124
    new-instance v0, Ln7;

    .line 125
    .line 126
    sget-object v1, Lmx0;->VERY_LOW:Lmx0;

    .line 127
    .line 128
    invoke-direct {v0, p1, v1}, Ln7;-><init>(Ljava/lang/Object;Lmx0;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {p0, v0}, Lph1;->a(Le00;)V

    .line 132
    .line 133
    .line 134
    return-void

    .line 135
    :catch_1
    move-exception p0

    .line 136
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    .line 137
    .line 138
    const-string v0, "Failed to covert logging to UTF-8 byte array"

    .line 139
    .line 140
    invoke-direct {p1, v0, p0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 141
    .line 142
    .line 143
    throw p1
.end method
