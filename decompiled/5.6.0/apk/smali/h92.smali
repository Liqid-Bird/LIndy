.class public abstract Lh92;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static final a(Lzm;Ljava/lang/String;)Lib;
    .locals 4

    .line 1
    new-instance v0, Lfb;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lw11;

    .line 7
    .line 8
    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object v1, v0, Lfb;->c:Lw11;

    .line 12
    .line 13
    new-instance v1, Lib;

    .line 14
    .line 15
    invoke-direct {v1, v0}, Lib;-><init>(Lfb;)V

    .line 16
    .line 17
    .line 18
    iput-object v1, v0, Lfb;->b:Lib;

    .line 19
    .line 20
    const-class v2, Lgp;

    .line 21
    .line 22
    iput-object v2, v0, Lfb;->a:Ljava/lang/Object;

    .line 23
    .line 24
    :try_start_0
    new-instance v2, Lfp;

    .line 25
    .line 26
    const/4 v3, 0x1

    .line 27
    invoke-direct {v2, v3, v0, p0}, Lfp;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p0, v2}, Lej0;->t(Ll90;)Ljx;

    .line 31
    .line 32
    .line 33
    iput-object p1, v0, Lfb;->a:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    .line 35
    return-object v1

    .line 36
    :catch_0
    move-exception p0

    .line 37
    invoke-virtual {v1, p0}, Lib;->b(Ljava/lang/Throwable;)Z

    .line 38
    .line 39
    .line 40
    return-object v1
.end method

.method public static final b(Lov;Lzm;)V
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    new-instance v0, Lfp;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, v1, p0, p1}, Lfp;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    check-cast p0, Lej0;

    .line 14
    .line 15
    invoke-virtual {p0, v0}, Lej0;->t(Ll90;)Ljx;

    .line 16
    .line 17
    .line 18
    return-void
.end method
