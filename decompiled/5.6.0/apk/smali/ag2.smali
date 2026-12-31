.class public abstract Lag2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a(Landroid/hardware/camera2/CameraManager;Ljava/lang/Integer;)Ljava/util/LinkedHashSet;
    .locals 12

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/LinkedHashSet;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 7
    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    const/4 v2, 0x1

    .line 11
    const/4 v3, 0x0

    .line 12
    if-nez p1, :cond_0

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 16
    .line 17
    .line 18
    move-result v4

    .line 19
    if-nez v4, :cond_1

    .line 20
    .line 21
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    goto :goto_2

    .line 26
    :cond_1
    :goto_0
    if-nez p1, :cond_2

    .line 27
    .line 28
    goto :goto_1

    .line 29
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 30
    .line 31
    .line 32
    move-result p1

    .line 33
    if-ne p1, v2, :cond_3

    .line 34
    .line 35
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    goto :goto_2

    .line 40
    :cond_3
    :goto_1
    move-object p1, v1

    .line 41
    :goto_2
    :try_start_0
    invoke-virtual {p0}, Landroid/hardware/camera2/CameraManager;->getCameraIdList()[Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v4

    .line 45
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 46
    .line 47
    .line 48
    array-length v5, v4

    .line 49
    move v6, v3

    .line 50
    :goto_3
    if-ge v6, v5, :cond_f

    .line 51
    .line 52
    aget-object v7, v4, v6

    .line 53
    .line 54
    invoke-virtual {p0, v7}, Landroid/hardware/camera2/CameraManager;->getCameraCharacteristics(Ljava/lang/String;)Landroid/hardware/camera2/CameraCharacteristics;

    .line 55
    .line 56
    .line 57
    move-result-object v7

    .line 58
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 59
    .line 60
    .line 61
    if-eqz p1, :cond_5

    .line 62
    .line 63
    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->LENS_FACING:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 64
    .line 65
    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v8

    .line 69
    check-cast v8, Ljava/lang/Integer;

    .line 70
    .line 71
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    .line 72
    .line 73
    .line 74
    move-result v9

    .line 75
    if-nez v8, :cond_4

    .line 76
    .line 77
    goto/16 :goto_9

    .line 78
    .line 79
    :cond_4
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    .line 80
    .line 81
    .line 82
    move-result v8

    .line 83
    if-eq v8, v9, :cond_5

    .line 84
    .line 85
    goto/16 :goto_9

    .line 86
    .line 87
    :catch_0
    move-exception p0

    .line 88
    goto/16 :goto_a

    .line 89
    .line 90
    :cond_5
    sget-object v8, Landroid/hardware/camera2/CameraCharacteristics;->LENS_INFO_AVAILABLE_FOCAL_LENGTHS:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 91
    .line 92
    invoke-virtual {v7, v8}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v8

    .line 96
    check-cast v8, [F

    .line 97
    .line 98
    sget-object v9, Landroid/hardware/camera2/CameraCharacteristics;->SENSOR_INFO_PHYSICAL_SIZE:Landroid/hardware/camera2/CameraCharacteristics$Key;

    .line 99
    .line 100
    invoke-virtual {v7, v9}, Landroid/hardware/camera2/CameraCharacteristics;->get(Landroid/hardware/camera2/CameraCharacteristics$Key;)Ljava/lang/Object;

    .line 101
    .line 102
    .line 103
    move-result-object v7

    .line 104
    check-cast v7, Landroid/util/SizeF;

    .line 105
    .line 106
    if-eqz v8, :cond_a

    .line 107
    .line 108
    array-length v9, v8

    .line 109
    if-nez v9, :cond_6

    .line 110
    .line 111
    goto :goto_6

    .line 112
    :cond_6
    if-nez v7, :cond_7

    .line 113
    .line 114
    goto :goto_6

    .line 115
    :cond_7
    aget v8, v8, v3

    .line 116
    .line 117
    invoke-virtual {v7}, Landroid/util/SizeF;->getWidth()F

    .line 118
    .line 119
    .line 120
    move-result v9

    .line 121
    invoke-virtual {v7}, Landroid/util/SizeF;->getHeight()F

    .line 122
    .line 123
    .line 124
    move-result v7

    .line 125
    const/4 v10, 0x0

    .line 126
    cmpg-float v11, v9, v10

    .line 127
    .line 128
    if-lez v11, :cond_9

    .line 129
    .line 130
    cmpg-float v11, v7, v10

    .line 131
    .line 132
    if-lez v11, :cond_9

    .line 133
    .line 134
    cmpg-float v10, v8, v10

    .line 135
    .line 136
    if-gez v10, :cond_8

    .line 137
    .line 138
    goto :goto_4

    .line 139
    :cond_8
    mul-float/2addr v9, v9

    .line 140
    mul-float/2addr v7, v7

    .line 141
    add-float/2addr v7, v9

    .line 142
    float-to-double v9, v7

    .line 143
    invoke-static {v9, v10}, Ljava/lang/Math;->sqrt(D)D

    .line 144
    .line 145
    .line 146
    move-result-wide v9

    .line 147
    double-to-float v7, v9

    .line 148
    const v9, 0x422d147b    # 43.27f

    .line 149
    .line 150
    .line 151
    div-float/2addr v9, v7

    .line 152
    mul-float/2addr v9, v8

    .line 153
    float-to-int v7, v9

    .line 154
    goto :goto_5

    .line 155
    :cond_9
    :goto_4
    const/4 v7, -0x1

    .line 156
    :goto_5
    if-gez v7, :cond_b

    .line 157
    .line 158
    :cond_a
    :goto_6
    move-object v7, v1

    .line 159
    goto :goto_8

    .line 160
    :cond_b
    const/16 v8, 0x14

    .line 161
    .line 162
    if-ge v7, v8, :cond_c

    .line 163
    .line 164
    move v7, v2

    .line 165
    goto :goto_7

    .line 166
    :cond_c
    const/16 v8, 0x23

    .line 167
    .line 168
    if-gt v7, v8, :cond_d

    .line 169
    .line 170
    move v7, v3

    .line 171
    goto :goto_7

    .line 172
    :cond_d
    const/4 v7, 0x2

    .line 173
    :goto_7
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 174
    .line 175
    .line 176
    move-result-object v7

    .line 177
    :goto_8
    if-eqz v7, :cond_e

    .line 178
    .line 179
    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 180
    .line 181
    .line 182
    :cond_e
    :goto_9
    add-int/lit8 v6, v6, 0x1

    .line 183
    .line 184
    goto/16 :goto_3

    .line 185
    .line 186
    :cond_f
    return-object v0

    .line 187
    :goto_a
    const-string p1, "MobileScannerLensSelector"

    .line 188
    .line 189
    const-string v1, "Failed to enumerate cameras"

    .line 190
    .line 191
    invoke-static {p1, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 192
    .line 193
    .line 194
    return-object v0
.end method
