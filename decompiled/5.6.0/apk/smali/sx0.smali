.class public final Lsx0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lyl0;


# static fields
.field public static final d0:Lsx0;


# instance fields
.field public V:I

.field public W:I

.field public X:Z

.field public Y:Z

.field public Z:Landroid/os/Handler;

.field public final a0:Lam0;

.field public final b0:Ls5;

.field public final c0:Lmr1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lsx0;

    .line 2
    .line 3
    invoke-direct {v0}, Lsx0;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lsx0;->d0:Lsx0;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lsx0;->X:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Lsx0;->Y:Z

    .line 8
    .line 9
    new-instance v0, Lam0;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lam0;-><init>(Lyl0;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lsx0;->a0:Lam0;

    .line 15
    .line 16
    new-instance v0, Ls5;

    .line 17
    .line 18
    const/16 v1, 0x1a

    .line 19
    .line 20
    invoke-direct {v0, v1, p0}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lsx0;->b0:Ls5;

    .line 24
    .line 25
    new-instance v0, Lmr1;

    .line 26
    .line 27
    const/16 v1, 0x13

    .line 28
    .line 29
    invoke-direct {v0, v1, p0}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lsx0;->c0:Lmr1;

    .line 33
    .line 34
    return-void
.end method


# virtual methods
.method public final c()V
    .locals 2

    .line 1
    iget v0, p0, Lsx0;->W:I

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    add-int/2addr v0, v1

    .line 5
    iput v0, p0, Lsx0;->W:I

    .line 6
    .line 7
    if-ne v0, v1, :cond_1

    .line 8
    .line 9
    iget-boolean v0, p0, Lsx0;->X:Z

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lsx0;->a0:Lam0;

    .line 14
    .line 15
    sget-object v1, Ljl0;->ON_RESUME:Ljl0;

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Lam0;->e(Ljl0;)V

    .line 18
    .line 19
    .line 20
    const/4 v0, 0x0

    .line 21
    iput-boolean v0, p0, Lsx0;->X:Z

    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    iget-object v0, p0, Lsx0;->Z:Landroid/os/Handler;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 27
    .line 28
    .line 29
    iget-object p0, p0, Lsx0;->b0:Ls5;

    .line 30
    .line 31
    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 32
    .line 33
    .line 34
    :cond_1
    return-void
.end method

.method public final g()Lam0;
    .locals 0

    .line 1
    iget-object p0, p0, Lsx0;->a0:Lam0;

    .line 2
    .line 3
    return-object p0
.end method
