.class public final Lnq1;
.super Lgc0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final l:Lao;

.field public static final m:Lao;


# instance fields
.field public final k:Ljava/lang/String;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lmo2;

    .line 2
    .line 3
    const/16 v1, 0x12

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lmo2;-><init>(I)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Lth0;

    .line 9
    .line 10
    const/16 v2, 0x9

    .line 11
    .line 12
    invoke-direct {v1, v2}, Lth0;-><init>(I)V

    .line 13
    .line 14
    .line 15
    new-instance v2, Lao;

    .line 16
    .line 17
    const-string v3, "Auth.Api.Identity.Authorization.API"

    .line 18
    .line 19
    invoke-direct {v2, v3, v1, v0}, Lao;-><init>(Ljava/lang/String;Lth0;Lmo2;)V

    .line 20
    .line 21
    .line 22
    sput-object v2, Lnq1;->l:Lao;

    .line 23
    .line 24
    new-instance v0, Lmo2;

    .line 25
    .line 26
    const/16 v1, 0x12

    .line 27
    .line 28
    invoke-direct {v0, v1}, Lmo2;-><init>(I)V

    .line 29
    .line 30
    .line 31
    new-instance v1, Lth0;

    .line 32
    .line 33
    const/4 v2, 0x7

    .line 34
    invoke-direct {v1, v2}, Lth0;-><init>(I)V

    .line 35
    .line 36
    .line 37
    new-instance v2, Lao;

    .line 38
    .line 39
    const-string v3, "Auth.Api.Identity.SignIn.API"

    .line 40
    .line 41
    invoke-direct {v2, v3, v1, v0}, Lao;-><init>(Ljava/lang/String;Lth0;Lmo2;)V

    .line 42
    .line 43
    .line 44
    sput-object v2, Lnq1;->m:Lao;

    .line 45
    .line 46
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lmq1;)V
    .locals 2

    .line 1
    sget-object v0, Lnq1;->l:Lao;

    .line 2
    .line 3
    sget-object v1, Lfc0;->c:Lfc0;

    .line 4
    .line 5
    invoke-direct {p0, p1, v0, p2, v1}, Lgc0;-><init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Lsq1;->a()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    iput-object p1, p0, Lnq1;->k:Ljava/lang/String;

    .line 13
    .line 14
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lqr1;)V
    .locals 2

    .line 15
    sget-object v0, Lnq1;->m:Lao;

    sget-object v1, Lfc0;->c:Lfc0;

    invoke-direct {p0, p1, v0, p2, v1}, Lgc0;-><init>(Landroid/content/Context;Lao;Lq3;Lfc0;)V

    .line 16
    invoke-static {}, Lsq1;->a()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lnq1;->k:Ljava/lang/String;

    return-void
.end method

