.class public final synthetic Lvk0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lgd2;


# direct methods
.method public synthetic constructor <init>(Lgd2;I)V
    .locals 0

    .line 1
    iput p2, p0, Lvk0;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lvk0;->b:Lgd2;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onAudioFocusChange(I)V
    .locals 1

    .line 1
    iget v0, p0, Lvk0;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Lvk0;->b:Lgd2;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lor0;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Lgd2;->e(I)V

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :pswitch_0
    check-cast p0, Lwk0;

    .line 15
    .line 16
    invoke-virtual {p0, p1}, Lgd2;->e(I)V

    .line 17
    .line 18
    .line 19
    return-void

    .line 20
    nop

    .line 21
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
