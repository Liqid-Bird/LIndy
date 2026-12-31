.class public Lcom/google/android/datatransport/cct/CctBackendFactory;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public create(Ldr;)Lnh1;
    .locals 2

    .line 1
    new-instance p0, Lik;

    .line 2
    .line 3
    move-object v0, p1

    .line 4
    check-cast v0, Lg7;

    .line 5
    .line 6
    iget-object v0, v0, Lg7;->a:Landroid/content/Context;

    .line 7
    .line 8
    check-cast p1, Lg7;

    .line 9
    .line 10
    iget-object v1, p1, Lg7;->b:Lo00;

    .line 11
    .line 12
    iget-object p1, p1, Lg7;->c:Lo00;

    .line 13
    .line 14
    invoke-direct {p0, v0, v1, p1}, Lik;-><init>(Landroid/content/Context;Lo00;Lo00;)V

    .line 15
    .line 16
    .line 17
    return-object p0
.end method
