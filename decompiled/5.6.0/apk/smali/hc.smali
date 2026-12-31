.class public final Lhc;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public final V:Log1;

.field public final W:Ljava/lang/String;

.field public final X:Landroid/hardware/camera2/CameraManager;

.field public final Y:Lwo;

.field public final Z:Lj5;

.field public final a0:Ltb1;

.field public final b0:Lf01;

.field public final c0:Lv61;

.field public final d0:Le01;

.field public final e0:Lcb;

.field public final f0:Lib1;


# direct methods
.method public constructor <init>(Lly0;Log1;Ljava/lang/String;Lsi0;)V
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p2, p0, Lhc;->V:Log1;

    .line 11
    .line 12
    iput-object p3, p0, Lhc;->W:Ljava/lang/String;

    .line 13
    .line 14
    invoke-interface {p1}, Lly0;->get()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    check-cast p1, Landroid/hardware/camera2/CameraManager;

    .line 19
    .line 20
    iput-object p1, p0, Lhc;->X:Landroid/hardware/camera2/CameraManager;

    .line 21
    .line 22
    new-instance p1, Lod1;

    .line 23
    .line 24
    invoke-direct {p1, p4}, Lui0;-><init>(Lsi0;)V

    .line 25
    .line 26
    .line 27
    iget-object p2, p2, Log1;->f:Lr00;

    .line 28
    .line 29
    new-instance p3, Lpp;

    .line 30
    .line 31
    const-string p4, "CXCP-CameraStatusMonitor"

    .line 32
    .line 33
    invoke-direct {p3, p4}, Lpp;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    invoke-static {p2, p3}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 37
    .line 38
    .line 39
    move-result-object p2

    .line 40
    invoke-static {p1, p2}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-static {p1}, Lu92;->a(Lkp;)Lwo;

    .line 45
    .line 46
    .line 47
    move-result-object p1

    .line 48
    iput-object p1, p0, Lhc;->Y:Lwo;

    .line 49
    .line 50
    const/4 p2, 0x0

    .line 51
    invoke-static {p2}, Lmv1;->a(Z)Lj5;

    .line 52
    .line 53
    .line 54
    move-result-object p3

    .line 55
    iput-object p3, p0, Lhc;->Z:Lj5;

    .line 56
    .line 57
    sget-object p3, Lzh;->a:Lzh;

    .line 58
    .line 59
    invoke-static {p3}, Lju1;->a(Ljava/lang/Object;)Ltb1;

    .line 60
    .line 61
    .line 62
    move-result-object p3

    .line 63
    iput-object p3, p0, Lhc;->a0:Ltb1;

    .line 64
    .line 65
    new-instance p4, Lf01;

    .line 66
    .line 67
    invoke-direct {p4, p3}, Lf01;-><init>(Ltb1;)V

    .line 68
    .line 69
    .line 70
    iput-object p4, p0, Lhc;->b0:Lf01;

    .line 71
    .line 72
    sget-object p3, Ly9;->SUSPEND:Ly9;

    .line 73
    .line 74
    invoke-static {p2, p2, p3}, Lfu1;->a(IILy9;)Lv61;

    .line 75
    .line 76
    .line 77
    move-result-object p2

    .line 78
    iput-object p2, p0, Lhc;->c0:Lv61;

    .line 79
    .line 80
    new-instance p4, Le01;

    .line 81
    .line 82
    const/4 v0, 0x0

    .line 83
    invoke-direct {p4, p2, v0}, Le01;-><init>(Lv61;Lib1;)V

    .line 84
    .line 85
    .line 86
    iput-object p4, p0, Lhc;->d0:Le01;

    .line 87
    .line 88
    new-instance p2, Leb;

    .line 89
    .line 90
    const/4 p4, 0x2

    .line 91
    invoke-direct {p2, p0, v0, p4}, Leb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 92
    .line 93
    .line 94
    new-instance p4, Lcb;

    .line 95
    .line 96
    sget-object v1, Lhz;->V:Lhz;

    .line 97
    .line 98
    const/4 v2, -0x2

    .line 99
    invoke-direct {p4, p2, v1, v2, p3}, Lcb;-><init>(Lz90;Lkp;ILy9;)V

    .line 100
    .line 101
    .line 102
    iput-object p4, p0, Lhc;->e0:Lcb;

    .line 103
    .line 104
    new-instance p2, Lf1;

    .line 105
    .line 106
    const/4 p3, 0x1

    .line 107
    invoke-direct {p2, p0, v0, p3}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 108
    .line 109
    .line 110
    const/4 p3, 0x3

    .line 111
    invoke-static {p1, v0, v0, p2, p3}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    iput-object p1, p0, Lhc;->f0:Lib1;

    .line 116
    .line 117
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 2

    .line 1
    iget-object v0, p0, Lhc;->Z:Lj5;

    .line 2
    .line 3
    invoke-virtual {v0}, Lj5;->a()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v0, p0, Lhc;->f0:Lib1;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-virtual {v0, v1}, Lej0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lhc;->Y:Lwo;

    .line 16
    .line 17
    invoke-static {p0}, Lu92;->b(Lup;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method
