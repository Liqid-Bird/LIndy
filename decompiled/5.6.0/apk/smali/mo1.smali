.class public final Lmo1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ldj1;


# instance fields
.field public final a:Lko1;

.field public final b:F

.field public final c:F

.field public final d:Lcf1;

.field public final e:Lcf1;

.field public f:Z

.field public g:Lkj1;

.field public h:Lzm;


# direct methods
.method public constructor <init>(Lko1;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lmo1;->a:Lko1;

    .line 5
    .line 6
    invoke-interface {p1}, Lko1;->j()F

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    iput v0, p0, Lmo1;->b:F

    .line 11
    .line 12
    invoke-interface {p1}, Lko1;->b()F

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    iput p1, p0, Lmo1;->c:F

    .line 17
    .line 18
    new-instance p1, Llo1;

    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    invoke-direct {p1, p0, v0}, Llo1;-><init>(Lmo1;I)V

    .line 22
    .line 23
    .line 24
    new-instance v0, Lcf1;

    .line 25
    .line 26
    invoke-direct {v0, p1}, Lcf1;-><init>(Lj90;)V

    .line 27
    .line 28
    .line 29
    iput-object v0, p0, Lmo1;->d:Lcf1;

    .line 30
    .line 31
    new-instance p1, Llo1;

    .line 32
    .line 33
    const/4 v0, 0x1

    .line 34
    invoke-direct {p1, p0, v0}, Llo1;-><init>(Lmo1;I)V

    .line 35
    .line 36
    .line 37
    new-instance v0, Lcf1;

    .line 38
    .line 39
    invoke-direct {v0, p1}, Lcf1;-><init>(Lj90;)V

    .line 40
    .line 41
    .line 42
    iput-object v0, p0, Lmo1;->e:Lcf1;

    .line 43
    .line 44
    return-void
.end method


# virtual methods
.method public final a(Loo1;ZZ)Lkn0;
    .locals 3

    .line 1
    const-string v0, "Job.asListenableFuture"

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    new-instance v1, Lzm;

    .line 7
    .line 8
    invoke-direct {v1}, Lzm;-><init>()V

    .line 9
    .line 10
    .line 11
    iget-object v2, p0, Lmo1;->h:Lzm;

    .line 12
    .line 13
    if-eqz v2, :cond_1

    .line 14
    .line 15
    if-eqz p2, :cond_0

    .line 16
    .line 17
    const-string p2, "Cancelled due to another zoom value being set."

    .line 18
    .line 19
    invoke-static {v2, p2}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    invoke-static {v1, v2}, Lh92;->b(Lov;Lzm;)V

    .line 24
    .line 25
    .line 26
    :cond_1
    :goto_0
    iput-object v1, p0, Lmo1;->h:Lzm;

    .line 27
    .line 28
    invoke-static {}, Lnh2;->b()Z

    .line 29
    .line 30
    .line 31
    move-result p2

    .line 32
    iget-object v2, p0, Lmo1;->e:Lcf1;

    .line 33
    .line 34
    if-eqz p2, :cond_2

    .line 35
    .line 36
    invoke-virtual {v2}, Lcf1;->getValue()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p2

    .line 40
    check-cast p2, Lyr0;

    .line 41
    .line 42
    invoke-virtual {p2, p1}, Lyr0;->l(Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_2
    invoke-virtual {v2}, Lcf1;->getValue()Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object p2

    .line 50
    check-cast p2, Lyr0;

    .line 51
    .line 52
    invoke-virtual {p2, p1}, Lyr0;->i(Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    :goto_1
    iget-object p2, p0, Lmo1;->g:Lkj1;

    .line 56
    .line 57
    if-eqz p2, :cond_4

    .line 58
    .line 59
    invoke-virtual {p1}, Loo1;->a()F

    .line 60
    .line 61
    .line 62
    move-result p1

    .line 63
    iget-object p0, p0, Lmo1;->a:Lko1;

    .line 64
    .line 65
    if-eqz p3, :cond_3

    .line 66
    .line 67
    invoke-interface {p0, p1, p2}, Lko1;->o(FLkj1;)Lov;

    .line 68
    .line 69
    .line 70
    move-result-object p0

    .line 71
    goto :goto_2

    .line 72
    :cond_3
    invoke-interface {p0, p2}, Lko1;->k(Lkj1;)Lov;

    .line 73
    .line 74
    .line 75
    move-result-object p0

    .line 76
    :goto_2
    invoke-static {p0, v1}, Lh92;->b(Lov;Lzm;)V

    .line 77
    .line 78
    .line 79
    goto :goto_3

    .line 80
    :cond_4
    const-string p0, "Camera is not active."

    .line 81
    .line 82
    invoke-static {v1, p0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 83
    .line 84
    .line 85
    :goto_3
    new-instance p0, Lfb;

    .line 86
    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    .line 89
    .line 90
    new-instance p1, Lw11;

    .line 91
    .line 92
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 93
    .line 94
    .line 95
    iput-object p1, p0, Lfb;->c:Lw11;

    .line 96
    .line 97
    new-instance p1, Lib;

    .line 98
    .line 99
    invoke-direct {p1, p0}, Lib;-><init>(Lfb;)V

    .line 100
    .line 101
    .line 102
    iput-object p1, p0, Lfb;->b:Lib;

    .line 103
    .line 104
    const-class p2, Lep;

    .line 105
    .line 106
    iput-object p2, p0, Lfb;->a:Ljava/lang/Object;

    .line 107
    .line 108
    :try_start_0
    new-instance p2, Lh;

    .line 109
    .line 110
    const/4 p3, 0x1

    .line 111
    invoke-direct {p2, p3, p0}, Lh;-><init>(ILjava/lang/Object;)V

    .line 112
    .line 113
    .line 114
    invoke-virtual {v1, p2}, Lej0;->t(Ll90;)Ljx;

    .line 115
    .line 116
    .line 117
    iput-object v0, p0, Lfb;->a:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 118
    .line 119
    goto :goto_4

    .line 120
    :catch_0
    move-exception p0

    .line 121
    invoke-virtual {p1, p0}, Lib;->b(Ljava/lang/Throwable;)Z

    .line 122
    .line 123
    .line 124
    :goto_4
    invoke-static {p1}, Lct1;->d(Lkn0;)Lkn0;

    .line 125
    .line 126
    .line 127
    move-result-object p0

    .line 128
    return-object p0
.end method

.method public final b(Lkj1;)V
    .locals 4

    .line 1
    iput-object p1, p0, Lmo1;->g:Lkj1;

    .line 2
    .line 3
    iget-object p1, p0, Lmo1;->e:Lcf1;

    .line 4
    .line 5
    invoke-virtual {p1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    check-cast p1, Lyr0;

    .line 10
    .line 11
    invoke-virtual {p1}, Lyr0;->d()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p1

    .line 15
    check-cast p1, Loo1;

    .line 16
    .line 17
    if-nez p1, :cond_0

    .line 18
    .line 19
    iget-object p1, p0, Lmo1;->d:Lcf1;

    .line 20
    .line 21
    invoke-virtual {p1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    check-cast p1, Loo1;

    .line 26
    .line 27
    :cond_0
    iget-boolean v0, p0, Lmo1;->f:Z

    .line 28
    .line 29
    const/4 v1, 0x1

    .line 30
    const/4 v2, 0x0

    .line 31
    if-nez v0, :cond_1

    .line 32
    .line 33
    invoke-virtual {p1}, Loo1;->a()F

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    const/high16 v3, 0x3f800000    # 1.0f

    .line 38
    .line 39
    cmpg-float v0, v0, v3

    .line 40
    .line 41
    if-nez v0, :cond_1

    .line 42
    .line 43
    move v0, v2

    .line 44
    goto :goto_0

    .line 45
    :cond_1
    move v0, v1

    .line 46
    :goto_0
    invoke-virtual {p0, p1, v2, v0}, Lmo1;->a(Loo1;ZZ)Lkn0;

    .line 47
    .line 48
    .line 49
    iput-boolean v1, p0, Lmo1;->f:Z

    .line 50
    .line 51
    return-void
.end method

.method public final reset()V
    .locals 2

    .line 1
    iget-object v0, p0, Lmo1;->d:Lcf1;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Loo1;

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    invoke-virtual {p0, v0, v1, v1}, Lmo1;->a(Loo1;ZZ)Lkn0;

    .line 11
    .line 12
    .line 13
    return-void
.end method
