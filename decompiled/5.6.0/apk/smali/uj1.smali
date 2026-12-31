.class public final Luj1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ld11;


# instance fields
.field public final synthetic V:Lyj1;


# direct methods
.method public constructor <init>(Lyj1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Luj1;->V:Lyj1;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final d(Lk11;JLx2;)V
    .locals 1

    .line 1
    iget-object p2, p0, Luj1;->V:Lyj1;

    .line 2
    .line 3
    iget-object p2, p2, Lyj1;->q:Lk5;

    .line 4
    .line 5
    iget p2, p2, Lk5;->a:I

    .line 6
    .line 7
    if-nez p2, :cond_0

    .line 8
    .line 9
    goto :goto_1

    .line 10
    :cond_0
    sget-object p2, Lhf1;->b:Lzp0;

    .line 11
    .line 12
    invoke-interface {p1, p2}, Lbq0;->b(Lzp0;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    check-cast p1, Ljava/lang/Integer;

    .line 17
    .line 18
    if-eqz p1, :cond_3

    .line 19
    .line 20
    iget-object p2, p0, Luj1;->V:Lyj1;

    .line 21
    .line 22
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 23
    .line 24
    .line 25
    move-result p1

    .line 26
    iget-object p3, p2, Lyj1;->c:Ljava/lang/Object;

    .line 27
    .line 28
    monitor-enter p3

    .line 29
    :try_start_0
    iget-object p2, p2, Lyj1;->f:Ls4;

    .line 30
    .line 31
    :goto_0
    invoke-virtual {p2}, Ls4;->isEmpty()Z

    .line 32
    .line 33
    .line 34
    move-result p4

    .line 35
    if-nez p4, :cond_2

    .line 36
    .line 37
    invoke-virtual {p2}, Ls4;->first()Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object p4

    .line 41
    check-cast p4, Lvj1;

    .line 42
    .line 43
    iget p4, p4, Lvj1;->a:I

    .line 44
    .line 45
    if-gt p4, p1, :cond_2

    .line 46
    .line 47
    invoke-virtual {p2}, Ls4;->first()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object p4

    .line 51
    check-cast p4, Lvj1;

    .line 52
    .line 53
    iget-object p4, p4, Lvj1;->b:Lzm;

    .line 54
    .line 55
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 56
    .line 57
    invoke-virtual {p4, v0}, Lej0;->S(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    invoke-virtual {p2}, Ls4;->isEmpty()Z

    .line 61
    .line 62
    .line 63
    move-result p4

    .line 64
    if-nez p4, :cond_1

    .line 65
    .line 66
    const/4 p4, 0x0

    .line 67
    invoke-virtual {p2, p4}, Lr;->remove(I)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    iget-object p4, p0, Luj1;->V:Lyj1;

    .line 71
    .line 72
    iget-object p4, p4, Lyj1;->q:Lk5;

    .line 73
    .line 74
    invoke-virtual {p4}, Lk5;->a()I

    .line 75
    .line 76
    .line 77
    goto :goto_0

    .line 78
    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    .line 79
    .line 80
    const-string p1, "List is empty."

    .line 81
    .line 82
    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    throw p0

    .line 86
    :cond_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    .line 88
    monitor-exit p3

    .line 89
    return-void

    .line 90
    :catchall_0
    move-exception p0

    .line 91
    monitor-exit p3

    .line 92
    throw p0

    .line 93
    :cond_3
    :goto_1
    return-void
.end method

.method public final r(Lk11;JLj11;)V
    .locals 3

    .line 1
    const-string p2, "Failed in framework level"

    .line 2
    .line 3
    iget-object p3, p0, Luj1;->V:Lyj1;

    .line 4
    .line 5
    iget-object p3, p3, Lyj1;->q:Lk5;

    .line 6
    .line 7
    iget p3, p3, Lk5;->a:I

    .line 8
    .line 9
    if-nez p3, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    const-string p3, " with CaptureFailure.reason = "

    .line 13
    .line 14
    sget-object v0, Lhf1;->b:Lzp0;

    .line 15
    .line 16
    invoke-interface {p1, v0}, Lbq0;->b(Lzp0;)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    check-cast p1, Ljava/lang/Integer;

    .line 21
    .line 22
    if-eqz p1, :cond_3

    .line 23
    .line 24
    iget-object v0, p0, Luj1;->V:Lyj1;

    .line 25
    .line 26
    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    iget-object v1, v0, Lyj1;->c:Ljava/lang/Object;

    .line 31
    .line 32
    monitor-enter v1

    .line 33
    :try_start_0
    iget-object v0, v0, Lyj1;->f:Ls4;

    .line 34
    .line 35
    invoke-interface {p4}, Lj11;->C()I

    .line 36
    .line 37
    .line 38
    move-result p4

    .line 39
    new-instance v2, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    invoke-direct {v2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p3

    .line 51
    invoke-virtual {p2, p3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p2

    .line 55
    new-instance p3, Ljava/lang/Throwable;

    .line 56
    .line 57
    invoke-direct {p3, p2}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    :goto_0
    invoke-virtual {v0}, Ls4;->isEmpty()Z

    .line 61
    .line 62
    .line 63
    move-result p2

    .line 64
    if-nez p2, :cond_2

    .line 65
    .line 66
    invoke-virtual {v0}, Ls4;->first()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object p2

    .line 70
    check-cast p2, Lvj1;

    .line 71
    .line 72
    iget p2, p2, Lvj1;->a:I

    .line 73
    .line 74
    if-gt p2, p1, :cond_2

    .line 75
    .line 76
    invoke-virtual {v0}, Ls4;->first()Ljava/lang/Object;

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    check-cast p2, Lvj1;

    .line 81
    .line 82
    iget-object p2, p2, Lvj1;->b:Lzm;

    .line 83
    .line 84
    invoke-virtual {p2, p3}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 85
    .line 86
    .line 87
    invoke-virtual {v0}, Ls4;->isEmpty()Z

    .line 88
    .line 89
    .line 90
    move-result p2

    .line 91
    if-nez p2, :cond_1

    .line 92
    .line 93
    const/4 p2, 0x0

    .line 94
    invoke-virtual {v0, p2}, Lr;->remove(I)Ljava/lang/Object;

    .line 95
    .line 96
    .line 97
    iget-object p2, p0, Luj1;->V:Lyj1;

    .line 98
    .line 99
    iget-object p2, p2, Lyj1;->q:Lk5;

    .line 100
    .line 101
    invoke-virtual {p2}, Lk5;->a()I

    .line 102
    .line 103
    .line 104
    goto :goto_0

    .line 105
    :cond_1
    new-instance p0, Ljava/util/NoSuchElementException;

    .line 106
    .line 107
    const-string p1, "List is empty."

    .line 108
    .line 109
    invoke-direct {p0, p1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw p0

    .line 113
    :cond_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    .line 115
    monitor-exit v1

    .line 116
    return-void

    .line 117
    :catchall_0
    move-exception p0

    .line 118
    monitor-exit v1

    .line 119
    throw p0

    .line 120
    :cond_3
    :goto_1
    return-void
.end method
