.class public final Lrc1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lbk1;
.implements Ltf0;
.implements Ljg1;


# static fields
.field public static final W:Lf7;


# instance fields
.field public final V:Lhu0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lf7;

    .line 2
    .line 3
    const-string v1, "camerax.core.streamSharing.captureTypes"

    .line 4
    .line 5
    const-class v2, Ljava/util/List;

    .line 6
    .line 7
    const/4 v3, 0x0

    .line 8
    invoke-direct {v0, v1, v2, v3}, Lf7;-><init>(Ljava/lang/String;Ljava/lang/Class;Landroid/hardware/camera2/CaptureRequest$Key;)V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lrc1;->W:Lf7;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(Lhu0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lrc1;->V:Lhu0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final p()Lio;
    .locals 0

    .line 1
    iget-object p0, p0, Lrc1;->V:Lhu0;

    .line 2
    .line 3
    return-object p0
.end method
