.class public final Lo30;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ldj1;


# instance fields
.field public final a:Lpb1;

.field public b:Lkj1;

.field public volatile c:I

.field public d:Lzm;


# direct methods
.method public constructor <init>(Lig;Lpb1;Lnk1;Lfh1;Lbj2;)V
    .locals 0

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
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object p2, p0, Lo30;->a:Lpb1;

    .line 17
    .line 18
    const/4 p1, 0x2

    .line 19
    iput p1, p0, Lo30;->c:I

    .line 20
    .line 21
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 22
    .line 23
    invoke-static {p0}, Lt82;->a(Ljava/lang/Object;)Lzm;

    .line 24
    .line 25
    .line 26
    return-void
.end method


# virtual methods
.method public final a(Lap;)Ljava/lang/Object;
    .locals 5

    .line 1
    instance-of v0, p1, Ln30;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p1

    .line 6
    check-cast v0, Ln30;

    .line 7
    .line 8
    iget v1, v0, Ln30;->b0:I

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
    iput v1, v0, Ln30;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Ln30;

    .line 21
    .line 22
    invoke-direct {v0, p0, p1}, Ln30;-><init>(Lo30;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p1, v0, Ln30;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Ln30;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x1

    .line 34
    const-string v4, "CXCP"

    .line 35
    .line 36
    if-eqz v2, :cond_2

    .line 37
    .line 38
    if-ne v2, v3, :cond_1

    .line 39
    .line 40
    iget p0, v0, Ln30;->Y:I

    .line 41
    .line 42
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 47
    .line 48
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    const/4 p0, 0x0

    .line 52
    return-object p0

    .line 53
    :cond_2
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    invoke-static {v4}, Lnf2;->e(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    if-eqz p1, :cond_3

    .line 61
    .line 62
    const-string p1, "FlashControl: Waiting for any ongoing update to be completed"

    .line 63
    .line 64
    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    :cond_3
    iget p1, p0, Lo30;->c:I

    .line 68
    .line 69
    iget-object p0, p0, Lo30;->d:Lzm;

    .line 70
    .line 71
    if-eqz p0, :cond_4

    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_4
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 75
    .line 76
    invoke-static {p0}, Lt82;->a(Ljava/lang/Object;)Lzm;

    .line 77
    .line 78
    .line 79
    move-result-object p0

    .line 80
    :goto_1
    iput p1, v0, Ln30;->Y:I

    .line 81
    .line 82
    iput v3, v0, Ln30;->b0:I

    .line 83
    .line 84
    invoke-virtual {p0, v0}, Lej0;->w(Lap;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    if-ne p0, v1, :cond_5

    .line 89
    .line 90
    return-object v1

    .line 91
    :cond_5
    move p0, p1

    .line 92
    :goto_2
    invoke-static {v4}, Lnf2;->e(Ljava/lang/String;)Z

    .line 93
    .line 94
    .line 95
    move-result p1

    .line 96
    if-eqz p1, :cond_6

    .line 97
    .line 98
    new-instance p1, Ljava/lang/StringBuilder;

    .line 99
    .line 100
    const-string v0, "awaitFlashModeUpdate: initialFlashMode = "

    .line 101
    .line 102
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    invoke-static {v4, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .line 114
    .line 115
    :cond_6
    new-instance p1, Ljava/lang/Integer;

    .line 116
    .line 117
    invoke-direct {p1, p0}, Ljava/lang/Integer;-><init>(I)V

    .line 118
    .line 119
    .line 120
    return-object p1
.end method

.method public final b(Lkj1;)V
    .locals 1

    .line 1
    iput-object p1, p0, Lo30;->b:Lkj1;

    .line 2
    .line 3
    iget p1, p0, Lo30;->c:I

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    invoke-virtual {p0, p1, v0}, Lo30;->c(IZ)Lzm;

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final c(IZ)Lzm;
    .locals 3

    .line 1
    const-string v0, "CXCP"

    .line 2
    .line 3
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const-string v0, "CXCP"

    .line 10
    .line 11
    new-instance v1, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v2, "setFlashAsync: flashMode = "

    .line 14
    .line 15
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 19
    .line 20
    .line 21
    const-string v2, ", requestControl = "

    .line 22
    .line 23
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    iget-object v2, p0, Lo30;->b:Lkj1;

    .line 27
    .line 28
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 29
    .line 30
    .line 31
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    :cond_0
    new-instance v0, Lzm;

    .line 39
    .line 40
    invoke-direct {v0}, Lzm;-><init>()V

    .line 41
    .line 42
    .line 43
    iget-object v1, p0, Lo30;->b:Lkj1;

    .line 44
    .line 45
    if-eqz v1, :cond_4

    .line 46
    .line 47
    iput p1, p0, Lo30;->c:I

    .line 48
    .line 49
    iget-object v1, p0, Lo30;->d:Lzm;

    .line 50
    .line 51
    if-eqz p2, :cond_2

    .line 52
    .line 53
    if-eqz v1, :cond_1

    .line 54
    .line 55
    const-string p2, "There is a new flash mode being set or camera was closed"

    .line 56
    .line 57
    invoke-static {v1, p2}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    :cond_1
    const/4 p2, 0x0

    .line 61
    iput-object p2, p0, Lo30;->d:Lzm;

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_2
    if-eqz v1, :cond_3

    .line 65
    .line 66
    invoke-static {v0, v1}, Lh92;->b(Lov;Lzm;)V

    .line 67
    .line 68
    .line 69
    :cond_3
    :goto_0
    iput-object v0, p0, Lo30;->d:Lzm;

    .line 70
    .line 71
    iget-object p0, p0, Lo30;->a:Lpb1;

    .line 72
    .line 73
    iget-object p2, p0, Lpb1;->d:Ljava/lang/Object;

    .line 74
    .line 75
    monitor-enter p2

    .line 76
    :try_start_0
    iput p1, p0, Lpb1;->h:I

    .line 77
    .line 78
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 79
    .line 80
    monitor-exit p2

    .line 81
    invoke-virtual {p0}, Lpb1;->f()Lzm;

    .line 82
    .line 83
    .line 84
    move-result-object p0

    .line 85
    invoke-static {p0, v0}, Lh92;->b(Lov;Lzm;)V

    .line 86
    .line 87
    .line 88
    return-object v0

    .line 89
    :catchall_0
    move-exception p0

    .line 90
    monitor-exit p2

    .line 91
    throw p0

    .line 92
    :cond_4
    const-string p0, "Camera is not active."

    .line 93
    .line 94
    invoke-static {v0, p0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    return-object v0
.end method

.method public final reset()V
    .locals 3

    .line 1
    const/4 v0, 0x2

    .line 2
    iput v0, p0, Lo30;->c:I

    .line 3
    .line 4
    iget-object v1, p0, Lo30;->d:Lzm;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    const-string v2, "There is a new flash mode being set or camera was closed"

    .line 9
    .line 10
    invoke-static {v1, v2}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    :cond_0
    const/4 v1, 0x0

    .line 14
    iput-object v1, p0, Lo30;->d:Lzm;

    .line 15
    .line 16
    const/4 v1, 0x1

    .line 17
    invoke-virtual {p0, v0, v1}, Lo30;->c(IZ)Lzm;

    .line 18
    .line 19
    .line 20
    return-void
.end method
