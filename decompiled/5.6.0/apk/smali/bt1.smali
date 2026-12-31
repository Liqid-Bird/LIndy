.class public abstract Lbt1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    return-void
.end method

.method public static final a(Lq30;)Lq30;
    .locals 1

    .line 1
    instance-of v0, p0, Lrb1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    instance-of v0, p0, Lnx;

    .line 7
    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    return-object p0

    .line 11
    :cond_1
    new-instance v0, Lnx;

    .line 12
    .line 13
    invoke-direct {v0, p0}, Lnx;-><init>(Lq30;)V

    .line 14
    .line 15
    .line 16
    return-object v0
.end method
