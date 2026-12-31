.class public final Lrm;
.super Lmo2;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic t0:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 1
    iput p1, p0, Lrm;->t0:I

    .line 2
    .line 3
    const/16 p1, 0x14

    .line 4
    .line 5
    invoke-direct {p0, p1}, Lmo2;-><init>(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final g(Landroid/view/accessibility/AccessibilityNodeInfo;Lio/flutter/view/d;)V
    .locals 10

    .line 1
    iget p0, p0, Lrm;->t0:I

    .line 2
    .line 3
    const-string v0, "android.widget.Spinner"

    .line 4
    .line 5
    const/4 v1, 0x3

    .line 6
    const/16 v2, 0x24

    .line 7
    .line 8
    const/4 v3, 0x0

    .line 9
    const/high16 v4, -0x800000    # Float.NEGATIVE_INFINITY

    .line 10
    .line 11
    const/high16 v5, 0x7f800000    # Float.POSITIVE_INFINITY

    .line 12
    .line 13
    const/4 v6, 0x1

    .line 14
    packed-switch p0, :pswitch_data_0

    .line 15
    .line 16
    .line 17
    const-string p0, "android.widget.SeekBar"

    .line 18
    .line 19
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 20
    .line 21
    .line 22
    sget-object p0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SET_PROGRESS:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    .line 23
    .line 24
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p2, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 28
    .line 29
    if-eqz p0, :cond_6

    .line 30
    .line 31
    iget-object p0, p2, Lio/flutter/view/d;->C:Ljava/lang/String;

    .line 32
    .line 33
    if-eqz p0, :cond_0

    .line 34
    .line 35
    :try_start_0
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 36
    .line 37
    .line 38
    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 39
    goto :goto_0

    .line 40
    :catch_0
    :cond_0
    move p0, v4

    .line 41
    :goto_0
    iget-object v0, p2, Lio/flutter/view/d;->D:Ljava/lang/String;

    .line 42
    .line 43
    if-eqz v0, :cond_1

    .line 44
    .line 45
    :try_start_1
    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 46
    .line 47
    .line 48
    move-result v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_1

    .line 49
    goto :goto_1

    .line 50
    :catch_1
    :cond_1
    move v0, v5

    .line 51
    :goto_1
    :try_start_2
    iget-object p2, p2, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 52
    .line 53
    const/4 v7, 0x0

    .line 54
    if-eqz p2, :cond_2

    .line 55
    .line 56
    const-string v8, "%"

    .line 57
    .line 58
    invoke-virtual {p2, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 59
    .line 60
    .line 61
    move-result v8

    .line 62
    if-eqz v8, :cond_2

    .line 63
    .line 64
    move v8, v6

    .line 65
    goto :goto_2

    .line 66
    :cond_2
    move v8, v7

    .line 67
    :goto_2
    if-eqz v8, :cond_3

    .line 68
    .line 69
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 70
    .line 71
    .line 72
    move-result v9

    .line 73
    sub-int/2addr v9, v6

    .line 74
    invoke-virtual {p2, v7, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p2

    .line 78
    :cond_3
    invoke-static {p2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 79
    .line 80
    .line 81
    move-result p2

    .line 82
    if-eqz v8, :cond_4

    .line 83
    .line 84
    cmpl-float v5, v0, v5

    .line 85
    .line 86
    if-eqz v5, :cond_4

    .line 87
    .line 88
    cmpl-float v4, p0, v4

    .line 89
    .line 90
    if-eqz v4, :cond_4

    .line 91
    .line 92
    const/high16 v4, 0x42c80000    # 100.0f

    .line 93
    .line 94
    div-float/2addr p2, v4

    .line 95
    sub-float v4, v0, p0

    .line 96
    .line 97
    mul-float/2addr v4, p2

    .line 98
    add-float p2, v4, p0

    .line 99
    .line 100
    :cond_4
    invoke-static {v6, p0, v0, p2}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 105
    .line 106
    .line 107
    goto :goto_3

    .line 108
    :catch_2
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 109
    .line 110
    if-lt p0, v2, :cond_5

    .line 111
    .line 112
    invoke-static {v1, v3, v3, v3}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    .line 113
    .line 114
    .line 115
    move-result-object p0

    .line 116
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 117
    .line 118
    .line 119
    goto :goto_3

    .line 120
    :cond_5
    invoke-static {v6, v3, v3, v3}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    .line 121
    .line 122
    .line 123
    move-result-object p0

    .line 124
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 125
    .line 126
    .line 127
    :cond_6
    :goto_3
    return-void

    .line 128
    :pswitch_0
    const-string p0, "android.widget.ProgressBar"

    .line 129
    .line 130
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 131
    .line 132
    .line 133
    iget-object p0, p2, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 134
    .line 135
    if-eqz p0, :cond_a

    .line 136
    .line 137
    iget-object p0, p2, Lio/flutter/view/d;->C:Ljava/lang/String;

    .line 138
    .line 139
    if-eqz p0, :cond_7

    .line 140
    .line 141
    :try_start_3
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 142
    .line 143
    .line 144
    move-result v4
    :try_end_3
    .catch Ljava/lang/NumberFormatException; {:try_start_3 .. :try_end_3} :catch_3

    .line 145
    :catch_3
    :cond_7
    iget-object p0, p2, Lio/flutter/view/d;->D:Ljava/lang/String;

    .line 146
    .line 147
    if-eqz p0, :cond_8

    .line 148
    .line 149
    :try_start_4
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 150
    .line 151
    .line 152
    move-result v5
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_4

    .line 153
    :catch_4
    :cond_8
    :try_start_5
    iget-object p0, p2, Lio/flutter/view/d;->r:Ljava/lang/String;

    .line 154
    .line 155
    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    .line 156
    .line 157
    .line 158
    move-result p0

    .line 159
    invoke-static {v6, v4, v5, p0}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    .line 160
    .line 161
    .line 162
    move-result-object p0

    .line 163
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V
    :try_end_5
    .catch Ljava/lang/NumberFormatException; {:try_start_5 .. :try_end_5} :catch_5

    .line 164
    .line 165
    .line 166
    goto :goto_4

    .line 167
    :catch_5
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 168
    .line 169
    if-lt p0, v2, :cond_9

    .line 170
    .line 171
    invoke-static {v1, v3, v3, v3}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    .line 172
    .line 173
    .line 174
    move-result-object p0

    .line 175
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 176
    .line 177
    .line 178
    goto :goto_4

    .line 179
    :cond_9
    invoke-static {v6, v3, v3, v3}, Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;->obtain(IFFF)Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;

    .line 180
    .line 181
    .line 182
    move-result-object p0

    .line 183
    invoke-virtual {p1, p0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setRangeInfo(Landroid/view/accessibility/AccessibilityNodeInfo$RangeInfo;)V

    .line 184
    .line 185
    .line 186
    :cond_a
    :goto_4
    return-void

    .line 187
    :pswitch_1
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 188
    .line 189
    .line 190
    invoke-virtual {p1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCanOpenPopup(Z)V

    .line 191
    .line 192
    .line 193
    return-void

    .line 194
    :pswitch_2
    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {p1, v6}, Landroid/view/accessibility/AccessibilityNodeInfo;->setCanOpenPopup(Z)V

    .line 198
    .line 199
    .line 200
    return-void

    .line 201
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
