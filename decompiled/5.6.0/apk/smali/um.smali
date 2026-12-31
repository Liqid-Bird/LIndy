.class public final synthetic Lum;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ld11;

.field public final synthetic X:Lk11;

.field public final synthetic Y:J

.field public final synthetic Z:Lsi1;


# direct methods
.method public synthetic constructor <init>(Ld11;Lk11;JLsi1;I)V
    .locals 0

    .line 1
    iput p6, p0, Lum;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lum;->W:Ld11;

    .line 4
    .line 5
    iput-object p2, p0, Lum;->X:Lk11;

    .line 6
    .line 7
    iput-wide p3, p0, Lum;->Y:J

    .line 8
    .line 9
    iput-object p5, p0, Lum;->Z:Lsi1;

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
    iget v0, p0, Lum;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lum;->Z:Lsi1;

    .line 4
    .line 5
    iget-wide v2, p0, Lum;->Y:J

    .line 6
    .line 7
    iget-object v4, p0, Lum;->X:Lk11;

    .line 8
    .line 9
    iget-object p0, p0, Lum;->W:Ld11;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    check-cast v1, Ly2;

    .line 15
    .line 16
    invoke-interface {p0, v4, v2, v3, v1}, Ld11;->o(Lk11;JLy2;)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    :pswitch_0
    check-cast v1, Lj11;

    .line 21
    .line 22
    invoke-interface {p0, v4, v2, v3, v1}, Ld11;->r(Lk11;JLj11;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    nop

    .line 27
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
