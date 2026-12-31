.class public final enum Lm20;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $VALUES:[Lm20;

.field public static final enum MAP:Lm20;

.field public static final enum PACKED_VECTOR:Lm20;

.field public static final enum SCALAR:Lm20;

.field public static final enum VECTOR:Lm20;


# instance fields
.field private final isList:Z


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lm20;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, "SCALAR"

    .line 5
    .line 6
    invoke-direct {v0, v1, v2, v1}, Lm20;-><init>(ILjava/lang/String;Z)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lm20;->SCALAR:Lm20;

    .line 10
    .line 11
    new-instance v2, Lm20;

    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    const-string v4, "VECTOR"

    .line 15
    .line 16
    invoke-direct {v2, v3, v4, v3}, Lm20;-><init>(ILjava/lang/String;Z)V

    .line 17
    .line 18
    .line 19
    sput-object v2, Lm20;->VECTOR:Lm20;

    .line 20
    .line 21
    new-instance v4, Lm20;

    .line 22
    .line 23
    const-string v5, "PACKED_VECTOR"

    .line 24
    .line 25
    const/4 v6, 0x2

    .line 26
    invoke-direct {v4, v6, v5, v3}, Lm20;-><init>(ILjava/lang/String;Z)V

    .line 27
    .line 28
    .line 29
    sput-object v4, Lm20;->PACKED_VECTOR:Lm20;

    .line 30
    .line 31
    new-instance v3, Lm20;

    .line 32
    .line 33
    const-string v5, "MAP"

    .line 34
    .line 35
    const/4 v6, 0x3

    .line 36
    invoke-direct {v3, v6, v5, v1}, Lm20;-><init>(ILjava/lang/String;Z)V

    .line 37
    .line 38
    .line 39
    sput-object v3, Lm20;->MAP:Lm20;

    .line 40
    .line 41
    filled-new-array {v0, v2, v4, v3}, [Lm20;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    sput-object v0, Lm20;->$VALUES:[Lm20;

    .line 46
    .line 47
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p2, p1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-boolean p3, p0, Lm20;->isList:Z

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lm20;
    .locals 1

    .line 1
    const-class v0, Lm20;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lm20;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lm20;
    .locals 1

    .line 1
    sget-object v0, Lm20;->$VALUES:[Lm20;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lm20;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lm20;

    .line 8
    .line 9
    return-object v0
.end method
