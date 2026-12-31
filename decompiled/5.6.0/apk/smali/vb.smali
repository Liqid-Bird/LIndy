.class public final Lvb;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lr30;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Lzb;


# direct methods
.method public synthetic constructor <init>(Lzb;I)V
    .locals 0

    .line 1
    iput p2, p0, Lvb;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lvb;->W:Lzb;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final h(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 3

    .line 1
    iget p2, p0, Lvb;->V:I

    .line 2
    .line 3
    iget-object p0, p0, Lvb;->W:Lzb;

    .line 4
    .line 5
    packed-switch p2, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p1, Lkotlin/Unit;

    .line 9
    .line 10
    sget-object p1, Lxh;->a:Lxh;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lzb;->d(Lai;)V

    .line 13
    .line 14
    .line 15
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 16
    .line 17
    return-object p0

    .line 18
    :pswitch_0
    check-cast p1, Lai;

    .line 19
    .line 20
    iget-object p2, p0, Lzb;->d:Lbf;

    .line 21
    .line 22
    instance-of v0, p1, Lwh;

    .line 23
    .line 24
    const/4 v1, 0x0

    .line 25
    const-string v2, "Check failed."

    .line 26
    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    move-object v0, p1

    .line 30
    check-cast v0, Lwh;

    .line 31
    .line 32
    iget-object v0, v0, Lwh;->a:Ljava/lang/String;

    .line 33
    .line 34
    iget-object p2, p2, Lbf;->a:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v0, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p2

    .line 40
    if-eqz p2, :cond_0

    .line 41
    .line 42
    invoke-virtual {p0, p1}, Lzb;->d(Lai;)V

    .line 43
    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    goto :goto_1

    .line 50
    :cond_1
    instance-of v0, p1, Lyh;

    .line 51
    .line 52
    if-eqz v0, :cond_3

    .line 53
    .line 54
    move-object v0, p1

    .line 55
    check-cast v0, Lyh;

    .line 56
    .line 57
    iget-object v0, v0, Lyh;->a:Ljava/lang/String;

    .line 58
    .line 59
    iget-object p2, p2, Lbf;->a:Ljava/lang/String;

    .line 60
    .line 61
    invoke-static {v0, p2}, Lyh0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result p2

    .line 65
    if-eqz p2, :cond_2

    .line 66
    .line 67
    invoke-virtual {p0, p1}, Lzb;->d(Lai;)V

    .line 68
    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_2
    invoke-static {v2}, Lb5;->g(Ljava/lang/String;)V

    .line 72
    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_3
    :goto_0
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 76
    .line 77
    :goto_1
    return-object v1

    .line 78
    nop

    .line 79
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
