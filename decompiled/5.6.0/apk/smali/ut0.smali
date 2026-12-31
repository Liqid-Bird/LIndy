.class public final Lut0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/lang/Runnable;

.field public final b:Lcf1;


# direct methods
.method public constructor <init>(Ljava/lang/Runnable;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lut0;->a:Ljava/lang/Runnable;

    .line 5
    .line 6
    new-instance p1, Ly1;

    .line 7
    .line 8
    const/16 v0, 0x10

    .line 9
    .line 10
    invoke-direct {p1, v0, p0}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    new-instance v0, Lcf1;

    .line 14
    .line 15
    invoke-direct {v0, p1}, Lcf1;-><init>(Lj90;)V

    .line 16
    .line 17
    .line 18
    iput-object v0, p0, Lut0;->b:Lcf1;

    .line 19
    .line 20
    return-void
.end method


# virtual methods
.method public final a()Lst0;
    .locals 0

    .line 1
    iget-object p0, p0, Lut0;->b:Lcf1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lst0;

    .line 8
    .line 9
    return-object p0
.end method

.method public final b(Landroid/window/OnBackInvokedDispatcher;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Lut0;->a()Lst0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v0, v0, Lst0;->c:Lx0;

    .line 6
    .line 7
    new-instance v1, Lnt0;

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    invoke-direct {v1, p1, v2}, Lnt0;-><init>(Landroid/window/OnBackInvokedDispatcher;I)V

    .line 11
    .line 12
    .line 13
    const/4 v3, 0x1

    .line 14
    invoke-virtual {v0, v1, v3}, Lx0;->h(Lnt0;I)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Lut0;->a()Lst0;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    iget-object p0, p0, Lst0;->c:Lx0;

    .line 22
    .line 23
    new-instance v0, Lnt0;

    .line 24
    .line 25
    const v1, 0xf4240

    .line 26
    .line 27
    .line 28
    invoke-direct {v0, p1, v1}, Lnt0;-><init>(Landroid/window/OnBackInvokedDispatcher;I)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0, v0, v2}, Lx0;->h(Lnt0;I)V

    .line 32
    .line 33
    .line 34
    return-void
.end method
