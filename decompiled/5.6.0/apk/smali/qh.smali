.class public final Lqh;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic Z:Lm01;

.field public final synthetic a0:Lm01;

.field public final synthetic b0:Lo2;


# direct methods
.method public constructor <init>(Lm01;Lm01;Lo2;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lqh;->Z:Lm01;

    .line 2
    .line 3
    iput-object p2, p0, Lqh;->a0:Lm01;

    .line 4
    .line 5
    iput-object p3, p0, Lqh;->b0:Lo2;

    .line 6
    .line 7
    const/4 p1, 0x1

    .line 8
    invoke-direct {p0, p1, p4}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lkotlin/coroutines/Continuation;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Lqh;->i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, Lqh;

    .line 8
    .line 9
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Lqh;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final i(Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 3

    .line 1
    new-instance v0, Lqh;

    .line 2
    .line 3
    iget-object v1, p0, Lqh;->a0:Lm01;

    .line 4
    .line 5
    iget-object v2, p0, Lqh;->b0:Lo2;

    .line 6
    .line 7
    iget-object p0, p0, Lqh;->Z:Lm01;

    .line 8
    .line 9
    invoke-direct {v0, p0, v1, v2, p1}, Lqh;-><init>(Lm01;Lm01;Lo2;Lkotlin/coroutines/Continuation;)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 1
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    const-string p1, "tryOpenCamera: 3000ms elapsed"

    .line 8
    .line 9
    const-string v0, "CXCP"

    .line 10
    .line 11
    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 12
    .line 13
    .line 14
    iget-object p1, p0, Lqh;->Z:Lm01;

    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    iput-object v1, p1, Lm01;->V:Ljava/lang/Object;

    .line 18
    .line 19
    iget-object p1, p0, Lqh;->a0:Lm01;

    .line 20
    .line 21
    iget-object p1, p1, Lm01;->V:Ljava/lang/Object;

    .line 22
    .line 23
    if-eqz p1, :cond_0

    .line 24
    .line 25
    const-string p1, "tryOpenCamera: openCamera() timed out"

    .line 26
    .line 27
    invoke-static {v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 28
    .line 29
    .line 30
    iget-object p0, p0, Lqh;->b0:Lo2;

    .line 31
    .line 32
    invoke-virtual {p0}, Lo2;->a()V

    .line 33
    .line 34
    .line 35
    new-instance p0, Lcu0;

    .line 36
    .line 37
    new-instance p1, Lte;

    .line 38
    .line 39
    const/16 v0, 0xd

    .line 40
    .line 41
    invoke-direct {p1, v0}, Lte;-><init>(I)V

    .line 42
    .line 43
    .line 44
    const/4 v0, 0x1

    .line 45
    invoke-direct {p0, v1, p1, v0}, Lcu0;-><init>(Lo2;Lte;I)V

    .line 46
    .line 47
    .line 48
    return-object p0

    .line 49
    :cond_0
    return-object v1
.end method
