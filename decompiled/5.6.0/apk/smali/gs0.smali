.class public final Lgs0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic a:I

.field public final b:Lj5;

.field public final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lbs0;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lgs0;->a:I

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgs0;->c:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 20
    invoke-static {p1}, Lmv1;->a(Z)Lj5;

    move-result-object p1

    iput-object p1, p0, Lgs0;->b:Lj5;

    return-void
.end method

.method public constructor <init>(Lds0;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput v0, p0, Lgs0;->a:I

    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lgs0;->c:Ljava/lang/Object;

    .line 11
    .line 12
    invoke-static {v0}, Lmv1;->a(Z)Lj5;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    iput-object p1, p0, Lgs0;->b:Lj5;

    .line 17
    .line 18
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    iget v0, p0, Lgs0;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Lgs0;->b:Lj5;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Lj5;->b()Z

    .line 9
    .line 10
    .line 11
    move-result p0

    .line 12
    return p0

    .line 13
    :pswitch_0
    invoke-virtual {p0}, Lj5;->b()Z

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    return p0

    .line 18
    nop

    .line 19
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b()Z
    .locals 6

    .line 1
    iget v0, p0, Lgs0;->a:I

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
    iget-object v0, p0, Lgs0;->b:Lj5;

    .line 9
    .line 10
    invoke-virtual {v0}, Lj5;->a()Z

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget-object p0, p0, Lgs0;->c:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast p0, Lbs0;

    .line 19
    .line 20
    iget-object v0, p0, Lbs0;->c:Ljava/lang/Object;

    .line 21
    .line 22
    monitor-enter v0

    .line 23
    :try_start_0
    iget v2, p0, Lbs0;->a:I

    .line 24
    .line 25
    sub-int/2addr v2, v1

    .line 26
    iput v2, p0, Lbs0;->a:I

    .line 27
    .line 28
    if-nez v2, :cond_0

    .line 29
    .line 30
    iget-boolean v2, p0, Lbs0;->b:Z

    .line 31
    .line 32
    if-nez v2, :cond_0

    .line 33
    .line 34
    iget-object v2, p0, Lbs0;->d:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v2, Lup;

    .line 37
    .line 38
    new-instance v3, Lf1;

    .line 39
    .line 40
    const/16 v4, 0xd

    .line 41
    .line 42
    const/4 v5, 0x0

    .line 43
    invoke-direct {v3, p0, v5, v4}, Lf1;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 44
    .line 45
    .line 46
    const/4 v4, 0x3

    .line 47
    invoke-static {v2, v5, v5, v3, v4}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    iput-object v2, p0, Lbs0;->f:Ljava/lang/Object;

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :catchall_0
    move-exception p0

    .line 55
    goto :goto_1

    .line 56
    :cond_0
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 57
    .line 58
    monitor-exit v0

    .line 59
    goto :goto_2

    .line 60
    :goto_1
    monitor-exit v0

    .line 61
    throw p0

    .line 62
    :cond_1
    move v1, v2

    .line 63
    :goto_2
    return v1

    .line 64
    :pswitch_0
    iget-object v0, p0, Lgs0;->b:Lj5;

    .line 65
    .line 66
    invoke-virtual {v0}, Lj5;->a()Z

    .line 67
    .line 68
    .line 69
    move-result v0

    .line 70
    if-eqz v0, :cond_2

    .line 71
    .line 72
    iget-object p0, p0, Lgs0;->c:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast p0, Lds0;

    .line 75
    .line 76
    invoke-static {p0}, Lds0;->a(Lds0;)V

    .line 77
    .line 78
    .line 79
    goto :goto_3

    .line 80
    :cond_2
    move v1, v2

    .line 81
    :goto_3
    return v1

    .line 82
    nop

    .line 83
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
