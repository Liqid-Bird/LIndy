.class public final synthetic Lxx;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:Le8;

.field public final synthetic W:Lvf;

.field public final synthetic X:Lvf;

.field public final synthetic Y:Lke1;

.field public final synthetic Z:Lke1;

.field public final synthetic a0:Ljava/util/Map$Entry;


# direct methods
.method public synthetic constructor <init>(Le8;Lvf;Lvf;Lke1;Lke1;Ljava/util/Map$Entry;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lxx;->V:Le8;

    .line 5
    .line 6
    iput-object p2, p0, Lxx;->W:Lvf;

    .line 7
    .line 8
    iput-object p3, p0, Lxx;->X:Lvf;

    .line 9
    .line 10
    iput-object p4, p0, Lxx;->Y:Lke1;

    .line 11
    .line 12
    iput-object p5, p0, Lxx;->Z:Lke1;

    .line 13
    .line 14
    iput-object p6, p0, Lxx;->a0:Ljava/util/Map$Entry;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget-object v4, p0, Lxx;->Z:Lke1;

    .line 2
    .line 3
    iget-object v5, p0, Lxx;->a0:Ljava/util/Map$Entry;

    .line 4
    .line 5
    iget-object v0, p0, Lxx;->V:Le8;

    .line 6
    .line 7
    iget-object v1, p0, Lxx;->W:Lvf;

    .line 8
    .line 9
    iget-object v2, p0, Lxx;->X:Lvf;

    .line 10
    .line 11
    iget-object v3, p0, Lxx;->Y:Lke1;

    .line 12
    .line 13
    invoke-virtual/range {v0 .. v5}, Le8;->d(Lvf;Lvf;Lke1;Lke1;Ljava/util/Map$Entry;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
