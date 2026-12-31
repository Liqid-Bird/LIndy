.class public final enum Ltj0;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $VALUES:[Ltj0;

.field public static final enum AES_GCM_NoPadding:Ltj0;

.field public static final enum RSA_ECB_OAEPwithSHA_256andMGF1Padding:Ltj0;


# instance fields
.field final keyCipher:Luj0;

.field final minVersionCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Ltj0;

    .line 2
    .line 3
    new-instance v1, Lb5;

    .line 4
    .line 5
    const/16 v2, 0x13

    .line 6
    .line 7
    invoke-direct {v1, v2}, Lb5;-><init>(I)V

    .line 8
    .line 9
    .line 10
    const-string v2, "RSA_ECB_OAEPwithSHA_256andMGF1Padding"

    .line 11
    .line 12
    const/4 v3, 0x0

    .line 13
    invoke-direct {v0, v2, v3, v1}, Ltj0;-><init>(Ljava/lang/String;ILuj0;)V

    .line 14
    .line 15
    .line 16
    sput-object v0, Ltj0;->RSA_ECB_OAEPwithSHA_256andMGF1Padding:Ltj0;

    .line 17
    .line 18
    new-instance v1, Ltj0;

    .line 19
    .line 20
    new-instance v2, Lb5;

    .line 21
    .line 22
    const/16 v3, 0x14

    .line 23
    .line 24
    invoke-direct {v2, v3}, Lb5;-><init>(I)V

    .line 25
    .line 26
    .line 27
    const-string v3, "AES_GCM_NoPadding"

    .line 28
    .line 29
    const/4 v4, 0x1

    .line 30
    invoke-direct {v1, v3, v4, v2}, Ltj0;-><init>(Ljava/lang/String;ILuj0;)V

    .line 31
    .line 32
    .line 33
    sput-object v1, Ltj0;->AES_GCM_NoPadding:Ltj0;

    .line 34
    .line 35
    filled-new-array {v0, v1}, [Ltj0;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    sput-object v0, Ltj0;->$VALUES:[Ltj0;

    .line 40
    .line 41
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILuj0;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Ltj0;->keyCipher:Luj0;

    .line 5
    .line 6
    const/16 p1, 0x17

    .line 7
    .line 8
    iput p1, p0, Ltj0;->minVersionCode:I

    .line 9
    .line 10
    return-void
.end method

.method public static a(Ljava/lang/String;)Ltj0;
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
    sget-object p0, Ltj0;->AES_GCM_NoPadding:Ltj0;

    .line 10
    .line 11
    return-object p0

    .line 12
    :cond_0
    const-string v0, "RSA_ECB_PKCS1Padding"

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
    sget-object p0, Ltj0;->RSA_ECB_OAEPwithSHA_256andMGF1Padding:Ltj0;

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_1
    invoke-static {p0}, Ltj0;->valueOf(Ljava/lang/String;)Ltj0;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Ltj0;
    .locals 1

    .line 1
    const-class v0, Ltj0;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ltj0;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Ltj0;
    .locals 1

    .line 1
    sget-object v0, Ltj0;->$VALUES:[Ltj0;

    .line 2
    .line 3
    invoke-virtual {v0}, [Ltj0;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Ltj0;

    .line 8
    .line 9
    return-object v0
.end method
