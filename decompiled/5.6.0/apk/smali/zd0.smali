.class public abstract Lzd0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lcf1;

.field public static final b:Lcf1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lt1;

    .line 2
    .line 3
    const/4 v1, 0x5

    .line 4
    invoke-direct {v0, v1}, Lt1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, Lcf1;

    .line 8
    .line 9
    invoke-direct {v1, v0}, Lcf1;-><init>(Lj90;)V

    .line 10
    .line 11
    .line 12
    sput-object v1, Lzd0;->a:Lcf1;

    .line 13
    .line 14
    new-instance v0, Lt1;

    .line 15
    .line 16
    const/4 v1, 0x6

    .line 17
    invoke-direct {v0, v1}, Lt1;-><init>(I)V

    .line 18
    .line 19
    .line 20
    new-instance v1, Lcf1;

    .line 21
    .line 22
    invoke-direct {v1, v0}, Lcf1;-><init>(Lj90;)V

    .line 23
    .line 24
    .line 25
    sput-object v1, Lzd0;->b:Lcf1;

    .line 26
    .line 27
    return-void
.end method

.method public static a(Lzd1;Lzd1;)Ljava/util/ArrayList;
    .locals 5

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Lyd1;

    .line 7
    .line 8
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 9
    .line 10
    .line 11
    sget-object v2, Lde1;->e:Ltc1;

    .line 12
    .line 13
    sget-object v2, Lbe1;->PRIV:Lbe1;

    .line 14
    .line 15
    sget-object v3, Lde1;->e:Ltc1;

    .line 16
    .line 17
    invoke-static {v2, p0, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 18
    .line 19
    .line 20
    move-result-object v4

    .line 21
    invoke-virtual {v1, v4}, Lyd1;->a(Lde1;)V

    .line 22
    .line 23
    .line 24
    sget-object v4, Lbe1;->JPEG:Lbe1;

    .line 25
    .line 26
    invoke-static {v4, p1, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-virtual {v1, v4}, Lyd1;->a(Lde1;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    new-instance v1, Lyd1;

    .line 37
    .line 38
    invoke-direct {v1}, Lyd1;-><init>()V

    .line 39
    .line 40
    .line 41
    invoke-static {v2, p0, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    invoke-virtual {v1, p0}, Lyd1;->a(Lde1;)V

    .line 46
    .line 47
    .line 48
    sget-object p0, Lbe1;->JPEG_R:Lbe1;

    .line 49
    .line 50
    invoke-static {p0, p1, v3}, Lo00;->a(Lbe1;Lzd1;Ltc1;)Lde1;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    invoke-virtual {v1, p0}, Lyd1;->a(Lde1;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    return-object v0
.end method
