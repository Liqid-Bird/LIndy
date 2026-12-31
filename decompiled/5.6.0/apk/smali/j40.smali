.class public final Lj40;
.super Lap;


# instance fields
.field public synthetic Y:Ljava/lang/Object;

.field public Z:I

.field public final synthetic a0:Lob;

.field public b0:Ljava/lang/Object;

.field public c0:Lr30;

.field public d0:I


# direct methods
.method public constructor <init>(Lob;Lkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lj40;->a0:Lob;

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
    iput-object p1, p0, Lj40;->Y:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Lj40;->Z:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Lj40;->Z:I

    .line 9
    .line 10
    iget-object p1, p0, Lj40;->a0:Lob;

    .line 11
    .line 12
    const/4 v0, 0x0

    .line 13
    invoke-virtual {p1, v0, p0}, Lob;->h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method
