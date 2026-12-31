.class public final synthetic Lae0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljx;


# instance fields
.field public final synthetic V:Lbe0;

.field public final synthetic W:Lrg1;


# direct methods
.method public synthetic constructor <init>(Lbe0;Lrg1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lae0;->V:Lbe0;

    .line 5
    .line 6
    iput-object p2, p0, Lae0;->W:Lrg1;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final b()V
    .locals 1

    .line 1
    iget-object v0, p0, Lae0;->W:Lrg1;

    .line 2
    .line 3
    iget-object p0, p0, Lae0;->V:Lbe0;

    .line 4
    .line 5
    iget-object p0, p0, Lbe0;->X:Landroid/os/Handler;

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
