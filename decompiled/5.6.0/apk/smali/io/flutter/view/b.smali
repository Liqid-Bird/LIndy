.class public final enum Lio/flutter/view/b;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $VALUES:[Lio/flutter/view/b;

.field public static final enum ACCESSIBLE_NAVIGATION:Lio/flutter/view/b;

.field public static final enum BOLD_TEXT:Lio/flutter/view/b;

.field public static final enum DETERMINISTIC_CURSOR:Lio/flutter/view/b;

.field public static final enum DISABLE_ANIMATIONS:Lio/flutter/view/b;

.field public static final enum HIGH_CONTRAST:Lio/flutter/view/b;

.field public static final enum INVERT_COLORS:Lio/flutter/view/b;

.field public static final enum NO_ANNOUNCE:Lio/flutter/view/b;

.field public static final enum NO_AUTO_PLAY_ANIMATED_IMAGES:Lio/flutter/view/b;

.field public static final enum NO_AUTO_PLAY_VIDEOS:Lio/flutter/view/b;

.field public static final enum ON_OFF_SWITCH_LABELS:Lio/flutter/view/b;

.field public static final enum REDUCE_MOTION:Lio/flutter/view/b;


# instance fields
.field final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 1
    new-instance v0, Lio/flutter/view/b;

    .line 2
    .line 3
    const-string v1, "ACCESSIBLE_NAVIGATION"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const/4 v3, 0x1

    .line 7
    invoke-direct {v0, v1, v2, v3}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lio/flutter/view/b;->ACCESSIBLE_NAVIGATION:Lio/flutter/view/b;

    .line 11
    .line 12
    new-instance v1, Lio/flutter/view/b;

    .line 13
    .line 14
    const-string v2, "INVERT_COLORS"

    .line 15
    .line 16
    const/4 v4, 0x2

    .line 17
    invoke-direct {v1, v2, v3, v4}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 18
    .line 19
    .line 20
    sput-object v1, Lio/flutter/view/b;->INVERT_COLORS:Lio/flutter/view/b;

    .line 21
    .line 22
    new-instance v2, Lio/flutter/view/b;

    .line 23
    .line 24
    const-string v3, "DISABLE_ANIMATIONS"

    .line 25
    .line 26
    const/4 v5, 0x4

    .line 27
    invoke-direct {v2, v3, v4, v5}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 28
    .line 29
    .line 30
    sput-object v2, Lio/flutter/view/b;->DISABLE_ANIMATIONS:Lio/flutter/view/b;

    .line 31
    .line 32
    new-instance v3, Lio/flutter/view/b;

    .line 33
    .line 34
    const-string v4, "BOLD_TEXT"

    .line 35
    .line 36
    const/4 v6, 0x3

    .line 37
    const/16 v7, 0x8

    .line 38
    .line 39
    invoke-direct {v3, v4, v6, v7}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 40
    .line 41
    .line 42
    sput-object v3, Lio/flutter/view/b;->BOLD_TEXT:Lio/flutter/view/b;

    .line 43
    .line 44
    new-instance v4, Lio/flutter/view/b;

    .line 45
    .line 46
    const-string v6, "REDUCE_MOTION"

    .line 47
    .line 48
    const/16 v8, 0x10

    .line 49
    .line 50
    invoke-direct {v4, v6, v5, v8}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 51
    .line 52
    .line 53
    sput-object v4, Lio/flutter/view/b;->REDUCE_MOTION:Lio/flutter/view/b;

    .line 54
    .line 55
    new-instance v5, Lio/flutter/view/b;

    .line 56
    .line 57
    const/4 v6, 0x5

    .line 58
    const/16 v8, 0x20

    .line 59
    .line 60
    const-string v9, "HIGH_CONTRAST"

    .line 61
    .line 62
    invoke-direct {v5, v9, v6, v8}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 63
    .line 64
    .line 65
    sput-object v5, Lio/flutter/view/b;->HIGH_CONTRAST:Lio/flutter/view/b;

    .line 66
    .line 67
    new-instance v6, Lio/flutter/view/b;

    .line 68
    .line 69
    const/4 v8, 0x6

    .line 70
    const/16 v9, 0x40

    .line 71
    .line 72
    const-string v10, "ON_OFF_SWITCH_LABELS"

    .line 73
    .line 74
    invoke-direct {v6, v10, v8, v9}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 75
    .line 76
    .line 77
    sput-object v6, Lio/flutter/view/b;->ON_OFF_SWITCH_LABELS:Lio/flutter/view/b;

    .line 78
    .line 79
    move v8, v7

    .line 80
    new-instance v7, Lio/flutter/view/b;

    .line 81
    .line 82
    const/4 v9, 0x7

    .line 83
    const/16 v10, 0x80

    .line 84
    .line 85
    const-string v11, "NO_ANNOUNCE"

    .line 86
    .line 87
    invoke-direct {v7, v11, v9, v10}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 88
    .line 89
    .line 90
    sput-object v7, Lio/flutter/view/b;->NO_ANNOUNCE:Lio/flutter/view/b;

    .line 91
    .line 92
    move v9, v8

    .line 93
    new-instance v8, Lio/flutter/view/b;

    .line 94
    .line 95
    const-string v10, "NO_AUTO_PLAY_ANIMATED_IMAGES"

    .line 96
    .line 97
    const/16 v11, 0x100

    .line 98
    .line 99
    invoke-direct {v8, v10, v9, v11}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 100
    .line 101
    .line 102
    sput-object v8, Lio/flutter/view/b;->NO_AUTO_PLAY_ANIMATED_IMAGES:Lio/flutter/view/b;

    .line 103
    .line 104
    new-instance v9, Lio/flutter/view/b;

    .line 105
    .line 106
    const/16 v10, 0x9

    .line 107
    .line 108
    const/16 v11, 0x200

    .line 109
    .line 110
    const-string v12, "NO_AUTO_PLAY_VIDEOS"

    .line 111
    .line 112
    invoke-direct {v9, v12, v10, v11}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 113
    .line 114
    .line 115
    sput-object v9, Lio/flutter/view/b;->NO_AUTO_PLAY_VIDEOS:Lio/flutter/view/b;

    .line 116
    .line 117
    new-instance v10, Lio/flutter/view/b;

    .line 118
    .line 119
    const/16 v11, 0xa

    .line 120
    .line 121
    const/16 v12, 0x400

    .line 122
    .line 123
    const-string v13, "DETERMINISTIC_CURSOR"

    .line 124
    .line 125
    invoke-direct {v10, v13, v11, v12}, Lio/flutter/view/b;-><init>(Ljava/lang/String;II)V

    .line 126
    .line 127
    .line 128
    sput-object v10, Lio/flutter/view/b;->DETERMINISTIC_CURSOR:Lio/flutter/view/b;

    .line 129
    .line 130
    filled-new-array/range {v0 .. v10}, [Lio/flutter/view/b;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    sput-object v0, Lio/flutter/view/b;->$VALUES:[Lio/flutter/view/b;

    .line 135
    .line 136
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput p3, p0, Lio/flutter/view/b;->value:I

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lio/flutter/view/b;
    .locals 1

    .line 1
    const-class v0, Lio/flutter/view/b;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lio/flutter/view/b;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lio/flutter/view/b;
    .locals 1

    .line 1
    sget-object v0, Lio/flutter/view/b;->$VALUES:[Lio/flutter/view/b;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lio/flutter/view/b;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lio/flutter/view/b;

    .line 8
    .line 9
    return-object v0
.end method
