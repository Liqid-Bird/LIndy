.class public final Lvd0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lm5;


# direct methods
.method public constructor <init>()V
    .locals 11

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lob1;

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    const/4 v2, 0x0

    .line 8
    const/4 v3, 0x0

    .line 9
    const/4 v4, 0x0

    .line 10
    const/4 v5, 0x0

    .line 11
    const/4 v6, 0x0

    .line 12
    const/4 v7, 0x0

    .line 13
    const/4 v8, 0x0

    .line 14
    const/4 v9, 0x0

    .line 15
    const/4 v10, 0x0

    .line 16
    invoke-direct/range {v0 .. v10}, Lob1;-><init>(Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Lmv1;->c(Ljava/lang/Object;)Lm5;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    iput-object v0, p0, Lvd0;->a:Lm5;

    .line 24
    .line 25
    return-void
.end method

.method public static b(Lvd0;Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;I)V
    .locals 18

    move/from16 v0, p11

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move-object/from16 v1, p1

    :goto_0
    and-int/lit8 v3, v0, 0x2

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    const/4 v5, 0x0

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_4

    const/4 v6, 0x0

    goto :goto_4

    :cond_4
    move-object/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_5

    const/4 v7, 0x0

    goto :goto_5

    :cond_5
    move-object/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_6

    const/4 v8, 0x0

    goto :goto_6

    :cond_6
    move-object/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v0, 0x80

    if-eqz v9, :cond_7

    const/4 v9, 0x0

    goto :goto_7

    :cond_7
    move-object/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v0, 0x100

    if-eqz v10, :cond_8

    const/4 v10, 0x0

    goto :goto_8

    :cond_8
    move-object/from16 v10, p9

    :goto_8
    and-int/lit16 v0, v0, 0x200

    if-eqz v0, :cond_9

    const/4 v0, 0x0

    :goto_9
    move-object/from16 v11, p0

    goto :goto_a

    :cond_9
    move-object/from16 v0, p10

    goto :goto_9

    .line 1
    :goto_a
    iget-object v11, v11, Lvd0;->a:Lm5;

    .line 2
    :goto_b
    iget-object v12, v11, Lm5;->a:Ljava/lang/Object;

    .line 3
    move-object v13, v12

    check-cast v13, Lob1;

    if-nez v1, :cond_a

    .line 4
    iget-object v14, v13, Lob1;->a:Lz1;

    goto :goto_c

    :cond_a
    move-object v14, v1

    :goto_c
    if-nez v3, :cond_b

    .line 5
    iget-object v15, v13, Lob1;->b:La2;

    goto :goto_d

    :cond_b
    move-object v15, v3

    :goto_d
    if-nez v4, :cond_c

    .line 6
    iget-object v2, v13, Lob1;->c:Lr8;

    goto :goto_e

    :cond_c
    move-object v2, v4

    :goto_e
    move-object/from16 p11, v0

    if-nez v5, :cond_d

    .line 7
    iget-object v0, v13, Lob1;->d:Lp30;

    goto :goto_f

    :cond_d
    move-object v0, v5

    :goto_f
    if-eqz v6, :cond_f

    .line 8
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v16

    if-eqz v16, :cond_e

    const/16 v16, 0x0

    goto :goto_10

    :cond_e
    move-object/from16 v16, v6

    :goto_10
    if-nez v16, :cond_10

    :cond_f
    move-object/from16 p4, v0

    goto :goto_11

    :cond_10
    move-object/from16 p4, v0

    goto :goto_12

    .line 9
    :goto_11
    iget-object v0, v13, Lob1;->e:Ljava/util/List;

    move-object/from16 v16, v0

    :goto_12
    if-eqz v7, :cond_12

    .line 10
    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_11

    const/4 v0, 0x0

    goto :goto_13

    :cond_11
    move-object v0, v7

    :goto_13
    if-nez v0, :cond_13

    .line 11
    :cond_12
    iget-object v0, v13, Lob1;->f:Ljava/util/List;

    :cond_13
    if-eqz v8, :cond_15

    .line 12
    invoke-interface {v8}, Ljava/util/Collection;->isEmpty()Z

    move-result v17

    if-eqz v17, :cond_14

    const/16 v17, 0x0

    goto :goto_14

    :cond_14
    move-object/from16 v17, v8

    :goto_14
    if-nez v17, :cond_16

    :cond_15
    move-object/from16 p6, v0

    goto :goto_15

    :cond_16
    move-object/from16 p6, v0

    goto :goto_16

    .line 13
    :goto_15
    iget-object v0, v13, Lob1;->g:Ljava/util/List;

    move-object/from16 v17, v0

    :goto_16
    if-nez v9, :cond_17

    .line 14
    iget-object v0, v13, Lob1;->h:Ljava/lang/Boolean;

    goto :goto_17

    :cond_17
    move-object v0, v9

    :goto_17
    move-object/from16 p8, v0

    if-nez v10, :cond_18

    .line 15
    iget-object v0, v13, Lob1;->i:Ljava/lang/Boolean;

    goto :goto_18

    :cond_18
    move-object v0, v10

    :goto_18
    move-object/from16 p9, v0

    if-nez p11, :cond_19

    .line 16
    iget-object v0, v13, Lob1;->j:Ljava/lang/Boolean;

    goto :goto_19

    :cond_19
    move-object/from16 v0, p11

    .line 17
    :goto_19
    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    new-instance v13, Lob1;

    move-object/from16 p10, v0

    move-object/from16 p3, v2

    move-object/from16 p0, v13

    move-object/from16 p1, v14

    move-object/from16 p2, v15

    move-object/from16 p5, v16

    move-object/from16 p7, v17

    .line 19
    invoke-direct/range {p0 .. p10}, Lob1;-><init>(Lz1;La2;Lr8;Lp30;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/Boolean;Ljava/lang/Boolean;Ljava/lang/Boolean;)V

    move-object/from16 v0, p0

    .line 20
    invoke-virtual {v11, v12, v0}, Lm5;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    return-void

    :cond_1a
    move-object/from16 v0, p11

    goto/16 :goto_b
.end method


# virtual methods
.method public final a()Ljava/util/LinkedHashMap;
    .locals 5

    .line 1
    iget-object p0, p0, Lvd0;->a:Lm5;

    .line 2
    .line 3
    iget-object p0, p0, Lm5;->a:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lob1;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 11
    .line 12
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 13
    .line 14
    .line 15
    iget-object v1, p0, Lob1;->a:Lz1;

    .line 16
    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    iget v1, v1, Lz1;->a:I

    .line 20
    .line 21
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 22
    .line 23
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 24
    .line 25
    .line 26
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    :cond_0
    iget-object v1, p0, Lob1;->b:La2;

    .line 34
    .line 35
    if-eqz v1, :cond_1

    .line 36
    .line 37
    iget v1, v1, La2;->a:I

    .line 38
    .line 39
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 40
    .line 41
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 42
    .line 43
    .line 44
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    :cond_1
    iget-object v1, p0, Lob1;->c:Lr8;

    .line 52
    .line 53
    if-eqz v1, :cond_2

    .line 54
    .line 55
    iget v1, v1, Lr8;->a:I

    .line 56
    .line 57
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 58
    .line 59
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    :cond_2
    iget-object v1, p0, Lob1;->d:Lp30;

    .line 70
    .line 71
    if-eqz v1, :cond_3

    .line 72
    .line 73
    iget v1, v1, Lp30;->a:I

    .line 74
    .line 75
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->FLASH_MODE:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 76
    .line 77
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 78
    .line 79
    .line 80
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 81
    .line 82
    .line 83
    move-result-object v1

    .line 84
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 85
    .line 86
    .line 87
    :cond_3
    iget-object v1, p0, Lob1;->e:Ljava/util/List;

    .line 88
    .line 89
    const/4 v2, 0x0

    .line 90
    if-eqz v1, :cond_4

    .line 91
    .line 92
    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 93
    .line 94
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    new-array v4, v2, [Landroid/hardware/camera2/params/MeteringRectangle;

    .line 98
    .line 99
    invoke-interface {v1, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    :cond_4
    iget-object v1, p0, Lob1;->f:Ljava/util/List;

    .line 107
    .line 108
    if-eqz v1, :cond_5

    .line 109
    .line 110
    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AF_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 111
    .line 112
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    .line 114
    .line 115
    new-array v4, v2, [Landroid/hardware/camera2/params/MeteringRectangle;

    .line 116
    .line 117
    invoke-interface {v1, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 118
    .line 119
    .line 120
    move-result-object v1

    .line 121
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 122
    .line 123
    .line 124
    :cond_5
    iget-object v1, p0, Lob1;->g:Ljava/util/List;

    .line 125
    .line 126
    if-eqz v1, :cond_6

    .line 127
    .line 128
    sget-object v3, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_REGIONS:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 129
    .line 130
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 131
    .line 132
    .line 133
    new-array v2, v2, [Landroid/hardware/camera2/params/MeteringRectangle;

    .line 134
    .line 135
    invoke-interface {v1, v2}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    invoke-interface {v0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    .line 141
    .line 142
    :cond_6
    iget-object v1, p0, Lob1;->h:Ljava/lang/Boolean;

    .line 143
    .line 144
    if-eqz v1, :cond_7

    .line 145
    .line 146
    sget-object v2, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AE_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 147
    .line 148
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 149
    .line 150
    .line 151
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 152
    .line 153
    .line 154
    :cond_7
    iget-object p0, p0, Lob1;->j:Ljava/lang/Boolean;

    .line 155
    .line 156
    if-eqz p0, :cond_8

    .line 157
    .line 158
    sget-object v1, Landroid/hardware/camera2/CaptureRequest;->CONTROL_AWB_LOCK:Landroid/hardware/camera2/CaptureRequest$Key;

    .line 159
    .line 160
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 161
    .line 162
    .line 163
    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    .line 165
    .line 166
    :cond_8
    return-object v0
.end method
