.class public final Ljf0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lmf0;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    sget-object v0, Ltc1;->STILL_CAPTURE:Ltc1;

    .line 2
    .line 3
    sget-object v1, Lbj2;->Y:Lbj2;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 7
    .line 8
    .line 9
    move-result-object v2

    .line 10
    sget-object v3, Ls11;->c:Ls11;

    .line 11
    .line 12
    new-instance v4, Lr11;

    .line 13
    .line 14
    invoke-direct {v4, v1, v3}, Lr11;-><init>(Lbj2;Ls11;)V

    .line 15
    .line 16
    .line 17
    new-instance v1, Lxe0;

    .line 18
    .line 19
    const/4 v3, 0x1

    .line 20
    invoke-direct {v1, v3}, Lxe0;-><init>(I)V

    .line 21
    .line 22
    .line 23
    sget-object v3, Lbk1;->H:Lf7;

    .line 24
    .line 25
    const/4 v5, 0x4

    .line 26
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    iget-object v1, v1, Lxe0;->W:Lzr0;

    .line 31
    .line 32
    invoke-virtual {v1, v3, v5}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    sget-object v3, Lbk1;->T:Lf7;

    .line 36
    .line 37
    invoke-virtual {v1, v3, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 38
    .line 39
    .line 40
    sget-object v0, Ltf0;->o:Lf7;

    .line 41
    .line 42
    invoke-virtual {v1, v0, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    sget-object v0, Ltf0;->w:Lf7;

    .line 46
    .line 47
    invoke-virtual {v1, v0, v4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    sget-object v0, Lmf0;->Z:Lf7;

    .line 51
    .line 52
    invoke-virtual {v1, v0, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 53
    .line 54
    .line 55
    sget-object v0, Lsf0;->n:Lf7;

    .line 56
    .line 57
    sget-object v2, Lay;->d:Lay;

    .line 58
    .line 59
    invoke-virtual {v1, v0, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    new-instance v0, Lmf0;

    .line 63
    .line 64
    invoke-static {v1}, Lhu0;->a(Lio;)Lhu0;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    invoke-direct {v0, v1}, Lmf0;-><init>(Lhu0;)V

    .line 69
    .line 70
    .line 71
    sput-object v0, Ljf0;->a:Lmf0;

    .line 72
    .line 73
    return-void
.end method
