.class public final Lrb;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field public final V:Lwo;

.field public final W:Ljava/util/concurrent/CopyOnWriteArrayList;


# direct methods
.method public constructor <init>(Lx0;Ljava/lang/String;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p1, Lx0;->X:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast v0, Log1;

    .line 7
    .line 8
    iget-object v0, v0, Log1;->d:Lr00;

    .line 9
    .line 10
    iget-object v1, p1, Lx0;->Y:Ljava/lang/Object;

    .line 11
    .line 12
    check-cast v1, Lsi0;

    .line 13
    .line 14
    new-instance v2, Lod1;

    .line 15
    .line 16
    invoke-direct {v2, v1}, Lui0;-><init>(Lsi0;)V

    .line 17
    .line 18
    .line 19
    invoke-static {v0, v2}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    invoke-static {v0}, Lu92;->a(Lkp;)Lwo;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    iput-object v0, p0, Lrb;->V:Lwo;

    .line 28
    .line 29
    new-instance v1, Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 30
    .line 31
    invoke-direct {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    .line 32
    .line 33
    .line 34
    iput-object v1, p0, Lrb;->W:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 35
    .line 36
    new-instance v2, Llb;

    .line 37
    .line 38
    const/4 v7, 0x1

    .line 39
    const/4 v6, 0x0

    .line 40
    move-object v5, p0

    .line 41
    move-object v3, p1

    .line 42
    move-object v4, p2

    .line 43
    invoke-direct/range {v2 .. v7}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 44
    .line 45
    .line 46
    const/4 p0, 0x3

    .line 47
    invoke-static {v0, v6, v6, v2, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 48
    .line 49
    .line 50
    return-void
.end method


# virtual methods
.method public final a(JLap;)Ljava/lang/Object;
    .locals 7

    .line 1
    instance-of v0, p3, Lpb;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lpb;

    .line 7
    .line 8
    iget v1, v0, Lpb;->b0:I

    .line 9
    .line 10
    const/high16 v2, -0x80000000

    .line 11
    .line 12
    and-int v3, v1, v2

    .line 13
    .line 14
    if-eqz v3, :cond_0

    .line 15
    .line 16
    sub-int/2addr v1, v2

    .line 17
    iput v1, v0, Lpb;->b0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lpb;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lpb;-><init>(Lrb;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lpb;->Z:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lpb;->b0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    iget-object p0, p0, Lrb;->W:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 35
    .line 36
    const/4 v4, 0x0

    .line 37
    const/4 v5, 0x1

    .line 38
    if-eqz v2, :cond_2

    .line 39
    .line 40
    if-ne v2, v5, :cond_1

    .line 41
    .line 42
    iget-object p1, v0, Lpb;->Y:Lzm;

    .line 43
    .line 44
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 49
    .line 50
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    return-object v4

    .line 54
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 55
    .line 56
    .line 57
    new-instance p3, Lzm;

    .line 58
    .line 59
    invoke-direct {p3}, Lzm;-><init>()V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0, p3}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    new-instance v2, Lqb;

    .line 66
    .line 67
    invoke-direct {v2, p3, v4, v3}, Lqb;-><init>(Lzm;Lkotlin/coroutines/Continuation;I)V

    .line 68
    .line 69
    .line 70
    iput-object p3, v0, Lpb;->Y:Lzm;

    .line 71
    .line 72
    iput v5, v0, Lpb;->b0:I

    .line 73
    .line 74
    invoke-static {p1, p2, v2, v0}, Loh2;->a(JLz90;Lap;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    if-ne p1, v1, :cond_3

    .line 79
    .line 80
    return-object v1

    .line 81
    :cond_3
    move-object v6, p3

    .line 82
    move-object p3, p1

    .line 83
    move-object p1, v6

    .line 84
    :goto_1
    if-eqz p3, :cond_4

    .line 85
    .line 86
    move v3, v5

    .line 87
    :cond_4
    invoke-virtual {p0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    return-object p0
.end method

.method public final close()V
    .locals 0

    .line 1
    iget-object p0, p0, Lrb;->V:Lwo;

    .line 2
    .line 3
    invoke-static {p0}, Lu92;->b(Lup;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
