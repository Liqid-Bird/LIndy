.class public final Lcl;
.super Lvi0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lbl;


# instance fields
.field public final Z:Lej0;


# direct methods
.method public constructor <init>(Lej0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lzn0;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcl;->Z:Lej0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Throwable;)Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Lvi0;->l()Lej0;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-virtual {p0, p1}, Lej0;->D(Ljava/lang/Throwable;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    return p0
.end method

.method public final m()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final n(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    iget-object p1, p0, Lcl;->Z:Lej0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lvi0;->l()Lej0;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-virtual {p1, p0}, Lej0;->z(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    return-void
.end method
