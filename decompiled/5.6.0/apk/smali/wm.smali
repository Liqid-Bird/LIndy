.class public final synthetic Lwm;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:Ld11;

.field public final synthetic W:Lk11;

.field public final synthetic X:J

.field public final synthetic Y:J


# direct methods
.method public synthetic constructor <init>(Ld11;Lk11;JJ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lwm;->V:Ld11;

    .line 5
    .line 6
    iput-object p2, p0, Lwm;->W:Lk11;

    .line 7
    .line 8
    iput-wide p3, p0, Lwm;->X:J

    .line 9
    .line 10
    iput-wide p5, p0, Lwm;->Y:J

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget-wide v2, p0, Lwm;->X:J

    .line 2
    .line 3
    iget-wide v4, p0, Lwm;->Y:J

    .line 4
    .line 5
    iget-object v0, p0, Lwm;->V:Ld11;

    .line 6
    .line 7
    iget-object v1, p0, Lwm;->W:Lk11;

    .line 8
    .line 9
    invoke-interface/range {v0 .. v5}, Ld11;->n(Lk11;JJ)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
