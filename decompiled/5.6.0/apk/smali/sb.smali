.class public final Lsb;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ldj1;


# instance fields
.field public final a:Ltb;

.field public final b:Lnk1;

.field public final c:Lxm;

.field public d:Lkj1;


# direct methods
.method public constructor <init>(Ltb;Lnk1;Lxm;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lsb;->a:Ltb;

    .line 5
    .line 6
    iput-object p2, p0, Lsb;->b:Lnk1;

    .line 7
    .line 8
    iput-object p3, p0, Lsb;->c:Lxm;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final b(Lkj1;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lsb;->d:Lkj1;

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lsb;->c:Lxm;

    .line 6
    .line 7
    iget-object v1, p0, Lsb;->a:Ltb;

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Lxm;->c(Ld11;)V

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lsb;->b:Lnk1;

    .line 13
    .line 14
    iget-object p0, p0, Lnk1;->d:Lmk1;

    .line 15
    .line 16
    invoke-virtual {v0, v1, p0}, Lxm;->a(Ld11;Lmk1;)V

    .line 17
    .line 18
    .line 19
    const/4 p0, 0x0

    .line 20
    invoke-virtual {v1, p1, p0}, Ltb;->a(Lkj1;Z)Lzm;

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method

.method public final reset()V
    .locals 6

    .line 1
    iget-object v0, p0, Lsb;->a:Ltb;

    .line 2
    .line 3
    iget-object v1, v0, Ltb;->W:Ljava/lang/Object;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_0
    iget-object v2, v0, Ltb;->Y:Lzm;

    .line 7
    .line 8
    const/4 v3, 0x0

    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    iput-object v3, v0, Ltb;->Y:Lzm;

    .line 12
    .line 13
    const-string v4, "The camera control has became inactive."

    .line 14
    .line 15
    new-instance v5, Lge;

    .line 16
    .line 17
    invoke-direct {v5, v4}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2, v5}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception p0

    .line 25
    goto :goto_1

    .line 26
    :cond_0
    :goto_0
    iget-object v2, v0, Ltb;->Z:Lzm;

    .line 27
    .line 28
    if-eqz v2, :cond_1

    .line 29
    .line 30
    iput-object v3, v0, Ltb;->Z:Lzm;

    .line 31
    .line 32
    const-string v0, "The camera control has became inactive."

    .line 33
    .line 34
    new-instance v3, Lge;

    .line 35
    .line 36
    invoke-direct {v3, v0}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v2, v3}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 40
    .line 41
    .line 42
    :cond_1
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 43
    .line 44
    monitor-exit v1

    .line 45
    iget-object v0, p0, Lsb;->c:Lxm;

    .line 46
    .line 47
    iget-object p0, p0, Lsb;->a:Ltb;

    .line 48
    .line 49
    invoke-virtual {v0, p0}, Lxm;->c(Ld11;)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :goto_1
    monitor-exit v1

    .line 54
    throw p0
.end method
