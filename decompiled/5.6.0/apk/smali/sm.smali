.class public final synthetic Lsm;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ld11;

.field public final synthetic X:Lk11;

.field public final synthetic Y:J

.field public final synthetic Z:Lx2;


# direct methods
.method public synthetic constructor <init>(Ld11;Lk11;JLx2;I)V
    .locals 0

    .line 1
    iput p6, p0, Lsm;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lsm;->W:Ld11;

    .line 4
    .line 5
    iput-object p2, p0, Lsm;->X:Lk11;

    .line 6
    .line 7
    iput-wide p3, p0, Lsm;->Y:J

    .line 8
    .line 9
    iput-object p5, p0, Lsm;->Z:Lx2;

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
    .locals 5

    .line 1
    iget v0, p0, Lsm;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lsm;->Z:Lx2;

    .line 4
    .line 5
    iget-wide v2, p0, Lsm;->Y:J

    .line 6
    .line 7
    iget-object v4, p0, Lsm;->X:Lk11;

    .line 8
    .line 9
    iget-object p0, p0, Lsm;->W:Ld11;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    invoke-interface {p0, v4, v2, v3, v1}, Ld11;->d(Lk11;JLx2;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    invoke-interface {p0, v4, v2, v3, v1}, Ld11;->s(Lk11;JLx2;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    nop

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
