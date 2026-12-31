.class public final Lbr0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final z:Lxq0;


# instance fields
.field public final a:Lm40;

.field public final b:Lio/flutter/embedding/engine/renderer/e;

.field public final c:Ler0;

.field public final d:Ldr0;

.field public final e:Liw;

.field public final f:Ll90;

.field public final g:Lz90;

.field public h:Lpx0;

.field public i:Lml0;

.field public j:Ljx0;

.field public k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

.field public l:Lcom/google/mlkit/vision/barcode/BarcodeScanner;

.field public m:Ljava/util/List;

.field public n:Z

.field public o:Laf0;

.field public p:Ljava/util/concurrent/ExecutorService;

.field public q:Lv6;

.field public r:Ldr0;

.field public s:Ljava/util/List;

.field public t:Z

.field public u:Ldw;

.field public v:J

.field public w:Z

.field public x:Z

.field public final y:Lep;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lxq0;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lbr0;->z:Lxq0;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(Lm40;Lio/flutter/embedding/engine/renderer/e;Ler0;Ldr0;Liw;)V
    .locals 8

    .line 1
    new-instance v0, Lvc0;

    .line 2
    .line 3
    const/4 v6, 0x0

    .line 4
    const/4 v7, 0x3

    .line 5
    const/4 v1, 0x1

    .line 6
    sget-object v2, Lbr0;->z:Lxq0;

    .line 7
    .line 8
    const-class v3, Lxq0;

    .line 9
    .line 10
    const-string v4, "defaultBarcodeScannerFactory"

    .line 11
    .line 12
    const-string v5, "defaultBarcodeScannerFactory(Lcom/google/mlkit/vision/barcode/BarcodeScannerOptions;)Lcom/google/mlkit/vision/barcode/BarcodeScanner;"

    .line 13
    .line 14
    invoke-direct/range {v0 .. v7}, Lvc0;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    .line 15
    .line 16
    .line 17
    sget-object v1, Lwq0;->V:Lwq0;

    .line 18
    .line 19
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    .line 24
    .line 25
    iput-object p1, p0, Lbr0;->a:Lm40;

    .line 26
    .line 27
    iput-object p2, p0, Lbr0;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 28
    .line 29
    iput-object p3, p0, Lbr0;->c:Ler0;

    .line 30
    .line 31
    iput-object p4, p0, Lbr0;->d:Ldr0;

    .line 32
    .line 33
    iput-object p5, p0, Lbr0;->e:Liw;

    .line 34
    .line 35
    iput-object v0, p0, Lbr0;->f:Ll90;

    .line 36
    .line 37
    iput-object v1, p0, Lbr0;->g:Lz90;

    .line 38
    .line 39
    :try_start_0
    new-instance p1, Lze;

    .line 40
    .line 41
    invoke-direct {p1}, Lze;-><init>()V

    .line 42
    .line 43
    .line 44
    new-instance p2, Ld50;

    .line 45
    .line 46
    const/4 p3, 0x3

    .line 47
    invoke-direct {p2, p3}, Ld50;-><init>(I)V

    .line 48
    .line 49
    .line 50
    iget-object p3, p2, Ld50;->W:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast p3, Lzr0;

    .line 53
    .line 54
    sget-object p4, Lbj;->W:Lf7;

    .line 55
    .line 56
    invoke-virtual {p3, p4, p1}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 57
    .line 58
    .line 59
    new-instance p1, Loc;

    .line 60
    .line 61
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 62
    .line 63
    .line 64
    sget-object p4, Lbj;->X:Lf7;

    .line 65
    .line 66
    invoke-virtual {p3, p4, p1}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 67
    .line 68
    .line 69
    new-instance p1, Lpc;

    .line 70
    .line 71
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 72
    .line 73
    .line 74
    sget-object p4, Lbj;->Y:Lf7;

    .line 75
    .line 76
    invoke-virtual {p3, p4, p1}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 77
    .line 78
    .line 79
    sget-object p1, Lbj;->g0:Lf7;

    .line 80
    .line 81
    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 82
    .line 83
    invoke-virtual {p3, p1, p4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 84
    .line 85
    .line 86
    invoke-virtual {p2}, Ld50;->k()Lbj;

    .line 87
    .line 88
    .line 89
    move-result-object p1

    .line 90
    new-instance p2, Ld50;

    .line 91
    .line 92
    invoke-static {p1}, Lzr0;->q(Lio;)Lzr0;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    invoke-direct {p2, p1}, Ld50;-><init>(Lzr0;)V

    .line 97
    .line 98
    .line 99
    sget-object p3, Lbj;->b0:Lf7;

    .line 100
    .line 101
    const/4 p4, 0x6

    .line 102
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 103
    .line 104
    .line 105
    move-result-object p4

    .line 106
    invoke-virtual {p1, p3, p4}, Lzr0;->t(Lf7;Ljava/lang/Object;)V

    .line 107
    .line 108
    .line 109
    sget-object p1, Lpx0;->b:Lpx0;

    .line 110
    .line 111
    invoke-virtual {p2}, Ld50;->k()Lbj;

    .line 112
    .line 113
    .line 114
    move-result-object p1

    .line 115
    const-string p2, "CX:configureInstance"

    .line 116
    .line 117
    invoke-static {p2}, Lph2;->c(Ljava/lang/String;)Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object p2

    .line 121
    invoke-static {p2}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 122
    .line 123
    .line 124
    :try_start_1
    sget-object p2, Lpx0;->b:Lpx0;

    .line 125
    .line 126
    iget-object p2, p2, Lpx0;->a:Lol0;

    .line 127
    .line 128
    invoke-virtual {p2, p1}, Lol0;->b(Lbj;)V

    .line 129
    .line 130
    .line 131
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 132
    .line 133
    :try_start_2
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 134
    .line 135
    .line 136
    goto :goto_0

    .line 137
    :catchall_0
    move-exception v0

    .line 138
    move-object p1, v0

    .line 139
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 140
    .line 141
    .line 142
    throw p1
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0

    .line 143
    :catch_0
    :goto_0
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 144
    .line 145
    .line 146
    move-result-object p1

    .line 147
    iput-object p1, p0, Lbr0;->p:Ljava/util/concurrent/ExecutorService;

    .line 148
    .line 149
    sget-object p1, Ldw;->NO_DUPLICATES:Ldw;

    .line 150
    .line 151
    iput-object p1, p0, Lbr0;->u:Ldw;

    .line 152
    .line 153
    const-wide/16 p1, 0xfa

    .line 154
    .line 155
    iput-wide p1, p0, Lbr0;->v:J

    .line 156
    .line 157
    new-instance p1, Lep;

    .line 158
    .line 159
    const/16 p2, 0x19

    .line 160
    .line 161
    invoke-direct {p1, p2, p0}, Lep;-><init>(ILjava/lang/Object;)V

    .line 162
    .line 163
    .line 164
    iput-object p1, p0, Lbr0;->y:Lep;

    .line 165
    .line 166
    return-void
.end method

.method public static final a(Ljava/util/concurrent/atomic/AtomicBoolean;Lm01;Lng0;)V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x1

    .line 3
    invoke-virtual {p0, v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-nez p0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    iget-object p0, p1, Lm01;->V:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast p0, Landroid/graphics/Bitmap;

    .line 13
    .line 14
    if-eqz p0, :cond_1

    .line 15
    .line 16
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    if-nez p1, :cond_1

    .line 21
    .line 22
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 23
    .line 24
    .line 25
    :cond_1
    invoke-interface {p2}, Ljava/lang/AutoCloseable;->close()V

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public static b(Ljava/util/List;Lcom/google/mlkit/vision/barcode/common/Barcode;Ll61;)Z
    .locals 6

    .line 1
    iget v0, p2, Ll61;->b0:I

    .line 2
    .line 3
    iget v1, p2, Ll61;->a0:I

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-virtual {p1}, Lcom/google/mlkit/vision/barcode/common/Barcode;->getCornerPoints()[Landroid/graphics/Point;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    const/4 v2, 0x0

    .line 13
    if-nez p1, :cond_0

    .line 14
    .line 15
    goto/16 :goto_3

    .line 16
    .line 17
    :cond_0
    :try_start_0
    iget-object p2, p2, Ll61;->Z:Lrf0;

    .line 18
    .line 19
    invoke-interface {p2}, Lrf0;->d()I

    .line 20
    .line 21
    .line 22
    move-result p2

    .line 23
    rem-int/lit16 v3, p2, 0xb4

    .line 24
    .line 25
    if-nez v3, :cond_1

    .line 26
    .line 27
    move v3, v1

    .line 28
    goto :goto_0

    .line 29
    :cond_1
    move v3, v0

    .line 30
    :goto_0
    rem-int/lit16 p2, p2, 0xb4

    .line 31
    .line 32
    if-nez p2, :cond_2

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_2
    move v0, v1

    .line 36
    :goto_1
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object p2

    .line 40
    check-cast p2, Ljava/lang/Number;

    .line 41
    .line 42
    invoke-virtual {p2}, Ljava/lang/Number;->floatValue()F

    .line 43
    .line 44
    .line 45
    move-result p2

    .line 46
    int-to-float v1, v3

    .line 47
    mul-float/2addr p2, v1

    .line 48
    invoke-static {p2}, Lrf2;->a(F)I

    .line 49
    .line 50
    .line 51
    move-result p2

    .line 52
    const/4 v3, 0x1

    .line 53
    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    check-cast v4, Ljava/lang/Number;

    .line 58
    .line 59
    invoke-virtual {v4}, Ljava/lang/Number;->floatValue()F

    .line 60
    .line 61
    .line 62
    move-result v4

    .line 63
    int-to-float v0, v0

    .line 64
    mul-float/2addr v4, v0

    .line 65
    invoke-static {v4}, Lrf2;->a(F)I

    .line 66
    .line 67
    .line 68
    move-result v4

    .line 69
    const/4 v5, 0x2

    .line 70
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 71
    .line 72
    .line 73
    move-result-object v5

    .line 74
    check-cast v5, Ljava/lang/Number;

    .line 75
    .line 76
    invoke-virtual {v5}, Ljava/lang/Number;->floatValue()F

    .line 77
    .line 78
    .line 79
    move-result v5

    .line 80
    mul-float/2addr v5, v1

    .line 81
    invoke-static {v5}, Lrf2;->a(F)I

    .line 82
    .line 83
    .line 84
    move-result v1

    .line 85
    const/4 v5, 0x3

    .line 86
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    check-cast p0, Ljava/lang/Number;

    .line 91
    .line 92
    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    .line 93
    .line 94
    .line 95
    move-result p0

    .line 96
    mul-float/2addr p0, v0

    .line 97
    invoke-static {p0}, Lrf2;->a(F)I

    .line 98
    .line 99
    .line 100
    move-result p0

    .line 101
    new-instance v0, Landroid/graphics/Rect;

    .line 102
    .line 103
    invoke-direct {v0, p2, v4, v1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 104
    .line 105
    .line 106
    array-length p0, p1

    .line 107
    move p2, v2

    .line 108
    :goto_2
    if-ge p2, p0, :cond_4

    .line 109
    .line 110
    aget-object v1, p1, p2

    .line 111
    .line 112
    iget v4, v1, Landroid/graphics/Point;->x:I

    .line 113
    .line 114
    iget v1, v1, Landroid/graphics/Point;->y:I

    .line 115
    .line 116
    invoke-virtual {v0, v4, v1}, Landroid/graphics/Rect;->contains(II)Z

    .line 117
    .line 118
    .line 119
    move-result v1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    if-nez v1, :cond_3

    .line 121
    .line 122
    goto :goto_3

    .line 123
    :cond_3
    add-int/lit8 p2, p2, 0x1

    .line 124
    .line 125
    goto :goto_2

    .line 126
    :cond_4
    return v3

    .line 127
    :catch_0
    :goto_3
    return v2
.end method


# virtual methods
.method public final c(FF)V
    .locals 3

    .line 1
    iget-object p0, p0, Lbr0;->i:Lml0;

    .line 2
    .line 3
    if-eqz p0, :cond_1

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    cmpg-float v1, v0, p1

    .line 7
    .line 8
    if-gtz v1, :cond_0

    .line 9
    .line 10
    const/high16 v1, 0x3f800000    # 1.0f

    .line 11
    .line 12
    cmpg-float v2, p1, v1

    .line 13
    .line 14
    if-gtz v2, :cond_0

    .line 15
    .line 16
    cmpg-float v0, v0, p2

    .line 17
    .line 18
    if-gtz v0, :cond_0

    .line 19
    .line 20
    cmpg-float v0, p2, v1

    .line 21
    .line 22
    if-gtz v0, :cond_0

    .line 23
    .line 24
    new-instance v0, Landroid/graphics/PointF;

    .line 25
    .line 26
    div-float/2addr p1, v1

    .line 27
    div-float/2addr p2, v1

    .line 28
    invoke-direct {v0, p1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 29
    .line 30
    .line 31
    new-instance p1, Liq0;

    .line 32
    .line 33
    iget p2, v0, Landroid/graphics/PointF;->x:F

    .line 34
    .line 35
    iget v0, v0, Landroid/graphics/PointF;->y:F

    .line 36
    .line 37
    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    iput p2, p1, Liq0;->a:F

    .line 41
    .line 42
    iput v0, p1, Liq0;->b:F

    .line 43
    .line 44
    new-instance p2, Lv60;

    .line 45
    .line 46
    invoke-direct {p2, p1}, Lv60;-><init>(Liq0;)V

    .line 47
    .line 48
    .line 49
    new-instance p1, Lv60;

    .line 50
    .line 51
    invoke-direct {p1, p2}, Lv60;-><init>(Lv60;)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {p0}, Lml0;->p()Lje;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    check-cast p0, Lv1;

    .line 59
    .line 60
    invoke-virtual {p0, p1}, Lv1;->h(Lv60;)Lkn0;

    .line 61
    .line 62
    .line 63
    return-void

    .line 64
    :cond_0
    const-string p0, "Focus coordinates must be between 0.0 and 1.0"

    .line 65
    .line 66
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    return-void

    .line 70
    :cond_1
    new-instance p0, Lpo1;

    .line 71
    .line 72
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 73
    .line 74
    .line 75
    throw p0
.end method

.method public final d(D)V
    .locals 2

    .line 1
    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    .line 2
    .line 3
    cmpl-double v0, p1, v0

    .line 4
    .line 5
    if-gtz v0, :cond_1

    .line 6
    .line 7
    const-wide/16 v0, 0x0

    .line 8
    .line 9
    cmpg-double v0, p1, v0

    .line 10
    .line 11
    if-ltz v0, :cond_1

    .line 12
    .line 13
    iget-object p0, p0, Lbr0;->i:Lml0;

    .line 14
    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Lml0;->p()Lje;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    double-to-float p1, p1

    .line 22
    check-cast p0, Lv1;

    .line 23
    .line 24
    invoke-virtual {p0, p1}, Lv1;->d(F)Lkn0;

    .line 25
    .line 26
    .line 27
    return-void

    .line 28
    :cond_0
    new-instance p0, Lpo1;

    .line 29
    .line 30
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 31
    .line 32
    .line 33
    throw p0

    .line 34
    :cond_1
    new-instance p0, Lno1;

    .line 35
    .line 36
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 37
    .line 38
    .line 39
    throw p0
.end method

.method public final e(Z)V
    .locals 4

    .line 1
    if-nez p1, :cond_1

    .line 2
    .line 3
    iget-boolean p1, p0, Lbr0;->x:Z

    .line 4
    .line 5
    if-nez p1, :cond_1

    .line 6
    .line 7
    iget-object p1, p0, Lbr0;->i:Lml0;

    .line 8
    .line 9
    if-nez p1, :cond_1

    .line 10
    .line 11
    iget-object p1, p0, Lbr0;->j:Ljx0;

    .line 12
    .line 13
    if-eqz p1, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    new-instance p0, Lg2;

    .line 17
    .line 18
    invoke-direct {p0}, Ljava/lang/Exception;-><init>()V

    .line 19
    .line 20
    .line 21
    throw p0

    .line 22
    :cond_1
    :goto_0
    iget-object p1, p0, Lbr0;->e:Liw;

    .line 23
    .line 24
    invoke-virtual {p1}, Liw;->e()V

    .line 25
    .line 26
    .line 27
    iget-object p1, p0, Lbr0;->q:Lv6;

    .line 28
    .line 29
    if-eqz p1, :cond_4

    .line 30
    .line 31
    iget-boolean v0, p1, Lv6;->c:Z

    .line 32
    .line 33
    if-nez v0, :cond_2

    .line 34
    .line 35
    goto :goto_1

    .line 36
    :cond_2
    iget-object v0, p1, Lv6;->a:Landroid/hardware/SensorManager;

    .line 37
    .line 38
    if-eqz v0, :cond_3

    .line 39
    .line 40
    invoke-virtual {v0, p1}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 41
    .line 42
    .line 43
    :cond_3
    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p1, Lv6;->c:Z

    .line 45
    .line 46
    :cond_4
    :goto_1
    const/4 p1, 0x0

    .line 47
    iput-object p1, p0, Lbr0;->q:Lv6;

    .line 48
    .line 49
    iget-object v0, p0, Lbr0;->a:Lm40;

    .line 50
    .line 51
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 52
    .line 53
    .line 54
    iget-object v1, p0, Lbr0;->i:Lml0;

    .line 55
    .line 56
    if-eqz v1, :cond_5

    .line 57
    .line 58
    invoke-virtual {v1}, Lml0;->a()Ltf;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    if-eqz v1, :cond_5

    .line 63
    .line 64
    move-object v2, v1

    .line 65
    check-cast v2, Lw1;

    .line 66
    .line 67
    iget-object v2, v2, Lw1;->W:Ltf;

    .line 68
    .line 69
    invoke-interface {v2}, Ltf;->g()Lyr0;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-virtual {v3, v0}, Lyr0;->k(Lm40;)V

    .line 74
    .line 75
    .line 76
    invoke-interface {v2}, Ltf;->B()Lyr0;

    .line 77
    .line 78
    .line 79
    move-result-object v2

    .line 80
    invoke-virtual {v2, v0}, Lyr0;->k(Lm40;)V

    .line 81
    .line 82
    .line 83
    check-cast v1, Lp70;

    .line 84
    .line 85
    iget-object v1, v1, Lp70;->V:Ltf;

    .line 86
    .line 87
    invoke-interface {v1}, Ltf;->G()Lyr0;

    .line 88
    .line 89
    .line 90
    move-result-object v1

    .line 91
    invoke-virtual {v1, v0}, Lyr0;->k(Lm40;)V

    .line 92
    .line 93
    .line 94
    :cond_5
    iget-object v0, p0, Lbr0;->h:Lpx0;

    .line 95
    .line 96
    if-eqz v0, :cond_6

    .line 97
    .line 98
    iget-object v0, v0, Lpx0;->a:Lol0;

    .line 99
    .line 100
    invoke-virtual {v0}, Lol0;->g()V

    .line 101
    .line 102
    .line 103
    :cond_6
    iput-object p1, p0, Lbr0;->o:Laf0;

    .line 104
    .line 105
    iget-object v0, p0, Lbr0;->k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 106
    .line 107
    if-eqz v0, :cond_7

    .line 108
    .line 109
    invoke-interface {v0}, Lio/flutter/view/TextureRegistry$SurfaceProducer;->release()V

    .line 110
    .line 111
    .line 112
    :cond_7
    iput-object p1, p0, Lbr0;->k:Lio/flutter/view/TextureRegistry$SurfaceProducer;

    .line 113
    .line 114
    iget-object v0, p0, Lbr0;->l:Lcom/google/mlkit/vision/barcode/BarcodeScanner;

    .line 115
    .line 116
    if-eqz v0, :cond_8

    .line 117
    .line 118
    invoke-interface {v0}, Lcom/google/mlkit/vision/barcode/BarcodeScanner;->close()V

    .line 119
    .line 120
    .line 121
    :cond_8
    iput-object p1, p0, Lbr0;->l:Lcom/google/mlkit/vision/barcode/BarcodeScanner;

    .line 122
    .line 123
    iput-object p1, p0, Lbr0;->m:Ljava/util/List;

    .line 124
    .line 125
    iget-object p1, p0, Lbr0;->p:Ljava/util/concurrent/ExecutorService;

    .line 126
    .line 127
    invoke-interface {p1}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    .line 128
    .line 129
    .line 130
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    .line 131
    .line 132
    .line 133
    move-result-object p1

    .line 134
    iput-object p1, p0, Lbr0;->p:Ljava/util/concurrent/ExecutorService;

    .line 135
    .line 136
    return-void
.end method
