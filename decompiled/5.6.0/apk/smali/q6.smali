.class public final Lq6;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lit0;


# static fields
.field public static final a:Lq6;

.field public static final b:Li20;

.field public static final c:Li20;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lq6;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lq6;->a:Lq6;

    .line 7
    .line 8
    const-string v0, "clientType"

    .line 9
    .line 10
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lq6;->b:Li20;

    .line 15
    .line 16
    const-string v0, "androidClientInfo"

    .line 17
    .line 18
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sput-object v0, Lq6;->c:Li20;

    .line 23
    .line 24
    return-void
.end method


# virtual methods
.method public final encode(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 1
    check-cast p1, Lsl;

    .line 2
    .line 3
    check-cast p2, Ljt0;

    .line 4
    .line 5
    move-object p0, p1

    .line 6
    check-cast p0, Le7;

    .line 7
    .line 8
    iget-object p0, p0, Le7;->a:Lrl;

    .line 9
    .line 10
    sget-object v0, Lq6;->b:Li20;

    .line 11
    .line 12
    invoke-interface {p2, v0, p0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 13
    .line 14
    .line 15
    check-cast p1, Le7;

    .line 16
    .line 17
    iget-object p0, p1, Le7;->b:Lw6;

    .line 18
    .line 19
    sget-object p1, Lq6;->c:Li20;

    .line 20
    .line 21
    invoke-interface {p2, p1, p0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 22
    .line 23
    .line 24
    return-void
.end method
