.class public final Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;


# instance fields
.field private volatile api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

.field private final engineKey:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->Companion:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    const-wide/high16 v0, -0x8000000000000000L

    .line 7
    invoke-direct {p0, v0, v1}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;-><init>(J)V

    return-void
.end method

.method private constructor <init>(J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->engineKey:J

    .line 5
    .line 6
    return-void
.end method

.method public static final synthetic access$getEngineKey$p(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;)J
    .locals 2

    .line 1
    iget-wide v0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->engineKey:J

    .line 2
    .line 3
    return-wide v0
.end method

.method public static final pigeonEngineKeyOf(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;)J
    .locals 2

    .line 1
    sget-object v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->Companion:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;->pigeonEngineKeyOf(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;)J

    .line 4
    .line 5
    .line 6
    move-result-wide v0

    .line 7
    return-wide v0
.end method

.method public static final pigeonResolveInstance(JJLjava/lang/String;)Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;
    .locals 6

    .line 1
    sget-object v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->Companion:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;

    .line 2
    .line 3
    move-wide v1, p0

    .line 4
    move-wide v3, p2

    .line 5
    move-object v5, p4

    .line 6
    invoke-virtual/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;->pigeonResolveInstance(JJLjava/lang/String;)Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0
.end method

.method public static synthetic register$default(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lr50;Ljava/lang/String;ILjava/lang/Object;)V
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
    invoke-virtual {p0, p1, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->register(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lr50;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static synthetic register$default(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lv40;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 11
    const-string p3, "PigeonDefaultClassName32uh4ui3lh445uh4h3l2l455g4y34u"

    .line 12
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->register(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lv40;Ljava/lang/String;)V

    return-void
.end method

.method private final registerWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;JLjava/lang/String;)V
    .locals 4

    .line 1
    sget-object p0, Lvp0;->a:Ljava/util/LinkedHashMap;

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
    check-cast v2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 39
    .line 40
    iget-object v3, v2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 41
    .line 42
    if-ne v3, p1, :cond_1

    .line 43
    .line 44
    iget-wide v2, v2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->engineKey:J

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
    new-instance p4, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 66
    .line 67
    invoke-direct {p4, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;-><init>(J)V

    .line 68
    .line 69
    .line 70
    iput-object p1, p4, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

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

.method public static synthetic unregister$default(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lr50;Ljava/lang/String;ILjava/lang/Object;)V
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
    invoke-virtual {p0, p1, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->unregister(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lr50;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public static synthetic unregister$default(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lv40;Ljava/lang/String;ILjava/lang/Object;)V
    .locals 0

    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    .line 11
    const-string p3, "PigeonDefaultClassName32uh4ui3lh445uh4h3l2l455g4y34u"

    .line 12
    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->unregister(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lv40;Ljava/lang/String;)V

    return-void
.end method

.method private final unregisterWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;JLjava/lang/String;)V
    .locals 7

    .line 1
    sget-object p0, Lvp0;->a:Ljava/util/LinkedHashMap;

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
    check-cast v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 37
    .line 38
    iget-object v4, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 39
    .line 40
    if-ne v4, p1, :cond_2

    .line 41
    .line 42
    iget-wide v3, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->engineKey:J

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
    check-cast v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 73
    .line 74
    iget-object v3, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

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
    check-cast v5, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 106
    .line 107
    iget-wide v5, v5, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->engineKey:J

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
    check-cast v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 161
    .line 162
    iget-object v4, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 163
    .line 164
    if-ne v4, p1, :cond_8

    .line 165
    .line 166
    iget-wide v4, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->engineKey:J

    .line 167
    .line 168
    cmp-long v4, v4, p2

    .line 169
    .line 170
    if-nez v4, :cond_8

    .line 171
    .line 172
    iput-object v2, v3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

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
    sget-object p1, Lvp0;->a:Ljava/util/LinkedHashMap;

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
.method public final clear([BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p2, Lh71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lh71;

    .line 7
    .line 8
    iget v1, v0, Lh71;->a0:I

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
    iput v1, v0, Lh71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lh71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lh71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lh71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lh71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    goto :goto_1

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p2, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p2, p1}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    const/4 p2, 0x0

    .line 63
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    check-cast p2, Ljava/util/List;

    .line 68
    .line 69
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 74
    .line 75
    .line 76
    check-cast p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 77
    .line 78
    iput v3, v0, Lh71;->a0:I

    .line 79
    .line 80
    invoke-interface {p0, p2, p1, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->clear(Ljava/util/List;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 81
    .line 82
    .line 83
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 84
    if-ne p0, v1, :cond_3

    .line 85
    .line 86
    return-object v1

    .line 87
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 88
    .line 89
    return-object p0

    .line 90
    :catch_0
    move-exception v0

    .line 91
    move-object p0, v0

    .line 92
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 93
    .line 94
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p2

    .line 98
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    sget-object v1, Lup0;->d:Lup0;

    .line 103
    .line 104
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v2

    .line 108
    invoke-virtual {v1, v2}, Lup0;->m(Ljava/lang/Object;)[B

    .line 109
    .line 110
    .line 111
    move-result-object v1

    .line 112
    invoke-direct {p1, p2, v0, v1}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 116
    .line 117
    .line 118
    move-result-object p0

    .line 119
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 120
    .line 121
    .line 122
    throw p1

    .line 123
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 124
    .line 125
    const/4 v4, 0x4

    .line 126
    const/4 v5, 0x0

    .line 127
    const-string v1, "unregistered-instance"

    .line 128
    .line 129
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 130
    .line 131
    const/4 v3, 0x0

    .line 132
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 133
    .line 134
    .line 135
    throw v0
.end method

.method public final getAll([BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lkotlin/coroutines/Continuation<",
            "-[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p2, Li71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Li71;

    .line 7
    .line 8
    iget v1, v0, Li71;->b0:I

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
    iput v1, v0, Li71;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Li71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Li71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Li71;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Li71;->b0:I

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
    iget-object p0, v0, Li71;->Y:Lup0;

    .line 39
    .line 40
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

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
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 55
    .line 56
    if-eqz p0, :cond_4

    .line 57
    .line 58
    :try_start_1
    sget-object p2, Lup0;->d:Lup0;

    .line 59
    .line 60
    invoke-virtual {p2, p1}, Lup0;->l([B)Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    const/4 v2, 0x0

    .line 65
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    check-cast v2, Ljava/util/List;

    .line 70
    .line 71
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    .line 77
    .line 78
    check-cast p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 79
    .line 80
    iput-object p2, v0, Li71;->Y:Lup0;

    .line 81
    .line 82
    iput v3, v0, Li71;->b0:I

    .line 83
    .line 84
    invoke-interface {p0, v2, p1, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->getAll(Ljava/util/List;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    if-ne p0, v1, :cond_3

    .line 89
    .line 90
    return-object v1

    .line 91
    :cond_3
    move-object v6, p2

    .line 92
    move-object p2, p0

    .line 93
    move-object p0, v6

    .line 94
    :goto_1
    invoke-virtual {p0, p2}, Lup0;->m(Ljava/lang/Object;)[B

    .line 95
    .line 96
    .line 97
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 98
    return-object p0

    .line 99
    :catch_0
    move-exception v0

    .line 100
    move-object p0, v0

    .line 101
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 102
    .line 103
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object p2

    .line 107
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    sget-object v1, Lup0;->d:Lup0;

    .line 112
    .line 113
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    invoke-virtual {v1, v2}, Lup0;->m(Ljava/lang/Object;)[B

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    invoke-direct {p1, p2, v0, v1}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 129
    .line 130
    .line 131
    throw p1

    .line 132
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 133
    .line 134
    const/4 v4, 0x4

    .line 135
    const/4 v5, 0x0

    .line 136
    const-string v1, "unregistered-instance"

    .line 137
    .line 138
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 139
    .line 140
    const/4 v3, 0x0

    .line 141
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 142
    .line 143
    .line 144
    throw v0
.end method

.method public final getBool(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    instance-of v0, p3, Lj71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lj71;

    .line 7
    .line 8
    iget v1, v0, Lj71;->a0:I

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
    iput v1, v0, Lj71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lj71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lj71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lj71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lj71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p3, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p3, p2}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    const/4 p3, 0x0

    .line 63
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    check-cast p2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 71
    .line 72
    iput v3, v0, Lj71;->a0:I

    .line 73
    .line 74
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->getBool(Ljava/lang/String;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 78
    if-ne p0, v1, :cond_3

    .line 79
    .line 80
    return-object v1

    .line 81
    :cond_3
    return-object p0

    .line 82
    :catch_0
    move-exception v0

    .line 83
    move-object p0, v0

    .line 84
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 85
    .line 86
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p3

    .line 94
    sget-object v0, Lup0;->d:Lup0;

    .line 95
    .line 96
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-virtual {v0, v1}, Lup0;->m(Ljava/lang/Object;)[B

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 112
    .line 113
    .line 114
    throw p1

    .line 115
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 116
    .line 117
    const/4 v4, 0x4

    .line 118
    const/4 v5, 0x0

    .line 119
    const-string v1, "unregistered-instance"

    .line 120
    .line 121
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 122
    .line 123
    const/4 v3, 0x0

    .line 124
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 125
    .line 126
    .line 127
    throw v0
.end method

.method public final getDouble(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Double;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Lk71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lk71;

    .line 7
    .line 8
    iget v1, v0, Lk71;->a0:I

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
    iput v1, v0, Lk71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lk71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lk71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lk71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lk71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p3, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p3, p2}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    const/4 p3, 0x0

    .line 63
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    check-cast p2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 71
    .line 72
    iput v3, v0, Lk71;->a0:I

    .line 73
    .line 74
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->getDouble(Ljava/lang/String;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 78
    if-ne p0, v1, :cond_3

    .line 79
    .line 80
    return-object v1

    .line 81
    :cond_3
    return-object p0

    .line 82
    :catch_0
    move-exception v0

    .line 83
    move-object p0, v0

    .line 84
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 85
    .line 86
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p3

    .line 94
    sget-object v0, Lup0;->d:Lup0;

    .line 95
    .line 96
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-virtual {v0, v1}, Lup0;->m(Ljava/lang/Object;)[B

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 112
    .line 113
    .line 114
    throw p1

    .line 115
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 116
    .line 117
    const/4 v4, 0x4

    .line 118
    const/4 v5, 0x0

    .line 119
    const-string v1, "unregistered-instance"

    .line 120
    .line 121
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 122
    .line 123
    const/4 v3, 0x0

    .line 124
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 125
    .line 126
    .line 127
    throw v0
.end method

.method public final getInt(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Ll71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Ll71;

    .line 7
    .line 8
    iget v1, v0, Ll71;->a0:I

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
    iput v1, v0, Ll71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Ll71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Ll71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Ll71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Ll71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p3, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p3, p2}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    const/4 p3, 0x0

    .line 63
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    check-cast p2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 71
    .line 72
    iput v3, v0, Ll71;->a0:I

    .line 73
    .line 74
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->getInt(Ljava/lang/String;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 78
    if-ne p0, v1, :cond_3

    .line 79
    .line 80
    return-object v1

    .line 81
    :cond_3
    return-object p0

    .line 82
    :catch_0
    move-exception v0

    .line 83
    move-object p0, v0

    .line 84
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 85
    .line 86
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p3

    .line 94
    sget-object v0, Lup0;->d:Lup0;

    .line 95
    .line 96
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-virtual {v0, v1}, Lup0;->m(Ljava/lang/Object;)[B

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 112
    .line 113
    .line 114
    throw p1

    .line 115
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 116
    .line 117
    const/4 v4, 0x4

    .line 118
    const/4 v5, 0x0

    .line 119
    const-string v1, "unregistered-instance"

    .line 120
    .line 121
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 122
    .line 123
    const/4 v3, 0x0

    .line 124
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 125
    .line 126
    .line 127
    throw v0
.end method

.method public final getKeys([BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Lkotlin/coroutines/Continuation<",
            "-[B>;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p2, Lm71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p2

    .line 6
    check-cast v0, Lm71;

    .line 7
    .line 8
    iget v1, v0, Lm71;->b0:I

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
    iput v1, v0, Lm71;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lm71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p2}, Lm71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p2, v0, Lm71;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lm71;->b0:I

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
    iget-object p0, v0, Lm71;->Y:Lup0;

    .line 39
    .line 40
    :try_start_0
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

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
    invoke-static {p2}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 55
    .line 56
    if-eqz p0, :cond_4

    .line 57
    .line 58
    :try_start_1
    sget-object p2, Lup0;->d:Lup0;

    .line 59
    .line 60
    invoke-virtual {p2, p1}, Lup0;->l([B)Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    const/4 v2, 0x0

    .line 65
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v2

    .line 69
    check-cast v2, Ljava/util/List;

    .line 70
    .line 71
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    move-result-object p1

    .line 75
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 76
    .line 77
    .line 78
    check-cast p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 79
    .line 80
    iput-object p2, v0, Lm71;->Y:Lup0;

    .line 81
    .line 82
    iput v3, v0, Lm71;->b0:I

    .line 83
    .line 84
    invoke-interface {p0, v2, p1, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->getKeys(Ljava/util/List;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    if-ne p0, v1, :cond_3

    .line 89
    .line 90
    return-object v1

    .line 91
    :cond_3
    move-object v6, p2

    .line 92
    move-object p2, p0

    .line 93
    move-object p0, v6

    .line 94
    :goto_1
    invoke-virtual {p0, p2}, Lup0;->m(Ljava/lang/Object;)[B

    .line 95
    .line 96
    .line 97
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 98
    return-object p0

    .line 99
    :catch_0
    move-exception v0

    .line 100
    move-object p0, v0

    .line 101
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 102
    .line 103
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 104
    .line 105
    .line 106
    move-result-object p2

    .line 107
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    sget-object v1, Lup0;->d:Lup0;

    .line 112
    .line 113
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    invoke-virtual {v1, v2}, Lup0;->m(Ljava/lang/Object;)[B

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    invoke-direct {p1, p2, v0, v1}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 122
    .line 123
    .line 124
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 129
    .line 130
    .line 131
    throw p1

    .line 132
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 133
    .line 134
    const/4 v4, 0x4

    .line 135
    const/4 v5, 0x0

    .line 136
    const-string v1, "unregistered-instance"

    .line 137
    .line 138
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 139
    .line 140
    const/4 v3, 0x0

    .line 141
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 142
    .line 143
    .line 144
    throw v0
.end method

.method public final getPlatformEncodedStringList(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    instance-of v0, p3, Ln71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Ln71;

    .line 7
    .line 8
    iget v1, v0, Ln71;->b0:I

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
    iput v1, v0, Ln71;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Ln71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Ln71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Ln71;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Ln71;->b0:I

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
    iget-object p0, v0, Ln71;->Y:Lup0;

    .line 39
    .line 40
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 55
    .line 56
    if-eqz p0, :cond_4

    .line 57
    .line 58
    :try_start_1
    sget-object p3, Lup0;->d:Lup0;

    .line 59
    .line 60
    invoke-virtual {p3, p2}, Lup0;->l([B)Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object p2

    .line 64
    const/4 v2, 0x0

    .line 65
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    check-cast p2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 73
    .line 74
    iput-object p3, v0, Ln71;->Y:Lup0;

    .line 75
    .line 76
    iput v3, v0, Ln71;->b0:I

    .line 77
    .line 78
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->getPlatformEncodedStringList(Ljava/lang/String;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    if-ne p0, v1, :cond_3

    .line 83
    .line 84
    return-object v1

    .line 85
    :cond_3
    move-object v6, p3

    .line 86
    move-object p3, p0

    .line 87
    move-object p0, v6

    .line 88
    :goto_1
    invoke-virtual {p0, p3}, Lup0;->m(Ljava/lang/Object;)[B

    .line 89
    .line 90
    .line 91
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 92
    return-object p0

    .line 93
    :catch_0
    move-exception v0

    .line 94
    move-object p0, v0

    .line 95
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 96
    .line 97
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p2

    .line 101
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p3

    .line 105
    sget-object v0, Lup0;->d:Lup0;

    .line 106
    .line 107
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v1

    .line 111
    invoke-virtual {v0, v1}, Lup0;->m(Ljava/lang/Object;)[B

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 123
    .line 124
    .line 125
    throw p1

    .line 126
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 127
    .line 128
    const/4 v4, 0x4

    .line 129
    const/4 v5, 0x0

    .line 130
    const-string v1, "unregistered-instance"

    .line 131
    .line 132
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 133
    .line 134
    const/4 v3, 0x0

    .line 135
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 136
    .line 137
    .line 138
    throw v0
.end method

.method public final getString(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Lo71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lo71;

    .line 7
    .line 8
    iget v1, v0, Lo71;->a0:I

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
    iput v1, v0, Lo71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lo71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lo71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lo71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lo71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p3, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p3, p2}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    const/4 p3, 0x0

    .line 63
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p2

    .line 67
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    check-cast p2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 71
    .line 72
    iput v3, v0, Lo71;->a0:I

    .line 73
    .line 74
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->getString(Ljava/lang/String;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 78
    if-ne p0, v1, :cond_3

    .line 79
    .line 80
    return-object v1

    .line 81
    :cond_3
    return-object p0

    .line 82
    :catch_0
    move-exception v0

    .line 83
    move-object p0, v0

    .line 84
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 85
    .line 86
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p2

    .line 90
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p3

    .line 94
    sget-object v0, Lup0;->d:Lup0;

    .line 95
    .line 96
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-virtual {v0, v1}, Lup0;->m(Ljava/lang/Object;)[B

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 108
    .line 109
    .line 110
    move-result-object p0

    .line 111
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 112
    .line 113
    .line 114
    throw p1

    .line 115
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 116
    .line 117
    const/4 v4, 0x4

    .line 118
    const/4 v5, 0x0

    .line 119
    const-string v1, "unregistered-instance"

    .line 120
    .line 121
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 122
    .line 123
    const/4 v3, 0x0

    .line 124
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 125
    .line 126
    .line 127
    throw v0
.end method

.method public final getStringList(Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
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
    instance-of v0, p3, Lp71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lp71;

    .line 7
    .line 8
    iget v1, v0, Lp71;->b0:I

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
    iput v1, v0, Lp71;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lp71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lp71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lp71;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lp71;->b0:I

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
    iget-object p0, v0, Lp71;->Y:Lup0;

    .line 39
    .line 40
    :try_start_0
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 55
    .line 56
    if-eqz p0, :cond_4

    .line 57
    .line 58
    :try_start_1
    sget-object p3, Lup0;->d:Lup0;

    .line 59
    .line 60
    invoke-virtual {p3, p2}, Lup0;->l([B)Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object p2

    .line 64
    const/4 v2, 0x0

    .line 65
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p2

    .line 69
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    check-cast p2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 73
    .line 74
    iput-object p3, v0, Lp71;->Y:Lup0;

    .line 75
    .line 76
    iput v3, v0, Lp71;->b0:I

    .line 77
    .line 78
    invoke-interface {p0, p1, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->getStringList(Ljava/lang/String;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    if-ne p0, v1, :cond_3

    .line 83
    .line 84
    return-object v1

    .line 85
    :cond_3
    move-object v6, p3

    .line 86
    move-object p3, p0

    .line 87
    move-object p0, v6

    .line 88
    :goto_1
    invoke-virtual {p0, p3}, Lup0;->m(Ljava/lang/Object;)[B

    .line 89
    .line 90
    .line 91
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 92
    return-object p0

    .line 93
    :catch_0
    move-exception v0

    .line 94
    move-object p0, v0

    .line 95
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 96
    .line 97
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p2

    .line 101
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p3

    .line 105
    sget-object v0, Lup0;->d:Lup0;

    .line 106
    .line 107
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v1

    .line 111
    invoke-virtual {v0, v1}, Lup0;->m(Ljava/lang/Object;)[B

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 123
    .line 124
    .line 125
    throw p1

    .line 126
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 127
    .line 128
    const/4 v4, 0x4

    .line 129
    const/4 v5, 0x0

    .line 130
    const-string v1, "unregistered-instance"

    .line 131
    .line 132
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 133
    .line 134
    const/4 v3, 0x0

    .line 135
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 136
    .line 137
    .line 138
    throw v0
.end method

.method public final register(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lr50;Ljava/lang/String;)V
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
    sget-object v0, Ltp0;->a:Ltp0;

    .line 11
    .line 12
    invoke-virtual {v0, p2}, Ltp0;->b(Lr50;)J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    invoke-direct {p0, p1, v0, v1, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->registerWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;JLjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public final register(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lv40;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    sget-object v0, Ltp0;->a:Ltp0;

    invoke-virtual {v0, p2}, Ltp0;->a(Lv40;)J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->registerWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;JLjava/lang/String;)V

    return-void
.end method

.method public final setBool(Ljava/lang/String;Z[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p4, Lq71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lq71;

    .line 7
    .line 8
    iget v1, v0, Lq71;->a0:I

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
    iput v1, v0, Lq71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lq71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p4}, Lq71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p4, v0, Lq71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lq71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    goto :goto_1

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p4, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p4, p3}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p3

    .line 62
    const/4 p4, 0x0

    .line 63
    invoke-interface {p3, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p3

    .line 67
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    check-cast p3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 71
    .line 72
    iput v3, v0, Lq71;->a0:I

    .line 73
    .line 74
    invoke-interface {p0, p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->setBool(Ljava/lang/String;ZLio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 78
    if-ne p0, v1, :cond_3

    .line 79
    .line 80
    return-object v1

    .line 81
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 82
    .line 83
    return-object p0

    .line 84
    :catch_0
    move-exception v0

    .line 85
    move-object p0, v0

    .line 86
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 87
    .line 88
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p2

    .line 92
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p3

    .line 96
    sget-object p4, Lup0;->d:Lup0;

    .line 97
    .line 98
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-virtual {p4, v0}, Lup0;->m(Ljava/lang/Object;)[B

    .line 103
    .line 104
    .line 105
    move-result-object p4

    .line 106
    invoke-direct {p1, p2, p3, p4}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 114
    .line 115
    .line 116
    throw p1

    .line 117
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 118
    .line 119
    const/4 v4, 0x4

    .line 120
    const/4 v5, 0x0

    .line 121
    const-string v1, "unregistered-instance"

    .line 122
    .line 123
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 124
    .line 125
    const/4 v3, 0x0

    .line 126
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 127
    .line 128
    .line 129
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
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p3, Lr71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lr71;

    .line 7
    .line 8
    iget v1, v0, Lr71;->a0:I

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
    iput v1, v0, Lr71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lr71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lr71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lr71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lr71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    goto :goto_1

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p3, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p3, p2}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p2

    .line 62
    const/4 p3, 0x0

    .line 63
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p3

    .line 67
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    check-cast p3, Ljava/util/List;

    .line 71
    .line 72
    invoke-interface {p2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 73
    .line 74
    .line 75
    move-result-object p2

    .line 76
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 77
    .line 78
    .line 79
    check-cast p2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 80
    .line 81
    iput v3, v0, Lr71;->a0:I

    .line 82
    .line 83
    invoke-interface {p0, p1, p3, p2, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->setDeprecatedStringList(Ljava/lang/String;Ljava/util/List;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 87
    if-ne p0, v1, :cond_3

    .line 88
    .line 89
    return-object v1

    .line 90
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 91
    .line 92
    return-object p0

    .line 93
    :catch_0
    move-exception v0

    .line 94
    move-object p0, v0

    .line 95
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 96
    .line 97
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p2

    .line 101
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 102
    .line 103
    .line 104
    move-result-object p3

    .line 105
    sget-object v0, Lup0;->d:Lup0;

    .line 106
    .line 107
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v1

    .line 111
    invoke-virtual {v0, v1}, Lup0;->m(Ljava/lang/Object;)[B

    .line 112
    .line 113
    .line 114
    move-result-object v0

    .line 115
    invoke-direct {p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 119
    .line 120
    .line 121
    move-result-object p0

    .line 122
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 123
    .line 124
    .line 125
    throw p1

    .line 126
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 127
    .line 128
    const/4 v4, 0x4

    .line 129
    const/4 v5, 0x0

    .line 130
    const-string v1, "unregistered-instance"

    .line 131
    .line 132
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 133
    .line 134
    const/4 v3, 0x0

    .line 135
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 136
    .line 137
    .line 138
    throw v0
.end method

.method public final setDouble(Ljava/lang/String;D[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "D[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p5, Ls71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p5

    .line 6
    check-cast v0, Ls71;

    .line 7
    .line 8
    iget v1, v0, Ls71;->a0:I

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
    iput v1, v0, Ls71;->a0:I

    .line 18
    .line 19
    :goto_0
    move-object p5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Ls71;

    .line 22
    .line 23
    invoke-direct {v0, p0, p5}, Ls71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object v0, p5, Ls71;->Y:Ljava/lang/Object;

    .line 28
    .line 29
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iget v2, p5, Ls71;->a0:I

    .line 34
    .line 35
    const/4 v3, 0x1

    .line 36
    if-eqz v2, :cond_2

    .line 37
    .line 38
    if-ne v2, v3, :cond_1

    .line 39
    .line 40
    :try_start_0
    invoke-static {v0}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    .line 42
    .line 43
    goto :goto_2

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
    invoke-static {v0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 55
    .line 56
    if-eqz p0, :cond_4

    .line 57
    .line 58
    :try_start_1
    sget-object v0, Lup0;->d:Lup0;

    .line 59
    .line 60
    invoke-virtual {v0, p4}, Lup0;->l([B)Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object p4

    .line 64
    const/4 v0, 0x0

    .line 65
    invoke-interface {p4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p4

    .line 69
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    check-cast p4, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 73
    .line 74
    iput v3, p5, Ls71;->a0:I

    .line 75
    .line 76
    invoke-interface/range {p0 .. p5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->setDouble(Ljava/lang/String;DLio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 80
    if-ne p0, v1, :cond_3

    .line 81
    .line 82
    return-object v1

    .line 83
    :cond_3
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 84
    .line 85
    return-object p0

    .line 86
    :catch_0
    move-exception v0

    .line 87
    move-object p0, v0

    .line 88
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 89
    .line 90
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p2

    .line 94
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p3

    .line 98
    sget-object p4, Lup0;->d:Lup0;

    .line 99
    .line 100
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object p5

    .line 104
    invoke-virtual {p4, p5}, Lup0;->m(Ljava/lang/Object;)[B

    .line 105
    .line 106
    .line 107
    move-result-object p4

    .line 108
    invoke-direct {p1, p2, p3, p4}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 116
    .line 117
    .line 118
    throw p1

    .line 119
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 120
    .line 121
    const/4 v4, 0x4

    .line 122
    const/4 v5, 0x0

    .line 123
    const-string v1, "unregistered-instance"

    .line 124
    .line 125
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 126
    .line 127
    const/4 v3, 0x0

    .line 128
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 129
    .line 130
    .line 131
    throw v0
.end method

.method public final setEncodedStringList(Ljava/lang/String;Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p4, Lt71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lt71;

    .line 7
    .line 8
    iget v1, v0, Lt71;->a0:I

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
    iput v1, v0, Lt71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lt71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p4}, Lt71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p4, v0, Lt71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lt71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    goto :goto_1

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p4, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p4, p3}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p3

    .line 62
    const/4 p4, 0x0

    .line 63
    invoke-interface {p3, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p3

    .line 67
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    check-cast p3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 71
    .line 72
    iput v3, v0, Lt71;->a0:I

    .line 73
    .line 74
    invoke-interface {p0, p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->setEncodedStringList(Ljava/lang/String;Ljava/lang/String;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 78
    if-ne p0, v1, :cond_3

    .line 79
    .line 80
    return-object v1

    .line 81
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 82
    .line 83
    return-object p0

    .line 84
    :catch_0
    move-exception v0

    .line 85
    move-object p0, v0

    .line 86
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 87
    .line 88
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p2

    .line 92
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p3

    .line 96
    sget-object p4, Lup0;->d:Lup0;

    .line 97
    .line 98
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-virtual {p4, v0}, Lup0;->m(Ljava/lang/Object;)[B

    .line 103
    .line 104
    .line 105
    move-result-object p4

    .line 106
    invoke-direct {p1, p2, p3, p4}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 114
    .line 115
    .line 116
    throw p1

    .line 117
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 118
    .line 119
    const/4 v4, 0x4

    .line 120
    const/4 v5, 0x0

    .line 121
    const-string v1, "unregistered-instance"

    .line 122
    .line 123
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 124
    .line 125
    const/4 v3, 0x0

    .line 126
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 127
    .line 128
    .line 129
    throw v0
.end method

.method public final setInt(Ljava/lang/String;J[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "J[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p5, Lu71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p5

    .line 6
    check-cast v0, Lu71;

    .line 7
    .line 8
    iget v1, v0, Lu71;->a0:I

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
    iput v1, v0, Lu71;->a0:I

    .line 18
    .line 19
    :goto_0
    move-object p5, v0

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    new-instance v0, Lu71;

    .line 22
    .line 23
    invoke-direct {v0, p0, p5}, Lu71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :goto_1
    iget-object v0, p5, Lu71;->Y:Ljava/lang/Object;

    .line 28
    .line 29
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v1

    .line 33
    iget v2, p5, Lu71;->a0:I

    .line 34
    .line 35
    const/4 v3, 0x1

    .line 36
    if-eqz v2, :cond_2

    .line 37
    .line 38
    if-ne v2, v3, :cond_1

    .line 39
    .line 40
    :try_start_0
    invoke-static {v0}, Lkotlin/a;->b(Ljava/lang/Object;)V
    :try_end_0
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

    .line 41
    .line 42
    .line 43
    goto :goto_2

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
    invoke-static {v0}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 55
    .line 56
    if-eqz p0, :cond_4

    .line 57
    .line 58
    :try_start_1
    sget-object v0, Lup0;->d:Lup0;

    .line 59
    .line 60
    invoke-virtual {v0, p4}, Lup0;->l([B)Ljava/util/List;

    .line 61
    .line 62
    .line 63
    move-result-object p4

    .line 64
    const/4 v0, 0x0

    .line 65
    invoke-interface {p4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object p4

    .line 69
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 70
    .line 71
    .line 72
    check-cast p4, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 73
    .line 74
    iput v3, p5, Lu71;->a0:I

    .line 75
    .line 76
    invoke-interface/range {p0 .. p5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->setInt(Ljava/lang/String;JLio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 80
    if-ne p0, v1, :cond_3

    .line 81
    .line 82
    return-object v1

    .line 83
    :cond_3
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 84
    .line 85
    return-object p0

    .line 86
    :catch_0
    move-exception v0

    .line 87
    move-object p0, v0

    .line 88
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 89
    .line 90
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p2

    .line 94
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p3

    .line 98
    sget-object p4, Lup0;->d:Lup0;

    .line 99
    .line 100
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object p5

    .line 104
    invoke-virtual {p4, p5}, Lup0;->m(Ljava/lang/Object;)[B

    .line 105
    .line 106
    .line 107
    move-result-object p4

    .line 108
    invoke-direct {p1, p2, p3, p4}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 109
    .line 110
    .line 111
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 112
    .line 113
    .line 114
    move-result-object p0

    .line 115
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 116
    .line 117
    .line 118
    throw p1

    .line 119
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 120
    .line 121
    const/4 v4, 0x4

    .line 122
    const/4 v5, 0x0

    .line 123
    const-string v1, "unregistered-instance"

    .line 124
    .line 125
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 126
    .line 127
    const/4 v3, 0x0

    .line 128
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 129
    .line 130
    .line 131
    throw v0
.end method

.method public final setString(Ljava/lang/String;Ljava/lang/String;[BLkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "[B",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1
    instance-of v0, p4, Lv71;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p4

    .line 6
    check-cast v0, Lv71;

    .line 7
    .line 8
    iget v1, v0, Lv71;->a0:I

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
    iput v1, v0, Lv71;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lv71;

    .line 21
    .line 22
    invoke-direct {v0, p0, p4}, Lv71;-><init>(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;Lkotlin/coroutines/Continuation;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p4, v0, Lv71;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lv71;->a0:I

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
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    .line 40
    .line 41
    goto :goto_1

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
    iget-object p0, p0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->api:Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;

    .line 53
    .line 54
    if-eqz p0, :cond_4

    .line 55
    .line 56
    :try_start_1
    sget-object p4, Lup0;->d:Lup0;

    .line 57
    .line 58
    invoke-virtual {p4, p3}, Lup0;->l([B)Ljava/util/List;

    .line 59
    .line 60
    .line 61
    move-result-object p3

    .line 62
    const/4 p4, 0x0

    .line 63
    invoke-interface {p3, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p3

    .line 67
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    check-cast p3, Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;

    .line 71
    .line 72
    iput v3, v0, Lv71;->a0:I

    .line 73
    .line 74
    invoke-interface {p0, p1, p2, p3, v0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;->setString(Ljava/lang/String;Ljava/lang/String;Lio/flutter/plugins/sharedpreferences/SharedPreferencesPigeonOptions;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p0
    :try_end_1
    .catch Lio/flutter/plugins/sharedpreferences/SharedPreferencesError; {:try_start_1 .. :try_end_1} :catch_0

    .line 78
    if-ne p0, v1, :cond_3

    .line 79
    .line 80
    return-object v1

    .line 81
    :cond_3
    :goto_1
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 82
    .line 83
    return-object p0

    .line 84
    :catch_0
    move-exception v0

    .line 85
    move-object p0, v0

    .line 86
    new-instance p1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 87
    .line 88
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getCode()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object p2

    .line 92
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getMessage()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p3

    .line 96
    sget-object p4, Lup0;->d:Lup0;

    .line 97
    .line 98
    invoke-virtual {p0}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;->getDetails()Ljava/lang/Object;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-virtual {p4, v0}, Lup0;->m(Ljava/lang/Object;)[B

    .line 103
    .line 104
    .line 105
    move-result-object p4

    .line 106
    invoke-direct {p1, p2, p3, p4}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p0}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    .line 110
    .line 111
    .line 112
    move-result-object p0

    .line 113
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->setStackTrace([Ljava/lang/StackTraceElement;)V

    .line 114
    .line 115
    .line 116
    throw p1

    .line 117
    :cond_4
    new-instance v0, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;

    .line 118
    .line 119
    const/4 v4, 0x4

    .line 120
    const/4 v5, 0x0

    .line 121
    const-string v1, "unregistered-instance"

    .line 122
    .line 123
    const-string v2, "SharedPreferencesAsyncApi has not been registered."

    .line 124
    .line 125
    const/4 v3, 0x0

    .line 126
    invoke-direct/range {v0 .. v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesError;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;ILuu;)V

    .line 127
    .line 128
    .line 129
    throw v0
.end method

.method public final unregister(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lr50;Ljava/lang/String;)V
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
    sget-object v0, Ltp0;->a:Ltp0;

    .line 11
    .line 12
    invoke-virtual {v0, p2}, Ltp0;->b(Lr50;)J

    .line 13
    .line 14
    .line 15
    move-result-wide v0

    .line 16
    invoke-direct {p0, p1, v0, v1, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->unregisterWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;JLjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public final unregister(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;Lv40;Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    sget-object v0, Ltp0;->a:Ltp0;

    invoke-virtual {v0, p2}, Ltp0;->a(Lv40;)J

    move-result-wide v0

    invoke-direct {p0, p1, v0, v1, p3}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->unregisterWithKey(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApi;JLjava/lang/String;)V

    return-void
.end method
