.class public final Lfy0;
.super Lgy0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lpj0;
.implements Ll90;


# virtual methods
.method public final computeReflected()Llj0;
    .locals 1

    .line 1
    sget-object v0, Ln01;->a:Lo01;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lfy0;->e()V

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    throw p0
.end method

.method public final e()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lgy0;->c()Lpj0;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Lfy0;

    .line 6
    .line 7
    invoke-virtual {p0}, Lfy0;->e()V

    .line 8
    .line 9
    .line 10
    return-void
.end method
