.class public final synthetic Lhp;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ll90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;

.field public final synthetic Y:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lbc1;Lov;Lyb1;Lkj1;)V
    .locals 0

    .line 1
    const/4 p3, 0x3

    .line 2
    iput p3, p0, Lhp;->V:I

    .line 3
    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lhp;->X:Ljava/lang/Object;

    .line 8
    .line 9
    iput-object p2, p0, Lhp;->W:Ljava/lang/Object;

    .line 10
    .line 11
    iput-object p4, p0, Lhp;->Y:Ljava/lang/Object;

    .line 12
    .line 13
    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 14
    iput p4, p0, Lhp;->V:I

    iput-object p1, p0, Lhp;->W:Ljava/lang/Object;

    iput-object p2, p0, Lhp;->X:Ljava/lang/Object;

    iput-object p3, p0, Lhp;->Y:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4

    .line 1
    iget v0, p0, Lhp;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lhp;->W:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lhp;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object p0, p0, Lhp;->X:Ljava/lang/Object;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    packed-switch v0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    check-cast p0, Lbc1;

    .line 14
    .line 15
    check-cast v2, Lkj1;

    .line 16
    .line 17
    check-cast p1, Ljava/lang/Throwable;

    .line 18
    .line 19
    instance-of v0, p1, Lnf0;

    .line 20
    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    check-cast p1, Lnf0;

    .line 24
    .line 25
    iget p1, p1, Lnf0;->V:I

    .line 26
    .line 27
    const/4 v0, 0x3

    .line 28
    if-ne p1, v0, :cond_0

    .line 29
    .line 30
    iget-object p1, p0, Lbc1;->b:Lnk1;

    .line 31
    .line 32
    iget-object p1, p1, Lnk1;->e:Lwo;

    .line 33
    .line 34
    new-instance v1, Lzb1;

    .line 35
    .line 36
    invoke-direct {v1, p0, v2, v3, v3}, Lzb1;-><init>(Lbc1;Lkj1;Lyb1;Lkotlin/coroutines/Continuation;)V

    .line 37
    .line 38
    .line 39
    invoke-static {p1, v3, v3, v1, v0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 40
    .line 41
    .line 42
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 43
    .line 44
    return-object p0

    .line 45
    :cond_0
    throw v3

    .line 46
    :pswitch_0
    check-cast v1, Lh;

    .line 47
    .line 48
    check-cast p0, Lx0;

    .line 49
    .line 50
    check-cast v2, Lpm;

    .line 51
    .line 52
    check-cast p1, Ljava/lang/Throwable;

    .line 53
    .line 54
    invoke-virtual {v1, p1}, Lh;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    iget-object p0, p0, Lx0;->Y:Ljava/lang/Object;

    .line 58
    .line 59
    check-cast p0, Lga;

    .line 60
    .line 61
    const/4 v0, 0x0

    .line 62
    invoke-virtual {p0, v0, p1}, Lga;->c(ZLjava/lang/Throwable;)Z

    .line 63
    .line 64
    .line 65
    :goto_0
    invoke-virtual {p0}, Lga;->D()Ljava/lang/Object;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    instance-of v1, v0, Lvk;

    .line 70
    .line 71
    if-nez v1, :cond_1

    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_1
    move-object v0, v3

    .line 75
    :goto_1
    if-eqz v0, :cond_2

    .line 76
    .line 77
    invoke-virtual {v2, v0, p1}, Lpm;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 82
    .line 83
    return-object p0

    .line 84
    :pswitch_1
    check-cast v1, Lol0;

    .line 85
    .line 86
    check-cast p0, Lzi;

    .line 87
    .line 88
    check-cast v2, Landroid/content/Context;

    .line 89
    .line 90
    check-cast p1, Ljava/lang/Void;

    .line 91
    .line 92
    invoke-static {v2}, Lzo;->a(Landroid/content/Context;)Landroid/content/Context;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    invoke-virtual {v1, p0, v0}, Lol0;->e(Lzi;Landroid/content/Context;)V

    .line 97
    .line 98
    .line 99
    return-object p1

    .line 100
    :pswitch_2
    check-cast v1, Lov;

    .line 101
    .line 102
    check-cast p0, Lzm;

    .line 103
    .line 104
    check-cast v2, Llp;

    .line 105
    .line 106
    check-cast p1, Ljava/lang/Throwable;

    .line 107
    .line 108
    if-eqz p1, :cond_4

    .line 109
    .line 110
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    .line 111
    .line 112
    if-eqz v0, :cond_3

    .line 113
    .line 114
    check-cast p1, Ljava/util/concurrent/CancellationException;

    .line 115
    .line 116
    invoke-virtual {p0, p1}, Lej0;->A(Ljava/lang/Throwable;)V

    .line 117
    .line 118
    .line 119
    goto :goto_2

    .line 120
    :cond_3
    invoke-virtual {p0, p1}, Lzm;->f0(Ljava/lang/Throwable;)Z

    .line 121
    .line 122
    .line 123
    goto :goto_2

    .line 124
    :cond_4
    invoke-interface {v1}, Lov;->d()Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    move-result-object p1

    .line 128
    invoke-virtual {v2, p1}, Llp;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object p1

    .line 132
    invoke-virtual {p0, p1}, Lej0;->S(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    :goto_2
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 136
    .line 137
    return-object p0

    .line 138
    nop

    .line 139
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
