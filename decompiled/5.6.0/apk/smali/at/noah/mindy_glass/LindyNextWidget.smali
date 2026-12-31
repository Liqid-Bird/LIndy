.class public final Lat/noah/mindy_glass/LindyNextWidget;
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
    const-string v0, "lindy_w_next"

    .line 5
    .line 6
    iput-object v0, p0, Lat/noah/mindy_glass/LindyNextWidget;->b:Ljava/lang/String;

    .line 7
    .line 8
    const/16 v0, 0xfa

    .line 9
    .line 10
    iput v0, p0, Lat/noah/mindy_glass/LindyNextWidget;->c:I

    .line 11
    .line 12
    const/16 v0, 0xaa

    .line 13
    .line 14
    iput v0, p0, Lat/noah/mindy_glass/LindyNextWidget;->d:I

    .line 15
    .line 16
    const-string v0, "tab:indy"

    .line 17
    .line 18
    iput-object v0, p0, Lat/noah/mindy_glass/LindyNextWidget;->e:Ljava/lang/String;

    .line 19
    .line 20
    const/16 v0, 0x29

    .line 21
    .line 22
    iput v0, p0, Lat/noah/mindy_glass/LindyNextWidget;->f:I

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final b(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONObject;I)V
    .locals 9

    .line 1
    add-int/lit8 p4, p4, -0x34

    .line 2
    .line 3
    div-int/lit8 p4, p4, 0x2a

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    const/4 v1, 0x4

    .line 7
    invoke-static {p4, v0, v1}, Lrg2;->a(III)I

    .line 8
    .line 9
    .line 10
    move-result v6

    .line 11
    const-string p4, "next"

    .line 12
    .line 13
    invoke-virtual {p3, p4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 14
    .line 15
    .line 16
    move-result-object v5

    .line 17
    const-string p4, "accent"

    .line 18
    .line 19
    const-string v0, ""

    .line 20
    .line 21
    invoke-virtual {p3, p4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p3

    .line 25
    const-string p4, "#FFFFB300"

    .line 26
    .line 27
    invoke-static {p4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    move-result p4

    .line 31
    if-eqz p3, :cond_1

    .line 32
    .line 33
    :try_start_0
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-nez v0, :cond_0

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    move-result p4
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    :catch_0
    :cond_1
    :goto_0
    move v7, p4

    .line 45
    const/4 v8, 0x1

    .line 46
    move-object v2, p0

    .line 47
    move-object v3, p1

    .line 48
    move-object v4, p2

    .line 49
    invoke-virtual/range {v2 .. v8}, Ldm0;->i(Landroid/content/Context;Landroid/widget/RemoteViews;Lorg/json/JSONArray;IIZ)I

    .line 50
    .line 51
    .line 52
    move-result p0

    .line 53
    if-nez p0, :cond_2

    .line 54
    .line 55
    const-string p0, "Keine Eintr\u00e4ge in den n\u00e4chsten Tagen"

    .line 56
    .line 57
    invoke-static {v3, v4, p0}, Ldm0;->h(Landroid/content/Context;Landroid/widget/RemoteViews;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    :cond_2
    return-void
.end method

.method public final c()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyNextWidget;->e:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final d()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyNextWidget;->d:I

    .line 2
    .line 3
    return p0
.end method

.method public final e()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyNextWidget;->c:I

    .line 2
    .line 3
    return p0
.end method

.method public final f()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lat/noah/mindy_glass/LindyNextWidget;->b:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public final g()I
    .locals 0

    .line 1
    iget p0, p0, Lat/noah/mindy_glass/LindyNextWidget;->f:I

    .line 2
    .line 3
    return p0
.end method
