.class public final Lkx0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lbk1;
.implements Ltf0;
.implements Ljg1;


# instance fields
.field public final V:Lhu0;


# direct methods
.method public constructor <init>(Lhu0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lkx0;->V:Lhu0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final p()Lio;
    .locals 0

    .line 1
    iget-object p0, p0, Lkx0;->V:Lhu0;

    .line 2
    .line 3
    return-object p0
.end method

.method public final s()I
    .locals 1

    .line 1
    sget-object v0, Lsf0;->l:Lf7;

    .line 2
    .line 3
    invoke-interface {p0, v0}, Ld01;->f(Lf7;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ljava/lang/Integer;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method
