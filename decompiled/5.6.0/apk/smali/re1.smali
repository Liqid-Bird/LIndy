.class public final synthetic Lre1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lwj;

.field public final synthetic X:Ll8;


# direct methods
.method public synthetic constructor <init>(Lwj;Ll8;I)V
    .locals 0

    .line 1
    iput p3, p0, Lre1;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lre1;->W:Lwj;

    .line 4
    .line 5
    iput-object p2, p0, Lre1;->X:Ll8;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 1
    iget v0, p0, Lre1;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lre1;->X:Ll8;

    .line 4
    .line 5
    iget-object p0, p0, Lre1;->W:Lwj;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v1}, Lwj;->a(Ll8;)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    invoke-virtual {p0, v1}, Lwj;->a(Ll8;)V

    .line 15
    .line 16
    .line 17
    return-void

    .line 18
    nop

    .line 19
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
