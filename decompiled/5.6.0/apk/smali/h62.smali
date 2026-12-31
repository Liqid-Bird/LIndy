.class public final Lh62;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lit0;


# static fields
.field public static final a:Lh62;

.field public static final b:Li20;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lh62;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lh62;->a:Lh62;

    .line 7
    .line 8
    sget-object v0, Lyt1;->zza:Lyt1;

    .line 9
    .line 10
    new-instance v1, Llt1;

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-direct {v1, v2, v0}, Llt1;-><init>(ILyt1;)V

    .line 14
    .line 15
    .line 16
    const-class v0, Lau1;

    .line 17
    .line 18
    invoke-static {v0, v1}, Lgp;->r(Ljava/lang/Class;Llt1;)Ljava/util/HashMap;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    new-instance v1, Li20;

    .line 23
    .line 24
    invoke-static {v0}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    const-string v2, "api"

    .line 29
    .line 30
    invoke-direct {v1, v2, v0}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 31
    .line 32
    .line 33
    sput-object v1, Lh62;->b:Li20;

    .line 34
    .line 35
    return-void
.end method


# virtual methods
.method public final encode(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Lqi2;

    .line 2
    .line 3
    check-cast p2, Ljt0;

    .line 4
    .line 5
    sget-object p0, Lh62;->b:Li20;

    .line 6
    .line 7
    iget-object p1, p1, Lqi2;->a:Loi2;

    .line 8
    .line 9
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 10
    .line 11
    .line 12
    return-void
.end method
