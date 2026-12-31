.class public final Ly70;
.super Lmd2;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lyt0;
.implements Lam1;
.implements Lvt0;
.implements Lg41;
.implements Lo80;


# instance fields
.field public final V:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

.field public final W:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

.field public final X:Landroid/os/Handler;

.field public final Y:Lk80;

.field public final synthetic Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 5
    .line 6
    new-instance v0, Landroid/os/Handler;

    .line 7
    .line 8
    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    .line 9
    .line 10
    .line 11
    iput-object p1, p0, Ly70;->V:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 12
    .line 13
    iput-object p1, p0, Ly70;->W:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 14
    .line 15
    iput-object v0, p0, Ly70;->X:Landroid/os/Handler;

    .line 16
    .line 17
    new-instance p1, Lk80;

    .line 18
    .line 19
    invoke-direct {p1}, Lk80;-><init>()V

    .line 20
    .line 21
    .line 22
    iput-object p1, p0, Ly70;->Y:Lk80;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final a()Lut0;
    .locals 0

    .line 1
    iget-object p0, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 2
    .line 3
    invoke-virtual {p0}, Lrn;->a()Lut0;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final b()Ld21;
    .locals 0

    .line 1
    iget-object p0, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 2
    .line 3
    iget-object p0, p0, Lrn;->Y:Ld3;

    .line 4
    .line 5
    iget-object p0, p0, Ld3;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Ld21;

    .line 8
    .line 9
    return-object p0
.end method

.method public final c(Lpo;)V
    .locals 0

    .line 1
    iget-object p0, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lrn;->c(Lpo;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final d(Lpo;)V
    .locals 0

    .line 1
    iget-object p0, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lrn;->d(Lpo;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final e()V
    .locals 0

    .line 1
    return-void
.end method

.method public final f()Lzl1;
    .locals 0

    .line 1
    iget-object p0, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 2
    .line 3
    invoke-virtual {p0}, Lrn;->f()Lzl1;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final g()Lam0;
    .locals 0

    .line 1
    iget-object p0, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->p0:Lam0;

    .line 4
    .line 5
    return-object p0
.end method

.method public final h(I)Landroid/view/View;
    .locals 0

    .line 1
    iget-object p0, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final i()Z
    .locals 0

    .line 1
    iget-object p0, p0, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 2
    .line 3
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    if-eqz p0, :cond_0

    .line 14
    .line 15
    const/4 p0, 0x1

    .line 16
    return p0

    .line 17
    :cond_0
    const/4 p0, 0x0

    .line 18
    return p0
.end method
