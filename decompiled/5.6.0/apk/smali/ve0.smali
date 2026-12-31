.class public final synthetic Lve0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lx51;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Laj1;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Laj1;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p3, p0, Lve0;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lve0;->b:Laj1;

    .line 4
    .line 5
    iput-object p2, p0, Lve0;->c:Ljava/lang/Object;

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a(Lb61;Ly51;)V
    .locals 2

    .line 1
    iget v0, p0, Lve0;->a:I

    .line 2
    .line 3
    iget-object v1, p0, Lve0;->c:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object p0, p0, Lve0;->b:Laj1;

    .line 6
    .line 7
    packed-switch v0, :pswitch_data_0

    .line 8
    .line 9
    .line 10
    check-cast p0, Lkq0;

    .line 11
    .line 12
    check-cast v1, Landroid/util/Size;

    .line 13
    .line 14
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 15
    .line 16
    .line 17
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    invoke-virtual {p0, v1}, Lkq0;->G(Landroid/util/Size;)Lv51;

    .line 21
    .line 22
    .line 23
    move-result-object p1

    .line 24
    invoke-virtual {p1}, Lv51;->c()Lb61;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    invoke-static {p1}, Lgm;->b(Ljava/lang/Object;)Ljava/util/List;

    .line 29
    .line 30
    .line 31
    move-result-object p1

    .line 32
    invoke-virtual {p0, p1}, Laj1;->D(Ljava/util/List;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p0}, Laj1;->q()V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :pswitch_0
    check-cast p0, Laf0;

    .line 40
    .line 41
    check-cast v1, Lcf0;

    .line 42
    .line 43
    invoke-virtual {p0}, Laj1;->d()Lvf;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    if-nez p1, :cond_0

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_0
    invoke-static {}, Lnh2;->a()V

    .line 51
    .line 52
    .line 53
    iget-object p1, p0, Laf0;->y:Lw51;

    .line 54
    .line 55
    const/4 p2, 0x0

    .line 56
    if-eqz p1, :cond_1

    .line 57
    .line 58
    invoke-virtual {p1}, Lw51;->b()V

    .line 59
    .line 60
    .line 61
    iput-object p2, p0, Laf0;->y:Lw51;

    .line 62
    .line 63
    :cond_1
    iget-object p1, p0, Laf0;->x:Lxg0;

    .line 64
    .line 65
    if-eqz p1, :cond_2

    .line 66
    .line 67
    invoke-virtual {p1}, Lnv;->a()V

    .line 68
    .line 69
    .line 70
    iput-object p2, p0, Laf0;->x:Lxg0;

    .line 71
    .line 72
    :cond_2
    invoke-virtual {v1}, Lcf0;->d()V

    .line 73
    .line 74
    .line 75
    invoke-virtual {p0}, Laj1;->f()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    iget-object p1, p0, Laj1;->h:Lbk1;

    .line 79
    .line 80
    check-cast p1, Lef0;

    .line 81
    .line 82
    iget-object p2, p0, Laj1;->i:Lh8;

    .line 83
    .line 84
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0, p1, p2}, Laf0;->F(Lef0;Lh8;)Lv51;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    iput-object p1, p0, Laf0;->w:Lv51;

    .line 92
    .line 93
    invoke-virtual {p1}, Lv51;->c()Lb61;

    .line 94
    .line 95
    .line 96
    move-result-object p1

    .line 97
    filled-new-array {p1}, [Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    new-instance p2, Ljava/util/ArrayList;

    .line 102
    .line 103
    const/4 v0, 0x1

    .line 104
    invoke-direct {p2, v0}, Ljava/util/ArrayList;-><init>(I)V

    .line 105
    .line 106
    .line 107
    const/4 v0, 0x0

    .line 108
    aget-object p1, p1, v0

    .line 109
    .line 110
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 114
    .line 115
    .line 116
    invoke-static {p2}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    invoke-virtual {p0, p1}, Laj1;->D(Ljava/util/List;)V

    .line 121
    .line 122
    .line 123
    invoke-virtual {p0}, Laj1;->q()V

    .line 124
    .line 125
    .line 126
    :goto_0
    return-void

    .line 127
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
