.class public final Lio/flutter/view/e;
.super Landroid/view/accessibility/AccessibilityNodeProvider;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final A:I

.field public static final B:[Lr0;

.field public static final C:I

.field public static final D:I

.field public static final E:I

.field public static final z:I


# instance fields
.field public final a:Landroid/view/View;

.field public final b:Lo4;

.field public final c:Landroid/view/accessibility/AccessibilityManager;

.field public final d:Lio/flutter/view/AccessibilityViewEmbedder;

.field public final e:Liw0;

.field public final f:Landroid/content/ContentResolver;

.field public final g:Ljava/util/HashMap;

.field public final h:Ljava/util/HashMap;

.field public i:Lio/flutter/view/d;

.field public j:Ljava/lang/Integer;

.field public k:I

.field public l:Ljava/lang/String;

.field public m:Lio/flutter/view/d;

.field public n:Lio/flutter/view/d;

.field public o:Lio/flutter/view/d;

.field public final p:Ljava/util/ArrayList;

.field public q:I

.field public r:Ld50;

.field public s:Z

.field public t:Z

.field public final u:Lg0;

.field public final v:Lh0;

.field public final w:Ljava/lang/Object;

.field public final x:Lq0;

.field public final y:Lq0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Lj0;->SCROLL_RIGHT:Lj0;

    .line 2
    .line 3
    iget v0, v0, Lj0;->value:I

    .line 4
    .line 5
    sget-object v1, Lj0;->SCROLL_LEFT:Lj0;

    .line 6
    .line 7
    iget v1, v1, Lj0;->value:I

    .line 8
    .line 9
    or-int/2addr v0, v1

    .line 10
    sget-object v1, Lj0;->SCROLL_UP:Lj0;

    .line 11
    .line 12
    iget v1, v1, Lj0;->value:I

    .line 13
    .line 14
    or-int/2addr v0, v1

    .line 15
    sget-object v1, Lj0;->SCROLL_DOWN:Lj0;

    .line 16
    .line 17
    iget v1, v1, Lj0;->value:I

    .line 18
    .line 19
    or-int/2addr v0, v1

    .line 20
    sput v0, Lio/flutter/view/e;->z:I

    .line 21
    .line 22
    sget-object v0, Lio/flutter/view/c;->HAS_CHECKED_STATE:Lio/flutter/view/c;

    .line 23
    .line 24
    iget v0, v0, Lio/flutter/view/c;->value:I

    .line 25
    .line 26
    sget-object v1, Lio/flutter/view/c;->IS_CHECKED:Lio/flutter/view/c;

    .line 27
    .line 28
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 29
    .line 30
    or-int/2addr v0, v1

    .line 31
    sget-object v1, Lio/flutter/view/c;->IS_SELECTED:Lio/flutter/view/c;

    .line 32
    .line 33
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 34
    .line 35
    or-int/2addr v0, v1

    .line 36
    sget-object v1, Lio/flutter/view/c;->IS_TEXT_FIELD:Lio/flutter/view/c;

    .line 37
    .line 38
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 39
    .line 40
    or-int/2addr v0, v1

    .line 41
    sget-object v1, Lio/flutter/view/c;->IS_FOCUSED:Lio/flutter/view/c;

    .line 42
    .line 43
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 44
    .line 45
    or-int/2addr v0, v1

    .line 46
    sget-object v1, Lio/flutter/view/c;->HAS_ENABLED_STATE:Lio/flutter/view/c;

    .line 47
    .line 48
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 49
    .line 50
    or-int/2addr v0, v1

    .line 51
    sget-object v1, Lio/flutter/view/c;->IS_ENABLED:Lio/flutter/view/c;

    .line 52
    .line 53
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 54
    .line 55
    or-int/2addr v0, v1

    .line 56
    sget-object v1, Lio/flutter/view/c;->IS_IN_MUTUALLY_EXCLUSIVE_GROUP:Lio/flutter/view/c;

    .line 57
    .line 58
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 59
    .line 60
    or-int/2addr v0, v1

    .line 61
    sget-object v1, Lio/flutter/view/c;->HAS_TOGGLED_STATE:Lio/flutter/view/c;

    .line 62
    .line 63
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 64
    .line 65
    or-int/2addr v0, v1

    .line 66
    sget-object v1, Lio/flutter/view/c;->IS_TOGGLED:Lio/flutter/view/c;

    .line 67
    .line 68
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 69
    .line 70
    or-int/2addr v0, v1

    .line 71
    sget-object v1, Lio/flutter/view/c;->IS_FOCUSABLE:Lio/flutter/view/c;

    .line 72
    .line 73
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 74
    .line 75
    or-int/2addr v0, v1

    .line 76
    sget-object v1, Lio/flutter/view/c;->IS_SLIDER:Lio/flutter/view/c;

    .line 77
    .line 78
    iget v1, v1, Lio/flutter/view/c;->value:I

    .line 79
    .line 80
    or-int/2addr v0, v1

    .line 81
    sput v0, Lio/flutter/view/e;->A:I

    .line 82
    .line 83
    invoke-static {}, Lr0;->values()[Lr0;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    sput-object v0, Lio/flutter/view/e;->B:[Lr0;

    .line 88
    .line 89
    const v0, 0xff00001

    .line 90
    .line 91
    .line 92
    sput v0, Lio/flutter/view/e;->C:I

    .line 93
    .line 94
    const/4 v0, -0x1

    .line 95
    sput v0, Lio/flutter/view/e;->D:I

    .line 96
    .line 97
    sget-object v0, Lj0;->DID_GAIN_ACCESSIBILITY_FOCUS:Lj0;

    .line 98
    .line 99
    iget v0, v0, Lj0;->value:I

    .line 100
    .line 101
    sget-object v1, Lj0;->DID_LOSE_ACCESSIBILITY_FOCUS:Lj0;

    .line 102
    .line 103
    iget v1, v1, Lj0;->value:I

    .line 104
    .line 105
    and-int/2addr v0, v1

    .line 106
    sget-object v1, Lj0;->SHOW_ON_SCREEN:Lj0;

    .line 107
    .line 108
    iget v1, v1, Lj0;->value:I

    .line 109
    .line 110
    and-int/2addr v0, v1

    .line 111
    sput v0, Lio/flutter/view/e;->E:I

    .line 112
    .line 113
    return-void
.end method

.method public constructor <init>(Landroid/view/View;Lo4;Landroid/view/accessibility/AccessibilityManager;Landroid/content/ContentResolver;Liw0;)V
    .locals 4

    .line 1
    new-instance v0, Lio/flutter/view/AccessibilityViewEmbedder;

    .line 2
    .line 3
    const/high16 v1, 0x10000

    .line 4
    .line 5
    invoke-direct {v0, p1, v1}, Lio/flutter/view/AccessibilityViewEmbedder;-><init>(Landroid/view/View;I)V

    .line 6
    .line 7
    .line 8
    invoke-direct {p0}, Landroid/view/accessibility/AccessibilityNodeProvider;-><init>()V

    .line 9
    .line 10
    .line 11
    new-instance v1, Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lio/flutter/view/e;->g:Ljava/util/HashMap;

    .line 17
    .line 18
    new-instance v1, Ljava/util/HashMap;

    .line 19
    .line 20
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lio/flutter/view/e;->h:Ljava/util/HashMap;

    .line 24
    .line 25
    const/4 v1, 0x0

    .line 26
    iput v1, p0, Lio/flutter/view/e;->k:I

    .line 27
    .line 28
    new-instance v2, Ljava/util/ArrayList;

    .line 29
    .line 30
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 31
    .line 32
    .line 33
    iput-object v2, p0, Lio/flutter/view/e;->p:Ljava/util/ArrayList;

    .line 34
    .line 35
    iput v1, p0, Lio/flutter/view/e;->q:I

    .line 36
    .line 37
    iput-boolean v1, p0, Lio/flutter/view/e;->s:Z

    .line 38
    .line 39
    iput-boolean v1, p0, Lio/flutter/view/e;->t:Z

    .line 40
    .line 41
    new-instance v2, Lio/flutter/view/a;

    .line 42
    .line 43
    invoke-direct {v2, p0}, Lio/flutter/view/a;-><init>(Lio/flutter/view/e;)V

    .line 44
    .line 45
    .line 46
    new-instance v3, Lg0;

    .line 47
    .line 48
    invoke-direct {v3, p0}, Lg0;-><init>(Lio/flutter/view/e;)V

    .line 49
    .line 50
    .line 51
    iput-object v3, p0, Lio/flutter/view/e;->u:Lg0;

    .line 52
    .line 53
    iput-object p1, p0, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 54
    .line 55
    iput-object p2, p0, Lio/flutter/view/e;->b:Lo4;

    .line 56
    .line 57
    iput-object p3, p0, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 58
    .line 59
    iput-object p4, p0, Lio/flutter/view/e;->f:Landroid/content/ContentResolver;

    .line 60
    .line 61
    iput-object v0, p0, Lio/flutter/view/e;->d:Lio/flutter/view/AccessibilityViewEmbedder;

    .line 62
    .line 63
    iput-object p5, p0, Lio/flutter/view/e;->e:Liw0;

    .line 64
    .line 65
    iput-object v2, p2, Lo4;->Y:Ljava/lang/Object;

    .line 66
    .line 67
    iget-object p2, p2, Lo4;->X:Ljava/lang/Object;

    .line 68
    .line 69
    check-cast p2, Lio/flutter/embedding/engine/FlutterJNI;

    .line 70
    .line 71
    invoke-virtual {p2, v2}, Lio/flutter/embedding/engine/FlutterJNI;->setAccessibilityDelegate(Ll50;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p3}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 75
    .line 76
    .line 77
    move-result p2

    .line 78
    invoke-virtual {v3, p2}, Lg0;->onAccessibilityStateChanged(Z)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {p3, v3}, Landroid/view/accessibility/AccessibilityManager;->addAccessibilityStateChangeListener(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z

    .line 82
    .line 83
    .line 84
    new-instance p2, Lh0;

    .line 85
    .line 86
    invoke-direct {p2, p0, p3}, Lh0;-><init>(Lio/flutter/view/e;Landroid/view/accessibility/AccessibilityManager;)V

    .line 87
    .line 88
    .line 89
    iput-object p2, p0, Lio/flutter/view/e;->v:Lh0;

    .line 90
    .line 91
    invoke-virtual {p3}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    invoke-virtual {p2, v0}, Lh0;->onTouchExplorationStateChanged(Z)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p3, p2}, Landroid/view/accessibility/AccessibilityManager;->addTouchExplorationStateChangeListener(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Z

    .line 99
    .line 100
    .line 101
    iget p2, p0, Lio/flutter/view/e;->k:I

    .line 102
    .line 103
    sget-object p3, Lio/flutter/view/b;->NO_ANNOUNCE:Lio/flutter/view/b;

    .line 104
    .line 105
    iget p3, p3, Lio/flutter/view/b;->value:I

    .line 106
    .line 107
    or-int/2addr p2, p3

    .line 108
    iput p2, p0, Lio/flutter/view/e;->k:I

    .line 109
    .line 110
    new-instance p2, Lq0;

    .line 111
    .line 112
    sget-object p3, Lio/flutter/view/b;->DISABLE_ANIMATIONS:Lio/flutter/view/b;

    .line 113
    .line 114
    invoke-direct {p2, p0, p3, v1}, Lq0;-><init>(Lio/flutter/view/e;Lio/flutter/view/b;I)V

    .line 115
    .line 116
    .line 117
    iput-object p2, p0, Lio/flutter/view/e;->y:Lq0;

    .line 118
    .line 119
    iget-object p3, p2, Lq0;->a:Lio/flutter/view/b;

    .line 120
    .line 121
    invoke-virtual {p2}, Lq0;->a()Z

    .line 122
    .line 123
    .line 124
    move-result v0

    .line 125
    invoke-virtual {p0, p3, v0}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 126
    .line 127
    .line 128
    const-string p3, "transition_animation_scale"

    .line 129
    .line 130
    invoke-static {p3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 131
    .line 132
    .line 133
    move-result-object p3

    .line 134
    invoke-virtual {p4, p3, v1, p2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 135
    .line 136
    .line 137
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 138
    .line 139
    const/16 p3, 0x1f

    .line 140
    .line 141
    if-lt p2, p3, :cond_1

    .line 142
    .line 143
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 144
    .line 145
    .line 146
    move-result-object p2

    .line 147
    if-nez p2, :cond_0

    .line 148
    .line 149
    goto :goto_1

    .line 150
    :cond_0
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 151
    .line 152
    .line 153
    move-result-object p2

    .line 154
    invoke-virtual {p2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 155
    .line 156
    .line 157
    move-result-object p2

    .line 158
    invoke-static {p2}, Ll0;->a(Landroid/content/res/Configuration;)Z

    .line 159
    .line 160
    .line 161
    move-result p2
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    .line 162
    goto :goto_0

    .line 163
    :catch_0
    move p2, v1

    .line 164
    :goto_0
    sget-object p3, Lio/flutter/view/b;->BOLD_TEXT:Lio/flutter/view/b;

    .line 165
    .line 166
    invoke-virtual {p0, p3, p2}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 167
    .line 168
    .line 169
    :cond_1
    :goto_1
    new-instance p2, Lq0;

    .line 170
    .line 171
    sget-object p3, Lio/flutter/view/b;->INVERT_COLORS:Lio/flutter/view/b;

    .line 172
    .line 173
    const/4 v0, 0x1

    .line 174
    invoke-direct {p2, p0, p3, v0}, Lq0;-><init>(Lio/flutter/view/e;Lio/flutter/view/b;I)V

    .line 175
    .line 176
    .line 177
    iput-object p2, p0, Lio/flutter/view/e;->x:Lq0;

    .line 178
    .line 179
    iget-object p3, p2, Lq0;->a:Lio/flutter/view/b;

    .line 180
    .line 181
    invoke-virtual {p2}, Lq0;->a()Z

    .line 182
    .line 183
    .line 184
    move-result v0

    .line 185
    invoke-virtual {p0, p3, v0}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 186
    .line 187
    .line 188
    const-string p3, "accessibility_display_inversion_enabled"

    .line 189
    .line 190
    invoke-static {p3}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 191
    .line 192
    .line 193
    move-result-object p3

    .line 194
    invoke-virtual {p4, p3, v1, p2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 195
    .line 196
    .line 197
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 198
    .line 199
    const/16 p3, 0x22

    .line 200
    .line 201
    if-lt p2, p3, :cond_2

    .line 202
    .line 203
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 204
    .line 205
    .line 206
    move-result-object p1

    .line 207
    invoke-static {p1, p0}, Lo0;->b(Landroid/content/Context;Lio/flutter/view/e;)Ljava/lang/Object;

    .line 208
    .line 209
    .line 210
    move-result-object p1

    .line 211
    iput-object p1, p0, Lio/flutter/view/e;->w:Ljava/lang/Object;

    .line 212
    .line 213
    invoke-virtual {p0}, Lio/flutter/view/e;->j()V

    .line 214
    .line 215
    .line 216
    goto :goto_2

    .line 217
    :cond_2
    const/4 p1, 0x0

    .line 218
    iput-object p1, p0, Lio/flutter/view/e;->w:Ljava/lang/Object;

    .line 219
    .line 220
    :goto_2
    invoke-interface {p5, p0}, Liw0;->b(Lio/flutter/view/e;)V

    .line 221
    .line 222
    .line 223
    return-void
.end method

.method public static c(Ljava/nio/ByteBuffer;[Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->getInt()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    sget v0, Lio/flutter/view/e;->D:I

    .line 6
    .line 7
    if-ne p0, v0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x0

    .line 10
    return-object p0

    .line 11
    :cond_0
    aget-object p0, p1, p0

    .line 12
    .line 13
    return-object p0
.end method


# virtual methods
.method public final a(I)Lp0;
    .locals 2

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object p0, p0, Lio/flutter/view/e;->h:Ljava/util/HashMap;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lp0;

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    new-instance v0, Lp0;

    .line 16
    .line 17
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 18
    .line 19
    .line 20
    const/4 v1, -0x1

    .line 21
    iput v1, v0, Lp0;->c:I

    .line 22
    .line 23
    iput p1, v0, Lp0;->b:I

    .line 24
    .line 25
    sget v1, Lio/flutter/view/e;->C:I

    .line 26
    .line 27
    add-int/2addr v1, p1

    .line 28
    iput v1, v0, Lp0;->a:I

    .line 29
    .line 30
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    :cond_0
    return-object v0
.end method

.method public final b(I)Lio/flutter/view/d;
    .locals 2

    .line 1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lio/flutter/view/e;->g:Ljava/util/HashMap;

    .line 6
    .line 7
    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    check-cast v0, Lio/flutter/view/d;

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    new-instance v0, Lio/flutter/view/d;

    .line 16
    .line 17
    invoke-direct {v0, p0}, Lio/flutter/view/d;-><init>(Lio/flutter/view/e;)V

    .line 18
    .line 19
    .line 20
    iput p1, v0, Lio/flutter/view/d;->b:I

    .line 21
    .line 22
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object p0

    .line 26
    invoke-virtual {v1, p0, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    :cond_0
    return-object v0
.end method

.method public final createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 17

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move/from16 v1, p1

    .line 4
    .line 5
    iget-boolean v2, v0, Lio/flutter/view/e;->s:Z

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    if-ne v2, v3, :cond_0

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iput-boolean v3, v0, Lio/flutter/view/e;->s:Z

    .line 12
    .line 13
    sget-object v2, Lio/flutter/view/b;->ACCESSIBLE_NAVIGATION:Lio/flutter/view/b;

    .line 14
    .line 15
    invoke-virtual {v0, v2, v3}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 16
    .line 17
    .line 18
    :goto_0
    const/high16 v2, 0x10000

    .line 19
    .line 20
    if-lt v1, v2, :cond_1

    .line 21
    .line 22
    iget-object v0, v0, Lio/flutter/view/e;->d:Lio/flutter/view/AccessibilityViewEmbedder;

    .line 23
    .line 24
    invoke-virtual {v0, v1}, Lio/flutter/view/AccessibilityViewEmbedder;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    return-object v0

    .line 29
    :cond_1
    iget-object v4, v0, Lio/flutter/view/e;->g:Ljava/util/HashMap;

    .line 30
    .line 31
    const/4 v5, -0x1

    .line 32
    const/4 v6, 0x0

    .line 33
    iget-object v7, v0, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 34
    .line 35
    if-ne v1, v5, :cond_3

    .line 36
    .line 37
    invoke-static {v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-virtual {v7, v0}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 42
    .line 43
    .line 44
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-virtual {v4, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    if-eqz v1, :cond_2

    .line 53
    .line 54
    invoke-virtual {v0, v7, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    .line 55
    .line 56
    .line 57
    :cond_2
    invoke-virtual {v0, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setImportantForAccessibility(Z)V

    .line 58
    .line 59
    .line 60
    return-object v0

    .line 61
    :cond_3
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 62
    .line 63
    .line 64
    move-result-object v8

    .line 65
    invoke-virtual {v4, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v4

    .line 69
    check-cast v4, Lio/flutter/view/d;

    .line 70
    .line 71
    const/4 v8, 0x0

    .line 72
    if-nez v4, :cond_4

    .line 73
    .line 74
    return-object v8

    .line 75
    :cond_4
    iget v9, v4, Lio/flutter/view/d;->i:I

    .line 76
    .line 77
    iget-object v0, v0, Lio/flutter/view/e;->e:Liw0;

    .line 78
    .line 79
    if-eq v9, v5, :cond_5

    .line 80
    .line 81
    invoke-interface {v0, v9}, Liw0;->c(I)Z

    .line 82
    .line 83
    .line 84
    move-result v9

    .line 85
    if-eqz v9, :cond_5

    .line 86
    .line 87
    iget v1, v4, Lio/flutter/view/d;->i:I

    .line 88
    .line 89
    invoke-interface {v0, v1}, Liw0;->d(I)V

    .line 90
    .line 91
    .line 92
    return-object v8

    .line 93
    :cond_5
    invoke-static {v7, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->obtain(Landroid/view/View;I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 94
    .line 95
    .line 96
    move-result-object v9

    .line 97
    sget-object v10, Lio/flutter/view/c;->SCOPES_ROUTE:Lio/flutter/view/c;

    .line 98
    .line 99
    invoke-virtual {v4, v10}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 100
    .line 101
    .line 102
    move-result v10

    .line 103
    if-eqz v10, :cond_7

    .line 104
    .line 105
    :cond_6
    move v10, v6

    .line 106
    goto :goto_2

    .line 107
    :cond_7
    invoke-virtual {v4}, Lio/flutter/view/d;->e()Ljava/lang/CharSequence;

    .line 108
    .line 109
    .line 110
    move-result-object v10

    .line 111
    if-eqz v10, :cond_8

    .line 112
    .line 113
    :goto_1
    move v10, v3

    .line 114
    goto :goto_2

    .line 115
    :cond_8
    iget v10, v4, Lio/flutter/view/d;->d:I

    .line 116
    .line 117
    sget v11, Lio/flutter/view/e;->E:I

    .line 118
    .line 119
    not-int v11, v11

    .line 120
    and-int/2addr v10, v11

    .line 121
    if-eqz v10, :cond_6

    .line 122
    .line 123
    goto :goto_1

    .line 124
    :goto_2
    invoke-virtual {v9, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setImportantForAccessibility(Z)V

    .line 125
    .line 126
    .line 127
    const-string v10, ""

    .line 128
    .line 129
    invoke-virtual {v9, v10}, Landroid/view/accessibility/AccessibilityNodeInfo;->setViewIdResourceName(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    iget-object v11, v4, Lio/flutter/view/d;->o:Ljava/lang/String;

    .line 133
    .line 134
    if-eqz v11, :cond_9

    .line 135
    .line 136
    invoke-virtual {v9, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setViewIdResourceName(Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    :cond_9
    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 140
    .line 141
    .line 142
    move-result-object v11

    .line 143
    invoke-virtual {v11}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 144
    .line 145
    .line 146
    move-result-object v11

    .line 147
    invoke-virtual {v9, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPackageName(Ljava/lang/CharSequence;)V

    .line 148
    .line 149
    .line 150
    const-string v11, "android.view.View"

    .line 151
    .line 152
    invoke-virtual {v9, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 153
    .line 154
    .line 155
    invoke-virtual {v9, v7, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSource(Landroid/view/View;I)V

    .line 156
    .line 157
    .line 158
    sget-object v1, Lio/flutter/view/e;->B:[Lr0;

    .line 159
    .line 160
    iget v11, v4, Lio/flutter/view/d;->E:I

    .line 161
    .line 162
    aget-object v1, v1, v11

    .line 163
    .line 164
    sget-object v11, Lu21;->a:[I

    .line 165
    .line 166
    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    .line 167
    .line 168
    .line 169
    move-result v1

    .line 170
    aget v1, v11, v1

    .line 171
    .line 172
    packed-switch v1, :pswitch_data_0

    .line 173
    .line 174
    .line 175
    sget-object v1, Lzt1;->h:Lmo2;

    .line 176
    .line 177
    goto :goto_3

    .line 178
    :pswitch_0
    sget-object v1, Lzt1;->g:Lel;

    .line 179
    .line 180
    goto :goto_3

    .line 181
    :pswitch_1
    sget-object v1, Lzt1;->f:Lel;

    .line 182
    .line 183
    goto :goto_3

    .line 184
    :pswitch_2
    sget-object v1, Lzt1;->e:Lel;

    .line 185
    .line 186
    goto :goto_3

    .line 187
    :pswitch_3
    sget-object v1, Lzt1;->d:Lrm;

    .line 188
    .line 189
    goto :goto_3

    .line 190
    :pswitch_4
    sget-object v1, Lzt1;->c:Lrm;

    .line 191
    .line 192
    goto :goto_3

    .line 193
    :pswitch_5
    sget-object v1, Lzt1;->b:Lrm;

    .line 194
    .line 195
    goto :goto_3

    .line 196
    :pswitch_6
    sget-object v1, Lzt1;->a:Lrm;

    .line 197
    .line 198
    :goto_3
    invoke-virtual {v4}, Lio/flutter/view/d;->j()Z

    .line 199
    .line 200
    .line 201
    move-result v11

    .line 202
    invoke-virtual {v9, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocusable(Z)V

    .line 203
    .line 204
    .line 205
    iget-object v11, v4, Lio/flutter/view/d;->a:Lio/flutter/view/e;

    .line 206
    .line 207
    iget-object v12, v11, Lio/flutter/view/e;->m:Lio/flutter/view/d;

    .line 208
    .line 209
    if-eqz v12, :cond_b

    .line 210
    .line 211
    iget v12, v12, Lio/flutter/view/d;->b:I

    .line 212
    .line 213
    iget v13, v4, Lio/flutter/view/d;->b:I

    .line 214
    .line 215
    if-ne v12, v13, :cond_a

    .line 216
    .line 217
    move v12, v3

    .line 218
    goto :goto_4

    .line 219
    :cond_a
    move v12, v6

    .line 220
    :goto_4
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->setFocused(Z)V

    .line 221
    .line 222
    .line 223
    :cond_b
    iget-object v12, v11, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 224
    .line 225
    if-eqz v12, :cond_d

    .line 226
    .line 227
    iget v12, v12, Lio/flutter/view/d;->b:I

    .line 228
    .line 229
    iget v13, v4, Lio/flutter/view/d;->b:I

    .line 230
    .line 231
    if-ne v12, v13, :cond_c

    .line 232
    .line 233
    move v12, v3

    .line 234
    goto :goto_5

    .line 235
    :cond_c
    move v12, v6

    .line 236
    :goto_5
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->setAccessibilityFocused(Z)V

    .line 237
    .line 238
    .line 239
    :cond_d
    iget-object v12, v11, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 240
    .line 241
    if-eqz v12, :cond_e

    .line 242
    .line 243
    iget v12, v12, Lio/flutter/view/d;->b:I

    .line 244
    .line 245
    iget v13, v4, Lio/flutter/view/d;->b:I

    .line 246
    .line 247
    if-ne v12, v13, :cond_e

    .line 248
    .line 249
    const/16 v12, 0x80

    .line 250
    .line 251
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 252
    .line 253
    .line 254
    goto :goto_6

    .line 255
    :cond_e
    const/16 v12, 0x40

    .line 256
    .line 257
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 258
    .line 259
    .line 260
    :goto_6
    sget-object v12, Lj0;->SET_SELECTION:Lj0;

    .line 261
    .line 262
    invoke-virtual {v4, v12}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 263
    .line 264
    .line 265
    move-result v12

    .line 266
    if-eqz v12, :cond_f

    .line 267
    .line 268
    const/high16 v12, 0x20000

    .line 269
    .line 270
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 271
    .line 272
    .line 273
    :cond_f
    sget-object v12, Lj0;->COPY:Lj0;

    .line 274
    .line 275
    invoke-virtual {v4, v12}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 276
    .line 277
    .line 278
    move-result v12

    .line 279
    if-eqz v12, :cond_10

    .line 280
    .line 281
    const/16 v12, 0x4000

    .line 282
    .line 283
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 284
    .line 285
    .line 286
    :cond_10
    sget-object v12, Lj0;->CUT:Lj0;

    .line 287
    .line 288
    invoke-virtual {v4, v12}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 289
    .line 290
    .line 291
    move-result v12

    .line 292
    if-eqz v12, :cond_11

    .line 293
    .line 294
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 295
    .line 296
    .line 297
    :cond_11
    sget-object v2, Lj0;->PASTE:Lj0;

    .line 298
    .line 299
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 300
    .line 301
    .line 302
    move-result v2

    .line 303
    if-eqz v2, :cond_12

    .line 304
    .line 305
    const v2, 0x8000

    .line 306
    .line 307
    .line 308
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 309
    .line 310
    .line 311
    :cond_12
    sget-object v2, Lj0;->SET_TEXT:Lj0;

    .line 312
    .line 313
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 314
    .line 315
    .line 316
    move-result v2

    .line 317
    if-eqz v2, :cond_13

    .line 318
    .line 319
    const/high16 v2, 0x200000

    .line 320
    .line 321
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 322
    .line 323
    .line 324
    :cond_13
    sget-object v2, Lj0;->DISMISS:Lj0;

    .line 325
    .line 326
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 327
    .line 328
    .line 329
    move-result v2

    .line 330
    if-eqz v2, :cond_14

    .line 331
    .line 332
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setDismissable(Z)V

    .line 333
    .line 334
    .line 335
    const/high16 v2, 0x100000

    .line 336
    .line 337
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 338
    .line 339
    .line 340
    :cond_14
    sget-object v2, Lj0;->TAP:Lj0;

    .line 341
    .line 342
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 343
    .line 344
    .line 345
    move-result v2

    .line 346
    const/16 v12, 0x10

    .line 347
    .line 348
    if-eqz v2, :cond_16

    .line 349
    .line 350
    iget-object v2, v4, Lio/flutter/view/d;->Z:Lp0;

    .line 351
    .line 352
    if-eqz v2, :cond_15

    .line 353
    .line 354
    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 355
    .line 356
    iget-object v13, v4, Lio/flutter/view/d;->Z:Lp0;

    .line 357
    .line 358
    iget-object v13, v13, Lp0;->e:Ljava/lang/String;

    .line 359
    .line 360
    invoke-direct {v2, v12, v13}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 361
    .line 362
    .line 363
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 364
    .line 365
    .line 366
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    .line 367
    .line 368
    .line 369
    goto :goto_7

    .line 370
    :cond_15
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 371
    .line 372
    .line 373
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    .line 374
    .line 375
    .line 376
    :cond_16
    :goto_7
    sget-object v2, Lj0;->LONG_PRESS:Lj0;

    .line 377
    .line 378
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 379
    .line 380
    .line 381
    move-result v2

    .line 382
    if-eqz v2, :cond_18

    .line 383
    .line 384
    iget-object v2, v4, Lio/flutter/view/d;->a0:Lp0;

    .line 385
    .line 386
    const/16 v13, 0x20

    .line 387
    .line 388
    if-eqz v2, :cond_17

    .line 389
    .line 390
    new-instance v2, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 391
    .line 392
    iget-object v14, v4, Lio/flutter/view/d;->a0:Lp0;

    .line 393
    .line 394
    iget-object v14, v14, Lp0;->e:Ljava/lang/String;

    .line 395
    .line 396
    invoke-direct {v2, v13, v14}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 397
    .line 398
    .line 399
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 400
    .line 401
    .line 402
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    .line 403
    .line 404
    .line 405
    goto :goto_8

    .line 406
    :cond_17
    invoke-virtual {v9, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 407
    .line 408
    .line 409
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLongClickable(Z)V

    .line 410
    .line 411
    .line 412
    :cond_18
    :goto_8
    sget-object v2, Lio/flutter/view/c;->IS_LIVE_REGION:Lio/flutter/view/c;

    .line 413
    .line 414
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 415
    .line 416
    .line 417
    move-result v2

    .line 418
    if-eqz v2, :cond_19

    .line 419
    .line 420
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLiveRegion(I)V

    .line 421
    .line 422
    .line 423
    :cond_19
    sget-object v2, Lio/flutter/view/c;->IS_SELECTED:Lio/flutter/view/c;

    .line 424
    .line 425
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 426
    .line 427
    .line 428
    move-result v2

    .line 429
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setSelected(Z)V

    .line 430
    .line 431
    .line 432
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 433
    .line 434
    const/16 v13, 0x1c

    .line 435
    .line 436
    if-lt v2, v13, :cond_1b

    .line 437
    .line 438
    iget v2, v4, Lio/flutter/view/d;->F:I

    .line 439
    .line 440
    if-lez v2, :cond_1a

    .line 441
    .line 442
    move v2, v3

    .line 443
    goto :goto_9

    .line 444
    :cond_1a
    move v2, v6

    .line 445
    :goto_9
    invoke-static {v9, v2}, Lf0;->v(Landroid/view/accessibility/AccessibilityNodeInfo;Z)V

    .line 446
    .line 447
    .line 448
    :cond_1b
    iget-object v2, v4, Lio/flutter/view/d;->Y:Ljava/util/ArrayList;

    .line 449
    .line 450
    if-eqz v2, :cond_1c

    .line 451
    .line 452
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 453
    .line 454
    .line 455
    move-result v14

    .line 456
    move v15, v6

    .line 457
    :goto_a
    if-ge v15, v14, :cond_1c

    .line 458
    .line 459
    invoke-virtual {v2, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 460
    .line 461
    .line 462
    move-result-object v16

    .line 463
    add-int/lit8 v15, v15, 0x1

    .line 464
    .line 465
    move-object/from16 v8, v16

    .line 466
    .line 467
    check-cast v8, Lp0;

    .line 468
    .line 469
    new-instance v13, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 470
    .line 471
    iget v6, v8, Lp0;->a:I

    .line 472
    .line 473
    iget-object v8, v8, Lp0;->d:Ljava/lang/String;

    .line 474
    .line 475
    invoke-direct {v13, v6, v8}, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;-><init>(ILjava/lang/CharSequence;)V

    .line 476
    .line 477
    .line 478
    invoke-virtual {v9, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 479
    .line 480
    .line 481
    const/4 v6, 0x0

    .line 482
    const/4 v8, 0x0

    .line 483
    const/16 v13, 0x1c

    .line 484
    .line 485
    goto :goto_a

    .line 486
    :cond_1c
    sget-object v2, Lio/flutter/view/c;->IS_TEXT_FIELD:Lio/flutter/view/c;

    .line 487
    .line 488
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 489
    .line 490
    .line 491
    move-result v6

    .line 492
    if-eqz v6, :cond_25

    .line 493
    .line 494
    sget-object v6, Lio/flutter/view/c;->IS_OBSCURED:Lio/flutter/view/c;

    .line 495
    .line 496
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 497
    .line 498
    .line 499
    move-result v6

    .line 500
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setPassword(Z)V

    .line 501
    .line 502
    .line 503
    sget-object v6, Lio/flutter/view/c;->IS_READ_ONLY:Lio/flutter/view/c;

    .line 504
    .line 505
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 506
    .line 507
    .line 508
    move-result v8

    .line 509
    if-nez v8, :cond_1d

    .line 510
    .line 511
    const-string v8, "android.widget.EditText"

    .line 512
    .line 513
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 514
    .line 515
    .line 516
    :cond_1d
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 517
    .line 518
    .line 519
    move-result v6

    .line 520
    xor-int/2addr v6, v3

    .line 521
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEditable(Z)V

    .line 522
    .line 523
    .line 524
    iget v6, v4, Lio/flutter/view/d;->g:I

    .line 525
    .line 526
    if-eq v6, v5, :cond_1e

    .line 527
    .line 528
    iget v8, v4, Lio/flutter/view/d;->h:I

    .line 529
    .line 530
    if-eq v8, v5, :cond_1e

    .line 531
    .line 532
    invoke-virtual {v9, v6, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTextSelection(II)V

    .line 533
    .line 534
    .line 535
    :cond_1e
    iget-object v6, v11, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 536
    .line 537
    if-eqz v6, :cond_1f

    .line 538
    .line 539
    iget v6, v6, Lio/flutter/view/d;->b:I

    .line 540
    .line 541
    iget v8, v4, Lio/flutter/view/d;->b:I

    .line 542
    .line 543
    if-ne v6, v8, :cond_1f

    .line 544
    .line 545
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setLiveRegion(I)V

    .line 546
    .line 547
    .line 548
    :cond_1f
    sget-object v6, Lj0;->MOVE_CURSOR_FORWARD_BY_CHARACTER:Lj0;

    .line 549
    .line 550
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 551
    .line 552
    .line 553
    move-result v6

    .line 554
    const/16 v8, 0x100

    .line 555
    .line 556
    if-eqz v6, :cond_20

    .line 557
    .line 558
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 559
    .line 560
    .line 561
    move v6, v3

    .line 562
    goto :goto_b

    .line 563
    :cond_20
    const/4 v6, 0x0

    .line 564
    :goto_b
    sget-object v13, Lj0;->MOVE_CURSOR_BACKWARD_BY_CHARACTER:Lj0;

    .line 565
    .line 566
    invoke-virtual {v4, v13}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 567
    .line 568
    .line 569
    move-result v13

    .line 570
    const/16 v14, 0x200

    .line 571
    .line 572
    if-eqz v13, :cond_21

    .line 573
    .line 574
    invoke-virtual {v9, v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 575
    .line 576
    .line 577
    move v6, v3

    .line 578
    :cond_21
    sget-object v13, Lj0;->MOVE_CURSOR_FORWARD_BY_WORD:Lj0;

    .line 579
    .line 580
    invoke-virtual {v4, v13}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 581
    .line 582
    .line 583
    move-result v13

    .line 584
    if-eqz v13, :cond_22

    .line 585
    .line 586
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 587
    .line 588
    .line 589
    or-int/lit8 v6, v6, 0x2

    .line 590
    .line 591
    :cond_22
    sget-object v8, Lj0;->MOVE_CURSOR_BACKWARD_BY_WORD:Lj0;

    .line 592
    .line 593
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 594
    .line 595
    .line 596
    move-result v8

    .line 597
    if-eqz v8, :cond_23

    .line 598
    .line 599
    invoke-virtual {v9, v14}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 600
    .line 601
    .line 602
    or-int/lit8 v6, v6, 0x2

    .line 603
    .line 604
    :cond_23
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMovementGranularities(I)V

    .line 605
    .line 606
    .line 607
    iget v6, v4, Lio/flutter/view/d;->e:I

    .line 608
    .line 609
    if-ltz v6, :cond_25

    .line 610
    .line 611
    iget-object v6, v4, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 612
    .line 613
    if-nez v6, :cond_24

    .line 614
    .line 615
    const/4 v6, 0x0

    .line 616
    goto :goto_c

    .line 617
    :cond_24
    invoke-virtual {v6}, Ljava/lang/String;->length()I

    .line 618
    .line 619
    .line 620
    move-result v6

    .line 621
    :goto_c
    iget v8, v4, Lio/flutter/view/d;->f:I

    .line 622
    .line 623
    sub-int/2addr v6, v8

    .line 624
    iget v8, v4, Lio/flutter/view/d;->e:I

    .line 625
    .line 626
    add-int/2addr v6, v8

    .line 627
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setMaxTextLength(I)V

    .line 628
    .line 629
    .line 630
    :cond_25
    sget-object v6, Lio/flutter/view/c;->IS_BUTTON:Lio/flutter/view/c;

    .line 631
    .line 632
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 633
    .line 634
    .line 635
    move-result v6

    .line 636
    if-eqz v6, :cond_26

    .line 637
    .line 638
    move v6, v3

    .line 639
    goto :goto_d

    .line 640
    :cond_26
    iget-object v6, v4, Lio/flutter/view/d;->A:Ljava/lang/String;

    .line 641
    .line 642
    if-eqz v6, :cond_27

    .line 643
    .line 644
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    .line 645
    .line 646
    .line 647
    move-result v6

    .line 648
    if-nez v6, :cond_27

    .line 649
    .line 650
    const/4 v6, 0x0

    .line 651
    goto :goto_d

    .line 652
    :cond_27
    sget-object v6, Lio/flutter/view/c;->IS_LINK:Lio/flutter/view/c;

    .line 653
    .line 654
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 655
    .line 656
    .line 657
    move-result v6

    .line 658
    :goto_d
    if-eqz v6, :cond_28

    .line 659
    .line 660
    const-string v6, "android.widget.Button"

    .line 661
    .line 662
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 663
    .line 664
    .line 665
    :cond_28
    sget-object v6, Lio/flutter/view/c;->IS_IMAGE:Lio/flutter/view/c;

    .line 666
    .line 667
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 668
    .line 669
    .line 670
    move-result v6

    .line 671
    if-eqz v6, :cond_29

    .line 672
    .line 673
    const-string v6, "android.widget.ImageView"

    .line 674
    .line 675
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 676
    .line 677
    .line 678
    :cond_29
    sget-object v6, Lj0;->TAP:Lj0;

    .line 679
    .line 680
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 681
    .line 682
    .line 683
    move-result v6

    .line 684
    if-nez v6, :cond_2a

    .line 685
    .line 686
    sget-object v6, Lio/flutter/view/c;->IS_SLIDER:Lio/flutter/view/c;

    .line 687
    .line 688
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 689
    .line 690
    .line 691
    move-result v6

    .line 692
    if-eqz v6, :cond_2a

    .line 693
    .line 694
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 695
    .line 696
    .line 697
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClickable(Z)V

    .line 698
    .line 699
    .line 700
    :cond_2a
    sget-object v6, Lj0;->INCREASE:Lj0;

    .line 701
    .line 702
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 703
    .line 704
    .line 705
    move-result v8

    .line 706
    const/16 v12, 0x2000

    .line 707
    .line 708
    const/16 v13, 0x1000

    .line 709
    .line 710
    if-nez v8, :cond_2b

    .line 711
    .line 712
    sget-object v8, Lj0;->DECREASE:Lj0;

    .line 713
    .line 714
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 715
    .line 716
    .line 717
    move-result v8

    .line 718
    if-eqz v8, :cond_2d

    .line 719
    .line 720
    :cond_2b
    const-string v8, "android.widget.SeekBar"

    .line 721
    .line 722
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 723
    .line 724
    .line 725
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 726
    .line 727
    .line 728
    move-result v6

    .line 729
    if-eqz v6, :cond_2c

    .line 730
    .line 731
    invoke-virtual {v9, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 732
    .line 733
    .line 734
    :cond_2c
    sget-object v6, Lj0;->DECREASE:Lj0;

    .line 735
    .line 736
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 737
    .line 738
    .line 739
    move-result v6

    .line 740
    if-eqz v6, :cond_2d

    .line 741
    .line 742
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 743
    .line 744
    .line 745
    :cond_2d
    sget-object v6, Lj0;->SCROLL_LEFT:Lj0;

    .line 746
    .line 747
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 748
    .line 749
    .line 750
    move-result v8

    .line 751
    if-nez v8, :cond_2e

    .line 752
    .line 753
    sget-object v8, Lj0;->SCROLL_UP:Lj0;

    .line 754
    .line 755
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 756
    .line 757
    .line 758
    move-result v8

    .line 759
    if-nez v8, :cond_2e

    .line 760
    .line 761
    sget-object v8, Lj0;->SCROLL_RIGHT:Lj0;

    .line 762
    .line 763
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 764
    .line 765
    .line 766
    move-result v8

    .line 767
    if-nez v8, :cond_2e

    .line 768
    .line 769
    sget-object v8, Lj0;->SCROLL_DOWN:Lj0;

    .line 770
    .line 771
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 772
    .line 773
    .line 774
    move-result v8

    .line 775
    if-eqz v8, :cond_31

    .line 776
    .line 777
    :cond_2e
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setScrollable(Z)V

    .line 778
    .line 779
    .line 780
    sget-object v8, Lio/flutter/view/c;->HAS_IMPLICIT_SCROLLING:Lio/flutter/view/c;

    .line 781
    .line 782
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 783
    .line 784
    .line 785
    move-result v8

    .line 786
    if-eqz v8, :cond_31

    .line 787
    .line 788
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 789
    .line 790
    .line 791
    move-result v8

    .line 792
    if-nez v8, :cond_30

    .line 793
    .line 794
    sget-object v8, Lj0;->SCROLL_RIGHT:Lj0;

    .line 795
    .line 796
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 797
    .line 798
    .line 799
    move-result v8

    .line 800
    if-eqz v8, :cond_2f

    .line 801
    .line 802
    goto :goto_e

    .line 803
    :cond_2f
    const-string v8, "android.widget.ScrollView"

    .line 804
    .line 805
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 806
    .line 807
    .line 808
    goto :goto_f

    .line 809
    :cond_30
    :goto_e
    const-string v8, "android.widget.HorizontalScrollView"

    .line 810
    .line 811
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 812
    .line 813
    .line 814
    :cond_31
    :goto_f
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 815
    .line 816
    .line 817
    move-result v8

    .line 818
    if-nez v8, :cond_32

    .line 819
    .line 820
    sget-object v8, Lj0;->SCROLL_UP:Lj0;

    .line 821
    .line 822
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 823
    .line 824
    .line 825
    move-result v8

    .line 826
    if-eqz v8, :cond_33

    .line 827
    .line 828
    :cond_32
    invoke-virtual {v9, v13}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 829
    .line 830
    .line 831
    :cond_33
    sget-object v8, Lj0;->SCROLL_RIGHT:Lj0;

    .line 832
    .line 833
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 834
    .line 835
    .line 836
    move-result v13

    .line 837
    if-nez v13, :cond_34

    .line 838
    .line 839
    sget-object v13, Lj0;->SCROLL_DOWN:Lj0;

    .line 840
    .line 841
    invoke-virtual {v4, v13}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 842
    .line 843
    .line 844
    move-result v13

    .line 845
    if-eqz v13, :cond_35

    .line 846
    .line 847
    :cond_34
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 848
    .line 849
    .line 850
    :cond_35
    invoke-virtual {v11, v4}, Lio/flutter/view/e;->k(Lio/flutter/view/d;)Z

    .line 851
    .line 852
    .line 853
    move-result v12

    .line 854
    const/16 v13, 0x21

    .line 855
    .line 856
    if-eqz v12, :cond_3a

    .line 857
    .line 858
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 859
    .line 860
    .line 861
    move-result v12

    .line 862
    if-nez v12, :cond_38

    .line 863
    .line 864
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 865
    .line 866
    .line 867
    move-result v12

    .line 868
    if-eqz v12, :cond_36

    .line 869
    .line 870
    goto :goto_10

    .line 871
    :cond_36
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 872
    .line 873
    if-ge v12, v13, :cond_37

    .line 874
    .line 875
    iget v12, v4, Lio/flutter/view/d;->j:I

    .line 876
    .line 877
    const/4 v14, 0x0

    .line 878
    invoke-static {v12, v3, v14}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;->obtain(IIZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    .line 879
    .line 880
    .line 881
    move-result-object v12

    .line 882
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    .line 883
    .line 884
    .line 885
    goto :goto_11

    .line 886
    :cond_37
    invoke-static {}, Lgp;->z()V

    .line 887
    .line 888
    .line 889
    iget v12, v4, Lio/flutter/view/d;->j:I

    .line 890
    .line 891
    invoke-static {v12}, Ln1;->n(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    .line 892
    .line 893
    .line 894
    move-result-object v12

    .line 895
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    .line 896
    .line 897
    .line 898
    goto :goto_11

    .line 899
    :cond_38
    :goto_10
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 900
    .line 901
    if-ge v12, v13, :cond_39

    .line 902
    .line 903
    iget v12, v4, Lio/flutter/view/d;->j:I

    .line 904
    .line 905
    const/4 v14, 0x0

    .line 906
    invoke-static {v3, v12, v14}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;->obtain(IIZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    .line 907
    .line 908
    .line 909
    move-result-object v12

    .line 910
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    .line 911
    .line 912
    .line 913
    goto :goto_11

    .line 914
    :cond_39
    invoke-static {}, Lgp;->z()V

    .line 915
    .line 916
    .line 917
    iget v12, v4, Lio/flutter/view/d;->j:I

    .line 918
    .line 919
    invoke-static {v12}, Ln1;->B(I)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    .line 920
    .line 921
    .line 922
    move-result-object v12

    .line 923
    invoke-virtual {v9, v12}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;)V

    .line 924
    .line 925
    .line 926
    :cond_3a
    :goto_11
    iget-object v12, v4, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 927
    .line 928
    if-eqz v12, :cond_3f

    .line 929
    .line 930
    invoke-virtual {v11, v12}, Lio/flutter/view/e;->k(Lio/flutter/view/d;)Z

    .line 931
    .line 932
    .line 933
    move-result v11

    .line 934
    if-eqz v11, :cond_3f

    .line 935
    .line 936
    iget-object v11, v4, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 937
    .line 938
    sget-object v12, Lio/flutter/view/c;->HAS_IMPLICIT_SCROLLING:Lio/flutter/view/c;

    .line 939
    .line 940
    invoke-virtual {v11, v12}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 941
    .line 942
    .line 943
    move-result v11

    .line 944
    if-eqz v11, :cond_3f

    .line 945
    .line 946
    iget-object v11, v4, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 947
    .line 948
    iget-object v12, v11, Lio/flutter/view/d;->W:Ljava/util/ArrayList;

    .line 949
    .line 950
    invoke-virtual {v11, v6}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 951
    .line 952
    .line 953
    move-result v6

    .line 954
    if-nez v6, :cond_3b

    .line 955
    .line 956
    invoke-virtual {v11, v8}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 957
    .line 958
    .line 959
    move-result v6

    .line 960
    if-nez v6, :cond_3b

    .line 961
    .line 962
    move v6, v3

    .line 963
    goto :goto_12

    .line 964
    :cond_3b
    const/4 v6, 0x0

    .line 965
    :goto_12
    invoke-virtual {v12, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    .line 966
    .line 967
    .line 968
    move-result v8

    .line 969
    if-eqz v6, :cond_3d

    .line 970
    .line 971
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 972
    .line 973
    if-ge v6, v13, :cond_3c

    .line 974
    .line 975
    sget-object v6, Lio/flutter/view/c;->IS_HEADER:Lio/flutter/view/c;

    .line 976
    .line 977
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 978
    .line 979
    .line 980
    move-result v6

    .line 981
    const/4 v14, 0x0

    .line 982
    invoke-static {v8, v3, v14, v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;->obtain(IIIIZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    .line 983
    .line 984
    .line 985
    move-result-object v6

    .line 986
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    .line 987
    .line 988
    .line 989
    goto :goto_13

    .line 990
    :cond_3c
    invoke-static {}, Lgp;->B()V

    .line 991
    .line 992
    .line 993
    sget-object v6, Lio/flutter/view/c;->IS_HEADER:Lio/flutter/view/c;

    .line 994
    .line 995
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 996
    .line 997
    .line 998
    move-result v6

    .line 999
    invoke-static {v8, v6}, Ln1;->o(IZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    .line 1000
    .line 1001
    .line 1002
    move-result-object v6

    .line 1003
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    .line 1004
    .line 1005
    .line 1006
    goto :goto_13

    .line 1007
    :cond_3d
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1008
    .line 1009
    if-ge v6, v13, :cond_3e

    .line 1010
    .line 1011
    sget-object v6, Lio/flutter/view/c;->IS_HEADER:Lio/flutter/view/c;

    .line 1012
    .line 1013
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1014
    .line 1015
    .line 1016
    move-result v6

    .line 1017
    const/4 v14, 0x0

    .line 1018
    invoke-static {v14, v3, v8, v3, v6}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;->obtain(IIIIZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    .line 1019
    .line 1020
    .line 1021
    move-result-object v6

    .line 1022
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    .line 1023
    .line 1024
    .line 1025
    goto :goto_13

    .line 1026
    :cond_3e
    invoke-static {}, Lgp;->B()V

    .line 1027
    .line 1028
    .line 1029
    sget-object v6, Lio/flutter/view/c;->IS_HEADER:Lio/flutter/view/c;

    .line 1030
    .line 1031
    invoke-virtual {v4, v6}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1032
    .line 1033
    .line 1034
    move-result v6

    .line 1035
    invoke-static {v8, v6}, Ln1;->C(IZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    .line 1036
    .line 1037
    .line 1038
    move-result-object v6

    .line 1039
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCollectionItemInfo(Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;)V

    .line 1040
    .line 1041
    .line 1042
    :cond_3f
    :goto_13
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1043
    .line 1044
    .line 1045
    move-result v2

    .line 1046
    const/4 v6, 0x3

    .line 1047
    const/4 v14, 0x2

    .line 1048
    if-eqz v2, :cond_44

    .line 1049
    .line 1050
    new-instance v2, Lx0;

    .line 1051
    .line 1052
    const/4 v8, 0x0

    .line 1053
    invoke-direct {v2, v8}, Lx0;-><init>(I)V

    .line 1054
    .line 1055
    .line 1056
    iget-object v8, v4, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 1057
    .line 1058
    iput-object v8, v2, Lx0;->W:Ljava/lang/Object;

    .line 1059
    .line 1060
    iget-object v8, v4, Lio/flutter/view/d;->s:Ljava/util/ArrayList;

    .line 1061
    .line 1062
    iput-object v8, v2, Lx0;->Z:Ljava/lang/Object;

    .line 1063
    .line 1064
    invoke-virtual {v4}, Lio/flutter/view/d;->b()Ljava/lang/String;

    .line 1065
    .line 1066
    .line 1067
    move-result-object v8

    .line 1068
    iput-object v8, v2, Lx0;->X:Ljava/lang/Object;

    .line 1069
    .line 1070
    invoke-virtual {v2}, Lx0;->i()Landroid/text/SpannableString;

    .line 1071
    .line 1072
    .line 1073
    move-result-object v2

    .line 1074
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setText(Ljava/lang/CharSequence;)V

    .line 1075
    .line 1076
    .line 1077
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1078
    .line 1079
    const/16 v8, 0x1c

    .line 1080
    .line 1081
    if-lt v2, v8, :cond_47

    .line 1082
    .line 1083
    new-instance v2, Lx0;

    .line 1084
    .line 1085
    const/4 v8, 0x0

    .line 1086
    invoke-direct {v2, v8}, Lx0;-><init>(I)V

    .line 1087
    .line 1088
    .line 1089
    iget-object v10, v4, Lio/flutter/view/d;->p:Ljava/lang/String;

    .line 1090
    .line 1091
    iput-object v10, v2, Lx0;->W:Ljava/lang/Object;

    .line 1092
    .line 1093
    iget-object v10, v4, Lio/flutter/view/d;->q:Ljava/util/ArrayList;

    .line 1094
    .line 1095
    iput-object v10, v2, Lx0;->Z:Ljava/lang/Object;

    .line 1096
    .line 1097
    iget-object v10, v4, Lio/flutter/view/d;->A:Ljava/lang/String;

    .line 1098
    .line 1099
    iput-object v10, v2, Lx0;->Y:Ljava/lang/Object;

    .line 1100
    .line 1101
    invoke-virtual {v4}, Lio/flutter/view/d;->b()Ljava/lang/String;

    .line 1102
    .line 1103
    .line 1104
    move-result-object v10

    .line 1105
    iput-object v10, v2, Lx0;->X:Ljava/lang/Object;

    .line 1106
    .line 1107
    invoke-virtual {v2}, Lx0;->i()Landroid/text/SpannableString;

    .line 1108
    .line 1109
    .line 1110
    move-result-object v2

    .line 1111
    new-instance v10, Lx0;

    .line 1112
    .line 1113
    invoke-direct {v10, v8}, Lx0;-><init>(I)V

    .line 1114
    .line 1115
    .line 1116
    iget-object v11, v4, Lio/flutter/view/d;->x:Ljava/lang/String;

    .line 1117
    .line 1118
    iput-object v11, v10, Lx0;->W:Ljava/lang/Object;

    .line 1119
    .line 1120
    iget-object v11, v4, Lio/flutter/view/d;->y:Ljava/util/ArrayList;

    .line 1121
    .line 1122
    iput-object v11, v10, Lx0;->Z:Ljava/lang/Object;

    .line 1123
    .line 1124
    invoke-virtual {v4}, Lio/flutter/view/d;->b()Ljava/lang/String;

    .line 1125
    .line 1126
    .line 1127
    move-result-object v11

    .line 1128
    iput-object v11, v10, Lx0;->X:Ljava/lang/Object;

    .line 1129
    .line 1130
    invoke-virtual {v10}, Lx0;->i()Landroid/text/SpannableString;

    .line 1131
    .line 1132
    .line 1133
    move-result-object v10

    .line 1134
    new-array v11, v14, [Ljava/lang/CharSequence;

    .line 1135
    .line 1136
    aput-object v2, v11, v8

    .line 1137
    .line 1138
    aput-object v10, v11, v3

    .line 1139
    .line 1140
    const/4 v2, 0x0

    .line 1141
    const/4 v8, 0x0

    .line 1142
    :goto_14
    if-ge v2, v14, :cond_43

    .line 1143
    .line 1144
    aget-object v10, v11, v2

    .line 1145
    .line 1146
    if-eqz v10, :cond_42

    .line 1147
    .line 1148
    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    .line 1149
    .line 1150
    .line 1151
    move-result v12

    .line 1152
    if-lez v12, :cond_42

    .line 1153
    .line 1154
    if-eqz v8, :cond_41

    .line 1155
    .line 1156
    invoke-interface {v8}, Ljava/lang/CharSequence;->length()I

    .line 1157
    .line 1158
    .line 1159
    move-result v12

    .line 1160
    if-nez v12, :cond_40

    .line 1161
    .line 1162
    goto :goto_15

    .line 1163
    :cond_40
    new-array v12, v6, [Ljava/lang/CharSequence;

    .line 1164
    .line 1165
    const/16 v16, 0x0

    .line 1166
    .line 1167
    aput-object v8, v12, v16

    .line 1168
    .line 1169
    const-string v8, ", "

    .line 1170
    .line 1171
    aput-object v8, v12, v3

    .line 1172
    .line 1173
    aput-object v10, v12, v14

    .line 1174
    .line 1175
    invoke-static {v12}, Landroid/text/TextUtils;->concat([Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    .line 1176
    .line 1177
    .line 1178
    move-result-object v8

    .line 1179
    goto :goto_16

    .line 1180
    :cond_41
    :goto_15
    move-object v8, v10

    .line 1181
    :cond_42
    :goto_16
    add-int/lit8 v2, v2, 0x1

    .line 1182
    .line 1183
    goto :goto_14

    .line 1184
    :cond_43
    invoke-static {v9, v8}, Ly0;->u(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/CharSequence;)V

    .line 1185
    .line 1186
    .line 1187
    goto :goto_17

    .line 1188
    :cond_44
    sget-object v2, Lio/flutter/view/c;->SCOPES_ROUTE:Lio/flutter/view/c;

    .line 1189
    .line 1190
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1191
    .line 1192
    .line 1193
    move-result v2

    .line 1194
    if-nez v2, :cond_47

    .line 1195
    .line 1196
    invoke-virtual {v4}, Lio/flutter/view/d;->e()Ljava/lang/CharSequence;

    .line 1197
    .line 1198
    .line 1199
    move-result-object v2

    .line 1200
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1201
    .line 1202
    const/16 v11, 0x1c

    .line 1203
    .line 1204
    if-ge v8, v11, :cond_46

    .line 1205
    .line 1206
    iget-object v8, v4, Lio/flutter/view/d;->z:Ljava/lang/String;

    .line 1207
    .line 1208
    if-eqz v8, :cond_46

    .line 1209
    .line 1210
    if-eqz v2, :cond_45

    .line 1211
    .line 1212
    move-object v10, v2

    .line 1213
    :cond_45
    new-instance v2, Ljava/lang/StringBuilder;

    .line 1214
    .line 1215
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1216
    .line 1217
    .line 1218
    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1219
    .line 1220
    .line 1221
    const-string v8, "\n"

    .line 1222
    .line 1223
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1224
    .line 1225
    .line 1226
    iget-object v8, v4, Lio/flutter/view/d;->z:Ljava/lang/String;

    .line 1227
    .line 1228
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1229
    .line 1230
    .line 1231
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1232
    .line 1233
    .line 1234
    move-result-object v2

    .line 1235
    :cond_46
    if-eqz v2, :cond_47

    .line 1236
    .line 1237
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1238
    .line 1239
    .line 1240
    :cond_47
    :goto_17
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1241
    .line 1242
    const/16 v8, 0x1c

    .line 1243
    .line 1244
    if-lt v2, v8, :cond_48

    .line 1245
    .line 1246
    iget-object v8, v4, Lio/flutter/view/d;->z:Ljava/lang/String;

    .line 1247
    .line 1248
    if-eqz v8, :cond_48

    .line 1249
    .line 1250
    invoke-static {v9, v8}, Lf0;->u(Landroid/view/accessibility/AccessibilityNodeInfo;Ljava/lang/String;)V

    .line 1251
    .line 1252
    .line 1253
    invoke-virtual {v4}, Lio/flutter/view/d;->e()Ljava/lang/CharSequence;

    .line 1254
    .line 1255
    .line 1256
    move-result-object v8

    .line 1257
    if-nez v8, :cond_48

    .line 1258
    .line 1259
    iget-object v8, v4, Lio/flutter/view/d;->z:Ljava/lang/String;

    .line 1260
    .line 1261
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1262
    .line 1263
    .line 1264
    :cond_48
    sget-object v8, Lio/flutter/view/c;->HAS_CHECKED_STATE:Lio/flutter/view/c;

    .line 1265
    .line 1266
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1267
    .line 1268
    .line 1269
    move-result v8

    .line 1270
    sget-object v10, Lio/flutter/view/c;->HAS_TOGGLED_STATE:Lio/flutter/view/c;

    .line 1271
    .line 1272
    invoke-virtual {v4, v10}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1273
    .line 1274
    .line 1275
    move-result v10

    .line 1276
    if-nez v8, :cond_4a

    .line 1277
    .line 1278
    if-eqz v10, :cond_49

    .line 1279
    .line 1280
    goto :goto_18

    .line 1281
    :cond_49
    const/4 v11, 0x0

    .line 1282
    goto :goto_19

    .line 1283
    :cond_4a
    :goto_18
    move v11, v3

    .line 1284
    :goto_19
    invoke-virtual {v9, v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCheckable(Z)V

    .line 1285
    .line 1286
    .line 1287
    const/16 v11, 0x24

    .line 1288
    .line 1289
    if-eqz v8, :cond_4f

    .line 1290
    .line 1291
    sget-object v8, Lio/flutter/view/c;->IS_IN_MUTUALLY_EXCLUSIVE_GROUP:Lio/flutter/view/c;

    .line 1292
    .line 1293
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1294
    .line 1295
    .line 1296
    move-result v8

    .line 1297
    if-eqz v8, :cond_4b

    .line 1298
    .line 1299
    const-string v8, "android.widget.RadioButton"

    .line 1300
    .line 1301
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 1302
    .line 1303
    .line 1304
    goto :goto_1a

    .line 1305
    :cond_4b
    const-string v8, "android.widget.CheckBox"

    .line 1306
    .line 1307
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 1308
    .line 1309
    .line 1310
    :goto_1a
    sget-object v8, Lio/flutter/view/c;->IS_CHECKED:Lio/flutter/view/c;

    .line 1311
    .line 1312
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1313
    .line 1314
    .line 1315
    move-result v8

    .line 1316
    sget-object v10, Lio/flutter/view/c;->IS_CHECK_STATE_MIXED:Lio/flutter/view/c;

    .line 1317
    .line 1318
    invoke-virtual {v4, v10}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1319
    .line 1320
    .line 1321
    move-result v10

    .line 1322
    if-lt v2, v11, :cond_4e

    .line 1323
    .line 1324
    if-eqz v10, :cond_4c

    .line 1325
    .line 1326
    move v8, v14

    .line 1327
    goto :goto_1b

    .line 1328
    :cond_4c
    if-eqz v8, :cond_4d

    .line 1329
    .line 1330
    move v8, v3

    .line 1331
    goto :goto_1b

    .line 1332
    :cond_4d
    const/4 v8, 0x0

    .line 1333
    :goto_1b
    invoke-static {v9, v8}, Lg9;->c(Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    .line 1334
    .line 1335
    .line 1336
    goto :goto_1c

    .line 1337
    :cond_4e
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 1338
    .line 1339
    .line 1340
    goto :goto_1c

    .line 1341
    :cond_4f
    if-eqz v10, :cond_51

    .line 1342
    .line 1343
    const-string v8, "android.widget.Switch"

    .line 1344
    .line 1345
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 1346
    .line 1347
    .line 1348
    sget-object v8, Lio/flutter/view/c;->IS_TOGGLED:Lio/flutter/view/c;

    .line 1349
    .line 1350
    invoke-virtual {v4, v8}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1351
    .line 1352
    .line 1353
    move-result v8

    .line 1354
    if-lt v2, v11, :cond_50

    .line 1355
    .line 1356
    invoke-static {v9, v8}, Lg9;->c(Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    .line 1357
    .line 1358
    .line 1359
    goto :goto_1c

    .line 1360
    :cond_50
    invoke-virtual {v9, v8}, Landroid/view/accessibility/AccessibilityNodeInfo;->setChecked(Z)V

    .line 1361
    .line 1362
    .line 1363
    :cond_51
    :goto_1c
    if-lt v2, v11, :cond_54

    .line 1364
    .line 1365
    sget-object v2, Lio/flutter/view/c;->HAS_EXPANDED_STATE:Lio/flutter/view/c;

    .line 1366
    .line 1367
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1368
    .line 1369
    .line 1370
    move-result v2

    .line 1371
    if-eqz v2, :cond_54

    .line 1372
    .line 1373
    sget-object v2, Lio/flutter/view/c;->IS_EXPANDED:Lio/flutter/view/c;

    .line 1374
    .line 1375
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1376
    .line 1377
    .line 1378
    move-result v2

    .line 1379
    if-eqz v2, :cond_52

    .line 1380
    .line 1381
    goto :goto_1d

    .line 1382
    :cond_52
    move v6, v3

    .line 1383
    :goto_1d
    invoke-static {v9, v6}, Lg9;->b(Landroid/view/accessibility/AccessibilityNodeInfo;I)V

    .line 1384
    .line 1385
    .line 1386
    sget-object v2, Lj0;->EXPAND:Lj0;

    .line 1387
    .line 1388
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 1389
    .line 1390
    .line 1391
    move-result v2

    .line 1392
    if-eqz v2, :cond_53

    .line 1393
    .line 1394
    const/high16 v2, 0x40000

    .line 1395
    .line 1396
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 1397
    .line 1398
    .line 1399
    :cond_53
    sget-object v2, Lj0;->COLLAPSE:Lj0;

    .line 1400
    .line 1401
    invoke-virtual {v4, v2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 1402
    .line 1403
    .line 1404
    move-result v2

    .line 1405
    if-eqz v2, :cond_54

    .line 1406
    .line 1407
    const/high16 v2, 0x80000

    .line 1408
    .line 1409
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    .line 1410
    .line 1411
    .line 1412
    :cond_54
    invoke-virtual {v1, v9, v4}, Lmo2;->g(Landroid/view/accessibility/AccessibilityNodeInfo;Lio/flutter/view/d;)V

    .line 1413
    .line 1414
    .line 1415
    iget-object v1, v4, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 1416
    .line 1417
    if-eqz v1, :cond_55

    .line 1418
    .line 1419
    iget v1, v1, Lio/flutter/view/d;->b:I

    .line 1420
    .line 1421
    invoke-virtual {v9, v7, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;I)V

    .line 1422
    .line 1423
    .line 1424
    goto :goto_1e

    .line 1425
    :cond_55
    invoke-virtual {v9, v7}, Landroid/view/accessibility/AccessibilityNodeInfo;->setParent(Landroid/view/View;)V

    .line 1426
    .line 1427
    .line 1428
    :goto_1e
    iget v1, v4, Lio/flutter/view/d;->G:I

    .line 1429
    .line 1430
    if-eq v1, v5, :cond_56

    .line 1431
    .line 1432
    invoke-virtual {v9, v7, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setTraversalAfter(Landroid/view/View;I)V

    .line 1433
    .line 1434
    .line 1435
    :cond_56
    iget-object v1, v4, Lio/flutter/view/d;->f0:Landroid/graphics/Rect;

    .line 1436
    .line 1437
    iget-object v2, v4, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 1438
    .line 1439
    if-eqz v2, :cond_57

    .line 1440
    .line 1441
    iget-object v2, v2, Lio/flutter/view/d;->f0:Landroid/graphics/Rect;

    .line 1442
    .line 1443
    new-instance v6, Landroid/graphics/Rect;

    .line 1444
    .line 1445
    invoke-direct {v6, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 1446
    .line 1447
    .line 1448
    iget v8, v2, Landroid/graphics/Rect;->left:I

    .line 1449
    .line 1450
    neg-int v8, v8

    .line 1451
    iget v2, v2, Landroid/graphics/Rect;->top:I

    .line 1452
    .line 1453
    neg-int v2, v2

    .line 1454
    invoke-virtual {v6, v8, v2}, Landroid/graphics/Rect;->offset(II)V

    .line 1455
    .line 1456
    .line 1457
    invoke-virtual {v9, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    .line 1458
    .line 1459
    .line 1460
    goto :goto_1f

    .line 1461
    :cond_57
    invoke-virtual {v9, v1}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInParent(Landroid/graphics/Rect;)V

    .line 1462
    .line 1463
    .line 1464
    :goto_1f
    new-instance v2, Landroid/graphics/Rect;

    .line 1465
    .line 1466
    invoke-direct {v2, v1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    .line 1467
    .line 1468
    .line 1469
    new-array v1, v14, [I

    .line 1470
    .line 1471
    invoke-virtual {v7, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 1472
    .line 1473
    .line 1474
    const/16 v16, 0x0

    .line 1475
    .line 1476
    aget v6, v1, v16

    .line 1477
    .line 1478
    aget v1, v1, v3

    .line 1479
    .line 1480
    invoke-virtual {v2, v6, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 1481
    .line 1482
    .line 1483
    invoke-virtual {v9, v2}, Landroid/view/accessibility/AccessibilityNodeInfo;->setBoundsInScreen(Landroid/graphics/Rect;)V

    .line 1484
    .line 1485
    .line 1486
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setVisibleToUser(Z)V

    .line 1487
    .line 1488
    .line 1489
    sget-object v1, Lio/flutter/view/c;->HAS_ENABLED_STATE:Lio/flutter/view/c;

    .line 1490
    .line 1491
    invoke-virtual {v4, v1}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1492
    .line 1493
    .line 1494
    move-result v1

    .line 1495
    if-eqz v1, :cond_59

    .line 1496
    .line 1497
    sget-object v1, Lio/flutter/view/c;->IS_ENABLED:Lio/flutter/view/c;

    .line 1498
    .line 1499
    invoke-virtual {v4, v1}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1500
    .line 1501
    .line 1502
    move-result v1

    .line 1503
    if-eqz v1, :cond_58

    .line 1504
    .line 1505
    goto :goto_20

    .line 1506
    :cond_58
    move/from16 v3, v16

    .line 1507
    .line 1508
    :cond_59
    :goto_20
    invoke-virtual {v9, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->setEnabled(Z)V

    .line 1509
    .line 1510
    .line 1511
    iget-object v1, v4, Lio/flutter/view/d;->W:Ljava/util/ArrayList;

    .line 1512
    .line 1513
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    .line 1514
    .line 1515
    .line 1516
    move-result v2

    .line 1517
    move/from16 v6, v16

    .line 1518
    .line 1519
    :goto_21
    if-ge v6, v2, :cond_5c

    .line 1520
    .line 1521
    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1522
    .line 1523
    .line 1524
    move-result-object v3

    .line 1525
    add-int/lit8 v6, v6, 0x1

    .line 1526
    .line 1527
    check-cast v3, Lio/flutter/view/d;

    .line 1528
    .line 1529
    sget-object v4, Lio/flutter/view/c;->IS_HIDDEN:Lio/flutter/view/c;

    .line 1530
    .line 1531
    invoke-virtual {v3, v4}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 1532
    .line 1533
    .line 1534
    move-result v4

    .line 1535
    if-eqz v4, :cond_5a

    .line 1536
    .line 1537
    goto :goto_21

    .line 1538
    :cond_5a
    iget v4, v3, Lio/flutter/view/d;->i:I

    .line 1539
    .line 1540
    if-eq v4, v5, :cond_5b

    .line 1541
    .line 1542
    invoke-interface {v0, v4}, Liw0;->d(I)V

    .line 1543
    .line 1544
    .line 1545
    iget v4, v3, Lio/flutter/view/d;->i:I

    .line 1546
    .line 1547
    invoke-interface {v0, v4}, Liw0;->c(I)Z

    .line 1548
    .line 1549
    .line 1550
    :cond_5b
    iget v3, v3, Lio/flutter/view/d;->b:I

    .line 1551
    .line 1552
    invoke-virtual {v9, v7, v3}, Landroid/view/accessibility/AccessibilityNodeInfo;->addChild(Landroid/view/View;I)V

    .line 1553
    .line 1554
    .line 1555
    goto :goto_21

    .line 1556
    :cond_5c
    return-object v9

    .line 1557
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public final d(II)Landroid/view/accessibility/AccessibilityEvent;
    .locals 1

    .line 1
    invoke-static {p2}, Landroid/view/accessibility/AccessibilityEvent;->obtain(I)Landroid/view/accessibility/AccessibilityEvent;

    .line 2
    .line 3
    .line 4
    move-result-object p2

    .line 5
    iget-object p0, p0, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {p2, v0}, Landroid/view/accessibility/AccessibilityEvent;->setPackageName(Ljava/lang/CharSequence;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {p2, p0, p1}, Landroid/view/accessibility/AccessibilityRecord;->setSource(Landroid/view/View;I)V

    .line 19
    .line 20
    .line 21
    return-object p2
.end method

.method public final e(Landroid/view/MotionEvent;Z)Z
    .locals 12

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    iget-object v2, p0, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 7
    .line 8
    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-nez v2, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    iget-object v2, p0, Lio/flutter/view/e;->g:Ljava/util/HashMap;

    .line 16
    .line 17
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    if-eqz v3, :cond_1

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_1
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 25
    .line 26
    .line 27
    move-result-object v3

    .line 28
    check-cast v3, Lio/flutter/view/d;

    .line 29
    .line 30
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 31
    .line 32
    .line 33
    move-result v4

    .line 34
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 35
    .line 36
    .line 37
    move-result v5

    .line 38
    const/4 v6, 0x4

    .line 39
    new-array v7, v6, [F

    .line 40
    .line 41
    aput v4, v7, v0

    .line 42
    .line 43
    const/4 v4, 0x1

    .line 44
    aput v5, v7, v4

    .line 45
    .line 46
    const/4 v5, 0x2

    .line 47
    const/4 v8, 0x0

    .line 48
    aput v8, v7, v5

    .line 49
    .line 50
    const/4 v9, 0x3

    .line 51
    const/high16 v10, 0x3f800000    # 1.0f

    .line 52
    .line 53
    aput v10, v7, v9

    .line 54
    .line 55
    invoke-virtual {v3, v7, p2}, Lio/flutter/view/d;->i([FZ)Lio/flutter/view/d;

    .line 56
    .line 57
    .line 58
    move-result-object v3

    .line 59
    if-eqz v3, :cond_3

    .line 60
    .line 61
    iget v7, v3, Lio/flutter/view/d;->i:I

    .line 62
    .line 63
    const/4 v11, -0x1

    .line 64
    if-eq v7, v11, :cond_3

    .line 65
    .line 66
    if-eqz p2, :cond_2

    .line 67
    .line 68
    :goto_0
    return v0

    .line 69
    :cond_2
    iget-object p0, p0, Lio/flutter/view/e;->d:Lio/flutter/view/AccessibilityViewEmbedder;

    .line 70
    .line 71
    iget p2, v3, Lio/flutter/view/d;->b:I

    .line 72
    .line 73
    invoke-virtual {p0, p2, p1}, Lio/flutter/view/AccessibilityViewEmbedder;->onAccessibilityHoverEvent(ILandroid/view/MotionEvent;)Z

    .line 74
    .line 75
    .line 76
    move-result p0

    .line 77
    return p0

    .line 78
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    .line 79
    .line 80
    .line 81
    move-result v3

    .line 82
    const/16 v7, 0x9

    .line 83
    .line 84
    const/16 v11, 0x100

    .line 85
    .line 86
    if-eq v3, v7, :cond_6

    .line 87
    .line 88
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    .line 89
    .line 90
    .line 91
    move-result v3

    .line 92
    const/4 v7, 0x7

    .line 93
    if-ne v3, v7, :cond_4

    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    .line 97
    .line 98
    .line 99
    move-result p2

    .line 100
    const/16 v1, 0xa

    .line 101
    .line 102
    if-ne p2, v1, :cond_5

    .line 103
    .line 104
    iget-object p1, p0, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 105
    .line 106
    if-eqz p1, :cond_a

    .line 107
    .line 108
    iget p1, p1, Lio/flutter/view/d;->b:I

    .line 109
    .line 110
    invoke-virtual {p0, p1, v11}, Lio/flutter/view/e;->g(II)V

    .line 111
    .line 112
    .line 113
    const/4 p1, 0x0

    .line 114
    iput-object p1, p0, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    return v0

    .line 121
    :cond_6
    :goto_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    .line 122
    .line 123
    .line 124
    move-result v3

    .line 125
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    .line 126
    .line 127
    .line 128
    move-result p1

    .line 129
    invoke-virtual {v2}, Ljava/util/HashMap;->isEmpty()Z

    .line 130
    .line 131
    .line 132
    move-result v7

    .line 133
    if-eqz v7, :cond_7

    .line 134
    .line 135
    goto :goto_2

    .line 136
    :cond_7
    invoke-virtual {v2, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    move-result-object v1

    .line 140
    check-cast v1, Lio/flutter/view/d;

    .line 141
    .line 142
    new-array v2, v6, [F

    .line 143
    .line 144
    aput v3, v2, v0

    .line 145
    .line 146
    aput p1, v2, v4

    .line 147
    .line 148
    aput v8, v2, v5

    .line 149
    .line 150
    aput v10, v2, v9

    .line 151
    .line 152
    invoke-virtual {v1, v2, p2}, Lio/flutter/view/d;->i([FZ)Lio/flutter/view/d;

    .line 153
    .line 154
    .line 155
    move-result-object p1

    .line 156
    iget-object p2, p0, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 157
    .line 158
    if-eq p1, p2, :cond_a

    .line 159
    .line 160
    if-eqz p1, :cond_8

    .line 161
    .line 162
    iget p2, p1, Lio/flutter/view/d;->b:I

    .line 163
    .line 164
    const/16 v0, 0x80

    .line 165
    .line 166
    invoke-virtual {p0, p2, v0}, Lio/flutter/view/e;->g(II)V

    .line 167
    .line 168
    .line 169
    :cond_8
    iget-object p2, p0, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 170
    .line 171
    if-eqz p2, :cond_9

    .line 172
    .line 173
    iget p2, p2, Lio/flutter/view/d;->b:I

    .line 174
    .line 175
    invoke-virtual {p0, p2, v11}, Lio/flutter/view/e;->g(II)V

    .line 176
    .line 177
    .line 178
    :cond_9
    iput-object p1, p0, Lio/flutter/view/e;->o:Lio/flutter/view/d;

    .line 179
    .line 180
    :cond_a
    :goto_2
    return v4
.end method

.method public final f(Lio/flutter/view/d;ILandroid/os/Bundle;Z)Z
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    move/from16 v2, p2

    .line 6
    .line 7
    move-object/from16 v3, p3

    .line 8
    .line 9
    const-string v4, "ACTION_ARGUMENT_MOVEMENT_GRANULARITY_INT"

    .line 10
    .line 11
    invoke-virtual {v3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    move-result v4

    .line 15
    const-string v5, "ACTION_ARGUMENT_EXTEND_SELECTION_BOOLEAN"

    .line 16
    .line 17
    invoke-virtual {v3, v5}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    iget v5, v1, Lio/flutter/view/d;->g:I

    .line 22
    .line 23
    iget v6, v1, Lio/flutter/view/d;->h:I

    .line 24
    .line 25
    const/16 v7, 0x10

    .line 26
    .line 27
    const/16 v8, 0x8

    .line 28
    .line 29
    const/4 v9, 0x4

    .line 30
    const/4 v10, 0x2

    .line 31
    const/4 v11, 0x0

    .line 32
    const/4 v12, 0x1

    .line 33
    if-ltz v6, :cond_d

    .line 34
    .line 35
    if-gez v5, :cond_0

    .line 36
    .line 37
    goto/16 :goto_1

    .line 38
    .line 39
    :cond_0
    if-eq v4, v12, :cond_a

    .line 40
    .line 41
    if-eq v4, v10, :cond_7

    .line 42
    .line 43
    if-eq v4, v9, :cond_3

    .line 44
    .line 45
    if-eq v4, v8, :cond_1

    .line 46
    .line 47
    if-eq v4, v7, :cond_1

    .line 48
    .line 49
    goto/16 :goto_0

    .line 50
    .line 51
    :cond_1
    if-eqz p4, :cond_2

    .line 52
    .line 53
    iget-object v13, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 54
    .line 55
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 56
    .line 57
    .line 58
    move-result v13

    .line 59
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 60
    .line 61
    goto/16 :goto_0

    .line 62
    .line 63
    :cond_2
    iput v11, v1, Lio/flutter/view/d;->h:I

    .line 64
    .line 65
    goto/16 :goto_0

    .line 66
    .line 67
    :cond_3
    if-eqz p4, :cond_5

    .line 68
    .line 69
    iget-object v13, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 70
    .line 71
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 72
    .line 73
    .line 74
    move-result v13

    .line 75
    if-ge v6, v13, :cond_5

    .line 76
    .line 77
    const-string v13, "(?!^)(\\n)"

    .line 78
    .line 79
    invoke-static {v13}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 80
    .line 81
    .line 82
    move-result-object v13

    .line 83
    iget-object v14, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 84
    .line 85
    iget v15, v1, Lio/flutter/view/d;->h:I

    .line 86
    .line 87
    invoke-virtual {v14, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v14

    .line 91
    invoke-virtual {v13, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 92
    .line 93
    .line 94
    move-result-object v13

    .line 95
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    .line 96
    .line 97
    .line 98
    move-result v14

    .line 99
    if-eqz v14, :cond_4

    .line 100
    .line 101
    iget v14, v1, Lio/flutter/view/d;->h:I

    .line 102
    .line 103
    invoke-virtual {v13, v12}, Ljava/util/regex/Matcher;->start(I)I

    .line 104
    .line 105
    .line 106
    move-result v13

    .line 107
    add-int/2addr v13, v14

    .line 108
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 109
    .line 110
    goto/16 :goto_0

    .line 111
    .line 112
    :cond_4
    iget-object v13, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 113
    .line 114
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 115
    .line 116
    .line 117
    move-result v13

    .line 118
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 119
    .line 120
    goto/16 :goto_0

    .line 121
    .line 122
    :cond_5
    if-nez p4, :cond_c

    .line 123
    .line 124
    iget v13, v1, Lio/flutter/view/d;->h:I

    .line 125
    .line 126
    if-lez v13, :cond_c

    .line 127
    .line 128
    const-string v13, "(?s:.*)(\\n)"

    .line 129
    .line 130
    invoke-static {v13}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 131
    .line 132
    .line 133
    move-result-object v13

    .line 134
    iget-object v14, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 135
    .line 136
    iget v15, v1, Lio/flutter/view/d;->h:I

    .line 137
    .line 138
    invoke-virtual {v14, v11, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 139
    .line 140
    .line 141
    move-result-object v14

    .line 142
    invoke-virtual {v13, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 143
    .line 144
    .line 145
    move-result-object v13

    .line 146
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    .line 147
    .line 148
    .line 149
    move-result v14

    .line 150
    if-eqz v14, :cond_6

    .line 151
    .line 152
    invoke-virtual {v13, v12}, Ljava/util/regex/Matcher;->start(I)I

    .line 153
    .line 154
    .line 155
    move-result v13

    .line 156
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 157
    .line 158
    goto/16 :goto_0

    .line 159
    .line 160
    :cond_6
    iput v11, v1, Lio/flutter/view/d;->h:I

    .line 161
    .line 162
    goto/16 :goto_0

    .line 163
    .line 164
    :cond_7
    if-eqz p4, :cond_9

    .line 165
    .line 166
    iget-object v13, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 167
    .line 168
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 169
    .line 170
    .line 171
    move-result v13

    .line 172
    if-ge v6, v13, :cond_9

    .line 173
    .line 174
    const-string v13, "\\p{L}(\\b)"

    .line 175
    .line 176
    invoke-static {v13}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 177
    .line 178
    .line 179
    move-result-object v13

    .line 180
    iget-object v14, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 181
    .line 182
    iget v15, v1, Lio/flutter/view/d;->h:I

    .line 183
    .line 184
    invoke-virtual {v14, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v14

    .line 188
    invoke-virtual {v13, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 189
    .line 190
    .line 191
    move-result-object v13

    .line 192
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    .line 193
    .line 194
    .line 195
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    .line 196
    .line 197
    .line 198
    move-result v14

    .line 199
    if-eqz v14, :cond_8

    .line 200
    .line 201
    iget v14, v1, Lio/flutter/view/d;->h:I

    .line 202
    .line 203
    invoke-virtual {v13, v12}, Ljava/util/regex/Matcher;->start(I)I

    .line 204
    .line 205
    .line 206
    move-result v13

    .line 207
    add-int/2addr v13, v14

    .line 208
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 209
    .line 210
    goto :goto_0

    .line 211
    :cond_8
    iget-object v13, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 212
    .line 213
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 214
    .line 215
    .line 216
    move-result v13

    .line 217
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 218
    .line 219
    goto :goto_0

    .line 220
    :cond_9
    if-nez p4, :cond_c

    .line 221
    .line 222
    iget v13, v1, Lio/flutter/view/d;->h:I

    .line 223
    .line 224
    if-lez v13, :cond_c

    .line 225
    .line 226
    const-string v13, "(?s:.*)(\\b)\\p{L}"

    .line 227
    .line 228
    invoke-static {v13}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 229
    .line 230
    .line 231
    move-result-object v13

    .line 232
    iget-object v14, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 233
    .line 234
    iget v15, v1, Lio/flutter/view/d;->h:I

    .line 235
    .line 236
    invoke-virtual {v14, v11, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 237
    .line 238
    .line 239
    move-result-object v14

    .line 240
    invoke-virtual {v13, v14}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 241
    .line 242
    .line 243
    move-result-object v13

    .line 244
    invoke-virtual {v13}, Ljava/util/regex/Matcher;->find()Z

    .line 245
    .line 246
    .line 247
    move-result v14

    .line 248
    if-eqz v14, :cond_c

    .line 249
    .line 250
    invoke-virtual {v13, v12}, Ljava/util/regex/Matcher;->start(I)I

    .line 251
    .line 252
    .line 253
    move-result v13

    .line 254
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 255
    .line 256
    goto :goto_0

    .line 257
    :cond_a
    if-eqz p4, :cond_b

    .line 258
    .line 259
    iget-object v13, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 260
    .line 261
    invoke-virtual {v13}, Ljava/lang/String;->length()I

    .line 262
    .line 263
    .line 264
    move-result v13

    .line 265
    if-ge v6, v13, :cond_b

    .line 266
    .line 267
    iget v13, v1, Lio/flutter/view/d;->h:I

    .line 268
    .line 269
    add-int/2addr v13, v12

    .line 270
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 271
    .line 272
    goto :goto_0

    .line 273
    :cond_b
    if-nez p4, :cond_c

    .line 274
    .line 275
    iget v13, v1, Lio/flutter/view/d;->h:I

    .line 276
    .line 277
    if-lez v13, :cond_c

    .line 278
    .line 279
    sub-int/2addr v13, v12

    .line 280
    iput v13, v1, Lio/flutter/view/d;->h:I

    .line 281
    .line 282
    :cond_c
    :goto_0
    if-nez v3, :cond_d

    .line 283
    .line 284
    iget v13, v1, Lio/flutter/view/d;->h:I

    .line 285
    .line 286
    iput v13, v1, Lio/flutter/view/d;->g:I

    .line 287
    .line 288
    :cond_d
    :goto_1
    iget v13, v1, Lio/flutter/view/d;->g:I

    .line 289
    .line 290
    if-ne v5, v13, :cond_e

    .line 291
    .line 292
    iget v5, v1, Lio/flutter/view/d;->h:I

    .line 293
    .line 294
    if-eq v6, v5, :cond_10

    .line 295
    .line 296
    :cond_e
    iget-object v5, v1, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 297
    .line 298
    if-eqz v5, :cond_f

    .line 299
    .line 300
    goto :goto_2

    .line 301
    :cond_f
    const-string v5, ""

    .line 302
    .line 303
    :goto_2
    iget v6, v1, Lio/flutter/view/d;->b:I

    .line 304
    .line 305
    const/16 v13, 0x2000

    .line 306
    .line 307
    invoke-virtual {v0, v6, v13}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 308
    .line 309
    .line 310
    move-result-object v6

    .line 311
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    .line 312
    .line 313
    .line 314
    move-result-object v13

    .line 315
    invoke-interface {v13, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 316
    .line 317
    .line 318
    iget v13, v1, Lio/flutter/view/d;->g:I

    .line 319
    .line 320
    invoke-virtual {v6, v13}, Landroid/view/accessibility/AccessibilityRecord;->setFromIndex(I)V

    .line 321
    .line 322
    .line 323
    iget v13, v1, Lio/flutter/view/d;->h:I

    .line 324
    .line 325
    invoke-virtual {v6, v13}, Landroid/view/accessibility/AccessibilityRecord;->setToIndex(I)V

    .line 326
    .line 327
    .line 328
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 329
    .line 330
    .line 331
    move-result v5

    .line 332
    invoke-virtual {v6, v5}, Landroid/view/accessibility/AccessibilityRecord;->setItemCount(I)V

    .line 333
    .line 334
    .line 335
    invoke-virtual {v0, v6}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 336
    .line 337
    .line 338
    :cond_10
    iget-object v0, v0, Lio/flutter/view/e;->b:Lo4;

    .line 339
    .line 340
    if-eq v4, v12, :cond_14

    .line 341
    .line 342
    if-eq v4, v10, :cond_12

    .line 343
    .line 344
    if-eq v4, v9, :cond_11

    .line 345
    .line 346
    if-eq v4, v8, :cond_11

    .line 347
    .line 348
    if-eq v4, v7, :cond_11

    .line 349
    .line 350
    goto :goto_3

    .line 351
    :cond_11
    return v12

    .line 352
    :cond_12
    if-eqz p4, :cond_13

    .line 353
    .line 354
    sget-object v4, Lj0;->MOVE_CURSOR_FORWARD_BY_WORD:Lj0;

    .line 355
    .line 356
    invoke-virtual {v1, v4}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 357
    .line 358
    .line 359
    move-result v5

    .line 360
    if-eqz v5, :cond_13

    .line 361
    .line 362
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 363
    .line 364
    .line 365
    move-result-object v1

    .line 366
    invoke-virtual {v0, v2, v4, v1}, Lo4;->l(ILj0;Ljava/io/Serializable;)V

    .line 367
    .line 368
    .line 369
    return v12

    .line 370
    :cond_13
    if-nez p4, :cond_16

    .line 371
    .line 372
    sget-object v4, Lj0;->MOVE_CURSOR_BACKWARD_BY_WORD:Lj0;

    .line 373
    .line 374
    invoke-virtual {v1, v4}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 375
    .line 376
    .line 377
    move-result v1

    .line 378
    if-eqz v1, :cond_16

    .line 379
    .line 380
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 381
    .line 382
    .line 383
    move-result-object v1

    .line 384
    invoke-virtual {v0, v2, v4, v1}, Lo4;->l(ILj0;Ljava/io/Serializable;)V

    .line 385
    .line 386
    .line 387
    return v12

    .line 388
    :cond_14
    if-eqz p4, :cond_15

    .line 389
    .line 390
    sget-object v4, Lj0;->MOVE_CURSOR_FORWARD_BY_CHARACTER:Lj0;

    .line 391
    .line 392
    invoke-virtual {v1, v4}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 393
    .line 394
    .line 395
    move-result v5

    .line 396
    if-eqz v5, :cond_15

    .line 397
    .line 398
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 399
    .line 400
    .line 401
    move-result-object v1

    .line 402
    invoke-virtual {v0, v2, v4, v1}, Lo4;->l(ILj0;Ljava/io/Serializable;)V

    .line 403
    .line 404
    .line 405
    return v12

    .line 406
    :cond_15
    if-nez p4, :cond_16

    .line 407
    .line 408
    sget-object v4, Lj0;->MOVE_CURSOR_BACKWARD_BY_CHARACTER:Lj0;

    .line 409
    .line 410
    invoke-virtual {v1, v4}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 411
    .line 412
    .line 413
    move-result v1

    .line 414
    if-eqz v1, :cond_16

    .line 415
    .line 416
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 417
    .line 418
    .line 419
    move-result-object v1

    .line 420
    invoke-virtual {v0, v2, v4, v1}, Lo4;->l(ILj0;Ljava/io/Serializable;)V

    .line 421
    .line 422
    .line 423
    return v12

    .line 424
    :cond_16
    :goto_3
    return v11
.end method

.method public final findFocus(I)Landroid/view/accessibility/AccessibilityNodeInfo;
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    if-eq p1, v0, :cond_0

    .line 3
    .line 4
    const/4 v0, 0x2

    .line 5
    if-eq p1, v0, :cond_1

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-object p1, p0, Lio/flutter/view/e;->m:Lio/flutter/view/d;

    .line 9
    .line 10
    if-eqz p1, :cond_1

    .line 11
    .line 12
    iget p1, p1, Lio/flutter/view/d;->b:I

    .line 13
    .line 14
    invoke-virtual {p0, p1}, Lio/flutter/view/e;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    return-object p0

    .line 19
    :cond_1
    iget-object p1, p0, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 20
    .line 21
    if-eqz p1, :cond_2

    .line 22
    .line 23
    iget p1, p1, Lio/flutter/view/d;->b:I

    .line 24
    .line 25
    invoke-virtual {p0, p1}, Lio/flutter/view/e;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    return-object p0

    .line 30
    :cond_2
    iget-object p1, p0, Lio/flutter/view/e;->j:Ljava/lang/Integer;

    .line 31
    .line 32
    if-eqz p1, :cond_3

    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 35
    .line 36
    .line 37
    move-result p1

    .line 38
    invoke-virtual {p0, p1}, Lio/flutter/view/e;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0

    .line 43
    :cond_3
    :goto_0
    const/4 p0, 0x0

    .line 44
    return-object p0
.end method

.method public final g(II)V
    .locals 1

    .line 1
    iget-object v0, p0, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    invoke-virtual {p0, p1, p2}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    invoke-virtual {p0, p1}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final h(Landroid/view/accessibility/AccessibilityEvent;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    iget-object p0, p0, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 11
    .line 12
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-interface {v0, p0, p1}, Landroid/view/ViewParent;->requestSendAccessibilityEvent(Landroid/view/View;Landroid/view/accessibility/AccessibilityEvent;)Z

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method public final i(II)V
    .locals 1

    .line 1
    const/16 v0, 0x800

    .line 2
    .line 3
    invoke-virtual {p0, p1, v0}, Lio/flutter/view/e;->d(II)Landroid/view/accessibility/AccessibilityEvent;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1, p2}, Landroid/view/accessibility/AccessibilityEvent;->setContentChangeTypes(I)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lio/flutter/view/e;->h(Landroid/view/accessibility/AccessibilityEvent;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public final j()V
    .locals 2

    .line 1
    iget-object v0, p0, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "uimode"

    .line 8
    .line 9
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    check-cast v0, Landroid/app/UiModeManager;

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    sget-object v0, Lio/flutter/view/b;->HIGH_CONTRAST:Lio/flutter/view/b;

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-virtual {p0, v0, v1}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    invoke-static {v0}, Lo0;->a(Landroid/app/UiModeManager;)Z

    .line 25
    .line 26
    .line 27
    move-result v0

    .line 28
    sget-object v1, Lio/flutter/view/b;->HIGH_CONTRAST:Lio/flutter/view/b;

    .line 29
    .line 30
    invoke-virtual {p0, v1, v0}, Lio/flutter/view/e;->l(Lio/flutter/view/b;Z)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method public final k(Lio/flutter/view/d;)Z
    .locals 5

    .line 1
    iget v0, p1, Lio/flutter/view/d;->j:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-le v0, v2, :cond_7

    .line 6
    .line 7
    iget-object v0, p0, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    if-eqz v0, :cond_3

    .line 11
    .line 12
    iget-object v0, v0, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 13
    .line 14
    :goto_0
    if-eqz v0, :cond_2

    .line 15
    .line 16
    if-ne v0, p1, :cond_0

    .line 17
    .line 18
    move v4, v2

    .line 19
    goto :goto_1

    .line 20
    :cond_0
    move v4, v1

    .line 21
    :goto_1
    if-eqz v4, :cond_1

    .line 22
    .line 23
    goto :goto_2

    .line 24
    :cond_1
    iget-object v0, v0, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_2
    move-object v0, v3

    .line 28
    :goto_2
    if-eqz v0, :cond_3

    .line 29
    .line 30
    return v2

    .line 31
    :cond_3
    iget-object p0, p0, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 32
    .line 33
    if-eqz p0, :cond_6

    .line 34
    .line 35
    iget-object p0, p0, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 36
    .line 37
    :goto_3
    if-eqz p0, :cond_5

    .line 38
    .line 39
    sget-object p1, Lio/flutter/view/c;->HAS_IMPLICIT_SCROLLING:Lio/flutter/view/c;

    .line 40
    .line 41
    invoke-virtual {p0, p1}, Lio/flutter/view/d;->h(Lio/flutter/view/c;)Z

    .line 42
    .line 43
    .line 44
    move-result p1

    .line 45
    if-eqz p1, :cond_4

    .line 46
    .line 47
    move-object v3, p0

    .line 48
    goto :goto_4

    .line 49
    :cond_4
    iget-object p0, p0, Lio/flutter/view/d;->V:Lio/flutter/view/d;

    .line 50
    .line 51
    goto :goto_3

    .line 52
    :cond_5
    :goto_4
    if-eqz v3, :cond_6

    .line 53
    .line 54
    goto :goto_5

    .line 55
    :cond_6
    return v2

    .line 56
    :cond_7
    :goto_5
    return v1
.end method

.method public final l(Lio/flutter/view/b;Z)V
    .locals 1

    .line 1
    iget v0, p0, Lio/flutter/view/e;->k:I

    .line 2
    .line 3
    if-eqz p2, :cond_0

    .line 4
    .line 5
    iget p1, p1, Lio/flutter/view/b;->value:I

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lio/flutter/view/e;->k:I

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_0
    iget p1, p1, Lio/flutter/view/b;->value:I

    .line 12
    .line 13
    not-int p1, p1

    .line 14
    and-int/2addr p1, v0

    .line 15
    iput p1, p0, Lio/flutter/view/e;->k:I

    .line 16
    .line 17
    :goto_0
    iget-object p0, p0, Lio/flutter/view/e;->b:Lo4;

    .line 18
    .line 19
    iget-object p0, p0, Lo4;->X:Ljava/lang/Object;

    .line 20
    .line 21
    check-cast p0, Lio/flutter/embedding/engine/FlutterJNI;

    .line 22
    .line 23
    invoke-virtual {p0, p1}, Lio/flutter/embedding/engine/FlutterJNI;->setAccessibilityFeatures(I)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final performAction(IILandroid/os/Bundle;)Z
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    const/high16 v1, 0x10000

    .line 3
    .line 4
    if-lt p1, v1, :cond_1

    .line 5
    .line 6
    iget-object v1, p0, Lio/flutter/view/e;->d:Lio/flutter/view/AccessibilityViewEmbedder;

    .line 7
    .line 8
    invoke-virtual {v1, p1, p2, p3}, Lio/flutter/view/AccessibilityViewEmbedder;->performAction(IILandroid/os/Bundle;)Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    const/16 p3, 0x80

    .line 15
    .line 16
    if-ne p2, p3, :cond_0

    .line 17
    .line 18
    iput-object v0, p0, Lio/flutter/view/e;->j:Ljava/lang/Integer;

    .line 19
    .line 20
    :cond_0
    return p1

    .line 21
    :cond_1
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    iget-object v3, p0, Lio/flutter/view/e;->g:Ljava/util/HashMap;

    .line 26
    .line 27
    invoke-virtual {v3, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    check-cast v2, Lio/flutter/view/d;

    .line 32
    .line 33
    const/4 v4, 0x0

    .line 34
    if-nez v2, :cond_2

    .line 35
    .line 36
    goto/16 :goto_2

    .line 37
    .line 38
    :cond_2
    const/4 v5, 0x4

    .line 39
    const/4 v6, 0x1

    .line 40
    iget-object v7, p0, Lio/flutter/view/e;->b:Lo4;

    .line 41
    .line 42
    sparse-switch p2, :sswitch_data_0

    .line 43
    .line 44
    .line 45
    sget p3, Lio/flutter/view/e;->C:I

    .line 46
    .line 47
    sub-int/2addr p2, p3

    .line 48
    iget-object p0, p0, Lio/flutter/view/e;->h:Ljava/util/HashMap;

    .line 49
    .line 50
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 51
    .line 52
    .line 53
    move-result-object p2

    .line 54
    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    check-cast p0, Lp0;

    .line 59
    .line 60
    if-eqz p0, :cond_9

    .line 61
    .line 62
    sget-object p2, Lj0;->CUSTOM_ACTION:Lj0;

    .line 63
    .line 64
    iget p0, p0, Lp0;->b:I

    .line 65
    .line 66
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 67
    .line 68
    .line 69
    move-result-object p0

    .line 70
    invoke-virtual {v7, p1, p2, p0}, Lo4;->l(ILj0;Ljava/io/Serializable;)V

    .line 71
    .line 72
    .line 73
    return v6

    .line 74
    :sswitch_0
    sget-object p0, Lj0;->SHOW_ON_SCREEN:Lj0;

    .line 75
    .line 76
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 77
    .line 78
    .line 79
    return v6

    .line 80
    :sswitch_1
    if-eqz p3, :cond_3

    .line 81
    .line 82
    const-string p0, "ACTION_ARGUMENT_SET_TEXT_CHARSEQUENCE"

    .line 83
    .line 84
    invoke-virtual {p3, p0}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 85
    .line 86
    .line 87
    move-result p2

    .line 88
    if-eqz p2, :cond_3

    .line 89
    .line 90
    invoke-virtual {p3, p0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    goto :goto_0

    .line 95
    :cond_3
    const-string p0, ""

    .line 96
    .line 97
    :goto_0
    sget-object p2, Lj0;->SET_TEXT:Lj0;

    .line 98
    .line 99
    invoke-virtual {v7, p1, p2, p0}, Lo4;->l(ILj0;Ljava/io/Serializable;)V

    .line 100
    .line 101
    .line 102
    iput-object p0, v2, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 103
    .line 104
    iput-object v0, v2, Lio/flutter/view/d;->s:Ljava/util/ArrayList;

    .line 105
    .line 106
    return v6

    .line 107
    :sswitch_2
    sget-object p0, Lj0;->DISMISS:Lj0;

    .line 108
    .line 109
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 110
    .line 111
    .line 112
    return v6

    .line 113
    :sswitch_3
    sget-object p0, Lj0;->COLLAPSE:Lj0;

    .line 114
    .line 115
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 116
    .line 117
    .line 118
    return v6

    .line 119
    :sswitch_4
    sget-object p0, Lj0;->EXPAND:Lj0;

    .line 120
    .line 121
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 122
    .line 123
    .line 124
    return v6

    .line 125
    :sswitch_5
    new-instance p0, Ljava/util/HashMap;

    .line 126
    .line 127
    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 128
    .line 129
    .line 130
    const-string p2, "extent"

    .line 131
    .line 132
    const-string v0, "base"

    .line 133
    .line 134
    if-eqz p3, :cond_4

    .line 135
    .line 136
    const-string v1, "ACTION_ARGUMENT_SELECTION_START_INT"

    .line 137
    .line 138
    invoke-virtual {p3, v1}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 139
    .line 140
    .line 141
    move-result v4

    .line 142
    if-eqz v4, :cond_4

    .line 143
    .line 144
    const-string v4, "ACTION_ARGUMENT_SELECTION_END_INT"

    .line 145
    .line 146
    invoke-virtual {p3, v4}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    .line 147
    .line 148
    .line 149
    move-result v5

    .line 150
    if-eqz v5, :cond_4

    .line 151
    .line 152
    invoke-virtual {p3, v1}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 153
    .line 154
    .line 155
    move-result v1

    .line 156
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 157
    .line 158
    .line 159
    move-result-object v1

    .line 160
    invoke-virtual {p0, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    invoke-virtual {p3, v4}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 164
    .line 165
    .line 166
    move-result p3

    .line 167
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 168
    .line 169
    .line 170
    move-result-object p3

    .line 171
    invoke-virtual {p0, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 172
    .line 173
    .line 174
    goto :goto_1

    .line 175
    :cond_4
    iget p3, v2, Lio/flutter/view/d;->h:I

    .line 176
    .line 177
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 178
    .line 179
    .line 180
    move-result-object p3

    .line 181
    invoke-virtual {p0, v0, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 182
    .line 183
    .line 184
    iget p3, v2, Lio/flutter/view/d;->h:I

    .line 185
    .line 186
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 187
    .line 188
    .line 189
    move-result-object p3

    .line 190
    invoke-virtual {p0, p2, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    :goto_1
    sget-object p3, Lj0;->SET_SELECTION:Lj0;

    .line 194
    .line 195
    invoke-virtual {v7, p1, p3, p0}, Lo4;->l(ILj0;Ljava/io/Serializable;)V

    .line 196
    .line 197
    .line 198
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 199
    .line 200
    .line 201
    move-result-object p1

    .line 202
    invoke-virtual {v3, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object p1

    .line 206
    check-cast p1, Lio/flutter/view/d;

    .line 207
    .line 208
    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 209
    .line 210
    .line 211
    move-result-object p3

    .line 212
    check-cast p3, Ljava/lang/Integer;

    .line 213
    .line 214
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 215
    .line 216
    .line 217
    move-result p3

    .line 218
    iput p3, p1, Lio/flutter/view/d;->g:I

    .line 219
    .line 220
    invoke-virtual {p0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    check-cast p0, Ljava/lang/Integer;

    .line 225
    .line 226
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 227
    .line 228
    .line 229
    move-result p0

    .line 230
    iput p0, p1, Lio/flutter/view/d;->h:I

    .line 231
    .line 232
    return v6

    .line 233
    :sswitch_6
    sget-object p0, Lj0;->CUT:Lj0;

    .line 234
    .line 235
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 236
    .line 237
    .line 238
    return v6

    .line 239
    :sswitch_7
    sget-object p0, Lj0;->PASTE:Lj0;

    .line 240
    .line 241
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 242
    .line 243
    .line 244
    return v6

    .line 245
    :sswitch_8
    sget-object p0, Lj0;->COPY:Lj0;

    .line 246
    .line 247
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 248
    .line 249
    .line 250
    return v6

    .line 251
    :sswitch_9
    sget-object p2, Lj0;->SCROLL_DOWN:Lj0;

    .line 252
    .line 253
    invoke-virtual {v2, p2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 254
    .line 255
    .line 256
    move-result p3

    .line 257
    if-eqz p3, :cond_5

    .line 258
    .line 259
    invoke-virtual {v7, p1, p2}, Lo4;->h(ILj0;)V

    .line 260
    .line 261
    .line 262
    return v6

    .line 263
    :cond_5
    sget-object p2, Lj0;->SCROLL_RIGHT:Lj0;

    .line 264
    .line 265
    invoke-virtual {v2, p2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 266
    .line 267
    .line 268
    move-result p3

    .line 269
    if-eqz p3, :cond_6

    .line 270
    .line 271
    invoke-virtual {v7, p1, p2}, Lo4;->h(ILj0;)V

    .line 272
    .line 273
    .line 274
    return v6

    .line 275
    :cond_6
    sget-object p2, Lj0;->DECREASE:Lj0;

    .line 276
    .line 277
    invoke-virtual {v2, p2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 278
    .line 279
    .line 280
    move-result p3

    .line 281
    if-eqz p3, :cond_9

    .line 282
    .line 283
    iget-object p3, v2, Lio/flutter/view/d;->v:Ljava/lang/String;

    .line 284
    .line 285
    iput-object p3, v2, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 286
    .line 287
    iget-object p3, v2, Lio/flutter/view/d;->w:Ljava/util/ArrayList;

    .line 288
    .line 289
    iput-object p3, v2, Lio/flutter/view/d;->s:Ljava/util/ArrayList;

    .line 290
    .line 291
    invoke-virtual {p0, p1, v5}, Lio/flutter/view/e;->g(II)V

    .line 292
    .line 293
    .line 294
    invoke-virtual {v7, p1, p2}, Lo4;->h(ILj0;)V

    .line 295
    .line 296
    .line 297
    return v6

    .line 298
    :sswitch_a
    sget-object p2, Lj0;->SCROLL_UP:Lj0;

    .line 299
    .line 300
    invoke-virtual {v2, p2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 301
    .line 302
    .line 303
    move-result p3

    .line 304
    if-eqz p3, :cond_7

    .line 305
    .line 306
    invoke-virtual {v7, p1, p2}, Lo4;->h(ILj0;)V

    .line 307
    .line 308
    .line 309
    return v6

    .line 310
    :cond_7
    sget-object p2, Lj0;->SCROLL_LEFT:Lj0;

    .line 311
    .line 312
    invoke-virtual {v2, p2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 313
    .line 314
    .line 315
    move-result p3

    .line 316
    if-eqz p3, :cond_8

    .line 317
    .line 318
    invoke-virtual {v7, p1, p2}, Lo4;->h(ILj0;)V

    .line 319
    .line 320
    .line 321
    return v6

    .line 322
    :cond_8
    sget-object p2, Lj0;->INCREASE:Lj0;

    .line 323
    .line 324
    invoke-virtual {v2, p2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 325
    .line 326
    .line 327
    move-result p3

    .line 328
    if-eqz p3, :cond_9

    .line 329
    .line 330
    iget-object p3, v2, Lio/flutter/view/d;->t:Ljava/lang/String;

    .line 331
    .line 332
    iput-object p3, v2, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 333
    .line 334
    iget-object p3, v2, Lio/flutter/view/d;->u:Ljava/util/ArrayList;

    .line 335
    .line 336
    iput-object p3, v2, Lio/flutter/view/d;->s:Ljava/util/ArrayList;

    .line 337
    .line 338
    invoke-virtual {p0, p1, v5}, Lio/flutter/view/e;->g(II)V

    .line 339
    .line 340
    .line 341
    invoke-virtual {v7, p1, p2}, Lo4;->h(ILj0;)V

    .line 342
    .line 343
    .line 344
    return v6

    .line 345
    :cond_9
    :goto_2
    return v4

    .line 346
    :sswitch_b
    invoke-virtual {p0, v2, p1, p3, v4}, Lio/flutter/view/e;->f(Lio/flutter/view/d;ILandroid/os/Bundle;Z)Z

    .line 347
    .line 348
    .line 349
    move-result p0

    .line 350
    return p0

    .line 351
    :sswitch_c
    invoke-virtual {p0, v2, p1, p3, v6}, Lio/flutter/view/e;->f(Lio/flutter/view/d;ILandroid/os/Bundle;Z)Z

    .line 352
    .line 353
    .line 354
    move-result p0

    .line 355
    return p0

    .line 356
    :sswitch_d
    iget-object p2, p0, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 357
    .line 358
    if-eqz p2, :cond_a

    .line 359
    .line 360
    iget p2, p2, Lio/flutter/view/d;->b:I

    .line 361
    .line 362
    if-ne p2, p1, :cond_a

    .line 363
    .line 364
    iput-object v0, p0, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 365
    .line 366
    :cond_a
    iget-object p2, p0, Lio/flutter/view/e;->j:Ljava/lang/Integer;

    .line 367
    .line 368
    if-eqz p2, :cond_b

    .line 369
    .line 370
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    .line 371
    .line 372
    .line 373
    move-result p2

    .line 374
    if-ne p2, p1, :cond_b

    .line 375
    .line 376
    iput-object v0, p0, Lio/flutter/view/e;->j:Ljava/lang/Integer;

    .line 377
    .line 378
    :cond_b
    sget-object p2, Lj0;->DID_LOSE_ACCESSIBILITY_FOCUS:Lj0;

    .line 379
    .line 380
    invoke-virtual {v7, p1, p2}, Lo4;->h(ILj0;)V

    .line 381
    .line 382
    .line 383
    invoke-virtual {p0, p1, v1}, Lio/flutter/view/e;->g(II)V

    .line 384
    .line 385
    .line 386
    return v6

    .line 387
    :sswitch_e
    iget-object p2, p0, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 388
    .line 389
    if-nez p2, :cond_c

    .line 390
    .line 391
    iget-object p2, p0, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 392
    .line 393
    invoke-virtual {p2}, Landroid/view/View;->invalidate()V

    .line 394
    .line 395
    .line 396
    :cond_c
    iput-object v2, p0, Lio/flutter/view/e;->i:Lio/flutter/view/d;

    .line 397
    .line 398
    sget-object p2, Lj0;->DID_GAIN_ACCESSIBILITY_FOCUS:Lj0;

    .line 399
    .line 400
    invoke-virtual {v7, p1, p2}, Lo4;->h(ILj0;)V

    .line 401
    .line 402
    .line 403
    new-instance p2, Ljava/util/HashMap;

    .line 404
    .line 405
    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 406
    .line 407
    .line 408
    const-string p3, "type"

    .line 409
    .line 410
    const-string v1, "didGainFocus"

    .line 411
    .line 412
    invoke-virtual {p2, p3, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 413
    .line 414
    .line 415
    iget p3, v2, Lio/flutter/view/d;->b:I

    .line 416
    .line 417
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 418
    .line 419
    .line 420
    move-result-object p3

    .line 421
    const-string v1, "nodeId"

    .line 422
    .line 423
    invoke-virtual {p2, v1, p3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 424
    .line 425
    .line 426
    iget-object p3, v7, Lo4;->W:Ljava/lang/Object;

    .line 427
    .line 428
    check-cast p3, Lx0;

    .line 429
    .line 430
    invoke-virtual {p3, p2, v0}, Lx0;->B(Ljava/io/Serializable;Lj9;)V

    .line 431
    .line 432
    .line 433
    const p2, 0x8000

    .line 434
    .line 435
    .line 436
    invoke-virtual {p0, p1, p2}, Lio/flutter/view/e;->g(II)V

    .line 437
    .line 438
    .line 439
    sget-object p2, Lj0;->INCREASE:Lj0;

    .line 440
    .line 441
    invoke-virtual {v2, p2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 442
    .line 443
    .line 444
    move-result p2

    .line 445
    if-nez p2, :cond_e

    .line 446
    .line 447
    sget-object p2, Lj0;->DECREASE:Lj0;

    .line 448
    .line 449
    invoke-virtual {v2, p2}, Lio/flutter/view/d;->g(Lj0;)Z

    .line 450
    .line 451
    .line 452
    move-result p2

    .line 453
    if-eqz p2, :cond_d

    .line 454
    .line 455
    goto :goto_3

    .line 456
    :cond_d
    return v6

    .line 457
    :cond_e
    :goto_3
    invoke-virtual {p0, p1, v5}, Lio/flutter/view/e;->g(II)V

    .line 458
    .line 459
    .line 460
    return v6

    .line 461
    :sswitch_f
    sget-object p0, Lj0;->LONG_PRESS:Lj0;

    .line 462
    .line 463
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 464
    .line 465
    .line 466
    return v6

    .line 467
    :sswitch_10
    sget-object p0, Lj0;->TAP:Lj0;

    .line 468
    .line 469
    invoke-virtual {v7, p1, p0}, Lo4;->h(ILj0;)V

    .line 470
    .line 471
    .line 472
    return v6

    .line 473
    :sswitch_data_0
    .sparse-switch
        0x10 -> :sswitch_10
        0x20 -> :sswitch_f
        0x40 -> :sswitch_e
        0x80 -> :sswitch_d
        0x100 -> :sswitch_c
        0x200 -> :sswitch_b
        0x1000 -> :sswitch_a
        0x2000 -> :sswitch_9
        0x4000 -> :sswitch_8
        0x8000 -> :sswitch_7
        0x10000 -> :sswitch_6
        0x20000 -> :sswitch_5
        0x40000 -> :sswitch_4
        0x80000 -> :sswitch_3
        0x100000 -> :sswitch_2
        0x200000 -> :sswitch_1
        0x1020036 -> :sswitch_0
    .end sparse-switch
.end method
