.class public final synthetic Lpm0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# instance fields
.field public final synthetic a:Landroid/app/Dialog;

.field public final synthetic b:Lj01;

.field public final synthetic c:Lg60;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Lj01;Lg60;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lpm0;->a:Landroid/app/Dialog;

    .line 5
    .line 6
    iput-object p2, p0, Lpm0;->b:Lj01;

    .line 7
    .line 8
    iput-object p3, p0, Lpm0;->c:Lg60;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 0

    .line 1
    iget-object p1, p0, Lpm0;->a:Landroid/app/Dialog;

    .line 2
    .line 3
    :try_start_0
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 4
    .line 5
    .line 6
    :catchall_0
    const/4 p1, 0x0

    .line 7
    iget-object p2, p0, Lpm0;->b:Lj01;

    .line 8
    .line 9
    iget-object p0, p0, Lpm0;->c:Lg60;

    .line 10
    .line 11
    invoke-static {p2, p0, p1}, Luo;->v(Lj01;Lg60;Z)V

    .line 12
    .line 13
    .line 14
    const/4 p0, 0x1

    .line 15
    return p0
.end method
