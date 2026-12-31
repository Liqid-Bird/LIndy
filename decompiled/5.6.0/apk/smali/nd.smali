.class public final synthetic Lnd;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:Lli;

.field public final synthetic W:Landroid/hardware/camera2/CameraCaptureSession;

.field public final synthetic X:Landroid/hardware/camera2/CaptureRequest;

.field public final synthetic Y:Landroid/view/Surface;

.field public final synthetic Z:J


# direct methods
.method public synthetic constructor <init>(Lli;Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/view/Surface;J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lnd;->V:Lli;

    .line 5
    .line 6
    iput-object p2, p0, Lnd;->W:Landroid/hardware/camera2/CameraCaptureSession;

    .line 7
    .line 8
    iput-object p3, p0, Lnd;->X:Landroid/hardware/camera2/CaptureRequest;

    .line 9
    .line 10
    iput-object p4, p0, Lnd;->Y:Landroid/view/Surface;

    .line 11
    .line 12
    iput-wide p5, p0, Lnd;->Z:J

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget-wide v4, p0, Lnd;->Z:J

    .line 2
    .line 3
    iget-object v0, p0, Lnd;->V:Lli;

    .line 4
    .line 5
    iget-object v0, v0, Lli;->a:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 6
    .line 7
    iget-object v1, p0, Lnd;->W:Landroid/hardware/camera2/CameraCaptureSession;

    .line 8
    .line 9
    iget-object v2, p0, Lnd;->X:Landroid/hardware/camera2/CaptureRequest;

    .line 10
    .line 11
    iget-object v3, p0, Lnd;->Y:Landroid/view/Surface;

    .line 12
    .line 13
    invoke-virtual/range {v0 .. v5}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureBufferLost(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/view/Surface;J)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
