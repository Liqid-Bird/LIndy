.class public final synthetic Lbj1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lly0;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lcj1;


# direct methods
.method public synthetic constructor <init>(Lcj1;I)V
    .locals 0

    .line 1
    iput p2, p0, Lbj1;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lbj1;->W:Lcj1;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lbj1;->V:I

    .line 2
    .line 3
    iget-object p0, p0, Lbj1;->W:Lcj1;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    iget-object p0, p0, Lcj1;->d:Lok0;

    .line 9
    .line 10
    invoke-interface {p0}, Lok0;->getValue()Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    check-cast p0, Lgf;

    .line 15
    .line 16
    iget-object p0, p0, Lgf;->b:Ljava/util/Map;

    .line 17
    .line 18
    return-object p0

    .line 19
    :pswitch_0
    iget-object v0, p0, Lcj1;->a:Ll90;

    .line 20
    .line 21
    iget-object p0, p0, Lcj1;->d:Lok0;

    .line 22
    .line 23
    invoke-interface {p0}, Lok0;->getValue()Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Lgf;

    .line 28
    .line 29
    iget-object p0, p0, Lgf;->a:Lbf;

    .line 30
    .line 31
    invoke-interface {v0, p0}, Ll90;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    check-cast p0, Llf;

    .line 36
    .line 37
    return-object p0

    .line 38
    nop

    .line 39
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
