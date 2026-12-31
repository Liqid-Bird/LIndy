.class public final Lli1;
.super Lnp;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final X:Lli1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lli1;

    .line 2
    .line 3
    invoke-direct {v0}, Lnp;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lli1;->X:Lli1;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .locals 0

    .line 1
    const-string p0, "Dispatchers.IO"

    .line 2
    .line 3
    return-object p0
.end method

.method public final x(Lkp;Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    sget-object p0, Lev;->Y:Lev;

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    iget-object p0, p0, Lev;->X:Ltp;

    .line 5
    .line 6
    invoke-virtual {p0, p2, p1}, Ltp;->b(Ljava/lang/Runnable;Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final z(I)Lnp;
    .locals 1

    .line 1
    invoke-static {p1}, Lff2;->a(I)V

    .line 2
    .line 3
    .line 4
    sget v0, Lpf1;->d:I

    .line 5
    .line 6
    if-lt p1, v0, :cond_0

    .line 7
    .line 8
    return-object p0

    .line 9
    :cond_0
    invoke-super {p0, p1}, Lnp;->z(I)Lnp;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method
