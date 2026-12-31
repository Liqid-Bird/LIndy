.class public final Lmp;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljp;


# instance fields
.field public final V:Ll90;

.field public final W:Ljp;


# direct methods
.method public constructor <init>(Ljp;Ll90;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p2, p0, Lmp;->V:Ll90;

    .line 8
    .line 9
    instance-of p2, p1, Lmp;

    .line 10
    .line 11
    if-eqz p2, :cond_0

    .line 12
    .line 13
    check-cast p1, Lmp;

    .line 14
    .line 15
    iget-object p1, p1, Lmp;->W:Ljp;

    .line 16
    .line 17
    :cond_0
    iput-object p1, p0, Lmp;->W:Ljp;

    .line 18
    .line 19
    return-void
.end method
