.class public final synthetic Lvi1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final V:Ldh1;

.field public final W:Lo8;

.field public final X:I

.field public final Y:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Ldh1;Lo8;ILjava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lvi1;->V:Ldh1;

    .line 5
    .line 6
    iput-object p2, p0, Lvi1;->W:Lo8;

    .line 7
    .line 8
    iput p3, p0, Lvi1;->X:I

    .line 9
    .line 10
    iput-object p4, p0, Lvi1;->Y:Ljava/lang/Runnable;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    iget-object v0, p0, Lvi1;->V:Ldh1;

    .line 2
    .line 3
    iget-object v1, v0, Ldh1;->g:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lh31;

    .line 6
    .line 7
    iget-object v2, p0, Lvi1;->W:Lo8;

    .line 8
    .line 9
    iget v3, p0, Lvi1;->X:I

    .line 10
    .line 11
    iget-object p0, p0, Lvi1;->Y:Ljava/lang/Runnable;

    .line 12
    .line 13
    :try_start_0
    iget-object v4, v0, Ldh1;->d:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v4, Lh31;

    .line 16
    .line 17
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    new-instance v5, Lte1;

    .line 21
    .line 22
    const/4 v6, 0x2

    .line 23
    invoke-direct {v5, v6, v4}, Lte1;-><init>(ILjava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, v5}, Lh31;->e(Lbf1;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    iget-object v4, v0, Ldh1;->b:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v4, Landroid/content/Context;

    .line 32
    .line 33
    const-string v5, "connectivity"

    .line 34
    .line 35
    invoke-virtual {v4, v5}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v4

    .line 39
    check-cast v4, Landroid/net/ConnectivityManager;

    .line 40
    .line 41
    invoke-virtual {v4}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    if-eqz v4, :cond_0

    .line 46
    .line 47
    invoke-virtual {v4}, Landroid/net/NetworkInfo;->isConnected()Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-eqz v4, :cond_0

    .line 52
    .line 53
    invoke-virtual {v0, v2, v3}, Ldh1;->d(Lo8;I)V

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :catchall_0
    move-exception v0

    .line 58
    goto :goto_1

    .line 59
    :cond_0
    new-instance v4, Lat;

    .line 60
    .line 61
    const/4 v5, 0x6

    .line 62
    invoke-direct {v4, v0, v2, v3, v5}, Lat;-><init>(Ljava/lang/Object;Ljava/lang/Object;II)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v1, v4}, Lh31;->e(Lbf1;)Ljava/lang/Object;
    :try_end_0
    .catch Laf1; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    .line 67
    .line 68
    :goto_0
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :catch_0
    :try_start_1
    iget-object v0, v0, Ldh1;->e:Ljava/lang/Object;

    .line 73
    .line 74
    check-cast v0, Lo4;

    .line 75
    .line 76
    add-int/lit8 v3, v3, 0x1

    .line 77
    .line 78
    const/4 v1, 0x0

    .line 79
    invoke-virtual {v0, v2, v3, v1}, Lo4;->w(Lo8;IZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 80
    .line 81
    .line 82
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 83
    .line 84
    .line 85
    return-void

    .line 86
    :goto_1
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    .line 87
    .line 88
    .line 89
    throw v0
.end method
