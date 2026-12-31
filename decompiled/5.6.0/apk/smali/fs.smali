.class public final synthetic Lfs;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljr;

.field public final synthetic X:Lfb0;


# direct methods
.method public synthetic constructor <init>(Ljr;Lfb0;I)V
    .locals 0

    .line 1
    iput p3, p0, Lfs;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lfs;->W:Ljr;

    .line 4
    .line 5
    iput-object p2, p0, Lfs;->X:Lfb0;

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
    .locals 2

    .line 1
    iget v0, p0, Lfs;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lfs;->X:Lfb0;

    .line 4
    .line 5
    iget-object p0, p0, Lfs;->W:Ljr;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-static {p0, v1}, Landroidx/credentials/playservices/controllers/ResponseUtils$Companion;->$r8$lambda$dCdZlrjuJxGw6qcci-__6ElYZ7U(Ljr;Lfb0;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    invoke-static {p0, v1}, Landroidx/credentials/playservices/controllers/ResponseUtils$Companion;->$r8$lambda$u7ojyQKDmKKfz1_tCnTZEKMpmR8(Ljr;Lfb0;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_1
    invoke-static {p0, v1}, Landroidx/credentials/playservices/controllers/identitycredentials/getdigitalcredential/CredentialProviderGetDigitalCredentialController;->$r8$lambda$dEhfUFOIs3S_6RwWyT9DxgprdBU(Ljr;Lfb0;)V

    .line 19
    .line 20
    .line 21
    return-void

    .line 22
    nop

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
