.class public abstract Lgb2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Lcg;)Lmr1;
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    const/16 v2, 0x21

    .line 8
    .line 9
    if-lt v0, v2, :cond_2

    .line 10
    .line 11
    invoke-static {}, Ll1;->w()Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    check-cast p0, Lfc;

    .line 19
    .line 20
    invoke-virtual {p0, v3}, Lfc;->c(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-static {p0}, Ll1;->g(Ljava/lang/Object;)Landroid/hardware/camera2/params/DynamicRangeProfiles;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    if-nez p0, :cond_0

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    if-lt v0, v2, :cond_1

    .line 32
    .line 33
    new-instance v1, Lmr1;

    .line 34
    .line 35
    new-instance v0, Lfy;

    .line 36
    .line 37
    invoke-direct {v0, p0}, Lfy;-><init>(Landroid/hardware/camera2/params/DynamicRangeProfiles;)V

    .line 38
    .line 39
    .line 40
    const/16 p0, 0x8

    .line 41
    .line 42
    invoke-direct {v1, p0, v0}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_1
    const-string p0, "DynamicRangeProfiles can only be converted to DynamicRangesCompat on API 33 or higher. is not supported on API "

    .line 47
    .line 48
    const-string v1, " (requires API 33)"

    .line 49
    .line 50
    invoke-static {p0, v1, v0}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object p0

    .line 60
    invoke-direct {v0, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    throw v0

    .line 64
    :cond_2
    :goto_0
    if-nez v1, :cond_3

    .line 65
    .line 66
    sget-object p0, Lgy;->a:Lmr1;

    .line 67
    .line 68
    return-object p0

    .line 69
    :cond_3
    return-object v1
.end method
