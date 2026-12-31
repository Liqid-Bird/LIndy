.class public final synthetic Lvm;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:Ld11;

.field public final synthetic W:Lk11;

.field public final synthetic X:J

.field public final synthetic Y:I

.field public final synthetic Z:I


# direct methods
.method public synthetic constructor <init>(Ld11;Lk11;JII)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lvm;->V:Ld11;

    .line 5
    .line 6
    iput-object p2, p0, Lvm;->W:Lk11;

    .line 7
    .line 8
    iput-wide p3, p0, Lvm;->X:J

    .line 9
    .line 10
    iput p5, p0, Lvm;->Y:I

    .line 11
    .line 12
    iput p6, p0, Lvm;->Z:I

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 1
    iget v4, p0, Lvm;->Y:I

    .line 2
    .line 3
    iget v5, p0, Lvm;->Z:I

    .line 4
    .line 5
    iget-object v0, p0, Lvm;->V:Ld11;

    .line 6
    .line 7
    iget-object v1, p0, Lvm;->W:Lk11;

    .line 8
    .line 9
    iget-wide v2, p0, Lvm;->X:J

    .line 10
    .line 11
    invoke-interface/range {v0 .. v5}, Ld11;->e(Lk11;JII)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