.method public static d(Landroid/content/Intent;)Lj6;
    .locals 4

    .line 1
    sget-object v0, Lcom/google/android/gms/common/api/Status;->b0:Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    if-eqz p0, :cond_5

    .line 4
    .line 5
    sget-object v1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 6
    .line 7
    const-string v2, "status"

    .line 8
    .line 9
    invoke-virtual {p0, v2}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    const/4 v3, 0x0

    .line 14
    if-nez v2, :cond_0

    .line 15
    .line 16
    move-object v1, v3

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-static {v2, v1}, Lyg2;->a([BLandroid/os/Parcelable$Creator;)Ls31;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    :goto_0
    check-cast v1, Lcom/google/android/gms/common/api/Status;

    .line 23
    .line 24
    if-eqz v1, :cond_4

    .line 25
    .line 26
    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->b()Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-eqz v2, :cond_3

    .line 31
    .line 32
    sget-object v1, Lj6;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 33
    .line 34
    const-string v2, "authorization_result"

    .line 35
    .line 36
    invoke-virtual {p0, v2}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    if-nez p0, :cond_1

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_1
    invoke-static {p0, v1}, Lyg2;->a([BLandroid/os/Parcelable$Creator;)Ls31;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    :goto_1
    check-cast v3, Lj6;

    .line 48
    .line 49
    if-eqz v3, :cond_2

    .line 50
    .line 51
    return-object v3

    .line 52
    :cond_2
    new-instance p0, Lv3;

    .line 53
    .line 54
    invoke-direct {p0, v0}, Lv3;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 55
    .line 56
    .line 57
    throw p0

    .line 58
    :cond_3
    new-instance p0, Lv3;

    .line 59
    .line 60
    invoke-direct {p0, v1}, Lv3;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 61
    .line 62
    .line 63
    throw p0

    .line 64
    :cond_4
    new-instance p0, Lv3;

    .line 65
    .line 66
    sget-object v0, Lcom/google/android/gms/common/api/Status;->d0:Lcom/google/android/gms/common/api/Status;

    .line 67
    .line 68
    invoke-direct {p0, v0}, Lv3;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 69
    .line 70
    .line 71
    throw p0

    .line 72
    :cond_5
    new-instance p0, Lv3;

    .line 73
    .line 74
    invoke-direct {p0, v0}, Lv3;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 75
    .line 76
    .line 77
    throw p0
.end method

.method public static e(Landroid/content/Intent;)Ls91;
    .locals 4

    .line 1
    sget-object v0, Lcom/google/android/gms/common/api/Status;->b0:Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    if-eqz p0, :cond_5

    .line 4
    .line 5
    sget-object v1, Lcom/google/android/gms/common/api/Status;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 6
    .line 7
    const-string v2, "status"

    .line 8
    .line 9
    invoke-virtual {p0, v2}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    const/4 v3, 0x0

    .line 14
    if-nez v2, :cond_0

    .line 15
    .line 16
    move-object v1, v3

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-static {v2, v1}, Lyg2;->a([BLandroid/os/Parcelable$Creator;)Ls31;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    :goto_0
    check-cast v1, Lcom/google/android/gms/common/api/Status;

    .line 23
    .line 24
    if-eqz v1, :cond_4

    .line 25
    .line 26
    invoke-virtual {v1}, Lcom/google/android/gms/common/api/Status;->b()Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-eqz v2, :cond_3

    .line 31
    .line 32
    sget-object v1, Ls91;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 33
    .line 34
    const-string v2, "sign_in_credential"

    .line 35
    .line 36
    invoke-virtual {p0, v2}, Landroid/content/Intent;->getByteArrayExtra(Ljava/lang/String;)[B

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    if-nez p0, :cond_1

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_1
    invoke-static {p0, v1}, Lyg2;->a([BLandroid/os/Parcelable$Creator;)Ls31;

    .line 44
    .line 45
    .line 46
    move-result-object v3

    .line 47
    :goto_1
    check-cast v3, Ls91;

    .line 48
    .line 49
    if-eqz v3, :cond_2

    .line 50
    .line 51
    return-object v3

    .line 52
    :cond_2
    new-instance p0, Lv3;

    .line 53
    .line 54
    invoke-direct {p0, v0}, Lv3;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 55
    .line 56
    .line 57
    throw p0

    .line 58
    :cond_3
    new-instance p0, Lv3;

    .line 59
    .line 60
    invoke-direct {p0, v1}, Lv3;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 61
    .line 62
    .line 63
    throw p0

    .line 64
    :cond_4
    new-instance p0, Lv3;

    .line 65
    .line 66
    sget-object v0, Lcom/google/android/gms/common/api/Status;->d0:Lcom/google/android/gms/common/api/Status;

    .line 67
    .line 68
    invoke-direct {p0, v0}, Lv3;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 69
    .line 70
    .line 71
    throw p0

    .line 72
    :cond_5
    new-instance p0, Lv3;

    .line 73
    .line 74
    invoke-direct {p0, v0}, Lv3;-><init>(Lcom/google/android/gms/common/api/Status;)V

    .line 75
    .line 76
    .line 77
    throw p0
.end method


# virtual methods
.method public c(Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;)Lso2;
    .locals 12

    .line 1
    invoke-static {p1}, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->b(Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;)Li6;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;

    .line 6
    .line 7
    iget-object v1, p1, Li6;->a:Ljava/util/List;

    .line 8
    .line 9
    iget-object v2, p1, Li6;->b:Ljava/lang/String;

    .line 10
    .line 11
    iget-boolean v3, p1, Li6;->c:Z

    .line 12
    .line 13
    iget-boolean v4, p1, Li6;->d:Z

    .line 14
    .line 15
    iget-object v5, p1, Li6;->e:Landroid/accounts/Account;

    .line 16
    .line 17
    iget-object v6, p1, Li6;->f:Ljava/lang/String;

    .line 18
    .line 19
    iget-boolean v8, p1, Li6;->g:Z

    .line 20
    .line 21
    iget-object v9, p1, Li6;->h:Landroid/os/Bundle;

    .line 22
    .line 23
    iget-boolean v10, p1, Li6;->i:Z

    .line 24
    .line 25
    iget v11, p1, Li6;->j:I

    .line 26
    .line 27
    iget-object v7, p0, Lnq1;->k:Ljava/lang/String;

    .line 28
    .line 29
    invoke-direct/range {v0 .. v11}, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;-><init>(Ljava/util/List;Ljava/lang/String;ZZLandroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Bundle;ZI)V

    .line 30
    .line 31
    .line 32
    invoke-static {}, Lek0;->b()Lek0;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    sget-object v1, Lnu1;->b:Ly10;

    .line 37
    .line 38
    filled-new-array {v1}, [Ly10;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    iput-object v1, p1, Lek0;->d:Ljava/lang/Object;

    .line 43
    .line 44
    new-instance v1, Lyo1;

    .line 45
    .line 46
    const/4 v2, 0x4

    .line 47
    invoke-direct {v1, v2, p0, v0}, Lyo1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    iput-object v1, p1, Lek0;->c:Ljava/lang/Object;

    .line 51
    .line 52
    const/4 v0, 0x0

    .line 53
    iput-boolean v0, p1, Lek0;->a:Z

    .line 54
    .line 55
    const/16 v1, 0x5fe

    .line 56
    .line 57
    iput v1, p1, Lek0;->b:I

    .line 58
    .line 59
    invoke-virtual {p1}, Lek0;->a()Lek0;

    .line 60
    .line 61
    .line 62
    move-result-object p1

    .line 63
    invoke-virtual {p0, v0, p1}, Lgc0;->b(ILek0;)Lso2;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    return-object p0
.end method
