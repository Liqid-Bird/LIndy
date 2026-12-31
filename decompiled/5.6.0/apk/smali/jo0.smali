.class public final Ljo0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic V:Lzm;

.field public final synthetic W:Lko0;


# direct methods
.method public constructor <init>(Lzm;Lko0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ljo0;->V:Lzm;

    .line 5
    .line 6
    iput-object p2, p0, Ljo0;->W:Lko0;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    check-cast p1, Ljava/lang/Throwable;

    .line 2
    .line 3
    iget-object p1, p0, Ljo0;->W:Lko0;

    .line 4
    .line 5
    iget-object v0, p1, Lko0;->h:Lzm;

    .line 6
    .line 7
    iget-object p0, p0, Ljo0;->V:Lzm;

    .line 8
    .line 9
    if-eq p0, v0, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    iput-object p0, p1, Lko0;->h:Lzm;

    .line 14
    .line 15
    :goto_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 16
    .line 17
    return-object p0
.end method
