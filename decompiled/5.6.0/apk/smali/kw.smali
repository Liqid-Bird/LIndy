.class public abstract Lkw;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static volatile a:Lrz0;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    sget-object v0, Lpz0;->c:Lpz0;

    .line 2
    .line 3
    invoke-static {}, Lxw;->a()Lxw;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    new-instance v2, Lnj;

    .line 8
    .line 9
    const/4 v3, 0x3

    .line 10
    invoke-direct {v2, v3}, Lnj;-><init>(I)V

    .line 11
    .line 12
    .line 13
    iget-object v0, v0, Lpz0;->a:Lbs0;

    .line 14
    .line 15
    new-instance v3, Lyc0;

    .line 16
    .line 17
    const/16 v4, 0x18

    .line 18
    .line 19
    invoke-direct {v3, v4, v2}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0, v1, v3}, Lbs0;->a(Ljava/util/concurrent/Executor;Llt0;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method
