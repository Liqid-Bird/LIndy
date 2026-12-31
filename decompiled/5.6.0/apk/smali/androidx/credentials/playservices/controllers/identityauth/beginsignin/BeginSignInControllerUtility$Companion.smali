.class public final Landroidx/credentials/playservices/controllers/identityauth/beginsignin/BeginSignInControllerUtility$Companion;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/credentials/playservices/controllers/identityauth/beginsignin/BeginSignInControllerUtility;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Luu;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/BeginSignInControllerUtility$Companion;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private final convertToGoogleIdTokenOption(Lvb0;)Lm9;
    .locals 1

    .line 1
    invoke-static {}, Lm9;->b()Ll9;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    iget-boolean v0, p1, Lvb0;->f:Z

    .line 6
    .line 7
    iput-boolean v0, p0, Ll9;->b:Z

    .line 8
    .line 9
    iget-object v0, p1, Lvb0;->e:Ljava/lang/String;

    .line 10
    .line 11
    iput-object v0, p0, Ll9;->d:Ljava/lang/Object;

    .line 12
    .line 13
    iget-object p1, p1, Lvb0;->d:Ljava/lang/String;

    .line 14
    .line 15
    invoke-static {p1}, Lkg2;->d(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    iput-object p1, p0, Ll9;->c:Ljava/lang/Object;

    .line 19
    .line 20
    const/4 p1, 0x1

    .line 21
    iput-boolean p1, p0, Ll9;->a:Z

    .line 22
    .line 23
    invoke-virtual {p0}, Ll9;->a()Lm9;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0
.end method

.method private final determineDeviceGMSVersionCode(Landroid/content/Context;)J
    .locals 1

    .line 1
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    const-string p1, "com.google.android.gms"

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iget p0, p0, Landroid/content/pm/PackageInfo;->versionCode:I

    .line 16
    .line 17
    int-to-long p0, p0

    .line 18
    return-wide p0
.end method

.method private final needsBackwardsCompatibleRequest(J)Z
    .locals 2

    .line 1
    const-wide/32 v0, 0xdd13758

    .line 2
    .line 3
    .line 4
    cmp-long p0, p1, v0

    .line 5
    .line 6
    if-ltz p0, :cond_0

    .line 7
    .line 8
    const/4 p0, 0x0

    .line 9
    return p0

    .line 10
    :cond_0
    const/4 p0, 0x1

    .line 11
    return p0
.end method


# virtual methods
.method public final constructBeginSignInRequest$credentials_play_services_auth(Llb0;Landroid/content/Context;)Lq9;
    .locals 9

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    new-instance v1, Lp9;

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    invoke-direct {v1, v0}, Lp9;-><init>(Z)V

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lm9;->b()Ll9;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    iput-boolean v0, v2, Ll9;->a:Z

    .line 18
    .line 19
    invoke-virtual {v2}, Ll9;->a()Lm9;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    new-instance v6, Lo9;

    .line 24
    .line 25
    const/4 v3, 0x0

    .line 26
    invoke-direct {v6, v0, v3, v3}, Lo9;-><init>(Z[BLjava/lang/String;)V

    .line 27
    .line 28
    .line 29
    new-instance v7, Ln9;

    .line 30
    .line 31
    invoke-direct {v7, v3, v0}, Ln9;-><init>(Ljava/lang/String;Z)V

    .line 32
    .line 33
    .line 34
    invoke-direct {p0, p2}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/BeginSignInControllerUtility$Companion;->determineDeviceGMSVersionCode(Landroid/content/Context;)J

    .line 35
    .line 36
    .line 37
    iget-object p1, p1, Llb0;->a:Ljava/util/List;

    .line 38
    .line 39
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 40
    .line 41
    .line 42
    move-result-object p1

    .line 43
    :cond_0
    move v4, v0

    .line 44
    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 45
    .line 46
    .line 47
    move-result p2

    .line 48
    if-eqz p2, :cond_3

    .line 49
    .line 50
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    check-cast p2, Lmr;

    .line 55
    .line 56
    instance-of v3, p2, Lvb0;

    .line 57
    .line 58
    if-eqz v3, :cond_1

    .line 59
    .line 60
    check-cast p2, Lvb0;

    .line 61
    .line 62
    invoke-direct {p0, p2}, Landroidx/credentials/playservices/controllers/identityauth/beginsignin/BeginSignInControllerUtility$Companion;->convertToGoogleIdTokenOption(Lvb0;)Lm9;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    invoke-static {v2}, Lkg2;->f(Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    if-nez v4, :cond_2

    .line 70
    .line 71
    iget-boolean p2, p2, Lvb0;->g:Z

    .line 72
    .line 73
    if-eqz p2, :cond_0

    .line 74
    .line 75
    :cond_2
    const/4 p2, 0x1

    .line 76
    move v4, p2

    .line 77
    goto :goto_0

    .line 78
    :cond_3
    new-instance v0, Lq9;

    .line 79
    .line 80
    const/4 v3, 0x0

    .line 81
    const/4 v5, 0x0

    .line 82
    const/4 v8, 0x0

    .line 83
    invoke-direct/range {v0 .. v8}, Lq9;-><init>(Lp9;Lm9;Ljava/lang/String;ZILo9;Ln9;Z)V

    .line 84
    .line 85
    .line 86
    return-object v0
.end method
