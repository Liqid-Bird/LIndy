.class public final Lp6;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lit0;


# static fields
.field public static final a:Lp6;

.field public static final b:Li20;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lp6;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lp6;->a:Lp6;

    .line 7
    .line 8
    const-string v0, "logRequest"

    .line 9
    .line 10
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lp6;->b:Li20;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final encode(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lk9;

    .line 2
    .line 3
    check-cast p2, Ljt0;

    .line 4
    .line 5
    check-cast p1, Lz6;

    .line 6
    .line 7
    iget-object p0, p1, Lz6;->a:Ljava/util/ArrayList;

    .line 8
    .line 9
    sget-object p1, Lp6;->b:Li20;

    .line 10
    .line 11
    invoke-interface {p2, p1, p0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 12
    .line 13
    .line 14
    return-void
.end method
