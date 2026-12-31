.class public final synthetic Lhs;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lzt0;
.implements Lwt0;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;

.field public final synthetic Y:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, Lhs;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lhs;->W:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lhs;->X:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lhs;->Y:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lhs;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 4
    .line 5
    iget-object v1, p0, Lhs;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Lm01;

    .line 8
    .line 9
    iget-object p0, p0, Lhs;->Y:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Ll61;

    .line 12
    .line 13
    invoke-static {v0, v1, p0}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public onFailure(Ljava/lang/Exception;)V
    .locals 3

    .line 1
    iget v0, p0, Lhs;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lhs;->Y:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lhs;->X:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object p0, p0, Lhs;->W:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Landroid/os/CancellationSignal;

    .line 10
    .line 11
    check-cast v2, Ljava/util/concurrent/Executor;

    .line 12
    .line 13
    check-cast v1, Ljr;

    .line 14
    .line 15
    packed-switch v0, :pswitch_data_0

    .line 16
    .line 17
    .line 18
    invoke-static {p0, v2, v1, p1}, Landroidx/credentials/playservices/CredentialProviderPlayServicesImpl;->$r8$lambda$Z8tlc7Lp2cNhbHTy0dCxp0FF7rQ(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljr;Ljava/lang/Exception;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    :pswitch_0
    invoke-static {p0, v2, v1, p1}, Landroidx/credentials/playservices/controllers/blockstore/getrestorecredential/CredentialProviderGetRestoreCredentialController;->$r8$lambda$tO6y8ElnBXVfZNoZjI-XJpiQLZI(Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljr;Ljava/lang/Exception;)V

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
