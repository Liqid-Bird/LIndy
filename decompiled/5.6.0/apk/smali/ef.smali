.class public final enum Lef;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $ENTRIES:Luz;

.field private static final synthetic $VALUES:[Lef;

.field public static final enum AT_LEAST:Lef;

.field public static final enum EXACT:Lef;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lef;

    .line 2
    .line 3
    const-string v1, "AT_LEAST"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lef;->AT_LEAST:Lef;

    .line 10
    .line 11
    new-instance v1, Lef;

    .line 12
    .line 13
    const-string v2, "EXACT"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lef;->EXACT:Lef;

    .line 20
    .line 21
    filled-new-array {v0, v1}, [Lef;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    sput-object v0, Lef;->$VALUES:[Lef;

    .line 26
    .line 27
    new-instance v1, Lvz;

    .line 28
    .line 29
    invoke-direct {v1, v0}, Lvz;-><init>([Ljava/lang/Enum;)V

    .line 30
    .line 31
    .line 32
    sput-object v1, Lef;->$ENTRIES:Luz;

    .line 33
    .line 34
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lef;
    .locals 1

    .line 1
    const-class v0, Lef;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lef;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lef;
    .locals 1

    .line 1
    sget-object v0, Lef;->$VALUES:[Lef;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lef;

    .line 8
    .line 9
    return-object v0
.end method
