.class public Lcom/google/mlkit/vision/common/Triangle;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field private final zza:Lhl2;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;TT;TT;)V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Lhl2;->W:Lgj2;

    .line 5
    .line 6
    filled-new-array {p1, p2, p3}, [Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    const/4 p2, 0x3

    .line 11
    invoke-static {p1, p2}, Ljk2;->a([Ljava/lang/Object;I)V

    .line 12
    .line 13
    .line 14
    new-instance p3, Loo2;

    .line 15
    .line 16
    invoke-direct {p3, p1, p2}, Loo2;-><init>([Ljava/lang/Object;I)V

    .line 17
    .line 18
    .line 19
    iput-object p3, p0, Lcom/google/mlkit/vision/common/Triangle;->zza:Lhl2;

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public getAllPoints()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    .line 1
    iget-object p0, p0, Lcom/google/mlkit/vision/common/Triangle;->zza:Lhl2;

    .line 2
    .line 3
    return-object p0
.end method
