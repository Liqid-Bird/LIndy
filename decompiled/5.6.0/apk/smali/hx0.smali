.class public final Lhx0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lkx0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    sget-object v0, Lbj2;->Y:Lbj2;

    .line 2
    .line 3
    sget-object v1, Ls11;->c:Ls11;

    .line 4
    .line 5
    new-instance v2, Lr11;

    .line 6
    .line 7
    invoke-direct {v2, v0, v1}, Lr11;-><init>(Lbj2;Ls11;)V

    .line 8
    .line 9
    .line 10
    new-instance v0, Lxe0;

    .line 11
    .line 12
    const/4 v1, 0x2

    .line 13
    invoke-direct {v0, v1}, Lxe0;-><init>(I)V

    .line 14
    .line 15
    .line 16
    sget-object v3, Lbk1;->H:Lf7;

    .line 17
    .line 18
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    iget-object v0, v0, Lxe0;->W:Lzr0;

    .line 23
    .line 24
    invoke-virtual {v0, v3, v1}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    sget-object v1, Ltf0;->o:Lf7;

    .line 28
    .line 29
    const/4 v3, 0x0

    .line 30
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    invoke-virtual {v0, v1, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    sget-object v1, Ltf0;->w:Lf7;

    .line 38
    .line 39
    invoke-virtual {v0, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    sget-object v1, Lbk1;->N:Lf7;

    .line 43
    .line 44
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 45
    .line 46
    invoke-virtual {v0, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    sget-object v1, Lsf0;->n:Lf7;

    .line 50
    .line 51
    sget-object v2, Lay;->c:Lay;

    .line 52
    .line 53
    invoke-virtual {v0, v1, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    new-instance v1, Lkx0;

    .line 57
    .line 58
    invoke-static {v0}, Lhu0;->a(Lio;)Lhu0;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    invoke-direct {v1, v0}, Lkx0;-><init>(Lhu0;)V

    .line 63
    .line 64
    .line 65
    sput-object v1, Lhx0;->a:Lkx0;

    .line 66
    .line 67
    return-void
.end method
