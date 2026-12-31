.class public final Lws1;
.super Lqs1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final transient a0:Lat1;

.field public final transient b0:Lys1;


# direct methods
.method public constructor <init>(Lat1;Lys1;)V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lur1;-><init>(I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lws1;->a0:Lat1;

    .line 6
    .line 7
    iput-object p2, p0, Lws1;->b0:Lys1;

    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final a([Ljava/lang/Object;)I
    .locals 0

    .line 1
    iget-object p0, p0, Lws1;->b0:Lys1;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lcs1;->a([Ljava/lang/Object;)I

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .locals 0

    .line 1
    iget-object p0, p0, Lws1;->a0:Lat1;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lat1;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const/4 p0, 0x1

    .line 10
    return p0

    .line 11
    :cond_0
    const/4 p0, 0x0

    .line 12
    return p0
.end method

.method public final synthetic iterator()Ljava/util/Iterator;
    .locals 1

    .line 1
    iget-object p0, p0, Lws1;->b0:Lys1;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p0, v0}, Lcs1;->k(I)Lwr1;

    .line 5
    .line 6
    .line 7
    move-result-object p0

    .line 8
    return-object p0
.end method

.method public final size()I
    .locals 0

    .line 1
    iget-object p0, p0, Lws1;->a0:Lat1;

    .line 2
    .line 3
    iget p0, p0, Lat1;->a0:I

    .line 4
    .line 5
    return p0
.end method
