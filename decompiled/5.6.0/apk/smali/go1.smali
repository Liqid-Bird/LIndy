.class public final Lgo1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ly5;

.field public final b:Lc9;

.field public c:Lr5;

.field public final d:Ldk0;

.field public e:Lnw0;

.field public f:Lta1;

.field public g:F

.field public h:F

.field public i:F

.field public j:Lu01;

.field public k:Lmw0;

.field public l:Z

.field public m:Z

.field public n:Z

.field public o:I

.field public final p:Lgd2;


# direct methods
.method public constructor <init>(Ly5;Lc9;Lr5;Ldk0;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lgo1;->a:Ly5;

    .line 11
    .line 12
    iput-object p2, p0, Lgo1;->b:Lc9;

    .line 13
    .line 14
    iput-object p3, p0, Lgo1;->c:Lr5;

    .line 15
    .line 16
    iput-object p4, p0, Lgo1;->d:Ldk0;

    .line 17
    .line 18
    const/high16 p1, 0x3f800000    # 1.0f

    .line 19
    .line 20
    iput p1, p0, Lgo1;->g:F

    .line 21
    .line 22
    iput p1, p0, Lgo1;->i:F

    .line 23
    .line 24
    sget-object p1, Lu01;->RELEASE:Lu01;

    .line 25
    .line 26
    iput-object p1, p0, Lgo1;->j:Lu01;

    .line 27
    .line 28
    sget-object p1, Lmw0;->MEDIA_PLAYER:Lmw0;

    .line 29
    .line 30
    iput-object p1, p0, Lgo1;->k:Lmw0;

    .line 31
    .line 32
    const/4 p1, 0x1

    .line 33
    iput-boolean p1, p0, Lgo1;->l:Z

    .line 34
    .line 35
    const/4 p1, -0x1

    .line 36
    iput p1, p0, Lgo1;->o:I

    .line 37
    .line 38
    new-instance p1, Ly1;

    .line 39
    .line 40
    const/16 p2, 0x17

    .line 41
    .line 42
    invoke-direct {p1, p2, p0}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    new-instance p2, Lh;

    .line 46
    .line 47
    const/16 p3, 0x1a

    .line 48
    .line 49
    invoke-direct {p2, p3, p0}, Lh;-><init>(ILjava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    sget p4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 53
    .line 54
    if-lt p4, p3, :cond_0

    .line 55
    .line 56
    new-instance p3, Lor0;

    .line 57
    .line 58
    invoke-direct {p3, p0, p1, p2}, Lor0;-><init>(Lgo1;Ly1;Lh;)V

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_0
    new-instance p3, Lwk0;

    .line 63
    .line 64
    invoke-direct {p3, p0, p1, p2}, Lwk0;-><init>(Lgo1;Ly1;Lh;)V

    .line 65
    .line 66
    .line 67
    :goto_0
    iput-object p3, p0, Lgo1;->p:Lgd2;

    .line 68
    .line 69
    return-void
.end method

.method public static j(Lnw0;FF)V
    .locals 2

    .line 1
    const/high16 v0, 0x3f800000    # 1.0f

    .line 2
    .line 3
    sub-float v1, v0, p2

    .line 4
    .line 5
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    mul-float/2addr v1, p1

    .line 10
    add-float/2addr p2, v0

    .line 11
    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    .line 12
    .line 13
    .line 14
    move-result p2

    .line 15
    mul-float/2addr p2, p1

    .line 16
    invoke-interface {p0, v1, p2}, Lnw0;->i(FF)V

    .line 17
    .line 18
    .line 19
    return-void
.end method


# virtual methods
.method public final a(Lnw0;)V
    .locals 2

    .line 1
    iget v0, p0, Lgo1;->g:F

    .line 2
    .line 3
    iget v1, p0, Lgo1;->h:F

    .line 4
    .line 5
    invoke-static {p1, v0, v1}, Lgo1;->j(Lnw0;FF)V

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lgo1;->j:Lu01;

    .line 9
    .line 10
    sget-object v0, Lu01;->LOOP:Lu01;

    .line 11
    .line 12
    if-ne p0, v0, :cond_0

    .line 13
    .line 14
    const/4 p0, 0x1

    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    :goto_0
    invoke-interface {p1, p0}, Lnw0;->b(Z)V

    .line 18
    .line 19
    .line 20
    invoke-interface {p1}, Lnw0;->e()V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final b()Lnw0;
    .locals 2

    .line 1
    iget-object v0, p0, Lgo1;->k:Lmw0;

    .line 2
    .line 3
    sget-object v1, Lfo1;->a:[I

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    aget v0, v1, v0

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    if-eq v0, v1, :cond_1

    .line 13
    .line 14
    const/4 v1, 0x2

    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    new-instance v0, Lra1;

    .line 18
    .line 19
    iget-object v1, p0, Lgo1;->d:Ldk0;

    .line 20
    .line 21
    invoke-direct {v0, p0, v1}, Lra1;-><init>(Lgo1;Ldk0;)V

    .line 22
    .line 23
    .line 24
    return-object v0

    .line 25
    :cond_0
    invoke-static {}, Lb5;->m()V

    .line 26
    .line 27
    .line 28
    const/4 p0, 0x0

    .line 29
    return-object p0

    .line 30
    :cond_1
    new-instance v0, Ldk0;

    .line 31
    .line 32
    invoke-direct {v0, p0}, Ldk0;-><init>(Lgo1;)V

    .line 33
    .line 34
    .line 35
    return-object v0
.end method

.method public final c(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lgo1;->a:Ly5;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v0, Lbv0;

    .line 7
    .line 8
    const-string v1, "value"

    .line 9
    .line 10
    invoke-direct {v0, v1, p1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    filled-new-array {v0}, [Lbv0;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-static {p1}, Lbp0;->a([Lbv0;)Ljava/util/HashMap;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iget-object p0, p0, Lgo1;->b:Lc9;

    .line 22
    .line 23
    const-string v0, "audio.onLog"

    .line 24
    .line 25
    invoke-virtual {p0, v0, p1}, Lc9;->d(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public final d()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lgo1;->n:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-boolean v0, p0, Lgo1;->n:Z

    .line 7
    .line 8
    iget-boolean v0, p0, Lgo1;->m:Z

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object p0, p0, Lgo1;->e:Lnw0;

    .line 13
    .line 14
    if-eqz p0, :cond_0

    .line 15
    .line 16
    invoke-interface {p0}, Lnw0;->pause()V

    .line 17
    .line 18
    .line 19
    :cond_0
    return-void
.end method

.method public final e()V
    .locals 1

    .line 1
    iget-object v0, p0, Lgo1;->p:Lgd2;

    .line 2
    .line 3
    invoke-virtual {v0}, Lgd2;->f()V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, Lgo1;->l:Z

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    iget-boolean v0, p0, Lgo1;->n:Z

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-object v0, p0, Lgo1;->e:Lnw0;

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    invoke-interface {v0}, Lnw0;->c()V

    .line 20
    .line 21
    .line 22
    :cond_1
    const/4 v0, 0x0

    .line 23
    invoke-virtual {p0, v0}, Lgo1;->i(Lta1;)V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Lgo1;->e:Lnw0;

    .line 27
    .line 28
    return-void
.end method

.method public final f()V
    .locals 2

    .line 1
    iget-object p0, p0, Lgo1;->p:Lgd2;

    .line 2
    .line 3
    invoke-virtual {p0}, Lgd2;->a()Lr5;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {p0}, Lgd2;->d()Lgo1;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iget-object v1, v1, Lgo1;->c:Lr5;

    .line 12
    .line 13
    invoke-static {v0, v1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    invoke-virtual {p0}, Lgd2;->d()Lgo1;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iget-object v0, v0, Lgo1;->c:Lr5;

    .line 24
    .line 25
    invoke-virtual {p0, v0}, Lgd2;->i(Lr5;)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0}, Lgd2;->j()V

    .line 29
    .line 30
    .line 31
    :cond_0
    invoke-virtual {p0}, Lgd2;->g()Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_1

    .line 36
    .line 37
    invoke-virtual {p0}, Lgd2;->h()V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_1
    invoke-virtual {p0}, Lgd2;->b()Lj90;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-interface {p0}, Lj90;->a()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public final g(Lmw0;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lgo1;->k:Lmw0;

    .line 2
    .line 3
    if-eq v0, p1, :cond_5

    .line 4
    .line 5
    iput-object p1, p0, Lgo1;->k:Lmw0;

    .line 6
    .line 7
    iget-object p1, p0, Lgo1;->e:Lnw0;

    .line 8
    .line 9
    if-eqz p1, :cond_4

    .line 10
    .line 11
    const/4 v0, 0x0

    .line 12
    :try_start_0
    invoke-interface {p1}, Lnw0;->getCurrentPosition()Ljava/lang/Integer;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-nez v1, :cond_0

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-nez v2, :cond_1

    .line 24
    .line 25
    move-object v1, v0

    .line 26
    :cond_1
    :goto_0
    invoke-static {v1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    goto :goto_1

    .line 31
    :catchall_0
    move-exception v1

    .line 32
    new-instance v2, Lkotlin/Result$Failure;

    .line 33
    .line 34
    invoke-direct {v2, v1}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 35
    .line 36
    .line 37
    invoke-static {v2}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    :goto_1
    invoke-static {v1}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    if-eqz v2, :cond_2

    .line 46
    .line 47
    goto :goto_2

    .line 48
    :cond_2
    move-object v0, v1

    .line 49
    :goto_2
    check-cast v0, Ljava/lang/Integer;

    .line 50
    .line 51
    if-eqz v0, :cond_3

    .line 52
    .line 53
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 54
    .line 55
    .line 56
    move-result v0

    .line 57
    goto :goto_3

    .line 58
    :cond_3
    const/4 v0, -0x1

    .line 59
    :goto_3
    iput v0, p0, Lgo1;->o:I

    .line 60
    .line 61
    const/4 v0, 0x0

    .line 62
    invoke-virtual {p0, v0}, Lgo1;->h(Z)V

    .line 63
    .line 64
    .line 65
    invoke-interface {p1}, Lnw0;->release()V

    .line 66
    .line 67
    .line 68
    :cond_4
    invoke-virtual {p0}, Lgo1;->b()Lnw0;

    .line 69
    .line 70
    .line 71
    move-result-object p1

    .line 72
    iput-object p1, p0, Lgo1;->e:Lnw0;

    .line 73
    .line 74
    iget-object v0, p0, Lgo1;->f:Lta1;

    .line 75
    .line 76
    if-eqz v0, :cond_5

    .line 77
    .line 78
    invoke-interface {p1, v0}, Lnw0;->h(Lta1;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p0, p1}, Lgo1;->a(Lnw0;)V

    .line 82
    .line 83
    .line 84
    :cond_5
    return-void
.end method

.method public final h(Z)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lgo1;->m:Z

    .line 2
    .line 3
    if-eq v0, p1, :cond_0

    .line 4
    .line 5
    iput-boolean p1, p0, Lgo1;->m:Z

    .line 6
    .line 7
    iget-object v0, p0, Lgo1;->a:Ly5;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    new-instance v0, Lbv0;

    .line 17
    .line 18
    const-string v1, "value"

    .line 19
    .line 20
    invoke-direct {v0, v1, p1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    filled-new-array {v0}, [Lbv0;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-static {p1}, Lbp0;->a([Lbv0;)Ljava/util/HashMap;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    iget-object p0, p0, Lgo1;->b:Lc9;

    .line 32
    .line 33
    const-string v0, "audio.onPrepared"

    .line 34
    .line 35
    invoke-virtual {p0, v0, p1}, Lc9;->d(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 36
    .line 37
    .line 38
    :cond_0
    return-void
.end method

.method public final i(Lta1;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lgo1;->f:Lta1;

    .line 2
    .line 3
    invoke-static {v0, p1}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_5

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    if-eqz p1, :cond_3

    .line 11
    .line 12
    iget-object v1, p0, Lgo1;->e:Lnw0;

    .line 13
    .line 14
    iget-boolean v2, p0, Lgo1;->l:Z

    .line 15
    .line 16
    if-nez v2, :cond_1

    .line 17
    .line 18
    if-nez v1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :cond_0
    iget-boolean v2, p0, Lgo1;->m:Z

    .line 22
    .line 23
    if-eqz v2, :cond_2

    .line 24
    .line 25
    invoke-interface {v1}, Lnw0;->reset()V

    .line 26
    .line 27
    .line 28
    invoke-virtual {p0, v0}, Lgo1;->h(Z)V

    .line 29
    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lgo1;->b()Lnw0;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    iput-object v1, p0, Lgo1;->e:Lnw0;

    .line 37
    .line 38
    iput-boolean v0, p0, Lgo1;->l:Z

    .line 39
    .line 40
    :cond_2
    :goto_1
    invoke-interface {v1, p1}, Lnw0;->h(Lta1;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {p0, v1}, Lgo1;->a(Lnw0;)V

    .line 44
    .line 45
    .line 46
    goto :goto_2

    .line 47
    :cond_3
    const/4 v1, 0x1

    .line 48
    iput-boolean v1, p0, Lgo1;->l:Z

    .line 49
    .line 50
    invoke-virtual {p0, v0}, Lgo1;->h(Z)V

    .line 51
    .line 52
    .line 53
    iput-boolean v0, p0, Lgo1;->n:Z

    .line 54
    .line 55
    iget-object v0, p0, Lgo1;->e:Lnw0;

    .line 56
    .line 57
    if-eqz v0, :cond_4

    .line 58
    .line 59
    invoke-interface {v0}, Lnw0;->release()V

    .line 60
    .line 61
    .line 62
    :cond_4
    :goto_2
    iput-object p1, p0, Lgo1;->f:Lta1;

    .line 63
    .line 64
    return-void

    .line 65
    :cond_5
    iget-object p1, p0, Lgo1;->a:Ly5;

    .line 66
    .line 67
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 71
    .line 72
    new-instance v0, Lbv0;

    .line 73
    .line 74
    const-string v1, "value"

    .line 75
    .line 76
    invoke-direct {v0, v1, p1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    filled-new-array {v0}, [Lbv0;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    invoke-static {p1}, Lbp0;->a([Lbv0;)Ljava/util/HashMap;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    iget-object p0, p0, Lgo1;->b:Lc9;

    .line 88
    .line 89
    const-string v0, "audio.onPrepared"

    .line 90
    .line 91
    invoke-virtual {p0, v0, p1}, Lc9;->d(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 92
    .line 93
    .line 94
    return-void
.end method

.method public final k()V
    .locals 3

    .line 1
    iget-object v0, p0, Lgo1;->p:Lgd2;

    .line 2
    .line 3
    invoke-virtual {v0}, Lgd2;->f()V

    .line 4
    .line 5
    .line 6
    iget-boolean v0, p0, Lgo1;->l:Z

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    goto :goto_1

    .line 11
    :cond_0
    iget-object v0, p0, Lgo1;->j:Lu01;

    .line 12
    .line 13
    sget-object v1, Lu01;->RELEASE:Lu01;

    .line 14
    .line 15
    if-eq v0, v1, :cond_7

    .line 16
    .line 17
    invoke-virtual {p0}, Lgo1;->d()V

    .line 18
    .line 19
    .line 20
    iget-boolean v0, p0, Lgo1;->m:Z

    .line 21
    .line 22
    if-eqz v0, :cond_6

    .line 23
    .line 24
    iget-object v0, p0, Lgo1;->e:Lnw0;

    .line 25
    .line 26
    const/4 v1, 0x1

    .line 27
    const/4 v2, 0x0

    .line 28
    if-eqz v0, :cond_2

    .line 29
    .line 30
    invoke-interface {v0}, Lnw0;->f()Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-ne v0, v1, :cond_2

    .line 35
    .line 36
    iget-object v0, p0, Lgo1;->e:Lnw0;

    .line 37
    .line 38
    if-eqz v0, :cond_1

    .line 39
    .line 40
    invoke-interface {v0}, Lnw0;->c()V

    .line 41
    .line 42
    .line 43
    :cond_1
    invoke-virtual {p0, v2}, Lgo1;->h(Z)V

    .line 44
    .line 45
    .line 46
    iget-object p0, p0, Lgo1;->e:Lnw0;

    .line 47
    .line 48
    if-eqz p0, :cond_6

    .line 49
    .line 50
    invoke-interface {p0}, Lnw0;->e()V

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :cond_2
    iget-boolean v0, p0, Lgo1;->m:Z

    .line 55
    .line 56
    if-eqz v0, :cond_5

    .line 57
    .line 58
    iget-object v0, p0, Lgo1;->e:Lnw0;

    .line 59
    .line 60
    if-eqz v0, :cond_3

    .line 61
    .line 62
    invoke-interface {v0}, Lnw0;->f()Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-ne v0, v1, :cond_3

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_3
    iget-object v0, p0, Lgo1;->e:Lnw0;

    .line 70
    .line 71
    if-eqz v0, :cond_4

    .line 72
    .line 73
    invoke-interface {v0, v2}, Lnw0;->seekTo(I)V

    .line 74
    .line 75
    .line 76
    :cond_4
    const/4 v2, -0x1

    .line 77
    :cond_5
    :goto_0
    iput v2, p0, Lgo1;->o:I

    .line 78
    .line 79
    :cond_6
    :goto_1
    return-void

    .line 80
    :cond_7
    invoke-virtual {p0}, Lgo1;->e()V

    .line 81
    .line 82
    .line 83
    return-void
.end method

.method public final l(Lr5;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lgo1;->c:Lr5;

    .line 2
    .line 3
    invoke-virtual {v0, p1}, Lr5;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iget-object v0, p0, Lgo1;->c:Lr5;

    .line 11
    .line 12
    iget v0, v0, Lr5;->e:I

    .line 13
    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget v0, p1, Lr5;->e:I

    .line 17
    .line 18
    if-nez v0, :cond_1

    .line 19
    .line 20
    iget-object v0, p0, Lgo1;->p:Lgd2;

    .line 21
    .line 22
    invoke-virtual {v0}, Lgd2;->f()V

    .line 23
    .line 24
    .line 25
    :cond_1
    invoke-static {p1}, Lr5;->b(Lr5;)Lr5;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    iput-object p1, p0, Lgo1;->c:Lr5;

    .line 30
    .line 31
    iget-object p1, p0, Lgo1;->a:Ly5;

    .line 32
    .line 33
    invoke-virtual {p1}, Ly5;->a()Landroid/media/AudioManager;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    iget-object v1, p0, Lgo1;->c:Lr5;

    .line 38
    .line 39
    iget v1, v1, Lr5;->f:I

    .line 40
    .line 41
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->setMode(I)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1}, Ly5;->a()Landroid/media/AudioManager;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    iget-object v0, p0, Lgo1;->c:Lr5;

    .line 49
    .line 50
    iget-boolean v0, v0, Lr5;->a:Z

    .line 51
    .line 52
    invoke-virtual {p1, v0}, Landroid/media/AudioManager;->setSpeakerphoneOn(Z)V

    .line 53
    .line 54
    .line 55
    iget-object p1, p0, Lgo1;->e:Lnw0;

    .line 56
    .line 57
    if-eqz p1, :cond_2

    .line 58
    .line 59
    invoke-interface {p1}, Lnw0;->c()V

    .line 60
    .line 61
    .line 62
    const/4 v0, 0x0

    .line 63
    invoke-virtual {p0, v0}, Lgo1;->h(Z)V

    .line 64
    .line 65
    .line 66
    iget-object v0, p0, Lgo1;->c:Lr5;

    .line 67
    .line 68
    invoke-interface {p1, v0}, Lnw0;->d(Lr5;)V

    .line 69
    .line 70
    .line 71
    iget-object v0, p0, Lgo1;->f:Lta1;

    .line 72
    .line 73
    if-eqz v0, :cond_2

    .line 74
    .line 75
    invoke-interface {p1, v0}, Lnw0;->h(Lta1;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {p0, p1}, Lgo1;->a(Lnw0;)V

    .line 79
    .line 80
    .line 81
    :cond_2
    :goto_0
    return-void
.end method
