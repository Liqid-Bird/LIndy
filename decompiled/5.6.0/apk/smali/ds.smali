.class public final synthetic Lds;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lzt0;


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
    iput p5, p0, Lds;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lds;->Z:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lds;->W:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lds;->X:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p4, p0, Lds;->Y:Ljava/lang/Object;

    .line 10
    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final onFailure(Ljava/lang/Exception;)V
    .locals 4

    .line 1
    iget v0, p0, Lds;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lds;->Y:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lds;->X:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object v3, p0, Lds;->W:Ljava/lang/Object;

    .line 8
    .line 9
    iget-object p0, p0, Lds;->Z:Ljava/lang/Object;

    .line 10
    .line 11
    packed-switch v0, :pswitch_data_0

    .line 12
    .line 13
    .line 14
    check-cast p0, Lbr0;

    .line 15
    .line 16
    check-cast v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 17
    .line 18
    check-cast v2, Lm01;

    .line 19
    .line 20
    check-cast v1, Ll61;

    .line 21
    .line 22
    invoke-static {v3, v2, v1}, Lbr0;->a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V

    .line 23
    .line 24
    .line 25
    iget-object p0, p0, Lbr0;->d:Ldr0;

    .line 26
    .line 27
    invoke-virtual {p1}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    if-nez v0, :cond_0

    .line 32
    .line 33
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    :cond_0
    invoke-virtual {p0, v0}, Ldr0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :pswitch_0
    check-cast p0, Landroidx/credentials/playservices/CredentialProviderPlayServicesImpl;

    .line 42
    .line 43
    check-cast v3, Landroid/os/CancellationSignal;

    .line 44
    .line 45
    check-cast v2, Ljava/util/concurrent/Executor;

    .line 46
    .line 47
    check-cast v1, Ljr;

    .line 48
    .line 49
    invoke-static {p0, v3, v2, v1, p1}, Landroidx/credentials/playservices/CredentialProviderPlayServicesImpl;->$r8$lambda$KPnyPsbzUo0kEQwputkdgA68I1Y(Landroidx/credentials/playservices/CredentialProviderPlayServicesImpl;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljr;Ljava/lang/Exception;)V

    .line 50
    .line 51
    .line 52
    return-void

    .line 53
    :pswitch_1
    check-cast p0, Landroidx/credentials/playservices/controllers/identitycredentials/getdigitalcredential/CredentialProviderGetDigitalCredentialController;

    .line 54
    .line 55
    check-cast v3, Landroid/os/CancellationSignal;

    .line 56
    .line 57
    check-cast v2, Ljava/util/concurrent/Executor;

    .line 58
    .line 59
    check-cast v1, Ljr;

    .line 60
    .line 61
    invoke-static {p0, v3, v2, v1, p1}, Landroidx/credentials/playservices/controllers/identitycredentials/getdigitalcredential/CredentialProviderGetDigitalCredentialController;->$r8$lambda$g1NK9BtcsObnn4c8oTppRxi0Lyw(Landroidx/credentials/playservices/controllers/identitycredentials/getdigitalcredential/CredentialProviderGetDigitalCredentialController;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Ljr;Ljava/lang/Exception;)V

    .line 62
    .line 63
    .line 64
    return-void

    .line 65
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
