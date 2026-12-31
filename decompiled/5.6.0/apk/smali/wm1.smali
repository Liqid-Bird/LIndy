.class public Lwm1;
.super Lcn1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final c:Landroid/view/WindowInsets$Builder;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lcn1;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {}, La11;->b()Landroid/view/WindowInsets$Builder;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    iput-object v0, p0, Lwm1;->c:Landroid/view/WindowInsets$Builder;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public b()Lon1;
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcn1;->a()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lwm1;->c:Landroid/view/WindowInsets$Builder;

    .line 5
    .line 6
    invoke-static {v0}, La11;->c(Landroid/view/WindowInsets$Builder;)Landroid/view/WindowInsets;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const/4 v1, 0x0

    .line 11
    invoke-static {v1, v0}, Lon1;->a(Landroid/view/View;Landroid/view/WindowInsets;)Lon1;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    iget-object v2, v0, Lon1;->a:Lln1;

    .line 16
    .line 17
    invoke-virtual {v2, v1}, Lln1;->s([Lkh0;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2, v1}, Lln1;->r(Lhx;)V

    .line 21
    .line 22
    .line 23
    iget-object v1, p0, Lcn1;->a:[[Landroid/graphics/Rect;

    .line 24
    .line 25
    invoke-virtual {v2, v1}, Lln1;->w([[Landroid/graphics/Rect;)V

    .line 26
    .line 27
    .line 28
    iget-object p0, p0, Lcn1;->b:[[Landroid/graphics/Rect;

    .line 29
    .line 30
    invoke-virtual {v2, p0}, Lln1;->x([[Landroid/graphics/Rect;)V

    .line 31
    .line 32
    .line 33
    return-object v0
.end method
