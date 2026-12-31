.class public abstract Lbu1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lo00;

.field public static final b:Ls00;

.field public static final c:Ls00;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lo00;

    .line 2
    .line 3
    const/16 v1, 0x14

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lo00;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lbu1;->a:Lo00;

    .line 9
    .line 10
    new-instance v0, Ls00;

    .line 11
    .line 12
    invoke-direct {v0, v1}, Ls00;-><init>(I)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lbu1;->b:Ls00;

    .line 16
    .line 17
    new-instance v0, Ls00;

    .line 18
    .line 19
    const/16 v1, 0x13

    .line 20
    .line 21
    invoke-direct {v0, v1}, Ls00;-><init>(I)V

    .line 22
    .line 23
    .line 24
    sput-object v0, Lbu1;->c:Ls00;

    .line 25
    .line 26
    return-void
.end method

.method public static final a(Lg41;)V
    .locals 4

    .line 1
    invoke-interface {p0}, Lyl0;->g()Lam0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v0, v0, Lam0;->b:Lkl0;

    .line 6
    .line 7
    sget-object v1, Lkl0;->INITIALIZED:Lkl0;

    .line 8
    .line 9
    if-eq v0, v1, :cond_1

    .line 10
    .line 11
    sget-object v1, Lkl0;->CREATED:Lkl0;

    .line 12
    .line 13
    if-ne v0, v1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const-string p0, "Failed requirement."

    .line 17
    .line 18
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :cond_1
    :goto_0
    invoke-interface {p0}, Lg41;->b()Ld21;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iget-object v0, v0, Ld21;->d:Ljava/lang/Object;

    .line 27
    .line 28
    check-cast v0, Lq31;

    .line 29
    .line 30
    invoke-virtual {v0}, Lq31;->iterator()Ljava/util/Iterator;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    :cond_2
    move-object v1, v0

    .line 35
    check-cast v1, Lm31;

    .line 36
    .line 37
    invoke-virtual {v1}, Lm31;->hasNext()Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    const-string v3, "androidx.lifecycle.internal.SavedStateHandlesProvider"

    .line 42
    .line 43
    if-eqz v2, :cond_3

    .line 44
    .line 45
    invoke-virtual {v1}, Lm31;->next()Ljava/lang/Object;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    check-cast v1, Ljava/util/Map$Entry;

    .line 50
    .line 51
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    .line 53
    .line 54
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    check-cast v2, Ljava/lang/String;

    .line 59
    .line 60
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    check-cast v1, Lf41;

    .line 65
    .line 66
    invoke-static {v2, v3}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 67
    .line 68
    .line 69
    move-result v2

    .line 70
    if-eqz v2, :cond_2

    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_3
    const/4 v1, 0x0

    .line 74
    :goto_1
    if-nez v1, :cond_4

    .line 75
    .line 76
    new-instance v0, Lc41;

    .line 77
    .line 78
    invoke-interface {p0}, Lg41;->b()Ld21;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    move-object v2, p0

    .line 83
    check-cast v2, Lam1;

    .line 84
    .line 85
    invoke-direct {v0, v1, v2}, Lc41;-><init>(Ld21;Lam1;)V

    .line 86
    .line 87
    .line 88
    invoke-interface {p0}, Lg41;->b()Ld21;

    .line 89
    .line 90
    .line 91
    move-result-object v1

    .line 92
    invoke-virtual {v1, v3, v0}, Ld21;->c(Ljava/lang/String;Lf41;)V

    .line 93
    .line 94
    .line 95
    invoke-interface {p0}, Lyl0;->g()Lam0;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    new-instance v1, Lh01;

    .line 100
    .line 101
    const/4 v2, 0x3

    .line 102
    invoke-direct {v1, v2, v0}, Lh01;-><init>(ILjava/lang/Object;)V

    .line 103
    .line 104
    .line 105
    invoke-virtual {p0, v1}, Lam0;->a(Lxl0;)V

    .line 106
    .line 107
    .line 108
    :cond_4
    return-void
.end method
