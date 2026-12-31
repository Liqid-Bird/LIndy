.class public final Lzs;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lb4;

.field public final b:Lzs;


# direct methods
.method public constructor <init>(Lb4;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p0, p0, Lzs;->b:Lzs;

    .line 5
    .line 6
    iput-object p1, p0, Lzs;->a:Lb4;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()Lre;
    .locals 0

    .line 1
    iget-object p0, p0, Lzs;->a:Lb4;

    .line 2
    .line 3
    iget-object p0, p0, Lb4;->X:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Ljg;

    .line 6
    .line 7
    invoke-static {p0}, Lmg2;->a(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0}, Ljg;->b()Lre;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    invoke-static {p0}, Lmg2;->a(Ljava/lang/Object;)V

    .line 15
    .line 16
    .line 17
    return-object p0
.end method
