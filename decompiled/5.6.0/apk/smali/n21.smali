.class public final Ln21;
.super Lvi0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final Z:Lfj;


# direct methods
.method public constructor <init>(Lfj;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lzn0;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ln21;->Z:Lfj;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final m()Z
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public final n(Ljava/lang/Throwable;)V
    .locals 0

    .line 1
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 2
    .line 3
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-object p0, p0, Ln21;->Z:Lfj;

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lfj;->resumeWith(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
