.class public final Lsm0;
.super Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic a:Lj01;

.field public final synthetic b:Lg60;


# direct methods
.method public constructor <init>(Lj01;Lg60;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lsm0;->a:Lj01;

    .line 2
    .line 3
    iput-object p2, p0, Lsm0;->b:Lg60;

    .line 4
    .line 5
    invoke-direct {p0}, Landroid/hardware/biometrics/BiometricPrompt$AuthenticationCallback;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onAuthenticationError(ILjava/lang/CharSequence;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lsm0;->b:Lg60;

    .line 2
    .line 3
    const/4 p2, 0x0

    .line 4
    iget-object p0, p0, Lsm0;->a:Lj01;

    .line 5
    .line 6
    invoke-static {p0, p1, p2}, Luo;->b(Lj01;Lg60;Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final onAuthenticationSucceeded(Landroid/hardware/biometrics/BiometricPrompt$AuthenticationResult;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lsm0;->b:Lg60;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    iget-object p0, p0, Lsm0;->a:Lj01;

    .line 5
    .line 6
    invoke-static {p0, p1, v0}, Luo;->b(Lj01;Lg60;Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
