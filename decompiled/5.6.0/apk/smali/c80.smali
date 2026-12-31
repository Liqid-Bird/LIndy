.class public final Lc80;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:Z

.field public b:Ljava/io/Serializable;

.field public c:Ljava/io/Serializable;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lk80;)V
    .locals 0

    .line 26
    iput-object p1, p0, Lc80;->d:Ljava/lang/Object;

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lc80;->b:Ljava/io/Serializable;

    const/4 p1, 0x0

    .line 29
    iput-boolean p1, p0, Lc80;->a:Z

    .line 30
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lc80;->c:Ljava/io/Serializable;

    return-void
.end method

.method public constructor <init>(Llt;)V
    .locals 6

    .line 1
    new-instance v0, Lx0;

    .line 2
    .line 3
    sget-object v3, Lxc1;->b:Lxc1;

    .line 4
    .line 5
    const/4 v5, 0x2

    .line 6
    const-string v2, "flutter/lifecycle"

    .line 7
    .line 8
    const/4 v4, 0x0

    .line 9
    move-object v1, p1

    .line 10
    invoke-direct/range {v0 .. v5}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 11
    .line 12
    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v4, p0, Lc80;->b:Ljava/io/Serializable;

    .line 17
    .line 18
    iput-object v4, p0, Lc80;->c:Ljava/io/Serializable;

    .line 19
    .line 20
    const/4 p1, 0x1

    .line 21
    iput-boolean p1, p0, Lc80;->a:Z

    .line 22
    .line 23
    iput-object v0, p0, Lc80;->d:Ljava/lang/Object;

    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method public a(Lsl0;Z)V
    .locals 3

    .line 1
    iget-object v0, p0, Lc80;->b:Ljava/io/Serializable;

    .line 2
    .line 3
    check-cast v0, Lsl0;

    .line 4
    .line 5
    if-ne v0, p1, :cond_0

    .line 6
    .line 7
    iget-boolean v1, p0, Lc80;->a:Z

    .line 8
    .line 9
    if-ne p2, v1, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    if-nez p1, :cond_1

    .line 13
    .line 14
    if-nez v0, :cond_1

    .line 15
    .line 16
    iput-boolean p2, p0, Lc80;->a:Z

    .line 17
    .line 18
    return-void

    .line 19
    :cond_1
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    const/4 v1, 0x0

    .line 24
    if-eqz v0, :cond_4

    .line 25
    .line 26
    const/4 v2, 0x1

    .line 27
    if-eq v0, v2, :cond_2

    .line 28
    .line 29
    const/4 v2, 0x2

    .line 30
    if-eq v0, v2, :cond_4

    .line 31
    .line 32
    const/4 v2, 0x3

    .line 33
    if-eq v0, v2, :cond_4

    .line 34
    .line 35
    const/4 v2, 0x4

    .line 36
    if-eq v0, v2, :cond_4

    .line 37
    .line 38
    move-object v0, v1

    .line 39
    goto :goto_0

    .line 40
    :cond_2
    if-eqz p2, :cond_3

    .line 41
    .line 42
    sget-object v0, Lsl0;->RESUMED:Lsl0;

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_3
    sget-object v0, Lsl0;->INACTIVE:Lsl0;

    .line 46
    .line 47
    goto :goto_0

    .line 48
    :cond_4
    move-object v0, p1

    .line 49
    :goto_0
    iput-object p1, p0, Lc80;->b:Ljava/io/Serializable;

    .line 50
    .line 51
    iput-boolean p2, p0, Lc80;->a:Z

    .line 52
    .line 53
    iget-object p1, p0, Lc80;->c:Ljava/io/Serializable;

    .line 54
    .line 55
    check-cast p1, Lsl0;

    .line 56
    .line 57
    if-ne v0, p1, :cond_5

    .line 58
    .line 59
    :goto_1
    return-void

    .line 60
    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string p2, "AppLifecycleState."

    .line 63
    .line 64
    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p2

    .line 71
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 72
    .line 73
    invoke-virtual {p2, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p2

    .line 77
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    iget-object p2, p0, Lc80;->d:Ljava/lang/Object;

    .line 85
    .line 86
    check-cast p2, Lx0;

    .line 87
    .line 88
    invoke-virtual {p2, p1, v1}, Lx0;->B(Ljava/io/Serializable;Lj9;)V

    .line 89
    .line 90
    .line 91
    iput-object v0, p0, Lc80;->c:Ljava/io/Serializable;

    .line 92
    .line 93
    return-void
.end method

.method public b(Z)V
    .locals 5

    .line 1
    iput-boolean p1, p0, Lc80;->a:Z

    .line 2
    .line 3
    iget-object p0, p0, Lc80;->b:Ljava/io/Serializable;

    .line 4
    .line 5
    check-cast p0, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v1, 0x0

    .line 12
    move v2, v1

    .line 13
    :goto_0
    if-ge v2, v0, :cond_1

    .line 14
    .line 15
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object v3

    .line 19
    add-int/lit8 v2, v2, 0x1

    .line 20
    .line 21
    check-cast v3, Lot0;

    .line 22
    .line 23
    iget-boolean v4, v3, Lot0;->e:Z

    .line 24
    .line 25
    if-eqz v4, :cond_0

    .line 26
    .line 27
    if-eqz p1, :cond_0

    .line 28
    .line 29
    const/4 v4, 0x1

    .line 30
    goto :goto_1

    .line 31
    :cond_0
    move v4, v1

    .line 32
    :goto_1
    invoke-virtual {v3, v4}, Lot0;->c(Z)V

    .line 33
    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    return-void
.end method
