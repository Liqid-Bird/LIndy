.class public final Lnx;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lq30;


# instance fields
.field public final V:Lq30;


# direct methods
.method public constructor <init>(Lq30;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lnx;->V:Lq30;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 2

    .line 1
    new-instance v0, Lm01;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Lmt1;->a:Lmr1;

    .line 7
    .line 8
    iput-object v1, v0, Lm01;->V:Ljava/lang/Object;

    .line 9
    .line 10
    new-instance v1, Lmx;

    .line 11
    .line 12
    invoke-direct {v1, p0, v0, p1}, Lmx;-><init>(Lnx;Lm01;Lr30;)V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lnx;->V:Lq30;

    .line 16
    .line 17
    invoke-interface {p0, v1, p2}, Lq30;->n(Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    if-ne p0, p1, :cond_0

    .line 26
    .line 27
    return-object p0

    .line 28
    :cond_0
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 29
    .line 30
    return-object p0
.end method
