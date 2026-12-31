.class public final enum Lm6;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $ENTRIES:Luz;

.field private static final synthetic $VALUES:[Lm6;

.field public static final enum API_EXCEPTION:Lm6;

.field public static final enum AUTHORIZE_FAILURE:Lm6;

.field public static final Companion:Ll6;

.field public static final enum NO_ACTIVITY:Lm6;

.field public static final enum PENDING_INTENT_EXCEPTION:Lm6;

.field public static final enum UNAUTHORIZED:Lm6;


# instance fields
.field private final raw:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lm6;

    .line 2
    .line 3
    const-string v1, "UNAUTHORIZED"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2, v2}, Lm6;-><init>(Ljava/lang/String;II)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lm6;->UNAUTHORIZED:Lm6;

    .line 10
    .line 11
    new-instance v1, Lm6;

    .line 12
    .line 13
    const-string v2, "AUTHORIZE_FAILURE"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3, v3}, Lm6;-><init>(Ljava/lang/String;II)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lm6;->AUTHORIZE_FAILURE:Lm6;

    .line 20
    .line 21
    new-instance v2, Lm6;

    .line 22
    .line 23
    const-string v3, "PENDING_INTENT_EXCEPTION"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4, v4}, Lm6;-><init>(Ljava/lang/String;II)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lm6;->PENDING_INTENT_EXCEPTION:Lm6;

    .line 30
    .line 31
    new-instance v3, Lm6;

    .line 32
    .line 33
    const-string v4, "API_EXCEPTION"

    .line 34
    .line 35
    const/4 v5, 0x3

    .line 36
    invoke-direct {v3, v4, v5, v5}, Lm6;-><init>(Ljava/lang/String;II)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Lm6;->API_EXCEPTION:Lm6;

    .line 40
    .line 41
    new-instance v4, Lm6;

    .line 42
    .line 43
    const-string v5, "NO_ACTIVITY"

    .line 44
    .line 45
    const/4 v6, 0x4

    .line 46
    invoke-direct {v4, v5, v6, v6}, Lm6;-><init>(Ljava/lang/String;II)V

    .line 47
    .line 48
    .line 49
    sput-object v4, Lm6;->NO_ACTIVITY:Lm6;

    .line 50
    .line 51
    filled-new-array {v0, v1, v2, v3, v4}, [Lm6;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    sput-object v0, Lm6;->$VALUES:[Lm6;

    .line 56
    .line 57
    new-instance v1, Lvz;

    .line 58
    .line 59
    invoke-direct {v1, v0}, Lvz;-><init>([Ljava/lang/Enum;)V

    .line 60
    .line 61
    .line 62
    sput-object v1, Lm6;->$ENTRIES:Luz;

    .line 63
    .line 64
    new-instance v0, Ll6;

    .line 65
    .line 66
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 67
    .line 68
    .line 69
    sput-object v0, Lm6;->Companion:Ll6;

    .line 70
    .line 71
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lm6;->raw:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lm6;
    .locals 1

    .line 1
    const-class v0, Lm6;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lm6;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lm6;
    .locals 1

    .line 1
    sget-object v0, Lm6;->$VALUES:[Lm6;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lm6;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final a()I
    .locals 0

    .line 1
    iget p0, p0, Lm6;->raw:I

    .line 2
    .line 3
    return p0
.end method
