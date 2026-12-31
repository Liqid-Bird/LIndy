.class public final Lbh;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lcg;

.field public final b:Lhc1;

.field public final c:Lcf1;


# direct methods
.method public constructor <init>(Lcg;Lhc1;)V
    .locals 0

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lbh;->a:Lcg;

    .line 8
    .line 9
    iput-object p2, p0, Lbh;->b:Lhc1;

    .line 10
    .line 11
    new-instance p1, Ly1;

    .line 12
    .line 13
    const/4 p2, 0x4

    .line 14
    invoke-direct {p1, p2, p0}, Ly1;-><init>(ILjava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    new-instance p2, Lcf1;

    .line 18
    .line 19
    invoke-direct {p2, p1}, Lcf1;-><init>(Lj90;)V

    .line 20
    .line 21
    .line 22
    iput-object p2, p0, Lbh;->c:Lcf1;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final a()Lrz0;
    .locals 0

    .line 1
    iget-object p0, p0, Lbh;->c:Lcf1;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lrz0;

    .line 8
    .line 9
    return-object p0
.end method
