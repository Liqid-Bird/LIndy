.class public Lgn1;
.super Lfn1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public s:Lkh0;

.field public t:Lkh0;

.field public u:Lkh0;


# direct methods
.method public constructor <init>(Lon1;Landroid/view/WindowInsets;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lfn1;-><init>(Lon1;Landroid/view/WindowInsets;)V

    .line 2
    .line 3
    .line 4
    const/4 p1, 0x0

    .line 5
    iput-object p1, p0, Lgn1;->s:Lkh0;

    .line 6
    .line 7
    iput-object p1, p0, Lgn1;->t:Lkh0;

    .line 8
    .line 9
    iput-object p1, p0, Lgn1;->u:Lkh0;

    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public h()Lkh0;
    .locals 1

    .line 1
    iget-object v0, p0, Lgn1;->t:Lkh0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Ldn1;->c:Landroid/view/WindowInsets;

    .line 6
    .line 7
    invoke-static {v0}, La11;->e(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, Lkh0;->b(Landroid/graphics/Insets;)Lkh0;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lgn1;->t:Lkh0;

    .line 16
    .line 17
    :cond_0
    return-object v0
.end method

.method public j()Lkh0;
    .locals 1

    .line 1
    iget-object v0, p0, Lgn1;->s:Lkh0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Ldn1;->c:Landroid/view/WindowInsets;

    .line 6
    .line 7
    invoke-static {v0}, La11;->f(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, Lkh0;->b(Landroid/graphics/Insets;)Lkh0;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lgn1;->s:Lkh0;

    .line 16
    .line 17
    :cond_0
    return-object v0
.end method

.method public l()Lkh0;
    .locals 1

    .line 1
    iget-object v0, p0, Lgn1;->u:Lkh0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Ldn1;->c:Landroid/view/WindowInsets;

    .line 6
    .line 7
    invoke-static {v0}, La11;->a(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, Lkh0;->b(Landroid/graphics/Insets;)Lkh0;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iput-object v0, p0, Lgn1;->u:Lkh0;

    .line 16
    .line 17
    :cond_0
    return-object v0
.end method

.method public u(Lkh0;)V
    .locals 0

    .line 1
    return-void
.end method
