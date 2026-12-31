.class public final synthetic Los;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lzt0;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljr;

.field public final synthetic X:Ljava/util/concurrent/Executor;

.field public final synthetic Y:Landroid/os/CancellationSignal;

.field public final synthetic Z:Ljava/lang/Object;

.field public final synthetic a0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Landroidx/credentials/playservices/CredentialProviderPlayServicesImpl;Lml;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljr;)V
    .locals 1

    .line 18
    const/4 v0, 0x0

    iput v0, p0, Los;->V:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Los;->Z:Ljava/lang/Object;

    iput-object p2, p0, Los;->a0:Ljava/lang/Object;

    iput-object p3, p0, Los;->Y:Landroid/os/CancellationSignal;

    iput-object p4, p0, Los;->X:Ljava/util/concurrent/Executor;

    iput-object p5, p0, Los;->W:Ljr;

    return-void
.end method

.method public synthetic constructor <init>(Llb0;Landroidx/credentials/playservices/controllers/identitycredentials/getcredential/GetCredentialController;Ljr;Ljava/util/concurrent/Executor;Landroid/os/CancellationSignal;)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput v0, p0, Los;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Los;->Z:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Los;->a0:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p3, p0, Los;->W:Ljr;

    .line 12
    .line 13
    iput-object p4, p0, Los;->X:Ljava/util/concurrent/Executor;

    .line 14
    .line 15
    iput-object p5, p0, Los;->Y:Landroid/os/CancellationSignal;

    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method public final onFailure(Ljava/lang/Exception;)V
    .locals 14

    .line 1
    iget v0, p0, Los;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Los;->a0:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Los;->Z:Ljava/lang/Object;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    move-object v3, v2

    .line 11
    check-cast v3, Llb0;

    .line 12
    .line 13
    move-object v4, v1

    .line 14
    check-cast v4, Landroidx/credentials/playservices/controllers/identitycredentials/getcredential/GetCredentialController;

    .line 15
    .line 16
    iget-object v6, p0, Los;->X:Ljava/util/concurrent/Executor;

    .line 17
    .line 18
    iget-object v7, p0, Los;->Y:Landroid/os/CancellationSignal;

    .line 19
    .line 20
    iget-object v5, p0, Los;->W:Ljr;

    .line 21
    .line 22
    move-object v8, p1

    .line 23
    invoke-static/range {v3 .. v8}, Landroidx/credentials/playservices/controllers/identitycredentials/getcredential/GetCredentialController;->$r8$lambda$uOxAj9j1JzqXonniXxyEcP-Y2CA(Llb0;Landroidx/credentials/playservices/controllers/identitycredentials/getcredential/GetCredentialController;Ljr;Ljava/util/concurrent/Executor;Landroid/os/CancellationSignal;Ljava/lang/Exception;)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :pswitch_0
    move-object v8, p1

    .line 28
    check-cast v2, Landroidx/credentials/playservices/CredentialProviderPlayServicesImpl;

    .line 29
    .line 30
    move-object v9, v1

    .line 31
    check-cast v9, Lml;

    .line 32
    .line 33
    iget-object v11, p0, Los;->X:Ljava/util/concurrent/Executor;

    .line 34
    .line 35
    iget-object v12, p0, Los;->W:Ljr;

    .line 36
    .line 37
    iget-object v10, p0, Los;->Y:Landroid/os/CancellationSignal;

    .line 38
    .line 39
    move-object v13, v8

    .line 40
    move-object v8, v2

    .line 41
    invoke-static/range {v8 .. v13}, Landroidx/credentials/playservices/CredentialProviderPlayServicesImpl;->$r8$lambda$1UTL-i4hwhJk_BYM4Zcx0ZRJ19w(Landroidx/credentials/playservices/CredentialProviderPlayServicesImpl;Lml;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljr;Ljava/lang/Exception;)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
