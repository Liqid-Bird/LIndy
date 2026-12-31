.class public Ld50;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Li9;
.implements Lky0;
.implements Lb51;
.implements Lk1;
.implements Ljr;
.implements Lgb;
.implements Lnq0;
.implements Lby0;
.implements Lne1;


# static fields
.field public static volatile X:Ld50;


# instance fields
.field public final synthetic V:I

.field public W:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    .line 1
    iput p1, p0, Ld50;->V:I

    .line 2
    .line 3
    sparse-switch p1, :sswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p1, Ljava/util/HashMap;

    .line 10
    .line 11
    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 12
    .line 13
    .line 14
    iput-object p1, p0, Ld50;->W:Ljava/lang/Object;

    .line 15
    .line 16
    return-void

    .line 17
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    new-instance p1, Lt1;

    .line 21
    .line 22
    invoke-direct {p1, p0}, Lt1;-><init>(Ld50;)V

    .line 23
    .line 24
    .line 25
    new-instance v0, Lcf1;

    .line 26
    .line 27
    invoke-direct {v0, p1}, Lcf1;-><init>(Lj90;)V

    .line 28
    .line 29
    .line 30
    iput-object v0, p0, Ld50;->W:Ljava/lang/Object;

    .line 31
    .line 32
    return-void

    .line 33
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    .line 35
    .line 36
    new-instance p1, Ljava/util/ArrayList;

    .line 37
    .line 38
    const/16 v0, 0x9

    .line 39
    .line 40
    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 41
    .line 42
    .line 43
    iput-object p1, p0, Ld50;->W:Ljava/lang/Object;

    .line 44
    .line 45
    return-void

    .line 46
    :sswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    .line 48
    .line 49
    sget-object p1, Llw;->a:Lrz0;

    .line 50
    .line 51
    const-class p1, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;

    .line 52
    .line 53
    invoke-static {}, Llw;->a()Lrz0;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    invoke-virtual {v0, p1}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    .line 58
    .line 59
    .line 60
    move-result-object p1

    .line 61
    check-cast p1, Landroidx/camera/camera2/compat/quirk/CloseCameraDeviceOnCameraGraphCloseQuirk;

    .line 62
    .line 63
    iput-object p1, p0, Ld50;->W:Ljava/lang/Object;

    .line 64
    .line 65
    return-void

    .line 66
    :sswitch_3
    invoke-static {}, Lzr0;->o()Lzr0;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    invoke-direct {p0, p1}, Ld50;-><init>(Lzr0;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :sswitch_4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    .line 76
    .line 77
    new-instance p1, Ljava/util/concurrent/atomic/AtomicInteger;

    .line 78
    .line 79
    const/4 v0, 0x0

    .line 80
    invoke-direct {p1, v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>(I)V

    .line 81
    .line 82
    .line 83
    iput-object p1, p0, Ld50;->W:Ljava/lang/Object;

    .line 84
    .line 85
    return-void

    .line 86
    nop

    .line 87
    :sswitch_data_0
    .sparse-switch
        0x2 -> :sswitch_4
        0x3 -> :sswitch_3
        0x4 -> :sswitch_2
        0x1a -> :sswitch_1
        0x1d -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 102
    iput p1, p0, Ld50;->V:I

    iput-object p2, p0, Ld50;->W:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(IZ)V
    .locals 0

    .line 87
    iput p1, p0, Ld50;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lej0;)V
    .locals 1

    const/16 v0, 0x19

    iput v0, p0, Ld50;->V:I

    sget-object v0, Ldj0;->V:Ldj0;

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    iput-object p1, p0, Ld50;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Llt;I)V
    .locals 8

    iput p2, p0, Ld50;->V:I

    packed-switch p2, :pswitch_data_0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    new-instance p2, Lo00;

    const/16 v0, 0xd

    .line 90
    invoke-direct {p2, v0}, Lo00;-><init>(I)V

    .line 91
    new-instance v1, Lx0;

    sget-object v4, Lbj2;->d0:Lbj2;

    const/4 v5, 0x0

    const/16 v6, 0xc

    .line 92
    const-string v3, "flutter/navigation"

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 93
    iput-object v1, p0, Ld50;->W:Ljava/lang/Object;

    .line 94
    invoke-virtual {v1, p2}, Lx0;->E(Lnq0;)V

    return-void

    :pswitch_0
    move-object v2, p1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    new-instance p1, Lv21;

    const/16 p2, 0x1d

    invoke-direct {p1, p2, p0}, Lv21;-><init>(ILjava/lang/Object;)V

    move-object v3, v2

    .line 97
    new-instance v2, Lx0;

    sget-object v5, Llb1;->V:Llb1;

    const/4 v6, 0x0

    const/16 v7, 0xc

    .line 98
    const-string v4, "flutter/spellcheck"

    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 99
    invoke-virtual {v2, p1}, Lx0;->E(Lnq0;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x1b
        :pswitch_0
    .end packed-switch
.end method

.method public constructor <init>(Lm40;Ls00;)V
    .locals 0

    const/16 p2, 0xe

    iput p2, p0, Ld50;->V:I

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 101
    iput-object p1, p0, Ld50;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lz3;)V
    .locals 1

    const/16 v0, 0x8

    iput v0, p0, Ld50;->V:I

    .line 103
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 104
    new-instance v0, Lao;

    invoke-direct {v0, p1}, Lao;-><init>(Lz3;)V

    iput-object v0, p0, Ld50;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lzr0;)V
    .locals 5

    const/4 v0, 0x3

    iput v0, p0, Ld50;->V:I

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Ld50;->W:Ljava/lang/Object;

    .line 109
    sget-object v0, Ljf1;->B:Lf7;

    const/4 v1, 0x0

    .line 110
    invoke-virtual {p1, v0, v1}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 111
    const-class v3, Lzi;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 112
    :cond_0
    const-string p1, "Invalid target class configuration for "

    const-string v0, ": "

    invoke-static {p1, p0, v0, v2}, Lb5;->q(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    throw v1

    .line 113
    :cond_1
    :goto_0
    invoke-virtual {p1, v0, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 114
    sget-object p0, Ljf1;->A:Lf7;

    invoke-virtual {p1, p0, v1}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 116
    invoke-virtual {p1, p0, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public static n(Ld50;Ljava/lang/Object;)Lnr;
    .locals 3

    .line 1
    const-string v0, "androidx.credentials.TYPE_CLEAR_RESTORE_CREDENTIAL"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Ld50;->x()Lnr;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0

    .line 14
    :cond_0
    instance-of v0, p1, Llb0;

    .line 15
    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    check-cast p1, Llb0;

    .line 19
    .line 20
    iget-object p1, p1, Llb0;->a:Ljava/util/List;

    .line 21
    .line 22
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-eqz v0, :cond_1

    .line 31
    .line 32
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    check-cast v0, Lmr;

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_1
    iget-object p1, p0, Ld50;->W:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p1, Landroid/content/Context;

    .line 42
    .line 43
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    const-string v1, "android.software.leanback"

    .line 48
    .line 49
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-nez v0, :cond_7

    .line 54
    .line 55
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    const-string v1, "android.hardware.type.automotive"

    .line 60
    .line 61
    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    .line 62
    .line 63
    .line 64
    move-result v0

    .line 65
    if-eqz v0, :cond_2

    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 69
    .line 70
    const/16 v1, 0x22

    .line 71
    .line 72
    const/4 v2, 0x0

    .line 73
    if-lt v0, v1, :cond_5

    .line 74
    .line 75
    new-instance v0, Lbs;

    .line 76
    .line 77
    invoke-direct {v0, p1}, Lbs;-><init>(Landroid/content/Context;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v0}, Lbs;->isAvailableOnDevice()Z

    .line 81
    .line 82
    .line 83
    move-result p1

    .line 84
    if-eqz p1, :cond_3

    .line 85
    .line 86
    move-object v2, v0

    .line 87
    :cond_3
    if-nez v2, :cond_4

    .line 88
    .line 89
    invoke-virtual {p0}, Ld50;->x()Lnr;

    .line 90
    .line 91
    .line 92
    move-result-object p0

    .line 93
    return-object p0

    .line 94
    :cond_4
    return-object v2

    .line 95
    :cond_5
    const/16 p1, 0x21

    .line 96
    .line 97
    if-gt v0, p1, :cond_6

    .line 98
    .line 99
    invoke-virtual {p0}, Ld50;->x()Lnr;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    return-object p0

    .line 104
    :cond_6
    return-object v2

    .line 105
    :cond_7
    :goto_1
    invoke-virtual {p0}, Ld50;->x()Lnr;

    .line 106
    .line 107
    .line 108
    move-result-object p0

    .line 109
    return-object p0
.end method

.method private final q(Lmq0;Lg60;)V
    .locals 16

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    move-object/from16 v1, p0

    .line 4
    .line 5
    move-object/from16 v2, p2

    .line 6
    .line 7
    iget-object v1, v1, Ld50;->W:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Lyc0;

    .line 10
    .line 11
    iget-object v3, v1, Lyc0;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v3, Ld50;

    .line 14
    .line 15
    if-nez v3, :cond_0

    .line 16
    .line 17
    goto/16 :goto_7

    .line 18
    .line 19
    :cond_0
    iget-object v4, v0, Lmq0;->a:Ljava/lang/String;

    .line 20
    .line 21
    iget-object v0, v0, Lmq0;->b:Ljava/lang/Object;

    .line 22
    .line 23
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    const/4 v7, 0x5

    .line 28
    const/4 v8, 0x4

    .line 29
    const/4 v9, 0x3

    .line 30
    const/4 v10, 0x2

    .line 31
    const/4 v11, 0x1

    .line 32
    const/4 v12, 0x0

    .line 33
    const/4 v13, -0x1

    .line 34
    sparse-switch v5, :sswitch_data_0

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :sswitch_0
    const-string v5, "dispose"

    .line 39
    .line 40
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    if-nez v4, :cond_1

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_1
    const/4 v13, 0x6

    .line 48
    goto :goto_0

    .line 49
    :sswitch_1
    const-string v5, "isSurfaceControlEnabled"

    .line 50
    .line 51
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v4

    .line 55
    if-nez v4, :cond_2

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_2
    move v13, v7

    .line 59
    goto :goto_0

    .line 60
    :sswitch_2
    const-string v5, "setDirection"

    .line 61
    .line 62
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v4

    .line 66
    if-nez v4, :cond_3

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_3
    move v13, v8

    .line 70
    goto :goto_0

    .line 71
    :sswitch_3
    const-string v5, "rejectGesture"

    .line 72
    .line 73
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v4

    .line 77
    if-nez v4, :cond_4

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_4
    move v13, v9

    .line 81
    goto :goto_0

    .line 82
    :sswitch_4
    const-string v5, "touch"

    .line 83
    .line 84
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v4

    .line 88
    if-nez v4, :cond_5

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_5
    move v13, v10

    .line 92
    goto :goto_0

    .line 93
    :sswitch_5
    const-string v5, "clearFocus"

    .line 94
    .line 95
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v4

    .line 99
    if-nez v4, :cond_6

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_6
    move v13, v11

    .line 103
    goto :goto_0

    .line 104
    :sswitch_6
    const-string v5, "create"

    .line 105
    .line 106
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result v4

    .line 110
    if-nez v4, :cond_7

    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_7
    move v13, v12

    .line 114
    :goto_0
    const-string v4, "PlatformViewsController2"

    .line 115
    .line 116
    const-string v5, "direction"

    .line 117
    .line 118
    const-string v14, "id"

    .line 119
    .line 120
    const-string v15, "error"

    .line 121
    .line 122
    const/4 v6, 0x0

    .line 123
    packed-switch v13, :pswitch_data_0

    .line 124
    .line 125
    .line 126
    invoke-virtual {v2}, Lg60;->b()V

    .line 127
    .line 128
    .line 129
    return-void

    .line 130
    :pswitch_0
    check-cast v0, Ljava/util/Map;

    .line 131
    .line 132
    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v0

    .line 136
    check-cast v0, Ljava/lang/Integer;

    .line 137
    .line 138
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 139
    .line 140
    .line 141
    move-result v0

    .line 142
    :try_start_0
    iget-object v1, v1, Lyc0;->W:Ljava/lang/Object;

    .line 143
    .line 144
    check-cast v1, Ld50;

    .line 145
    .line 146
    invoke-virtual {v1, v0}, Ld50;->m(I)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v2, v6}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 150
    .line 151
    .line 152
    goto/16 :goto_7

    .line 153
    .line 154
    :catch_0
    move-exception v0

    .line 155
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 156
    .line 157
    .line 158
    move-result-object v0

    .line 159
    invoke-virtual {v2, v15, v0, v6}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 160
    .line 161
    .line 162
    goto/16 :goto_7

    .line 163
    .line 164
    :pswitch_1
    iget-object v0, v3, Ld50;->W:Ljava/lang/Object;

    .line 165
    .line 166
    check-cast v0, Lkw0;

    .line 167
    .line 168
    iget-object v0, v0, Lkw0;->Y:Lio/flutter/embedding/engine/FlutterJNI;

    .line 169
    .line 170
    if-nez v0, :cond_8

    .line 171
    .line 172
    goto :goto_1

    .line 173
    :cond_8
    invoke-virtual {v0}, Lio/flutter/embedding/engine/FlutterJNI;->IsSurfaceControlEnabled()Z

    .line 174
    .line 175
    .line 176
    move-result v12

    .line 177
    :goto_1
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    invoke-virtual {v2, v0}, Lg60;->d(Ljava/lang/Object;)V

    .line 182
    .line 183
    .line 184
    return-void

    .line 185
    :pswitch_2
    check-cast v0, Ljava/util/Map;

    .line 186
    .line 187
    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v3

    .line 191
    check-cast v3, Ljava/lang/Integer;

    .line 192
    .line 193
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 194
    .line 195
    .line 196
    move-result v3

    .line 197
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object v0

    .line 201
    check-cast v0, Ljava/lang/Integer;

    .line 202
    .line 203
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 204
    .line 205
    .line 206
    :try_start_1
    iget-object v0, v1, Lyc0;->W:Ljava/lang/Object;

    .line 207
    .line 208
    check-cast v0, Ld50;

    .line 209
    .line 210
    iget-object v0, v0, Ld50;->W:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast v0, Lkw0;

    .line 213
    .line 214
    iget-object v0, v0, Lkw0;->b0:Landroid/util/SparseArray;

    .line 215
    .line 216
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 217
    .line 218
    .line 219
    move-result-object v0

    .line 220
    if-nez v0, :cond_9

    .line 221
    .line 222
    new-instance v0, Ljava/lang/StringBuilder;

    .line 223
    .line 224
    const-string v1, "Setting direction to an unknown view with id: "

    .line 225
    .line 226
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 230
    .line 231
    .line 232
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 233
    .line 234
    .line 235
    move-result-object v0

    .line 236
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    .line 238
    .line 239
    invoke-virtual {v2, v6}, Lg60;->d(Ljava/lang/Object;)V

    .line 240
    .line 241
    .line 242
    goto/16 :goto_7

    .line 243
    .line 244
    :catch_1
    move-exception v0

    .line 245
    goto :goto_2

    .line 246
    :cond_9
    new-instance v0, Ljava/lang/ClassCastException;

    .line 247
    .line 248
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 249
    .line 250
    .line 251
    throw v0
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    .line 252
    :goto_2
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 253
    .line 254
    .line 255
    move-result-object v0

    .line 256
    invoke-virtual {v2, v15, v0, v6}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 257
    .line 258
    .line 259
    goto/16 :goto_7

    .line 260
    .line 261
    :pswitch_3
    check-cast v0, Ljava/util/Map;

    .line 262
    .line 263
    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 264
    .line 265
    .line 266
    move-result-object v3

    .line 267
    check-cast v3, Ljava/lang/Integer;

    .line 268
    .line 269
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 270
    .line 271
    .line 272
    move-result v3

    .line 273
    const-string v4, "gestureId"

    .line 274
    .line 275
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    move-result-object v0

    .line 279
    check-cast v0, Ljava/lang/Number;

    .line 280
    .line 281
    if-eqz v0, :cond_a

    .line 282
    .line 283
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 284
    .line 285
    .line 286
    move-result-wide v4

    .line 287
    goto :goto_3

    .line 288
    :cond_a
    const-wide/16 v4, 0x0

    .line 289
    .line 290
    :goto_3
    :try_start_2
    iget-object v0, v1, Lyc0;->W:Ljava/lang/Object;

    .line 291
    .line 292
    check-cast v0, Ld50;

    .line 293
    .line 294
    iget-object v0, v0, Ld50;->W:Ljava/lang/Object;

    .line 295
    .line 296
    check-cast v0, Lkw0;

    .line 297
    .line 298
    iget-object v1, v0, Lkw0;->d0:Ldk0;

    .line 299
    .line 300
    new-instance v7, Ltr0;

    .line 301
    .line 302
    iget-object v1, v1, Ldk0;->W:Ljava/lang/Object;

    .line 303
    .line 304
    check-cast v1, Landroid/util/LongSparseArray;

    .line 305
    .line 306
    invoke-virtual {v1, v4, v5}, Landroid/util/LongSparseArray;->get(J)Ljava/lang/Object;

    .line 307
    .line 308
    .line 309
    move-result-object v1

    .line 310
    check-cast v1, Landroid/view/MotionEvent;

    .line 311
    .line 312
    if-nez v1, :cond_b

    .line 313
    .line 314
    goto :goto_4

    .line 315
    :cond_b
    iget-object v0, v0, Lkw0;->c0:Landroid/util/SparseArray;

    .line 316
    .line 317
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 318
    .line 319
    .line 320
    move-result-object v0

    .line 321
    invoke-static {v0}, Lgp;->A(Ljava/lang/Object;)V

    .line 322
    .line 323
    .line 324
    :goto_4
    invoke-virtual {v2, v6}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_2

    .line 325
    .line 326
    .line 327
    goto/16 :goto_7

    .line 328
    .line 329
    :catch_2
    move-exception v0

    .line 330
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 331
    .line 332
    .line 333
    move-result-object v0

    .line 334
    invoke-virtual {v2, v15, v0, v6}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 335
    .line 336
    .line 337
    goto/16 :goto_7

    .line 338
    .line 339
    :pswitch_4
    check-cast v0, Ljava/util/List;

    .line 340
    .line 341
    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 342
    .line 343
    .line 344
    move-result-object v3

    .line 345
    check-cast v3, Ljava/lang/Integer;

    .line 346
    .line 347
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 348
    .line 349
    .line 350
    move-result v3

    .line 351
    invoke-interface {v0, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 352
    .line 353
    .line 354
    move-result-object v5

    .line 355
    check-cast v5, Ljava/lang/Number;

    .line 356
    .line 357
    invoke-interface {v0, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 358
    .line 359
    .line 360
    move-result-object v5

    .line 361
    check-cast v5, Ljava/lang/Number;

    .line 362
    .line 363
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 364
    .line 365
    .line 366
    move-result-object v5

    .line 367
    check-cast v5, Ljava/lang/Integer;

    .line 368
    .line 369
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 370
    .line 371
    .line 372
    invoke-interface {v0, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 373
    .line 374
    .line 375
    move-result-object v5

    .line 376
    check-cast v5, Ljava/lang/Integer;

    .line 377
    .line 378
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 379
    .line 380
    .line 381
    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 382
    .line 383
    .line 384
    const/4 v5, 0x6

    .line 385
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 386
    .line 387
    .line 388
    const/4 v5, 0x7

    .line 389
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 390
    .line 391
    .line 392
    move-result-object v5

    .line 393
    check-cast v5, Ljava/lang/Integer;

    .line 394
    .line 395
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 396
    .line 397
    .line 398
    const/16 v5, 0x8

    .line 399
    .line 400
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 401
    .line 402
    .line 403
    move-result-object v5

    .line 404
    check-cast v5, Ljava/lang/Integer;

    .line 405
    .line 406
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 407
    .line 408
    .line 409
    const/16 v5, 0x9

    .line 410
    .line 411
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 412
    .line 413
    .line 414
    move-result-object v5

    .line 415
    check-cast v5, Ljava/lang/Double;

    .line 416
    .line 417
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 418
    .line 419
    .line 420
    const/16 v5, 0xa

    .line 421
    .line 422
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 423
    .line 424
    .line 425
    move-result-object v5

    .line 426
    check-cast v5, Ljava/lang/Double;

    .line 427
    .line 428
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 429
    .line 430
    .line 431
    const/16 v5, 0xb

    .line 432
    .line 433
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 434
    .line 435
    .line 436
    move-result-object v5

    .line 437
    check-cast v5, Ljava/lang/Integer;

    .line 438
    .line 439
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 440
    .line 441
    .line 442
    const/16 v5, 0xc

    .line 443
    .line 444
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 445
    .line 446
    .line 447
    move-result-object v5

    .line 448
    check-cast v5, Ljava/lang/Integer;

    .line 449
    .line 450
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 451
    .line 452
    .line 453
    const/16 v5, 0xd

    .line 454
    .line 455
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 456
    .line 457
    .line 458
    move-result-object v5

    .line 459
    check-cast v5, Ljava/lang/Integer;

    .line 460
    .line 461
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 462
    .line 463
    .line 464
    const/16 v5, 0xe

    .line 465
    .line 466
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 467
    .line 468
    .line 469
    move-result-object v5

    .line 470
    check-cast v5, Ljava/lang/Integer;

    .line 471
    .line 472
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 473
    .line 474
    .line 475
    const/16 v5, 0xf

    .line 476
    .line 477
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 478
    .line 479
    .line 480
    move-result-object v0

    .line 481
    check-cast v0, Ljava/lang/Number;

    .line 482
    .line 483
    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    .line 484
    .line 485
    .line 486
    :try_start_3
    iget-object v0, v1, Lyc0;->W:Ljava/lang/Object;

    .line 487
    .line 488
    check-cast v0, Ld50;

    .line 489
    .line 490
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 491
    .line 492
    .line 493
    iget-object v0, v0, Ld50;->W:Ljava/lang/Object;

    .line 494
    .line 495
    check-cast v0, Lkw0;

    .line 496
    .line 497
    iget-object v1, v0, Lkw0;->W:Lm40;

    .line 498
    .line 499
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 500
    .line 501
    .line 502
    move-result-object v1

    .line 503
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 504
    .line 505
    .line 506
    move-result-object v1

    .line 507
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 508
    .line 509
    iget-object v0, v0, Lkw0;->b0:Landroid/util/SparseArray;

    .line 510
    .line 511
    invoke-virtual {v0, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 512
    .line 513
    .line 514
    move-result-object v0

    .line 515
    if-nez v0, :cond_c

    .line 516
    .line 517
    new-instance v0, Ljava/lang/StringBuilder;

    .line 518
    .line 519
    const-string v1, "Sending touch to an unknown view with id: "

    .line 520
    .line 521
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 522
    .line 523
    .line 524
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 525
    .line 526
    .line 527
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 528
    .line 529
    .line 530
    move-result-object v0

    .line 531
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 532
    .line 533
    .line 534
    invoke-virtual {v2, v6}, Lg60;->d(Ljava/lang/Object;)V

    .line 535
    .line 536
    .line 537
    goto/16 :goto_7

    .line 538
    .line 539
    :catch_3
    move-exception v0

    .line 540
    goto :goto_5

    .line 541
    :cond_c
    new-instance v0, Ljava/lang/ClassCastException;

    .line 542
    .line 543
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 544
    .line 545
    .line 546
    throw v0
    :try_end_3
    .catch Ljava/lang/IllegalStateException; {:try_start_3 .. :try_end_3} :catch_3

    .line 547
    :goto_5
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 548
    .line 549
    .line 550
    move-result-object v0

    .line 551
    invoke-virtual {v2, v15, v0, v6}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 552
    .line 553
    .line 554
    goto/16 :goto_7

    .line 555
    .line 556
    :pswitch_5
    check-cast v0, Ljava/lang/Integer;

    .line 557
    .line 558
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 559
    .line 560
    .line 561
    move-result v0

    .line 562
    :try_start_4
    iget-object v1, v1, Lyc0;->W:Ljava/lang/Object;

    .line 563
    .line 564
    check-cast v1, Ld50;

    .line 565
    .line 566
    iget-object v1, v1, Ld50;->W:Ljava/lang/Object;

    .line 567
    .line 568
    check-cast v1, Lkw0;

    .line 569
    .line 570
    iget-object v1, v1, Lkw0;->b0:Landroid/util/SparseArray;

    .line 571
    .line 572
    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 573
    .line 574
    .line 575
    move-result-object v1

    .line 576
    if-nez v1, :cond_d

    .line 577
    .line 578
    new-instance v1, Ljava/lang/StringBuilder;

    .line 579
    .line 580
    const-string v3, "Clearing focus on an unknown view with id: "

    .line 581
    .line 582
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 583
    .line 584
    .line 585
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 586
    .line 587
    .line 588
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 589
    .line 590
    .line 591
    move-result-object v0

    .line 592
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 593
    .line 594
    .line 595
    invoke-virtual {v2, v6}, Lg60;->d(Ljava/lang/Object;)V

    .line 596
    .line 597
    .line 598
    goto :goto_7

    .line 599
    :catch_4
    move-exception v0

    .line 600
    goto :goto_6

    .line 601
    :cond_d
    new-instance v0, Ljava/lang/ClassCastException;

    .line 602
    .line 603
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 604
    .line 605
    .line 606
    throw v0
    :try_end_4
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_4

    .line 607
    :goto_6
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 608
    .line 609
    .line 610
    move-result-object v0

    .line 611
    invoke-virtual {v2, v15, v0, v6}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 612
    .line 613
    .line 614
    goto :goto_7

    .line 615
    :pswitch_6
    check-cast v0, Ljava/util/Map;

    .line 616
    .line 617
    const-string v3, "params"

    .line 618
    .line 619
    invoke-interface {v0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 620
    .line 621
    .line 622
    move-result v4

    .line 623
    if-eqz v4, :cond_e

    .line 624
    .line 625
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 626
    .line 627
    .line 628
    move-result-object v3

    .line 629
    check-cast v3, [B

    .line 630
    .line 631
    invoke-static {v3}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 632
    .line 633
    .line 634
    :cond_e
    :try_start_5
    invoke-interface {v0, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 635
    .line 636
    .line 637
    move-result-object v3

    .line 638
    check-cast v3, Ljava/lang/Integer;

    .line 639
    .line 640
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 641
    .line 642
    .line 643
    const-string v3, "viewType"

    .line 644
    .line 645
    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 646
    .line 647
    .line 648
    move-result-object v3

    .line 649
    check-cast v3, Ljava/lang/String;

    .line 650
    .line 651
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 652
    .line 653
    .line 654
    move-result-object v0

    .line 655
    check-cast v0, Ljava/lang/Integer;

    .line 656
    .line 657
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 658
    .line 659
    .line 660
    iget-object v0, v1, Lyc0;->W:Ljava/lang/Object;

    .line 661
    .line 662
    check-cast v0, Ld50;

    .line 663
    .line 664
    iget-object v0, v0, Ld50;->W:Ljava/lang/Object;

    .line 665
    .line 666
    check-cast v0, Lkw0;

    .line 667
    .line 668
    iget-object v0, v0, Lkw0;->V:Lw40;

    .line 669
    .line 670
    iget-object v0, v0, Lw40;->a:Ljava/util/HashMap;

    .line 671
    .line 672
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 673
    .line 674
    .line 675
    move-result-object v0

    .line 676
    if-nez v0, :cond_f

    .line 677
    .line 678
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 679
    .line 680
    new-instance v1, Ljava/lang/StringBuilder;

    .line 681
    .line 682
    const-string v4, "Trying to create a platform view of unregistered type: "

    .line 683
    .line 684
    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 685
    .line 686
    .line 687
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 688
    .line 689
    .line 690
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 691
    .line 692
    .line 693
    move-result-object v1

    .line 694
    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 695
    .line 696
    .line 697
    throw v0

    .line 698
    :cond_f
    new-instance v0, Ljava/lang/ClassCastException;

    .line 699
    .line 700
    invoke-direct {v0}, Ljava/lang/ClassCastException;-><init>()V

    .line 701
    .line 702
    .line 703
    throw v0
    :try_end_5
    .catch Ljava/lang/IllegalStateException; {:try_start_5 .. :try_end_5} :catch_5

    .line 704
    :catch_5
    move-exception v0

    .line 705
    invoke-static {v0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 706
    .line 707
    .line 708
    move-result-object v0

    .line 709
    invoke-virtual {v2, v15, v0, v6}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 710
    .line 711
    .line 712
    :goto_7
    return-void

    .line 713
    :sswitch_data_0
    .sparse-switch
        -0x509a5f04 -> :sswitch_6
        -0x2d106975 -> :sswitch_5
        0x696df3f -> :sswitch_4
        0xe5900aa -> :sswitch_3
        0x2261393d -> :sswitch_2
        0x2cc8f227 -> :sswitch_1
        0x63a5261f -> :sswitch_0
    .end sparse-switch

    .line 714
    .line 715
    .line 716
    .line 717
    .line 718
    .line 719
    .line 720
    .line 721
    .line 722
    .line 723
    .line 724
    .line 725
    .line 726
    .line 727
    .line 728
    .line 729
    .line 730
    .line 731
    .line 732
    .line 733
    .line 734
    .line 735
    .line 736
    .line 737
    .line 738
    .line 739
    .line 740
    .line 741
    .line 742
    .line 743
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static u(Ld50;Lky0;)V
    .locals 1

    .line 1
    iget-object v0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lky0;

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    iput-object p1, p0, Ld50;->W:Ljava/lang/Object;

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 11
    .line 12
    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 13
    .line 14
    .line 15
    throw p0
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    .line 2
    .line 3
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lo4;

    .line 6
    .line 7
    iget-object p0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Ldv;

    .line 10
    .line 11
    iget-object p0, p0, Ldv;->X:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lg60;

    .line 14
    .line 15
    const/4 p1, 0x0

    .line 16
    invoke-virtual {p0, p1}, Lg60;->d(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public b(Ljava/lang/Object;Lao;)V
    .locals 8

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lo4;

    .line 4
    .line 5
    iget-object v0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Lio/flutter/view/a;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {p2, v1}, Lao;->p(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    check-cast p1, Ljava/util/HashMap;

    .line 17
    .line 18
    const-string v0, "type"

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    check-cast v0, Ljava/lang/String;

    .line 25
    .line 26
    const-string v2, "data"

    .line 27
    .line 28
    invoke-virtual {p1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    check-cast v2, Ljava/util/HashMap;

    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 38
    .line 39
    .line 40
    move-result v3

    .line 41
    const/4 v4, 0x2

    .line 42
    const/4 v5, 0x1

    .line 43
    const/4 v6, 0x0

    .line 44
    const/4 v7, -0x1

    .line 45
    sparse-switch v3, :sswitch_data_0

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :sswitch_0
    const-string v3, "longPress"

    .line 50
    .line 51
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-nez v0, :cond_1

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    const/4 v7, 0x4

    .line 59
    goto :goto_0

    .line 60
    :sswitch_1
    const-string v3, "focus"

    .line 61
    .line 62
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-nez v0, :cond_2

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_2
    const/4 v7, 0x3

    .line 70
    goto :goto_0

    .line 71
    :sswitch_2
    const-string v3, "tap"

    .line 72
    .line 73
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v0

    .line 77
    if-nez v0, :cond_3

    .line 78
    .line 79
    goto :goto_0

    .line 80
    :cond_3
    move v7, v4

    .line 81
    goto :goto_0

    .line 82
    :sswitch_3
    const-string v3, "announce"

    .line 83
    .line 84
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    move-result v0

    .line 88
    if-nez v0, :cond_4

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_4
    move v7, v5

    .line 92
    goto :goto_0

    .line 93
    :sswitch_4
    const-string v3, "tooltip"

    .line 94
    .line 95
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v0

    .line 99
    if-nez v0, :cond_5

    .line 100
    .line 101
    goto :goto_0

    .line 102
    :cond_5
    move v7, v6

    .line 103
    :goto_0
    const-string v0, "message"

    .line 104
    .line 105
    const-string v3, "nodeId"

    .line 106
    .line 107
    packed-switch v7, :pswitch_data_0

    .line 108
    .line 109
    .line 110
    goto/16 :goto_1

    .line 111
    .line 112
    :pswitch_0
    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    move-result-object p1

    .line 116
    check-cast p1, Ljava/lang/Integer;

    .line 117
    .line 118
    if-eqz p1, :cond_8

    .line 119
    .line 120
    iget-object p0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 121
    .line 122
    check-cast p0, Lio/flutter/view/a;

    .line 123
    .line 124
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 125
    .line 126
    .line 127
    move-result p1

    .line 128
    iget-object p0, p0, Lio/flutter/view/a;->a:Lio/flutter/view/e;

    .line 129
    .line 130
    invoke-virtual {p0, p1, v4}, Lio/flutter/view/e;->g(II)V

    .line 131
    .line 132
    .line 133
    goto/16 :goto_1

    .line 134
    .line 135
    :pswitch_1
    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object p1

    .line 139
    check-cast p1, Ljava/lang/Integer;

    .line 140
    .line 141
    if-eqz p1, :cond_8

    .line 142
    .line 143
    iget-object p0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 144
    .line 145
    check-cast p0, Lio/flutter/view/a;

    .line 146
    .line 147
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 148
    .line 149
    .line 150
    move-result p1

    .line 151
    iget-object p0, p0, Lio/flutter/view/a;->a:Lio/flutter/view/e;

    .line 152
    .line 153
    const/16 v0, 0x8

    .line 154
    .line 155
    invoke-virtual {p0, p1, v0}, Lio/flutter/view/e;->g(II)V

    .line 156
    .line 157
    .line 158
    goto :goto_1

    .line 159
    :pswitch_2
    invoke-virtual {p1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object p1

    .line 163
    check-cast p1, Ljava/lang/Integer;

    .line 164
    .line 165
    if-eqz p1, :cond_8

    .line 166
    .line 167
    iget-object p0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 168
    .line 169
    check-cast p0, Lio/flutter/view/a;

    .line 170
    .line 171
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 172
    .line 173
    .line 174
    move-result p1

    .line 175
    iget-object p0, p0, Lio/flutter/view/a;->a:Lio/flutter/view/e;

    .line 176
    .line 177
    invoke-virtual {p0, p1, v5}, Lio/flutter/view/e;->g(II)V

    .line 178
    .line 179
    .line 180
    goto :goto_1

    .line 181
    :pswitch_3
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    move-result-object p1

    .line 185
    check-cast p1, Ljava/lang/String;

    .line 186
    .line 187
    if-eqz p1, :cond_8

    .line 188
    .line 189
    iget-object p0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 190
    .line 191
    check-cast p0, Lio/flutter/view/a;

    .line 192
    .line 193
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 194
    .line 195
    const/16 v2, 0x24

    .line 196
    .line 197
    if-lt v0, v2, :cond_6

    .line 198
    .line 199
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 200
    .line 201
    .line 202
    const-string v0, "AccessibilityBridge"

    .line 203
    .line 204
    const-string v2, "Using AnnounceSemanticsEvent for accessibility is deprecated on Android. Migrate to using semantic properties for a more robust and accessible user experience.\nFlutter: If you are unsure why you are seeing this bug, it might be because you are using a widget that calls this method. See https://github.com/flutter/flutter/issues/165510 for more details.\nAndroid documentation: https://developer.android.com/reference/android/view/View#announceForAccessibility(java.lang.CharSequence)"

    .line 205
    .line 206
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 207
    .line 208
    .line 209
    :cond_6
    iget-object p0, p0, Lio/flutter/view/a;->a:Lio/flutter/view/e;

    .line 210
    .line 211
    iget-object p0, p0, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 212
    .line 213
    invoke-virtual {p0, p1}, Landroid/view/View;->announceForAccessibility(Ljava/lang/CharSequence;)V

    .line 214
    .line 215
    .line 216
    goto :goto_1

    .line 217
    :pswitch_4
    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    .line 219
    .line 220
    move-result-object p1

    .line 221
    check-cast p1, Ljava/lang/String;

    .line 222
    .line 223
    if-eqz p1, :cond_8

    .line 224
    .line 225
    iget-object p0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 226
    .line 227
    check-cast p0, Lio/flutter/view/a;

    .line 228
    .line 229
    iget-object p0, p0, Lio/flutter/view/a;->a:Lio/flutter/view/e;

    .line 230
    .line 231
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 232
    .line 233
    const/16 v2, 0x1c

    .line 234
    .line 235
    if-lt v0, v2, :cond_7

    .line 236
    .line 237
    goto :goto_1

    .line 238
    :cond_7
    const/16 v0, 0x20

    .line 239
    .line 240
    invoke-virtual {p0, v6, v0}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 241
    .line 242
    .line 243
    move-result-object v0

    .line 244
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    .line 245
    .line 246
    .line 247
    move-result-object v2

    .line 248
    invoke-interface {v2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 249
    .line 250
    .line 251
    invoke-virtual {p0, v0}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 252
    .line 253
    .line 254
    :cond_8
    :goto_1
    invoke-virtual {p2, v1}, Lao;->p(Ljava/lang/Object;)V

    .line 255
    .line 256
    .line 257
    return-void

    .line 258
    nop

    .line 259
    :sswitch_data_0
    .sparse-switch
        -0x43f42ffd -> :sswitch_4
        -0x26b86b97 -> :sswitch_3
        0x1bfa3 -> :sswitch_2
        0x5d154d8 -> :sswitch_1
        0x6ce9b27 -> :sswitch_0
    .end sparse-switch

    .line 260
    .line 261
    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    .line 267
    .line 268
    .line 269
    .line 270
    .line 271
    .line 272
    .line 273
    .line 274
    .line 275
    .line 276
    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public c()V
    .locals 2

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lpe1;

    .line 4
    .line 5
    iget-object v0, p0, Lpe1;->a:Lj60;

    .line 6
    .line 7
    const/4 v1, 0x0

    .line 8
    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 9
    .line 10
    .line 11
    iget-object v0, p0, Lpe1;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v1, p0, Lpe1;->d:Ln40;

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Lio/flutter/embedding/engine/renderer/e;->e(Lm60;)V

    .line 18
    .line 19
    .line 20
    :cond_0
    const/4 v0, 0x0

    .line 21
    iput-object v0, p0, Lpe1;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 22
    .line 23
    return-void
.end method

.method public d()V
    .locals 1

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lpe1;

    .line 4
    .line 5
    iget-object v0, p0, Lpe1;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object p0, p0, Lpe1;->d:Ln40;

    .line 10
    .line 11
    invoke-virtual {v0, p0}, Lio/flutter/embedding/engine/renderer/e;->a(Lm60;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method public e()V
    .locals 1

    .line 1
    const-string p0, "DIAGNOSTIC_PROFILE_IS_COMPRESSED"

    .line 2
    .line 3
    const-string v0, "ProfileInstaller"

    .line 4
    .line 5
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public f(Lio/flutter/embedding/engine/renderer/e;)V
    .locals 2

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lpe1;

    .line 4
    .line 5
    iget-object v0, p0, Lpe1;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    iget-object v1, p0, Lpe1;->d:Ln40;

    .line 10
    .line 11
    invoke-virtual {v0, v1}, Lio/flutter/embedding/engine/renderer/e;->e(Lm60;)V

    .line 12
    .line 13
    .line 14
    :cond_0
    iput-object p1, p0, Lpe1;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 15
    .line 16
    return-void
.end method

.method public g(ILjava/lang/Object;)V
    .locals 3

    .line 1
    packed-switch p1, :pswitch_data_0

    .line 2
    .line 3
    .line 4
    :pswitch_0
    const-string v0, ""

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :pswitch_1
    const-string v0, "RESULT_DELETE_SKIP_FILE_SUCCESS"

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :pswitch_2
    const-string v0, "RESULT_INSTALL_SKIP_FILE_SUCCESS"

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :pswitch_3
    const-string v0, "RESULT_PARSE_EXCEPTION"

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :pswitch_4
    const-string v0, "RESULT_IO_EXCEPTION"

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :pswitch_5
    const-string v0, "RESULT_BASELINE_PROFILE_NOT_FOUND"

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :pswitch_6
    const-string v0, "RESULT_DESIRED_FORMAT_UNSUPPORTED"

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :pswitch_7
    const-string v0, "RESULT_NOT_WRITABLE"

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :pswitch_8
    const-string v0, "RESULT_UNSUPPORTED_ART_VERSION"

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :pswitch_9
    const-string v0, "RESULT_ALREADY_INSTALLED"

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :pswitch_a
    const-string v0, "RESULT_INSTALL_SUCCESS"

    .line 35
    .line 36
    :goto_0
    const/4 v1, 0x6

    .line 37
    const-string v2, "ProfileInstaller"

    .line 38
    .line 39
    if-eq p1, v1, :cond_0

    .line 40
    .line 41
    const/4 v1, 0x7

    .line 42
    if-eq p1, v1, :cond_0

    .line 43
    .line 44
    const/16 v1, 0x8

    .line 45
    .line 46
    if-eq p1, v1, :cond_0

    .line 47
    .line 48
    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_0
    check-cast p2, Ljava/lang/Throwable;

    .line 53
    .line 54
    invoke-static {v2, v0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 55
    .line 56
    .line 57
    :goto_1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast p0, Landroidx/profileinstaller/ProfileInstallReceiver;

    .line 60
    .line 61
    invoke-virtual {p0, p1}, Landroid/content/BroadcastReceiver;->setResultCode(I)V

    .line 62
    .line 63
    .line 64
    return-void

    .line 65
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method public get()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lky0;

    .line 4
    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    invoke-interface {p0}, Lly0;->get()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 13
    .line 14
    invoke-direct {p0}, Ljava/lang/IllegalStateException;-><init>()V

    .line 15
    .line 16
    .line 17
    throw p0
.end method

.method public h(Ljava/lang/Object;)V
    .locals 2

    .line 1
    check-cast p1, Lkl;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast p0, Lw20;

    .line 9
    .line 10
    new-instance v0, Lf50;

    .line 11
    .line 12
    const-string v1, "Clear Failed"

    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-direct {v0, v1, p1}, Lf50;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    new-instance p1, Lkotlin/Result$Failure;

    .line 22
    .line 23
    invoke-direct {p1, v0}, Lkotlin/Result$Failure;-><init>(Ljava/lang/Throwable;)V

    .line 24
    .line 25
    .line 26
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-static {p1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p0, p1}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    return-void
.end method

.method public i(Lfb;)Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lgn0;

    .line 4
    .line 5
    iget-object v1, v0, Lgn0;->a0:Lfb;

    .line 6
    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    goto :goto_0

    .line 11
    :cond_0
    const/4 v1, 0x0

    .line 12
    :goto_0
    const-string v2, "The result can only set once!"

    .line 13
    .line 14
    invoke-static {v2, v1}, Lng2;->f(Ljava/lang/String;Z)V

    .line 15
    .line 16
    .line 17
    iput-object p1, v0, Lgn0;->a0:Lfb;

    .line 18
    .line 19
    new-instance p1, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v0, "ListFuture["

    .line 22
    .line 23
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    const-string p0, "]"

    .line 30
    .line 31
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    return-object p0
.end method

.method public j(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ljava/util/ArrayList;

    .line 4
    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string p0, "Set contributions cannot be null"

    .line 12
    .line 13
    invoke-static {p0}, Lox0;->e(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public k()Lbj;
    .locals 1

    .line 1
    new-instance v0, Lbj;

    .line 2
    .line 3
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lzr0;

    .line 6
    .line 7
    invoke-static {p0}, Lhu0;->a(Lio;)Lhu0;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-direct {v0, p0}, Lbj;-><init>(Lhu0;)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public l(Ljava/nio/ByteBuffer;Laq0;)Landroid/graphics/Bitmap;
    .locals 0

    .line 1
    invoke-static {p1}, Lo60;->e(Ljava/nio/ByteBuffer;)Landroid/graphics/ImageDecoder$Source;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    :try_start_0
    new-instance p2, Lof0;

    .line 6
    .line 7
    invoke-direct {p2, p0}, Lof0;-><init>(Ld50;)V

    .line 8
    .line 9
    .line 10
    invoke-static {p1, p2}, Lo60;->d(Landroid/graphics/ImageDecoder$Source;Lof0;)Landroid/graphics/Bitmap;

    .line 11
    .line 12
    .line 13
    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    return-object p0

    .line 15
    :catch_0
    move-exception p0

    .line 16
    const-string p1, "FlutterImageDecoderImplDefault"

    .line 17
    .line 18
    const-string p2, "Failed to decode image"

    .line 19
    .line 20
    invoke-static {p1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 21
    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    return-object p0
.end method

.method public m(I)V
    .locals 2

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lkw0;

    .line 4
    .line 5
    iget-object v0, p0, Lkw0;->l0:Ljava/util/HashSet;

    .line 6
    .line 7
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lkw0;->b0:Landroid/util/SparseArray;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object p0

    .line 20
    if-nez p0, :cond_0

    .line 21
    .line 22
    new-instance p0, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v0, "Disposing unknown platform view with id: "

    .line 25
    .line 26
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    const-string p1, "PlatformViewsController2"

    .line 37
    .line 38
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_0
    invoke-static {}, Lox0;->a()V

    .line 43
    .line 44
    .line 45
    return-void
.end method

.method public o(Ljava/lang/Object;)V
    .locals 3

    .line 1
    check-cast p1, Lj1;

    .line 2
    .line 3
    iget-object v0, p0, Ld50;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lk80;

    .line 6
    .line 7
    iget-object v1, v0, Lk80;->E:Ljava/util/ArrayDeque;

    .line 8
    .line 9
    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Lg80;

    .line 14
    .line 15
    const-string v2, "FragmentManager"

    .line 16
    .line 17
    if-nez v1, :cond_0

    .line 18
    .line 19
    new-instance p1, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    const-string v0, "No IntentSenders were started for "

    .line 22
    .line 23
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :cond_0
    iget-object p0, v1, Lg80;->V:Ljava/lang/String;

    .line 38
    .line 39
    iget v1, v1, Lg80;->W:I

    .line 40
    .line 41
    iget-object v0, v0, Lk80;->c:Lx0;

    .line 42
    .line 43
    invoke-virtual {v0, p0}, Lx0;->o(Ljava/lang/String;)Lw70;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    new-instance p1, Ljava/lang/StringBuilder;

    .line 50
    .line 51
    const-string v0, "Intent Sender result delivered for unknown Fragment "

    .line 52
    .line 53
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :cond_1
    iget p0, p1, Lj1;->V:I

    .line 68
    .line 69
    iget-object p1, p1, Lj1;->W:Landroid/content/Intent;

    .line 70
    .line 71
    invoke-virtual {v0, v1, p0, p1}, Lw70;->p(IILandroid/content/Intent;)V

    .line 72
    .line 73
    .line 74
    return-void
.end method

.method public onResult(Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Void;

    .line 2
    .line 3
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lw20;

    .line 6
    .line 7
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 8
    .line 9
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-static {p1}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {p0, p1}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method public p(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lwn0;

    .line 4
    .line 5
    iget-object p0, p0, Lwn0;->b:Landroid/content/Context;

    .line 6
    .line 7
    if-eqz p2, :cond_0

    .line 8
    .line 9
    invoke-static {p2}, Lwn0;->a(Ljava/lang/String;)Ljava/util/Locale;

    .line 10
    .line 11
    .line 12
    move-result-object p2

    .line 13
    new-instance v0, Landroid/content/res/Configuration;

    .line 14
    .line 15
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-direct {v0, v1}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, p2}, Landroid/content/res/Configuration;->setLocale(Ljava/util/Locale;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p0, v0}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    .line 30
    .line 31
    .line 32
    move-result-object p2

    .line 33
    goto :goto_0

    .line 34
    :cond_0
    move-object p2, p0

    .line 35
    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    const-string v1, "string"

    .line 44
    .line 45
    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    if-eqz p0, :cond_1

    .line 50
    .line 51
    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-virtual {p1, p0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    return-object p0

    .line 60
    :cond_1
    const/4 p0, 0x0

    .line 61
    return-object p0
.end method

.method public r(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lg60;

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lg60;->d(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    const-string v0, "MOBILE_SCANNER_CAMERA_PERMISSION_DENIED"

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 22
    .line 23
    invoke-virtual {p0, p1}, Lg60;->d(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_1
    const-string v0, "MOBILE_SCANNER_CAMERA_PERMISSION_REQUEST_PENDING"

    .line 28
    .line 29
    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    const/4 v1, 0x0

    .line 34
    if-eqz p1, :cond_2

    .line 35
    .line 36
    const-string p1, "Another request is ongoing and multiple requests cannot be handled at once."

    .line 37
    .line 38
    invoke-virtual {p0, v0, p1, v1}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :cond_2
    const-string p1, "MOBILE_SCANNER_GENERIC_ERROR"

    .line 43
    .line 44
    const-string v0, "An unknown error occurred."

    .line 45
    .line 46
    invoke-virtual {p0, p1, v0, v1}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method public s(Ljava/lang/String;Ljava/lang/Double;Ljava/lang/Double;I)Ljava/lang/String;
    .locals 22

    .line 1
    move-object/from16 v0, p1

    .line 2
    .line 3
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    .line 4
    .line 5
    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 6
    .line 7
    .line 8
    const/4 v2, 0x1

    .line 9
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 10
    .line 11
    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 12
    .line 13
    .line 14
    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 15
    .line 16
    int-to-float v3, v3

    .line 17
    iget v1, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 18
    .line 19
    int-to-float v1, v1

    .line 20
    const-string v4, "width"

    .line 21
    .line 22
    invoke-static {v3, v4}, Lng2;->c(FLjava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const-string v5, "height"

    .line 26
    .line 27
    invoke-static {v1, v5}, Lng2;->c(FLjava/lang/String;)V

    .line 28
    .line 29
    .line 30
    const/high16 v6, -0x40800000    # -1.0f

    .line 31
    .line 32
    cmpl-float v7, v3, v6

    .line 33
    .line 34
    if-eqz v7, :cond_f

    .line 35
    .line 36
    cmpl-float v6, v1, v6

    .line 37
    .line 38
    if-nez v6, :cond_0

    .line 39
    .line 40
    goto/16 :goto_c

    .line 41
    .line 42
    :cond_0
    if-nez p2, :cond_1

    .line 43
    .line 44
    if-nez p3, :cond_1

    .line 45
    .line 46
    const/16 v6, 0x64

    .line 47
    .line 48
    move/from16 v11, p4

    .line 49
    .line 50
    if-ge v11, v6, :cond_f

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_1
    move/from16 v11, p4

    .line 54
    .line 55
    :goto_0
    :try_start_0
    const-string v6, "/"

    .line 56
    .line 57
    invoke-virtual {v0, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    array-length v7, v6

    .line 62
    sub-int/2addr v7, v2

    .line 63
    aget-object v12, v6, v7

    .line 64
    .line 65
    float-to-double v6, v3

    .line 66
    float-to-double v8, v1

    .line 67
    div-double v13, v6, v8

    .line 68
    .line 69
    if-eqz p2, :cond_2

    .line 70
    .line 71
    move v15, v2

    .line 72
    goto :goto_1

    .line 73
    :cond_2
    const/4 v15, 0x0

    .line 74
    :goto_1
    if-eqz p3, :cond_3

    .line 75
    .line 76
    move/from16 v16, v2

    .line 77
    .line 78
    goto :goto_2

    .line 79
    :cond_3
    const/16 v16, 0x0

    .line 80
    .line 81
    :goto_2
    if-eqz v15, :cond_4

    .line 82
    .line 83
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Double;->doubleValue()D

    .line 84
    .line 85
    .line 86
    move-result-wide v17

    .line 87
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->round(D)J

    .line 88
    .line 89
    .line 90
    move-result-wide v10

    .line 91
    long-to-double v10, v10

    .line 92
    invoke-static {v6, v7, v10, v11}, Ljava/lang/Math;->min(DD)D

    .line 93
    .line 94
    .line 95
    move-result-wide v10

    .line 96
    goto :goto_3

    .line 97
    :cond_4
    move-wide v10, v6

    .line 98
    :goto_3
    if-eqz v16, :cond_5

    .line 99
    .line 100
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Double;->doubleValue()D

    .line 101
    .line 102
    .line 103
    move-result-wide v17

    .line 104
    move/from16 v21, v3

    .line 105
    .line 106
    invoke-static/range {v17 .. v18}, Ljava/lang/Math;->round(D)J

    .line 107
    .line 108
    .line 109
    move-result-wide v2

    .line 110
    long-to-double v2, v2

    .line 111
    invoke-static {v8, v9, v2, v3}, Ljava/lang/Math;->min(DD)D

    .line 112
    .line 113
    .line 114
    move-result-wide v2

    .line 115
    goto :goto_4

    .line 116
    :cond_5
    move/from16 v21, v3

    .line 117
    .line 118
    move-wide v2, v8

    .line 119
    :goto_4
    if-eqz v15, :cond_6

    .line 120
    .line 121
    invoke-virtual/range {p2 .. p2}, Ljava/lang/Double;->doubleValue()D

    .line 122
    .line 123
    .line 124
    move-result-wide v17

    .line 125
    cmpg-double v6, v17, v6

    .line 126
    .line 127
    if-gez v6, :cond_6

    .line 128
    .line 129
    const/4 v6, 0x1

    .line 130
    goto :goto_5

    .line 131
    :cond_6
    const/4 v6, 0x0

    .line 132
    :goto_5
    if-eqz v16, :cond_7

    .line 133
    .line 134
    invoke-virtual/range {p3 .. p3}, Ljava/lang/Double;->doubleValue()D

    .line 135
    .line 136
    .line 137
    move-result-wide v15

    .line 138
    cmpg-double v7, v15, v8

    .line 139
    .line 140
    if-gez v7, :cond_7

    .line 141
    .line 142
    const/16 v19, 0x1

    .line 143
    .line 144
    goto :goto_6

    .line 145
    :cond_7
    const/16 v19, 0x0

    .line 146
    .line 147
    :goto_6
    if-nez v6, :cond_8

    .line 148
    .line 149
    if-eqz v19, :cond_a

    .line 150
    .line 151
    :cond_8
    mul-double v6, v2, v13

    .line 152
    .line 153
    div-double v8, v10, v13

    .line 154
    .line 155
    cmpl-double v13, v8, v2

    .line 156
    .line 157
    if-lez v13, :cond_9

    .line 158
    .line 159
    invoke-static {v6, v7}, Ljava/lang/Math;->round(D)J

    .line 160
    .line 161
    .line 162
    move-result-wide v6

    .line 163
    long-to-double v10, v6

    .line 164
    goto :goto_7

    .line 165
    :cond_9
    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    .line 166
    .line 167
    .line 168
    move-result-wide v2

    .line 169
    long-to-double v2, v2

    .line 170
    :cond_a
    :goto_7
    double-to-float v6, v10

    .line 171
    double-to-float v2, v2

    .line 172
    invoke-static {v6, v4}, Lng2;->c(FLjava/lang/String;)V

    .line 173
    .line 174
    .line 175
    invoke-static {v2, v5}, Lng2;->c(FLjava/lang/String;)V

    .line 176
    .line 177
    .line 178
    new-instance v3, Landroid/graphics/BitmapFactory$Options;

    .line 179
    .line 180
    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 181
    .line 182
    .line 183
    move/from16 v4, v21

    .line 184
    .line 185
    float-to-int v4, v4

    .line 186
    float-to-int v1, v1

    .line 187
    float-to-int v5, v6

    .line 188
    float-to-int v7, v2

    .line 189
    if-gt v1, v7, :cond_c

    .line 190
    .line 191
    if-le v4, v5, :cond_b

    .line 192
    .line 193
    goto :goto_8

    .line 194
    :cond_b
    const/4 v1, 0x1

    .line 195
    goto :goto_a

    .line 196
    :cond_c
    :goto_8
    div-int/lit8 v1, v1, 0x2

    .line 197
    .line 198
    div-int/lit8 v4, v4, 0x2

    .line 199
    .line 200
    const/16 v20, 0x1

    .line 201
    .line 202
    :goto_9
    div-int v8, v1, v20

    .line 203
    .line 204
    if-lt v8, v7, :cond_d

    .line 205
    .line 206
    div-int v8, v4, v20

    .line 207
    .line 208
    if-lt v8, v5, :cond_d

    .line 209
    .line 210
    mul-int/lit8 v20, v20, 0x2

    .line 211
    .line 212
    goto :goto_9

    .line 213
    :cond_d
    move/from16 v1, v20

    .line 214
    .line 215
    :goto_a
    iput v1, v3, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 216
    .line 217
    invoke-static {v0, v3}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 218
    .line 219
    .line 220
    move-result-object v8

    .line 221
    if-nez v8, :cond_e

    .line 222
    .line 223
    return-object v0

    .line 224
    :cond_e
    float-to-double v3, v6

    .line 225
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 226
    .line 227
    .line 228
    move-result-object v9

    .line 229
    float-to-double v1, v2

    .line 230
    invoke-static {v1, v2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 231
    .line 232
    .line 233
    move-result-object v10

    .line 234
    move-object/from16 v7, p0

    .line 235
    .line 236
    move/from16 v11, p4

    .line 237
    .line 238
    invoke-virtual/range {v7 .. v12}, Ld50;->t(Landroid/graphics/Bitmap;Ljava/lang/Double;Ljava/lang/Double;ILjava/lang/String;)Ljava/io/File;

    .line 239
    .line 240
    .line 241
    move-result-object v1

    .line 242
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 243
    .line 244
    .line 245
    move-result-object v2
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 246
    :try_start_1
    new-instance v3, La10;

    .line 247
    .line 248
    invoke-direct {v3, v0}, La10;-><init>(Ljava/lang/String;)V

    .line 249
    .line 250
    .line 251
    new-instance v0, La10;

    .line 252
    .line 253
    invoke-direct {v0, v2}, La10;-><init>(Ljava/lang/String;)V

    .line 254
    .line 255
    .line 256
    invoke-static {v3, v0}, Ls00;->d(La10;La10;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 257
    .line 258
    .line 259
    goto :goto_b

    .line 260
    :catch_0
    move-exception v0

    .line 261
    :try_start_2
    const-string v2, "ImageResizer"

    .line 262
    .line 263
    new-instance v3, Ljava/lang/StringBuilder;

    .line 264
    .line 265
    const-string v4, "Error preserving Exif data on selected image: "

    .line 266
    .line 267
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 268
    .line 269
    .line 270
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 271
    .line 272
    .line 273
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 274
    .line 275
    .line 276
    move-result-object v0

    .line 277
    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 278
    .line 279
    .line 280
    :goto_b
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 284
    return-object v0

    .line 285
    :catch_1
    move-exception v0

    .line 286
    invoke-static {v0}, Lox0;->h(Ljava/lang/Throwable;)V

    .line 287
    .line 288
    .line 289
    const/4 v0, 0x0

    .line 290
    :cond_f
    :goto_c
    return-object v0
.end method

.method public t(Landroid/graphics/Bitmap;Ljava/lang/Double;Ljava/lang/Double;ILjava/lang/String;)Ljava/io/File;
    .locals 2

    .line 1
    invoke-virtual {p2}, Ljava/lang/Double;->intValue()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    invoke-virtual {p3}, Ljava/lang/Double;->intValue()I

    .line 6
    .line 7
    .line 8
    move-result p3

    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-static {p1, p2, p3, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    const-string p2, "/scaled_"

    .line 15
    .line 16
    invoke-static {p2, p5}, Lgp;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p2

    .line 20
    new-instance p3, Ljava/io/ByteArrayOutputStream;

    .line 21
    .line 22
    invoke-direct {p3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->hasAlpha()Z

    .line 26
    .line 27
    .line 28
    move-result p5

    .line 29
    if-eqz p5, :cond_0

    .line 30
    .line 31
    const-string v0, "ImageResizer"

    .line 32
    .line 33
    const-string v1, "image_picker: compressing is not supported for type PNG. Returning the image with original quality"

    .line 34
    .line 35
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    :cond_0
    if-eqz p5, :cond_1

    .line 39
    .line 40
    sget-object p5, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_1
    sget-object p5, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    .line 44
    .line 45
    :goto_0
    invoke-virtual {p1, p5, p4, p3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 46
    .line 47
    .line 48
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast p0, Lm40;

    .line 51
    .line 52
    invoke-virtual {p0}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 53
    .line 54
    .line 55
    move-result-object p0

    .line 56
    new-instance p1, Ljava/io/File;

    .line 57
    .line 58
    invoke-direct {p1, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    if-nez p0, :cond_2

    .line 70
    .line 71
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 76
    .line 77
    .line 78
    :cond_2
    new-instance p0, Ljava/io/FileOutputStream;

    .line 79
    .line 80
    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {p3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 84
    .line 85
    .line 86
    move-result-object p2

    .line 87
    invoke-virtual {p0, p2}, Ljava/io/FileOutputStream;->write([B)V

    .line 88
    .line 89
    .line 90
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V

    .line 91
    .line 92
    .line 93
    return-object p1
.end method

.method public v(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lo4;

    .line 4
    .line 5
    iget-object p0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ldv;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Ldv;->a(Ljava/lang/Throwable;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method

.method public w(Lmq0;Lg60;)V
    .locals 11

    .line 1
    iget v0, p0, Ld50;->V:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Ld21;

    .line 11
    .line 12
    iget-object v0, p1, Lmq0;->a:Ljava/lang/String;

    .line 13
    .line 14
    iget-object p1, p1, Lmq0;->b:Ljava/lang/Object;

    .line 15
    .line 16
    const-string v3, "get"

    .line 17
    .line 18
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-nez v3, :cond_1

    .line 23
    .line 24
    const-string v1, "put"

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    if-nez v0, :cond_0

    .line 31
    .line 32
    invoke-virtual {p2}, Lg60;->b()V

    .line 33
    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_0
    check-cast p1, [B

    .line 37
    .line 38
    iput-object p1, p0, Ld21;->d:Ljava/lang/Object;

    .line 39
    .line 40
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    goto :goto_1

    .line 44
    :cond_1
    iput-boolean v1, p0, Ld21;->c:Z

    .line 45
    .line 46
    iget-boolean p1, p0, Ld21;->b:Z

    .line 47
    .line 48
    if-nez p1, :cond_3

    .line 49
    .line 50
    iget-boolean p1, p0, Ld21;->a:Z

    .line 51
    .line 52
    if-nez p1, :cond_2

    .line 53
    .line 54
    goto :goto_0

    .line 55
    :cond_2
    iput-object p2, p0, Ld21;->f:Ljava/lang/Object;

    .line 56
    .line 57
    goto :goto_1

    .line 58
    :cond_3
    :goto_0
    iget-object p0, p0, Ld21;->d:Ljava/lang/Object;

    .line 59
    .line 60
    check-cast p0, [B

    .line 61
    .line 62
    invoke-static {p0}, Ld21;->b([B)Ljava/util/HashMap;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    :goto_1
    return-void

    .line 70
    :pswitch_0
    invoke-direct {p0, p1, p2}, Ld50;->q(Lmq0;Lg60;)V

    .line 71
    .line 72
    .line 73
    return-void

    .line 74
    :pswitch_1
    const-string v0, "error"

    .line 75
    .line 76
    const-string v3, "No such clipboard content format: "

    .line 77
    .line 78
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast p0, Ldk0;

    .line 81
    .line 82
    iget-object v4, p0, Ldk0;->X:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast v4, Lyc0;

    .line 85
    .line 86
    if-nez v4, :cond_4

    .line 87
    .line 88
    goto/16 :goto_10

    .line 89
    .line 90
    :cond_4
    iget-object v4, p1, Lmq0;->a:Ljava/lang/String;

    .line 91
    .line 92
    iget-object p1, p1, Lmq0;->b:Ljava/lang/Object;

    .line 93
    .line 94
    :try_start_0
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    .line 95
    .line 96
    .line 97
    move-result v5
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_2

    .line 98
    const/4 v6, 0x3

    .line 99
    const/4 v7, 0x2

    .line 100
    const-string v8, "text"

    .line 101
    .line 102
    const-string v9, "clipboard"

    .line 103
    .line 104
    const/4 v10, 0x0

    .line 105
    sparse-switch v5, :sswitch_data_0

    .line 106
    .line 107
    .line 108
    goto/16 :goto_e

    .line 109
    .line 110
    :sswitch_0
    :try_start_1
    const-string v3, "SystemChrome.setPreferredOrientations"

    .line 111
    .line 112
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 113
    .line 114
    .line 115
    move-result v3
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_2

    .line 116
    if-eqz v3, :cond_1b

    .line 117
    .line 118
    :try_start_2
    check-cast p1, Lorg/json/JSONArray;

    .line 119
    .line 120
    move v3, v10

    .line 121
    move v4, v3

    .line 122
    move v5, v4

    .line 123
    :goto_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    .line 124
    .line 125
    .line 126
    move-result v8

    .line 127
    if-ge v3, v8, :cond_a

    .line 128
    .line 129
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v8

    .line 133
    invoke-static {v8}, Lpv0;->a(Ljava/lang/String;)Lpv0;

    .line 134
    .line 135
    .line 136
    move-result-object v8

    .line 137
    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    .line 138
    .line 139
    .line 140
    move-result v8

    .line 141
    if-eqz v8, :cond_8

    .line 142
    .line 143
    if-eq v8, v1, :cond_7

    .line 144
    .line 145
    if-eq v8, v7, :cond_6

    .line 146
    .line 147
    if-eq v8, v6, :cond_5

    .line 148
    .line 149
    goto :goto_3

    .line 150
    :cond_5
    or-int/lit8 v4, v4, 0x8

    .line 151
    .line 152
    goto :goto_3

    .line 153
    :cond_6
    or-int/lit8 v4, v4, 0x2

    .line 154
    .line 155
    goto :goto_3

    .line 156
    :cond_7
    or-int/lit8 v4, v4, 0x4

    .line 157
    .line 158
    goto :goto_3

    .line 159
    :cond_8
    or-int/lit8 v4, v4, 0x1

    .line 160
    .line 161
    :goto_3
    if-nez v5, :cond_9

    .line 162
    .line 163
    move v5, v4

    .line 164
    :cond_9
    add-int/lit8 v3, v3, 0x1

    .line 165
    .line 166
    goto :goto_2

    .line 167
    :cond_a
    if-eqz v4, :cond_e

    .line 168
    .line 169
    const/16 p1, 0x9

    .line 170
    .line 171
    const/16 v3, 0x8

    .line 172
    .line 173
    packed-switch v4, :pswitch_data_1

    .line 174
    .line 175
    .line 176
    goto :goto_4

    .line 177
    :pswitch_2
    const/16 v1, 0xd

    .line 178
    .line 179
    goto :goto_4

    .line 180
    :pswitch_3
    move v1, v7

    .line 181
    goto :goto_4

    .line 182
    :pswitch_4
    const/16 v1, 0xb

    .line 183
    .line 184
    goto :goto_4

    .line 185
    :cond_b
    :pswitch_5
    move v1, v3

    .line 186
    goto :goto_4

    .line 187
    :pswitch_6
    const/16 v1, 0xc

    .line 188
    .line 189
    goto :goto_4

    .line 190
    :cond_c
    :pswitch_7
    move v1, p1

    .line 191
    goto :goto_4

    .line 192
    :pswitch_8
    if-eq v5, v7, :cond_d

    .line 193
    .line 194
    const/4 v4, 0x4

    .line 195
    if-eq v5, v4, :cond_c

    .line 196
    .line 197
    if-eq v5, v3, :cond_b

    .line 198
    .line 199
    goto :goto_4

    .line 200
    :cond_d
    :pswitch_9
    move v1, v10

    .line 201
    goto :goto_4

    .line 202
    :cond_e
    const/4 v1, -0x1

    .line 203
    :goto_4
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 204
    .line 205
    check-cast p0, Lyc0;

    .line 206
    .line 207
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 208
    .line 209
    check-cast p0, Lbs0;

    .line 210
    .line 211
    iget-object p0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 212
    .line 213
    check-cast p0, Lm40;

    .line 214
    .line 215
    invoke-virtual {p0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    .line 216
    .line 217
    .line 218
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_0

    .line 219
    .line 220
    .line 221
    goto/16 :goto_10

    .line 222
    .line 223
    :catch_0
    move-exception p0

    .line 224
    goto :goto_5

    .line 225
    :catch_1
    move-exception p0

    .line 226
    :goto_5
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 227
    .line 228
    .line 229
    move-result-object p0

    .line 230
    invoke-virtual {p2, v0, p0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 231
    .line 232
    .line 233
    goto/16 :goto_10

    .line 234
    .line 235
    :catch_2
    move-exception p0

    .line 236
    goto/16 :goto_f

    .line 237
    .line 238
    :sswitch_1
    const-string v1, "SystemChrome.setEnabledSystemUIOverlays"

    .line 239
    .line 240
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 241
    .line 242
    .line 243
    move-result v1
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_2

    .line 244
    if-eqz v1, :cond_1b

    .line 245
    .line 246
    :try_start_4
    check-cast p1, Lorg/json/JSONArray;

    .line 247
    .line 248
    invoke-static {p1}, Ldk0;->o(Lorg/json/JSONArray;)Ljava/util/ArrayList;

    .line 249
    .line 250
    .line 251
    move-result-object p1

    .line 252
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 253
    .line 254
    check-cast p0, Lyc0;

    .line 255
    .line 256
    invoke-virtual {p0, p1}, Lyc0;->G(Ljava/util/ArrayList;)V

    .line 257
    .line 258
    .line 259
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_4
    .catch Ljava/lang/NoSuchFieldException; {:try_start_4 .. :try_end_4} :catch_3

    .line 260
    .line 261
    .line 262
    goto/16 :goto_10

    .line 263
    .line 264
    :catch_3
    move-exception p0

    .line 265
    goto :goto_6

    .line 266
    :catch_4
    move-exception p0

    .line 267
    :goto_6
    :try_start_5
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 268
    .line 269
    .line 270
    move-result-object p0

    .line 271
    invoke-virtual {p2, v0, p0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 272
    .line 273
    .line 274
    goto/16 :goto_10

    .line 275
    .line 276
    :sswitch_2
    const-string v1, "Clipboard.getData"

    .line 277
    .line 278
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 279
    .line 280
    .line 281
    move-result v1

    .line 282
    if-eqz v1, :cond_1b

    .line 283
    .line 284
    check-cast p1, Ljava/lang/String;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_2

    .line 285
    .line 286
    if-eqz p1, :cond_f

    .line 287
    .line 288
    :try_start_6
    invoke-static {p1}, Lov0;->a(Ljava/lang/String;)Lov0;

    .line 289
    .line 290
    .line 291
    move-result-object p1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldException; {:try_start_6 .. :try_end_6} :catch_5
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_2

    .line 292
    goto :goto_7

    .line 293
    :catch_5
    :try_start_7
    invoke-virtual {v3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 294
    .line 295
    .line 296
    move-result-object p1

    .line 297
    invoke-virtual {p2, v0, p1, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 298
    .line 299
    .line 300
    :cond_f
    move-object p1, v2

    .line 301
    :goto_7
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 302
    .line 303
    check-cast p0, Lyc0;

    .line 304
    .line 305
    invoke-virtual {p0, p1}, Lyc0;->t(Lov0;)Ljava/lang/CharSequence;

    .line 306
    .line 307
    .line 308
    move-result-object p0

    .line 309
    if-eqz p0, :cond_10

    .line 310
    .line 311
    new-instance p1, Lorg/json/JSONObject;

    .line 312
    .line 313
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 314
    .line 315
    .line 316
    invoke-virtual {p1, v8, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 317
    .line 318
    .line 319
    invoke-virtual {p2, p1}, Lg60;->d(Ljava/lang/Object;)V

    .line 320
    .line 321
    .line 322
    goto/16 :goto_10

    .line 323
    .line 324
    :cond_10
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 325
    .line 326
    .line 327
    goto/16 :goto_10

    .line 328
    .line 329
    :sswitch_3
    const-string v1, "SystemChrome.setSystemUIOverlayStyle"

    .line 330
    .line 331
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 332
    .line 333
    .line 334
    move-result v1
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_2

    .line 335
    if-eqz v1, :cond_1b

    .line 336
    .line 337
    :try_start_8
    check-cast p1, Lorg/json/JSONObject;

    .line 338
    .line 339
    invoke-static {p1}, Ldk0;->n(Lorg/json/JSONObject;)Ldh1;

    .line 340
    .line 341
    .line 342
    move-result-object p1

    .line 343
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 344
    .line 345
    check-cast p0, Lyc0;

    .line 346
    .line 347
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 348
    .line 349
    check-cast p0, Lbs0;

    .line 350
    .line 351
    invoke-virtual {p0, p1}, Lbs0;->c(Ldh1;)V

    .line 352
    .line 353
    .line 354
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_8
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_7
    .catch Ljava/lang/NoSuchFieldException; {:try_start_8 .. :try_end_8} :catch_6

    .line 355
    .line 356
    .line 357
    goto/16 :goto_10

    .line 358
    .line 359
    :catch_6
    move-exception p0

    .line 360
    goto :goto_8

    .line 361
    :catch_7
    move-exception p0

    .line 362
    :goto_8
    :try_start_9
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 363
    .line 364
    .line 365
    move-result-object p0

    .line 366
    invoke-virtual {p2, v0, p0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 367
    .line 368
    .line 369
    goto/16 :goto_10

    .line 370
    .line 371
    :sswitch_4
    const-string v3, "SystemChrome.setEnabledSystemUIMode"

    .line 372
    .line 373
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 374
    .line 375
    .line 376
    move-result v3
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_2

    .line 377
    if-eqz v3, :cond_1b

    .line 378
    .line 379
    :try_start_a
    check-cast p1, Ljava/lang/String;

    .line 380
    .line 381
    invoke-static {p1}, Lsv0;->a(Ljava/lang/String;)Lsv0;

    .line 382
    .line 383
    .line 384
    move-result-object p1

    .line 385
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 386
    .line 387
    .line 388
    move-result p1

    .line 389
    if-eqz p1, :cond_14

    .line 390
    .line 391
    if-eq p1, v1, :cond_13

    .line 392
    .line 393
    if-eq p1, v7, :cond_12

    .line 394
    .line 395
    if-eq p1, v6, :cond_11

    .line 396
    .line 397
    sget-object p1, Lsv0;->EDGE_TO_EDGE:Lsv0;

    .line 398
    .line 399
    goto :goto_9

    .line 400
    :cond_11
    sget-object p1, Lsv0;->EDGE_TO_EDGE:Lsv0;

    .line 401
    .line 402
    goto :goto_9

    .line 403
    :cond_12
    sget-object p1, Lsv0;->IMMERSIVE_STICKY:Lsv0;

    .line 404
    .line 405
    goto :goto_9

    .line 406
    :cond_13
    sget-object p1, Lsv0;->IMMERSIVE:Lsv0;

    .line 407
    .line 408
    goto :goto_9

    .line 409
    :cond_14
    sget-object p1, Lsv0;->LEAN_BACK:Lsv0;

    .line 410
    .line 411
    :goto_9
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 412
    .line 413
    check-cast p0, Lyc0;

    .line 414
    .line 415
    invoke-virtual {p0, p1}, Lyc0;->H(Lsv0;)V

    .line 416
    .line 417
    .line 418
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_9
    .catch Ljava/lang/NoSuchFieldException; {:try_start_a .. :try_end_a} :catch_8

    .line 419
    .line 420
    .line 421
    goto/16 :goto_10

    .line 422
    .line 423
    :catch_8
    move-exception p0

    .line 424
    goto :goto_a

    .line 425
    :catch_9
    move-exception p0

    .line 426
    :goto_a
    :try_start_b
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object p0

    .line 430
    invoke-virtual {p2, v0, p0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 431
    .line 432
    .line 433
    goto/16 :goto_10

    .line 434
    .line 435
    :sswitch_5
    const-string p1, "Clipboard.hasStrings"

    .line 436
    .line 437
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 438
    .line 439
    .line 440
    move-result p1

    .line 441
    if-eqz p1, :cond_1b

    .line 442
    .line 443
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 444
    .line 445
    check-cast p0, Lyc0;

    .line 446
    .line 447
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 448
    .line 449
    check-cast p0, Lbs0;

    .line 450
    .line 451
    iget-object p0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 452
    .line 453
    check-cast p0, Lm40;

    .line 454
    .line 455
    invoke-virtual {p0, v9}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 456
    .line 457
    .line 458
    move-result-object p0

    .line 459
    check-cast p0, Landroid/content/ClipboardManager;

    .line 460
    .line 461
    invoke-virtual {p0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    .line 462
    .line 463
    .line 464
    move-result p1

    .line 465
    if-nez p1, :cond_15

    .line 466
    .line 467
    goto :goto_b

    .line 468
    :cond_15
    invoke-virtual {p0}, Landroid/content/ClipboardManager;->getPrimaryClipDescription()Landroid/content/ClipDescription;

    .line 469
    .line 470
    .line 471
    move-result-object p0

    .line 472
    if-nez p0, :cond_16

    .line 473
    .line 474
    goto :goto_b

    .line 475
    :cond_16
    const-string p1, "text/*"

    .line 476
    .line 477
    invoke-virtual {p0, p1}, Landroid/content/ClipDescription;->hasMimeType(Ljava/lang/String;)Z

    .line 478
    .line 479
    .line 480
    move-result v10

    .line 481
    :goto_b
    new-instance p0, Lorg/json/JSONObject;

    .line 482
    .line 483
    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 484
    .line 485
    .line 486
    const-string p1, "value"

    .line 487
    .line 488
    invoke-virtual {p0, p1, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 489
    .line 490
    .line 491
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 492
    .line 493
    .line 494
    goto/16 :goto_10

    .line 495
    .line 496
    :sswitch_6
    const-string p1, "SystemChrome.restoreSystemUIOverlays"

    .line 497
    .line 498
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 499
    .line 500
    .line 501
    move-result p1

    .line 502
    if-eqz p1, :cond_1b

    .line 503
    .line 504
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 505
    .line 506
    check-cast p0, Lyc0;

    .line 507
    .line 508
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 509
    .line 510
    check-cast p0, Lbs0;

    .line 511
    .line 512
    invoke-virtual {p0}, Lbs0;->d()V

    .line 513
    .line 514
    .line 515
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 516
    .line 517
    .line 518
    goto/16 :goto_10

    .line 519
    .line 520
    :sswitch_7
    const-string v1, "SystemSound.play"

    .line 521
    .line 522
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 523
    .line 524
    .line 525
    move-result v1
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_2

    .line 526
    if-eqz v1, :cond_1b

    .line 527
    .line 528
    :try_start_c
    check-cast p1, Ljava/lang/String;

    .line 529
    .line 530
    invoke-static {p1}, Lrv0;->a(Ljava/lang/String;)Lrv0;

    .line 531
    .line 532
    .line 533
    move-result-object p1

    .line 534
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 535
    .line 536
    check-cast p0, Lyc0;

    .line 537
    .line 538
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 539
    .line 540
    check-cast p0, Lbs0;

    .line 541
    .line 542
    sget-object v1, Lrv0;->CLICK:Lrv0;

    .line 543
    .line 544
    if-ne p1, v1, :cond_17

    .line 545
    .line 546
    iget-object p0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 547
    .line 548
    check-cast p0, Lm40;

    .line 549
    .line 550
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 551
    .line 552
    .line 553
    move-result-object p0

    .line 554
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 555
    .line 556
    .line 557
    move-result-object p0

    .line 558
    invoke-virtual {p0, v10}, Landroid/view/View;->playSoundEffect(I)V

    .line 559
    .line 560
    .line 561
    :cond_17
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_c
    .catch Ljava/lang/NoSuchFieldException; {:try_start_c .. :try_end_c} :catch_a
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_2

    .line 562
    .line 563
    .line 564
    goto/16 :goto_10

    .line 565
    .line 566
    :catch_a
    move-exception p0

    .line 567
    :try_start_d
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 568
    .line 569
    .line 570
    move-result-object p0

    .line 571
    invoke-virtual {p2, v0, p0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 572
    .line 573
    .line 574
    goto/16 :goto_10

    .line 575
    .line 576
    :sswitch_8
    const-string v1, "HapticFeedback.vibrate"

    .line 577
    .line 578
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 579
    .line 580
    .line 581
    move-result v1
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_2

    .line 582
    if-eqz v1, :cond_1b

    .line 583
    .line 584
    :try_start_e
    check-cast p1, Ljava/lang/String;

    .line 585
    .line 586
    invoke-static {p1}, Lqv0;->a(Ljava/lang/String;)Lqv0;

    .line 587
    .line 588
    .line 589
    move-result-object p1

    .line 590
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 591
    .line 592
    check-cast p0, Lyc0;

    .line 593
    .line 594
    invoke-virtual {p0, p1}, Lyc0;->L(Lqv0;)V

    .line 595
    .line 596
    .line 597
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_e
    .catch Ljava/lang/NoSuchFieldException; {:try_start_e .. :try_end_e} :catch_b
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_e} :catch_2

    .line 598
    .line 599
    .line 600
    goto/16 :goto_10

    .line 601
    .line 602
    :catch_b
    move-exception p0

    .line 603
    :try_start_f
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 604
    .line 605
    .line 606
    move-result-object p0

    .line 607
    invoke-virtual {p2, v0, p0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 608
    .line 609
    .line 610
    goto/16 :goto_10

    .line 611
    .line 612
    :sswitch_9
    const-string v1, "SystemChrome.setApplicationSwitcherDescription"

    .line 613
    .line 614
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 615
    .line 616
    .line 617
    move-result v1
    :try_end_f
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_f} :catch_2

    .line 618
    if-eqz v1, :cond_1b

    .line 619
    .line 620
    :try_start_10
    check-cast p1, Lorg/json/JSONObject;

    .line 621
    .line 622
    const-string v1, "primaryColor"

    .line 623
    .line 624
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 625
    .line 626
    .line 627
    move-result v1

    .line 628
    if-eqz v1, :cond_18

    .line 629
    .line 630
    const/high16 v3, -0x1000000

    .line 631
    .line 632
    or-int/2addr v1, v3

    .line 633
    :cond_18
    const-string v3, "label"

    .line 634
    .line 635
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 636
    .line 637
    .line 638
    move-result-object p1

    .line 639
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 640
    .line 641
    check-cast p0, Lyc0;

    .line 642
    .line 643
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 644
    .line 645
    check-cast p0, Lbs0;

    .line 646
    .line 647
    iget-object p0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 648
    .line 649
    check-cast p0, Lm40;

    .line 650
    .line 651
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 652
    .line 653
    const/16 v4, 0x1c

    .line 654
    .line 655
    if-ge v3, v4, :cond_19

    .line 656
    .line 657
    new-instance v3, Landroid/app/ActivityManager$TaskDescription;

    .line 658
    .line 659
    invoke-direct {v3, p1, v2, v1}, Landroid/app/ActivityManager$TaskDescription;-><init>(Ljava/lang/String;Landroid/graphics/Bitmap;I)V

    .line 660
    .line 661
    .line 662
    invoke-virtual {p0, v3}, Landroid/app/Activity;->setTaskDescription(Landroid/app/ActivityManager$TaskDescription;)V

    .line 663
    .line 664
    .line 665
    goto :goto_c

    .line 666
    :cond_19
    new-instance v3, Landroid/app/ActivityManager$TaskDescription;

    .line 667
    .line 668
    invoke-static {v1, p1}, Lo60;->b(ILjava/lang/String;)Landroid/app/ActivityManager$TaskDescription;

    .line 669
    .line 670
    .line 671
    move-result-object p1

    .line 672
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setTaskDescription(Landroid/app/ActivityManager$TaskDescription;)V

    .line 673
    .line 674
    .line 675
    :goto_c
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_10} :catch_c

    .line 676
    .line 677
    .line 678
    goto/16 :goto_10

    .line 679
    .line 680
    :catch_c
    move-exception p0

    .line 681
    :try_start_11
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 682
    .line 683
    .line 684
    move-result-object p0

    .line 685
    invoke-virtual {p2, v0, p0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 686
    .line 687
    .line 688
    goto/16 :goto_10

    .line 689
    .line 690
    :sswitch_a
    const-string p1, "SystemChrome.setSystemUIChangeListener"

    .line 691
    .line 692
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 693
    .line 694
    .line 695
    move-result p1

    .line 696
    if-eqz p1, :cond_1b

    .line 697
    .line 698
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 699
    .line 700
    check-cast p0, Lyc0;

    .line 701
    .line 702
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 703
    .line 704
    check-cast p0, Lbs0;

    .line 705
    .line 706
    iget-object p1, p0, Lbs0;->c:Ljava/lang/Object;

    .line 707
    .line 708
    check-cast p1, Lm40;

    .line 709
    .line 710
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 711
    .line 712
    .line 713
    move-result-object p1

    .line 714
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 715
    .line 716
    .line 717
    move-result-object p1

    .line 718
    new-instance v1, Lyv0;

    .line 719
    .line 720
    invoke-direct {v1, p0, p1}, Lyv0;-><init>(Lbs0;Landroid/view/View;)V

    .line 721
    .line 722
    .line 723
    invoke-virtual {p1, v1}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    .line 724
    .line 725
    .line 726
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 727
    .line 728
    .line 729
    goto/16 :goto_10

    .line 730
    .line 731
    :sswitch_b
    const-string v1, "Clipboard.setData"

    .line 732
    .line 733
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 734
    .line 735
    .line 736
    move-result v1

    .line 737
    if-eqz v1, :cond_1b

    .line 738
    .line 739
    check-cast p1, Lorg/json/JSONObject;

    .line 740
    .line 741
    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 742
    .line 743
    .line 744
    move-result-object p1

    .line 745
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 746
    .line 747
    check-cast p0, Lyc0;

    .line 748
    .line 749
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 750
    .line 751
    check-cast p0, Lbs0;

    .line 752
    .line 753
    iget-object p0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 754
    .line 755
    check-cast p0, Lm40;

    .line 756
    .line 757
    invoke-virtual {p0, v9}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 758
    .line 759
    .line 760
    move-result-object p0

    .line 761
    check-cast p0, Landroid/content/ClipboardManager;

    .line 762
    .line 763
    const-string v1, "text label?"

    .line 764
    .line 765
    invoke-static {v1, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    .line 766
    .line 767
    .line 768
    move-result-object p1

    .line 769
    invoke-virtual {p0, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 770
    .line 771
    .line 772
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 773
    .line 774
    .line 775
    goto/16 :goto_10

    .line 776
    .line 777
    :sswitch_c
    const-string p1, "SystemNavigator.pop"

    .line 778
    .line 779
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 780
    .line 781
    .line 782
    move-result p1

    .line 783
    if-eqz p1, :cond_1b

    .line 784
    .line 785
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 786
    .line 787
    check-cast p0, Lyc0;

    .line 788
    .line 789
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 790
    .line 791
    check-cast p0, Lbs0;

    .line 792
    .line 793
    iget-object p0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 794
    .line 795
    check-cast p0, Lm40;

    .line 796
    .line 797
    instance-of p1, p0, Lvt0;

    .line 798
    .line 799
    if-eqz p1, :cond_1a

    .line 800
    .line 801
    check-cast p0, Lvt0;

    .line 802
    .line 803
    invoke-interface {p0}, Lvt0;->a()Lut0;

    .line 804
    .line 805
    .line 806
    move-result-object p0

    .line 807
    invoke-virtual {p0}, Lut0;->a()Lst0;

    .line 808
    .line 809
    .line 810
    move-result-object p0

    .line 811
    invoke-virtual {p0}, Lls0;->a()V

    .line 812
    .line 813
    .line 814
    goto :goto_d

    .line 815
    :cond_1a
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 816
    .line 817
    .line 818
    :goto_d
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 819
    .line 820
    .line 821
    goto :goto_10

    .line 822
    :sswitch_d
    const-string v1, "Share.invoke"

    .line 823
    .line 824
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 825
    .line 826
    .line 827
    move-result v1

    .line 828
    if-eqz v1, :cond_1b

    .line 829
    .line 830
    check-cast p1, Ljava/lang/String;

    .line 831
    .line 832
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 833
    .line 834
    check-cast p0, Lyc0;

    .line 835
    .line 836
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 837
    .line 838
    check-cast p0, Lbs0;

    .line 839
    .line 840
    new-instance v1, Landroid/content/Intent;

    .line 841
    .line 842
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 843
    .line 844
    .line 845
    const-string v3, "android.intent.action.SEND"

    .line 846
    .line 847
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 848
    .line 849
    .line 850
    const-string v3, "text/plain"

    .line 851
    .line 852
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 853
    .line 854
    .line 855
    const-string v3, "android.intent.extra.TEXT"

    .line 856
    .line 857
    invoke-virtual {v1, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 858
    .line 859
    .line 860
    iget-object p0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 861
    .line 862
    check-cast p0, Lm40;

    .line 863
    .line 864
    invoke-static {v1, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    .line 865
    .line 866
    .line 867
    move-result-object p1

    .line 868
    invoke-virtual {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    .line 869
    .line 870
    .line 871
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 872
    .line 873
    .line 874
    goto :goto_10

    .line 875
    :sswitch_e
    const-string v1, "SystemNavigator.setFrameworkHandlesBack"

    .line 876
    .line 877
    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 878
    .line 879
    .line 880
    move-result v1

    .line 881
    if-eqz v1, :cond_1b

    .line 882
    .line 883
    check-cast p1, Ljava/lang/Boolean;

    .line 884
    .line 885
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    .line 886
    .line 887
    .line 888
    move-result p1

    .line 889
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 890
    .line 891
    check-cast p0, Lyc0;

    .line 892
    .line 893
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 894
    .line 895
    check-cast p0, Lbs0;

    .line 896
    .line 897
    iget-object p0, p0, Lbs0;->e:Ljava/lang/Object;

    .line 898
    .line 899
    check-cast p0, Lm40;

    .line 900
    .line 901
    invoke-virtual {p0, p1}, Lm40;->k(Z)V

    .line 902
    .line 903
    .line 904
    invoke-virtual {p2, v2}, Lg60;->d(Ljava/lang/Object;)V

    .line 905
    .line 906
    .line 907
    goto :goto_10

    .line 908
    :cond_1b
    :goto_e
    invoke-virtual {p2}, Lg60;->b()V
    :try_end_11
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_11} :catch_2

    .line 909
    .line 910
    .line 911
    goto :goto_10

    .line 912
    :goto_f
    new-instance p1, Ljava/lang/StringBuilder;

    .line 913
    .line 914
    const-string v1, "JSON error: "

    .line 915
    .line 916
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 917
    .line 918
    .line 919
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 920
    .line 921
    .line 922
    move-result-object p0

    .line 923
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 924
    .line 925
    .line 926
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 927
    .line 928
    .line 929
    move-result-object p0

    .line 930
    invoke-virtual {p2, v0, p0, v2}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 931
    .line 932
    .line 933
    :goto_10
    return-void

    .line 934
    nop

    .line 935
    :pswitch_data_0
    .packed-switch 0x14
        :pswitch_1
        :pswitch_0
    .end packed-switch

    .line 936
    .line 937
    .line 938
    .line 939
    .line 940
    .line 941
    .line 942
    .line 943
    :sswitch_data_0
    .sparse-switch
        -0x59804db0 -> :sswitch_e
        -0x3789da79 -> :sswitch_d
        -0x2dad73d5 -> :sswitch_c
        -0x2af4a94c -> :sswitch_b
        -0x2267c49c -> :sswitch_a
        -0x20b0f718 -> :sswitch_9
        -0xebc6f23 -> :sswitch_8
        -0xcd4cf9e -> :sswitch_7
        0xe6a45af -> :sswitch_6
        0x3436a200 -> :sswitch_5
        0x4341194a -> :sswitch_4
        0x52e10221 -> :sswitch_3
        0x5a408fa8 -> :sswitch_2
        0x63cbfa4a -> :sswitch_1
        0x7e576127 -> :sswitch_0
    .end sparse-switch

    .line 944
    .line 945
    .line 946
    .line 947
    .line 948
    .line 949
    .line 950
    .line 951
    .line 952
    .line 953
    .line 954
    .line 955
    .line 956
    .line 957
    .line 958
    .line 959
    .line 960
    .line 961
    .line 962
    .line 963
    .line 964
    .line 965
    .line 966
    .line 967
    .line 968
    .line 969
    .line 970
    .line 971
    .line 972
    .line 973
    .line 974
    .line 975
    .line 976
    .line 977
    .line 978
    .line 979
    .line 980
    .line 981
    .line 982
    .line 983
    .line 984
    .line 985
    .line 986
    .line 987
    .line 988
    .line 989
    .line 990
    .line 991
    .line 992
    .line 993
    .line 994
    .line 995
    .line 996
    .line 997
    .line 998
    .line 999
    .line 1000
    .line 1001
    .line 1002
    .line 1003
    .line 1004
    .line 1005
    :pswitch_data_1
    .packed-switch 0x2
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_8
        :pswitch_8
        :pswitch_5
        :pswitch_8
        :pswitch_4
        :pswitch_3
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_2
    .end packed-switch
.end method

.method public x()Lnr;
    .locals 6

    .line 1
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    const/16 v2, 0x84

    .line 14
    .line 15
    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    new-instance v1, Ljava/util/ArrayList;

    .line 20
    .line 21
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 22
    .line 23
    .line 24
    iget-object v0, v0, Landroid/content/pm/PackageInfo;->services:[Landroid/content/pm/ServiceInfo;

    .line 25
    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    array-length v2, v0

    .line 29
    const/4 v3, 0x0

    .line 30
    :goto_0
    if-ge v3, v2, :cond_1

    .line 31
    .line 32
    aget-object v4, v0, v3

    .line 33
    .line 34
    iget-object v4, v4, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;

    .line 35
    .line 36
    if-eqz v4, :cond_0

    .line 37
    .line 38
    const-string v5, "androidx.credentials.CREDENTIAL_PROVIDER_KEY"

    .line 39
    .line 40
    invoke-virtual {v4, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v4

    .line 44
    if-eqz v4, :cond_0

    .line 45
    .line 46
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    invoke-static {v1}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 57
    .line 58
    .line 59
    move-result v1

    .line 60
    const/4 v2, 0x0

    .line 61
    if-eqz v1, :cond_2

    .line 62
    .line 63
    return-object v2

    .line 64
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 65
    .line 66
    .line 67
    move-result-object v0

    .line 68
    move-object v1, v2

    .line 69
    :catchall_0
    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-eqz v3, :cond_5

    .line 74
    .line 75
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 76
    .line 77
    .line 78
    move-result-object v3

    .line 79
    check-cast v3, Ljava/lang/String;

    .line 80
    .line 81
    :try_start_0
    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 82
    .line 83
    .line 84
    move-result-object v3

    .line 85
    const-class v4, Landroid/content/Context;

    .line 86
    .line 87
    filled-new-array {v4}, [Ljava/lang/Class;

    .line 88
    .line 89
    .line 90
    move-result-object v4

    .line 91
    invoke-virtual {v3, v4}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 92
    .line 93
    .line 94
    move-result-object v3

    .line 95
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    invoke-virtual {v3, v4}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v3

    .line 103
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 104
    .line 105
    .line 106
    check-cast v3, Lnr;

    .line 107
    .line 108
    invoke-interface {v3}, Lnr;->isAvailableOnDevice()Z

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    if-eqz v4, :cond_3

    .line 113
    .line 114
    if-eqz v1, :cond_4

    .line 115
    .line 116
    const-string v3, "CredProviderFactory"

    .line 117
    .line 118
    const-string v4, "Only one active OEM CredentialProvider allowed"

    .line 119
    .line 120
    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 121
    .line 122
    .line 123
    goto :goto_2

    .line 124
    :cond_4
    move-object v1, v3

    .line 125
    goto :goto_1

    .line 126
    :cond_5
    move-object v2, v1

    .line 127
    :goto_2
    return-object v2
.end method
