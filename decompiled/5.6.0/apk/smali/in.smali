.class public final synthetic Lin;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lvl0;


# instance fields
.field public final synthetic V:Lut0;

.field public final synthetic W:Lrn;


# direct methods
.method public synthetic constructor <init>(Lut0;Lrn;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lin;->V:Lut0;

    .line 5
    .line 6
    iput-object p2, p0, Lin;->W:Lrn;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final n(Lyl0;Ljl0;)V
    .locals 0

    .line 1
    sget-object p1, Ljl0;->ON_CREATE:Ljl0;

    .line 2
    .line 3
    if-ne p2, p1, :cond_0

    .line 4
    .line 5
    iget-object p1, p0, Lin;->W:Lrn;

    .line 6
    .line 7
    invoke-static {p1}, Ll1;->h(Lrn;)Landroid/window/OnBackInvokedDispatcher;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lin;->V:Lut0;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Lut0;->b(Landroid/window/OnBackInvokedDispatcher;)V

    .line 17
    .line 18
    .line 19
    :cond_0
    return-void
.end method
