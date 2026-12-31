.class public final synthetic Lba;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Laa0;


# instance fields
.field public final synthetic V:Ljava/lang/Object;

.field public final synthetic W:Lga;

.field public final synthetic X:Lf51;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Lga;Lf51;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lba;->V:Ljava/lang/Object;

    .line 5
    .line 6
    iput-object p2, p0, Lba;->W:Lga;

    .line 7
    .line 8
    iput-object p3, p0, Lba;->X:Lf51;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Throwable;

    .line 2
    .line 3
    check-cast p3, Lkp;

    .line 4
    .line 5
    sget-object p1, Lia;->l:Lmr1;

    .line 6
    .line 7
    iget-object p2, p0, Lba;->V:Ljava/lang/Object;

    .line 8
    .line 9
    if-eq p2, p1, :cond_0

    .line 10
    .line 11
    iget-object p1, p0, Lba;->W:Lga;

    .line 12
    .line 13
    iget-object p1, p1, Lga;->W:Ll90;

    .line 14
    .line 15
    iget-object p0, p0, Lba;->X:Lf51;

    .line 16
    .line 17
    iget-object p0, p0, Lf51;->V:Lkp;

    .line 18
    .line 19
    invoke-static {p1, p2, p0}, Leg2;->a(Ll90;Ljava/lang/Object;Lkp;)V

    .line 20
    .line 21
    .line 22
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 23
    .line 24
    return-object p0
.end method
