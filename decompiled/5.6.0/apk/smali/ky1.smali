.class public abstract Lky1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(ILy9;Ll90;I)Lga;
    .locals 2

    .line 1
    and-int/lit8 v0, p3, 0x2

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p1, Ly9;->SUSPEND:Ly9;

    .line 6
    .line 7
    :cond_0
    and-int/lit8 p3, p3, 0x4

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    if-eqz p3, :cond_1

    .line 11
    .line 12
    move-object p2, v0

    .line 13
    :cond_1
    const/4 p3, -0x2

    .line 14
    const/4 v1, 0x1

    .line 15
    if-eq p0, p3, :cond_8

    .line 16
    .line 17
    const/4 p3, -0x1

    .line 18
    if-eq p0, p3, :cond_6

    .line 19
    .line 20
    if-eqz p0, :cond_4

    .line 21
    .line 22
    const p3, 0x7fffffff

    .line 23
    .line 24
    .line 25
    if-eq p0, p3, :cond_3

    .line 26
    .line 27
    sget-object p3, Ly9;->SUSPEND:Ly9;

    .line 28
    .line 29
    if-ne p1, p3, :cond_2

    .line 30
    .line 31
    new-instance p1, Lga;

    .line 32
    .line 33
    invoke-direct {p1, p0, p2}, Lga;-><init>(ILl90;)V

    .line 34
    .line 35
    .line 36
    return-object p1

    .line 37
    :cond_2
    new-instance p3, Llo;

    .line 38
    .line 39
    invoke-direct {p3, p0, p1, p2}, Llo;-><init>(ILy9;Ll90;)V

    .line 40
    .line 41
    .line 42
    return-object p3

    .line 43
    :cond_3
    new-instance p0, Lga;

    .line 44
    .line 45
    invoke-direct {p0, p3, p2}, Lga;-><init>(ILl90;)V

    .line 46
    .line 47
    .line 48
    return-object p0

    .line 49
    :cond_4
    sget-object p0, Ly9;->SUSPEND:Ly9;

    .line 50
    .line 51
    if-ne p1, p0, :cond_5

    .line 52
    .line 53
    new-instance p0, Lga;

    .line 54
    .line 55
    const/4 p1, 0x0

    .line 56
    invoke-direct {p0, p1, p2}, Lga;-><init>(ILl90;)V

    .line 57
    .line 58
    .line 59
    return-object p0

    .line 60
    :cond_5
    new-instance p0, Llo;

    .line 61
    .line 62
    invoke-direct {p0, v1, p1, p2}, Llo;-><init>(ILy9;Ll90;)V

    .line 63
    .line 64
    .line 65
    return-object p0

    .line 66
    :cond_6
    sget-object p0, Ly9;->SUSPEND:Ly9;

    .line 67
    .line 68
    if-ne p1, p0, :cond_7

    .line 69
    .line 70
    new-instance p0, Llo;

    .line 71
    .line 72
    sget-object p1, Ly9;->DROP_OLDEST:Ly9;

    .line 73
    .line 74
    invoke-direct {p0, v1, p1, p2}, Llo;-><init>(ILy9;Ll90;)V

    .line 75
    .line 76
    .line 77
    return-object p0

    .line 78
    :cond_7
    const-string p0, "CONFLATED capacity cannot be used with non-default onBufferOverflow"

    .line 79
    .line 80
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    return-object v0

    .line 84
    :cond_8
    sget-object p0, Ly9;->SUSPEND:Ly9;

    .line 85
    .line 86
    if-ne p1, p0, :cond_9

    .line 87
    .line 88
    new-instance p0, Lga;

    .line 89
    .line 90
    sget-object p1, Llk;->h:Lkk;

    .line 91
    .line 92
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 93
    .line 94
    .line 95
    sget p1, Lkk;->b:I

    .line 96
    .line 97
    invoke-direct {p0, p1, p2}, Lga;-><init>(ILl90;)V

    .line 98
    .line 99
    .line 100
    return-object p0

    .line 101
    :cond_9
    new-instance p0, Llo;

    .line 102
    .line 103
    invoke-direct {p0, v1, p1, p2}, Llo;-><init>(ILy9;Ll90;)V

    .line 104
    .line 105
    .line 106
    return-object p0
.end method
