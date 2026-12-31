.class public final Lgk1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lbj1;

.field public final b:Lkh;

.field public final c:Lxd0;

.field public final d:Lbj1;

.field public final e:Lcf1;

.field public final f:Lcf1;


# direct methods
.method public constructor <init>(Lbj1;Lkh;Lxd0;Lbj1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgk1;->a:Lbj1;

    .line 5
    .line 6
    iput-object p2, p0, Lgk1;->b:Lkh;

    .line 7
    .line 8
    iput-object p3, p0, Lgk1;->c:Lxd0;

    .line 9
    .line 10
    iput-object p4, p0, Lgk1;->d:Lbj1;

    .line 11
    .line 12
    new-instance p1, Lfk1;

    .line 13
    .line 14
    const/4 p2, 0x0

    .line 15
    invoke-direct {p1, p0, p2}, Lfk1;-><init>(Lgk1;I)V

    .line 16
    .line 17
    .line 18
    new-instance p2, Lcf1;

    .line 19
    .line 20
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 21
    .line 22
    .line 23
    iput-object p2, p0, Lgk1;->e:Lcf1;

    .line 24
    .line 25
    new-instance p1, Lfk1;

    .line 26
    .line 27
    const/4 p2, 0x1

    .line 28
    invoke-direct {p1, p0, p2}, Lfk1;-><init>(Lgk1;I)V

    .line 29
    .line 30
    .line 31
    new-instance p2, Lcf1;

    .line 32
    .line 33
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 34
    .line 35
    .line 36
    iput-object p2, p0, Lgk1;->f:Lcf1;

    .line 37
    .line 38
    return-void
.end method


# virtual methods
.method public final a()Llf;
    .locals 0

    .line 1
    iget-object p0, p0, Lgk1;->e:Lcf1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    check-cast p0, Llf;

    .line 11
    .line 12
    return-object p0
.end method

.method public final b(Ljava/util/List;)Ljava/util/LinkedHashSet;
    .locals 3

    .line 1
    new-instance v0, Ljava/util/LinkedHashSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_1

    .line 15
    .line 16
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Lnv;

    .line 21
    .line 22
    iget-object v2, p0, Lgk1;->f:Lcf1;

    .line 23
    .line 24
    invoke-virtual {v2}, Lcf1;->getValue()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    check-cast v2, Ljava/util/Map;

    .line 29
    .line 30
    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    check-cast v1, Loc1;

    .line 35
    .line 36
    if-eqz v1, :cond_0

    .line 37
    .line 38
    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 39
    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_1
    return-object v0
.end method
