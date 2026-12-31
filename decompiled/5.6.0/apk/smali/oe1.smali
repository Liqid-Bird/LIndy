.class public final Loe1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lne1;
.implements Lm50;
.implements Lv01;


# instance fields
.field public V:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Loe1;->V:Ljava/lang/Object;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public a(ILwf1;)V
    .locals 3

    .line 1
    iget-object p0, p0, Loe1;->V:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lio/flutter/plugin/editing/b;

    .line 4
    .line 5
    invoke-virtual {p0}, Lio/flutter/plugin/editing/b;->c()V

    .line 6
    .line 7
    .line 8
    iput-object p2, p0, Lio/flutter/plugin/editing/b;->f:Lwf1;

    .line 9
    .line 10
    new-instance v0, Lff;

    .line 11
    .line 12
    sget-object v1, Lcg1;->FRAMEWORK_CLIENT:Lcg1;

    .line 13
    .line 14
    invoke-direct {v0, p1, v1}, Lff;-><init>(ILjava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 18
    .line 19
    iget-object p1, p0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 20
    .line 21
    invoke-virtual {p1, p0}, Ljn0;->e(Lin0;)V

    .line 22
    .line 23
    .line 24
    new-instance p1, Ljn0;

    .line 25
    .line 26
    iget-object v0, p2, Lwf1;->j:Lx0;

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    if-eqz v0, :cond_0

    .line 30
    .line 31
    iget-object v0, v0, Lx0;->Z:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast v0, Lzf1;

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    move-object v0, v1

    .line 37
    :goto_0
    iget-object v2, p0, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 38
    .line 39
    invoke-direct {p1, v0, v2}, Ljn0;-><init>(Lzf1;Landroid/view/View;)V

    .line 40
    .line 41
    .line 42
    iput-object p1, p0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 43
    .line 44
    invoke-virtual {p0, p2}, Lio/flutter/plugin/editing/b;->d(Lwf1;)V

    .line 45
    .line 46
    .line 47
    const/4 p1, 0x1

    .line 48
    iput-boolean p1, p0, Lio/flutter/plugin/editing/b;->i:Z

    .line 49
    .line 50
    iget-object p1, p0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 51
    .line 52
    iget-object p1, p1, Lff;->W:Ljava/lang/Object;

    .line 53
    .line 54
    check-cast p1, Lcg1;

    .line 55
    .line 56
    sget-object p2, Lcg1;->VIRTUAL_DISPLAY_PLATFORM_VIEW:Lcg1;

    .line 57
    .line 58
    if-ne p1, p2, :cond_1

    .line 59
    .line 60
    const/4 p1, 0x0

    .line 61
    iput-boolean p1, p0, Lio/flutter/plugin/editing/b;->p:Z

    .line 62
    .line 63
    :cond_1
    iput-object v1, p0, Lio/flutter/plugin/editing/b;->m:Landroid/graphics/Rect;

    .line 64
    .line 65
    iget-object p1, p0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 66
    .line 67
    invoke-virtual {p1, p0}, Ljn0;->a(Lin0;)V

    .line 68
    .line 69
    .line 70
    return-void
.end method

.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4

    .line 1
    check-cast p2, Lmf1;

    .line 2
    .line 3
    iget-object p0, p0, Loe1;->V:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lll;

    .line 6
    .line 7
    check-cast p1, Lue0;

    .line 8
    .line 9
    new-instance v0, Luh0;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-direct {v0, p2, v1}, Luh0;-><init>(Lmf1;I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->p()Landroid/os/IInterface;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Loe0;

    .line 20
    .line 21
    new-instance p2, Len;

    .line 22
    .line 23
    const/4 v2, -0x1

    .line 24
    const/4 v3, 0x1

    .line 25
    invoke-direct {p2, v2, v2, v1, v3}, Len;-><init>(IIIZ)V

    .line 26
    .line 27
    .line 28
    new-instance v2, Ly3;

    .line 29
    .line 30
    invoke-direct {v2, p2, v1}, Ly3;-><init>(Len;Z)V

    .line 31
    .line 32
    .line 33
    iput-boolean v1, v2, Ly3;->X:Z

    .line 34
    .line 35
    check-cast p1, Lme0;

    .line 36
    .line 37
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    .line 38
    .line 39
    .line 40
    move-result-object p2

    .line 41
    const-string v1, "com.google.android.gms.identitycredentials.internal.IIdentityCredentialService"

    .line 42
    .line 43
    invoke-virtual {p2, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    sget v1, Lbw1;->a:I

    .line 47
    .line 48
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 49
    .line 50
    .line 51
    invoke-static {p2, p0}, Lbw1;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 52
    .line 53
    .line 54
    invoke-static {p2, v2}, Lbw1;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 55
    .line 56
    .line 57
    const/16 p0, 0x9

    .line 58
    .line 59
    invoke-virtual {p1, p0, p2}, Lme0;->a(ILandroid/os/Parcel;)V

    .line 60
    .line 61
    .line 62
    return-void
.end method

.method public b(DD[D)V
    .locals 18

    .line 1
    move-wide/from16 v0, p1

    .line 2
    .line 3
    move-wide/from16 v2, p3

    .line 4
    .line 5
    move-object/from16 v4, p0

    .line 6
    .line 7
    move-object/from16 v5, p5

    .line 8
    .line 9
    iget-object v4, v4, Loe1;->V:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v4, Lio/flutter/plugin/editing/b;

    .line 12
    .line 13
    const/4 v6, 0x4

    .line 14
    new-array v6, v6, [D

    .line 15
    .line 16
    const/4 v7, 0x3

    .line 17
    aget-wide v8, v5, v7

    .line 18
    .line 19
    const-wide/16 v10, 0x0

    .line 20
    .line 21
    cmpl-double v8, v8, v10

    .line 22
    .line 23
    const/16 v9, 0xf

    .line 24
    .line 25
    const/4 v12, 0x0

    .line 26
    const/4 v13, 0x1

    .line 27
    if-nez v8, :cond_0

    .line 28
    .line 29
    const/4 v8, 0x7

    .line 30
    aget-wide v14, v5, v8

    .line 31
    .line 32
    cmpl-double v8, v14, v10

    .line 33
    .line 34
    if-nez v8, :cond_0

    .line 35
    .line 36
    aget-wide v14, v5, v9

    .line 37
    .line 38
    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    .line 39
    .line 40
    cmpl-double v8, v14, v16

    .line 41
    .line 42
    if-nez v8, :cond_0

    .line 43
    .line 44
    move v8, v13

    .line 45
    goto :goto_0

    .line 46
    :cond_0
    move v8, v12

    .line 47
    :goto_0
    const/16 v14, 0xc

    .line 48
    .line 49
    aget-wide v14, v5, v14

    .line 50
    .line 51
    aget-wide v16, v5, v9

    .line 52
    .line 53
    div-double v14, v14, v16

    .line 54
    .line 55
    aput-wide v14, v6, v13

    .line 56
    .line 57
    aput-wide v14, v6, v12

    .line 58
    .line 59
    const/16 v9, 0xd

    .line 60
    .line 61
    aget-wide v14, v5, v9

    .line 62
    .line 63
    div-double v14, v14, v16

    .line 64
    .line 65
    aput-wide v14, v6, v7

    .line 66
    .line 67
    const/4 v9, 0x2

    .line 68
    aput-wide v14, v6, v9

    .line 69
    .line 70
    new-instance v14, Ld3;

    .line 71
    .line 72
    invoke-direct {v14, v8, v5, v6}, Ld3;-><init>(Z[D[D)V

    .line 73
    .line 74
    .line 75
    invoke-virtual {v14, v0, v1, v10, v11}, Ld3;->f(DD)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v14, v0, v1, v2, v3}, Ld3;->f(DD)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v14, v10, v11, v2, v3}, Ld3;->f(DD)V

    .line 82
    .line 83
    .line 84
    iget-object v0, v4, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 85
    .line 86
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 95
    .line 96
    .line 97
    move-result-object v0

    .line 98
    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 99
    .line 100
    new-instance v1, Landroid/graphics/Rect;

    .line 101
    .line 102
    aget-wide v2, v6, v12

    .line 103
    .line 104
    float-to-double v10, v0

    .line 105
    mul-double/2addr v2, v10

    .line 106
    double-to-int v0, v2

    .line 107
    aget-wide v2, v6, v9

    .line 108
    .line 109
    mul-double/2addr v2, v10

    .line 110
    double-to-int v2, v2

    .line 111
    aget-wide v8, v6, v13

    .line 112
    .line 113
    mul-double/2addr v8, v10

    .line 114
    invoke-static {v8, v9}, Ljava/lang/Math;->ceil(D)D

    .line 115
    .line 116
    .line 117
    move-result-wide v8

    .line 118
    double-to-int v3, v8

    .line 119
    aget-wide v5, v6, v7

    .line 120
    .line 121
    mul-double/2addr v5, v10

    .line 122
    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    .line 123
    .line 124
    .line 125
    move-result-wide v5

    .line 126
    double-to-int v5, v5

    .line 127
    invoke-direct {v1, v0, v2, v3, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 128
    .line 129
    .line 130
    iput-object v1, v4, Lio/flutter/plugin/editing/b;->m:Landroid/graphics/Rect;

    .line 131
    .line 132
    return-void
.end method

.method public c()V
    .locals 1

    .line 1
    iget-object p0, p0, Loe1;->V:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lpe1;

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    iput-object v0, p0, Lpe1;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 7
    .line 8
    return-void
.end method

.method public d()V
    .locals 0

    .line 1
    return-void
.end method

.method public e(Lzf1;)V
    .locals 11

    .line 1
    iget-object p0, p0, Loe1;->V:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lio/flutter/plugin/editing/b;

    .line 4
    .line 5
    iget-object v0, p0, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 6
    .line 7
    iget-boolean v1, p0, Lio/flutter/plugin/editing/b;->i:Z

    .line 8
    .line 9
    const/4 v2, 0x0

    .line 10
    if-nez v1, :cond_3

    .line 11
    .line 12
    iget-object v1, p0, Lio/flutter/plugin/editing/b;->o:Lzf1;

    .line 13
    .line 14
    if-eqz v1, :cond_3

    .line 15
    .line 16
    iget v3, v1, Lzf1;->d:I

    .line 17
    .line 18
    if-ltz v3, :cond_3

    .line 19
    .line 20
    iget v4, v1, Lzf1;->e:I

    .line 21
    .line 22
    if-le v4, v3, :cond_3

    .line 23
    .line 24
    sub-int/2addr v4, v3

    .line 25
    iget v5, p1, Lzf1;->e:I

    .line 26
    .line 27
    iget v6, p1, Lzf1;->d:I

    .line 28
    .line 29
    sub-int/2addr v5, v6

    .line 30
    const/4 v7, 0x1

    .line 31
    if-eq v4, v5, :cond_0

    .line 32
    .line 33
    goto :goto_1

    .line 34
    :cond_0
    move v5, v2

    .line 35
    :goto_0
    if-ge v5, v4, :cond_2

    .line 36
    .line 37
    iget-object v8, v1, Lzf1;->a:Ljava/lang/String;

    .line 38
    .line 39
    add-int v9, v5, v3

    .line 40
    .line 41
    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    .line 42
    .line 43
    .line 44
    move-result v8

    .line 45
    iget-object v9, p1, Lzf1;->a:Ljava/lang/String;

    .line 46
    .line 47
    add-int v10, v5, v6

    .line 48
    .line 49
    invoke-virtual {v9, v10}, Ljava/lang/String;->charAt(I)C

    .line 50
    .line 51
    .line 52
    move-result v9

    .line 53
    if-eq v8, v9, :cond_1

    .line 54
    .line 55
    goto :goto_1

    .line 56
    :cond_1
    add-int/lit8 v5, v5, 0x1

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_2
    move v7, v2

    .line 60
    :goto_1
    iput-boolean v7, p0, Lio/flutter/plugin/editing/b;->i:Z

    .line 61
    .line 62
    :cond_3
    iput-object p1, p0, Lio/flutter/plugin/editing/b;->o:Lzf1;

    .line 63
    .line 64
    iget-object v1, p0, Lio/flutter/plugin/editing/b;->h:Ljn0;

    .line 65
    .line 66
    invoke-virtual {v1, p1}, Ljn0;->f(Lzf1;)V

    .line 67
    .line 68
    .line 69
    iget-boolean p1, p0, Lio/flutter/plugin/editing/b;->i:Z

    .line 70
    .line 71
    if-eqz p1, :cond_4

    .line 72
    .line 73
    iget-object p1, p0, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 74
    .line 75
    invoke-virtual {p1, v0}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 76
    .line 77
    .line 78
    iput-boolean v2, p0, Lio/flutter/plugin/editing/b;->i:Z

    .line 79
    .line 80
    :cond_4
    return-void
.end method

.method public f(Lio/flutter/embedding/engine/renderer/e;)V
    .locals 0

    .line 1
    iget-object p0, p0, Loe1;->V:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lpe1;

    .line 4
    .line 5
    iput-object p1, p0, Lpe1;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 6
    .line 7
    return-void
.end method

.method public g(IZ)V
    .locals 2

    .line 1
    iget-object p0, p0, Loe1;->V:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Lio/flutter/plugin/editing/b;

    .line 4
    .line 5
    iget-object v0, p0, Lio/flutter/plugin/editing/b;->a:Landroid/view/View;

    .line 6
    .line 7
    if-eqz p2, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 10
    .line 11
    .line 12
    new-instance p2, Lff;

    .line 13
    .line 14
    sget-object v1, Lcg1;->VIRTUAL_DISPLAY_PLATFORM_VIEW:Lcg1;

    .line 15
    .line 16
    invoke-direct {p2, p1, v1}, Lff;-><init>(ILjava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    iput-object p2, p0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 20
    .line 21
    iget-object p1, p0, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 22
    .line 23
    invoke-virtual {p1, v0}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 24
    .line 25
    .line 26
    const/4 p1, 0x0

    .line 27
    iput-boolean p1, p0, Lio/flutter/plugin/editing/b;->i:Z

    .line 28
    .line 29
    return-void

    .line 30
    :cond_0
    new-instance p2, Lff;

    .line 31
    .line 32
    sget-object v0, Lcg1;->PHYSICAL_DISPLAY_PLATFORM_VIEW:Lcg1;

    .line 33
    .line 34
    invoke-direct {p2, p1, v0}, Lff;-><init>(ILjava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    iput-object p2, p0, Lio/flutter/plugin/editing/b;->e:Lff;

    .line 38
    .line 39
    const/4 p1, 0x0

    .line 40
    iput-object p1, p0, Lio/flutter/plugin/editing/b;->j:Lih0;

    .line 41
    .line 42
    return-void
.end method
