.class public final Lwp1;
.super Lhp1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final b:Lek0;

.field public final c:Lmf1;

.field public final d:Lbj2;


# direct methods
.method public constructor <init>(ILek0;Lmf1;Lbj2;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Ldq1;-><init>(I)V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lwp1;->c:Lmf1;

    .line 5
    .line 6
    iput-object p2, p0, Lwp1;->b:Lek0;

    .line 7
    .line 8
    iput-object p4, p0, Lwp1;->d:Lbj2;

    .line 9
    .line 10
    const/4 p0, 0x2

    .line 11
    if-ne p1, p0, :cond_1

    .line 12
    .line 13
    iget-boolean p0, p2, Lek0;->a:Z

    .line 14
    .line 15
    if-nez p0, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const-string p0, "Best-effort write calls cannot pass methods that should auto-resolve missing features."

    .line 19
    .line 20
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    const/4 p0, 0x0

    .line 24
    throw p0

    .line 25
    :cond_1
    :goto_0
    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/gms/common/api/Status;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lwp1;->d:Lbj2;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-static {p1}, Lfv1;->a(Lcom/google/android/gms/common/api/Status;)Lv3;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    iget-object p0, p0, Lwp1;->c:Lmf1;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lmf1;->c(Ljava/lang/Exception;)Z

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public final b(Ljava/lang/Exception;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lwp1;->c:Lmf1;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lmf1;->c(Ljava/lang/Exception;)Z

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final c(Lcp1;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lwp1;->c:Lmf1;

    .line 2
    .line 3
    :try_start_0
    iget-object v1, p0, Lwp1;->b:Lek0;

    .line 4
    .line 5
    iget-object p1, p1, Lcp1;->b:Lr3;

    .line 6
    .line 7
    iget-object v1, v1, Lek0;->d:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v1, Lek0;

    .line 10
    .line 11
    iget-object v1, v1, Lek0;->c:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast v1, Lv01;

    .line 14
    .line 15
    invoke-interface {v1, p1, v0}, Lv01;->accept(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Landroid/os/DeadObjectException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :catch_0
    move-exception p0

    .line 20
    goto :goto_0

    .line 21
    :catch_1
    move-exception p1

    .line 22
    goto :goto_1

    .line 23
    :goto_0
    invoke-virtual {v0, p0}, Lmf1;->c(Ljava/lang/Exception;)Z

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :goto_1
    invoke-static {p1}, Ldq1;->e(Landroid/os/RemoteException;)Lcom/google/android/gms/common/api/Status;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-virtual {p0, p1}, Lwp1;->a(Lcom/google/android/gms/common/api/Status;)V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :catch_2
    move-exception p0

    .line 36
    throw p0
.end method

.method public final d(Lyo1;Z)V
    .locals 3

    .line 1
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    iget-object v0, p1, Lyo1;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Ljava/util/Map;

    .line 8
    .line 9
    iget-object p0, p0, Lwp1;->c:Lmf1;

    .line 10
    .line 11
    invoke-interface {v0, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    iget-object p2, p0, Lmf1;->a:Lso2;

    .line 15
    .line 16
    new-instance v0, Ldk0;

    .line 17
    .line 18
    const/16 v1, 0x1d

    .line 19
    .line 20
    const/4 v2, 0x0

    .line 21
    invoke-direct {v0, p1, p0, v1, v2}, Ldk0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 22
    .line 23
    .line 24
    invoke-virtual {p2, v0}, Lso2;->b(Lxt0;)Lso2;

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public final f(Lcp1;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lwp1;->b:Lek0;

    .line 2
    .line 3
    iget-boolean p0, p0, Lek0;->a:Z

    .line 4
    .line 5
    return p0
.end method

.method public final g(Lcp1;)[Ly10;
    .locals 0

    .line 1
    iget-object p0, p0, Lwp1;->b:Lek0;

    .line 2
    .line 3
    iget-object p0, p0, Lek0;->c:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, [Ly10;

    .line 6
    .line 7
    return-object p0
.end method
