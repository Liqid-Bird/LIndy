.class public final enum Ltc1;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $ENTRIES:Luz;

.field private static final synthetic $VALUES:[Ltc1;

.field public static final enum CROPPED_RAW:Ltc1;

.field public static final enum DEFAULT:Ltc1;

.field public static final enum PREVIEW:Ltc1;

.field public static final enum PREVIEW_VIDEO_STILL:Ltc1;

.field public static final enum STILL_CAPTURE:Ltc1;

.field public static final enum VIDEO_CALL:Ltc1;

.field public static final enum VIDEO_RECORD:Ltc1;


# instance fields
.field private final value:J


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Ltc1;

    .line 2
    .line 3
    const-string v1, "DEFAULT"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Ltc1;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Ltc1;->DEFAULT:Ltc1;

    .line 10
    .line 11
    new-instance v1, Ltc1;

    .line 12
    .line 13
    const-string v2, "PREVIEW"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3, v3}, Ltc1;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Ltc1;->PREVIEW:Ltc1;

    .line 20
    .line 21
    new-instance v2, Ltc1;

    .line 22
    .line 23
    const-string v3, "VIDEO_RECORD"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    const/4 v5, 0x3

    .line 27
    invoke-direct {v2, v3, v4, v5}, Ltc1;-><init>(Ljava/lang/String;II)V

    .line 28
    .line 29
    .line 30
    sput-object v2, Ltc1;->VIDEO_RECORD:Ltc1;

    .line 31
    .line 32
    new-instance v3, Ltc1;

    .line 33
    .line 34
    const-string v6, "STILL_CAPTURE"

    .line 35
    .line 36
    invoke-direct {v3, v6, v5, v4}, Ltc1;-><init>(Ljava/lang/String;II)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Ltc1;->STILL_CAPTURE:Ltc1;

    .line 40
    .line 41
    new-instance v4, Ltc1;

    .line 42
    .line 43
    const-string v5, "VIDEO_CALL"

    .line 44
    .line 45
    const/4 v6, 0x4

    .line 46
    const/4 v7, 0x5

    .line 47
    invoke-direct {v4, v5, v6, v7}, Ltc1;-><init>(Ljava/lang/String;II)V

    .line 48
    .line 49
    .line 50
    sput-object v4, Ltc1;->VIDEO_CALL:Ltc1;

    .line 51
    .line 52
    new-instance v5, Ltc1;

    .line 53
    .line 54
    const-string v8, "PREVIEW_VIDEO_STILL"

    .line 55
    .line 56
    invoke-direct {v5, v8, v7, v6}, Ltc1;-><init>(Ljava/lang/String;II)V

    .line 57
    .line 58
    .line 59
    sput-object v5, Ltc1;->PREVIEW_VIDEO_STILL:Ltc1;

    .line 60
    .line 61
    new-instance v6, Ltc1;

    .line 62
    .line 63
    const-string v7, "CROPPED_RAW"

    .line 64
    .line 65
    const/4 v8, 0x6

    .line 66
    invoke-direct {v6, v7, v8, v8}, Ltc1;-><init>(Ljava/lang/String;II)V

    .line 67
    .line 68
    .line 69
    sput-object v6, Ltc1;->CROPPED_RAW:Ltc1;

    .line 70
    .line 71
    filled-new-array/range {v0 .. v6}, [Ltc1;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    sput-object v0, Ltc1;->$VALUES:[Ltc1;

    .line 76
    .line 77
    new-instance v1, Lvz;

    .line 78
    .line 79
    invoke-direct {v1, v0}, Lvz;-><init>([Ljava/lang/Enum;)V

    .line 80
    .line 81
    .line 82
    sput-object v1, Ltc1;->$ENTRIES:Luz;

    .line 83
    .line 84
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    int-to-long p1, p3

    .line 5
    iput-wide p1, p0, Ltc1;->value:J

    .line 6
    .line 7
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ltc1;
    .locals 1

    .line 1
    const-class v0, Ltc1;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Ltc1;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Ltc1;
    .locals 1

    .line 1
    sget-object v0, Ltc1;->$VALUES:[Ltc1;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Ltc1;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final a()J
    .locals 2

    .line 1
    iget-wide v0, p0, Ltc1;->value:J

    .line 2
    .line 3
    return-wide v0
.end method
