.class public final enum Lrk1;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final synthetic $ENTRIES:Luz;

.field private static final synthetic $VALUES:[Lrk1;

.field public static final Companion:Lpk1;

.field public static final enum IMAGE_ANALYSIS:Lrk1;

.field public static final enum IMAGE_CAPTURE:Lrk1;

.field public static final enum PREVIEW:Lrk1;

.field public static final enum STREAM_SHARING:Lrk1;

.field public static final enum UNDEFINED:Lrk1;

.field public static final enum VIDEO_CAPTURE:Lrk1;


# instance fields
.field private final surfaceClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 9

    .line 1
    new-instance v0, Lrk1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-class v2, Landroid/view/SurfaceHolder;

    .line 5
    .line 6
    const-string v3, "PREVIEW"

    .line 7
    .line 8
    invoke-direct {v0, v3, v1, v2}, Lrk1;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lrk1;->PREVIEW:Lrk1;

    .line 12
    .line 13
    new-instance v1, Lrk1;

    .line 14
    .line 15
    const-string v2, "IMAGE_CAPTURE"

    .line 16
    .line 17
    const/4 v3, 0x1

    .line 18
    const/4 v4, 0x0

    .line 19
    invoke-direct {v1, v2, v3, v4}, Lrk1;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    .line 20
    .line 21
    .line 22
    sput-object v1, Lrk1;->IMAGE_CAPTURE:Lrk1;

    .line 23
    .line 24
    new-instance v2, Lrk1;

    .line 25
    .line 26
    const-string v3, "IMAGE_ANALYSIS"

    .line 27
    .line 28
    const/4 v5, 0x2

    .line 29
    invoke-direct {v2, v3, v5, v4}, Lrk1;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    .line 30
    .line 31
    .line 32
    sput-object v2, Lrk1;->IMAGE_ANALYSIS:Lrk1;

    .line 33
    .line 34
    new-instance v3, Lrk1;

    .line 35
    .line 36
    const/4 v5, 0x3

    .line 37
    const-class v6, Landroid/media/MediaCodec;

    .line 38
    .line 39
    const-string v7, "VIDEO_CAPTURE"

    .line 40
    .line 41
    invoke-direct {v3, v7, v5, v6}, Lrk1;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    .line 42
    .line 43
    .line 44
    sput-object v3, Lrk1;->VIDEO_CAPTURE:Lrk1;

    .line 45
    .line 46
    move-object v5, v4

    .line 47
    new-instance v4, Lrk1;

    .line 48
    .line 49
    const/4 v6, 0x4

    .line 50
    const-class v7, Landroid/graphics/SurfaceTexture;

    .line 51
    .line 52
    const-string v8, "STREAM_SHARING"

    .line 53
    .line 54
    invoke-direct {v4, v8, v6, v7}, Lrk1;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    .line 55
    .line 56
    .line 57
    sput-object v4, Lrk1;->STREAM_SHARING:Lrk1;

    .line 58
    .line 59
    move-object v6, v5

    .line 60
    new-instance v5, Lrk1;

    .line 61
    .line 62
    const-string v7, "UNDEFINED"

    .line 63
    .line 64
    const/4 v8, 0x5

    .line 65
    invoke-direct {v5, v7, v8, v6}, Lrk1;-><init>(Ljava/lang/String;ILjava/lang/Class;)V

    .line 66
    .line 67
    .line 68
    sput-object v5, Lrk1;->UNDEFINED:Lrk1;

    .line 69
    .line 70
    filled-new-array/range {v0 .. v5}, [Lrk1;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    sput-object v0, Lrk1;->$VALUES:[Lrk1;

    .line 75
    .line 76
    new-instance v1, Lvz;

    .line 77
    .line 78
    invoke-direct {v1, v0}, Lvz;-><init>([Ljava/lang/Enum;)V

    .line 79
    .line 80
    .line 81
    sput-object v1, Lrk1;->$ENTRIES:Luz;

    .line 82
    .line 83
    new-instance v0, Lpk1;

    .line 84
    .line 85
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 86
    .line 87
    .line 88
    sput-object v0, Lrk1;->Companion:Lpk1;

    .line 89
    .line 90
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/Class;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    iput-object p3, p0, Lrk1;->surfaceClass:Ljava/lang/Class;

    .line 5
    .line 6
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lrk1;
    .locals 1

    .line 1
    const-class v0, Lrk1;

    .line 2
    .line 3
    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lrk1;

    .line 8
    .line 9
    return-object p0
.end method

.method public static values()[Lrk1;
    .locals 1

    .line 1
    sget-object v0, Lrk1;->$VALUES:[Lrk1;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lrk1;

    .line 8
    .line 9
    return-object v0
.end method


# virtual methods
.method public final a()Ljava/lang/Class;
    .locals 0

    .line 1
    iget-object p0, p0, Lrk1;->surfaceClass:Ljava/lang/Class;

    .line 2
    .line 3
    return-object p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Lqk1;->a:[I

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/Enum;->ordinal()I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    aget p0, v0, p0

    .line 8
    .line 9
    packed-switch p0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    invoke-static {}, Lb5;->m()V

    .line 13
    .line 14
    .line 15
    const/4 p0, 0x0

    .line 16
    return-object p0

    .line 17
    :pswitch_0
    const-string p0, "Undefined"

    .line 18
    .line 19
    return-object p0

    .line 20
    :pswitch_1
    const-string p0, "StreamSharing"

    .line 21
    .line 22
    return-object p0

    .line 23
    :pswitch_2
    const-string p0, "VideoCapture"

    .line 24
    .line 25
    return-object p0

    .line 26
    :pswitch_3
    const-string p0, "ImageAnalysis"

    .line 27
    .line 28
    return-object p0

    .line 29
    :pswitch_4
    const-string p0, "ImageCapture"

    .line 30
    .line 31
    return-object p0

    .line 32
    :pswitch_5
    const-string p0, "Preview"

    .line 33
    .line 34
    return-object p0

    .line 35
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
