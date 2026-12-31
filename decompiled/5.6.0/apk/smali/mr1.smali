.class public Lmr1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Le9;
.implements Ld01;
.implements Lly0;
.implements Lb51;
.implements Lk1;
.implements Lh5;
.implements Lla0;
.implements Lv01;
.implements Lnq0;
.implements Lak1;
.implements Lug0;
.implements Lsk1;
.implements Lbf1;


# static fields
.field public static X:Lmr1;

.field public static final Y:Lwa0;


# instance fields
.field public final synthetic V:I

.field public W:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lwa0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lwa0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lmr1;->Y:Lwa0;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(I)V
    .locals 4

    .line 1
    iput p1, p0, Lmr1;->V:I

    .line 2
    .line 3
    sparse-switch p1, :sswitch_data_0

    .line 4
    .line 5
    .line 6
    new-instance p1, Lqo0;

    .line 7
    .line 8
    sget-object v0, Liy0;->c:Liy0;

    .line 9
    .line 10
    :try_start_0
    const-string v0, "androidx.datastore.preferences.protobuf.DescriptorMessageInfoFactory"

    .line 11
    .line 12
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v1, "getInstance"

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-virtual {v0, v2, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    check-cast v0, Lpp0;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :catch_0
    sget-object v0, Lmr1;->Y:Lwa0;

    .line 31
    .line 32
    :goto_0
    const/4 v1, 0x2

    .line 33
    new-array v1, v1, [Lpp0;

    .line 34
    .line 35
    sget-object v2, Lwa0;->b:Lwa0;

    .line 36
    .line 37
    const/4 v3, 0x0

    .line 38
    aput-object v2, v1, v3

    .line 39
    .line 40
    const/4 v2, 0x1

    .line 41
    aput-object v0, v1, v2

    .line 42
    .line 43
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 44
    .line 45
    .line 46
    iput-object v1, p1, Lqo0;->a:[Lpp0;

    .line 47
    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    .line 50
    .line 51
    sget-object v0, Lrh0;->a:Ljava/nio/charset/Charset;

    .line 52
    .line 53
    iput-object p1, p0, Lmr1;->W:Ljava/lang/Object;

    .line 54
    .line 55
    return-void

    .line 56
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    .line 58
    .line 59
    new-instance p1, Lyr0;

    .line 60
    .line 61
    invoke-direct {p1}, Lyr0;-><init>()V

    .line 62
    .line 63
    .line 64
    iput-object p1, p0, Lmr1;->W:Ljava/lang/Object;

    .line 65
    .line 66
    new-instance p0, Ljava/util/HashMap;

    .line 67
    .line 68
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 73
    .line 74
    .line 75
    return-void

    .line 76
    :sswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    .line 78
    .line 79
    sget-object p1, Ldi1;->b:Ldi1;

    .line 80
    .line 81
    invoke-static {p1}, Lju1;->a(Ljava/lang/Object;)Ltb1;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    iput-object p1, p0, Lmr1;->W:Ljava/lang/Object;

    .line 86
    .line 87
    return-void

    .line 88
    nop

    .line 89
    :sswitch_data_0
    .sparse-switch
        0x7 -> :sswitch_2
        0xe -> :sswitch_1
        0x10 -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 135
    iput p1, p0, Lmr1;->V:I

    iput-object p2, p0, Lmr1;->W:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lmr1;->V:I

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcc1;->a(Landroid/content/Context;)Lcc1;

    move-result-object p1

    iput-object p1, p0, Lmr1;->W:Ljava/lang/Object;

    .line 91
    invoke-virtual {p1}, Lcc1;->b()Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 92
    const-string p0, "defaultGoogleSignInAccount"

    invoke-virtual {p1, p0}, Lcc1;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 93
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "googleSignInOptions"

    .line 94
    invoke-static {v0, p0}, Lcc1;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Lcc1;->d(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 95
    :try_start_0
    invoke-static {p0}, Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;->b(Ljava/lang/String;)Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method public constructor <init>(Lbh;Lre;Lxh0;)V
    .locals 0

    const/16 p2, 0x1b

    iput p2, p0, Lmr1;->V:I

    .line 131
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 132
    iput-object p1, p0, Lmr1;->W:Ljava/lang/Object;

    .line 133
    new-instance p1, Ly1;

    const/16 p2, 0x16

    invoke-direct {p1, p2, p0}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 134
    new-instance p0, Lcf1;

    invoke-direct {p0, p1}, Lcf1;-><init>(Lj90;)V

    return-void
.end method

.method public constructor <init>(Lcom/google/android/gms/common/internal/a;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Lmr1;->V:I

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    iput-object p1, p0, Lmr1;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Llt;I)V
    .locals 8

    iput p2, p0, Lmr1;->V:I

    sparse-switch p2, :sswitch_data_0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    new-instance p2, Lyc0;

    const/16 v0, 0x13

    invoke-direct {p2, v0, p0}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 99
    new-instance v1, Lx0;

    sget-object v4, Llb1;->V:Llb1;

    const/4 v5, 0x0

    const/16 v6, 0xc

    .line 100
    const-string v3, "flutter/mousecursor"

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 101
    invoke-virtual {v1, p2}, Lx0;->E(Lnq0;)V

    return-void

    :sswitch_0
    move-object v3, p1

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    new-instance p1, Lyc0;

    const/16 p2, 0x1b

    invoke-direct {p1, p2, p0}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 104
    new-instance v2, Lx0;

    sget-object v5, Llb1;->V:Llb1;

    const/4 v6, 0x0

    const/16 v7, 0xc

    .line 105
    const-string v4, "flutter/sensitivecontent"

    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 106
    invoke-virtual {v2, p1}, Lx0;->E(Lnq0;)V

    return-void

    :sswitch_1
    move-object v3, p1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    new-instance p1, Lv21;

    const/16 p2, 0x16

    invoke-direct {p1, p2, p0}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 109
    new-instance v2, Lx0;

    sget-object v5, Llb1;->V:Llb1;

    const/4 v6, 0x0

    const/16 v7, 0xc

    .line 110
    const-string v4, "flutter/platform_views"

    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 111
    invoke-virtual {v2, p1}, Lx0;->E(Lnq0;)V

    return-void

    :sswitch_data_0
    .sparse-switch
        0x12 -> :sswitch_1
        0x16 -> :sswitch_0
    .end sparse-switch
.end method

.method public constructor <init>(Lu9;)V
    .locals 7

    const/16 v0, 0xf

    iput v0, p0, Lmr1;->V:I

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 115
    new-instance v0, Ldk0;

    invoke-direct {v0, p0}, Ldk0;-><init>(Lmr1;)V

    .line 116
    new-instance v1, Lx0;

    sget-object v4, Llb1;->V:Llb1;

    const/4 v5, 0x0

    const/16 v6, 0xc

    .line 117
    const-string v3, "flutter/keyboard"

    move-object v2, p1

    invoke-direct/range {v1 .. v6}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 118
    invoke-virtual {v1, v0}, Lx0;->E(Lnq0;)V

    return-void
.end method

.method public synthetic constructor <init>(Lvh0;Lw3;)V
    .locals 0

    const/16 p1, 0x1d

    iput p1, p0, Lmr1;->V:I

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lmr1;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lz3;)V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lmr1;->V:I

    .line 112
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 113
    new-instance v0, Ld50;

    invoke-direct {v0, p1}, Ld50;-><init>(Lz3;)V

    iput-object v0, p0, Lmr1;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lzr0;)V
    .locals 5

    const/16 v0, 0x18

    iput v0, p0, Lmr1;->V:I

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    iput-object p1, p0, Lmr1;->W:Ljava/lang/Object;

    .line 121
    sget-object v0, Ljf1;->B:Lf7;

    const/4 v1, 0x0

    .line 122
    invoke-virtual {p1, v0, v1}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    .line 123
    const-class v3, Lqc1;

    if-eqz v2, :cond_1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    .line 124
    :cond_0
    const-string p1, "Invalid target class configuration for "

    const-string v0, ": "

    invoke-static {p1, p0, v0, v2}, Lb5;->q(Ljava/lang/String;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    throw v1

    .line 125
    :cond_1
    :goto_0
    sget-object p0, Ldk1;->STREAM_SHARING:Ldk1;

    .line 126
    sget-object v2, Lbk1;->O:Lf7;

    invoke-virtual {p1, v2, p0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 127
    invoke-virtual {p1, v0, v3}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 128
    sget-object p0, Ljf1;->A:Lf7;

    invoke-virtual {p1, p0, v1}, Lhu0;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_2

    .line 129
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

    .line 130
    invoke-virtual {p1, p0, v0}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    :cond_2
    return-void
.end method

.method public static declared-synchronized H(Landroid/content/Context;)Lmr1;
    .locals 2

    .line 1
    const-class v0, Lmr1;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 9
    :try_start_1
    sget-object v1, Lmr1;->X:Lmr1;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    :goto_0
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 14
    goto :goto_1

    .line 15
    :cond_0
    :try_start_3
    new-instance v1, Lmr1;

    .line 16
    .line 17
    invoke-direct {v1, p0}, Lmr1;-><init>(Landroid/content/Context;)V

    .line 18
    .line 19
    .line 20
    sput-object v1, Lmr1;->X:Lmr1;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :goto_1
    monitor-exit v0

    .line 24
    return-object v1

    .line 25
    :catchall_0
    move-exception p0

    .line 26
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 27
    :try_start_5
    throw p0

    .line 28
    :catchall_1
    move-exception p0

    .line 29
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 30
    throw p0
.end method


# virtual methods
.method public B()Lbk1;
    .locals 1

    .line 1
    new-instance v0, Lrc1;

    .line 2
    .line 3
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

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
    invoke-direct {v0, p0}, Lrc1;-><init>(Lhu0;)V

    .line 12
    .line 13
    .line 14
    return-object v0
.end method

.method public D()Lqb1;
    .locals 0

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ltb1;

    .line 4
    .line 5
    invoke-virtual {p0}, Ltb1;->i()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lqb1;

    .line 10
    .line 11
    return-object p0
.end method

.method public E(Landroid/text/method/KeyListener;)Landroid/text/method/KeyListener;
    .locals 0

    .line 1
    instance-of p0, p1, Landroid/text/method/NumberKeyListener;

    .line 2
    .line 3
    if-nez p0, :cond_3

    .line 4
    .line 5
    instance-of p0, p1, Laz;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    return-object p1

    .line 10
    :cond_0
    if-nez p1, :cond_1

    .line 11
    .line 12
    const/4 p0, 0x0

    .line 13
    return-object p0

    .line 14
    :cond_1
    instance-of p0, p1, Landroid/text/method/NumberKeyListener;

    .line 15
    .line 16
    if-eqz p0, :cond_2

    .line 17
    .line 18
    return-object p1

    .line 19
    :cond_2
    new-instance p0, Laz;

    .line 20
    .line 21
    invoke-direct {p0, p1}, Laz;-><init>(Landroid/text/method/KeyListener;)V

    .line 22
    .line 23
    .line 24
    return-object p0

    .line 25
    :cond_3
    return-object p1
.end method

.method public F(Z)V
    .locals 4

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ld50;

    .line 4
    .line 5
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lao;

    .line 8
    .line 9
    iget-object p0, p0, Lao;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lez;

    .line 12
    .line 13
    iget-boolean v0, p0, Lez;->X:Z

    .line 14
    .line 15
    if-eq v0, p1, :cond_1

    .line 16
    .line 17
    iget-object v0, p0, Lez;->W:Ldz;

    .line 18
    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    invoke-static {}, Lvy;->a()Lvy;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    iget-object v1, p0, Lez;->W:Ldz;

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 28
    .line 29
    .line 30
    const-string v2, "initCallback cannot be null"

    .line 31
    .line 32
    invoke-static {v2, v1}, Lng2;->e(Ljava/lang/String;Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    iget-object v2, v0, Lvy;->a:Ljava/util/concurrent/locks/ReentrantReadWriteLock;

    .line 36
    .line 37
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    invoke-interface {v3}, Ljava/util/concurrent/locks/Lock;->lock()V

    .line 42
    .line 43
    .line 44
    :try_start_0
    iget-object v0, v0, Lvy;->b:Lz4;

    .line 45
    .line 46
    invoke-virtual {v0, v1}, Lz4;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    .line 48
    .line 49
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    invoke-interface {v0}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :catchall_0
    move-exception p0

    .line 58
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantReadWriteLock;->writeLock()Ljava/util/concurrent/locks/Lock;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    invoke-interface {p1}, Ljava/util/concurrent/locks/Lock;->unlock()V

    .line 63
    .line 64
    .line 65
    throw p0

    .line 66
    :cond_0
    :goto_0
    iput-boolean p1, p0, Lez;->X:Z

    .line 67
    .line 68
    if-eqz p1, :cond_1

    .line 69
    .line 70
    iget-object p0, p0, Lez;->V:Lz3;

    .line 71
    .line 72
    invoke-static {}, Lvy;->a()Lvy;

    .line 73
    .line 74
    .line 75
    move-result-object p1

    .line 76
    invoke-virtual {p1}, Lvy;->b()I

    .line 77
    .line 78
    .line 79
    move-result p1

    .line 80
    invoke-static {p0, p1}, Lez;->a(Landroid/widget/EditText;I)V

    .line 81
    .line 82
    .line 83
    :cond_1
    return-void
.end method

.method public G(Lqb1;)V
    .locals 4

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast p0, Ltb1;

    .line 7
    .line 8
    :cond_0
    invoke-virtual {p0}, Ltb1;->i()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    move-object v1, v0

    .line 13
    check-cast v1, Lqb1;

    .line 14
    .line 15
    instance-of v2, v1, Lc01;

    .line 16
    .line 17
    if-nez v2, :cond_5

    .line 18
    .line 19
    sget-object v2, Ldi1;->b:Ldi1;

    .line 20
    .line 21
    invoke-static {v1, v2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_1
    instance-of v2, v1, Lst;

    .line 29
    .line 30
    if-eqz v2, :cond_2

    .line 31
    .line 32
    iget v2, p1, Lqb1;->a:I

    .line 33
    .line 34
    move-object v3, v1

    .line 35
    check-cast v3, Lst;

    .line 36
    .line 37
    iget v3, v3, Lqb1;->a:I

    .line 38
    .line 39
    if-le v2, v3, :cond_6

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_2
    instance-of v2, v1, Ll30;

    .line 43
    .line 44
    if-eqz v2, :cond_3

    .line 45
    .line 46
    goto :goto_1

    .line 47
    :cond_3
    instance-of p0, v1, Lxs0;

    .line 48
    .line 49
    if-eqz p0, :cond_4

    .line 50
    .line 51
    const-string p0, "This is a bug in DataStore. Please file a bug at: https://issuetracker.google.com/issues/new?component=907884&template=1466542"

    .line 52
    .line 53
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    return-void

    .line 57
    :cond_4
    invoke-static {}, Lb5;->m()V

    .line 58
    .line 59
    .line 60
    return-void

    .line 61
    :cond_5
    :goto_0
    move-object v1, p1

    .line 62
    :cond_6
    :goto_1
    sget-object v2, Lmt1;->a:Lmr1;

    .line 63
    .line 64
    if-nez v0, :cond_7

    .line 65
    .line 66
    move-object v0, v2

    .line 67
    :cond_7
    if-nez v1, :cond_8

    .line 68
    .line 69
    move-object v1, v2

    .line 70
    :cond_8
    invoke-virtual {p0, v0, v1}, Ltb1;->k(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-eqz v0, :cond_0

    .line 75
    .line 76
    return-void
.end method

.method public declared-synchronized I()V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 3
    .line 4
    check-cast v0, Lcc1;

    .line 5
    .line 6
    iget-object v1, v0, Lcc1;->a:Ljava/util/concurrent/locks/ReentrantLock;

    .line 7
    .line 8
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 9
    .line 10
    .line 11
    :try_start_1
    iget-object v0, v0, Lcc1;->b:Landroid/content/SharedPreferences;

    .line 12
    .line 13
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 22
    .line 23
    .line 24
    :try_start_2
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 25
    .line 26
    .line 27
    monitor-exit p0

    .line 28
    return-void

    .line 29
    :catchall_0
    move-exception v0

    .line 30
    :try_start_3
    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 31
    .line 32
    .line 33
    throw v0

    .line 34
    :goto_0
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 35
    throw v0

    .line 36
    :catchall_1
    move-exception v0

    .line 37
    goto :goto_0
.end method

.method public a(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget v0, p0, Lmr1;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Ljava/lang/Void;

    .line 7
    .line 8
    return-void

    .line 9
    :pswitch_0
    check-cast p1, Ljava/util/Map;

    .line 10
    .line 11
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Lo4;

    .line 14
    .line 15
    iget-object p0, p0, Lo4;->Y:Ljava/lang/Object;

    .line 16
    .line 17
    check-cast p0, Ldv;

    .line 18
    .line 19
    iget-object p0, p0, Ldv;->X:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p0, Lg60;

    .line 22
    .line 23
    invoke-virtual {p0, p1}, Lg60;->d(Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_0
    .end packed-switch
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    .line 1
    iget v0, p0, Lmr1;->V:I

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
    check-cast p1, Llq1;

    .line 9
    .line 10
    check-cast p2, Lmf1;

    .line 11
    .line 12
    new-instance v0, Lhq1;

    .line 13
    .line 14
    invoke-direct {v0, p2, v2}, Lhq1;-><init>(Lmf1;I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->p()Landroid/os/IInterface;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    check-cast p1, Ltp1;

    .line 22
    .line 23
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast p0, Lw3;

    .line 26
    .line 27
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 28
    .line 29
    .line 30
    move-result-object p2

    .line 31
    iget-object v2, p1, Luo1;->c:Ljava/lang/String;

    .line 32
    .line 33
    invoke-virtual {p2, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    sget v2, Ljp1;->a:I

    .line 37
    .line 38
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 39
    .line 40
    .line 41
    invoke-static {p2, p0}, Ljp1;->c(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 42
    .line 43
    .line 44
    invoke-virtual {p1, v1, p2}, Luo1;->a(ILandroid/os/Parcel;)V

    .line 45
    .line 46
    .line 47
    return-void

    .line 48
    :pswitch_0
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast p0, Lql;

    .line 51
    .line 52
    check-cast p1, Le21;

    .line 53
    .line 54
    check-cast p2, Lmf1;

    .line 55
    .line 56
    new-instance v0, Lwh0;

    .line 57
    .line 58
    invoke-direct {v0, p2, v2}, Lwh0;-><init>(Lmf1;I)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->p()Landroid/os/IInterface;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    check-cast p1, Lse0;

    .line 66
    .line 67
    check-cast p1, Lqe0;

    .line 68
    .line 69
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 70
    .line 71
    .line 72
    move-result-object p2

    .line 73
    const-string v3, "com.google.android.gms.auth.blockstore.restorecredential.internal.IRestoreCredentialService"

    .line 74
    .line 75
    invoke-virtual {p2, v3}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    sget v3, Lzv1;->a:I

    .line 79
    .line 80
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {p0, p2, v2}, Lql;->writeToParcel(Landroid/os/Parcel;I)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 87
    .line 88
    .line 89
    const/4 p0, 0x4

    .line 90
    invoke-virtual {p1, p0, p2}, Lqe0;->a(ILandroid/os/Parcel;)V

    .line 91
    .line 92
    .line 93
    return-void

    .line 94
    nop

    .line 95
    :pswitch_data_0
    .packed-switch 0xe
        :pswitch_0
    .end packed-switch
.end method

.method public apply(Ljava/lang/Object;)Lkn0;
    .locals 0

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lga0;

    .line 4
    .line 5
    invoke-interface {p0, p1}, Lga0;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-static {p0}, Lct1;->c(Ljava/lang/Object;)Lwg0;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public get()Ljava/lang/Object;
    .locals 9

    .line 1
    iget v0, p0, Lmr1;->V:I

    .line 2
    .line 3
    const/16 v1, 0x19

    .line 4
    .line 5
    const/16 v2, 0x1a

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    new-instance v0, Lo00;

    .line 11
    .line 12
    invoke-direct {v0, v2}, Lo00;-><init>(I)V

    .line 13
    .line 14
    .line 15
    new-instance v2, Lo00;

    .line 16
    .line 17
    invoke-direct {v2, v1}, Lo00;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lyc0;

    .line 23
    .line 24
    invoke-virtual {p0}, Lyc0;->get()Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    new-instance v1, Lh31;

    .line 29
    .line 30
    check-cast p0, Ll41;

    .line 31
    .line 32
    sget-object v3, Lp7;->f:Lp7;

    .line 33
    .line 34
    invoke-direct {v1, v0, v2, v3, p0}, Lh31;-><init>(Lo00;Lo00;Lp7;Ll41;)V

    .line 35
    .line 36
    .line 37
    return-object v1

    .line 38
    :pswitch_0
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast p0, Llh0;

    .line 41
    .line 42
    iget-object p0, p0, Llh0;->W:Ljava/lang/Object;

    .line 43
    .line 44
    move-object v4, p0

    .line 45
    check-cast v4, Landroid/content/Context;

    .line 46
    .line 47
    new-instance v5, Lo00;

    .line 48
    .line 49
    invoke-direct {v5, v2}, Lo00;-><init>(I)V

    .line 50
    .line 51
    .line 52
    new-instance v6, Lo00;

    .line 53
    .line 54
    invoke-direct {v6, v1}, Lo00;-><init>(I)V

    .line 55
    .line 56
    .line 57
    new-instance v3, Lo4;

    .line 58
    .line 59
    const/4 v7, 0x6

    .line 60
    const/4 v8, 0x0

    .line 61
    invoke-direct/range {v3 .. v8}, Lo4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 62
    .line 63
    .line 64
    return-object v3

    .line 65
    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_0
    .end packed-switch
.end method

.method public o(Ljava/lang/Object;)V
    .locals 5

    .line 1
    check-cast p1, Ljava/util/Map;

    .line 2
    .line 3
    iget-object v0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lk80;

    .line 6
    .line 7
    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const/4 v2, 0x0

    .line 12
    new-array v3, v2, [Ljava/lang/String;

    .line 13
    .line 14
    invoke-interface {v1, v3}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    check-cast v1, [Ljava/lang/String;

    .line 19
    .line 20
    new-instance v1, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    new-array p1, p1, [I

    .line 34
    .line 35
    move v3, v2

    .line 36
    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 37
    .line 38
    .line 39
    move-result v4

    .line 40
    if-ge v3, v4, :cond_1

    .line 41
    .line 42
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v4

    .line 46
    check-cast v4, Ljava/lang/Boolean;

    .line 47
    .line 48
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    .line 49
    .line 50
    .line 51
    move-result v4

    .line 52
    if-eqz v4, :cond_0

    .line 53
    .line 54
    move v4, v2

    .line 55
    goto :goto_1

    .line 56
    :cond_0
    const/4 v4, -0x1

    .line 57
    :goto_1
    aput v4, p1, v3

    .line 58
    .line 59
    add-int/lit8 v3, v3, 0x1

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_1
    iget-object p1, v0, Lk80;->E:Ljava/util/ArrayDeque;

    .line 63
    .line 64
    invoke-virtual {p1}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    check-cast p1, Lg80;

    .line 69
    .line 70
    const-string v1, "FragmentManager"

    .line 71
    .line 72
    if-nez p1, :cond_2

    .line 73
    .line 74
    new-instance p1, Ljava/lang/StringBuilder;

    .line 75
    .line 76
    const-string v0, "No permissions were requested for "

    .line 77
    .line 78
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    :cond_2
    iget-object p0, p1, Lg80;->V:Ljava/lang/String;

    .line 93
    .line 94
    iget-object p1, v0, Lk80;->c:Lx0;

    .line 95
    .line 96
    invoke-virtual {p1, p0}, Lx0;->o(Ljava/lang/String;)Lw70;

    .line 97
    .line 98
    .line 99
    move-result-object p1

    .line 100
    if-nez p1, :cond_3

    .line 101
    .line 102
    new-instance p1, Ljava/lang/StringBuilder;

    .line 103
    .line 104
    const-string v0, "Permission request result delivered for unknown Fragment "

    .line 105
    .line 106
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 110
    .line 111
    .line 112
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 117
    .line 118
    .line 119
    :cond_3
    return-void
.end method

.method public p()Lio;
    .locals 0

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lio;

    .line 4
    .line 5
    return-object p0
.end method

.method public q()Ljava/lang/Object;
    .locals 5

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lx0;

    .line 4
    .line 5
    iget-object v0, p0, Lx0;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Lh31;

    .line 8
    .line 9
    invoke-virtual {v0}, Lh31;->a()Landroid/database/sqlite/SQLiteDatabase;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V

    .line 14
    .line 15
    .line 16
    :try_start_0
    const-string v1, "SELECT distinct t._id, t.backend_name, t.priority, t.extras FROM transport_contexts AS t, events AS e WHERE e.context_id = t._id"

    .line 17
    .line 18
    const/4 v2, 0x0

    .line 19
    new-array v3, v2, [Ljava/lang/String;

    .line 20
    .line 21
    invoke-virtual {v0, v1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    sget-object v3, Lmo2;->n0:Lmo2;

    .line 26
    .line 27
    invoke-static {v1, v3}, Lh31;->h(Landroid/database/Cursor;Lf31;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    check-cast v1, Ljava/util/List;

    .line 32
    .line 33
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 37
    .line 38
    .line 39
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 44
    .line 45
    .line 46
    move-result v1

    .line 47
    if-eqz v1, :cond_0

    .line 48
    .line 49
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    check-cast v1, Lo8;

    .line 54
    .line 55
    iget-object v3, p0, Lx0;->Y:Ljava/lang/Object;

    .line 56
    .line 57
    check-cast v3, Lo4;

    .line 58
    .line 59
    const/4 v4, 0x1

    .line 60
    invoke-virtual {v3, v1, v4, v2}, Lo4;->w(Lo8;IZ)V

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    const/4 p0, 0x0

    .line 65
    return-object p0

    .line 66
    :catchall_0
    move-exception p0

    .line 67
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 68
    .line 69
    .line 70
    throw p0
.end method

.method public r(Lmo;)V
    .locals 1

    .line 1
    iget v0, p1, Lmo;->W:I

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p0, Lcom/google/android/gms/common/internal/a;

    .line 11
    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    const/4 p1, 0x0

    .line 15
    iget-object v0, p0, Lcom/google/android/gms/common/internal/a;->w:Ljava/util/Set;

    .line 16
    .line 17
    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/common/internal/a;->k(Lle0;Ljava/util/Set;)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_1
    iget-object p0, p0, Lcom/google/android/gms/common/internal/a;->o:Lte1;

    .line 22
    .line 23
    if-eqz p0, :cond_2

    .line 24
    .line 25
    iget-object p0, p0, Lte1;->W:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast p0, Lkc0;

    .line 28
    .line 29
    invoke-interface {p0, p1}, Lkc0;->b(Lmo;)V

    .line 30
    .line 31
    .line 32
    :cond_2
    return-void
.end method

.method public t(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lng0;

    .line 4
    .line 5
    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, Lmr1;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const-string v1, "<"

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast p0, Ljava/lang/String;

    .line 21
    .line 22
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 23
    .line 24
    .line 25
    const/16 p0, 0x3e

    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0

    .line 35
    :pswitch_data_0
    .packed-switch 0x19
        :pswitch_0
    .end packed-switch
.end method

.method public v(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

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
    .locals 5

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lv21;

    .line 4
    .line 5
    iget-object p0, p0, Lv21;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ldk0;

    .line 8
    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    goto/16 :goto_2

    .line 12
    .line 13
    :cond_0
    iget-object p1, p1, Lmq0;->a:Ljava/lang/String;

    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    const/4 v1, 0x1

    .line 20
    const/4 v2, 0x0

    .line 21
    const/4 v3, -0x1

    .line 22
    sparse-switch v0, :sswitch_data_0

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :sswitch_0
    const-string v0, "Scribe.isStylusHandwritingAvailable"

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    if-nez p1, :cond_1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    const/4 v3, 0x2

    .line 36
    goto :goto_0

    .line 37
    :sswitch_1
    const-string v0, "Scribe.startStylusHandwriting"

    .line 38
    .line 39
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result p1

    .line 43
    if-nez p1, :cond_2

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    move v3, v1

    .line 47
    goto :goto_0

    .line 48
    :sswitch_2
    const-string v0, "Scribe.isFeatureAvailable"

    .line 49
    .line 50
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result p1

    .line 54
    if-nez p1, :cond_3

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_3
    move v3, v2

    .line 58
    :goto_0
    const/16 p1, 0x22

    .line 59
    .line 60
    const-string v0, "error"

    .line 61
    .line 62
    const/4 v4, 0x0

    .line 63
    packed-switch v3, :pswitch_data_0

    .line 64
    .line 65
    .line 66
    invoke-virtual {p2}, Lg60;->b()V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :pswitch_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 71
    .line 72
    if-ge v1, p1, :cond_4

    .line 73
    .line 74
    const-string p0, "Requires API level 34 or higher."

    .line 75
    .line 76
    invoke-virtual {p2, v0, p0, v4}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_4
    :try_start_0
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 81
    .line 82
    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 83
    .line 84
    invoke-static {p0}, Lph0;->f(Landroid/view/inputmethod/InputMethodManager;)Z

    .line 85
    .line 86
    .line 87
    move-result p0

    .line 88
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 93
    .line 94
    .line 95
    goto :goto_2

    .line 96
    :catch_0
    move-exception p0

    .line 97
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-virtual {p2, v0, p0, v4}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 102
    .line 103
    .line 104
    goto :goto_2

    .line 105
    :pswitch_1
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 106
    .line 107
    const/16 v1, 0x21

    .line 108
    .line 109
    if-ge p1, v1, :cond_5

    .line 110
    .line 111
    const-string p0, "Requires API level 33 or higher."

    .line 112
    .line 113
    invoke-virtual {p2, v0, p0, v4}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 114
    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_5
    :try_start_1
    iget-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 118
    .line 119
    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 120
    .line 121
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 122
    .line 123
    check-cast p0, Landroid/view/View;

    .line 124
    .line 125
    invoke-static {p1, p0}, Ltx0;->d(Landroid/view/inputmethod/InputMethodManager;Landroid/view/View;)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {p2, v4}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    .line 129
    .line 130
    .line 131
    goto :goto_2

    .line 132
    :catch_1
    move-exception p0

    .line 133
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    invoke-virtual {p2, v0, p0, v4}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 138
    .line 139
    .line 140
    goto :goto_2

    .line 141
    :pswitch_2
    :try_start_2
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 142
    .line 143
    if-lt v3, p1, :cond_6

    .line 144
    .line 145
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 146
    .line 147
    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 148
    .line 149
    invoke-static {p0}, Lph0;->f(Landroid/view/inputmethod/InputMethodManager;)Z

    .line 150
    .line 151
    .line 152
    move-result p0

    .line 153
    if-eqz p0, :cond_7

    .line 154
    .line 155
    goto :goto_1

    .line 156
    :cond_6
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 157
    .line 158
    .line 159
    :cond_7
    move v1, v2

    .line 160
    :goto_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 161
    .line 162
    .line 163
    move-result-object p0

    .line 164
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_2

    .line 165
    .line 166
    .line 167
    goto :goto_2

    .line 168
    :catch_2
    move-exception p0

    .line 169
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 170
    .line 171
    .line 172
    move-result-object p0

    .line 173
    invoke-virtual {p2, v0, p0, v4}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 174
    .line 175
    .line 176
    :goto_2
    return-void

    .line 177
    :sswitch_data_0
    .sparse-switch
        -0x2a11fcff -> :sswitch_2
        0x68dc8e5d -> :sswitch_1
        0x7e58a2bc -> :sswitch_0
    .end sparse-switch

    .line 178
    .line 179
    .line 180
    .line 181
    .line 182
    .line 183
    .line 184
    .line 185
    .line 186
    .line 187
    .line 188
    .line 189
    .line 190
    .line 191
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public x()Lzr0;
    .locals 0

    .line 1
    iget-object p0, p0, Lmr1;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lzr0;

    .line 4
    .line 5
    return-object p0
.end method
