.class public final Lt60;
.super Landroid/widget/FrameLayout;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lur0;
.implements Lgk0;


# instance fields
.field public V:Z

.field public final W:Lj60;

.field public final a0:Ll60;

.field public b0:Li50;

.field public c0:Ly01;

.field public d0:Ly01;

.field public final e0:Ljava/util/HashSet;

.field public f0:Z

.field public g0:Lv40;

.field public final h0:Ljava/util/HashSet;

.field public i0:Ldk0;

.field public j0:Lio/flutter/plugin/editing/b;

.field public k0:Lfb1;

.field public l0:Lwn0;

.field public m0:Lo4;

.field public n0:Lo3;

.field public o0:Lio/flutter/view/e;

.field public p0:Landroid/view/textservice/TextServicesManager;

.field public q0:Luh1;

.field public final r0:Lz50;

.field public final s0:Ld50;

.field public final t0:Lss;

.field public final u0:Lq60;

.field public final v0:Ln40;

.field public w0:Lp60;

.field public x0:I

.field public y0:I

.field public z0:Lu60;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lj60;)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 3
    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    iput-boolean p1, p0, Lt60;->V:Z

    .line 7
    .line 8
    new-instance p1, Ljava/util/HashSet;

    .line 9
    .line 10
    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lt60;->e0:Ljava/util/HashSet;

    .line 14
    .line 15
    new-instance p1, Ljava/util/HashSet;

    .line 16
    .line 17
    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    .line 18
    .line 19
    .line 20
    iput-object p1, p0, Lt60;->h0:Ljava/util/HashSet;

    .line 21
    .line 22
    new-instance p1, Lz50;

    .line 23
    .line 24
    invoke-direct {p1}, Lz50;-><init>()V

    .line 25
    .line 26
    .line 27
    iput-object p1, p0, Lt60;->r0:Lz50;

    .line 28
    .line 29
    new-instance p1, Ld50;

    .line 30
    .line 31
    const/16 v0, 0xa

    .line 32
    .line 33
    invoke-direct {p1, v0, p0}, Ld50;-><init>(ILjava/lang/Object;)V

    .line 34
    .line 35
    .line 36
    iput-object p1, p0, Lt60;->s0:Ld50;

    .line 37
    .line 38
    new-instance p1, Lss;

    .line 39
    .line 40
    new-instance v0, Landroid/os/Handler;

    .line 41
    .line 42
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 47
    .line 48
    .line 49
    invoke-direct {p1, p0, v0}, Lss;-><init>(Lt60;Landroid/os/Handler;)V

    .line 50
    .line 51
    .line 52
    iput-object p1, p0, Lt60;->t0:Lss;

    .line 53
    .line 54
    new-instance p1, Lq60;

    .line 55
    .line 56
    invoke-direct {p1, p0}, Lq60;-><init>(Lt60;)V

    .line 57
    .line 58
    .line 59
    iput-object p1, p0, Lt60;->u0:Lq60;

    .line 60
    .line 61
    new-instance p1, Ln40;

    .line 62
    .line 63
    const/4 v0, 0x2

    .line 64
    invoke-direct {p1, v0, p0}, Ln40;-><init>(ILjava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    iput-object p1, p0, Lt60;->v0:Ln40;

    .line 68
    .line 69
    new-instance p1, Lu60;

    .line 70
    .line 71
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 72
    .line 73
    .line 74
    iput-object p1, p0, Lt60;->z0:Lu60;

    .line 75
    .line 76
    iput-object p2, p0, Lt60;->W:Lj60;

    .line 77
    .line 78
    iput-object p2, p0, Lt60;->c0:Ly01;

    .line 79
    .line 80
    invoke-virtual {p0}, Lt60;->b()V

    .line 81
    .line 82
    .line 83
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ll60;)V
    .locals 2

    const/4 v0, 0x0

    .line 84
    invoke-direct {p0, p1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 85
    iput-boolean p1, p0, Lt60;->V:Z

    .line 86
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lt60;->e0:Ljava/util/HashSet;

    .line 87
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lt60;->h0:Ljava/util/HashSet;

    .line 88
    new-instance p1, Lz50;

    invoke-direct {p1}, Lz50;-><init>()V

    iput-object p1, p0, Lt60;->r0:Lz50;

    .line 89
    new-instance p1, Ld50;

    const/16 v0, 0xa

    invoke-direct {p1, v0, p0}, Ld50;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lt60;->s0:Ld50;

    .line 90
    new-instance p1, Lss;

    new-instance v0, Landroid/os/Handler;

    .line 91
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-direct {p1, p0, v0}, Lss;-><init>(Lt60;Landroid/os/Handler;)V

    iput-object p1, p0, Lt60;->t0:Lss;

    .line 92
    new-instance p1, Lq60;

    invoke-direct {p1, p0}, Lq60;-><init>(Lt60;)V

    iput-object p1, p0, Lt60;->u0:Lq60;

    .line 93
    new-instance p1, Ln40;

    const/4 v0, 0x2

    invoke-direct {p1, v0, p0}, Ln40;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lt60;->v0:Ln40;

    .line 94
    new-instance p1, Lu60;

    .line 95
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lt60;->z0:Lu60;

    .line 97
    iput-object p2, p0, Lt60;->a0:Ll60;

    .line 98
    iput-object p2, p0, Lt60;->c0:Ly01;

    .line 99
    invoke-virtual {p0}, Lt60;->b()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 8

    .line 1
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 2
    .line 3
    invoke-static {v0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Lt60;->c()Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    return-void

    .line 13
    :cond_0
    iget-object v0, p0, Lt60;->h0:Ljava/util/HashSet;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-nez v1, :cond_14

    .line 24
    .line 25
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iget-object v1, p0, Lt60;->t0:Lss;

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 36
    .line 37
    .line 38
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 39
    .line 40
    iget-object v0, v0, Lv40;->s:Llw0;

    .line 41
    .line 42
    iget-object v1, v0, Llw0;->f0:Landroid/util/SparseArray;

    .line 43
    .line 44
    iget-object v2, v0, Llw0;->g0:Landroid/util/SparseArray;

    .line 45
    .line 46
    iget-object v3, v0, Llw0;->i0:Landroid/util/SparseArray;

    .line 47
    .line 48
    const/4 v4, 0x0

    .line 49
    move v5, v4

    .line 50
    :goto_0
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    .line 51
    .line 52
    .line 53
    move-result v6

    .line 54
    if-ge v5, v6, :cond_1

    .line 55
    .line 56
    invoke-virtual {v3, v5}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v6

    .line 60
    check-cast v6, Lhw0;

    .line 61
    .line 62
    iget-object v7, v0, Llw0;->X:Lt60;

    .line 63
    .line 64
    invoke-virtual {v7, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 65
    .line 66
    .line 67
    add-int/lit8 v5, v5, 0x1

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_1
    move v3, v4

    .line 71
    :goto_1
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 72
    .line 73
    .line 74
    move-result v5

    .line 75
    const/4 v6, 0x0

    .line 76
    if-ge v3, v5, :cond_3

    .line 77
    .line 78
    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 79
    .line 80
    .line 81
    move-result-object v5

    .line 82
    if-nez v5, :cond_2

    .line 83
    .line 84
    iget-object v5, v0, Llw0;->X:Lt60;

    .line 85
    .line 86
    invoke-virtual {v5, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 87
    .line 88
    .line 89
    add-int/lit8 v3, v3, 0x1

    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_2
    invoke-static {}, Lox0;->a()V

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :cond_3
    invoke-virtual {v0}, Llw0;->a()V

    .line 97
    .line 98
    .line 99
    iget-object v2, v0, Llw0;->h0:Landroid/util/SparseArray;

    .line 100
    .line 101
    iget-object v3, v0, Llw0;->X:Lt60;

    .line 102
    .line 103
    if-nez v3, :cond_4

    .line 104
    .line 105
    const-string v2, "PlatformViewsController"

    .line 106
    .line 107
    const-string v3, "removeOverlaySurfaces called while flutter view is null"

    .line 108
    .line 109
    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    goto :goto_3

    .line 113
    :cond_4
    move v3, v4

    .line 114
    :goto_2
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 115
    .line 116
    .line 117
    move-result v5

    .line 118
    if-ge v3, v5, :cond_5

    .line 119
    .line 120
    iget-object v5, v0, Llw0;->X:Lt60;

    .line 121
    .line 122
    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v7

    .line 126
    check-cast v7, Landroid/view/View;

    .line 127
    .line 128
    invoke-virtual {v5, v7}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 129
    .line 130
    .line 131
    add-int/lit8 v3, v3, 0x1

    .line 132
    .line 133
    goto :goto_2

    .line 134
    :cond_5
    invoke-virtual {v2}, Landroid/util/SparseArray;->clear()V

    .line 135
    .line 136
    .line 137
    :goto_3
    iput-object v6, v0, Llw0;->X:Lt60;

    .line 138
    .line 139
    iput-boolean v4, v0, Llw0;->k0:Z

    .line 140
    .line 141
    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    .line 142
    .line 143
    .line 144
    move-result v0

    .line 145
    if-gtz v0, :cond_13

    .line 146
    .line 147
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 148
    .line 149
    iget-object v0, v0, Lv40;->t:Lkw0;

    .line 150
    .line 151
    move v1, v4

    .line 152
    :goto_4
    iget-object v2, v0, Lkw0;->c0:Landroid/util/SparseArray;

    .line 153
    .line 154
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    .line 155
    .line 156
    .line 157
    move-result v2

    .line 158
    if-ge v1, v2, :cond_7

    .line 159
    .line 160
    iget-object v2, v0, Lkw0;->c0:Landroid/util/SparseArray;

    .line 161
    .line 162
    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 163
    .line 164
    .line 165
    move-result-object v2

    .line 166
    if-nez v2, :cond_6

    .line 167
    .line 168
    iget-object v2, v0, Lkw0;->X:Lt60;

    .line 169
    .line 170
    invoke-virtual {v2, v6}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 171
    .line 172
    .line 173
    add-int/lit8 v1, v1, 0x1

    .line 174
    .line 175
    goto :goto_4

    .line 176
    :cond_6
    invoke-static {}, Lox0;->a()V

    .line 177
    .line 178
    .line 179
    return-void

    .line 180
    :cond_7
    iget-object v1, v0, Lkw0;->j0:Landroid/view/Surface;

    .line 181
    .line 182
    if-eqz v1, :cond_8

    .line 183
    .line 184
    invoke-virtual {v1}, Landroid/view/Surface;->release()V

    .line 185
    .line 186
    .line 187
    iput-object v6, v0, Lkw0;->j0:Landroid/view/Surface;

    .line 188
    .line 189
    iput-object v6, v0, Lkw0;->k0:Landroid/view/SurfaceControl;

    .line 190
    .line 191
    :cond_8
    iput-object v6, v0, Lkw0;->X:Lt60;

    .line 192
    .line 193
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 194
    .line 195
    const/16 v2, 0x22

    .line 196
    .line 197
    if-lt v1, v2, :cond_a

    .line 198
    .line 199
    iget-object v3, v0, Lkw0;->g0:Ljava/util/ArrayList;

    .line 200
    .line 201
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    .line 202
    .line 203
    .line 204
    iget-object v3, v0, Lkw0;->f0:Ljava/lang/Object;

    .line 205
    .line 206
    monitor-enter v3

    .line 207
    :try_start_0
    iget-object v5, v0, Lkw0;->e0:Ljava/util/ArrayList;

    .line 208
    .line 209
    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    .line 210
    .line 211
    .line 212
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 213
    iget-object v3, v0, Lkw0;->i0:Landroid/view/SurfaceControl$Transaction;

    .line 214
    .line 215
    if-eqz v3, :cond_9

    .line 216
    .line 217
    invoke-static {v3}, Lt3;->m(Landroid/view/SurfaceControl$Transaction;)V

    .line 218
    .line 219
    .line 220
    iput-object v6, v0, Lkw0;->i0:Landroid/view/SurfaceControl$Transaction;

    .line 221
    .line 222
    :cond_9
    iget-object v3, v0, Lkw0;->h0:Landroid/view/SurfaceControl$Transaction;

    .line 223
    .line 224
    if-eqz v3, :cond_a

    .line 225
    .line 226
    invoke-static {v3}, Lt3;->m(Landroid/view/SurfaceControl$Transaction;)V

    .line 227
    .line 228
    .line 229
    iput-object v6, v0, Lkw0;->h0:Landroid/view/SurfaceControl$Transaction;

    .line 230
    .line 231
    goto :goto_5

    .line 232
    :catchall_0
    move-exception p0

    .line 233
    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 234
    throw p0

    .line 235
    :cond_a
    :goto_5
    iget-object v3, v0, Lkw0;->b0:Landroid/util/SparseArray;

    .line 236
    .line 237
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    .line 238
    .line 239
    .line 240
    move-result v3

    .line 241
    if-gtz v3, :cond_12

    .line 242
    .line 243
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 244
    .line 245
    iget-object v0, v0, Lv40;->s:Llw0;

    .line 246
    .line 247
    invoke-virtual {v0}, Llw0;->e()V

    .line 248
    .line 249
    .line 250
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 251
    .line 252
    iget-object v0, v0, Lv40;->t:Lkw0;

    .line 253
    .line 254
    invoke-virtual {v0}, Lkw0;->e()V

    .line 255
    .line 256
    .line 257
    iget-object v0, p0, Lt60;->o0:Lio/flutter/view/e;

    .line 258
    .line 259
    iget-object v3, v0, Lio/flutter/view/e;->w:Ljava/lang/Object;

    .line 260
    .line 261
    const/4 v5, 0x1

    .line 262
    iput-boolean v5, v0, Lio/flutter/view/e;->t:Z

    .line 263
    .line 264
    iget-object v5, v0, Lio/flutter/view/e;->e:Liw0;

    .line 265
    .line 266
    invoke-interface {v5}, Liw0;->e()V

    .line 267
    .line 268
    .line 269
    iput-object v6, v0, Lio/flutter/view/e;->r:Ld50;

    .line 270
    .line 271
    iget-object v5, v0, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 272
    .line 273
    iget-object v7, v0, Lio/flutter/view/e;->u:Lg0;

    .line 274
    .line 275
    invoke-virtual {v5, v7}, Landroid/view/accessibility/AccessibilityManager;->removeAccessibilityStateChangeListener(Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;)Z

    .line 276
    .line 277
    .line 278
    iget-object v7, v0, Lio/flutter/view/e;->v:Lh0;

    .line 279
    .line 280
    invoke-virtual {v5, v7}, Landroid/view/accessibility/AccessibilityManager;->removeTouchExplorationStateChangeListener(Landroid/view/accessibility/AccessibilityManager$TouchExplorationStateChangeListener;)Z

    .line 281
    .line 282
    .line 283
    iget-object v5, v0, Lio/flutter/view/e;->f:Landroid/content/ContentResolver;

    .line 284
    .line 285
    iget-object v7, v0, Lio/flutter/view/e;->y:Lq0;

    .line 286
    .line 287
    invoke-virtual {v5, v7}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 288
    .line 289
    .line 290
    iget-object v7, v0, Lio/flutter/view/e;->x:Lq0;

    .line 291
    .line 292
    invoke-virtual {v5, v7}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 293
    .line 294
    .line 295
    if-lt v1, v2, :cond_b

    .line 296
    .line 297
    if-eqz v3, :cond_b

    .line 298
    .line 299
    iget-object v1, v0, Lio/flutter/view/e;->a:Landroid/view/View;

    .line 300
    .line 301
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 302
    .line 303
    .line 304
    move-result-object v1

    .line 305
    invoke-static {v1, v3}, Lo0;->c(Landroid/content/Context;Ljava/lang/Object;)V

    .line 306
    .line 307
    .line 308
    :cond_b
    iget-object v0, v0, Lio/flutter/view/e;->b:Lo4;

    .line 309
    .line 310
    iput-object v6, v0, Lo4;->Y:Ljava/lang/Object;

    .line 311
    .line 312
    iget-object v0, v0, Lo4;->X:Ljava/lang/Object;

    .line 313
    .line 314
    check-cast v0, Lio/flutter/embedding/engine/FlutterJNI;

    .line 315
    .line 316
    invoke-virtual {v0, v6}, Lio/flutter/embedding/engine/FlutterJNI;->setAccessibilityDelegate(Ll50;)V

    .line 317
    .line 318
    .line 319
    iput-object v6, p0, Lt60;->o0:Lio/flutter/view/e;

    .line 320
    .line 321
    iget-object v0, p0, Lt60;->j0:Lio/flutter/plugin/editing/b;

    .line 322
    .line 323
    iget-object v0, v0, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 324
    .line 325
    invoke-virtual {v0, p0}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 326
    .line 327
    .line 328
    iget-object v0, p0, Lt60;->j0:Lio/flutter/plugin/editing/b;

    .line 329
    .line 330
    invoke-virtual {v0}, Lio/flutter/plugin/editing/b;->b()V

    .line 331
    .line 332
    .line 333
    iget-object v0, p0, Lt60;->m0:Lo4;

    .line 334
    .line 335
    iget-object v0, v0, Lo4;->X:Ljava/lang/Object;

    .line 336
    .line 337
    check-cast v0, Ljava/util/HashSet;

    .line 338
    .line 339
    invoke-virtual {v0}, Ljava/util/HashSet;->size()I

    .line 340
    .line 341
    .line 342
    move-result v0

    .line 343
    if-lez v0, :cond_c

    .line 344
    .line 345
    const-string v1, "KeyboardManager"

    .line 346
    .line 347
    new-instance v2, Ljava/lang/StringBuilder;

    .line 348
    .line 349
    const-string v3, "A KeyboardManager was destroyed with "

    .line 350
    .line 351
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 352
    .line 353
    .line 354
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 355
    .line 356
    .line 357
    const-string v0, " unhandled redispatch event(s)."

    .line 358
    .line 359
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 360
    .line 361
    .line 362
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 363
    .line 364
    .line 365
    move-result-object v0

    .line 366
    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 367
    .line 368
    .line 369
    :cond_c
    iget-object v0, p0, Lt60;->k0:Lfb1;

    .line 370
    .line 371
    if-eqz v0, :cond_d

    .line 372
    .line 373
    iget-object v1, v0, Lfb1;->a:Ld50;

    .line 374
    .line 375
    iput-object v6, v1, Ld50;->W:Ljava/lang/Object;

    .line 376
    .line 377
    iget-object v0, v0, Lfb1;->c:Landroid/view/textservice/SpellCheckerSession;

    .line 378
    .line 379
    if-eqz v0, :cond_d

    .line 380
    .line 381
    invoke-virtual {v0}, Landroid/view/textservice/SpellCheckerSession;->close()V

    .line 382
    .line 383
    .line 384
    :cond_d
    iget-object v0, p0, Lt60;->i0:Ldk0;

    .line 385
    .line 386
    if-eqz v0, :cond_e

    .line 387
    .line 388
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 389
    .line 390
    check-cast v0, Lmr1;

    .line 391
    .line 392
    iput-object v6, v0, Lmr1;->W:Ljava/lang/Object;

    .line 393
    .line 394
    :cond_e
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 395
    .line 396
    iget-object v0, v0, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 397
    .line 398
    iput-boolean v4, p0, Lt60;->f0:Z

    .line 399
    .line 400
    iget-object v1, p0, Lt60;->v0:Ln40;

    .line 401
    .line 402
    invoke-virtual {v0, v1}, Lio/flutter/embedding/engine/renderer/e;->e(Lm60;)V

    .line 403
    .line 404
    .line 405
    iget-boolean v1, p0, Lt60;->V:Z

    .line 406
    .line 407
    if-eqz v1, :cond_f

    .line 408
    .line 409
    iget-object v1, p0, Lt60;->u0:Lq60;

    .line 410
    .line 411
    iget-object v2, v0, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 412
    .line 413
    invoke-virtual {v2, v1}, Lio/flutter/embedding/engine/FlutterJNI;->removeResizingFlutterUiListener(Ln60;)V

    .line 414
    .line 415
    .line 416
    :cond_f
    invoke-virtual {v0}, Lio/flutter/embedding/engine/renderer/e;->i()V

    .line 417
    .line 418
    .line 419
    iget-object v0, v0, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 420
    .line 421
    invoke-virtual {v0, v4}, Lio/flutter/embedding/engine/FlutterJNI;->setSemanticsEnabled(Z)V

    .line 422
    .line 423
    .line 424
    iget-object v0, p0, Lt60;->d0:Ly01;

    .line 425
    .line 426
    if-eqz v0, :cond_10

    .line 427
    .line 428
    iget-object v1, p0, Lt60;->c0:Ly01;

    .line 429
    .line 430
    iget-object v2, p0, Lt60;->b0:Li50;

    .line 431
    .line 432
    if-ne v1, v2, :cond_10

    .line 433
    .line 434
    iput-object v0, p0, Lt60;->c0:Ly01;

    .line 435
    .line 436
    :cond_10
    iget-object v0, p0, Lt60;->c0:Ly01;

    .line 437
    .line 438
    invoke-interface {v0}, Ly01;->a()V

    .line 439
    .line 440
    .line 441
    iget-object v0, p0, Lt60;->b0:Li50;

    .line 442
    .line 443
    if-eqz v0, :cond_11

    .line 444
    .line 445
    iget-object v0, v0, Li50;->V:Landroid/media/ImageReader;

    .line 446
    .line 447
    invoke-virtual {v0}, Landroid/media/ImageReader;->close()V

    .line 448
    .line 449
    .line 450
    iget-object v0, p0, Lt60;->b0:Li50;

    .line 451
    .line 452
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 453
    .line 454
    .line 455
    iput-object v6, p0, Lt60;->b0:Li50;

    .line 456
    .line 457
    :cond_11
    iput-object v6, p0, Lt60;->d0:Ly01;

    .line 458
    .line 459
    iput-object v6, p0, Lt60;->g0:Lv40;

    .line 460
    .line 461
    return-void

    .line 462
    :cond_12
    iget-object p0, v0, Lkw0;->b0:Landroid/util/SparseArray;

    .line 463
    .line 464
    invoke-virtual {p0, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 465
    .line 466
    .line 467
    move-result-object p0

    .line 468
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 469
    .line 470
    .line 471
    invoke-static {}, Lox0;->a()V

    .line 472
    .line 473
    .line 474
    return-void

    .line 475
    :cond_13
    invoke-virtual {v1, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 476
    .line 477
    .line 478
    move-result-object p0

    .line 479
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 480
    .line 481
    .line 482
    invoke-static {}, Lox0;->a()V

    .line 483
    .line 484
    .line 485
    return-void

    .line 486
    :cond_14
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 487
    .line 488
    .line 489
    move-result-object p0

    .line 490
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 491
    .line 492
    .line 493
    invoke-static {}, Lox0;->a()V

    .line 494
    .line 495
    .line 496
    return-void
.end method

.method public final autofill(Landroid/util/SparseArray;)V
    .locals 12

    .line 1
    iget-object p0, p0, Lt60;->j0:Lio/flutter/plugin/editing/b;

    .line 2
    .line 3
    if-eqz p0, :cond_7

    .line 4
    .line 5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v1, 0x1a

    .line 8
    .line 9
    if-ge v0, v1, :cond_0

    .line 10
    .line 11
    goto/16 :goto_3

    .line 12
    .line 13
    :cond_0
    iget-object v0, p0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 14
    .line 15
    if-eqz v0, :cond_7

    .line 16
    .line 17
    iget-object v1, p0, Lio/flutter/plugin/editing/b;->g:Landroid/util/SparseArray;

    .line 18
    .line 19
    if-eqz v1, :cond_7

    .line 20
    .line 21
    iget-object v0, v0, Lwf1;->j:Lx0;

    .line 22
    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    goto/16 :goto_3

    .line 26
    .line 27
    :cond_1
    new-instance v1, Ljava/util/HashMap;

    .line 28
    .line 29
    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 30
    .line 31
    .line 32
    const/4 v2, 0x0

    .line 33
    move v3, v2

    .line 34
    :goto_0
    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    .line 35
    .line 36
    .line 37
    move-result v4

    .line 38
    if-ge v3, v4, :cond_5

    .line 39
    .line 40
    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->keyAt(I)I

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    iget-object v5, p0, Lio/flutter/plugin/editing/b;->g:Landroid/util/SparseArray;

    .line 45
    .line 46
    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    check-cast v4, Lwf1;

    .line 51
    .line 52
    if-eqz v4, :cond_4

    .line 53
    .line 54
    iget-object v4, v4, Lwf1;->j:Lx0;

    .line 55
    .line 56
    if-nez v4, :cond_2

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_2
    iget-object v4, v4, Lx0;->W:Ljava/lang/Object;

    .line 60
    .line 61
    check-cast v4, Ljava/lang/String;

    .line 62
    .line 63
    invoke-virtual {p1, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    invoke-static {v5}, Lbg1;->d(Ljava/lang/Object;)Landroid/view/autofill/AutofillValue;

    .line 68
    .line 69
    .line 70
    move-result-object v5

    .line 71
    invoke-static {v5}, Lbg1;->f(Landroid/view/autofill/AutofillValue;)Ljava/lang/CharSequence;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    new-instance v6, Lzf1;

    .line 80
    .line 81
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 82
    .line 83
    .line 84
    move-result v8

    .line 85
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    .line 86
    .line 87
    .line 88
    move-result v9

    .line 89
    const/4 v10, -0x1

    .line 90
    const/4 v11, -0x1

    .line 91
    invoke-direct/range {v6 .. v11}, Lzf1;-><init>(Ljava/lang/String;IIII)V

    .line 92
    .line 93
    .line 94
    iget-object v5, v0, Lx0;->W:Ljava/lang/Object;

    .line 95
    .line 96
    check-cast v5, Ljava/lang/String;

    .line 97
    .line 98
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 99
    .line 100
    .line 101
    move-result v5

    .line 102
    if-eqz v5, :cond_3

    .line 103
    .line 104
    iget-object v4, p0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 105
    .line 106
    invoke-virtual {v4, v6}, Ljn0;->f(Lzf1;)V

    .line 107
    .line 108
    .line 109
    goto :goto_1

    .line 110
    :cond_3
    invoke-virtual {v1, v4, v6}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    .line 114
    .line 115
    goto :goto_0

    .line 116
    :cond_5
    iget-object p1, p0, Lio/flutter/plugin/editing/b;->d:Ldk0;

    .line 117
    .line 118
    iget-object p0, p0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 119
    .line 120
    iget p0, p0, Lff;->V:I

    .line 121
    .line 122
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    .line 126
    .line 127
    .line 128
    new-instance v0, Ljava/util/HashMap;

    .line 129
    .line 130
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 131
    .line 132
    .line 133
    invoke-virtual {v1}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    .line 134
    .line 135
    .line 136
    move-result-object v1

    .line 137
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 138
    .line 139
    .line 140
    move-result-object v1

    .line 141
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 142
    .line 143
    .line 144
    move-result v3

    .line 145
    if-eqz v3, :cond_6

    .line 146
    .line 147
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 148
    .line 149
    .line 150
    move-result-object v3

    .line 151
    check-cast v3, Ljava/util/Map$Entry;

    .line 152
    .line 153
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object v4

    .line 157
    check-cast v4, Lzf1;

    .line 158
    .line 159
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 160
    .line 161
    .line 162
    move-result-object v3

    .line 163
    check-cast v3, Ljava/lang/String;

    .line 164
    .line 165
    iget-object v5, v4, Lzf1;->a:Ljava/lang/String;

    .line 166
    .line 167
    iget v6, v4, Lzf1;->b:I

    .line 168
    .line 169
    iget v4, v4, Lzf1;->c:I

    .line 170
    .line 171
    const/4 v7, -0x1

    .line 172
    invoke-static {v5, v6, v4, v7, v7}, Ldk0;->k(Ljava/lang/String;IIII)Ljava/util/HashMap;

    .line 173
    .line 174
    .line 175
    move-result-object v4

    .line 176
    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    goto :goto_2

    .line 180
    :cond_6
    iget-object p1, p1, Ldk0;->W:Ljava/lang/Object;

    .line 181
    .line 182
    check-cast p1, Lx0;

    .line 183
    .line 184
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 185
    .line 186
    .line 187
    move-result-object p0

    .line 188
    const/4 v1, 0x2

    .line 189
    new-array v1, v1, [Ljava/io/Serializable;

    .line 190
    .line 191
    aput-object p0, v1, v2

    .line 192
    .line 193
    const/4 p0, 0x1

    .line 194
    aput-object v0, v1, p0

    .line 195
    .line 196
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 197
    .line 198
    .line 199
    move-result-object p0

    .line 200
    const/4 v0, 0x0

    .line 201
    const-string v1, "TextInputClient.updateEditingStateWithTag"

    .line 202
    .line 203
    invoke-virtual {p1, v1, p0, v0}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 204
    .line 205
    .line 206
    :cond_7
    :goto_3
    return-void
.end method

.method public final b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lt60;->W:Lj60;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 6
    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    iget-object v0, p0, Lt60;->a0:Ll60;

    .line 10
    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_1
    iget-object v0, p0, Lt60;->b0:Li50;

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 20
    .line 21
    .line 22
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-static {v0}, Lb92;->a(Landroid/content/Context;)Z

    .line 27
    .line 28
    .line 29
    move-result v0

    .line 30
    iput-boolean v0, p0, Lt60;->V:Z

    .line 31
    .line 32
    const/4 v0, 0x1

    .line 33
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 37
    .line 38
    .line 39
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 40
    .line 41
    const/16 v1, 0x1a

    .line 42
    .line 43
    if-lt v0, v1, :cond_2

    .line 44
    .line 45
    invoke-static {p0}, Ly0;->n(Lt60;)V

    .line 46
    .line 47
    .line 48
    :cond_2
    return-void
.end method

.method public final c()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 6
    .line 7
    iget-object p0, p0, Lt60;->c0:Ly01;

    .line 8
    .line 9
    invoke-interface {p0}, Ly01;->getAttachedRenderer()Lio/flutter/embedding/engine/renderer/e;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    if-ne v0, p0, :cond_0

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

.method public final checkInputConnectionProxy(Landroid/view/View;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 2
    .line 3
    if-eqz v0, :cond_3

    .line 4
    .line 5
    iget-object p0, v0, Lv40;->s:Llw0;

    .line 6
    .line 7
    iget-object p0, p0, Llw0;->e0:Ljava/util/HashMap;

    .line 8
    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {p0, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-nez v0, :cond_1

    .line 21
    .line 22
    :goto_0
    const/4 p0, 0x0

    .line 23
    return p0

    .line 24
    :cond_1
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    check-cast p0, Landroid/view/View;

    .line 33
    .line 34
    if-ne p0, p1, :cond_2

    .line 35
    .line 36
    const/4 p0, 0x1

    .line 37
    return p0

    .line 38
    :cond_2
    invoke-virtual {p0, p1}, Landroid/view/View;->checkInputConnectionProxy(Landroid/view/View;)Z

    .line 39
    .line 40
    .line 41
    move-result p0

    .line 42
    return p0

    .line 43
    :cond_3
    invoke-super {p0, p1}, Landroid/view/View;->checkInputConnectionProxy(Landroid/view/View;)Z

    .line 44
    .line 45
    .line 46
    move-result p0

    .line 47
    return p0
.end method

.method public final d()V
    .locals 10

    .line 1
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    .line 10
    .line 11
    and-int/lit8 v0, v0, 0x30

    .line 12
    .line 13
    const/16 v1, 0x20

    .line 14
    .line 15
    if-ne v0, v1, :cond_0

    .line 16
    .line 17
    sget-object v0, Ln61;->dark:Ln61;

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    sget-object v0, Ln61;->light:Ln61;

    .line 21
    .line 22
    :goto_0
    iget-object v1, p0, Lt60;->p0:Landroid/view/textservice/TextServicesManager;

    .line 23
    .line 24
    const/4 v2, 0x0

    .line 25
    const/4 v3, 0x1

    .line 26
    if-eqz v1, :cond_4

    .line 27
    .line 28
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 29
    .line 30
    const/16 v5, 0x1f

    .line 31
    .line 32
    if-lt v4, v5, :cond_3

    .line 33
    .line 34
    invoke-static {v1}, Lk0;->q(Landroid/view/textservice/TextServicesManager;)Ljava/util/List;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v4

    .line 46
    if-eqz v4, :cond_2

    .line 47
    .line 48
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    check-cast v4, Landroid/view/textservice/SpellCheckerInfo;

    .line 53
    .line 54
    invoke-virtual {v4}, Landroid/view/textservice/SpellCheckerInfo;->getPackageName()Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v4

    .line 58
    const-string v5, "com.google.android.inputmethod.latin"

    .line 59
    .line 60
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 61
    .line 62
    .line 63
    move-result v4

    .line 64
    if-eqz v4, :cond_1

    .line 65
    .line 66
    move v1, v3

    .line 67
    goto :goto_1

    .line 68
    :cond_2
    move v1, v2

    .line 69
    :goto_1
    iget-object v4, p0, Lt60;->p0:Landroid/view/textservice/TextServicesManager;

    .line 70
    .line 71
    invoke-static {v4}, Lk0;->x(Landroid/view/textservice/TextServicesManager;)Z

    .line 72
    .line 73
    .line 74
    move-result v4

    .line 75
    if-eqz v4, :cond_4

    .line 76
    .line 77
    if-eqz v1, :cond_4

    .line 78
    .line 79
    :cond_3
    move v1, v3

    .line 80
    goto :goto_2

    .line 81
    :cond_4
    move v1, v2

    .line 82
    :goto_2
    iget-object v4, p0, Lt60;->g0:Lv40;

    .line 83
    .line 84
    iget-object v4, v4, Lv40;->o:Lo61;

    .line 85
    .line 86
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    .line 88
    .line 89
    iget-object v5, v4, Lo61;->b:Lx0;

    .line 90
    .line 91
    new-instance v6, Ljava/util/HashMap;

    .line 92
    .line 93
    invoke-direct {v6}, Ljava/util/HashMap;-><init>()V

    .line 94
    .line 95
    .line 96
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 97
    .line 98
    .line 99
    move-result-object v7

    .line 100
    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 101
    .line 102
    .line 103
    move-result-object v7

    .line 104
    iget v7, v7, Landroid/content/res/Configuration;->fontScale:F

    .line 105
    .line 106
    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    .line 107
    .line 108
    .line 109
    move-result-object v7

    .line 110
    const-string v8, "textScaleFactor"

    .line 111
    .line 112
    invoke-virtual {v6, v8, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    .line 114
    .line 115
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 116
    .line 117
    .line 118
    move-result-object v7

    .line 119
    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 120
    .line 121
    .line 122
    move-result-object v7

    .line 123
    const-string v9, "nativeSpellCheckServiceDefined"

    .line 124
    .line 125
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 126
    .line 127
    .line 128
    move-result-object v1

    .line 129
    invoke-virtual {v6, v9, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 130
    .line 131
    .line 132
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 133
    .line 134
    .line 135
    move-result-object v1

    .line 136
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 137
    .line 138
    .line 139
    move-result-object v1

    .line 140
    const-string v9, "show_password"

    .line 141
    .line 142
    invoke-static {v1, v9, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 143
    .line 144
    .line 145
    move-result v1

    .line 146
    if-ne v1, v3, :cond_5

    .line 147
    .line 148
    goto :goto_3

    .line 149
    :cond_5
    move v3, v2

    .line 150
    :goto_3
    const-string v1, "brieflyShowPassword"

    .line 151
    .line 152
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 153
    .line 154
    .line 155
    move-result-object v3

    .line 156
    invoke-virtual {v6, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    .line 158
    .line 159
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    invoke-static {p0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    .line 164
    .line 165
    .line 166
    move-result p0

    .line 167
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 168
    .line 169
    .line 170
    move-result-object p0

    .line 171
    const-string v1, "alwaysUse24HourFormat"

    .line 172
    .line 173
    invoke-virtual {v6, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 174
    .line 175
    .line 176
    iget-object p0, v0, Ln61;->name:Ljava/lang/String;

    .line 177
    .line 178
    const-string v0, "platformBrightness"

    .line 179
    .line 180
    invoke-virtual {v6, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 181
    .line 182
    .line 183
    invoke-virtual {v6, v8}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    move-result-object p0

    .line 187
    invoke-static {p0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    invoke-virtual {v6, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 191
    .line 192
    .line 193
    move-result-object p0

    .line 194
    invoke-static {p0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    invoke-virtual {v6, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 198
    .line 199
    .line 200
    move-result-object p0

    .line 201
    invoke-static {p0}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 205
    .line 206
    const/16 v0, 0x22

    .line 207
    .line 208
    const/4 v1, 0x0

    .line 209
    if-lt p0, v0, :cond_8

    .line 210
    .line 211
    if-nez v7, :cond_6

    .line 212
    .line 213
    goto :goto_5

    .line 214
    :cond_6
    new-instance p0, Lm61;

    .line 215
    .line 216
    invoke-direct {p0, v7}, Lm61;-><init>(Landroid/util/DisplayMetrics;)V

    .line 217
    .line 218
    .line 219
    iget-object v0, v4, Lo61;->a:Le31;

    .line 220
    .line 221
    iget-object v3, v0, Le31;->W:Ljava/lang/Object;

    .line 222
    .line 223
    check-cast v3, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 224
    .line 225
    invoke-virtual {v3, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    .line 226
    .line 227
    .line 228
    iget-object v3, v0, Le31;->X:Ljava/lang/Object;

    .line 229
    .line 230
    check-cast v3, Lm61;

    .line 231
    .line 232
    iput-object p0, v0, Le31;->X:Ljava/lang/Object;

    .line 233
    .line 234
    if-nez v3, :cond_7

    .line 235
    .line 236
    goto :goto_4

    .line 237
    :cond_7
    new-instance v1, Ldk0;

    .line 238
    .line 239
    const/16 v4, 0x12

    .line 240
    .line 241
    invoke-direct {v1, v0, v3, v4, v2}, Ldk0;-><init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V

    .line 242
    .line 243
    .line 244
    :goto_4
    iget p0, p0, Lm61;->a:I

    .line 245
    .line 246
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 247
    .line 248
    .line 249
    move-result-object p0

    .line 250
    const-string v0, "configurationId"

    .line 251
    .line 252
    invoke-virtual {v6, v0, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 253
    .line 254
    .line 255
    invoke-virtual {v5, v6, v1}, Lx0;->B(Ljava/io/Serializable;Lj9;)V

    .line 256
    .line 257
    .line 258
    return-void

    .line 259
    :cond_8
    :goto_5
    invoke-virtual {v5, v6, v1}, Lx0;->B(Ljava/io/Serializable;Lj9;)V

    .line 260
    .line 261
    .line 262
    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {v0, p1, p0}, Landroid/view/KeyEvent$DispatcherState;->startTracking(Landroid/view/KeyEvent;Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-ne v0, v1, :cond_1

    .line 27
    .line 28
    invoke-virtual {p0}, Landroid/view/View;->getKeyDispatcherState()Landroid/view/KeyEvent$DispatcherState;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, p1}, Landroid/view/KeyEvent$DispatcherState;->handleUpEvent(Landroid/view/KeyEvent;)V

    .line 33
    .line 34
    .line 35
    :cond_1
    :goto_0
    invoke-virtual {p0}, Lt60;->c()Z

    .line 36
    .line 37
    .line 38
    move-result v0

    .line 39
    if-eqz v0, :cond_2

    .line 40
    .line 41
    iget-object v0, p0, Lt60;->m0:Lo4;

    .line 42
    .line 43
    invoke-virtual {v0, p1}, Lo4;->s(Landroid/view/KeyEvent;)Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-nez v0, :cond_3

    .line 48
    .line 49
    :cond_2
    invoke-super {p0, p1}, Landroid/view/View;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    if-eqz p0, :cond_4

    .line 54
    .line 55
    :cond_3
    return v1

    .line 56
    :cond_4
    const/4 p0, 0x0

    .line 57
    return p0
.end method

.method public final e()V
    .locals 34

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-virtual {v0}, Lt60;->c()Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    const-string v0, "FlutterView"

    .line 10
    .line 11
    const-string v1, "Tried to send viewport metrics from Android to Flutter but this FlutterView was not attached to a FlutterEngine."

    .line 12
    .line 13
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    return-void

    .line 17
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 26
    .line 27
    iget-object v2, v0, Lt60;->r0:Lz50;

    .line 28
    .line 29
    iput v1, v2, Lz50;->a:F

    .line 30
    .line 31
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-static {v1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    iput v1, v2, Lz50;->t:I

    .line 44
    .line 45
    iget-object v0, v0, Lt60;->g0:Lv40;

    .line 46
    .line 47
    iget-object v0, v0, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 50
    .line 51
    .line 52
    iget v1, v2, Lz50;->b:I

    .line 53
    .line 54
    iget-object v3, v2, Lz50;->z:Ljava/util/ArrayList;

    .line 55
    .line 56
    iget-object v4, v2, Lz50;->y:Ljava/util/ArrayList;

    .line 57
    .line 58
    if-nez v1, :cond_1

    .line 59
    .line 60
    iget v1, v2, Lz50;->d:I

    .line 61
    .line 62
    iget v5, v2, Lz50;->e:I

    .line 63
    .line 64
    if-gtz v1, :cond_3

    .line 65
    .line 66
    if-lez v5, :cond_6

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :cond_1
    iget v5, v2, Lz50;->c:I

    .line 70
    .line 71
    if-nez v5, :cond_2

    .line 72
    .line 73
    iget v1, v2, Lz50;->f:I

    .line 74
    .line 75
    iget v5, v2, Lz50;->g:I

    .line 76
    .line 77
    if-gtz v1, :cond_3

    .line 78
    .line 79
    if-lez v5, :cond_6

    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_2
    if-lez v1, :cond_6

    .line 83
    .line 84
    if-lez v5, :cond_6

    .line 85
    .line 86
    iget v1, v2, Lz50;->a:F

    .line 87
    .line 88
    const/4 v5, 0x0

    .line 89
    cmpl-float v1, v1, v5

    .line 90
    .line 91
    if-lez v1, :cond_6

    .line 92
    .line 93
    :cond_3
    :goto_0
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 94
    .line 95
    .line 96
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 97
    .line 98
    .line 99
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 100
    .line 101
    .line 102
    move-result v1

    .line 103
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 104
    .line 105
    .line 106
    move-result v5

    .line 107
    add-int/2addr v5, v1

    .line 108
    mul-int/lit8 v1, v5, 0x4

    .line 109
    .line 110
    new-array v1, v1, [I

    .line 111
    .line 112
    new-array v6, v5, [I

    .line 113
    .line 114
    new-array v5, v5, [I

    .line 115
    .line 116
    const/4 v7, 0x0

    .line 117
    move v8, v7

    .line 118
    :goto_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 119
    .line 120
    .line 121
    move-result v9

    .line 122
    if-ge v8, v9, :cond_4

    .line 123
    .line 124
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object v9

    .line 128
    check-cast v9, Lt50;

    .line 129
    .line 130
    mul-int/lit8 v10, v8, 0x4

    .line 131
    .line 132
    iget-object v11, v9, Lt50;->a:Landroid/graphics/Rect;

    .line 133
    .line 134
    iget v12, v11, Landroid/graphics/Rect;->left:I

    .line 135
    .line 136
    aput v12, v1, v10

    .line 137
    .line 138
    add-int/lit8 v12, v10, 0x1

    .line 139
    .line 140
    iget v13, v11, Landroid/graphics/Rect;->top:I

    .line 141
    .line 142
    aput v13, v1, v12

    .line 143
    .line 144
    add-int/lit8 v12, v10, 0x2

    .line 145
    .line 146
    iget v13, v11, Landroid/graphics/Rect;->right:I

    .line 147
    .line 148
    aput v13, v1, v12

    .line 149
    .line 150
    add-int/lit8 v10, v10, 0x3

    .line 151
    .line 152
    iget v11, v11, Landroid/graphics/Rect;->bottom:I

    .line 153
    .line 154
    aput v11, v1, v10

    .line 155
    .line 156
    iget-object v10, v9, Lt50;->b:Lv50;

    .line 157
    .line 158
    iget v10, v10, Lv50;->encodedValue:I

    .line 159
    .line 160
    aput v10, v6, v8

    .line 161
    .line 162
    iget-object v9, v9, Lt50;->c:Lu50;

    .line 163
    .line 164
    iget v9, v9, Lu50;->encodedValue:I

    .line 165
    .line 166
    aput v9, v5, v8

    .line 167
    .line 168
    add-int/lit8 v8, v8, 0x1

    .line 169
    .line 170
    goto :goto_1

    .line 171
    :cond_4
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 172
    .line 173
    .line 174
    move-result v8

    .line 175
    mul-int/lit8 v8, v8, 0x4

    .line 176
    .line 177
    :goto_2
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    .line 178
    .line 179
    .line 180
    move-result v9

    .line 181
    if-ge v7, v9, :cond_5

    .line 182
    .line 183
    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 184
    .line 185
    .line 186
    move-result-object v9

    .line 187
    check-cast v9, Lt50;

    .line 188
    .line 189
    mul-int/lit8 v10, v7, 0x4

    .line 190
    .line 191
    add-int/2addr v10, v8

    .line 192
    iget-object v11, v9, Lt50;->a:Landroid/graphics/Rect;

    .line 193
    .line 194
    iget v12, v11, Landroid/graphics/Rect;->left:I

    .line 195
    .line 196
    aput v12, v1, v10

    .line 197
    .line 198
    add-int/lit8 v12, v10, 0x1

    .line 199
    .line 200
    iget v13, v11, Landroid/graphics/Rect;->top:I

    .line 201
    .line 202
    aput v13, v1, v12

    .line 203
    .line 204
    add-int/lit8 v12, v10, 0x2

    .line 205
    .line 206
    iget v13, v11, Landroid/graphics/Rect;->right:I

    .line 207
    .line 208
    aput v13, v1, v12

    .line 209
    .line 210
    add-int/lit8 v10, v10, 0x3

    .line 211
    .line 212
    iget v11, v11, Landroid/graphics/Rect;->bottom:I

    .line 213
    .line 214
    aput v11, v1, v10

    .line 215
    .line 216
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 217
    .line 218
    .line 219
    move-result v10

    .line 220
    add-int/2addr v10, v7

    .line 221
    iget-object v11, v9, Lt50;->b:Lv50;

    .line 222
    .line 223
    iget v11, v11, Lv50;->encodedValue:I

    .line 224
    .line 225
    aput v11, v6, v10

    .line 226
    .line 227
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 228
    .line 229
    .line 230
    move-result v10

    .line 231
    add-int/2addr v10, v7

    .line 232
    iget-object v9, v9, Lt50;->c:Lu50;

    .line 233
    .line 234
    iget v9, v9, Lu50;->encodedValue:I

    .line 235
    .line 236
    aput v9, v5, v10

    .line 237
    .line 238
    add-int/lit8 v7, v7, 0x1

    .line 239
    .line 240
    goto :goto_2

    .line 241
    :cond_5
    iget-object v0, v0, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 242
    .line 243
    iget v7, v2, Lz50;->a:F

    .line 244
    .line 245
    iget v8, v2, Lz50;->b:I

    .line 246
    .line 247
    iget v9, v2, Lz50;->c:I

    .line 248
    .line 249
    iget v10, v2, Lz50;->h:I

    .line 250
    .line 251
    iget v11, v2, Lz50;->i:I

    .line 252
    .line 253
    iget v12, v2, Lz50;->j:I

    .line 254
    .line 255
    iget v13, v2, Lz50;->k:I

    .line 256
    .line 257
    iget v14, v2, Lz50;->l:I

    .line 258
    .line 259
    iget v15, v2, Lz50;->m:I

    .line 260
    .line 261
    iget v3, v2, Lz50;->n:I

    .line 262
    .line 263
    iget v4, v2, Lz50;->o:I

    .line 264
    .line 265
    move-object/from16 v16, v0

    .line 266
    .line 267
    iget v0, v2, Lz50;->p:I

    .line 268
    .line 269
    move/from16 v18, v0

    .line 270
    .line 271
    iget v0, v2, Lz50;->q:I

    .line 272
    .line 273
    move/from16 v19, v0

    .line 274
    .line 275
    iget v0, v2, Lz50;->r:I

    .line 276
    .line 277
    move/from16 v20, v0

    .line 278
    .line 279
    iget v0, v2, Lz50;->s:I

    .line 280
    .line 281
    move/from16 v21, v0

    .line 282
    .line 283
    iget v0, v2, Lz50;->t:I

    .line 284
    .line 285
    move/from16 v22, v0

    .line 286
    .line 287
    iget v0, v2, Lz50;->d:I

    .line 288
    .line 289
    move/from16 v26, v0

    .line 290
    .line 291
    iget v0, v2, Lz50;->e:I

    .line 292
    .line 293
    move/from16 v27, v0

    .line 294
    .line 295
    iget v0, v2, Lz50;->f:I

    .line 296
    .line 297
    move/from16 v28, v0

    .line 298
    .line 299
    iget v0, v2, Lz50;->g:I

    .line 300
    .line 301
    move/from16 v29, v0

    .line 302
    .line 303
    iget v0, v2, Lz50;->u:I

    .line 304
    .line 305
    move/from16 v30, v0

    .line 306
    .line 307
    iget v0, v2, Lz50;->v:I

    .line 308
    .line 309
    move/from16 v31, v0

    .line 310
    .line 311
    iget v0, v2, Lz50;->w:I

    .line 312
    .line 313
    iget v2, v2, Lz50;->x:I

    .line 314
    .line 315
    move/from16 v32, v0

    .line 316
    .line 317
    move-object/from16 v23, v1

    .line 318
    .line 319
    move/from16 v33, v2

    .line 320
    .line 321
    move/from16 v17, v4

    .line 322
    .line 323
    move-object/from16 v25, v5

    .line 324
    .line 325
    move-object/from16 v24, v6

    .line 326
    .line 327
    move-object/from16 v6, v16

    .line 328
    .line 329
    move/from16 v16, v3

    .line 330
    .line 331
    invoke-virtual/range {v6 .. v33}, Lio/flutter/embedding/engine/FlutterJNI;->setViewportMetrics(FIIIIIIIIIIIIIII[I[I[IIIIIIIII)V

    .line 332
    .line 333
    .line 334
    :cond_6
    return-void
.end method

.method public getAccessibilityNodeProvider()Landroid/view/accessibility/AccessibilityNodeProvider;
    .locals 1

    .line 1
    iget-object v0, p0, Lt60;->o0:Lio/flutter/view/e;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, v0, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object p0, p0, Lt60;->o0:Lio/flutter/view/e;

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_0
    const/4 p0, 0x0

    .line 17
    return-object p0
.end method

.method public getAttachedFlutterEngine()Lv40;
    .locals 0

    .line 1
    iget-object p0, p0, Lt60;->g0:Lv40;

    .line 2
    .line 3
    return-object p0
.end method

.method public getBinaryMessenger()Lu9;
    .locals 0

    .line 1
    iget-object p0, p0, Lt60;->g0:Lv40;

    .line 2
    .line 3
    iget-object p0, p0, Lv40;->c:Llt;

    .line 4
    .line 5
    return-object p0
.end method

.method public getCurrentImageSurface()Li50;
    .locals 0

    .line 1
    iget-object p0, p0, Lt60;->b0:Li50;

    .line 2
    .line 3
    return-object p0
.end method

.method public getViewportMetrics()Lz50;
    .locals 0

    .line 1
    iget-object p0, p0, Lt60;->r0:Lz50;

    .line 2
    .line 3
    return-object p0
.end method

.method public final onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 13

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onApplyWindowInsets(Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v2, 0x1d

    .line 8
    .line 9
    iget-object v3, p0, Lt60;->r0:Lz50;

    .line 10
    .line 11
    if-ne v1, v2, :cond_0

    .line 12
    .line 13
    invoke-static {p1}, La11;->f(Landroid/view/WindowInsets;)Landroid/graphics/Insets;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-static {v2}, Lt3;->x(Landroid/graphics/Insets;)I

    .line 18
    .line 19
    .line 20
    move-result v4

    .line 21
    iput v4, v3, Lz50;->p:I

    .line 22
    .line 23
    invoke-static {v2}, Lt3;->q(Landroid/graphics/Insets;)I

    .line 24
    .line 25
    .line 26
    move-result v4

    .line 27
    iput v4, v3, Lz50;->q:I

    .line 28
    .line 29
    invoke-static {v2}, Lt3;->v(Landroid/graphics/Insets;)I

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    iput v4, v3, Lz50;->r:I

    .line 34
    .line 35
    invoke-static {v2}, Lt3;->a(Landroid/graphics/Insets;)I

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    iput v2, v3, Lz50;->s:I

    .line 40
    .line 41
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWindowSystemUiVisibility()I

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    and-int/lit8 v2, v2, 0x4

    .line 46
    .line 47
    const/4 v4, 0x1

    .line 48
    const/4 v5, 0x0

    .line 49
    if-nez v2, :cond_1

    .line 50
    .line 51
    move v2, v4

    .line 52
    goto :goto_0

    .line 53
    :cond_1
    move v2, v5

    .line 54
    :goto_0
    invoke-virtual {p0}, Landroid/view/View;->getWindowSystemUiVisibility()I

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    const/4 v7, 0x2

    .line 59
    and-int/2addr v6, v7

    .line 60
    if-nez v6, :cond_2

    .line 61
    .line 62
    move v6, v4

    .line 63
    goto :goto_1

    .line 64
    :cond_2
    move v6, v5

    .line 65
    :goto_1
    const/16 v8, 0x1e

    .line 66
    .line 67
    if-lt v1, v8, :cond_3

    .line 68
    .line 69
    invoke-static {}, Ln1;->y()I

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    invoke-static {p1, v2}, Lkm0;->k(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    invoke-static {v2}, Lt3;->x(Landroid/graphics/Insets;)I

    .line 78
    .line 79
    .line 80
    move-result v4

    .line 81
    iput v4, v3, Lz50;->h:I

    .line 82
    .line 83
    invoke-static {v2}, Lt3;->q(Landroid/graphics/Insets;)I

    .line 84
    .line 85
    .line 86
    move-result v4

    .line 87
    iput v4, v3, Lz50;->i:I

    .line 88
    .line 89
    invoke-static {v2}, Lt3;->v(Landroid/graphics/Insets;)I

    .line 90
    .line 91
    .line 92
    move-result v4

    .line 93
    iput v4, v3, Lz50;->j:I

    .line 94
    .line 95
    invoke-static {v2}, Lt3;->a(Landroid/graphics/Insets;)I

    .line 96
    .line 97
    .line 98
    move-result v2

    .line 99
    iput v2, v3, Lz50;->k:I

    .line 100
    .line 101
    invoke-static {}, Lkm0;->n()I

    .line 102
    .line 103
    .line 104
    move-result v2

    .line 105
    invoke-static {p1, v2}, Ln1;->f(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    .line 106
    .line 107
    .line 108
    move-result-object v2

    .line 109
    invoke-static {v2}, Lt3;->x(Landroid/graphics/Insets;)I

    .line 110
    .line 111
    .line 112
    move-result v4

    .line 113
    iput v4, v3, Lz50;->l:I

    .line 114
    .line 115
    invoke-static {v2}, Lt3;->q(Landroid/graphics/Insets;)I

    .line 116
    .line 117
    .line 118
    move-result v4

    .line 119
    iput v4, v3, Lz50;->m:I

    .line 120
    .line 121
    invoke-static {v2}, Lt3;->v(Landroid/graphics/Insets;)I

    .line 122
    .line 123
    .line 124
    move-result v4

    .line 125
    iput v4, v3, Lz50;->n:I

    .line 126
    .line 127
    invoke-static {v2}, Lt3;->a(Landroid/graphics/Insets;)I

    .line 128
    .line 129
    .line 130
    move-result v2

    .line 131
    iput v2, v3, Lz50;->o:I

    .line 132
    .line 133
    invoke-static {}, Lkm0;->o()I

    .line 134
    .line 135
    .line 136
    move-result v2

    .line 137
    invoke-static {p1, v2}, Ln1;->f(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    .line 138
    .line 139
    .line 140
    move-result-object v2

    .line 141
    invoke-static {v2}, Lt3;->x(Landroid/graphics/Insets;)I

    .line 142
    .line 143
    .line 144
    move-result v4

    .line 145
    iput v4, v3, Lz50;->p:I

    .line 146
    .line 147
    invoke-static {v2}, Lt3;->q(Landroid/graphics/Insets;)I

    .line 148
    .line 149
    .line 150
    move-result v4

    .line 151
    iput v4, v3, Lz50;->q:I

    .line 152
    .line 153
    invoke-static {v2}, Lt3;->v(Landroid/graphics/Insets;)I

    .line 154
    .line 155
    .line 156
    move-result v4

    .line 157
    iput v4, v3, Lz50;->r:I

    .line 158
    .line 159
    invoke-static {v2}, Lt3;->a(Landroid/graphics/Insets;)I

    .line 160
    .line 161
    .line 162
    move-result v2

    .line 163
    iput v2, v3, Lz50;->s:I

    .line 164
    .line 165
    invoke-static {p1}, Lo60;->h(Landroid/view/WindowInsets;)Landroid/view/DisplayCutout;

    .line 166
    .line 167
    .line 168
    move-result-object v2

    .line 169
    if-eqz v2, :cond_10

    .line 170
    .line 171
    invoke-static {v2}, Ln1;->e(Landroid/view/DisplayCutout;)Landroid/graphics/Insets;

    .line 172
    .line 173
    .line 174
    move-result-object v4

    .line 175
    iget v6, v3, Lz50;->h:I

    .line 176
    .line 177
    invoke-static {v4}, Lt3;->x(Landroid/graphics/Insets;)I

    .line 178
    .line 179
    .line 180
    move-result v7

    .line 181
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    .line 182
    .line 183
    .line 184
    move-result v6

    .line 185
    invoke-static {v2}, Lf0;->b(Landroid/view/DisplayCutout;)I

    .line 186
    .line 187
    .line 188
    move-result v7

    .line 189
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    .line 190
    .line 191
    .line 192
    move-result v6

    .line 193
    iput v6, v3, Lz50;->h:I

    .line 194
    .line 195
    iget v6, v3, Lz50;->i:I

    .line 196
    .line 197
    invoke-static {v4}, Lt3;->q(Landroid/graphics/Insets;)I

    .line 198
    .line 199
    .line 200
    move-result v7

    .line 201
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    .line 202
    .line 203
    .line 204
    move-result v6

    .line 205
    invoke-static {v2}, Lf0;->A(Landroid/view/DisplayCutout;)I

    .line 206
    .line 207
    .line 208
    move-result v7

    .line 209
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    .line 210
    .line 211
    .line 212
    move-result v6

    .line 213
    iput v6, v3, Lz50;->i:I

    .line 214
    .line 215
    iget v6, v3, Lz50;->j:I

    .line 216
    .line 217
    invoke-static {v4}, Lt3;->v(Landroid/graphics/Insets;)I

    .line 218
    .line 219
    .line 220
    move-result v7

    .line 221
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    .line 222
    .line 223
    .line 224
    move-result v6

    .line 225
    invoke-static {v2}, Lf0;->z(Landroid/view/DisplayCutout;)I

    .line 226
    .line 227
    .line 228
    move-result v7

    .line 229
    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    .line 230
    .line 231
    .line 232
    move-result v6

    .line 233
    iput v6, v3, Lz50;->j:I

    .line 234
    .line 235
    iget v6, v3, Lz50;->k:I

    .line 236
    .line 237
    invoke-static {v4}, Lt3;->a(Landroid/graphics/Insets;)I

    .line 238
    .line 239
    .line 240
    move-result v4

    .line 241
    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    .line 242
    .line 243
    .line 244
    move-result v4

    .line 245
    invoke-static {v2}, Lf0;->x(Landroid/view/DisplayCutout;)I

    .line 246
    .line 247
    .line 248
    move-result v2

    .line 249
    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    .line 250
    .line 251
    .line 252
    move-result v2

    .line 253
    iput v2, v3, Lz50;->k:I

    .line 254
    .line 255
    goto/16 :goto_b

    .line 256
    .line 257
    :cond_3
    sget-object v8, Ls60;->NONE:Ls60;

    .line 258
    .line 259
    if-nez v6, :cond_7

    .line 260
    .line 261
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 262
    .line 263
    .line 264
    move-result-object v9

    .line 265
    invoke-virtual {v9}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 266
    .line 267
    .line 268
    move-result-object v10

    .line 269
    invoke-virtual {v10}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 270
    .line 271
    .line 272
    move-result-object v10

    .line 273
    iget v10, v10, Landroid/content/res/Configuration;->orientation:I

    .line 274
    .line 275
    if-ne v10, v7, :cond_7

    .line 276
    .line 277
    const-string v10, "display"

    .line 278
    .line 279
    invoke-virtual {v9, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 280
    .line 281
    .line 282
    move-result-object v9

    .line 283
    check-cast v9, Landroid/hardware/display/DisplayManager;

    .line 284
    .line 285
    invoke-virtual {v9, v5}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    .line 286
    .line 287
    .line 288
    move-result-object v9

    .line 289
    invoke-virtual {v9}, Landroid/view/Display;->getRotation()I

    .line 290
    .line 291
    .line 292
    move-result v9

    .line 293
    if-ne v9, v4, :cond_4

    .line 294
    .line 295
    sget-object v8, Ls60;->RIGHT:Ls60;

    .line 296
    .line 297
    goto :goto_2

    .line 298
    :cond_4
    const/4 v4, 0x3

    .line 299
    if-ne v9, v4, :cond_5

    .line 300
    .line 301
    sget-object v8, Ls60;->LEFT:Ls60;

    .line 302
    .line 303
    goto :goto_2

    .line 304
    :cond_5
    if-eqz v9, :cond_6

    .line 305
    .line 306
    if-ne v9, v7, :cond_7

    .line 307
    .line 308
    :cond_6
    sget-object v8, Ls60;->BOTH:Ls60;

    .line 309
    .line 310
    :cond_7
    :goto_2
    if-eqz v2, :cond_8

    .line 311
    .line 312
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetTop()I

    .line 313
    .line 314
    .line 315
    move-result v2

    .line 316
    goto :goto_3

    .line 317
    :cond_8
    move v2, v5

    .line 318
    :goto_3
    iput v2, v3, Lz50;->h:I

    .line 319
    .line 320
    sget-object v2, Ls60;->RIGHT:Ls60;

    .line 321
    .line 322
    if-eq v8, v2, :cond_a

    .line 323
    .line 324
    sget-object v2, Ls60;->BOTH:Ls60;

    .line 325
    .line 326
    if-ne v8, v2, :cond_9

    .line 327
    .line 328
    goto :goto_4

    .line 329
    :cond_9
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetRight()I

    .line 330
    .line 331
    .line 332
    move-result v2

    .line 333
    goto :goto_5

    .line 334
    :cond_a
    :goto_4
    move v2, v5

    .line 335
    :goto_5
    iput v2, v3, Lz50;->i:I

    .line 336
    .line 337
    const-wide v9, 0x3fc70a3d70a3d70aL    # 0.18

    .line 338
    .line 339
    .line 340
    .line 341
    .line 342
    if-eqz v6, :cond_c

    .line 343
    .line 344
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    .line 345
    .line 346
    .line 347
    move-result-object v2

    .line 348
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    .line 349
    .line 350
    .line 351
    move-result v2

    .line 352
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    .line 353
    .line 354
    .line 355
    move-result v4

    .line 356
    int-to-double v6, v4

    .line 357
    int-to-double v11, v2

    .line 358
    mul-double/2addr v11, v9

    .line 359
    cmpg-double v2, v6, v11

    .line 360
    .line 361
    if-gez v2, :cond_b

    .line 362
    .line 363
    move v2, v5

    .line 364
    goto :goto_6

    .line 365
    :cond_b
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    .line 366
    .line 367
    .line 368
    move-result v2

    .line 369
    :goto_6
    if-nez v2, :cond_c

    .line 370
    .line 371
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    .line 372
    .line 373
    .line 374
    move-result v2

    .line 375
    goto :goto_7

    .line 376
    :cond_c
    move v2, v5

    .line 377
    :goto_7
    iput v2, v3, Lz50;->j:I

    .line 378
    .line 379
    sget-object v2, Ls60;->LEFT:Ls60;

    .line 380
    .line 381
    if-eq v8, v2, :cond_e

    .line 382
    .line 383
    sget-object v2, Ls60;->BOTH:Ls60;

    .line 384
    .line 385
    if-ne v8, v2, :cond_d

    .line 386
    .line 387
    goto :goto_8

    .line 388
    :cond_d
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetLeft()I

    .line 389
    .line 390
    .line 391
    move-result v2

    .line 392
    goto :goto_9

    .line 393
    :cond_e
    :goto_8
    move v2, v5

    .line 394
    :goto_9
    iput v2, v3, Lz50;->k:I

    .line 395
    .line 396
    iput v5, v3, Lz50;->l:I

    .line 397
    .line 398
    iput v5, v3, Lz50;->m:I

    .line 399
    .line 400
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    .line 401
    .line 402
    .line 403
    move-result-object v2

    .line 404
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    .line 405
    .line 406
    .line 407
    move-result v2

    .line 408
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    .line 409
    .line 410
    .line 411
    move-result v4

    .line 412
    int-to-double v6, v4

    .line 413
    int-to-double v11, v2

    .line 414
    mul-double/2addr v11, v9

    .line 415
    cmpg-double v2, v6, v11

    .line 416
    .line 417
    if-gez v2, :cond_f

    .line 418
    .line 419
    move v2, v5

    .line 420
    goto :goto_a

    .line 421
    :cond_f
    invoke-virtual {p1}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    .line 422
    .line 423
    .line 424
    move-result v2

    .line 425
    :goto_a
    iput v2, v3, Lz50;->n:I

    .line 426
    .line 427
    iput v5, v3, Lz50;->o:I

    .line 428
    .line 429
    :cond_10
    :goto_b
    new-instance v2, Ljava/util/ArrayList;

    .line 430
    .line 431
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 432
    .line 433
    .line 434
    const/16 v4, 0x1c

    .line 435
    .line 436
    if-lt v1, v4, :cond_11

    .line 437
    .line 438
    invoke-static {p1}, Lo60;->x(Landroid/view/WindowInsets;)Landroid/view/DisplayCutout;

    .line 439
    .line 440
    .line 441
    move-result-object v1

    .line 442
    if-eqz v1, :cond_11

    .line 443
    .line 444
    invoke-static {v1}, Lo60;->k(Landroid/view/DisplayCutout;)Ljava/util/List;

    .line 445
    .line 446
    .line 447
    move-result-object v1

    .line 448
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 449
    .line 450
    .line 451
    move-result-object v1

    .line 452
    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 453
    .line 454
    .line 455
    move-result v4

    .line 456
    if-eqz v4, :cond_11

    .line 457
    .line 458
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 459
    .line 460
    .line 461
    move-result-object v4

    .line 462
    check-cast v4, Landroid/graphics/Rect;

    .line 463
    .line 464
    invoke-virtual {v4}, Landroid/graphics/Rect;->toString()Ljava/lang/String;

    .line 465
    .line 466
    .line 467
    new-instance v6, Lt50;

    .line 468
    .line 469
    sget-object v7, Lv50;->CUTOUT:Lv50;

    .line 470
    .line 471
    sget-object v8, Lu50;->UNKNOWN:Lu50;

    .line 472
    .line 473
    invoke-direct {v6, v4, v7, v8}, Lt50;-><init>(Landroid/graphics/Rect;Lv50;Lu50;)V

    .line 474
    .line 475
    .line 476
    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 477
    .line 478
    .line 479
    goto :goto_c

    .line 480
    :cond_11
    iget-object v1, v3, Lz50;->z:Ljava/util/ArrayList;

    .line 481
    .line 482
    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 483
    .line 484
    .line 485
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 486
    .line 487
    .line 488
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 489
    .line 490
    const/16 v2, 0x23

    .line 491
    .line 492
    if-lt v1, v2, :cond_16

    .line 493
    .line 494
    iget-object v1, p0, Lt60;->z0:Lu60;

    .line 495
    .line 496
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 497
    .line 498
    .line 499
    move-result-object v2

    .line 500
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 501
    .line 502
    .line 503
    invoke-static {v2}, Ldi2;->b(Landroid/content/Context;)Landroid/app/Activity;

    .line 504
    .line 505
    .line 506
    move-result-object v1

    .line 507
    const/4 v2, 0x0

    .line 508
    if-nez v1, :cond_12

    .line 509
    .line 510
    goto :goto_d

    .line 511
    :cond_12
    invoke-virtual {v1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 512
    .line 513
    .line 514
    move-result-object v1

    .line 515
    if-nez v1, :cond_13

    .line 516
    .line 517
    goto :goto_d

    .line 518
    :cond_13
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 519
    .line 520
    .line 521
    move-result-object v1

    .line 522
    invoke-virtual {v1}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    .line 523
    .line 524
    .line 525
    move-result-object v2

    .line 526
    :goto_d
    if-nez v2, :cond_14

    .line 527
    .line 528
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 529
    .line 530
    goto :goto_e

    .line 531
    :cond_14
    invoke-static {}, Lkm0;->m()I

    .line 532
    .line 533
    .line 534
    move-result v1

    .line 535
    invoke-static {v2, v1}, Lu3;->j(Landroid/view/WindowInsets;I)Ljava/util/List;

    .line 536
    .line 537
    .line 538
    move-result-object v1

    .line 539
    :goto_e
    iget v2, v3, Lz50;->h:I

    .line 540
    .line 541
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 542
    .line 543
    .line 544
    move-result-object v1

    .line 545
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 546
    .line 547
    .line 548
    move-result v4

    .line 549
    if-eqz v4, :cond_15

    .line 550
    .line 551
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 552
    .line 553
    .line 554
    move-result-object v4

    .line 555
    check-cast v4, Landroid/graphics/Rect;

    .line 556
    .line 557
    iget v4, v4, Landroid/graphics/Rect;->bottom:I

    .line 558
    .line 559
    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    .line 560
    .line 561
    .line 562
    move-result v2

    .line 563
    goto :goto_f

    .line 564
    :cond_15
    iput v2, v3, Lz50;->h:I

    .line 565
    .line 566
    :cond_16
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 567
    .line 568
    const/16 v2, 0x1f

    .line 569
    .line 570
    if-lt v1, v2, :cond_1b

    .line 571
    .line 572
    invoke-static {p1}, Lk0;->z(Landroid/view/WindowInsets;)Landroid/view/RoundedCorner;

    .line 573
    .line 574
    .line 575
    move-result-object v1

    .line 576
    invoke-static {p1}, Lk0;->C(Landroid/view/WindowInsets;)Landroid/view/RoundedCorner;

    .line 577
    .line 578
    .line 579
    move-result-object v2

    .line 580
    invoke-static {p1}, Lk0;->D(Landroid/view/WindowInsets;)Landroid/view/RoundedCorner;

    .line 581
    .line 582
    .line 583
    move-result-object v4

    .line 584
    invoke-static {p1}, Lk0;->l(Landroid/view/WindowInsets;)Landroid/view/RoundedCorner;

    .line 585
    .line 586
    .line 587
    move-result-object p1

    .line 588
    if-eqz v1, :cond_17

    .line 589
    .line 590
    invoke-static {v1}, Lz21;->b(Landroid/view/RoundedCorner;)I

    .line 591
    .line 592
    .line 593
    move-result v1

    .line 594
    goto :goto_10

    .line 595
    :cond_17
    move v1, v5

    .line 596
    :goto_10
    iput v1, v3, Lz50;->u:I

    .line 597
    .line 598
    if-eqz v2, :cond_18

    .line 599
    .line 600
    invoke-static {v2}, Lz21;->b(Landroid/view/RoundedCorner;)I

    .line 601
    .line 602
    .line 603
    move-result v1

    .line 604
    goto :goto_11

    .line 605
    :cond_18
    move v1, v5

    .line 606
    :goto_11
    iput v1, v3, Lz50;->v:I

    .line 607
    .line 608
    if-eqz v4, :cond_19

    .line 609
    .line 610
    invoke-static {v4}, Lz21;->b(Landroid/view/RoundedCorner;)I

    .line 611
    .line 612
    .line 613
    move-result v1

    .line 614
    goto :goto_12

    .line 615
    :cond_19
    move v1, v5

    .line 616
    :goto_12
    iput v1, v3, Lz50;->w:I

    .line 617
    .line 618
    if-eqz p1, :cond_1a

    .line 619
    .line 620
    invoke-static {p1}, Lz21;->b(Landroid/view/RoundedCorner;)I

    .line 621
    .line 622
    .line 623
    move-result v5

    .line 624
    :cond_1a
    iput v5, v3, Lz50;->x:I

    .line 625
    .line 626
    :cond_1b
    invoke-virtual {p0}, Lt60;->e()V

    .line 627
    .line 628
    .line 629
    return-object v0
.end method

.method public final onAttachedToWindow()V
    .locals 9

    .line 1
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    :try_start_0
    new-instance v1, Luh1;

    .line 6
    .line 7
    new-instance v2, Ldk0;

    .line 8
    .line 9
    sget-object v3, Ltm1;->U:Lsm1;

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 12
    .line 13
    .line 14
    move-result-object v4

    .line 15
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-static {v4}, Lsm1;->a(Landroid/content/Context;)Lte1;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-direct {v2, v3}, Ldk0;-><init>(Lte1;)V

    .line 23
    .line 24
    .line 25
    invoke-direct {v1, v2}, Luh1;-><init>(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :catch_0
    move-object v1, v0

    .line 30
    :goto_0
    iput-object v1, p0, Lt60;->q0:Luh1;

    .line 31
    .line 32
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    invoke-static {v1}, Ldi2;->b(Landroid/content/Context;)Landroid/app/Activity;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    iget-object v2, p0, Lt60;->q0:Luh1;

    .line 41
    .line 42
    if-eqz v2, :cond_3

    .line 43
    .line 44
    if-eqz v1, :cond_3

    .line 45
    .line 46
    new-instance v3, Lp60;

    .line 47
    .line 48
    const/4 v4, 0x0

    .line 49
    invoke-direct {v3, v4, p0}, Lp60;-><init>(ILjava/lang/Object;)V

    .line 50
    .line 51
    .line 52
    iput-object v3, p0, Lt60;->w0:Lp60;

    .line 53
    .line 54
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 55
    .line 56
    .line 57
    move-result-object v3

    .line 58
    invoke-static {v3}, Lzu1;->c(Landroid/content/Context;)Ljava/util/concurrent/Executor;

    .line 59
    .line 60
    .line 61
    move-result-object v3

    .line 62
    iget-object p0, p0, Lt60;->w0:Lp60;

    .line 63
    .line 64
    iget-object v2, v2, Luh1;->V:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v2, Ldk0;

    .line 67
    .line 68
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    iget-object v5, v2, Ldk0;->X:Ljava/lang/Object;

    .line 75
    .line 76
    check-cast v5, Lao;

    .line 77
    .line 78
    iget-object v2, v2, Ldk0;->W:Ljava/lang/Object;

    .line 79
    .line 80
    check-cast v2, Lte1;

    .line 81
    .line 82
    new-instance v6, Llb;

    .line 83
    .line 84
    const/16 v7, 0x10

    .line 85
    .line 86
    invoke-direct {v6, v2, v1, v0, v7}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 87
    .line 88
    .line 89
    new-instance v1, Lcb;

    .line 90
    .line 91
    const/4 v2, -0x2

    .line 92
    sget-object v7, Ly9;->SUSPEND:Ly9;

    .line 93
    .line 94
    sget-object v8, Lhz;->V:Lhz;

    .line 95
    .line 96
    invoke-direct {v1, v6, v8, v2, v7}, Lcb;-><init>(Lz90;Lkp;ILy9;)V

    .line 97
    .line 98
    .line 99
    sget-object v2, Ldx;->a:Lev;

    .line 100
    .line 101
    sget-object v2, Lmo0;->a:Lbe0;

    .line 102
    .line 103
    sget-object v6, Lmo2;->c0:Lmo2;

    .line 104
    .line 105
    invoke-virtual {v2, v6}, Lnp;->o(Ljp;)Lip;

    .line 106
    .line 107
    .line 108
    move-result-object v6

    .line 109
    if-nez v6, :cond_1

    .line 110
    .line 111
    invoke-virtual {v2, v8}, Lbe0;->equals(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v6

    .line 115
    if-eqz v6, :cond_0

    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_0
    const/4 v6, 0x6

    .line 119
    invoke-static {v1, v2, v4, v0, v6}, Lka0;->g(Lka0;Lbe0;ILy9;I)Lq30;

    .line 120
    .line 121
    .line 122
    move-result-object v1

    .line 123
    goto :goto_1

    .line 124
    :cond_1
    const-string v1, "Flow context cannot contain job in it. Had "

    .line 125
    .line 126
    invoke-static {v1, v2}, Lox0;->i(Ljava/lang/String;Ljava/lang/Object;)V

    .line 127
    .line 128
    .line 129
    move-object v1, v0

    .line 130
    :goto_1
    iget-object v2, v5, Lao;->X:Ljava/lang/Object;

    .line 131
    .line 132
    check-cast v2, Ljava/util/LinkedHashMap;

    .line 133
    .line 134
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 135
    .line 136
    .line 137
    iget-object v5, v5, Lao;->W:Ljava/lang/Object;

    .line 138
    .line 139
    check-cast v5, Ljava/util/concurrent/locks/ReentrantLock;

    .line 140
    .line 141
    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 142
    .line 143
    .line 144
    :try_start_1
    invoke-virtual {v2, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object v6

    .line 148
    if-nez v6, :cond_2

    .line 149
    .line 150
    new-instance v6, Lr00;

    .line 151
    .line 152
    invoke-direct {v6, v3}, Lr00;-><init>(Ljava/util/concurrent/Executor;)V

    .line 153
    .line 154
    .line 155
    invoke-static {v6}, Lu92;->a(Lkp;)Lwo;

    .line 156
    .line 157
    .line 158
    move-result-object v3

    .line 159
    new-instance v6, Leb;

    .line 160
    .line 161
    invoke-direct {v6, v1, p0, v0, v4}, Leb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 162
    .line 163
    .line 164
    const/4 v1, 0x3

    .line 165
    invoke-static {v3, v0, v0, v6, v1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 166
    .line 167
    .line 168
    move-result-object v0

    .line 169
    invoke-interface {v2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    goto :goto_2

    .line 173
    :catchall_0
    move-exception p0

    .line 174
    goto :goto_3

    .line 175
    :cond_2
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 176
    .line 177
    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 178
    .line 179
    .line 180
    goto :goto_4

    .line 181
    :goto_3
    invoke-virtual {v5}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 182
    .line 183
    .line 184
    throw p0

    .line 185
    :cond_3
    :goto_4
    return-void
.end method

.method public final onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lt60;->g0:Lv40;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-object v0, p0, Lt60;->l0:Lwn0;

    .line 9
    .line 10
    invoke-virtual {v0, p1}, Lwn0;->c(Landroid/content/res/Configuration;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0}, Lt60;->d()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    iget-object p0, p0, Lt60;->g0:Lv40;

    .line 21
    .line 22
    invoke-static {p1, p0}, Ldi2;->a(Landroid/content/Context;Lv40;)V

    .line 23
    .line 24
    .line 25
    :cond_0
    return-void
.end method

.method public final onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 12

    .line 1
    invoke-virtual {p0}, Lt60;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-super {p0, p1}, Landroid/view/View;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    iget-object v0, p0, Lt60;->j0:Lio/flutter/plugin/editing/b;

    .line 13
    .line 14
    iget-object v5, p0, Lt60;->m0:Lo4;

    .line 15
    .line 16
    iget-object v1, v0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 17
    .line 18
    iget-object v2, v1, Lff;->W:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v2, Lcg1;

    .line 21
    .line 22
    sget-object v3, Lcg1;->NO_TARGET:Lcg1;

    .line 23
    .line 24
    const/4 v4, 0x0

    .line 25
    if-ne v2, v3, :cond_1

    .line 26
    .line 27
    iput-object v4, v0, Lio/flutter/plugin/editing/b;->j:Lih0;

    .line 28
    .line 29
    return-object v4

    .line 30
    :cond_1
    sget-object v3, Lcg1;->PHYSICAL_DISPLAY_PLATFORM_VIEW:Lcg1;

    .line 31
    .line 32
    if-ne v2, v3, :cond_2

    .line 33
    .line 34
    return-object v4

    .line 35
    :cond_2
    sget-object v3, Lcg1;->VIRTUAL_DISPLAY_PLATFORM_VIEW:Lcg1;

    .line 36
    .line 37
    if-ne v2, v3, :cond_4

    .line 38
    .line 39
    iget-boolean p0, v0, Lio/flutter/plugin/editing/b;->p:Z

    .line 40
    .line 41
    if-eqz p0, :cond_3

    .line 42
    .line 43
    iget-object p0, v0, Lio/flutter/plugin/editing/b;->j:Lih0;

    .line 44
    .line 45
    return-object p0

    .line 46
    :cond_3
    iget-object p0, v0, Lio/flutter/plugin/editing/b;->k:Llw0;

    .line 47
    .line 48
    iget p1, v1, Lff;->V:I

    .line 49
    .line 50
    invoke-virtual {p0, p1}, Llw0;->d(I)V

    .line 51
    .line 52
    .line 53
    throw v4

    .line 54
    :cond_4
    iget-object v1, v0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 55
    .line 56
    iget-object v2, v1, Lwf1;->g:Lxf1;

    .line 57
    .line 58
    iget-boolean v3, v1, Lwf1;->a:Z

    .line 59
    .line 60
    iget-boolean v4, v1, Lwf1;->b:Z

    .line 61
    .line 62
    iget-boolean v6, v1, Lwf1;->c:Z

    .line 63
    .line 64
    iget-boolean v7, v1, Lwf1;->d:Z

    .line 65
    .line 66
    iget-object v8, v1, Lwf1;->f:Lyf1;

    .line 67
    .line 68
    iget-object v9, v2, Lxf1;->a:Lag1;

    .line 69
    .line 70
    sget-object v10, Lag1;->DATETIME:Lag1;

    .line 71
    .line 72
    const/4 v11, 0x1

    .line 73
    if-ne v9, v10, :cond_5

    .line 74
    .line 75
    const/4 v2, 0x4

    .line 76
    goto/16 :goto_6

    .line 77
    .line 78
    :cond_5
    sget-object v10, Lag1;->NUMBER:Lag1;

    .line 79
    .line 80
    if-ne v9, v10, :cond_9

    .line 81
    .line 82
    iget-boolean v3, v2, Lxf1;->b:Z

    .line 83
    .line 84
    if-eqz v3, :cond_6

    .line 85
    .line 86
    const/16 v3, 0x1002

    .line 87
    .line 88
    goto :goto_0

    .line 89
    :cond_6
    const/4 v3, 0x2

    .line 90
    :goto_0
    iget-boolean v4, v2, Lxf1;->c:Z

    .line 91
    .line 92
    if-eqz v4, :cond_7

    .line 93
    .line 94
    or-int/lit16 v3, v3, 0x2000

    .line 95
    .line 96
    :cond_7
    iget-boolean v2, v2, Lxf1;->d:Z

    .line 97
    .line 98
    if-eqz v2, :cond_8

    .line 99
    .line 100
    or-int/lit8 v2, v3, 0x10

    .line 101
    .line 102
    goto/16 :goto_6

    .line 103
    .line 104
    :cond_8
    move v2, v3

    .line 105
    goto/16 :goto_6

    .line 106
    .line 107
    :cond_9
    sget-object v2, Lag1;->PHONE:Lag1;

    .line 108
    .line 109
    if-ne v9, v2, :cond_a

    .line 110
    .line 111
    const/4 v2, 0x3

    .line 112
    goto/16 :goto_6

    .line 113
    .line 114
    :cond_a
    sget-object v2, Lag1;->NONE:Lag1;

    .line 115
    .line 116
    if-ne v9, v2, :cond_b

    .line 117
    .line 118
    const/4 v2, 0x0

    .line 119
    goto/16 :goto_6

    .line 120
    .line 121
    :cond_b
    sget-object v2, Lag1;->MULTILINE:Lag1;

    .line 122
    .line 123
    if-ne v9, v2, :cond_c

    .line 124
    .line 125
    const v2, 0x20001

    .line 126
    .line 127
    .line 128
    goto :goto_3

    .line 129
    :cond_c
    sget-object v2, Lag1;->EMAIL_ADDRESS:Lag1;

    .line 130
    .line 131
    if-eq v9, v2, :cond_13

    .line 132
    .line 133
    sget-object v2, Lag1;->TWITTER:Lag1;

    .line 134
    .line 135
    if-ne v9, v2, :cond_d

    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_d
    sget-object v2, Lag1;->URL:Lag1;

    .line 139
    .line 140
    if-eq v9, v2, :cond_12

    .line 141
    .line 142
    sget-object v2, Lag1;->WEB_SEARCH:Lag1;

    .line 143
    .line 144
    if-ne v9, v2, :cond_e

    .line 145
    .line 146
    goto :goto_1

    .line 147
    :cond_e
    sget-object v2, Lag1;->VISIBLE_PASSWORD:Lag1;

    .line 148
    .line 149
    if-ne v9, v2, :cond_f

    .line 150
    .line 151
    const/16 v2, 0x91

    .line 152
    .line 153
    goto :goto_3

    .line 154
    :cond_f
    sget-object v2, Lag1;->NAME:Lag1;

    .line 155
    .line 156
    if-ne v9, v2, :cond_10

    .line 157
    .line 158
    const/16 v2, 0x61

    .line 159
    .line 160
    goto :goto_3

    .line 161
    :cond_10
    sget-object v2, Lag1;->POSTAL_ADDRESS:Lag1;

    .line 162
    .line 163
    if-ne v9, v2, :cond_11

    .line 164
    .line 165
    const/16 v2, 0x71

    .line 166
    .line 167
    goto :goto_3

    .line 168
    :cond_11
    move v2, v11

    .line 169
    goto :goto_3

    .line 170
    :cond_12
    :goto_1
    const/16 v2, 0x11

    .line 171
    .line 172
    goto :goto_3

    .line 173
    :cond_13
    :goto_2
    const/16 v2, 0x21

    .line 174
    .line 175
    :goto_3
    if-eqz v3, :cond_14

    .line 176
    .line 177
    const v3, 0x80080

    .line 178
    .line 179
    .line 180
    :goto_4
    or-int/2addr v2, v3

    .line 181
    goto :goto_5

    .line 182
    :cond_14
    if-eqz v4, :cond_15

    .line 183
    .line 184
    const v3, 0x8000

    .line 185
    .line 186
    .line 187
    or-int/2addr v2, v3

    .line 188
    :cond_15
    if-nez v6, :cond_16

    .line 189
    .line 190
    const v3, 0x80090

    .line 191
    .line 192
    .line 193
    goto :goto_4

    .line 194
    :cond_16
    :goto_5
    sget-object v3, Lyf1;->CHARACTERS:Lyf1;

    .line 195
    .line 196
    if-ne v8, v3, :cond_17

    .line 197
    .line 198
    or-int/lit16 v2, v2, 0x1000

    .line 199
    .line 200
    goto :goto_6

    .line 201
    :cond_17
    sget-object v3, Lyf1;->WORDS:Lyf1;

    .line 202
    .line 203
    if-ne v8, v3, :cond_18

    .line 204
    .line 205
    or-int/lit16 v2, v2, 0x2000

    .line 206
    .line 207
    goto :goto_6

    .line 208
    :cond_18
    sget-object v3, Lyf1;->SENTENCES:Lyf1;

    .line 209
    .line 210
    if-ne v8, v3, :cond_19

    .line 211
    .line 212
    or-int/lit16 v2, v2, 0x4000

    .line 213
    .line 214
    :cond_19
    :goto_6
    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->inputType:I

    .line 215
    .line 216
    const/high16 v2, 0x2000000

    .line 217
    .line 218
    iput v2, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 219
    .line 220
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 221
    .line 222
    const/16 v3, 0x1a

    .line 223
    .line 224
    if-lt v2, v3, :cond_1a

    .line 225
    .line 226
    if-nez v7, :cond_1a

    .line 227
    .line 228
    const/high16 v3, 0x3000000

    .line 229
    .line 230
    iput v3, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 231
    .line 232
    :cond_1a
    iget-object v1, v1, Lwf1;->h:Ljava/lang/Integer;

    .line 233
    .line 234
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 235
    .line 236
    .line 237
    move-result v1

    .line 238
    iget-object v3, v0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 239
    .line 240
    iget-object v4, v3, Lwf1;->i:Ljava/lang/String;

    .line 241
    .line 242
    if-eqz v4, :cond_1b

    .line 243
    .line 244
    iput-object v4, p1, Landroid/view/inputmethod/EditorInfo;->actionLabel:Ljava/lang/CharSequence;

    .line 245
    .line 246
    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->actionId:I

    .line 247
    .line 248
    :cond_1b
    iget v4, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 249
    .line 250
    or-int/2addr v1, v4

    .line 251
    iput v1, p1, Landroid/view/inputmethod/EditorInfo;->imeOptions:I

    .line 252
    .line 253
    iget-object v1, v3, Lwf1;->m:[Ljava/util/Locale;

    .line 254
    .line 255
    if-eqz v1, :cond_1c

    .line 256
    .line 257
    new-instance v1, Landroid/os/LocaleList;

    .line 258
    .line 259
    iget-object v3, v0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 260
    .line 261
    iget-object v3, v3, Lwf1;->m:[Ljava/util/Locale;

    .line 262
    .line 263
    invoke-direct {v1, v3}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    .line 264
    .line 265
    .line 266
    iput-object v1, p1, Landroid/view/inputmethod/EditorInfo;->hintLocales:Landroid/os/LocaleList;

    .line 267
    .line 268
    :cond_1c
    iget-object v1, v0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 269
    .line 270
    iget-object v1, v1, Lwf1;->k:[Ljava/lang/String;

    .line 271
    .line 272
    if-eqz v1, :cond_1f

    .line 273
    .line 274
    const/16 v3, 0x19

    .line 275
    .line 276
    if-lt v2, v3, :cond_1d

    .line 277
    .line 278
    invoke-static {p1, v1}, Lpy;->c(Landroid/view/inputmethod/EditorInfo;[Ljava/lang/String;)V

    .line 279
    .line 280
    .line 281
    goto :goto_7

    .line 282
    :cond_1d
    iget-object v3, p1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    .line 283
    .line 284
    if-nez v3, :cond_1e

    .line 285
    .line 286
    new-instance v3, Landroid/os/Bundle;

    .line 287
    .line 288
    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    .line 289
    .line 290
    .line 291
    iput-object v3, p1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    .line 292
    .line 293
    :cond_1e
    const-string v4, "androidx.core.view.inputmethod.EditorInfoCompat.CONTENT_MIME_TYPES"

    .line 294
    .line 295
    invoke-virtual {v3, v4, v1}, Landroid/os/BaseBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 296
    .line 297
    .line 298
    iget-object v3, p1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    .line 299
    .line 300
    const-string v4, "android.support.v13.view.inputmethod.EditorInfoCompat.CONTENT_MIME_TYPES"

    .line 301
    .line 302
    invoke-virtual {v3, v4, v1}, Landroid/os/BaseBundle;->putStringArray(Ljava/lang/String;[Ljava/lang/String;)V

    .line 303
    .line 304
    .line 305
    :cond_1f
    :goto_7
    const/16 v1, 0x22

    .line 306
    .line 307
    if-lt v2, v1, :cond_22

    .line 308
    .line 309
    const/16 v1, 0x23

    .line 310
    .line 311
    if-lt v2, v1, :cond_20

    .line 312
    .line 313
    invoke-static {p1}, Lqy;->a(Landroid/view/inputmethod/EditorInfo;)V

    .line 314
    .line 315
    .line 316
    :cond_20
    iget-object v1, p1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    .line 317
    .line 318
    if-nez v1, :cond_21

    .line 319
    .line 320
    new-instance v1, Landroid/os/Bundle;

    .line 321
    .line 322
    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 323
    .line 324
    .line 325
    iput-object v1, p1, Landroid/view/inputmethod/EditorInfo;->extras:Landroid/os/Bundle;

    .line 326
    .line 327
    :cond_21
    const-string v2, "androidx.core.view.inputmethod.EditorInfoCompat.STYLUS_HANDWRITING_ENABLED"

    .line 328
    .line 329
    invoke-virtual {v1, v2, v11}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 330
    .line 331
    .line 332
    :cond_22
    new-instance v1, Lih0;

    .line 333
    .line 334
    iget-object v2, v0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 335
    .line 336
    iget v3, v2, Lff;->V:I

    .line 337
    .line 338
    iget-object v4, v0, Lio/flutter/plugin/editing/b;->d:Ldk0;

    .line 339
    .line 340
    iget-object v6, v0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 341
    .line 342
    move-object v2, p0

    .line 343
    move-object v7, p1

    .line 344
    invoke-direct/range {v1 .. v7}, Lih0;-><init>(Lt60;ILdk0;Lo4;Ljn0;Landroid/view/inputmethod/EditorInfo;)V

    .line 345
    .line 346
    .line 347
    iget-object p0, v0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 348
    .line 349
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 350
    .line 351
    .line 352
    invoke-static {p0}, Landroid/text/Selection;->getSelectionStart(Ljava/lang/CharSequence;)I

    .line 353
    .line 354
    .line 355
    move-result p0

    .line 356
    iput p0, v7, Landroid/view/inputmethod/EditorInfo;->initialSelStart:I

    .line 357
    .line 358
    iget-object p0, v0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 359
    .line 360
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 361
    .line 362
    .line 363
    invoke-static {p0}, Landroid/text/Selection;->getSelectionEnd(Ljava/lang/CharSequence;)I

    .line 364
    .line 365
    .line 366
    move-result p0

    .line 367
    iput p0, v7, Landroid/view/inputmethod/EditorInfo;->initialSelEnd:I

    .line 368
    .line 369
    iput-object v1, v0, Lio/flutter/plugin/editing/b;->j:Lih0;

    .line 370
    .line 371
    return-object v1
.end method

.method public final onDetachedFromWindow()V
    .locals 5

    .line 1
    iget-object v0, p0, Lt60;->q0:Luh1;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eqz v0, :cond_1

    .line 5
    .line 6
    iget-object v2, p0, Lt60;->w0:Lp60;

    .line 7
    .line 8
    if-eqz v2, :cond_1

    .line 9
    .line 10
    iget-object v0, v0, Luh1;->V:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v0, Ldk0;

    .line 13
    .line 14
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Lao;

    .line 17
    .line 18
    iget-object v3, v0, Lao;->X:Ljava/lang/Object;

    .line 19
    .line 20
    check-cast v3, Ljava/util/LinkedHashMap;

    .line 21
    .line 22
    iget-object v0, v0, Lao;->W:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast v0, Ljava/util/concurrent/locks/ReentrantLock;

    .line 25
    .line 26
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    .line 27
    .line 28
    .line 29
    :try_start_0
    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object v4

    .line 33
    check-cast v4, Lsi0;

    .line 34
    .line 35
    if-eqz v4, :cond_0

    .line 36
    .line 37
    invoke-interface {v4, v1}, Lsi0;->b(Ljava/util/concurrent/CancellationException;)V

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :catchall_0
    move-exception p0

    .line 42
    goto :goto_1

    .line 43
    :cond_0
    :goto_0
    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    check-cast v2, Lsi0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 50
    .line 51
    .line 52
    goto :goto_2

    .line 53
    :goto_1
    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    .line 54
    .line 55
    .line 56
    throw p0

    .line 57
    :cond_1
    :goto_2
    iput-object v1, p0, Lt60;->w0:Lp60;

    .line 58
    .line 59
    iput-object v1, p0, Lt60;->q0:Luh1;

    .line 60
    .line 61
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 62
    .line 63
    .line 64
    return-void
.end method

.method public final onGenericMotionEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 1
    invoke-virtual {p0}, Lt60;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_4

    .line 6
    .line 7
    iget-object v1, p0, Lt60;->n0:Lo3;

    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 10
    .line 11
    .line 12
    move-result-object v8

    .line 13
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    const/4 v0, 0x2

    .line 17
    invoke-virtual {p1, v0}, Landroid/view/InputEvent;->isFromSource(I)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    const/4 v3, 0x7

    .line 26
    const/4 v9, 0x1

    .line 27
    if-eq v2, v3, :cond_1

    .line 28
    .line 29
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    const/16 v3, 0x8

    .line 34
    .line 35
    if-ne v2, v3, :cond_0

    .line 36
    .line 37
    goto :goto_0

    .line 38
    :cond_0
    const/4 v2, 0x0

    .line 39
    goto :goto_1

    .line 40
    :cond_1
    :goto_0
    move v2, v9

    .line 41
    :goto_1
    if-eqz v0, :cond_4

    .line 42
    .line 43
    if-nez v2, :cond_2

    .line 44
    .line 45
    goto :goto_2

    .line 46
    :cond_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 47
    .line 48
    .line 49
    move-result p0

    .line 50
    invoke-static {p0}, Lo3;->b(I)I

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 55
    .line 56
    .line 57
    move-result p0

    .line 58
    mul-int/lit16 p0, p0, 0x120

    .line 59
    .line 60
    invoke-static {p0}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 61
    .line 62
    .line 63
    move-result-object v7

    .line 64
    sget-object p0, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 65
    .line 66
    invoke-virtual {v7, p0}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 67
    .line 68
    .line 69
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    const/4 v5, 0x0

    .line 74
    sget-object v6, Lo3;->f:Landroid/graphics/Matrix;

    .line 75
    .line 76
    move-object v2, p1

    .line 77
    invoke-virtual/range {v1 .. v8}, Lo3;->a(Landroid/view/MotionEvent;IIILandroid/graphics/Matrix;Ljava/nio/ByteBuffer;Landroid/content/Context;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {v7}, Ljava/nio/Buffer;->position()I

    .line 81
    .line 82
    .line 83
    move-result p0

    .line 84
    rem-int/lit16 p0, p0, 0x120

    .line 85
    .line 86
    if-nez p0, :cond_3

    .line 87
    .line 88
    iget-object p0, v1, Lo3;->a:Lio/flutter/embedding/engine/renderer/e;

    .line 89
    .line 90
    invoke-virtual {v7}, Ljava/nio/Buffer;->position()I

    .line 91
    .line 92
    .line 93
    move-result p1

    .line 94
    iget-object p0, p0, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 95
    .line 96
    invoke-virtual {p0, v7, p1}, Lio/flutter/embedding/engine/FlutterJNI;->dispatchPointerDataPacket(Ljava/nio/ByteBuffer;I)V

    .line 97
    .line 98
    .line 99
    return v9

    .line 100
    :cond_3
    new-instance p0, Ljava/lang/AssertionError;

    .line 101
    .line 102
    const-string p1, "Packet position is not on field boundary."

    .line 103
    .line 104
    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 105
    .line 106
    .line 107
    throw p0

    .line 108
    :cond_4
    :goto_2
    move-object v2, p1

    .line 109
    invoke-super {p0, v2}, Landroid/view/View;->onGenericMotionEvent(Landroid/view/MotionEvent;)Z

    .line 110
    .line 111
    .line 112
    move-result p0

    .line 113
    return p0
.end method

.method public final onHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 1
    invoke-virtual {p0}, Lt60;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-super {p0, p1}, Landroid/view/View;->onHoverEvent(Landroid/view/MotionEvent;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0

    .line 12
    :cond_0
    iget-object p0, p0, Lt60;->o0:Lio/flutter/view/e;

    .line 13
    .line 14
    const/4 v0, 0x0

    .line 15
    invoke-virtual {p0, p1, v0}, Lio/flutter/view/e;->e(Landroid/view/MotionEvent;Z)Z

    .line 16
    .line 17
    .line 18
    move-result p0

    .line 19
    return p0
.end method

.method public final onMeasure(II)V
    .locals 1

    .line 1
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    iput v0, p0, Lt60;->x0:I

    .line 6
    .line 7
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    iput v0, p0, Lt60;->y0:I

    .line 12
    .line 13
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public final onProvideAutofillVirtualStructure(Landroid/view/ViewStructure;I)V
    .locals 13

    .line 1
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onProvideAutofillVirtualStructure(Landroid/view/ViewStructure;I)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lt60;->j0:Lio/flutter/plugin/editing/b;

    .line 5
    .line 6
    if-eqz p0, :cond_4

    .line 7
    .line 8
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 9
    .line 10
    const/16 v0, 0x1a

    .line 11
    .line 12
    if-lt p2, v0, :cond_4

    .line 13
    .line 14
    iget-object p2, p0, Lio/flutter/plugin/editing/b;->g:Landroid/util/SparseArray;

    .line 15
    .line 16
    if-eqz p2, :cond_4

    .line 17
    .line 18
    iget-object p2, p0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 19
    .line 20
    iget-object p2, p2, Lwf1;->j:Lx0;

    .line 21
    .line 22
    iget-object p2, p2, Lx0;->W:Ljava/lang/Object;

    .line 23
    .line 24
    check-cast p2, Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {p1}, Landroid/view/ViewStructure;->getAutofillId()Landroid/view/autofill/AutofillId;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    const/4 v1, 0x0

    .line 31
    move v2, v1

    .line 32
    :goto_0
    iget-object v3, p0, Lio/flutter/plugin/editing/b;->g:Landroid/util/SparseArray;

    .line 33
    .line 34
    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    if-ge v2, v3, :cond_4

    .line 39
    .line 40
    iget-object v3, p0, Lio/flutter/plugin/editing/b;->g:Landroid/util/SparseArray;

    .line 41
    .line 42
    invoke-virtual {v3, v2}, Landroid/util/SparseArray;->keyAt(I)I

    .line 43
    .line 44
    .line 45
    move-result v3

    .line 46
    iget-object v4, p0, Lio/flutter/plugin/editing/b;->g:Landroid/util/SparseArray;

    .line 47
    .line 48
    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    check-cast v4, Lwf1;

    .line 53
    .line 54
    iget-object v4, v4, Lwf1;->j:Lx0;

    .line 55
    .line 56
    if-nez v4, :cond_0

    .line 57
    .line 58
    goto :goto_1

    .line 59
    :cond_0
    const/4 v5, 0x1

    .line 60
    invoke-virtual {p1, v5}, Landroid/view/ViewStructure;->addChildCount(I)I

    .line 61
    .line 62
    .line 63
    invoke-virtual {p1, v2}, Landroid/view/ViewStructure;->newChild(I)Landroid/view/ViewStructure;

    .line 64
    .line 65
    .line 66
    move-result-object v6

    .line 67
    invoke-virtual {v6, v0, v3}, Landroid/view/ViewStructure;->setAutofillId(Landroid/view/autofill/AutofillId;I)V

    .line 68
    .line 69
    .line 70
    iget-object v7, v4, Lx0;->Y:Ljava/lang/Object;

    .line 71
    .line 72
    check-cast v7, [Ljava/lang/String;

    .line 73
    .line 74
    array-length v8, v7

    .line 75
    if-lez v8, :cond_1

    .line 76
    .line 77
    invoke-virtual {v6, v7}, Landroid/view/ViewStructure;->setAutofillHints([Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    :cond_1
    invoke-virtual {v6, v5}, Landroid/view/ViewStructure;->setAutofillType(I)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v6, v1}, Landroid/view/ViewStructure;->setVisibility(I)V

    .line 84
    .line 85
    .line 86
    iget-object v5, v4, Lx0;->X:Ljava/lang/Object;

    .line 87
    .line 88
    check-cast v5, Ljava/lang/String;

    .line 89
    .line 90
    if-eqz v5, :cond_2

    .line 91
    .line 92
    invoke-virtual {v6, v5}, Landroid/view/ViewStructure;->setHint(Ljava/lang/CharSequence;)V

    .line 93
    .line 94
    .line 95
    :cond_2
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    .line 96
    .line 97
    .line 98
    move-result v5

    .line 99
    if-ne v5, v3, :cond_3

    .line 100
    .line 101
    iget-object v3, p0, Lio/flutter/plugin/editing/b;->m:Landroid/graphics/Rect;

    .line 102
    .line 103
    if-eqz v3, :cond_3

    .line 104
    .line 105
    iget v7, v3, Landroid/graphics/Rect;->left:I

    .line 106
    .line 107
    iget v8, v3, Landroid/graphics/Rect;->top:I

    .line 108
    .line 109
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    .line 110
    .line 111
    .line 112
    move-result v11

    .line 113
    iget-object v3, p0, Lio/flutter/plugin/editing/b;->m:Landroid/graphics/Rect;

    .line 114
    .line 115
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    .line 116
    .line 117
    .line 118
    move-result v12

    .line 119
    const/4 v9, 0x0

    .line 120
    const/4 v10, 0x0

    .line 121
    invoke-virtual/range {v6 .. v12}, Landroid/view/ViewStructure;->setDimens(IIIIII)V

    .line 122
    .line 123
    .line 124
    iget-object v3, p0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 125
    .line 126
    invoke-static {v3}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    .line 127
    .line 128
    .line 129
    move-result-object v3

    .line 130
    invoke-virtual {v6, v3}, Landroid/view/ViewStructure;->setAutofillValue(Landroid/view/autofill/AutofillValue;)V

    .line 131
    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_3
    const/4 v11, 0x1

    .line 135
    const/4 v12, 0x1

    .line 136
    const/4 v7, 0x0

    .line 137
    const/4 v8, 0x0

    .line 138
    const/4 v9, 0x0

    .line 139
    const/4 v10, 0x0

    .line 140
    invoke-virtual/range {v6 .. v12}, Landroid/view/ViewStructure;->setDimens(IIIIII)V

    .line 141
    .line 142
    .line 143
    iget-object v3, v4, Lx0;->Z:Ljava/lang/Object;

    .line 144
    .line 145
    check-cast v3, Lzf1;

    .line 146
    .line 147
    iget-object v3, v3, Lzf1;->a:Ljava/lang/String;

    .line 148
    .line 149
    invoke-static {v3}, Landroid/view/autofill/AutofillValue;->forText(Ljava/lang/CharSequence;)Landroid/view/autofill/AutofillValue;

    .line 150
    .line 151
    .line 152
    move-result-object v3

    .line 153
    invoke-virtual {v6, v3}, Landroid/view/ViewStructure;->setAutofillValue(Landroid/view/autofill/AutofillValue;)V

    .line 154
    .line 155
    .line 156
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 157
    .line 158
    goto :goto_0

    .line 159
    :cond_4
    return-void
.end method

.method public final onSizeChanged(IIII)V
    .locals 3

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 2
    .line 3
    .line 4
    iget-object p3, p0, Lt60;->r0:Lz50;

    .line 5
    .line 6
    iput p1, p3, Lz50;->b:I

    .line 7
    .line 8
    iput p2, p3, Lz50;->c:I

    .line 9
    .line 10
    iget-boolean p4, p0, Lt60;->V:Z

    .line 11
    .line 12
    const/16 v0, 0x2000

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    if-eqz p4, :cond_0

    .line 16
    .line 17
    iget v2, p0, Lt60;->y0:I

    .line 18
    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    iput v1, p3, Lz50;->f:I

    .line 22
    .line 23
    iput v0, p3, Lz50;->g:I

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    iput p2, p3, Lz50;->f:I

    .line 27
    .line 28
    iput p2, p3, Lz50;->g:I

    .line 29
    .line 30
    :goto_0
    if-eqz p4, :cond_1

    .line 31
    .line 32
    iget p2, p0, Lt60;->x0:I

    .line 33
    .line 34
    if-nez p2, :cond_1

    .line 35
    .line 36
    iput v1, p3, Lz50;->d:I

    .line 37
    .line 38
    iput v0, p3, Lz50;->e:I

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_1
    iput p1, p3, Lz50;->d:I

    .line 42
    .line 43
    iput p1, p3, Lz50;->e:I

    .line 44
    .line 45
    :goto_1
    invoke-virtual {p0}, Lt60;->e()V

    .line 46
    .line 47
    .line 48
    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 12

    .line 1
    invoke-virtual {p0}, Lt60;->c()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0

    .line 12
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/View;->requestUnbufferedDispatch(Landroid/view/MotionEvent;)V

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lt60;->n0:Lo3;

    .line 16
    .line 17
    sget-object v5, Lo3;->f:Landroid/graphics/Matrix;

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 23
    .line 24
    .line 25
    move-result p0

    .line 26
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    invoke-static {v1}, Lo3;->b(I)I

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    const/4 v8, 0x1

    .line 35
    const/4 v1, 0x5

    .line 36
    const/4 v2, 0x0

    .line 37
    if-eqz p0, :cond_2

    .line 38
    .line 39
    if-ne p0, v1, :cond_1

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_1
    move v4, v2

    .line 43
    goto :goto_1

    .line 44
    :cond_2
    :goto_0
    move v4, v8

    .line 45
    :goto_1
    if-nez v4, :cond_4

    .line 46
    .line 47
    if-eq p0, v8, :cond_3

    .line 48
    .line 49
    const/4 v6, 0x6

    .line 50
    if-ne p0, v6, :cond_4

    .line 51
    .line 52
    :cond_3
    move p0, v8

    .line 53
    goto :goto_2

    .line 54
    :cond_4
    move p0, v2

    .line 55
    :goto_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 56
    .line 57
    .line 58
    move-result v6

    .line 59
    invoke-virtual {p1, v6}, Landroid/view/MotionEvent;->getToolType(I)I

    .line 60
    .line 61
    .line 62
    move-result v6

    .line 63
    const/4 v9, 0x2

    .line 64
    if-eq v6, v8, :cond_8

    .line 65
    .line 66
    if-eq v6, v9, :cond_7

    .line 67
    .line 68
    const/4 v7, 0x3

    .line 69
    if-eq v6, v7, :cond_6

    .line 70
    .line 71
    const/4 v10, 0x4

    .line 72
    if-eq v6, v10, :cond_5

    .line 73
    .line 74
    goto :goto_3

    .line 75
    :cond_5
    move v1, v7

    .line 76
    goto :goto_3

    .line 77
    :cond_6
    move v1, v8

    .line 78
    goto :goto_3

    .line 79
    :cond_7
    move v1, v9

    .line 80
    goto :goto_3

    .line 81
    :cond_8
    move v1, v2

    .line 82
    :goto_3
    if-eqz p0, :cond_9

    .line 83
    .line 84
    if-nez v1, :cond_9

    .line 85
    .line 86
    move v10, v8

    .line 87
    goto :goto_4

    .line 88
    :cond_9
    move v10, v2

    .line 89
    :goto_4
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    .line 90
    .line 91
    .line 92
    move-result v11

    .line 93
    add-int v1, v11, v10

    .line 94
    .line 95
    mul-int/lit16 v1, v1, 0x120

    .line 96
    .line 97
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    .line 98
    .line 99
    .line 100
    move-result-object v6

    .line 101
    sget-object v1, Ljava/nio/ByteOrder;->LITTLE_ENDIAN:Ljava/nio/ByteOrder;

    .line 102
    .line 103
    invoke-virtual {v6, v1}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    .line 104
    .line 105
    .line 106
    if-eqz v4, :cond_a

    .line 107
    .line 108
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 109
    .line 110
    .line 111
    move-result v2

    .line 112
    const/4 v4, 0x0

    .line 113
    const/4 v7, 0x0

    .line 114
    move-object v1, p1

    .line 115
    invoke-virtual/range {v0 .. v7}, Lo3;->a(Landroid/view/MotionEvent;IIILandroid/graphics/Matrix;Ljava/nio/ByteBuffer;Landroid/content/Context;)V

    .line 116
    .line 117
    .line 118
    goto :goto_7

    .line 119
    :cond_a
    move-object v1, p1

    .line 120
    move p1, v3

    .line 121
    if-eqz p0, :cond_d

    .line 122
    .line 123
    :goto_5
    if-ge v2, v11, :cond_c

    .line 124
    .line 125
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 126
    .line 127
    .line 128
    move-result p0

    .line 129
    if-eq v2, p0, :cond_b

    .line 130
    .line 131
    invoke-virtual {v1, v2}, Landroid/view/MotionEvent;->getToolType(I)I

    .line 132
    .line 133
    .line 134
    move-result p0

    .line 135
    if-ne p0, v8, :cond_b

    .line 136
    .line 137
    const/4 v4, 0x1

    .line 138
    const/4 v7, 0x0

    .line 139
    const/4 v3, 0x5

    .line 140
    invoke-virtual/range {v0 .. v7}, Lo3;->a(Landroid/view/MotionEvent;IIILandroid/graphics/Matrix;Ljava/nio/ByteBuffer;Landroid/content/Context;)V

    .line 141
    .line 142
    .line 143
    :cond_b
    add-int/lit8 v2, v2, 0x1

    .line 144
    .line 145
    goto :goto_5

    .line 146
    :cond_c
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 147
    .line 148
    .line 149
    move-result v2

    .line 150
    const/4 v4, 0x0

    .line 151
    const/4 v7, 0x0

    .line 152
    move v3, p1

    .line 153
    invoke-virtual/range {v0 .. v7}, Lo3;->a(Landroid/view/MotionEvent;IIILandroid/graphics/Matrix;Ljava/nio/ByteBuffer;Landroid/content/Context;)V

    .line 154
    .line 155
    .line 156
    if-eqz v10, :cond_e

    .line 157
    .line 158
    invoke-virtual {v1}, Landroid/view/MotionEvent;->getActionIndex()I

    .line 159
    .line 160
    .line 161
    move-result v2

    .line 162
    const/4 v4, 0x0

    .line 163
    const/4 v7, 0x0

    .line 164
    const/4 v3, 0x2

    .line 165
    invoke-virtual/range {v0 .. v7}, Lo3;->a(Landroid/view/MotionEvent;IIILandroid/graphics/Matrix;Ljava/nio/ByteBuffer;Landroid/content/Context;)V

    .line 166
    .line 167
    .line 168
    goto :goto_7

    .line 169
    :cond_d
    move v3, p1

    .line 170
    :goto_6
    if-ge v2, v11, :cond_e

    .line 171
    .line 172
    shl-int/lit8 p0, v11, 0x8

    .line 173
    .line 174
    or-int/lit8 v4, p0, 0x2

    .line 175
    .line 176
    const/4 v7, 0x0

    .line 177
    invoke-virtual/range {v0 .. v7}, Lo3;->a(Landroid/view/MotionEvent;IIILandroid/graphics/Matrix;Ljava/nio/ByteBuffer;Landroid/content/Context;)V

    .line 178
    .line 179
    .line 180
    add-int/lit8 v2, v2, 0x1

    .line 181
    .line 182
    goto :goto_6

    .line 183
    :cond_e
    :goto_7
    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    .line 184
    .line 185
    .line 186
    move-result p0

    .line 187
    rem-int/lit16 p0, p0, 0x120

    .line 188
    .line 189
    if-nez p0, :cond_f

    .line 190
    .line 191
    iget-object p0, v0, Lo3;->a:Lio/flutter/embedding/engine/renderer/e;

    .line 192
    .line 193
    invoke-virtual {v6}, Ljava/nio/Buffer;->position()I

    .line 194
    .line 195
    .line 196
    move-result p1

    .line 197
    iget-object p0, p0, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 198
    .line 199
    invoke-virtual {p0, v6, p1}, Lio/flutter/embedding/engine/FlutterJNI;->dispatchPointerDataPacket(Ljava/nio/ByteBuffer;I)V

    .line 200
    .line 201
    .line 202
    return v8

    .line 203
    :cond_f
    new-instance p0, Ljava/lang/AssertionError;

    .line 204
    .line 205
    const-string p1, "Packet position is not on field boundary"

    .line 206
    .line 207
    invoke-direct {p0, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    .line 208
    .line 209
    .line 210
    throw p0
.end method

.method public setDelegate(Lu60;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lt60;->z0:Lu60;

    .line 2
    .line 3
    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 2
    .line 3
    .line 4
    iget-object p0, p0, Lt60;->c0:Ly01;

    .line 5
    .line 6
    instance-of v0, p0, Lj60;

    .line 7
    .line 8
    if-eqz v0, :cond_0

    .line 9
    .line 10
    check-cast p0, Lj60;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method

.method public setWindowInfoListenerDisplayFeatures(Ltn1;)V
    .locals 6

    .line 1
    sget-object v0, Lv21;->a0:Lv21;

    .line 2
    .line 3
    iget-object p1, p1, Ltn1;->a:Ljava/util/List;

    .line 4
    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_6

    .line 19
    .line 20
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    check-cast v2, Lge0;

    .line 25
    .line 26
    iget-object v3, v2, Lge0;->a:Lx9;

    .line 27
    .line 28
    invoke-virtual {v3}, Lx9;->a()Landroid/graphics/Rect;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    instance-of v3, v2, Lge0;

    .line 36
    .line 37
    if-eqz v3, :cond_5

    .line 38
    .line 39
    iget-object v3, v2, Lge0;->a:Lx9;

    .line 40
    .line 41
    iget v4, v3, Lx9;->c:I

    .line 42
    .line 43
    iget v5, v3, Lx9;->a:I

    .line 44
    .line 45
    sub-int/2addr v4, v5

    .line 46
    if-eqz v4, :cond_1

    .line 47
    .line 48
    iget v4, v3, Lx9;->d:I

    .line 49
    .line 50
    iget v5, v3, Lx9;->b:I

    .line 51
    .line 52
    sub-int/2addr v4, v5

    .line 53
    if-nez v4, :cond_0

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_0
    move-object v4, v0

    .line 57
    goto :goto_2

    .line 58
    :cond_1
    :goto_1
    sget-object v4, Lv21;->Z:Lv21;

    .line 59
    .line 60
    :goto_2
    if-ne v4, v0, :cond_2

    .line 61
    .line 62
    sget-object v4, Lv50;->HINGE:Lv50;

    .line 63
    .line 64
    goto :goto_3

    .line 65
    :cond_2
    sget-object v4, Lv50;->FOLD:Lv50;

    .line 66
    .line 67
    :goto_3
    iget-object v2, v2, Lge0;->c:Lz60;

    .line 68
    .line 69
    sget-object v5, Lz60;->c:Lz60;

    .line 70
    .line 71
    if-ne v2, v5, :cond_3

    .line 72
    .line 73
    sget-object v2, Lu50;->POSTURE_FLAT:Lu50;

    .line 74
    .line 75
    goto :goto_4

    .line 76
    :cond_3
    sget-object v5, Lz60;->d:Lz60;

    .line 77
    .line 78
    if-ne v2, v5, :cond_4

    .line 79
    .line 80
    sget-object v2, Lu50;->POSTURE_HALF_OPENED:Lu50;

    .line 81
    .line 82
    goto :goto_4

    .line 83
    :cond_4
    sget-object v2, Lu50;->UNKNOWN:Lu50;

    .line 84
    .line 85
    :goto_4
    new-instance v5, Lt50;

    .line 86
    .line 87
    invoke-virtual {v3}, Lx9;->a()Landroid/graphics/Rect;

    .line 88
    .line 89
    .line 90
    move-result-object v3

    .line 91
    invoke-direct {v5, v3, v4, v2}, Lt50;-><init>(Landroid/graphics/Rect;Lv50;Lu50;)V

    .line 92
    .line 93
    .line 94
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    goto :goto_0

    .line 98
    :cond_5
    new-instance v3, Lt50;

    .line 99
    .line 100
    iget-object v2, v2, Lge0;->a:Lx9;

    .line 101
    .line 102
    invoke-virtual {v2}, Lx9;->a()Landroid/graphics/Rect;

    .line 103
    .line 104
    .line 105
    move-result-object v2

    .line 106
    sget-object v4, Lv50;->UNKNOWN:Lv50;

    .line 107
    .line 108
    sget-object v5, Lu50;->UNKNOWN:Lu50;

    .line 109
    .line 110
    invoke-direct {v3, v2, v4, v5}, Lt50;-><init>(Landroid/graphics/Rect;Lv50;Lu50;)V

    .line 111
    .line 112
    .line 113
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    goto :goto_0

    .line 117
    :cond_6
    iget-object p1, p0, Lt60;->r0:Lz50;

    .line 118
    .line 119
    iget-object p1, p1, Lz50;->y:Ljava/util/ArrayList;

    .line 120
    .line 121
    invoke-virtual {p1}, Ljava/util/ArrayList;->clear()V

    .line 122
    .line 123
    .line 124
    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 125
    .line 126
    .line 127
    invoke-virtual {p0}, Lt60;->e()V

    .line 128
    .line 129
    .line 130
    return-void
.end method
