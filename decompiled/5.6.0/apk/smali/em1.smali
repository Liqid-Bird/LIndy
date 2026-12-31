.class public final Lem1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lvf;


# instance fields
.field public final V:Lhm1;

.field public final W:Lim1;

.field public final X:Lfm1;


# direct methods
.method public constructor <init>(Lvf;Lfm1;Lox0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lem1;->X:Lfm1;

    .line 5
    .line 6
    new-instance p2, Lhm1;

    .line 7
    .line 8
    invoke-interface {p1}, Lvf;->m()Lje;

    .line 9
    .line 10
    .line 11
    move-result-object p3

    .line 12
    invoke-direct {p2, p3}, Lo70;-><init>(Lje;)V

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Lem1;->V:Lhm1;

    .line 16
    .line 17
    new-instance p2, Lim1;

    .line 18
    .line 19
    invoke-interface {p1}, Lvf;->k()Ltf;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    invoke-direct {p2, p1}, Lim1;-><init>(Ltf;)V

    .line 24
    .line 25
    .line 26
    iput-object p2, p0, Lem1;->W:Lim1;

    .line 27
    .line 28
    return-void
.end method


# virtual methods
.method public final c(Laj1;)V
    .locals 0

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lem1;->X:Lfm1;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lfm1;->c(Laj1;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final f(Ljava/util/ArrayList;)V
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "Operation not supported by VirtualCamera."

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public final g(Ljava/util/ArrayList;)V
    .locals 0

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string p1, "Operation not supported by VirtualCamera."

    .line 4
    .line 5
    invoke-direct {p0, p1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public final i()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final k()Ltf;
    .locals 0

    .line 1
    iget-object p0, p0, Lem1;->W:Lim1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final l(Laj1;)V
    .locals 0

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lem1;->X:Lfm1;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lfm1;->l(Laj1;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final m()Lje;
    .locals 0

    .line 1
    iget-object p0, p0, Lem1;->V:Lhm1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final n(Laj1;)V
    .locals 0

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lem1;->X:Lfm1;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lfm1;->n(Laj1;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final p(Laj1;)V
    .locals 0

    .line 1
    invoke-static {}, Lnh2;->a()V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lem1;->X:Lfm1;

    .line 5
    .line 6
    invoke-virtual {p0, p1}, Lfm1;->p(Laj1;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final release()Lkn0;
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string v0, "Operation not supported by VirtualCamera."

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method
