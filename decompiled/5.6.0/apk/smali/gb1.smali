.class public final Lgb1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lkotlin/coroutines/Continuation;
.implements Lvp;


# instance fields
.field public final V:Lnk;

.field public final W:Lkp;


# direct methods
.method public constructor <init>(Lnk;Lkp;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lgb1;->V:Lnk;

    .line 5
    .line 6
    iput-object p2, p0, Lgb1;->W:Lkp;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final c()Lvp;
    .locals 0

    .line 1
    iget-object p0, p0, Lgb1;->V:Lnk;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getContext()Lkp;
    .locals 0

    .line 1
    iget-object p0, p0, Lgb1;->W:Lkp;

    .line 2
    .line 3
    return-object p0
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iget-object p0, p0, Lgb1;->V:Lnk;

    .line 2
    .line 3
    invoke-virtual {p0, p1}, Ld9;->resumeWith(Ljava/lang/Object;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
