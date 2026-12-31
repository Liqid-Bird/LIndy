.class public final synthetic Les;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lj90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/util/concurrent/Executor;

.field public final synthetic X:Ljr;

.field public final synthetic Y:Lfb0;


# direct methods
.method public synthetic constructor <init>(Ljava/util/concurrent/Executor;Ljr;Lfb0;I)V
    .locals 0

    .line 1
    iput p4, p0, Les;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Les;->W:Ljava/util/concurrent/Executor;

    .line 4
    .line 5
    iput-object p2, p0, Les;->X:Ljr;

    .line 6
    .line 7
    iput-object p3, p0, Les;->Y:Lfb0;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 3

    .line 1
    iget v0, p0, Les;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Les;->Y:Lfb0;

    .line 4
    .line 5
    iget-object v2, p0, Les;->X:Ljr;

    .line 6
    .line 7
    iget-object p0, p0, Les;->W:Ljava/util/concurrent/Executor;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    invoke-static {p0, v2, v1}, Landroidx/credentials/playservices/controllers/ResponseUtils$Companion;->$r8$lambda$udknnXJUkCi6PtqNHxZRjz-MAXc(Ljava/util/concurrent/Executor;Ljr;Lfb0;)Lkotlin/Unit;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0

    .line 17
    :pswitch_0
    invoke-static {p0, v2, v1}, Landroidx/credentials/playservices/controllers/identitycredentials/getdigitalcredential/CredentialProviderGetDigitalCredentialController;->$r8$lambda$VgFJQVU0Mq3s0QE5EFmAIP_MF3Q(Ljava/util/concurrent/Executor;Ljr;Lfb0;)Lkotlin/Unit;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0

    .line 22
    nop

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
