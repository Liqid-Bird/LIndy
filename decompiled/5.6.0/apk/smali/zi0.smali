.class public final Lzi0;
.super Lvi0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final Z:Lf51;

.field public final synthetic a0:Lej0;


# direct methods
.method public constructor <init>(Lej0;Lf51;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lzi0;->a0:Lej0;

    .line 2
    .line 3
    invoke-direct {p0}, Lzn0;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p2, p0, Lzi0;->Z:Lf51;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final m()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final n(Ljava/lang/Throwable;)V
    .locals 2

    .line 1
    iget-object p1, p0, Lzi0;->a0:Lej0;

    .line 2
    .line 3
    invoke-virtual {p1}, Lej0;->L()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    instance-of v1, v0, Lcn;

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-static {v0}, Ldt1;->a(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    :goto_0
    iget-object p0, p0, Lzi0;->Z:Lf51;

    .line 17
    .line 18
    invoke-virtual {p0, p1, v0}, Lf51;->h(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    return-void
.end method
