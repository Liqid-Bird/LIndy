.class public final Lh0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;


# instance fields
.field public final synthetic a:Landroid/view/accessibility/AccessibilityManager;

.field public final synthetic b:Lio/flutter/view/e;


# direct methods
.method public constructor <init>(Lio/flutter/view/e;Landroid/view/accessibility/AccessibilityManager;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lh0;->a:Landroid/view/accessibility/AccessibilityManager;

    .line 5
    .line 6
    iput-object p1, p0, Lh0;->b:Lio/flutter/view/e;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onTouchExplorationStateChanged(Z)V
    .locals 4

    .line 1
    iget-object v0, p0, Lh0;->b:Lio/flutter/view/e;

    .line 2
    .line 3
    iget-boolean v1, v0, Lio/flutter/view/e;->t:Z

    .line 4
    .line 5
    if-eqz v1, :cond_0

    .line 6
    .line 7
    goto :goto_1

    .line 8
    :cond_0
    const/4 v1, 0x0

    .line 9
    if-nez p1, :cond_2

    .line 10
    .line 11
    iget-boolean v2, v0, Lio/flutter/view/e;->s:Z

    .line 12
    .line 13
    if-nez v2, :cond_1

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_1
    iput-boolean v1, v0, Lio/flutter/view/e;->s:Z

    .line 17
    .line 18
    sget-object v2, Lio/flutter/view/b;->ACCESSIBLE_NAVIGATION:Lio/flutter/view/b;

    .line 19
    .line 20
    invoke-virtual {v0, v2, v1}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 21
    .line 22
    .line 23
    :goto_0
    iget-object v2, v0, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 24
    .line 25
    if-eqz v2, :cond_2

    .line 26
    .line 27
    iget v2, v2, Lio/flutter/view/d;->b:I

    .line 28
    .line 29
    const/16 v3, 0x100

    .line 30
    .line 31
    invoke-virtual {v0, v2, v3}, Lio/flutter/view/e;->g(II)V

    .line 32
    .line 33
    .line 34
    const/4 v2, 0x0

    .line 35
    iput-object v2, v0, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 36
    .line 37
    :cond_2
    iget-object v0, v0, Lio/flutter/view/e;->r:Ld50;

    .line 38
    .line 39
    if-eqz v0, :cond_5

    .line 40
    .line 41
    iget-object p0, p0, Lh0;->a:Landroid/view/accessibility/AccessibilityManager;

    .line 42
    .line 43
    invoke-virtual {p0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    iget-object v0, v0, Ld50;->W:Ljava/lang/Object;

    .line 48
    .line 49
    check-cast v0, Lt60;

    .line 50
    .line 51
    iget-object v2, v0, Lt60;->g0:Lv40;

    .line 52
    .line 53
    iget-object v2, v2, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 54
    .line 55
    iget-object v2, v2, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 56
    .line 57
    invoke-virtual {v2}, Lio/flutter/embedding/engine/FlutterJNI;->getIsSoftwareRenderingEnabled()Z

    .line 58
    .line 59
    .line 60
    move-result v2

    .line 61
    if-nez v2, :cond_4

    .line 62
    .line 63
    if-nez p0, :cond_3

    .line 64
    .line 65
    if-nez p1, :cond_3

    .line 66
    .line 67
    const/4 v1, 0x1

    .line 68
    :cond_3
    invoke-virtual {v0, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :cond_4
    invoke-virtual {v0, v1}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 73
    .line 74
    .line 75
    :cond_5
    :goto_1
    return-void
.end method
