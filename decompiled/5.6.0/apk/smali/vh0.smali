.class public final Lvh0;
.super Lgc0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lrf1;


# static fields
.field public static final k:Lao;

.field public static final l:Lao;

.field public static final m:Lao;

.field public static final n:Lao;

.field public static o:I = 0x1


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
    const/4 v2, 0x0

    .line 11
    invoke-direct {v1, v2}, Lth0;-><init>(I)V

    .line 12
    .line 13
    .line 14
    new-instance v2, Lao;

    .line 15
    .line 16
    const-string v3, "IdentityCredentials.API"

    .line 17
    .line 18
    invoke-direct {v2, v3, v1, v0}, Lao;-><init>(Ljava/lang/String;Lth0;Lmo2;)V

    .line 19
    .line 20
    .line 21
    sput-object v2, Lvh0;->k:Lao;

    .line 22
    .line 23
    new-instance v0, Lmo2;

    .line 24
    .line 25
    const/16 v1, 0x12

    .line 26
    .line 27
    invoke-direct {v0, v1}, Lmo2;-><init>(I)V

    .line 28
    .line 29
    .line 30
    new-instance v1, Lth0;

    .line 31
    .line 32
    const/4 v2, 0x1

    .line 33
    invoke-direct {v1, v2}, Lth0;-><init>(I)V

    .line 34
    .line 35
    .line 36
    new-instance v2, Lao;

    .line 37
    .line 38
    const-string v3, "RestoreCredential.API"

    .line 39
    .line 40
    invoke-direct {v2, v3, v1, v0}, Lao;-><init>(Ljava/lang/String;Lth0;Lmo2;)V

    .line 41
    .line 42
    .line 43
    sput-object v2, Lvh0;->l:Lao;

    .line 44
    .line 45
    new-instance v0, Lmo2;

    .line 46
    .line 47
    const/16 v1, 0x12

    .line 48
    .line 49
    invoke-direct {v0, v1}, Lmo2;-><init>(I)V

    .line 50
    .line 51
    .line 52
    new-instance v1, Lth0;

    .line 53
    .line 54
    const/4 v2, 0x4

    .line 55
    invoke-direct {v1, v2}, Lth0;-><init>(I)V

    .line 56
    .line 57
    .line 58
    new-instance v2, Lao;

    .line 59
    .line 60
    const-string v3, "ClientTelemetry.API"

    .line 61
    .line 62
    invoke-direct {v2, v3, v1, v0}, Lao;-><init>(Ljava/lang/String;Lth0;Lmo2;)V

    .line 63
    .line 64
    .line 65
    sput-object v2, Lvh0;->m:Lao;

    .line 66
    .line 67
    new-instance v0, Lmo2;

    .line 68
    .line 69
    const/16 v1, 0x12

    .line 70
    .line 71
    invoke-direct {v0, v1}, Lmo2;-><init>(I)V

    .line 72
    .line 73
    .line 74
    new-instance v1, Lth0;

    .line 75
    .line 76
    const/4 v2, 0x5

    .line 77
    invoke-direct {v1, v2}, Lth0;-><init>(I)V

    .line 78
    .line 79
    .line 80
    new-instance v2, Lao;

    .line 81
    .line 82
    const-string v3, "ModuleInstall.API"

    .line 83
    .line 84
    invoke-direct {v2, v3, v1, v0}, Lao;-><init>(Ljava/lang/String;Lth0;Lmo2;)V

    .line 85
    .line 86
    .line 87
    sput-object v2, Lvh0;->n:Lao;

    .line 88
    .line 89
    return-void
.end method


