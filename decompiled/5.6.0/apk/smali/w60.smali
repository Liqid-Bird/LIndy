.class public final synthetic Lw60;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic V:Lzm;

.field public final synthetic W:Lov;

.field public final synthetic X:Ly60;

.field public final synthetic Y:Z


# direct methods
.method public synthetic constructor <init>(Lzm;Lov;Ly60;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lw60;->V:Lzm;

    .line 5
    .line 6
    iput-object p2, p0, Lw60;->W:Lov;

    .line 7
    .line 8
    iput-object p3, p0, Lw60;->X:Ly60;

    .line 9
    .line 10
    iput-boolean p4, p0, Lw60;->Y:Z

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    check-cast p1, Ljava/lang/Throwable;

    .line 2
    .line 3
    iget-object v0, p0, Lw60;->V:Lzm;

    .line 4
    .line 5
    const-string v1, "CXCP"

    .line 6
    .line 7
    if-eqz p1, :cond_1

    .line 8
    .line 9
    invoke-static {}, Lnf2;->i()Z

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const-string p0, "propagateToFocusMeteringResultDeferred: completed exceptionally!"

    .line 16
    .line 17
    invoke-static {v1, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 18
    .line 19
    .line 20
    :cond_0
    invoke-virtual {v0, p1}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 21
    .line 22
    .line 23
    goto/16 :goto_2

    .line 24
    .line 25
    :cond_1
    iget-object p1, p0, Lw60;->W:Lov;

    .line 26
    .line 27
    invoke-interface {p1}, Lov;->d()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    check-cast p1, Lj21;

    .line 32
    .line 33
    invoke-static {v1}, Lnf2;->e(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    if-eqz v2, :cond_2

    .line 38
    .line 39
    new-instance v2, Ljava/lang/StringBuilder;

    .line 40
    .line 41
    const-string v3, "propagateToFocusMeteringResultDeferred: result3A = "

    .line 42
    .line 43
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    .line 55
    .line 56
    :cond_2
    iget v1, p1, Lj21;->a:I

    .line 57
    .line 58
    const/4 v2, 0x4

    .line 59
    if-ne v1, v2, :cond_3

    .line 60
    .line 61
    const-string p0, "Camera is not active."

    .line 62
    .line 63
    invoke-static {v0, p0}, Lgp;->t(Lzm;Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_3
    const/4 v3, 0x2

    .line 68
    if-ne v1, v3, :cond_4

    .line 69
    .line 70
    new-instance p0, Lo00;

    .line 71
    .line 72
    invoke-direct {p0, v2}, Lo00;-><init>(I)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0, p0}, Lej0;->S(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    goto :goto_2

    .line 79
    :cond_4
    iget-object v1, p0, Lw60;->X:Ly60;

    .line 80
    .line 81
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    iget v3, p1, Lj21;->a:I

    .line 85
    .line 86
    if-nez v3, :cond_8

    .line 87
    .line 88
    iget-object p1, p1, Lj21;->b:Ly2;

    .line 89
    .line 90
    if-eqz p1, :cond_5

    .line 91
    .line 92
    sget-object v3, Landroid/hardware/camera2/CaptureResult;->CONTROL_AF_STATE:Landroid/hardware/camera2/CaptureResult$Key;

    .line 93
    .line 94
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    iget-object p1, p1, Ly2;->V:Landroid/hardware/camera2/CaptureResult;

    .line 98
    .line 99
    invoke-virtual {p1, v3}, Landroid/hardware/camera2/CaptureResult;->get(Landroid/hardware/camera2/CaptureResult$Key;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object p1

    .line 103
    check-cast p1, Ljava/lang/Integer;

    .line 104
    .line 105
    :cond_5
    iget-boolean p0, p0, Lw60;->Y:Z

    .line 106
    .line 107
    if-nez p0, :cond_6

    .line 108
    .line 109
    goto :goto_0

    .line 110
    :cond_6
    sget-object p0, La2;->b:Ljava/util/List;

    .line 111
    .line 112
    iget-object p0, v1, Ly60;->m:Ljava/util/ArrayList;

    .line 113
    .line 114
    if-nez p0, :cond_7

    .line 115
    .line 116
    goto :goto_0

    .line 117
    :cond_7
    new-instance p1, La2;

    .line 118
    .line 119
    const/4 v1, 0x1

    .line 120
    invoke-direct {p1, v1}, La2;-><init>(I)V

    .line 121
    .line 122
    .line 123
    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    :goto_0
    new-instance p0, Lo00;

    .line 127
    .line 128
    invoke-direct {p0, v2}, Lo00;-><init>(I)V

    .line 129
    .line 130
    .line 131
    goto :goto_1

    .line 132
    :cond_8
    new-instance p0, Lo00;

    .line 133
    .line 134
    invoke-direct {p0, v2}, Lo00;-><init>(I)V

    .line 135
    .line 136
    .line 137
    :goto_1
    invoke-virtual {v0, p0}, Lej0;->S(Ljava/lang/Object;)Z

    .line 138
    .line 139
    .line 140
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 141
    .line 142
    return-object p0
.end method
