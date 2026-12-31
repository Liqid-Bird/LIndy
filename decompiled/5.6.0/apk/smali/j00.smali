.class public final Lj00;
.super Ll00;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final X:Lfj;

.field public final synthetic Y:Ln00;


# direct methods
.method public constructor <init>(Ln00;JLfj;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lj00;->Y:Ln00;

    .line 2
    .line 3
    invoke-direct {p0, p2, p3}, Ll00;-><init>(J)V

    .line 4
    .line 5
    .line 6
    iput-object p4, p0, Lj00;->X:Lfj;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget-object v0, p0, Lj00;->Y:Ln00;

    .line 2
    .line 3
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 4
    .line 5
    iget-object p0, p0, Lj00;->X:Lfj;

    .line 6
    .line 7
    invoke-virtual {p0, v0, v1}, Lfj;->C(Lnp;Lkotlin/Unit;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-super {p0}, Ll00;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    iget-object p0, p0, Lj00;->X:Lfj;

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    return-object p0
.end method