# virtual methods
.method public varargs c([Lfu0;)Lso2;
    .locals 6

    .line 1
    array-length v0, p1

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x1

    .line 4
    if-lez v0, :cond_0

    .line 5
    .line 6
    move v3, v2

    .line 7
    goto :goto_0

    .line 8
    :cond_0
    move v3, v1

    .line 9
    :goto_0
    const-string v4, "Please provide at least one OptionalModuleApi."

    .line 10
    .line 11
    invoke-static {v4, v3}, Lkg2;->a(Ljava/lang/String;Z)V

    .line 12
    .line 13
    .line 14
    move v3, v1

    .line 15
    :goto_1
    if-ge v3, v0, :cond_1

    .line 16
    .line 17
    aget-object v4, p1, v3

    .line 18
    .line 19
    const-string v5, "Requested API must not be null."

    .line 20
    .line 21
    invoke-static {v5, v4}, Lkg2;->g(Ljava/lang/String;Ljava/lang/Object;)V

    .line 22
    .line 23
    .line 24
    add-int/lit8 v3, v3, 0x1

    .line 25
    .line 26
    goto :goto_1

    .line 27
    :cond_1
    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    invoke-static {p1, v1}, Lw3;->b(Ljava/util/List;Z)Lw3;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    iget-object v0, p1, Lw3;->V:Ljava/util/List;

    .line 36
    .line 37
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-eqz v0, :cond_2

    .line 42
    .line 43
    new-instance p0, Lpr0;

    .line 44
    .line 45
    invoke-direct {p0, v1, v2}, Lpr0;-><init>(IZ)V

    .line 46
    .line 47
    .line 48
    invoke-static {p0}, Lkh2;->c(Ljava/lang/Object;)Lso2;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    return-object p0

    .line 53
    :cond_2
    invoke-static {}, Lek0;->b()Lek0;

    .line 54
    .line 55
    .line 56
    move-result-object v0

    .line 57
    sget-object v2, Lmu1;->a:Ly10;

    .line 58
    .line 59
    filled-new-array {v2}, [Ly10;

    .line 60
    .line 61
    .line 62
    move-result-object v2

    .line 63
    iput-object v2, v0, Lek0;->d:Ljava/lang/Object;

    .line 64
    .line 65
    const/16 v2, 0x6aa5

    .line 66
    .line 67
    iput v2, v0, Lek0;->b:I

    .line 68
    .line 69
    iput-boolean v1, v0, Lek0;->a:Z

    .line 70
    .line 71
    new-instance v2, Lmr1;

    .line 72
    .line 73
    invoke-direct {v2, p0, p1}, Lmr1;-><init>(Lvh0;Lw3;)V

    .line 74
    .line 75
    .line 76
    iput-object v2, v0, Lek0;->c:Ljava/lang/Object;

    .line 77
    .line 78
    invoke-virtual {v0}, Lek0;->a()Lek0;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-virtual {p0, v1, p1}, Lgc0;->b(ILek0;)Lso2;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    return-object p0
.end method

.method public d(Lcom/google/android/gms/identitycredentials/GetCredentialRequest;)Lso2;
    .locals 3

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-static {}, Lek0;->b()Lek0;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    sget-object v1, Lru1;->a:Ly10;

    .line 9
    .line 10
    filled-new-array {v1}, [Ly10;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    iput-object v1, v0, Lek0;->d:Ljava/lang/Object;

    .line 15
    .line 16
    new-instance v1, Lte1;

    .line 17
    .line 18
    const/4 v2, 0x7

    .line 19
    invoke-direct {v1, v2, p1}, Lte1;-><init>(ILjava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    iput-object v1, v0, Lek0;->c:Ljava/lang/Object;

    .line 23
    .line 24
    const/16 p1, 0x7fbd

    .line 25
    .line 26
    iput p1, v0, Lek0;->b:I

    .line 27
    .line 28
    invoke-virtual {v0}, Lek0;->a()Lek0;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    const/4 v0, 0x0

    .line 33
    invoke-virtual {p0, v0, p1}, Lgc0;->b(ILek0;)Lso2;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 38
    .line 39
    .line 40
    return-object p0
.end method

.method public e(Lqf1;)Lso2;
    .locals 2

    .line 1
    invoke-static {}, Lek0;->b()Lek0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget-object v1, Llu1;->a:Ly10;

    .line 6
    .line 7
    filled-new-array {v1}, [Ly10;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    iput-object v1, v0, Lek0;->d:Ljava/lang/Object;

    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    iput-boolean v1, v0, Lek0;->a:Z

    .line 15
    .line 16
    new-instance v1, Luh1;

    .line 17
    .line 18
    invoke-direct {v1, p1}, Luh1;-><init>(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    iput-object v1, v0, Lek0;->c:Ljava/lang/Object;

    .line 22
    .line 23
    invoke-virtual {v0}, Lek0;->a()Lek0;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    const/4 v0, 0x2

    .line 28
    invoke-virtual {p0, v0, p1}, Lgc0;->b(ILek0;)Lso2;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    return-object p0
.end method

.method public declared-synchronized f()I
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    sget v0, Lvh0;->o:I

    .line 3
    .line 4
    const/4 v1, 0x1

    .line 5
    if-ne v0, v1, :cond_2

    .line 6
    .line 7
    iget-object v0, p0, Lgc0;->a:Landroid/content/Context;

    .line 8
    .line 9
    sget-object v1, Lhc0;->d:Lhc0;

    .line 10
    .line 11
    const v2, 0xbdfcb8

    .line 12
    .line 13
    .line 14
    invoke-virtual {v1, v0, v2}, Lic0;->b(Landroid/content/Context;I)I

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-nez v2, :cond_0

    .line 19
    .line 20
    const/4 v0, 0x4

    .line 21
    sput v0, Lvh0;->o:I

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catchall_0
    move-exception v0

    .line 25
    goto :goto_1

    .line 26
    :cond_0
    const/4 v3, 0x0

    .line 27
    invoke-virtual {v1, v0, v3, v2}, Lic0;->a(Landroid/content/Context;Ljava/lang/String;I)Landroid/content/Intent;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    if-nez v1, :cond_1

    .line 32
    .line 33
    const-string v1, "com.google.android.gms.auth.api.fallback"

    .line 34
    .line 35
    invoke-static {v0, v1}, Lmy;->a(Landroid/content/Context;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-eqz v0, :cond_1

    .line 40
    .line 41
    const/4 v0, 0x3

    .line 42
    sput v0, Lvh0;->o:I

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_1
    const/4 v0, 0x2

    .line 46
    sput v0, Lvh0;->o:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    .line 48
    :cond_2
    :goto_0
    monitor-exit p0

    .line 49
    return v0

    .line 50
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 51
    throw v0
.end method
