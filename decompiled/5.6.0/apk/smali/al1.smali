.class public final Lal1;
.super Lah2;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/lang/Object;

.field public final b:Lel1;

.field public final c:Lmo2;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lel1;Lmo2;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lal1;->a:Ljava/lang/Object;

    .line 5
    .line 6
    iput-object p2, p0, Lal1;->b:Lel1;

    .line 7
    .line 8
    iput-object p3, p0, Lal1;->c:Lmo2;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lal1;->a:Ljava/lang/Object;

    .line 2
    .line 3
    return-object p0
.end method

.method public final b(Ljava/lang/String;Ll90;)Lah2;
    .locals 2

    .line 1
    iget-object v0, p0, Lal1;->a:Ljava/lang/Object;

    .line 2
    .line 3
    invoke-interface {p2, v0}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p2

    .line 7
    check-cast p2, Ljava/lang/Boolean;

    .line 8
    .line 9
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    .line 10
    .line 11
    .line 12
    move-result p2

    .line 13
    if-eqz p2, :cond_0

    .line 14
    .line 15
    return-object p0

    .line 16
    :cond_0
    new-instance p2, Lu10;

    .line 17
    .line 18
    iget-object v1, p0, Lal1;->c:Lmo2;

    .line 19
    .line 20
    iget-object p0, p0, Lal1;->b:Lel1;

    .line 21
    .line 22
    invoke-direct {p2, v0, p1, v1, p0}, Lu10;-><init>(Ljava/lang/Object;Ljava/lang/String;Lmo2;Lel1;)V

    .line 23
    .line 24
    .line 25
    return-object p2
.end method
