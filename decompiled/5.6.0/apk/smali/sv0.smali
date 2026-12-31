.class public final enum Lsv0;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $VALUES:[Lsv0;

.field public static final enum EDGE_TO_EDGE:Lsv0;

.field public static final enum IMMERSIVE:Lsv0;

.field public static final enum IMMERSIVE_STICKY:Lsv0;

.field public static final enum LEAN_BACK:Lsv0;


# instance fields
.field private encodedName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lsv0;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "SystemUiMode.leanBack"

    .line 5
    .line 6
    const-string v3, "LEAN_BACK"

    .line 7
    .line 8
    invoke-direct {v0, v3, v2, v1}, Lsv0;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lsv0;->LEAN_BACK:Lsv0;

    .line 12
    .line 13
    new-instance v1, Lsv0;

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    const-string v3, "SystemUiMode.immersive"

    .line 17
    .line 18
    const-string v4, "IMMERSIVE"

    .line 19
    .line 20
    invoke-direct {v1, v4, v3, v2}, Lsv0;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 21
    .line 22
    .line 23
    sput-object v1, Lsv0;->IMMERSIVE:Lsv0;

    .line 24
    .line 25
    new-instance v2, Lsv0;

    .line 26
    .line 27
    const/4 v3, 0x2

    .line 28
    const-string v4, "SystemUiMode.immersiveSticky"

    .line 29
    .line 30
    const-string v5, "IMMERSIVE_STICKY"

    .line 31
    .line 32
    invoke-direct {v2, v5, v4, v3}, Lsv0;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 33
    .line 34
    .line 35
    sput-object v2, Lsv0;->IMMERSIVE_STICKY:Lsv0;

    .line 36
    .line 37
    new-instance v3, Lsv0;

    .line 38
    .line 39
    const/4 v4, 0x3

    .line 40
    const-string v5, "SystemUiMode.edgeToEdge"

    .line 41
    .line 42
    const-string v6, "EDGE_TO_EDGE"

    .line 43
    .line 44
    invoke-direct {v3, v6, v5, v4}, Lsv0;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    .line 45
    .line 46
    .line 47
    sput-object v3, Lsv0;->EDGE_TO_EDGE:Lsv0;

    .line 48
    .line 49
    filled-new-array {v0, v1, v2, v3}, [Lsv0;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    sput-object v0, Lsv0;->$VALUES:[Lsv0;

    .line 54
    .line 55
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lsv0;->encodedName:Ljava/lang/String;

    .line 5
    .line 6
    return-void
.end method

.method public static a(Ljava/lang/String;)Lsv0;
    .locals 5

    .line 1
    invoke-static {}, Lsv0;->values()[Lsv0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    array-length v1, v0

    .line 6
    const/4 v2, 0x0

    .line 7
    :goto_0
    if-ge v2, v1, :cond_1

    .line 8
    .line 9
    aget-object v3, v0, v2

    .line 10
    .line 11
    iget-object v4, v3, Lsv0;->encodedName:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v4

    .line 17
    if-eqz v4, :cond_0

    .line 18
    .line 19
    return-object v3

    .line 20
    :cond_0
    add-int/lit8 v2, v2, 0x1

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_1
    new-instance v0, Ljava/lang/NoSuchFieldException;

    .line 24
    .line 25
    const-string v1, "No such SystemUiMode: "

    .line 26
    .line 27
    invoke-static {v1, p0}, Lgp;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-direct {v0, p0}, Ljava/lang/NoSuchFieldException;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    throw v0
.end method

.method public static valueOf(Ljava/lang/String;)Lsv0;
    .locals 1

    .line 1
    const-class v0, Lsv0;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lsv0;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lsv0;
    .locals 1

    .line 1
    sget-object v0, Lsv0;->$VALUES:[Lsv0;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lsv0;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lsv0;

    .line 8
    .line 9
    return-object v0
.end method
