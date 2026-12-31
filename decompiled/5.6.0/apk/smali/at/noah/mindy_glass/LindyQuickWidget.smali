.class public final Lat/noah/mindy_glass/LindyQuickWidget;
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
    const-string v0, "lindy_w_quick"

    .line 5
    .line 6
    iput-object v0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->b:Ljava/lang/String;

    .line 7
    .line 8
    const/16 v0, 0x96

    .line 9
    .line 10
    iput v0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->c:I

    .line 11
    .line 12
    iput v0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->d:I

    .line 13
    .line 14
    const-string v0, "new_entry"

    .line 15
    .line 16
    iput-object v0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->e:Ljava/lang/String;

    .line 17
    .line 18
    const/16 v0, 0x2b

    .line 19
    .line 20
    iput v0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->f:I

    .line 21
    .line 22
    return-void
.end method


# virtual methods
.method public final b(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;I)V
    .locals 4

    .line 1
    const-string p0, "quick"

    .line 2
    .line 3
    invoke-virtual {p3, p0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-static {p3}, Lhf2;->a(Lorg/json/JSONObject;)I

    .line 8
    .line 9
    .line 10
    move-result p3

    .line 11
    const-string v0, "qt"

    .line 12
    .line 13
    invoke-static {p1, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const-string v1, ""

    .line 18
    .line 19
    if-eqz p0, :cond_0

    .line 20
    .line 21
    const-string v2, "t"

    .line 22
    .line 23
    invoke-virtual {p0, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    if-nez v2, :cond_1

    .line 28
    .line 29
    :cond_0
    move-object v2, v1

    .line 30
    :cond_1
    invoke-virtual {p2, v0, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 31
    .line 32
    .line 33
    const-string v0, "qs"

    .line 34
    .line 35
    invoke-static {p1, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    move-result v2

    .line 39
    if-eqz p0, :cond_3

    .line 40
    .line 41
    const-string v3, "s"

    .line 42
    .line 43
    invoke-virtual {p0, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    if-nez p0, :cond_2

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_2
    move-object v1, p0

    .line 51
    :cond_3
    :goto_0
    invoke-virtual {p2, v2, v1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 52
    .line 53
    .line 54
    const-string p0, "qbb"

    .line 55
    .line 56
    invoke-static {p1, p0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 57
    .line 58
    .line 59
    move-result p0

    .line 60
    const-string v1, "setColorFilter"

    .line 61
    .line 62
    invoke-virtual {p2, p0, v1, p3}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    .line 63
    .line 64
    .line 65
    const-string p0, "qb"

    .line 66
    .line 67
    invoke-static {p1, p0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    move-result p0

    .line 71
    invoke-static {p3}, Lhf2;->c(I)I

    .line 72
    .line 73
    .line 74
    move-result p3

    .line 75
    invoke-virtual {p2, p0, p3}, Landroid/widget/RemoteViews;->setTextColor(II)V

    .line 76
    .line 77
    .line 78
    invoke-static {p1, v0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 79
    .line 80
    .line 81
    move-result p0

    .line 82
    const/16 p3, 0xaa

    .line 83
    .line 84
    if-lt p4, p3, :cond_4

    .line 85
    .line 86
    const/4 p3, 0x0

    .line 87
    goto :goto_1

    .line 88
    :cond_4
    const/16 p3, 0x8

    .line 89
    .line 90
    :goto_1
    invoke-virtual {p2, p0, p3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 91
    .line 92
    .line 93
    const-string p0, "qpause"

    .line 94
    .line 95
    invoke-static {p1, p0}, Ldm0;->j(Landroid/content/Context;Ljava/lang/String;)I

    .line 96
    .line 97
    .line 98
    move-result p0

    .line 99
    const/16 p3, 0x2f

    .line 100
    .line 101
    invoke-static {p1, p3}, Lhf2;->d(Landroid/content/Context;I)Landroid/app/PendingIntent;

    .line 102
    .line 103
    .line 104
    move-result-object p1

    .line 105
    invoke-virtual {p2, p0, p1}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 106
    .line 107
    .line 108
    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->e:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->d:I

    .line 2
    .line 3
    return p0
.end method

.method public final e()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->c:I

    .line 2
    .line 3
    return p0
.end method

.method public final f()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->b:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final g()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyQuickWidget;->f:I

    .line 2
    .line 3
    return p0
.end method
