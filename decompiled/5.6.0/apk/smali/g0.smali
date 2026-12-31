.class public final Lg0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;


# instance fields
.field public final synthetic a:Lio/flutter/view/e;


# direct methods
.method public constructor <init>(Lio/flutter/view/e;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lg0;->a:Lio/flutter/view/e;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onAccessibilityStateChanged(Z)V
    .locals 4

    .line 1
    iget-object p0, p0, Lg0;->a:Lio/flutter/view/e;

    .line 2
    .line 3
    iget-object v0, p0, Lio/flutter/view/e;->b:Lo4;

    .line 4
    .line 5
    iget-boolean v1, p0, Lio/flutter/view/e;->t:Z

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    goto :goto_3

    .line 10
    :cond_0
    const/4 v1, 0x1

    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    iget-object v0, v0, Lo4;->X:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Lio/flutter/embedding/engine/FlutterJNI;

    .line 17
    .line 18
    invoke-virtual {v0, v1}, Lio/flutter/embedding/engine/FlutterJNI;->setSemanticsEnabled(Z)V

    .line 19
    .line 20
    .line 21
    goto :goto_1

    .line 22
    :cond_1
    iget-boolean v3, p0, Lio/flutter/view/e;->s:Z

    .line 23
    .line 24
    if-nez v3, :cond_2

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_2
    iput-boolean v2, p0, Lio/flutter/view/e;->s:Z

    .line 28
    .line 29
    sget-object v3, Lio/flutter/view/b;->ACCESSIBLE_NAVIGATION:Lio/flutter/view/b;

    .line 30
    .line 31
    invoke-virtual {p0, v3, v2}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 32
    .line 33
    .line 34
    :goto_0
    iget-object v0, v0, Lo4;->X:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v0, Lio/flutter/embedding/engine/FlutterJNI;

    .line 37
    .line 38
    invoke-virtual {v0, v2}, Lio/flutter/embedding/engine/FlutterJNI;->setSemanticsEnabled(Z)V

    .line 39
    .line 40
    .line 41
    :goto_1
    iget-object v0, p0, Lio/flutter/view/e;->r:Ld50;

    .line 42
    .line 43
    if-eqz v0, :cond_5

    .line 44
    .line 45
    iget-object p0, p0, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 46
    .line 47
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    iget-object v0, v0, Ld50;->W:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast v0, Lt60;

    .line 54
    .line 55
    iget-object v3, v0, Lt60;->g0:Lv40;

    .line 56
    .line 57
    iget-object v3, v3, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 58
    .line 59
    iget-object v3, v3, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 60
    .line 61
    invoke-virtual {v3}, Lio/flutter/embedding/engine/FlutterJNI;->getIsSoftwareRenderingEnabled()Z

    .line 62
    .line 63
    .line 64
    move-result v3

    .line 65
    if-nez v3, :cond_4

    .line 66
    .line 67
    if-nez p1, :cond_3

    .line 68
    .line 69
    if-nez p0, :cond_3

    .line 70
    .line 71
    goto :goto_2

    .line 72
    :cond_3
    move v1, v2

    .line 73
    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 74
    .line 75
    .line 76
    return-void

    .line 77
    :cond_4
    invoke-virtual {v0, v2}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 78
    .line 79
    .line 80
    :cond_5
    :goto_3
    return-void
.end method
