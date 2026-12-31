.class public final Lu61;
.super Lap;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public Y:Lv61;

.field public Z:Lr30;

.field public a0:Lw61;

.field public b0:Lsi0;

.field public synthetic c0:Ljava/lang/Object;

.field public final synthetic d0:Lv61;

.field public e0:I


# direct methods
.method public constructor <init>(Lv61;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lu61;->d0:Lv61;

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
    iput-object p1, p0, Lu61;->c0:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lu61;->e0:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lu61;->e0:I

    .line 9
    .line 10
    iget-object p1, p0, Lu61;->d0:Lv61;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    invoke-static {p1, v0, p0}, Lv61;->k(Lv61;Lr30;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method
