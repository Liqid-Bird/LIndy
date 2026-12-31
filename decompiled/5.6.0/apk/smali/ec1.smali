.class public final Lec1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final f:Ltj0;

.field public static final g:Ldc1;


# instance fields
.field public final a:Ltj0;

.field public final b:Ldc1;

.field public final c:Ltj0;

.field public final d:Ldc1;

.field public final e:Lf60;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    sget-object v0, Ltj0;->RSA_ECB_OAEPwithSHA_256andMGF1Padding:Ltj0;

    .line 2
    .line 3
    sput-object v0, Lec1;->f:Ltj0;

    .line 4
    .line 5
    sget-object v0, Ldc1;->AES_GCM_NoPadding:Ldc1;

    .line 6
    .line 7
    sput-object v0, Lec1;->g:Ldc1;

    .line 8
    .line 9
    return-void
.end method

.method public constructor <init>(Ldk0;Ljava/lang/String;Ljava/lang/String;Lf60;)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p4, p0, Lec1;->e:Lf60;

    .line 5
    .line 6
    const-string v0, "FlutterSecureSAlgorithmKey"

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Ldk0;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    const-string v1, "FlutterSecureSAlgorithmStorage"

    .line 13
    .line 14
    invoke-virtual {p1, v1}, Ldk0;->v(Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    sget-object v2, Lec1;->g:Ldc1;

    .line 19
    .line 20
    sget-object v3, Lec1;->f:Ltj0;

    .line 21
    .line 22
    if-eqz v0, :cond_1

    .line 23
    .line 24
    if-nez v1, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    invoke-static {v0}, Ltj0;->a(Ljava/lang/String;)Ltj0;

    .line 28
    .line 29
    .line 30
    move-result-object v4

    .line 31
    iput-object v4, p0, Lec1;->a:Ltj0;

    .line 32
    .line 33
    invoke-static {v1}, Ldc1;->a(Ljava/lang/String;)Ldc1;

    .line 34
    .line 35
    .line 36
    move-result-object v4

    .line 37
    iput-object v4, p0, Lec1;->b:Ldc1;

    .line 38
    .line 39
    goto :goto_1

    .line 40
    :cond_1
    :goto_0
    iput-object v3, p0, Lec1;->a:Ltj0;

    .line 41
    .line 42
    iput-object v2, p0, Lec1;->b:Ldc1;

    .line 43
    .line 44
    :goto_1
    invoke-static {p3}, Ldc1;->a(Ljava/lang/String;)Ldc1;

    .line 45
    .line 46
    .line 47
    move-result-object p3

    .line 48
    iget v4, p3, Ldc1;->minVersionCode:I

    .line 49
    .line 50
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 51
    .line 52
    if-gt v4, v5, :cond_2

    .line 53
    .line 54
    move-object v2, p3

    .line 55
    :cond_2
    iput-object v2, p0, Lec1;->d:Ldc1;

    .line 56
    .line 57
    invoke-static {p2}, Ltj0;->a(Ljava/lang/String;)Ltj0;

    .line 58
    .line 59
    .line 60
    move-result-object p2

    .line 61
    iget p3, p2, Ltj0;->minVersionCode:I

    .line 62
    .line 63
    if-gt p3, v5, :cond_3

    .line 64
    .line 65
    move-object v3, p2

    .line 66
    :cond_3
    iput-object v3, p0, Lec1;->c:Ltj0;

    .line 67
    .line 68
    if-eqz v0, :cond_4

    .line 69
    .line 70
    if-nez v1, :cond_5

    .line 71
    .line 72
    :cond_4
    iget-boolean p2, p4, Lf60;->f:Z

    .line 73
    .line 74
    if-nez p2, :cond_5

    .line 75
    .line 76
    iget-object p1, p1, Ldk0;->W:Ljava/lang/Object;

    .line 77
    .line 78
    check-cast p1, Landroid/content/SharedPreferences;

    .line 79
    .line 80
    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    .line 81
    .line 82
    .line 83
    move-result-object p1

    .line 84
    invoke-virtual {p0, p1}, Lec1;->h(Landroid/content/SharedPreferences$Editor;)V

    .line 85
    .line 86
    .line 87
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 88
    .line 89
    .line 90
    :cond_5
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lec1;->a:Ltj0;

    .line 2
    .line 3
    iget-object p0, p0, Lec1;->c:Ltj0;

    .line 4
    .line 5
    if-eq v0, p0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public final b(Landroid/content/Context;Lsj0;Ljavax/crypto/Cipher;Ldc1;)Lgc1;
    .locals 1

    .line 1
    sget-object v0, Ldc1;->AES_GCM_NoPadding:Ldc1;

    .line 2
    .line 3
    if-ne p4, v0, :cond_1

    .line 4
    .line 5
    instance-of p4, p2, Lvj0;

    .line 6
    .line 7
    iget-object p0, p0, Lec1;->e:Lf60;

    .line 8
    .line 9
    if-eqz p4, :cond_0

    .line 10
    .line 11
    new-instance p2, Lgc1;

    .line 12
    .line 13
    invoke-direct {p2, p1, p3, p0}, Lgc1;-><init>(Landroid/content/Context;Ljavax/crypto/Cipher;Lf60;)V

    .line 14
    .line 15
    .line 16
    return-object p2

    .line 17
    :cond_0
    new-instance p3, Lgc1;

    .line 18
    .line 19
    invoke-direct {p3, p1, p2, p0}, Lgc1;-><init>(Landroid/content/Context;Lsj0;Lf60;)V

    .line 20
    .line 21
    .line 22
    return-object p3

    .line 23
    :cond_1
    invoke-virtual {p4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    new-instance p0, Ljava/lang/Exception;

    .line 27
    .line 28
    invoke-virtual {p4}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    new-instance p2, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    const-string p3, "No implementation available for algorithm: "

    .line 35
    .line 36
    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-direct {p0, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p0
.end method

.method public final c(Landroid/content/Context;)Lsj0;
    .locals 1

    .line 1
    iget-object v0, p0, Lec1;->c:Ltj0;

    .line 2
    .line 3
    iget-object v0, v0, Ltj0;->keyCipher:Luj0;

    .line 4
    .line 5
    iget-object p0, p0, Lec1;->e:Lf60;

    .line 6
    .line 7
    invoke-interface {v0, p1, p0}, Luj0;->a(Landroid/content/Context;Lf60;)Lsj0;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final d(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;
    .locals 2

    .line 1
    iget-object v0, p0, Lec1;->c:Ltj0;

    .line 2
    .line 3
    iget-object v0, v0, Ltj0;->keyCipher:Luj0;

    .line 4
    .line 5
    iget-object v1, p0, Lec1;->e:Lf60;

    .line 6
    .line 7
    invoke-interface {v0, p1, v1}, Luj0;->a(Landroid/content/Context;Lf60;)Lsj0;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iget-object v1, p0, Lec1;->d:Ldc1;

    .line 12
    .line 13
    invoke-virtual {p0, p1, v0, p2, v1}, Lec1;->b(Landroid/content/Context;Lsj0;Ljavax/crypto/Cipher;Ldc1;)Lgc1;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final e(Landroid/content/Context;)Lsj0;
    .locals 1

    .line 1
    iget-object v0, p0, Lec1;->a:Ltj0;

    .line 2
    .line 3
    iget-object v0, v0, Ltj0;->keyCipher:Luj0;

    .line 4
    .line 5
    iget-object p0, p0, Lec1;->e:Lf60;

    .line 6
    .line 7
    invoke-interface {v0, p1, p0}, Luj0;->a(Landroid/content/Context;Lf60;)Lsj0;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0
.end method

.method public final f(Landroid/content/Context;Ljavax/crypto/Cipher;)Lgc1;
    .locals 2

    .line 1
    iget-object v0, p0, Lec1;->a:Ltj0;

    .line 2
    .line 3
    iget-object v0, v0, Ltj0;->keyCipher:Luj0;

    .line 4
    .line 5
    iget-object v1, p0, Lec1;->e:Lf60;

    .line 6
    .line 7
    invoke-interface {v0, p1, v1}, Luj0;->a(Landroid/content/Context;Lf60;)Lsj0;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iget-object v1, p0, Lec1;->b:Ldc1;

    .line 12
    .line 13
    invoke-virtual {p0, p1, v0, p2, v1}, Lec1;->b(Landroid/content/Context;Lsj0;Ljavax/crypto/Cipher;Ldc1;)Lgc1;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final g()Z
    .locals 2

    .line 1
    iget-object v0, p0, Lec1;->a:Ltj0;

    .line 2
    .line 3
    iget-object v1, p0, Lec1;->c:Ltj0;

    .line 4
    .line 5
    if-ne v0, v1, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lec1;->b:Ldc1;

    .line 8
    .line 9
    iget-object p0, p0, Lec1;->d:Ldc1;

    .line 10
    .line 11
    if-eq v0, p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public final h(Landroid/content/SharedPreferences$Editor;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lec1;->c:Ltj0;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "FlutterSecureSAlgorithmKey"

    .line 8
    .line 9
    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 10
    .line 11
    .line 12
    iget-object p0, p0, Lec1;->d:Ldc1;

    .line 13
    .line 14
    invoke-virtual {p0}, Ljava/lang/Enum;->name()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    const-string v0, "FlutterSecureSAlgorithmStorage"

    .line 19
    .line 20
    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 21
    .line 22
    .line 23
    return-void
.end method
