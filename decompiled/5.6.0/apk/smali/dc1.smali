.class public final enum Ldc1;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $VALUES:[Ldc1;

.field public static final enum AES_GCM_NoPadding:Ldc1;


# instance fields
.field final minVersionCode:I

.field final storageCipher:Lfc1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ldc1;

    .line 2
    .line 3
    invoke-direct {v0}, Ldc1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ldc1;->AES_GCM_NoPadding:Ldc1;

    .line 7
    .line 8
    filled-new-array {v0}, [Ldc1;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    sput-object v0, Ldc1;->$VALUES:[Ldc1;

    .line 13
    .line 14
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    const-string v0, "AES_GCM_NoPadding"

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 5
    .line 6
    .line 7
    const/16 v0, 0x17

    .line 8
    .line 9
    iput v0, p0, Ldc1;->minVersionCode:I

    .line 10
    .line 11
    return-void
.end method

.method public static a(Ljava/lang/String;)Ldc1;
    .locals 1

    .line 1
    const-string v0, "AES_GCM_NoPadding_BIOMETRIC"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    sget-object p0, Ldc1;->AES_GCM_NoPadding:Ldc1;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const-string v0, "AES_CBC_PKCS7Padding"

    .line 13
    .line 14
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 15
    .line 16
    .line 17
    move-result v0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    sget-object p0, Ldc1;->AES_GCM_NoPadding:Ldc1;

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_1
    invoke-static {p0}, Ldc1;->valueOf(Ljava/lang/String;)Ldc1;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ldc1;
    .locals 1

    .line 1
    const-class v0, Ldc1;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ldc1;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Ldc1;
    .locals 1

    .line 1
    sget-object v0, Ldc1;->$VALUES:[Ldc1;

    .line 2
    .line 3
    invoke-virtual {v0}, [Ldc1;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Ldc1;

    .line 8
    .line 9
    return-object v0
.end method
