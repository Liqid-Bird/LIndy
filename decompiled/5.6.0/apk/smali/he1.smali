.class public final synthetic Lhe1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lh5;


# instance fields
.field public final synthetic V:Lke1;

.field public final synthetic W:Lje1;

.field public final synthetic X:I

.field public final synthetic Y:Li8;

.field public final synthetic Z:Li8;


# direct methods
.method public synthetic constructor <init>(Lke1;Lje1;ILi8;Li8;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lhe1;->V:Lke1;

    .line 5
    .line 6
    iput-object p2, p0, Lhe1;->W:Lje1;

    .line 7
    .line 8
    iput p3, p0, Lhe1;->X:I

    .line 9
    .line 10
    iput-object p4, p0, Lhe1;->Y:Li8;

    .line 11
    .line 12
    iput-object p5, p0, Lhe1;->Z:Li8;

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final apply(Ljava/lang/Object;)Lkn0;
    .locals 8

    .line 1
    iget-object v0, p0, Lhe1;->W:Lje1;

    .line 2
    .line 3
    move-object v2, p1

    .line 4
    check-cast v2, Landroid/view/Surface;

    .line 5
    .line 6
    iget-object p1, p0, Lhe1;->V:Lke1;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    const/4 v7, 0x1

    .line 15
    :try_start_0
    invoke-virtual {v0}, Lnv;->d()V
    :try_end_0
    .catch Lmv; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    .line 17
    .line 18
    new-instance v1, Lqe1;

    .line 19
    .line 20
    iget-object p1, p1, Lke1;->g:Lh8;

    .line 21
    .line 22
    iget-object v4, p1, Lh8;->a:Landroid/util/Size;

    .line 23
    .line 24
    iget v3, p0, Lhe1;->X:I

    .line 25
    .line 26
    iget-object v5, p0, Lhe1;->Y:Li8;

    .line 27
    .line 28
    iget-object v6, p0, Lhe1;->Z:Li8;

    .line 29
    .line 30
    invoke-direct/range {v1 .. v6}, Lqe1;-><init>(Landroid/view/Surface;ILandroid/util/Size;Li8;Li8;)V

    .line 31
    .line 32
    .line 33
    new-instance p0, Lee1;

    .line 34
    .line 35
    invoke-direct {p0, v0, v7}, Lee1;-><init>(Lje1;I)V

    .line 36
    .line 37
    .line 38
    invoke-static {}, Lxw;->a()Lxw;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    iget-object v2, v1, Lqe1;->f0:Lib;

    .line 43
    .line 44
    iget-object v2, v2, Lib;->W:Lhb;

    .line 45
    .line 46
    invoke-virtual {v2, p0, p1}, Lb0;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    .line 47
    .line 48
    .line 49
    iget-object p0, v0, Lje1;->q:Lqe1;

    .line 50
    .line 51
    if-nez p0, :cond_0

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_0
    const/4 v7, 0x0

    .line 55
    :goto_0
    const-string p0, "Consumer can only be linked once."

    .line 56
    .line 57
    invoke-static {p0, v7}, Lng2;->f(Ljava/lang/String;Z)V

    .line 58
    .line 59
    .line 60
    iput-object v1, v0, Lje1;->q:Lqe1;

    .line 61
    .line 62
    invoke-static {v1}, Lct1;->c(Ljava/lang/Object;)Lwg0;

    .line 63
    .line 64
    .line 65
    move-result-object p0

    .line 66
    return-object p0

    .line 67
    :catch_0
    move-exception v0

    .line 68
    move-object p0, v0

    .line 69
    new-instance p1, Lwg0;

    .line 70
    .line 71
    invoke-direct {p1, v7, p0}, Lwg0;-><init>(ILjava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    return-object p1
.end method
