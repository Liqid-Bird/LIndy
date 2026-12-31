.class public final Lat/noah/mindy_glass/LindyDayWidget;
.super Ldm0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:I

.field public final e:Ljava/lang/String;

.field public final f:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ldm0;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "lindy_w_day"

    .line 5
    .line 6
    iput-object v0, p0, Lat/noah/mindy_glass/LindyDayWidget;->b:Ljava/lang/String;

    .line 7
    .line 8
    const/16 v0, 0xfa

    .line 9
    .line 10
    iput v0, p0, Lat/noah/mindy_glass/LindyDayWidget;->c:I

    .line 11
    .line 12
    const/16 v0, 0xaa

    .line 13
    .line 14
    iput v0, p0, Lat/noah/mindy_glass/LindyDayWidget;->d:I

    .line 15
    .line 16
    const-string v0, "tab:indy"

    .line 17
    .line 18
    iput-object v0, p0, Lat/noah/mindy_glass/LindyDayWidget;->e:Ljava/lang/String;

    .line 19
    .line 20
    const/16 v0, 0x2c

    .line 21
    .line 22
    iput v0, p0, Lat/noah/mindy_glass/LindyDayWidget;->f:I

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final b(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;I)V
    .locals 11

    .line 1
    const-string v0, "day"

    .line 2
    .line 3
    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const-string p0, "Kein IndY-Tag in den n\u00e4chsten 7 Tagen"

    .line 10
    .line 11
    invoke-static {p1, p2, p0}, Ldm0;->h(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    const-string v1, "title"

    .line 16
    .line 17
    invoke-static {p1, v1}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    const-string v2, "t"

    .line 22
    .line 23
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-virtual {p2, v1, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 28
    .line 29
    .line 30
    const-string v1, "ds"

    .line 31
    .line 32
    invoke-static {p1, v1}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    const-string v2, "s"

    .line 37
    .line 38
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    invoke-virtual {p2, v1, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 43
    .line 44
    .line 45
    const-string v1, "dsd"

    .line 46
    .line 47
    invoke-static {p1, v1}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 48
    .line 49
    .line 50
    move-result v1

    .line 51
    const-string v2, "sc"

    .line 52
    .line 53
    const-string v3, ""

    .line 54
    .line 55
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v2

    .line 59
    const v4, -0x777778

    .line 60
    .line 61
    .line 62
    if-eqz v2, :cond_2

    .line 63
    .line 64
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 65
    .line 66
    .line 67
    move-result v5

    .line 68
    if-nez v5, :cond_1

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_1
    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 72
    .line 73
    .line 74
    move-result v4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 75
    :catch_0
    :cond_2
    :goto_0
    const-string v2, "setColorFilter"

    .line 76
    .line 77
    invoke-virtual {p2, v1, v2, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 78
    .line 79
    .line 80
    add-int/lit8 p4, p4, -0x46

    .line 81
    .line 82
    div-int/lit8 p4, p4, 0x20

    .line 83
    .line 84
    const/4 v1, 0x1

    .line 85
    const/4 v2, 0x4

    .line 86
    invoke-static {p4, v1, v2}, Lrg2;->a(III)I

    .line 87
    .line 88
    .line 89
    move-result v8

    .line 90
    const-string p4, "rows"

    .line 91
    .line 92
    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 93
    .line 94
    .line 95
    move-result-object v7

    .line 96
    const-string p4, "accent"

    .line 97
    .line 98
    invoke-virtual {p3, p4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p3

    .line 102
    const-string p4, "#FFFFB300"

    .line 103
    .line 104
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 105
    .line 106
    .line 107
    move-result p4

    .line 108
    if-eqz p3, :cond_4

    .line 109
    .line 110
    :try_start_1
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 111
    .line 112
    .line 113
    move-result v0

    .line 114
    if-nez v0, :cond_3

    .line 115
    .line 116
    goto :goto_1

    .line 117
    :cond_3
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 118
    .line 119
    .line 120
    move-result p4
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 121
    :catch_1
    :cond_4
    :goto_1
    move v9, p4

    .line 122
    const/4 v10, 0x0

    .line 123
    move-object v4, p0

    .line 124
    move-object v5, p1

    .line 125
    move-object v6, p2

    .line 126
    invoke-virtual/range {v4 .. v10}, Ldm0;->i(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONArray;IIZ)I

    .line 127
    .line 128
    .line 129
    move-result p0

    .line 130
    const-string p1, "none"

    .line 131
    .line 132
    invoke-static {v5, p1}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 133
    .line 134
    .line 135
    move-result p1

    .line 136
    if-nez p0, :cond_5

    .line 137
    .line 138
    const/4 p0, 0x0

    .line 139
    goto :goto_2

    .line 140
    :cond_5
    const/16 p0, 0x8

    .line 141
    .line 142
    :goto_2
    invoke-virtual {v6, p1, p0}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 143
    .line 144
    .line 145
    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyDayWidget;->e:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyDayWidget;->d:I

    .line 2
    .line 3
    return p0
.end method

.method public final e()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyDayWidget;->c:I

    .line 2
    .line 3
    return p0
.end method

.method public final f()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyDayWidget;->b:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final g()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyDayWidget;->f:I

    .line 2
    .line 3
    return p0
.end method
