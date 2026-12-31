.class public final Lzl0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:Lkl0;

.field public b:Lvl0;


# virtual methods
.method public final a(Lyl0;Ljl0;)V
    .locals 3

    .line 1
    invoke-virtual {p2}, Ljl0;->a()Lkl0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lzl0;->a:Lkl0;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0, v1}, Ljava/lang/Enum;->compareTo(Ljava/lang/Enum;)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    if-gez v2, :cond_0

    .line 17
    .line 18
    move-object v1, v0

    .line 19
    :cond_0
    iput-object v1, p0, Lzl0;->a:Lkl0;

    .line 20
    .line 21
    iget-object v1, p0, Lzl0;->b:Lvl0;

    .line 22
    .line 23
    invoke-interface {v1, p1, p2}, Lvl0;->n(Lyl0;Ljl0;)V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Lzl0;->a:Lkl0;

    .line 27
    .line 28
    return-void
.end method
