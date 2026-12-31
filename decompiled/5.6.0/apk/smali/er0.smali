.class public final synthetic Ler0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lv90;


# instance fields
.field public final synthetic V:Lgr0;


# direct methods
.method public synthetic constructor <init>(Lgr0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ler0;->V:Lgr0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final c(Ljava/util/ArrayList;Ljava/lang/Object;Ljava/lang/Integer;Ljava/lang/Integer;)V
    .locals 4

    .line 1
    check-cast p2, [B

    .line 2
    .line 3
    iget-object p0, p0, Ler0;->V:Lgr0;

    .line 4
    .line 5
    iget-object p0, p0, Lgr0;->W:Lc9;

    .line 6
    .line 7
    new-instance v0, Lbv0;

    .line 8
    .line 9
    const-string v1, "name"

    .line 10
    .line 11
    const-string v2, "barcode"

    .line 12
    .line 13
    invoke-direct {v0, v1, v2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    new-instance v1, Lbv0;

    .line 17
    .line 18
    const-string v2, "data"

    .line 19
    .line 20
    invoke-direct {v1, v2, p1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    new-instance p1, Lbv0;

    .line 24
    .line 25
    const-string v2, "bytes"

    .line 26
    .line 27
    invoke-direct {p1, v2, p2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 28
    .line 29
    .line 30
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    .line 31
    .line 32
    .line 33
    move-result p2

    .line 34
    int-to-double p2, p2

    .line 35
    invoke-static {p2, p3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 36
    .line 37
    .line 38
    move-result-object p2

    .line 39
    new-instance p3, Lbv0;

    .line 40
    .line 41
    const-string v2, "width"

    .line 42
    .line 43
    invoke-direct {p3, v2, p2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p4}, Ljava/lang/Integer;->intValue()I

    .line 47
    .line 48
    .line 49
    move-result p2

    .line 50
    int-to-double v2, p2

    .line 51
    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    .line 52
    .line 53
    .line 54
    move-result-object p2

    .line 55
    new-instance p4, Lbv0;

    .line 56
    .line 57
    const-string v2, "height"

    .line 58
    .line 59
    invoke-direct {p4, v2, p2}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 60
    .line 61
    .line 62
    filled-new-array {p1, p3, p4}, [Lbv0;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-static {p1}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    new-instance p2, Lbv0;

    .line 71
    .line 72
    const-string p3, "image"

    .line 73
    .line 74
    invoke-direct {p2, p3, p1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 75
    .line 76
    .line 77
    filled-new-array {v0, v1, p2}, [Lbv0;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    invoke-static {p1}, Lbp0;->c([Lbv0;)Ljava/util/Map;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    invoke-virtual {p0, p1}, Lc9;->c(Ljava/util/Map;)V

    .line 86
    .line 87
    .line 88
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 89
    .line 90
    return-void
.end method
