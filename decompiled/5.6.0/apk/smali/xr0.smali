.class public final Lxr0;
.super Lfr;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    .line 19
    sget-object p1, Ler;->b:Ler;

    invoke-direct {p0, p1}, Lxr0;-><init>(Lfr;)V

    return-void
.end method

.method public constructor <init>(Lfr;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Lfr;-><init>()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Lfr;->a:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Ljava/util/LinkedHashMap;

    .line 10
    .line 11
    iget-object p1, p1, Lfr;->a:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p1, Ljava/util/LinkedHashMap;

    .line 14
    .line 15
    invoke-interface {p0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method
