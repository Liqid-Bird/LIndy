.class public final Lq0;
.super Landroid/database/ContentObserver;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lio/flutter/view/b;

.field public final synthetic b:Lio/flutter/view/e;

.field public final synthetic c:I

.field public final synthetic d:Lio/flutter/view/e;


# direct methods
.method public constructor <init>(Lio/flutter/view/e;Lio/flutter/view/b;I)V
    .locals 0

    .line 1
    iput p3, p0, Lq0;->c:I

    .line 2
    .line 3
    iput-object p1, p0, Lq0;->d:Lio/flutter/view/e;

    .line 4
    .line 5
    iput-object p1, p0, Lq0;->b:Lio/flutter/view/e;

    .line 6
    .line 7
    new-instance p1, Landroid/os/Handler;

    .line 8
    .line 9
    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    .line 10
    .line 11
    .line 12
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 13
    .line 14
    .line 15
    iput-object p2, p0, Lq0;->a:Lio/flutter/view/b;

    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 4

    .line 1
    iget v0, p0, Lq0;->c:I

    .line 2
    .line 3
    iget-object p0, p0, Lq0;->d:Lio/flutter/view/e;

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    const/4 v2, 0x0

    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    :try_start_0
    iget-object p0, p0, Lio/flutter/view/e;->f:Landroid/content/ContentResolver;

    .line 11
    .line 12
    const-string v0, "accessibility_display_inversion_enabled"

    .line 13
    .line 14
    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    .line 15
    .line 16
    .line 17
    move-result p0
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    if-ne p0, v1, :cond_0

    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catch_0
    :cond_0
    move v1, v2

    .line 22
    :goto_0
    return v1

    .line 23
    :pswitch_0
    iget-object p0, p0, Lio/flutter/view/e;->f:Landroid/content/ContentResolver;

    .line 24
    .line 25
    const-string v0, "transition_animation_scale"

    .line 26
    .line 27
    const/high16 v3, 0x3f800000    # 1.0f

    .line 28
    .line 29
    invoke-static {p0, v0, v3}, Landroid/provider/Settings$Global;->getFloat(Landroid/content/ContentResolver;Ljava/lang/String;F)F

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    const/4 v0, 0x0

    .line 34
    cmpl-float p0, p0, v0

    .line 35
    .line 36
    if-nez p0, :cond_1

    .line 37
    .line 38
    goto :goto_1

    .line 39
    :cond_1
    move v1, v2

    .line 40
    :goto_1
    return v1

    .line 41
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final onChange(Z)V
    .locals 1

    const/4 v0, 0x0

    .line 18
    invoke-virtual {p0, p1, v0}, Lq0;->onChange(ZLandroid/net/Uri;)V

    return-void
.end method

.method public final onChange(ZLandroid/net/Uri;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lq0;->b:Lio/flutter/view/e;

    .line 2
    .line 3
    iget-boolean p2, p1, Lio/flutter/view/e;->t:Z

    .line 4
    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object p2, p0, Lq0;->a:Lio/flutter/view/b;

    .line 9
    .line 10
    invoke-virtual {p0}, Lq0;->a()Z

    .line 11
    .line 12
    .line 13
    move-result p0

    .line 14
    invoke-virtual {p1, p2, p0}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 15
    .line 16
    .line 17
    return-void
.end method
