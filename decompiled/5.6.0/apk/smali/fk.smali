.class public final Lfk;
.super Lap;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public Y:Lm01;

.field public Z:Lm01;

.field public synthetic a0:Ljava/lang/Object;

.field public final synthetic b0:Lgk;

.field public c0:I


# direct methods
.method public constructor <init>(Lgk;Lap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lfk;->b0:Lgk;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Lap;-><init>(Lkotlin/coroutines/Continuation;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    iput-object p1, p0, Lfk;->a0:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lfk;->c0:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lfk;->c0:I

    .line 9
    .line 10
    iget-object p1, p0, Lfk;->b0:Lgk;

    .line 11
    .line 12
    invoke-virtual {p1, p0}, Lgk;->o(Lap;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method
