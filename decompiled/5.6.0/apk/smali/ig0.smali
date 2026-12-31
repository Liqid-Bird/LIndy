.class public final synthetic Lig0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lq70;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lng0;


# direct methods
.method public synthetic constructor <init>(Lng0;Lng0;I)V
    .locals 0

    .line 1
    iput p3, p0, Lig0;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Lig0;->W:Lng0;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a(Lr70;)V
    .locals 0

    .line 1
    iget p1, p0, Lig0;->V:I

    .line 2
    .line 3
    iget-object p0, p0, Lig0;->W:Lng0;

    .line 4
    .line 5
    packed-switch p1, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    sget p1, Landroidx/camera/core/ImageProcessingUtil;->a:I

    .line 9
    .line 10
    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    sget p1, Landroidx/camera/core/ImageProcessingUtil;->a:I

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/lang/AutoCloseable;->close()V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
