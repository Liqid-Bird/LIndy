.class public final enum Le90;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $ENTRIES:Luz;

.field private static final synthetic $VALUES:[Le90;

.field public static final enum COMPLETE:Le90;

.field public static final enum FRAME_INFO_COMPLETE:Le90;

.field public static final enum STARTED:Le90;

.field public static final enum STREAM_RESULTS_COMPLETE:Le90;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    new-instance v0, Le90;

    .line 2
    .line 3
    const-string v1, "STARTED"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Le90;->STARTED:Le90;

    .line 10
    .line 11
    new-instance v1, Le90;

    .line 12
    .line 13
    const-string v2, "FRAME_INFO_COMPLETE"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Le90;->FRAME_INFO_COMPLETE:Le90;

    .line 20
    .line 21
    new-instance v2, Le90;

    .line 22
    .line 23
    const-string v3, "STREAM_RESULTS_COMPLETE"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Le90;->STREAM_RESULTS_COMPLETE:Le90;

    .line 30
    .line 31
    new-instance v3, Le90;

    .line 32
    .line 33
    const-string v4, "COMPLETE"

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    invoke-direct {v3, v4, v5}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Le90;->COMPLETE:Le90;

    .line 40
    .line 41
    filled-new-array {v0, v1, v2, v3}, [Le90;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    sput-object v0, Le90;->$VALUES:[Le90;

    .line 46
    .line 47
    new-instance v1, Lvz;

    .line 48
    .line 49
    invoke-direct {v1, v0}, Lvz;-><init>([Ljava/lang/Enum;)V

    .line 50
    .line 51
    .line 52
    sput-object v1, Le90;->$ENTRIES:Luz;

    .line 53
    .line 54
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Le90;
    .locals 1

    .line 1
    const-class v0, Le90;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Le90;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Le90;
    .locals 1

    .line 1
    sget-object v0, Le90;->$VALUES:[Le90;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Le90;

    .line 8
    .line 9
    return-object v0
.end method
