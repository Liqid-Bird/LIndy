.class public final Loh;
.super Lap;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public Y:Ljava/lang/String;

.field public Z:Lwc;

.field public a0:Lu5;

.field public b0:I

.field public c0:J

.field public synthetic d0:Ljava/lang/Object;

.field public final synthetic e0:Luh;

.field public f0:I


# direct methods
.method public constructor <init>(Luh;Lap;)V
    .locals 0

    .line 1
    iput-object p1, p0, Loh;->e0:Luh;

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
    .locals 8

    .line 1
    iput-object p1, p0, Loh;->d0:Ljava/lang/Object;

    .line 2
    .line 3
    iget p1, p0, Loh;->f0:I

    .line 4
    .line 5
    const/high16 v0, -0x80000000

    .line 6
    .line 7
    or-int/2addr p1, v0

    .line 8
    iput p1, p0, Loh;->f0:I

    .line 9
    .line 10
    const/4 v5, 0x0

    .line 11
    const/4 v6, 0x0

    .line 12
    iget-object v0, p0, Loh;->e0:Luh;

    .line 13
    .line 14
    const/4 v1, 0x0

    .line 15
    const/4 v2, 0x0

    .line 16
    const-wide/16 v3, 0x0

    .line 17
    .line 18
    move-object v7, p0

    .line 19
    invoke-virtual/range {v0 .. v7}, Luh;->b(Ljava/lang/String;IJLwc;Lu5;Lap;)Ljava/lang/Object;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    return-object p0
.end method
