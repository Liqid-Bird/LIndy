.class public final Lev;
.super Lq00;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final Y:Lev;


# instance fields
.field public X:Ltp;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Lev;

    .line 2
    .line 3
    sget v2, Lpf1;->c:I

    .line 4
    .line 5
    sget v3, Lpf1;->d:I

    .line 6
    .line 7
    sget-wide v4, Lpf1;->e:J

    .line 8
    .line 9
    sget-object v6, Lpf1;->a:Ljava/lang/String;

    .line 10
    .line 11
    invoke-direct {v0}, Lnp;-><init>()V

    .line 12
    .line 13
    .line 14
    new-instance v1, Ltp;

    .line 15
    .line 16
    invoke-direct/range {v1 .. v6}, Ltp;-><init>(IIJLjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    iput-object v1, v0, Lev;->X:Ltp;

    .line 20
    .line 21
    sput-object v0, Lev;->Y:Lev;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final close()V
    .locals 1

    .line 1
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 2
    .line 3
    const-string v0, "Dispatchers.Default cannot be closed"

    .line 4
    .line 5
    invoke-direct {p0, v0}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    throw p0
.end method

.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "Dispatchers.Default"

    .line 2
    .line 3
    return-object p0
.end method

.method public final x(Lkp;Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lev;->X:Ltp;

    .line 2
    .line 3
    const/4 p1, 0x0

    .line 4
    invoke-virtual {p0, p2, p1}, Ltp;->b(Ljava/lang/Runnable;Z)V

    .line 5
    .line 6
    .line 7
    return-void
.end method
