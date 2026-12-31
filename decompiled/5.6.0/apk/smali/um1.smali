.class public final Lum1;
.super Lnk0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lj90;


# instance fields
.field public final synthetic W:Lte1;

.field public final synthetic X:Lp60;


# direct methods
.method public constructor <init>(Lte1;Lp60;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lum1;->W:Lte1;

    .line 2
    .line 3
    iput-object p2, p0, Lum1;->X:Lp60;

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    invoke-direct {p0, p1}, Lnk0;-><init>(I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Lum1;->W:Lte1;

    .line 2
    .line 3
    iget-object v0, v0, Lte1;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Lqm1;

    .line 6
    .line 7
    iget-object p0, p0, Lum1;->X:Lp60;

    .line 8
    .line 9
    invoke-interface {v0, p0}, Lqm1;->a(Lp60;)V

    .line 10
    .line 11
    .line 12
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 13
    .line 14
    return-object p0
.end method
