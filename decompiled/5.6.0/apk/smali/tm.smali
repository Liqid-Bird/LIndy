.class public final synthetic Ltm;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ld11;

.field public final synthetic X:Lk11;


# direct methods
.method public synthetic constructor <init>(Ld11;Lk11;I)V
    .locals 0

    .line 1
    iput p3, p0, Ltm;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Ltm;->W:Ld11;

    .line 4
    .line 5
    iput-object p2, p0, Ltm;->X:Lk11;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 1
    iget v0, p0, Ltm;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Ltm;->W:Ld11;

    .line 7
    .line 8
    iget-object p0, p0, Ltm;->X:Lk11;

    .line 9
    .line 10
    invoke-interface {v0, p0}, Ld11;->j(Lk11;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    iget-object v0, p0, Ltm;->W:Ld11;

    .line 15
    .line 16
    iget-object p0, p0, Ltm;->X:Lk11;

    .line 17
    .line 18
    invoke-interface {v0, p0}, Ld11;->h(Lk11;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_1
    iget-object v0, p0, Ltm;->W:Ld11;

    .line 23
    .line 24
    iget-object p0, p0, Ltm;->X:Lk11;

    .line 25
    .line 26
    invoke-interface {v0, p0}, Ld11;->l(Lk11;)V

    .line 27
    .line 28
    .line 29
    return-void

    .line 30
    nop

    .line 31
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
