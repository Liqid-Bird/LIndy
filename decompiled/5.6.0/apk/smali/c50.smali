.class public final Lc50;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Lm40;[Ljava/lang/String;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/ArrayList;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lc50;->a:Ljava/util/ArrayList;

    .line 10
    .line 11
    invoke-static {}, Lo4;->t()Lo4;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iget-object p0, p0, Lo4;->W:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p0, Lp50;

    .line 18
    .line 19
    iget-boolean v0, p0, Lp50;->b:Z

    .line 20
    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {p0, v0}, Lp50;->e(Landroid/content/Context;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p0, p1, p2}, Lp50;->a(Landroid/content/Context;[Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    :cond_0
    return-void
.end method


# virtual methods
.method public final a(Lb50;)Lv40;
    .locals 12

    .line 1
    iget-object v1, p1, Lb50;->a:Lm40;

    .line 2
    .line 3
    iget-object v0, p1, Lb50;->b:Lkt;

    .line 4
    .line 5
    iget-object v6, p1, Lb50;->c:Ljava/lang/String;

    .line 6
    .line 7
    move-object v7, v6

    .line 8
    iget-object v6, p1, Lb50;->d:Ljava/util/List;

    .line 9
    .line 10
    new-instance v3, Llw0;

    .line 11
    .line 12
    invoke-direct {v3}, Llw0;-><init>()V

    .line 13
    .line 14
    .line 15
    iget-boolean v4, p1, Lb50;->e:Z

    .line 16
    .line 17
    iget-boolean v5, p1, Lb50;->f:Z

    .line 18
    .line 19
    if-nez v0, :cond_0

    .line 20
    .line 21
    invoke-static {}, Lo4;->t()Lo4;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    iget-object p1, p1, Lo4;->W:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast p1, Lp50;

    .line 28
    .line 29
    iget-boolean v0, p1, Lp50;->b:Z

    .line 30
    .line 31
    if-eqz v0, :cond_1

    .line 32
    .line 33
    new-instance v0, Lkt;

    .line 34
    .line 35
    iget-object p1, p1, Lp50;->e:Lo4;

    .line 36
    .line 37
    iget-object p1, p1, Lo4;->X:Ljava/lang/Object;

    .line 38
    .line 39
    check-cast p1, Ljava/lang/String;

    .line 40
    .line 41
    const-string v2, "main"

    .line 42
    .line 43
    invoke-direct {v0, p1, v2}, Lkt;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    :cond_0
    move-object p1, v0

    .line 47
    goto :goto_0

    .line 48
    :cond_1
    new-instance p0, Ljava/lang/AssertionError;

    .line 49
    .line 50
    const-string p1, "DartEntrypoints can only be created once a FlutterEngine is created."

    .line 51
    .line 52
    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    throw p0

    .line 56
    :goto_0
    iget-object v9, p0, Lc50;->a:Ljava/util/ArrayList;

    .line 57
    .line 58
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    .line 59
    .line 60
    .line 61
    move-result v0

    .line 62
    const/4 v8, 0x0

    .line 63
    if-nez v0, :cond_3

    .line 64
    .line 65
    new-instance v0, Lv40;

    .line 66
    .line 67
    const/4 v2, 0x0

    .line 68
    invoke-direct/range {v0 .. v5}, Lv40;-><init>(Landroid/content/Context;Lio/flutter/embedding/engine/FlutterJNI;Llw0;ZZ)V

    .line 69
    .line 70
    .line 71
    if-eqz v7, :cond_2

    .line 72
    .line 73
    iget-object v1, v0, Lv40;->i:Ld50;

    .line 74
    .line 75
    iget-object v1, v1, Ld50;->W:Ljava/lang/Object;

    .line 76
    .line 77
    check-cast v1, Lx0;

    .line 78
    .line 79
    const-string v2, "setInitialRoute"

    .line 80
    .line 81
    invoke-virtual {v1, v2, v7, v8}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 82
    .line 83
    .line 84
    :cond_2
    iget-object v1, v0, Lv40;->c:Llt;

    .line 85
    .line 86
    invoke-virtual {v1, p1, v6}, Llt;->a(Lkt;Ljava/util/List;)V

    .line 87
    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_3
    move-object v0, v3

    .line 91
    move v10, v4

    .line 92
    move v11, v5

    .line 93
    const/4 v2, 0x0

    .line 94
    invoke-virtual {v9, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    check-cast v2, Lv40;

    .line 99
    .line 100
    iget-object v3, v2, Lv40;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 101
    .line 102
    invoke-virtual {v3}, Lio/flutter/embedding/engine/FlutterJNI;->isAttached()Z

    .line 103
    .line 104
    .line 105
    move-result v3

    .line 106
    if-eqz v3, :cond_4

    .line 107
    .line 108
    iget-object v2, v2, Lv40;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 109
    .line 110
    iget-object v3, p1, Lkt;->c:Ljava/lang/String;

    .line 111
    .line 112
    iget-object v4, p1, Lkt;->b:Ljava/lang/String;

    .line 113
    .line 114
    move-object v5, v7

    .line 115
    sget-wide v7, Lv40;->y:J

    .line 116
    .line 117
    invoke-virtual/range {v2 .. v8}, Lio/flutter/embedding/engine/FlutterJNI;->spawn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;J)Lio/flutter/embedding/engine/FlutterJNI;

    .line 118
    .line 119
    .line 120
    move-result-object v2

    .line 121
    move-object v3, v0

    .line 122
    new-instance v0, Lv40;

    .line 123
    .line 124
    move v4, v10

    .line 125
    move v5, v11

    .line 126
    invoke-direct/range {v0 .. v5}, Lv40;-><init>(Landroid/content/Context;Lio/flutter/embedding/engine/FlutterJNI;Llw0;ZZ)V

    .line 127
    .line 128
    .line 129
    :goto_1
    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 130
    .line 131
    .line 132
    new-instance p1, La50;

    .line 133
    .line 134
    invoke-direct {p1, p0, v0}, La50;-><init>(Lc50;Lv40;)V

    .line 135
    .line 136
    .line 137
    iget-object p0, v0, Lv40;->v:Ljava/util/HashSet;

    .line 138
    .line 139
    invoke-virtual {p0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 140
    .line 141
    .line 142
    return-object v0

    .line 143
    :cond_4
    const-string p0, "Spawn can only be called on a fully constructed FlutterEngine"

    .line 144
    .line 145
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    return-object v8
.end method
