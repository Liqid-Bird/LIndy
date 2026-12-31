.class public final synthetic Ltq0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ll90;


# direct methods
.method public synthetic constructor <init>(ILl90;)V
    .locals 0

    .line 1
    iput p1, p0, Ltq0;->V:I

    .line 2
    .line 3
    iput-object p2, p0, Ltq0;->W:Ll90;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5

    .line 1
    iget v0, p0, Ltq0;->V:I

    .line 2
    .line 3
    iget-object p0, p0, Ltq0;->W:Ll90;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p1, Ljava/util/List;

    .line 9
    .line 10
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 11
    .line 12
    .line 13
    new-instance v0, Ljava/util/ArrayList;

    .line 14
    .line 15
    invoke-static {p1}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 20
    .line 21
    .line 22
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 27
    .line 28
    .line 29
    move-result v1

    .line 30
    if-eqz v1, :cond_0

    .line 31
    .line 32
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 33
    .line 34
    .line 35
    move-result-object v1

    .line 36
    check-cast v1, Lcom/google/mlkit/vision/barcode/common/Barcode;

    .line 37
    .line 38
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    invoke-static {v1}, Lkr0;->c(Lcom/google/mlkit/vision/barcode/common/Barcode;)Ljava/util/Map;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_0
    invoke-interface {p0, v0}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 53
    .line 54
    return-object p0

    .line 55
    :pswitch_0
    check-cast p1, Loo1;

    .line 56
    .line 57
    iget-object v0, p1, Loo1;->d:Ljava/lang/Float;

    .line 58
    .line 59
    if-eqz v0, :cond_1

    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    .line 62
    .line 63
    .line 64
    move-result p1

    .line 65
    goto :goto_3

    .line 66
    :cond_1
    iget v0, p1, Loo1;->a:F

    .line 67
    .line 68
    iget v1, p1, Loo1;->b:F

    .line 69
    .line 70
    iget p1, p1, Loo1;->c:F

    .line 71
    .line 72
    sub-float v2, v1, p1

    .line 73
    .line 74
    invoke-static {v2}, Lmi2;->a(F)Z

    .line 75
    .line 76
    .line 77
    move-result v2

    .line 78
    const/4 v3, 0x0

    .line 79
    if-eqz v2, :cond_2

    .line 80
    .line 81
    goto :goto_1

    .line 82
    :cond_2
    invoke-static {v0}, Lmi2;->a(F)Z

    .line 83
    .line 84
    .line 85
    move-result v2

    .line 86
    if-eqz v2, :cond_3

    .line 87
    .line 88
    goto :goto_1

    .line 89
    :cond_3
    sub-float v2, v0, p1

    .line 90
    .line 91
    invoke-static {v2}, Lmi2;->a(F)Z

    .line 92
    .line 93
    .line 94
    move-result v2

    .line 95
    const/high16 v4, 0x3f800000    # 1.0f

    .line 96
    .line 97
    if-eqz v2, :cond_4

    .line 98
    .line 99
    goto :goto_2

    .line 100
    :cond_4
    sub-float v2, v0, v1

    .line 101
    .line 102
    invoke-static {v2}, Lmi2;->a(F)Z

    .line 103
    .line 104
    .line 105
    move-result v2

    .line 106
    if-eqz v2, :cond_5

    .line 107
    .line 108
    goto :goto_1

    .line 109
    :cond_5
    div-float v0, v4, v0

    .line 110
    .line 111
    div-float p1, v4, p1

    .line 112
    .line 113
    div-float v1, v4, v1

    .line 114
    .line 115
    sub-float v0, v1, v0

    .line 116
    .line 117
    sub-float/2addr v1, p1

    .line 118
    div-float p1, v0, v1

    .line 119
    .line 120
    cmpg-float v0, p1, v3

    .line 121
    .line 122
    if-gez v0, :cond_6

    .line 123
    .line 124
    :goto_1
    move p1, v3

    .line 125
    goto :goto_3

    .line 126
    :cond_6
    cmpl-float v0, p1, v4

    .line 127
    .line 128
    if-lez v0, :cond_7

    .line 129
    .line 130
    :goto_2
    move p1, v4

    .line 131
    :cond_7
    :goto_3
    float-to-double v0, p1

    .line 132
    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 133
    .line 134
    .line 135
    move-result-object p1

    .line 136
    invoke-interface {p0, p1}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 140
    .line 141
    return-object p0

    .line 142
    nop

    .line 143
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
