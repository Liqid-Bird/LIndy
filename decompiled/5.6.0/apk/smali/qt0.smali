.class public final synthetic Lqt0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public final synthetic V:Lll0;

.field public final synthetic W:Lcv;


# direct methods
.method public synthetic constructor <init>(Lll0;Lcv;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lqt0;->V:Lll0;

    .line 5
    .line 6
    iput-object p2, p0, Lqt0;->W:Lcv;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 1
    iget-object v0, p0, Lqt0;->V:Lll0;

    .line 2
    .line 3
    iget-object p0, p0, Lqt0;->W:Lcv;

    .line 4
    .line 5
    invoke-virtual {v0, p0}, Lll0;->b(Lxl0;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method
