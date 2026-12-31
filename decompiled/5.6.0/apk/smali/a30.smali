.class public final La30;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Low0;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lz90;

.field public final synthetic X:Li1;


# direct methods
.method public constructor <init>(ILz90;Li1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, La30;->V:I

    .line 5
    .line 6
    iput-object p2, p0, La30;->W:Lz90;

    .line 7
    .line 8
    iput-object p3, p0, La30;->X:Li1;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(IILandroid/content/Intent;)Z
    .locals 1

    .line 1
    iget v0, p0, La30;->V:I

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    iget-object p1, p0, La30;->W:Lz90;

    .line 6
    .line 7
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 8
    .line 9
    .line 10
    move-result-object p2

    .line 11
    invoke-interface {p1, p2, p3}, Lz90;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, La30;->X:Li1;

    .line 15
    .line 16
    check-cast p1, Lx40;

    .line 17
    .line 18
    iget-object p1, p1, Lx40;->d:Ljava/util/HashSet;

    .line 19
    .line 20
    invoke-virtual {p1, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    const/4 p0, 0x1

    .line 24
    return p0

    .line 25
    :cond_0
    const/4 p0, 0x0

    .line 26
    return p0
.end method
