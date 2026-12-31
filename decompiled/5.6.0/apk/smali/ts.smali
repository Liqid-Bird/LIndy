.class public final Lts;
.super Landroid/database/DataSetObserver;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic a:Lld1;


# direct methods
.method public constructor <init>(Lld1;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lts;->a:Lld1;

    .line 2
    .line 3
    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onChanged()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iget-object p0, p0, Lts;->a:Lld1;

    .line 3
    .line 4
    iput-boolean v0, p0, Lus;->a:Z

    .line 5
    .line 6
    invoke-virtual {p0}, Lld1;->notifyDataSetChanged()V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final onInvalidated()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iget-object p0, p0, Lts;->a:Lld1;

    .line 3
    .line 4
    iput-boolean v0, p0, Lus;->a:Z

    .line 5
    .line 6
    invoke-virtual {p0}, Lld1;->notifyDataSetInvalidated()V

    .line 7
    .line 8
    .line 9
    return-void
.end method
