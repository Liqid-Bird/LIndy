.class public final Ld61;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/util/Collection;

.field public final b:Z

.field public final c:Lcf1;

.field public final d:Lcf1;

.field public final e:Lcf1;

.field public final f:Lcf1;

.field public final g:Lcf1;


# direct methods
.method public constructor <init>(Ljava/util/Collection;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ld61;->a:Ljava/util/Collection;

    .line 5
    .line 6
    iput-boolean p2, p0, Ld61;->b:Z

    .line 7
    .line 8
    new-instance p1, Lc61;

    .line 9
    .line 10
    const/4 p2, 0x0

    .line 11
    invoke-direct {p1, p0, p2}, Lc61;-><init>(Ld61;I)V

    .line 12
    .line 13
    .line 14
    new-instance p2, Lcf1;

    .line 15
    .line 16
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 17
    .line 18
    .line 19
    iput-object p2, p0, Ld61;->c:Lcf1;

    .line 20
    .line 21
    new-instance p1, Lc61;

    .line 22
    .line 23
    const/4 p2, 0x1

    .line 24
    invoke-direct {p1, p0, p2}, Lc61;-><init>(Ld61;I)V

    .line 25
    .line 26
    .line 27
    new-instance p2, Lcf1;

    .line 28
    .line 29
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 30
    .line 31
    .line 32
    iput-object p2, p0, Ld61;->d:Lcf1;

    .line 33
    .line 34
    new-instance p1, Lc61;

    .line 35
    .line 36
    const/4 p2, 0x2

    .line 37
    invoke-direct {p1, p0, p2}, Lc61;-><init>(Ld61;I)V

    .line 38
    .line 39
    .line 40
    new-instance p2, Lcf1;

    .line 41
    .line 42
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 43
    .line 44
    .line 45
    iput-object p2, p0, Ld61;->e:Lcf1;

    .line 46
    .line 47
    new-instance p1, Lc61;

    .line 48
    .line 49
    const/4 p2, 0x3

    .line 50
    invoke-direct {p1, p0, p2}, Lc61;-><init>(Ld61;I)V

    .line 51
    .line 52
    .line 53
    new-instance p2, Lcf1;

    .line 54
    .line 55
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 56
    .line 57
    .line 58
    iput-object p2, p0, Ld61;->f:Lcf1;

    .line 59
    .line 60
    new-instance p1, Lc61;

    .line 61
    .line 62
    const/4 p2, 0x4

    .line 63
    invoke-direct {p1, p0, p2}, Lc61;-><init>(Ld61;I)V

    .line 64
    .line 65
    .line 66
    new-instance p2, Lcf1;

    .line 67
    .line 68
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 69
    .line 70
    .line 71
    iput-object p2, p0, Ld61;->g:Lcf1;

    .line 72
    .line 73
    return-void
.end method


# virtual methods
.method public final a(Lnv;)V
    .locals 5

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    const-string v0, "CXCP"

    .line 5
    .line 6
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-eqz v1, :cond_0

    .line 11
    .line 12
    new-instance v1, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    const-string v2, "Unavailable "

    .line 15
    .line 16
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    const-string v2, ", notify SessionConfig invalid"

    .line 23
    .line 24
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 32
    .line 33
    .line 34
    :cond_0
    iget-object v0, p0, Ld61;->a:Ljava/util/Collection;

    .line 35
    .line 36
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 41
    .line 42
    .line 43
    move-result v1

    .line 44
    const/4 v2, 0x0

    .line 45
    if-eqz v1, :cond_3

    .line 46
    .line 47
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    move-object v3, v1

    .line 52
    check-cast v3, Laj1;

    .line 53
    .line 54
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    iget-boolean v4, p0, Ld61;->b:Z

    .line 58
    .line 59
    if-eqz v4, :cond_2

    .line 60
    .line 61
    iget-object v3, v3, Laj1;->o:Lb61;

    .line 62
    .line 63
    :goto_0
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_2
    iget-object v3, v3, Laj1;->p:Lb61;

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :goto_1
    invoke-virtual {v3}, Lb61;->b()Ljava/util/List;

    .line 71
    .line 72
    .line 73
    move-result-object v3

    .line 74
    invoke-interface {v3, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    if-eqz v3, :cond_1

    .line 79
    .line 80
    goto :goto_2

    .line 81
    :cond_3
    move-object v1, v2

    .line 82
    :goto_2
    check-cast v1, Laj1;

    .line 83
    .line 84
    if-eqz v1, :cond_4

    .line 85
    .line 86
    iget-object p0, v1, Laj1;->o:Lb61;

    .line 87
    .line 88
    goto :goto_3

    .line 89
    :cond_4
    move-object p0, v2

    .line 90
    :goto_3
    sget-object p1, Ldx;->a:Lev;

    .line 91
    .line 92
    sget-object p1, Lmo0;->a:Lbe0;

    .line 93
    .line 94
    iget-object p1, p1, Lbe0;->Z:Lbe0;

    .line 95
    .line 96
    invoke-static {p1}, Lu92;->a(Lkp;)Lwo;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    new-instance v0, Ldk;

    .line 101
    .line 102
    const/4 v1, 0x3

    .line 103
    invoke-direct {v0, p0, v2, v1}, Ldk;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 104
    .line 105
    .line 106
    invoke-static {p1, v2, v2, v0, v1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 107
    .line 108
    .line 109
    return-void
.end method
