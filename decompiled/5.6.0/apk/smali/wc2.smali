.class public abstract Lwc2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Lq30;I)Lq30;
    .locals 4

    .line 1
    sget-object v0, Ly9;->SUSPEND:Ly9;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, -0x1

    .line 5
    if-gez p1, :cond_1

    .line 6
    .line 7
    const/4 v3, -0x2

    .line 8
    if-eq p1, v3, :cond_1

    .line 9
    .line 10
    if-ne p1, v2, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const-string p0, "Buffer size should be non-negative, BUFFERED, or CONFLATED, but was "

    .line 14
    .line 15
    invoke-static {p1, p0}, Lgp;->g(ILjava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {p0}, Lox0;->c(Ljava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    return-object v1

    .line 23
    :cond_1
    :goto_0
    if-ne p1, v2, :cond_2

    .line 24
    .line 25
    sget-object v0, Ly9;->DROP_OLDEST:Ly9;

    .line 26
    .line 27
    const/4 p1, 0x0

    .line 28
    :cond_2
    instance-of v2, p0, Lka0;

    .line 29
    .line 30
    if-eqz v2, :cond_3

    .line 31
    .line 32
    check-cast p0, Lka0;

    .line 33
    .line 34
    const/4 v2, 0x1

    .line 35
    invoke-static {p0, v1, p1, v0, v2}, Lka0;->g(Lka0;Lbe0;ILy9;I)Lq30;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    return-object p0

    .line 40
    :cond_3
    new-instance v1, Lpk;

    .line 41
    .line 42
    sget-object v2, Lhz;->V:Lhz;

    .line 43
    .line 44
    invoke-direct {v1, p1, v0, v2, p0}, Lok;-><init>(ILy9;Lkp;Lq30;)V

    .line 45
    .line 46
    .line 47
    return-object v1
.end method
