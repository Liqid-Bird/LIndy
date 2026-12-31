.class public final Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar$Companion;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# virtual methods
.method public final pigeonEngineKeyOf(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;)J
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->access$getEngineKey$p(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;)J

    .line 5
    .line 6
    .line 7
    move-result-wide p0

    .line 8
    return-wide p0
.end method

.method public final pigeonResolveInstance(JJLjava/lang/String;)Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;
    .locals 7

    .line 1
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget-object p0, Lvp0;->a:Ljava/util/LinkedHashMap;

    .line 5
    .line 6
    monitor-enter p0

    .line 7
    :try_start_0
    invoke-virtual {p0, p5}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p5

    .line 11
    check-cast p5, Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    if-nez p5, :cond_0

    .line 15
    .line 16
    monitor-exit p0

    .line 17
    return-object v0

    .line 18
    :cond_0
    const-wide/high16 v1, -0x8000000000000000L

    .line 19
    .line 20
    cmp-long v3, p1, v1

    .line 21
    .line 22
    if-eqz v3, :cond_3

    .line 23
    .line 24
    :try_start_1
    invoke-interface {p5}, Ljava/util/List;->size()I

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    invoke-interface {p5, v3}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    :cond_1
    invoke-interface {v3}, Ljava/util/ListIterator;->hasPrevious()Z

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-eqz v4, :cond_2

    .line 37
    .line 38
    invoke-interface {v3}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    move-object v5, v4

    .line 43
    check-cast v5, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 44
    .line 45
    invoke-static {v5}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->access$getEngineKey$p(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;)J

    .line 46
    .line 47
    .line 48
    move-result-wide v5

    .line 49
    cmp-long v5, v5, p1

    .line 50
    .line 51
    if-nez v5, :cond_1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :catchall_0
    move-exception p1

    .line 55
    goto :goto_6

    .line 56
    :cond_2
    move-object v4, v0

    .line 57
    :goto_0
    check-cast v4, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_3
    move-object v4, v0

    .line 61
    :goto_1
    cmp-long p1, p3, v1

    .line 62
    .line 63
    if-eqz p1, :cond_6

    .line 64
    .line 65
    invoke-interface {p5}, Ljava/util/List;->size()I

    .line 66
    .line 67
    .line 68
    move-result p1

    .line 69
    invoke-interface {p5, p1}, Ljava/util/List;->listIterator(I)Ljava/util/ListIterator;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    :cond_4
    invoke-interface {p1}, Ljava/util/ListIterator;->hasPrevious()Z

    .line 74
    .line 75
    .line 76
    move-result p2

    .line 77
    if-eqz p2, :cond_5

    .line 78
    .line 79
    invoke-interface {p1}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object p2

    .line 83
    move-object v1, p2

    .line 84
    check-cast v1, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 85
    .line 86
    invoke-static {v1}, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;->access$getEngineKey$p(Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;)J

    .line 87
    .line 88
    .line 89
    move-result-wide v1

    .line 90
    cmp-long v1, v1, p3

    .line 91
    .line 92
    if-nez v1, :cond_4

    .line 93
    .line 94
    goto :goto_2

    .line 95
    :cond_5
    move-object p2, v0

    .line 96
    :goto_2
    check-cast p2, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;

    .line 97
    .line 98
    goto :goto_3

    .line 99
    :cond_6
    move-object p2, v0

    .line 100
    :goto_3
    if-nez v4, :cond_9

    .line 101
    .line 102
    if-nez p2, :cond_8

    .line 103
    .line 104
    invoke-interface {p5}, Ljava/util/List;->isEmpty()Z

    .line 105
    .line 106
    .line 107
    move-result p1

    .line 108
    if-eqz p1, :cond_7

    .line 109
    .line 110
    goto :goto_4

    .line 111
    :cond_7
    invoke-interface {p5}, Ljava/util/List;->size()I

    .line 112
    .line 113
    .line 114
    move-result p1

    .line 115
    add-int/lit8 p1, p1, -0x1

    .line 116
    .line 117
    invoke-interface {p5, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v0

    .line 121
    :goto_4
    move-object v4, v0

    .line 122
    check-cast v4, Lio/flutter/plugins/sharedpreferences/SharedPreferencesAsyncApiRegistrar;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 123
    .line 124
    goto :goto_5

    .line 125
    :cond_8
    move-object v4, p2

    .line 126
    :cond_9
    :goto_5
    monitor-exit p0

    .line 127
    return-object v4

    .line 128
    :goto_6
    monitor-exit p0

    .line 129
    throw p1
.end method
