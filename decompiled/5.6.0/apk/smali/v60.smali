.class public final Lv60;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static e:Lv60;

.field public static f:Lmm1;


# instance fields
.field public a:J

.field public final b:Ljava/lang/Object;

.field public c:Ljava/lang/Object;

.field public final d:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lio/flutter/embedding/engine/FlutterJNI;)V
    .locals 3

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 40
    iput-wide v0, p0, Lv60;->a:J

    .line 41
    new-instance v0, Lnm1;

    const-wide/16 v1, 0x0

    invoke-direct {v0, p0, v1, v2}, Lnm1;-><init>(Lv60;J)V

    iput-object v0, p0, Lv60;->c:Ljava/lang/Object;

    .line 42
    new-instance v0, Loe1;

    invoke-direct {v0, p0}, Loe1;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lv60;->d:Ljava/lang/Object;

    .line 43
    iput-object p1, p0, Lv60;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Liq0;)V
    .locals 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lv60;->b:Ljava/lang/Object;

    .line 46
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lv60;->c:Ljava/lang/Object;

    .line 47
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lv60;->d:Ljava/lang/Object;

    const-wide/16 v1, 0x1388

    .line 48
    iput-wide v1, p0, Lv60;->a:J

    .line 49
    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public constructor <init>(Lv60;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lv60;->b:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v0, Ljava/util/ArrayList;

    .line 7
    .line 8
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    iput-object v0, p0, Lv60;->b:Ljava/lang/Object;

    .line 13
    .line 14
    iget-object v0, p1, Lv60;->c:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v0, Ljava/util/ArrayList;

    .line 17
    .line 18
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    iput-object v0, p0, Lv60;->c:Ljava/lang/Object;

    .line 23
    .line 24
    iget-object v0, p1, Lv60;->d:Ljava/lang/Object;

    .line 25
    .line 26
    check-cast v0, Ljava/util/ArrayList;

    .line 27
    .line 28
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iput-object v0, p0, Lv60;->d:Ljava/lang/Object;

    .line 33
    .line 34
    iget-wide v0, p1, Lv60;->a:J

    .line 35
    .line 36
    iput-wide v0, p0, Lv60;->a:J

    .line 37
    .line 38
    return-void
.end method

.method public static a(Landroid/hardware/display/DisplayManager;Lio/flutter/embedding/engine/FlutterJNI;)Lv60;
    .locals 5

    .line 1
    sget-object v0, Lv60;->e:Lv60;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    new-instance v0, Lv60;

    .line 6
    .line 7
    invoke-direct {v0, p1}, Lv60;-><init>(Lio/flutter/embedding/engine/FlutterJNI;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lv60;->e:Lv60;

    .line 11
    .line 12
    :cond_0
    sget-object v1, Lv60;->f:Lmm1;

    .line 13
    .line 14
    if-nez v1, :cond_1

    .line 15
    .line 16
    new-instance v1, Lmm1;

    .line 17
    .line 18
    invoke-direct {v1, v0, p0}, Lmm1;-><init>(Lv60;Landroid/hardware/display/DisplayManager;)V

    .line 19
    .line 20
    .line 21
    sput-object v1, Lv60;->f:Lmm1;

    .line 22
    .line 23
    const/4 v0, 0x0

    .line 24
    invoke-virtual {p0, v1, v0}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 25
    .line 26
    .line 27
    :cond_1
    sget-object v0, Lv60;->e:Lv60;

    .line 28
    .line 29
    iget-wide v0, v0, Lv60;->a:J

    .line 30
    .line 31
    const-wide/16 v2, -0x1

    .line 32
    .line 33
    cmp-long v0, v0, v2

    .line 34
    .line 35
    if-nez v0, :cond_2

    .line 36
    .line 37
    const/4 v0, 0x0

    .line 38
    invoke-virtual {p0, v0}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-virtual {p0}, Landroid/view/Display;->getRefreshRate()F

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    sget-object v0, Lv60;->e:Lv60;

    .line 47
    .line 48
    const-wide v1, 0x41cdcd6500000000L    # 1.0E9

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    float-to-double v3, p0

    .line 54
    div-double/2addr v1, v3

    .line 55
    double-to-long v1, v1

    .line 56
    iput-wide v1, v0, Lv60;->a:J

    .line 57
    .line 58
    invoke-virtual {p1, p0}, Lio/flutter/embedding/engine/FlutterJNI;->setRefreshRateFPS(F)V

    .line 59
    .line 60
    .line 61
    :cond_2
    sget-object p0, Lv60;->e:Lv60;

    .line 62
    .line 63
    return-object p0
.end method
