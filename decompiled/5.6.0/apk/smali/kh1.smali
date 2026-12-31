.class public final Lkh1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/util/Iterator;
.implements Loj0;


# instance fields
.field public final V:Ljava/util/Iterator;

.field public final synthetic W:Law;


# direct methods
.method public constructor <init>(Law;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lkh1;->W:Law;

    .line 5
    .line 6
    iget-object p1, p1, Law;->b:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p1, Lmm;

    .line 9
    .line 10
    iget-object p1, p1, Lmm;->b:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p1, Loh0;

    .line 13
    .line 14
    invoke-virtual {p1}, Loh0;->iterator()Ljava/util/Iterator;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    iput-object p1, p0, Lkh1;->V:Ljava/util/Iterator;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lkh1;->V:Ljava/util/Iterator;

    .line 2
    .line 3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final next()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lkh1;->W:Law;

    .line 2
    .line 3
    iget-object v0, v0, Law;->c:Lv90;

    .line 4
    .line 5
    check-cast v0, Lh;

    .line 6
    .line 7
    iget-object p0, p0, Lkh1;->V:Ljava/util/Iterator;

    .line 8
    .line 9
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {v0, p0}, Lh;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final remove()V
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string v0, "Operation is not supported for read-only collection"

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method
