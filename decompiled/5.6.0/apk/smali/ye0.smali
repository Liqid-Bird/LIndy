.class public final Lye0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lef0;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Landroid/util/Size;

    .line 2
    .line 3
    const/16 v1, 0x280

    .line 4
    .line 5
    const/16 v2, 0x1e0

    .line 6
    .line 7
    invoke-direct {v0, v1, v2}, Landroid/util/Size;-><init>(II)V

    .line 8
    .line 9
    .line 10
    sget-object v1, Lbj2;->Y:Lbj2;

    .line 11
    .line 12
    new-instance v2, Ls11;

    .line 13
    .line 14
    sget-object v3, Lla1;->b:Landroid/util/Size;

    .line 15
    .line 16
    invoke-direct {v2, v3}, Ls11;-><init>(Landroid/util/Size;)V

    .line 17
    .line 18
    .line 19
    new-instance v3, Lr11;

    .line 20
    .line 21
    invoke-direct {v3, v1, v2}, Lr11;-><init>(Lbj2;Ls11;)V

    .line 22
    .line 23
    .line 24
    new-instance v1, Lxe0;

    .line 25
    .line 26
    const/4 v2, 0x0

    .line 27
    invoke-direct {v1, v2}, Lxe0;-><init>(I)V

    .line 28
    .line 29
    .line 30
    sget-object v4, Ltf0;->t:Lf7;

    .line 31
    .line 32
    iget-object v1, v1, Lxe0;->W:Lzr0;

    .line 33
    .line 34
    invoke-virtual {v1, v4, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    sget-object v0, Lbk1;->H:Lf7;

    .line 38
    .line 39
    const/4 v4, 0x1

    .line 40
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    invoke-virtual {v1, v0, v4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    sget-object v0, Ltf0;->o:Lf7;

    .line 48
    .line 49
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    invoke-virtual {v1, v0, v2}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 54
    .line 55
    .line 56
    sget-object v0, Ltf0;->w:Lf7;

    .line 57
    .line 58
    invoke-virtual {v1, v0, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 59
    .line 60
    .line 61
    sget-object v0, Lay;->d:Lay;

    .line 62
    .line 63
    invoke-virtual {v0, v0}, Lay;->equals(Ljava/lang/Object;)Z

    .line 64
    .line 65
    .line 66
    move-result v2

    .line 67
    if-eqz v2, :cond_0

    .line 68
    .line 69
    sget-object v2, Lsf0;->n:Lf7;

    .line 70
    .line 71
    invoke-virtual {v1, v2, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    new-instance v0, Lef0;

    .line 75
    .line 76
    invoke-static {v1}, Lhu0;->a(Lio;)Lhu0;

    .line 77
    .line 78
    .line 79
    move-result-object v1

    .line 80
    invoke-direct {v0, v1}, Lef0;-><init>(Lhu0;)V

    .line 81
    .line 82
    .line 83
    sput-object v0, Lye0;->a:Lef0;

    .line 84
    .line 85
    return-void

    .line 86
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    .line 87
    .line 88
    const-string v1, "ImageAnalysis currently only supports SDR"

    .line 89
    .line 90
    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    throw v0
.end method
