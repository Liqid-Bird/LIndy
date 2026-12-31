.class public final synthetic Lrm0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lj01;

.field public final synthetic c:Lg60;


# direct methods
.method public synthetic constructor <init>(Lj01;Lg60;I)V
    .locals 0

    .line 1
    iput p3, p0, Lrm0;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lrm0;->b:Lj01;

    .line 4
    .line 5
    iput-object p2, p0, Lrm0;->c:Lg60;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1
    iget p1, p0, Lrm0;->a:I

    .line 2
    .line 3
    const/4 p2, 0x0

    .line 4
    iget-object v0, p0, Lrm0;->c:Lg60;

    .line 5
    .line 6
    iget-object p0, p0, Lrm0;->b:Lj01;

    .line 7
    .line 8
    packed-switch p1, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    invoke-static {p0, v0, p2}, Luo;->b(Lj01;Lg60;Z)V

    .line 12
    .line 13
    .line 14
    return-void

    .line 15
    :pswitch_0
    invoke-static {p0, v0, p2}, Luo;->b(Lj01;Lg60;Z)V

    .line 16
    .line 17
    .line 18
    return-void

    .line 19
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
