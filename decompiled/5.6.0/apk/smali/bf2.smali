.class public abstract Lbf2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Luk0;Lj90;)Lok0;
    .locals 2

    .line 1
    sget-object v0, Lbj2;->j0:Lbj2;

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    sget-object v1, Lrk0;->a:[I

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    aget p0, v1, p0

    .line 13
    .line 14
    const/4 v1, 0x1

    .line 15
    if-eq p0, v1, :cond_2

    .line 16
    .line 17
    const/4 v1, 0x2

    .line 18
    if-eq p0, v1, :cond_1

    .line 19
    .line 20
    const/4 v1, 0x3

    .line 21
    if-ne p0, v1, :cond_0

    .line 22
    .line 23
    new-instance p0, Loi1;

    .line 24
    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    .line 27
    .line 28
    iput-object p1, p0, Loi1;->V:Lj90;

    .line 29
    .line 30
    iput-object v0, p0, Loi1;->W:Ljava/lang/Object;

    .line 31
    .line 32
    return-object p0

    .line 33
    :cond_0
    invoke-static {}, Lb5;->m()V

    .line 34
    .line 35
    .line 36
    const/4 p0, 0x0

    .line 37
    return-object p0

    .line 38
    :cond_1
    new-instance p0, Lt31;

    .line 39
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    .line 42
    .line 43
    iput-object p1, p0, Lt31;->V:Lj90;

    .line 44
    .line 45
    iput-object v0, p0, Lt31;->W:Ljava/lang/Object;

    .line 46
    .line 47
    return-object p0

    .line 48
    :cond_2
    new-instance p0, Lcf1;

    .line 49
    .line 50
    invoke-direct {p0, p1}, Lcf1;-><init>(Lj90;)V

    .line 51
    .line 52
    .line 53
    return-object p0
.end method
