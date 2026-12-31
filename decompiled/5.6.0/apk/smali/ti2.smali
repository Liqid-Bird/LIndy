.class public abstract Lti2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public static a()Ly3;
    .locals 4

    .line 1
    new-instance v0, Len;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, -0x1

    .line 5
    const/4 v3, 0x0

    .line 6
    invoke-direct {v0, v2, v2, v3, v1}, Len;-><init>(IIIZ)V

    .line 7
    .line 8
    .line 9
    new-instance v1, Ly3;

    .line 10
    .line 11
    invoke-direct {v1, v0, v3}, Ly3;-><init>(Len;Z)V

    .line 12
    .line 13
    .line 14
    iput-boolean v3, v1, Ly3;->X:Z

    .line 15
    .line 16
    return-object v1
.end method
