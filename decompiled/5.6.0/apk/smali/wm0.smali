.class public final Lwm0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lh00;
.implements Landroid/hardware/SensorEventListener;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Landroid/hardware/SensorManager;

.field public c:Lg00;

.field public d:F

.field public e:F


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lwm0;->a:Landroid/app/Activity;

    .line 5
    .line 6
    const-class v0, Landroid/hardware/SensorManager;

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    check-cast p1, Landroid/hardware/SensorManager;

    .line 13
    .line 14
    iput-object p1, p0, Lwm0;->b:Landroid/hardware/SensorManager;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final a(Lg00;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lwm0;->c:Lg00;

    .line 2
    .line 3
    const/high16 p1, 0x42c60000    # 99.0f

    .line 4
    .line 5
    iput p1, p0, Lwm0;->d:F

    .line 6
    .line 7
    iget-object p1, p0, Lwm0;->b:Landroid/hardware/SensorManager;

    .line 8
    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    invoke-virtual {p1, v0}, Landroid/hardware/SensorManager;->getDefaultSensor(I)Landroid/hardware/Sensor;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    invoke-virtual {p1, p0, v1, v0}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorEventListener;Landroid/hardware/Sensor;I)Z

    .line 19
    .line 20
    .line 21
    :cond_0
    return-void
.end method

.method public final onAccuracyChanged(Landroid/hardware/Sensor;I)V
    .locals 0

    .line 1
    return-void
.end method

.method public final onCancel()V
    .locals 1

    .line 1
    iget-object v0, p0, Lwm0;->b:Landroid/hardware/SensorManager;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorEventListener;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lwm0;->c:Lg00;

    .line 10
    .line 11
    return-void
.end method

.method public final onSensorChanged(Landroid/hardware/SensorEvent;)V
    .locals 8

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    iget-object p1, p1, Landroid/hardware/SensorEvent;->values:[F

    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    aget v1, p1, v0

    .line 8
    .line 9
    const/4 v2, 0x1

    .line 10
    aget p1, p1, v2

    .line 11
    .line 12
    iget-object v3, p0, Lwm0;->a:Landroid/app/Activity;

    .line 13
    .line 14
    invoke-virtual {v3}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    .line 19
    .line 20
    .line 21
    move-result-object v3

    .line 22
    invoke-virtual {v3}, Landroid/view/Display;->getRotation()I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    const/4 v4, 0x3

    .line 27
    const/4 v5, 0x2

    .line 28
    if-eq v3, v2, :cond_2

    .line 29
    .line 30
    if-eq v3, v5, :cond_1

    .line 31
    .line 32
    if-eq v3, v4, :cond_0

    .line 33
    .line 34
    move v6, v1

    .line 35
    goto :goto_0

    .line 36
    :cond_0
    move v6, p1

    .line 37
    goto :goto_0

    .line 38
    :cond_1
    neg-float v6, v1

    .line 39
    goto :goto_0

    .line 40
    :cond_2
    neg-float v6, p1

    .line 41
    :goto_0
    if-eq v3, v2, :cond_5

    .line 42
    .line 43
    if-eq v3, v5, :cond_4

    .line 44
    .line 45
    if-eq v3, v4, :cond_3

    .line 46
    .line 47
    move v1, p1

    .line 48
    goto :goto_1

    .line 49
    :cond_3
    neg-float v1, v1

    .line 50
    goto :goto_1

    .line 51
    :cond_4
    neg-float v1, p1

    .line 52
    :cond_5
    :goto_1
    iget p1, p0, Lwm0;->d:F

    .line 53
    .line 54
    sub-float p1, v6, p1

    .line 55
    .line 56
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    iget v3, p0, Lwm0;->e:F

    .line 61
    .line 62
    sub-float v3, v1, v3

    .line 63
    .line 64
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    .line 65
    .line 66
    .line 67
    move-result v3

    .line 68
    add-float/2addr v3, p1

    .line 69
    const p1, 0x3e4ccccd    # 0.2f

    .line 70
    .line 71
    .line 72
    cmpg-float p1, v3, p1

    .line 73
    .line 74
    if-gez p1, :cond_6

    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_6
    iput v6, p0, Lwm0;->d:F

    .line 78
    .line 79
    iput v1, p0, Lwm0;->e:F

    .line 80
    .line 81
    iget-object p0, p0, Lwm0;->c:Lg00;

    .line 82
    .line 83
    if-eqz p0, :cond_7

    .line 84
    .line 85
    float-to-double v3, v6

    .line 86
    float-to-double v6, v1

    .line 87
    new-array p1, v5, [D

    .line 88
    .line 89
    aput-wide v3, p1, v0

    .line 90
    .line 91
    aput-wide v6, p1, v2

    .line 92
    .line 93
    invoke-virtual {p0, p1}, Lg00;->b(Ljava/lang/Object;)V

    .line 94
    .line 95
    .line 96
    :cond_7
    :goto_2
    return-void
.end method
