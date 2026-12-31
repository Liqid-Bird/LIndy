.class public final synthetic Lkd;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;

.field public final synthetic Y:Ljava/lang/Object;

.field public final synthetic Z:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p5, p0, Lkd;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lkd;->W:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lkd;->X:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lkd;->Y:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p4, p0, Lkd;->Z:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Lkd;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lkd;->Z:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lkd;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v3, p0, Lkd;->X:Ljava/lang/Object;

    .line 8
    .line 9
    iget-object p0, p0, Lkd;->W:Ljava/lang/Object;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    check-cast p0, Lg60;

    .line 15
    .line 16
    check-cast v3, Ljava/lang/String;

    .line 17
    .line 18
    check-cast v2, Ljava/lang/String;

    .line 19
    .line 20
    iget-object p0, p0, Lg60;->b:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lg60;

    .line 23
    .line 24
    invoke-virtual {p0, v3, v2, v1}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :pswitch_0
    check-cast p0, Lli;

    .line 29
    .line 30
    check-cast v3, Landroid/hardware/camera2/CameraCaptureSession;

    .line 31
    .line 32
    check-cast v2, Landroid/hardware/camera2/CaptureRequest;

    .line 33
    .line 34
    check-cast v1, Landroid/hardware/camera2/CaptureFailure;

    .line 35
    .line 36
    iget-object p0, p0, Lli;->a:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 37
    .line 38
    invoke-virtual {p0, v3, v2, v1}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureFailed(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/CaptureFailure;)V

    .line 39
    .line 40
    .line 41
    return-void

    .line 42
    :pswitch_1
    check-cast p0, Lli;

    .line 43
    .line 44
    check-cast v3, Landroid/hardware/camera2/CameraCaptureSession;

    .line 45
    .line 46
    check-cast v2, Landroid/hardware/camera2/CaptureRequest;

    .line 47
    .line 48
    check-cast v1, Landroid/hardware/camera2/TotalCaptureResult;

    .line 49
    .line 50
    iget-object p0, p0, Lli;->a:Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;

    .line 51
    .line 52
    invoke-virtual {p0, v3, v2, v1}, Landroid/hardware/camera2/CameraCaptureSession$CaptureCallback;->onCaptureCompleted(Landroid/hardware/camera2/CameraCaptureSession;Landroid/hardware/camera2/CaptureRequest;Landroid/hardware/camera2/TotalCaptureResult;)V

    .line 53
    .line 54
    .line 55
    return-void

    .line 56
    nop

    .line 57
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
