.class public final Lzg;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lp21;


# instance fields
.field public final synthetic b:J


# direct methods
.method public constructor <init>(J)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lzg;->b:J

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final a(Lyg;)Lo21;
    .locals 0

    .line 1
    iget p0, p1, Lyg;->a:I

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    if-ne p0, p1, :cond_0

    .line 5
    .line 6
    sget-object p0, Lo21;->d:Lo21;

    .line 7
    .line 8
    return-object p0

    .line 9
    :cond_0
    sget-object p0, Lo21;->e:Lo21;

    .line 10
    .line 11
    return-object p0
.end method

.method public final b()J
    .locals 2

    .line 1
    iget-wide v0, p0, Lzg;->b:J

    .line 2
    .line 3
    return-wide v0
.end method
