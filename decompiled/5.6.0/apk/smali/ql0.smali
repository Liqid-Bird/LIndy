.class public final Lql0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lxl0;


# instance fields
.field public final V:Lrl0;

.field public final W:Lyl0;


# direct methods
.method public constructor <init>(Lyl0;Lrl0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lql0;->W:Lyl0;

    .line 5
    .line 6
    iput-object p2, p0, Lql0;->V:Lrl0;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public onDestroy(Lyl0;)V
    .locals 0
    .annotation runtime Lau0;
        value = .enum Ljl0;->ON_DESTROY:Ljl0;
    .end annotation

    .line 1
    iget-object p0, p0, Lql0;->V:Lrl0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lrl0;->l(Lyl0;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onStart(Lyl0;)V
    .locals 0
    .annotation runtime Lau0;
        value = .enum Ljl0;->ON_START:Ljl0;
    .end annotation

    .line 1
    iget-object p0, p0, Lql0;->V:Lrl0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lrl0;->g(Lyl0;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public onStop(Lyl0;)V
    .locals 0
    .annotation runtime Lau0;
        value = .enum Ljl0;->ON_STOP:Ljl0;
    .end annotation

    .line 1
    iget-object p0, p0, Lql0;->V:Lrl0;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lrl0;->h(Lyl0;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
