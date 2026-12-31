.class public final Lnk1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lwo;

.field public final b:Lt51;

.field public final c:Ljava/lang/ThreadLocal;

.field public final d:Lmk1;

.field public final e:Lwo;


# direct methods
.method public constructor <init>(Lwo;Ljava/util/concurrent/Executor;Lr00;)V
    .locals 1

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lnk1;->a:Lwo;

    .line 8
    .line 9
    new-instance p3, Landroid/os/Handler;

    .line 10
    .line 11
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-direct {p3, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 16
    .line 17
    .line 18
    new-instance p3, Lt51;

    .line 19
    .line 20
    invoke-direct {p3, p2}, Lt51;-><init>(Ljava/util/concurrent/Executor;)V

    .line 21
    .line 22
    .line 23
    iput-object p3, p0, Lnk1;->b:Lt51;

    .line 24
    .line 25
    new-instance p2, Ljava/lang/ThreadLocal;

    .line 26
    .line 27
    invoke-direct {p2}, Ljava/lang/ThreadLocal;-><init>()V

    .line 28
    .line 29
    .line 30
    iput-object p2, p0, Lnk1;->c:Ljava/lang/ThreadLocal;

    .line 31
    .line 32
    new-instance p2, Lmk1;

    .line 33
    .line 34
    invoke-direct {p2, p0}, Lmk1;-><init>(Lnk1;)V

    .line 35
    .line 36
    .line 37
    iput-object p2, p0, Lnk1;->d:Lmk1;

    .line 38
    .line 39
    new-instance p3, Lr00;

    .line 40
    .line 41
    invoke-direct {p3, p2}, Lr00;-><init>(Ljava/util/concurrent/Executor;)V

    .line 42
    .line 43
    .line 44
    iget-object p1, p1, Lwo;->V:Lkp;

    .line 45
    .line 46
    invoke-static {}, Lfh2;->a()Lod1;

    .line 47
    .line 48
    .line 49
    move-result-object p2

    .line 50
    invoke-interface {p1, p2}, Lkp;->l(Lkp;)Lkp;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    invoke-interface {p1, p3}, Lkp;->l(Lkp;)Lkp;

    .line 55
    .line 56
    .line 57
    move-result-object p1

    .line 58
    invoke-static {p1}, Lu92;->a(Lkp;)Lwo;

    .line 59
    .line 60
    .line 61
    move-result-object p1

    .line 62
    iput-object p1, p0, Lnk1;->e:Lwo;

    .line 63
    .line 64
    return-void
.end method
