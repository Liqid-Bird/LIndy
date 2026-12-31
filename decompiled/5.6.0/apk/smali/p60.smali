.class public final synthetic Lp60;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lpo;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Lp60;->a:I

    .line 2
    .line 3
    iput-object p2, p0, Lp60;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 4

    .line 1
    iget v0, p0, Lp60;->a:I

    .line 2
    .line 3
    iget-object p0, p0, Lp60;->b:Ljava/lang/Object;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Lzx0;

    .line 9
    .line 10
    check-cast p1, Ltn1;

    .line 11
    .line 12
    invoke-virtual {p0, p1}, Lzx0;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :pswitch_0
    check-cast p0, Ljava/util/Map;

    .line 17
    .line 18
    check-cast p1, Ll8;

    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 25
    .line 26
    .line 27
    move-result-object p0

    .line 28
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    check-cast v0, Ljava/util/Map$Entry;

    .line 39
    .line 40
    iget v1, p1, Ll8;->b:I

    .line 41
    .line 42
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    check-cast v2, Ly7;

    .line 47
    .line 48
    iget v2, v2, Ly7;->f:I

    .line 49
    .line 50
    sub-int/2addr v1, v2

    .line 51
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    check-cast v2, Ly7;

    .line 56
    .line 57
    iget-boolean v2, v2, Ly7;->g:Z

    .line 58
    .line 59
    if-eqz v2, :cond_0

    .line 60
    .line 61
    neg-int v1, v1

    .line 62
    :cond_0
    invoke-static {v1}, Lih1;->i(I)I

    .line 63
    .line 64
    .line 65
    move-result v1

    .line 66
    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    check-cast v0, Lke1;

    .line 71
    .line 72
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    new-instance v2, Lie1;

    .line 76
    .line 77
    const/4 v3, -0x1

    .line 78
    invoke-direct {v2, v0, v1, v3}, Lie1;-><init>(Lke1;II)V

    .line 79
    .line 80
    .line 81
    invoke-static {v2}, Lnh2;->c(Ljava/lang/Runnable;)V

    .line 82
    .line 83
    .line 84
    goto :goto_0

    .line 85
    :cond_1
    return-void

    .line 86
    :pswitch_1
    check-cast p0, Landroid/view/Surface;

    .line 87
    .line 88
    check-cast p1, Lk8;

    .line 89
    .line 90
    invoke-virtual {p0}, Landroid/view/Surface;->release()V

    .line 91
    .line 92
    .line 93
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    .line 95
    .line 96
    return-void

    .line 97
    :pswitch_2
    check-cast p0, Lt60;

    .line 98
    .line 99
    check-cast p1, Ltn1;

    .line 100
    .line 101
    invoke-virtual {p0, p1}, Lt60;->setWindowInfoListenerDisplayFeatures(Ltn1;)V

    .line 102
    .line 103
    .line 104
    return-void

    .line 105
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
