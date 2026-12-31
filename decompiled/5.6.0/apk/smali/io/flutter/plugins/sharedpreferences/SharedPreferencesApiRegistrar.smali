.class public final Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar$Companion;


# instance fields
.field private volatile api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

.field private final engineKey:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar$Companion;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->Companion:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar$Companion;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const-wide/high16 v0, -0x8000000000000000L

    .line 7
    invoke-direct {p0, v0, v1}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;-><init>(J)V

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->engineKey:J

    .line 5
    .line 6
    return-void
.end method

.method public static final synthetic access$getEngineKey$p(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->engineKey:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public static final pigeonEngineKeyOf(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;)J
    .locals 2

    .line 1
    sget-object v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->Companion:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar$Companion;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar$Companion;->pigeonEngineKeyOf(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;)J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public static final pigeonResolveInstance(JJLjava/lang/String;)Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;
    .locals 6

    .line 1
    sget-object v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->Companion:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar$Companion;

    .line 2
    .line 3
    move-wide v1, p0

    .line 4
    move-wide v3, p2

    .line 5
    move-object v5, p4

    .line 6
    invoke-virtual/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar$Companion;->pigeonResolveInstance(JJLjava/lang/String;)Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public static synthetic register$default(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lr50;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    .line 1
    and-int/lit8 p4, p4, 0x4

    .line 2
    .line 3
    if-eqz p4, :cond_0

    .line 4
    .line 5
    const-string p3, "PigeonDefaultClassName32uh4ui3lh445uh4h3l2l455g4y34u"

    .line 6
    .line 7
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->register(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lr50;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static synthetic register$default(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lv40;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 11
    const-string p3, "PigeonDefaultClassName32uh4ui3lh445uh4h3l2l455g4y34u"

    .line 12
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->register(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lv40;Ljava/lang/String;)V

    return-void
.end method

.method private final registerWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;JLjava/lang/String;)V
    .locals 4

    .line 1
    sget-object p0, Lyp0;->a:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    invoke-virtual {p0, p4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    new-instance v0, Ljava/util/ArrayList;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 13
    .line 14
    .line 15
    invoke-interface {p0, p4, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :catchall_0
    move-exception p1

    .line 20
    goto :goto_4

    .line 21
    :cond_0
    :goto_0
    check-cast v0, Ljava/util/List;

    .line 22
    .line 23
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 24
    .line 25
    .line 26
    move-result-object p4

    .line 27
    const/4 v1, 0x0

    .line 28
    :goto_1
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-eqz v2, :cond_2

    .line 33
    .line 34
    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v2

    .line 38
    check-cast v2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;

    .line 39
    .line 40
    iget-object v3, v2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 41
    .line 42
    if-ne v3, p1, :cond_1

    .line 43
    .line 44
    iget-wide v2, v2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->engineKey:J

    .line 45
    .line 46
    cmp-long v2, v2, p2

    .line 47
    .line 48
    if-nez v2, :cond_1

    .line 49
    .line 50
    goto :goto_2

    .line 51
    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_2
    const/4 v1, -0x1

    .line 55
    :goto_2
    if-ltz v1, :cond_3

    .line 56
    .line 57
    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    goto :goto_3

    .line 65
    :cond_3
    new-instance p4, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;

    .line 66
    .line 67
    invoke-direct {p4, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;-><init>(J)V

    .line 68
    .line 69
    .line 70
    iput-object p1, p4, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 71
    .line 72
    invoke-interface {v0, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 73
    .line 74
    .line 75
    :goto_3
    monitor-exit p0

    .line 76
    return-void

    .line 77
    :goto_4
    monitor-exit p0

    .line 78
    throw p1
.end method

.method public static synthetic unregister$default(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lr50;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    .line 1
    and-int/lit8 p4, p4, 0x4

    .line 2
    .line 3
    if-eqz p4, :cond_0

    .line 4
    .line 5
    const-string p3, "PigeonDefaultClassName32uh4ui3lh445uh4h3l2l455g4y34u"

    .line 6
    .line 7
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->unregister(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lr50;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static synthetic unregister$default(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lv40;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 11
    const-string p3, "PigeonDefaultClassName32uh4ui3lh445uh4h3l2l455g4y34u"

    .line 12
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->unregister(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lv40;Ljava/lang/String;)V

    return-void
.end method

.method private final unregisterWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;JLjava/lang/String;)V
    .locals 7

    .line 1
    sget-object p0, Lyp0;->a:Ljava/util/LinkedHashMap;

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    invoke-virtual {p0, p4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    monitor-exit p0

    .line 13
    return-void

    .line 14
    :cond_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    const/4 v2, 0x0

    .line 19
    if-eqz v1, :cond_1

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_1
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    :cond_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-eqz v3, :cond_3

    .line 31
    .line 32
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v3

    .line 36
    check-cast v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;

    .line 37
    .line 38
    iget-object v4, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 39
    .line 40
    if-ne v4, p1, :cond_2

    .line 41
    .line 42
    iget-wide v3, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->engineKey:J

    .line 43
    .line 44
    cmp-long v3, v3, p2

    .line 45
    .line 46
    if-nez v3, :cond_2

    .line 47
    .line 48
    goto :goto_4

    .line 49
    :catchall_0
    move-exception p1

    .line 50
    goto/16 :goto_6

    .line 51
    .line 52
    :cond_3
    :goto_0
    new-instance p2, Ljava/util/ArrayList;

    .line 53
    .line 54
    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 55
    .line 56
    .line 57
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 58
    .line 59
    .line 60
    move-result-object p3

    .line 61
    :cond_4
    :goto_1
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-eqz v1, :cond_5

    .line 66
    .line 67
    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    move-object v3, v1

    .line 72
    check-cast v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;

    .line 73
    .line 74
    iget-object v3, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 75
    .line 76
    if-ne v3, p1, :cond_4

    .line 77
    .line 78
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 79
    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_5
    new-instance p3, Ljava/util/ArrayList;

    .line 83
    .line 84
    invoke-static {p2}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 85
    .line 86
    .line 87
    move-result v1

    .line 88
    invoke-direct {p3, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    .line 92
    .line 93
    .line 94
    move-result v1

    .line 95
    const/4 v3, 0x0

    .line 96
    move v4, v3

    .line 97
    :goto_2
    if-ge v4, v1, :cond_6

    .line 98
    .line 99
    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v5

    .line 103
    add-int/lit8 v4, v4, 0x1

    .line 104
    .line 105
    check-cast v5, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;

    .line 106
    .line 107
    iget-wide v5, v5, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->engineKey:J

    .line 108
    .line 109
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 110
    .line 111
    .line 112
    move-result-object v5

    .line 113
    invoke-virtual {p3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_6
    invoke-static {p3}, Lfm;->D(Ljava/lang/Iterable;)Ljava/util/Set;

    .line 118
    .line 119
    .line 120
    move-result-object p2

    .line 121
    invoke-static {p2}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 122
    .line 123
    .line 124
    move-result-object p2

    .line 125
    invoke-interface {p2}, Ljava/util/List;->size()I

    .line 126
    .line 127
    .line 128
    move-result p3

    .line 129
    const/4 v1, 0x1

    .line 130
    if-ne p3, v1, :cond_7

    .line 131
    .line 132
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object p2

    .line 136
    goto :goto_3

    .line 137
    :cond_7
    move-object p2, v2

    .line 138
    :goto_3
    check-cast p2, Ljava/lang/Long;

    .line 139
    .line 140
    if-eqz p2, :cond_b

    .line 141
    .line 142
    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    .line 143
    .line 144
    .line 145
    move-result-wide p2

    .line 146
    :goto_4
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 147
    .line 148
    .line 149
    move-result-object v1

    .line 150
    :cond_8
    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 151
    .line 152
    .line 153
    move-result v3

    .line 154
    if-eqz v3, :cond_9

    .line 155
    .line 156
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    move-result-object v3

    .line 160
    check-cast v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;

    .line 161
    .line 162
    iget-object v4, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 163
    .line 164
    if-ne v4, p1, :cond_8

    .line 165
    .line 166
    iget-wide v4, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->engineKey:J

    .line 167
    .line 168
    cmp-long v4, v4, p2

    .line 169
    .line 170
    if-nez v4, :cond_8

    .line 171
    .line 172
    iput-object v2, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 173
    .line 174
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 175
    .line 176
    .line 177
    goto :goto_5

    .line 178
    :cond_9
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 179
    .line 180
    .line 181
    move-result p1

    .line 182
    if-eqz p1, :cond_a

    .line 183
    .line 184
    sget-object p1, Lyp0;->a:Ljava/util/LinkedHashMap;

    .line 185
    .line 186
    invoke-interface {p1, p4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    .line 188
    .line 189
    :cond_a
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 190
    .line 191
    monitor-exit p0

    .line 192
    return-void

    .line 193
    :cond_b
    monitor-exit p0

    .line 194
    return-void

    .line 195
    :goto_6
    monitor-exit p0

    .line 196
    throw p1
.end method


# virtual methods
.method public final clear(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Ly61;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Ly61;

    .line 7
    .line 8
    iget v1, v0, Ly61;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Ly61;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Ly61;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Ly61;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Ly61;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Ly61;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    return-object p3

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p3, Lxp0;->e:Lxp0;

    .line 57
    .line 58
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 62
    .line 63
    .line 64
    move-result-object p2

    .line 65
    invoke-virtual {p3, p2}, Lkb1;->b(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    check-cast p2, Ljava/util/List;

    .line 73
    .line 74
    const/4 p3, 0x0

    .line 75
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p2

    .line 79
    check-cast p2, Ljava/util/List;

    .line 80
    .line 81
    iput v3, v0, Ly61;->a0:I

    .line 82
    .line 83
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->clear(Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 87
    if-ne p0, v1, :cond_3

    .line 88
    .line 89
    return-object v1

    .line 90
    :cond_3
    return-object p0

    .line 91
    :catch_0
    move-exception v0

    .line 92
    move-object p0, v0

    .line 93
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 94
    .line 95
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object p2

    .line 99
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object p3

    .line 103
    sget-object v0, Lxp0;->e:Lxp0;

    .line 104
    .line 105
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 106
    .line 107
    .line 108
    move-result-object v1

    .line 109
    invoke-virtual {v0, v1}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 121
    .line 122
    .line 123
    throw p1

    .line 124
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 125
    .line 126
    const/4 v4, 0x4

    .line 127
    const/4 v5, 0x0

    .line 128
    const-string v1, "unregistered-instance"

    .line 129
    .line 130
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 131
    .line 132
    const/4 v3, 0x0

    .line 133
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 134
    .line 135
    .line 136
    throw v0
.end method

.method public final getAll(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Lz61;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lz61;

    .line 7
    .line 8
    iget v1, v0, Lz61;->b0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lz61;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lz61;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lz61;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lz61;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lz61;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    iget-object p0, v0, Lz61;->Y:Lxp0;

    .line 39
    .line 40
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 45
    .line 46
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    const/4 p0, 0x0

    .line 50
    return-object p0

    .line 51
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 55
    .line 56
    if-eqz p0, :cond_4

    .line 57
    .line 58
    :try_start_1
    sget-object p3, Lxp0;->e:Lxp0;

    .line 59
    .line 60
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    .line 63
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-virtual {p3, p2}, Lkb1;->b(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object p2

    .line 71
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    check-cast p2, Ljava/util/List;

    .line 75
    .line 76
    const/4 v2, 0x0

    .line 77
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p2

    .line 81
    check-cast p2, Ljava/util/List;

    .line 82
    .line 83
    iput-object p3, v0, Lz61;->Y:Lxp0;

    .line 84
    .line 85
    iput v3, v0, Lz61;->b0:I

    .line 86
    .line 87
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->getAll(Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 88
    .line 89
    .line 90
    move-result-object p0

    .line 91
    if-ne p0, v1, :cond_3

    .line 92
    .line 93
    return-object v1

    .line 94
    :cond_3
    move-object v6, p3

    .line 95
    move-object p3, p0

    .line 96
    move-object p0, v6

    .line 97
    :goto_1
    invoke-virtual {p0, p3}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 98
    .line 99
    .line 100
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 101
    return-object p0

    .line 102
    :catch_0
    move-exception v0

    .line 103
    move-object p0, v0

    .line 104
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 105
    .line 106
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p2

    .line 110
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object p3

    .line 114
    sget-object v0, Lxp0;->e:Lxp0;

    .line 115
    .line 116
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 117
    .line 118
    .line 119
    move-result-object v1

    .line 120
    invoke-virtual {v0, v1}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 121
    .line 122
    .line 123
    move-result-object v0

    .line 124
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 125
    .line 126
    .line 127
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 128
    .line 129
    .line 130
    move-result-object p0

    .line 131
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 132
    .line 133
    .line 134
    throw p1

    .line 135
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 136
    .line 137
    const/4 v4, 0x4

    .line 138
    const/4 v5, 0x0

    .line 139
    const-string v1, "unregistered-instance"

    .line 140
    .line 141
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 142
    .line 143
    const/4 v3, 0x0

    .line 144
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 145
    .line 146
    .line 147
    throw v0
.end method

.method public final register(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lr50;Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    sget-object v0, Lwp0;->a:Lwp0;

    .line 11
    .line 12
    invoke-virtual {v0, p2}, Lwp0;->b(Lr50;)J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    invoke-direct {p0, p1, v0, v1, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->registerWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;JLjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public final register(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lv40;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    sget-object v0, Lwp0;->a:Lwp0;

    invoke-virtual {v0, p2}, Lwp0;->a(Lv40;)J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->registerWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;JLjava/lang/String;)V

    return-void
.end method

.method public final remove(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p2, La71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, La71;

    .line 7
    .line 8
    iget v1, v0, La71;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, La71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, La71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, La71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, La71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, La71;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    return-object p2

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    iput v3, v0, La71;->a0:I

    .line 57
    .line 58
    invoke-interface {p0, p1, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->remove(Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 62
    if-ne p0, v1, :cond_3

    .line 63
    .line 64
    return-object v1

    .line 65
    :cond_3
    return-object p0

    .line 66
    :catch_0
    move-exception v0

    .line 67
    move-object p0, v0

    .line 68
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 69
    .line 70
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    sget-object v1, Lxp0;->e:Lxp0;

    .line 79
    .line 80
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v2

    .line 84
    invoke-virtual {v1, v2}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 85
    .line 86
    .line 87
    move-result-object v1

    .line 88
    invoke-direct {p1, p2, v0, v1}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 96
    .line 97
    .line 98
    throw p1

    .line 99
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 100
    .line 101
    const/4 v4, 0x4

    .line 102
    const/4 v5, 0x0

    .line 103
    const-string v1, "unregistered-instance"

    .line 104
    .line 105
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 106
    .line 107
    const/4 v3, 0x0

    .line 108
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 109
    .line 110
    .line 111
    throw v0
.end method

.method public final setBool(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Lb71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lb71;

    .line 7
    .line 8
    iget v1, v0, Lb71;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lb71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lb71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lb71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lb71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lb71;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    return-object p3

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    iput v3, v0, Lb71;->a0:I

    .line 57
    .line 58
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->setBool(Ljava/lang/String;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 62
    if-ne p0, v1, :cond_3

    .line 63
    .line 64
    return-object v1

    .line 65
    :cond_3
    return-object p0

    .line 66
    :catch_0
    move-exception v0

    .line 67
    move-object p0, v0

    .line 68
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 69
    .line 70
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p3

    .line 78
    sget-object v0, Lxp0;->e:Lxp0;

    .line 79
    .line 80
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    invoke-virtual {v0, v1}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 96
    .line 97
    .line 98
    throw p1

    .line 99
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 100
    .line 101
    const/4 v4, 0x4

    .line 102
    const/4 v5, 0x0

    .line 103
    const-string v1, "unregistered-instance"

    .line 104
    .line 105
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 106
    .line 107
    const/4 v3, 0x0

    .line 108
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 109
    .line 110
    .line 111
    throw v0
.end method

.method public final setDeprecatedStringList(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Lc71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lc71;

    .line 7
    .line 8
    iget v1, v0, Lc71;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lc71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lc71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lc71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lc71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lc71;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    return-object p3

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p3, Lxp0;->e:Lxp0;

    .line 57
    .line 58
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    invoke-static {p2}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 62
    .line 63
    .line 64
    move-result-object p2

    .line 65
    invoke-virtual {p3, p2}, Lkb1;->b(Ljava/nio/ByteBuffer;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    check-cast p2, Ljava/util/List;

    .line 73
    .line 74
    const/4 p3, 0x0

    .line 75
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object p2

    .line 79
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 80
    .line 81
    .line 82
    check-cast p2, Ljava/util/List;

    .line 83
    .line 84
    iput v3, v0, Lc71;->a0:I

    .line 85
    .line 86
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->setDeprecatedStringList(Ljava/lang/String;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 90
    if-ne p0, v1, :cond_3

    .line 91
    .line 92
    return-object v1

    .line 93
    :cond_3
    return-object p0

    .line 94
    :catch_0
    move-exception v0

    .line 95
    move-object p0, v0

    .line 96
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 97
    .line 98
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p2

    .line 102
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object p3

    .line 106
    sget-object v0, Lxp0;->e:Lxp0;

    .line 107
    .line 108
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    invoke-virtual {v0, v1}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 117
    .line 118
    .line 119
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 124
    .line 125
    .line 126
    throw p1

    .line 127
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 128
    .line 129
    const/4 v4, 0x4

    .line 130
    const/4 v5, 0x0

    .line 131
    const-string v1, "unregistered-instance"

    .line 132
    .line 133
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 134
    .line 135
    const/4 v3, 0x0

    .line 136
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 137
    .line 138
    .line 139
    throw v0
.end method

.method public final setDouble(Ljava/lang/String;DLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p4, Ld71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Ld71;

    .line 7
    .line 8
    iget v1, v0, Ld71;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Ld71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Ld71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p4}, Ld71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p4, v0, Ld71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Ld71;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    :try_start_0
    invoke-static {p4}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    return-object p4

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p4}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    iput v3, v0, Ld71;->a0:I

    .line 57
    .line 58
    invoke-interface {p0, p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->setDouble(Ljava/lang/String;DLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 62
    if-ne p0, v1, :cond_3

    .line 63
    .line 64
    return-object v1

    .line 65
    :cond_3
    return-object p0

    .line 66
    :catch_0
    move-exception v0

    .line 67
    move-object p0, v0

    .line 68
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 69
    .line 70
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p3

    .line 78
    sget-object p4, Lxp0;->e:Lxp0;

    .line 79
    .line 80
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-virtual {p4, v0}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 85
    .line 86
    .line 87
    move-result-object p4

    .line 88
    invoke-direct {p1, p2, p3, p4}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 96
    .line 97
    .line 98
    throw p1

    .line 99
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 100
    .line 101
    const/4 v4, 0x4

    .line 102
    const/4 v5, 0x0

    .line 103
    const-string v1, "unregistered-instance"

    .line 104
    .line 105
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 106
    .line 107
    const/4 v3, 0x0

    .line 108
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 109
    .line 110
    .line 111
    throw v0
.end method

.method public final setEncodedStringList(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Le71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Le71;

    .line 7
    .line 8
    iget v1, v0, Le71;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Le71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Le71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Le71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Le71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Le71;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    return-object p3

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    iput v3, v0, Le71;->a0:I

    .line 57
    .line 58
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->setEncodedStringList(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 62
    if-ne p0, v1, :cond_3

    .line 63
    .line 64
    return-object v1

    .line 65
    :cond_3
    return-object p0

    .line 66
    :catch_0
    move-exception v0

    .line 67
    move-object p0, v0

    .line 68
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 69
    .line 70
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p3

    .line 78
    sget-object v0, Lxp0;->e:Lxp0;

    .line 79
    .line 80
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    invoke-virtual {v0, v1}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 96
    .line 97
    .line 98
    throw p1

    .line 99
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 100
    .line 101
    const/4 v4, 0x4

    .line 102
    const/4 v5, 0x0

    .line 103
    const-string v1, "unregistered-instance"

    .line 104
    .line 105
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 106
    .line 107
    const/4 v3, 0x0

    .line 108
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 109
    .line 110
    .line 111
    throw v0
.end method

.method public final setInt(Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p4, Lf71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lf71;

    .line 7
    .line 8
    iget v1, v0, Lf71;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lf71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lf71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p4}, Lf71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p4, v0, Lf71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lf71;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    :try_start_0
    invoke-static {p4}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    return-object p4

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p4}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    iput v3, v0, Lf71;->a0:I

    .line 57
    .line 58
    invoke-interface {p0, p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->setInt(Ljava/lang/String;JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 62
    if-ne p0, v1, :cond_3

    .line 63
    .line 64
    return-object v1

    .line 65
    :cond_3
    return-object p0

    .line 66
    :catch_0
    move-exception v0

    .line 67
    move-object p0, v0

    .line 68
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 69
    .line 70
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p3

    .line 78
    sget-object p4, Lxp0;->e:Lxp0;

    .line 79
    .line 80
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v0

    .line 84
    invoke-virtual {p4, v0}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 85
    .line 86
    .line 87
    move-result-object p4

    .line 88
    invoke-direct {p1, p2, p3, p4}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 96
    .line 97
    .line 98
    throw p1

    .line 99
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 100
    .line 101
    const/4 v4, 0x4

    .line 102
    const/4 v5, 0x0

    .line 103
    const-string v1, "unregistered-instance"

    .line 104
    .line 105
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 106
    .line 107
    const/4 v3, 0x0

    .line 108
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 109
    .line 110
    .line 111
    throw v0
.end method

.method public final setString(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Lg71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lg71;

    .line 7
    .line 8
    iget v1, v0, Lg71;->a0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lg71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lg71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lg71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lg71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lg71;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-ne v2, v3, :cond_1

    .line 37
    .line 38
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    return-object p3

    .line 42
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 43
    .line 44
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    const/4 p0, 0x0

    .line 48
    return-object p0

    .line 49
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    iput v3, v0, Lg71;->a0:I

    .line 57
    .line 58
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;->setString(Ljava/lang/String;Ljava/lang/String;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 59
    .line 60
    .line 61
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/FlutterError; {:try_start_1 .. :try_end_1} :catch_0

    .line 62
    if-ne p0, v1, :cond_3

    .line 63
    .line 64
    return-object v1

    .line 65
    :cond_3
    return-object p0

    .line 66
    :catch_0
    move-exception v0

    .line 67
    move-object p0, v0

    .line 68
    new-instance p1, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 69
    .line 70
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getCode()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getMessage()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p3

    .line 78
    sget-object v0, Lxp0;->e:Lxp0;

    .line 79
    .line 80
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/FlutterError;->getDetails()Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    invoke-virtual {v0, v1}, Lxp0;->l(Ljava/lang/Object;)[B

    .line 85
    .line 86
    .line 87
    move-result-object v0

    .line 88
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 96
    .line 97
    .line 98
    throw p1

    .line 99
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/FlutterError;

    .line 100
    .line 101
    const/4 v4, 0x4

    .line 102
    const/4 v5, 0x0

    .line 103
    const-string v1, "unregistered-instance"

    .line 104
    .line 105
    const-string v2, "SharedPreferencesApi has not been registered."

    .line 106
    .line 107
    const/4 v3, 0x0

    .line 108
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/FlutterError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 109
    .line 110
    .line 111
    throw v0
.end method

.method public final unregister(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lr50;Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    sget-object v0, Lwp0;->a:Lwp0;

    .line 11
    .line 12
    invoke-virtual {v0, p2}, Lwp0;->b(Lr50;)J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    invoke-direct {p0, p1, v0, v1, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->unregisterWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;JLjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public final unregister(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;Lv40;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    sget-object v0, Lwp0;->a:Lwp0;

    invoke-virtual {v0, p2}, Lwp0;->a(Lv40;)J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesApiRegistrar;->unregisterWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesApi;JLjava/lang/String;)V

    return-void
.end method
