.class public final Les0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lej;
.implements Lom1;


# instance fields
.field public final V:Lfj;

.field public final synthetic W:Lfs0;


# direct methods
.method public constructor <init>(Lfs0;Lfj;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Les0;->W:Lfs0;

    .line 5
    .line 6
    iput-object p2, p0, Les0;->V:Lfj;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Lc51;I)V
    .locals 0

    .line 1
    iget-object p0, p0, Les0;->V:Lfj;

    .line 2
    .line 3
    invoke-virtual {p0, p1, p2}, Lfj;->a(Lc51;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final f(Ljava/lang/Object;Laa0;)V
    .locals 3

    .line 1
    check-cast p1, Lkotlin/Unit;

    .line 2
    .line 3
    sget-object p2, Lfs0;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iget-object v1, p0, Les0;->W:Lfs0;

    .line 7
    .line 8
    invoke-virtual {p2, v1, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    new-instance p2, Lh;

    .line 12
    .line 13
    invoke-direct {p2, v1, p0}, Lh;-><init>(Lfs0;Les0;)V

    .line 14
    .line 15
    .line 16
    iget-object p0, p0, Les0;->V:Lfj;

    .line 17
    .line 18
    iget v0, p0, Lcx;->X:I

    .line 19
    .line 20
    new-instance v1, Lz9;

    .line 21
    .line 22
    const/4 v2, 0x1

    .line 23
    invoke-direct {v1, v2, p2}, Lz9;-><init>(ILjava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p0, p1, v0, v1}, Lfj;->B(Ljava/lang/Object;ILaa0;)V

    .line 27
    .line 28
    .line 29
    return-void
.end method

.method public final g(Ljava/lang/Object;Laa0;)Lmr1;
    .locals 1

    .line 1
    check-cast p1, Lkotlin/Unit;

    .line 2
    .line 3
    new-instance p2, Lz9;

    .line 4
    .line 5
    iget-object v0, p0, Les0;->W:Lfs0;

    .line 6
    .line 7
    invoke-direct {p2, v0, p0}, Lz9;-><init>(Lfs0;Les0;)V

    .line 8
    .line 9
    .line 10
    iget-object p0, p0, Les0;->V:Lfj;

    .line 11
    .line 12
    invoke-virtual {p0, p1, p2}, Lfj;->E(Ljava/lang/Object;Laa0;)Lmr1;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    if-eqz p0, :cond_0

    .line 17
    .line 18
    sget-object p1, Lfs0;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    .line 19
    .line 20
    const/4 p2, 0x0

    .line 21
    invoke-virtual {p1, v0, p2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    :cond_0
    return-object p0
.end method

.method public final getContext()Lkp;
    .locals 0

    .line 1
    iget-object p0, p0, Les0;->V:Lfj;

    .line 2
    .line 3
    iget-object p0, p0, Lfj;->Z:Lkp;

    .line 4
    .line 5
    return-object p0
.end method

.method public final p(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iget-object p0, p0, Les0;->V:Lfj;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lfj;->p(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iget-object p0, p0, Les0;->V:Lfj;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lfj;->resumeWith(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
