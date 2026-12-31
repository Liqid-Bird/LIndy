.class public final synthetic Lqm0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field public final synthetic V:Lj01;

.field public final synthetic W:Lg60;


# direct methods
.method public synthetic constructor <init>(Lj01;Lg60;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lqm0;->V:Lj01;

    .line 5
    .line 6
    iput-object p2, p0, Lqm0;->W:Lg60;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lqm0;->W:Lg60;

    .line 2
    .line 3
    const/4 v0, 0x1

    .line 4
    iget-object p0, p0, Lqm0;->V:Lj01;

    .line 5
    .line 6
    invoke-static {p0, p1, v0}, Luo;->v(Lj01;Lg60;Z)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
