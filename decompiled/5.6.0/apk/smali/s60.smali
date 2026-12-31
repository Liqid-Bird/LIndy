.class public final enum Ls60;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $VALUES:[Ls60;

.field public static final enum BOTH:Ls60;

.field public static final enum LEFT:Ls60;

.field public static final enum NONE:Ls60;

.field public static final enum RIGHT:Ls60;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Ls60;

    .line 2
    .line 3
    const-string v1, "NONE"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Ls60;->NONE:Ls60;

    .line 10
    .line 11
    new-instance v1, Ls60;

    .line 12
    .line 13
    const-string v2, "LEFT"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Ls60;->LEFT:Ls60;

    .line 20
    .line 21
    new-instance v2, Ls60;

    .line 22
    .line 23
    const-string v3, "RIGHT"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Ls60;->RIGHT:Ls60;

    .line 30
    .line 31
    new-instance v3, Ls60;

    .line 32
    .line 33
    const-string v4, "BOTH"

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Ls60;->BOTH:Ls60;

    .line 40
    .line 41
    filled-new-array {v0, v1, v2, v3}, [Ls60;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    sput-object v0, Ls60;->$VALUES:[Ls60;

    .line 46
    .line 47
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ls60;
    .locals 1

    .line 1
    const-class v0, Ls60;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ls60;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Ls60;
    .locals 1

    .line 1
    sget-object v0, Ls60;->$VALUES:[Ls60;

    .line 2
    .line 3
    invoke-virtual {v0}, [Ls60;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Ls60;

    .line 8
    .line 9
    return-object v0
.end method
