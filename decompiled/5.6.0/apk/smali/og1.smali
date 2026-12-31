.class public final Log1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lup;

.field public final b:Lup;

.field public final c:Lr00;

.field public final d:Lr00;

.field public final e:Ljava/util/concurrent/Executor;

.field public final f:Lr00;

.field public final g:Lcf1;

.field public final h:Lcf1;


# direct methods
.method public constructor <init>(Lup;Lup;Ljava/util/concurrent/Executor;Lr00;Ljava/util/concurrent/Executor;Lr00;Ljava/util/concurrent/Executor;Lr00;Lj90;Ld1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Log1;->a:Lup;

    .line 11
    .line 12
    iput-object p2, p0, Log1;->b:Lup;

    .line 13
    .line 14
    iput-object p4, p0, Log1;->c:Lr00;

    .line 15
    .line 16
    iput-object p6, p0, Log1;->d:Lr00;

    .line 17
    .line 18
    iput-object p7, p0, Log1;->e:Ljava/util/concurrent/Executor;

    .line 19
    .line 20
    iput-object p8, p0, Log1;->f:Lr00;

    .line 21
    .line 22
    new-instance p1, Ly1;

    .line 23
    .line 24
    const/16 p2, 0x14

    .line 25
    .line 26
    invoke-direct {p1, p2, p9}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 27
    .line 28
    .line 29
    new-instance p2, Lcf1;

    .line 30
    .line 31
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 32
    .line 33
    .line 34
    iput-object p2, p0, Log1;->g:Lcf1;

    .line 35
    .line 36
    new-instance p1, Ly1;

    .line 37
    .line 38
    const/16 p2, 0x15

    .line 39
    .line 40
    invoke-direct {p1, p2, p10}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    new-instance p2, Lcf1;

    .line 44
    .line 45
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 46
    .line 47
    .line 48
    iput-object p2, p0, Log1;->h:Lcf1;

    .line 49
    .line 50
    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Handler;
    .locals 0

    .line 1
    iget-object p0, p0, Log1;->g:Lcf1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Landroid/os/Handler;

    .line 8
    .line 9
    return-object p0
.end method

.method public final b(JLl90;)Ljava/lang/Object;
    .locals 8

    .line 1
    :try_start_0
    iget-object v0, p0, Log1;->c:Lr00;

    .line 2
    .line 3
    new-instance v1, Lek;

    .line 4
    .line 5
    const/4 v6, 0x0

    .line 6
    const/4 v7, 0x2

    .line 7
    move-object v2, p0

    .line 8
    move-wide v4, p1

    .line 9
    move-object v3, p3

    .line 10
    invoke-direct/range {v1 .. v7}, Lek;-><init>(Ljava/lang/Object;Ljava/lang/Object;JLkotlin/coroutines/Continuation;I)V

    .line 11
    .line 12
    .line 13
    invoke-static {v0, v1}, Llw1;->a(Lkp;Lz90;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    return-object p0

    .line 18
    :catch_0
    move-exception v0

    .line 19
    move-object p0, v0

    .line 20
    const-string p1, "CXCP"

    .line 21
    .line 22
    const-string p2, "runBlockingCheckedOrNull cancelled by thread interruption"

    .line 23
    .line 24
    invoke-static {p1, p2, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    const/4 p0, 0x0

    .line 28
    return-object p0
.end method
