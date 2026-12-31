.class public abstract Lc90;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lk5;

.field public final b:Lzm;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    invoke-static {v0}, Lmv1;->b(I)Lk5;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    iput-object v0, p0, Lc90;->a:Lk5;

    .line 10
    .line 11
    new-instance v0, Lzm;

    .line 12
    .line 13
    invoke-direct {v0}, Lzm;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lc90;->b:Lzm;

    .line 17
    .line 18
    return-void
.end method
