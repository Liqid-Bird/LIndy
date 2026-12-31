.class public final Lf70;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Luy;

.field public b:I

.field public final c:Lzu;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 1
    return-void
.end method

.method public constructor <init>(Luy;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput v0, p0, Lf70;->b:I

    .line 6
    .line 7
    new-instance v0, Lzu;

    .line 8
    .line 9
    invoke-direct {v0}, Lzu;-><init>()V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lf70;->c:Lzu;

    .line 13
    .line 14
    iput-object p1, p0, Lf70;->a:Luy;

    .line 15
    .line 16
    return-void
.end method
