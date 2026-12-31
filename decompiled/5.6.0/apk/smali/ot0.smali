.class public final Lot0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lpt0;

.field public b:Z

.field public c:Lx0;

.field public final d:Lc80;

.field public e:Z


# direct methods
.method public constructor <init>(Lc80;Lpt0;)V
    .locals 1

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-boolean v0, p1, Lc80;->a:Z

    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p2, p0, Lot0;->a:Lpt0;

    .line 10
    .line 11
    iput-boolean v0, p0, Lot0;->b:Z

    .line 12
    .line 13
    iput-object p1, p0, Lot0;->d:Lc80;

    .line 14
    .line 15
    const/4 p1, 0x1

    .line 16
    iput-boolean p1, p0, Lot0;->e:Z

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 2

    .line 1
    iget-object p0, p0, Lot0;->d:Lc80;

    .line 2
    .line 3
    iget-object p0, p0, Lc80;->d:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lk80;

    .line 6
    .line 7
    const/4 v0, 0x3

    .line 8
    invoke-static {v0}, Lk80;->I(I)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    new-instance v0, Ljava/lang/StringBuilder;

    .line 15
    .line 16
    const-string v1, "handleOnBackCancelled. PREDICTIVE_BACK = true fragment manager "

    .line 17
    .line 18
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    const-string v1, "FragmentManager"

    .line 29
    .line 30
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 31
    .line 32
    .line 33
    :cond_0
    iget-object v0, p0, Lk80;->h:Lt8;

    .line 34
    .line 35
    if-eqz v0, :cond_2

    .line 36
    .line 37
    const/4 v1, 0x0

    .line 38
    iput-boolean v1, v0, Lt8;->q:Z

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Lt8;->d(Z)I

    .line 41
    .line 42
    .line 43
    const/4 v0, 0x1

    .line 44
    invoke-virtual {p0, v0}, Lk80;->z(Z)Z

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0}, Lk80;->C()V

    .line 48
    .line 49
    .line 50
    iget-object v0, p0, Lk80;->m:Ljava/util/ArrayList;

    .line 51
    .line 52
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    if-nez v1, :cond_1

    .line 61
    .line 62
    goto :goto_0

    .line 63
    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 68
    .line 69
    .line 70
    invoke-static {}, Lox0;->a()V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :cond_2
    :goto_0
    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lk80;->h:Lt8;

    .line 76
    .line 77
    return-void
.end method

.method public final b()V
    .locals 4

    .line 1
    iget-object v0, p0, Lot0;->c:Lx0;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-object v1, v0, Lx0;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Ljava/util/LinkedHashSet;

    .line 8
    .line 9
    invoke-interface {v1, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_2

    .line 14
    .line 15
    iget-object v0, v0, Lx0;->X:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast v0, Lms0;

    .line 18
    .line 19
    iget-object v1, v0, Lms0;->f:Lot0;

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    if-eq p0, v1, :cond_0

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_0
    iget v1, v0, Lms0;->g:I

    .line 26
    .line 27
    const/4 v3, -0x1

    .line 28
    if-eq v1, v3, :cond_1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_1
    invoke-virtual {p0}, Lot0;->a()V

    .line 32
    .line 33
    .line 34
    :goto_0
    iput-object v2, v0, Lms0;->f:Lot0;

    .line 35
    .line 36
    const/4 v1, 0x0

    .line 37
    iput v1, v0, Lms0;->g:I

    .line 38
    .line 39
    iput-object v2, v0, Lms0;->h:Lls0;

    .line 40
    .line 41
    :goto_1
    iget-object v1, v0, Lms0;->d:Ls4;

    .line 42
    .line 43
    invoke-virtual {v1, p0}, Ls4;->remove(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    iget-object v1, v0, Lms0;->e:Ls4;

    .line 47
    .line 48
    invoke-virtual {v1, p0}, Ls4;->remove(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    iput-object v2, p0, Lot0;->c:Lx0;

    .line 52
    .line 53
    invoke-virtual {v0}, Lms0;->b()V

    .line 54
    .line 55
    .line 56
    :cond_2
    return-void
.end method

.method public final c(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lot0;->b:Z

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    iput-boolean p1, p0, Lot0;->b:Z

    .line 7
    .line 8
    iget-object p0, p0, Lot0;->c:Lx0;

    .line 9
    .line 10
    if-eqz p0, :cond_1

    .line 11
    .line 12
    iget-object p0, p0, Lx0;->X:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Lms0;

    .line 15
    .line 16
    invoke-virtual {p0}, Lms0;->b()V

    .line 17
    .line 18
    .line 19
    :cond_1
    :goto_0
    return-void
.end method

.method public final d(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lot0;->e:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    iget-object p1, p0, Lot0;->d:Lc80;

    .line 6
    .line 7
    iget-boolean p1, p1, Lc80;->a:Z

    .line 8
    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 p1, 0x0

    .line 14
    :goto_0
    invoke-virtual {p0, p1}, Lot0;->c(Z)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
