.class public final Lo61;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Le31;

.field public final b:Lx0;


# direct methods
.method public constructor <init>(Llt;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Le31;

    .line 5
    .line 6
    invoke-direct {v0}, Le31;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lo61;->a:Le31;

    .line 10
    .line 11
    new-instance v1, Lx0;

    .line 12
    .line 13
    const/4 v5, 0x0

    .line 14
    const/4 v6, 0x2

    .line 15
    const-string v3, "flutter/settings"

    .line 16
    .line 17
    sget-object v4, Lqi0;->a:Lqi0;

    .line 18
    .line 19
    move-object v2, p1

    .line 20
    invoke-direct/range {v1 .. v6}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 21
    .line 22
    .line 23
    iput-object v1, p0, Lo61;->b:Lx0;

    .line 24
    .line 25
    return-void
.end method
