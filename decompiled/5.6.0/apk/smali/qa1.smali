.class public final Lqa1;
.super Lze1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lz90;


# instance fields
.field public synthetic Z:Ljava/lang/Object;

.field public final synthetic a0:Lra1;

.field public final synthetic b0:Ljava/lang/String;

.field public final synthetic c0:Lra1;

.field public final synthetic d0:Lwi1;

.field public final synthetic e0:J


# direct methods
.method public constructor <init>(Lra1;Ljava/lang/String;Lra1;Lwi1;JLkotlin/coroutines/Continuation;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lqa1;->a0:Lra1;

    .line 2
    .line 3
    iput-object p2, p0, Lqa1;->b0:Ljava/lang/String;

    .line 4
    .line 5
    iput-object p3, p0, Lqa1;->c0:Lra1;

    .line 6
    .line 7
    iput-object p4, p0, Lqa1;->d0:Lwi1;

    .line 8
    .line 9
    iput-wide p5, p0, Lqa1;->e0:J

    .line 10
    .line 11
    const/4 p1, 0x2

    .line 12
    invoke-direct {p0, p1, p7}, Lze1;-><init>(ILkotlin/coroutines/Continuation;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 8

    .line 1
    new-instance v0, Lqa1;

    .line 2
    .line 3
    iget-object v4, p0, Lqa1;->d0:Lwi1;

    .line 4
    .line 5
    iget-wide v5, p0, Lqa1;->e0:J

    .line 6
    .line 7
    iget-object v1, p0, Lqa1;->a0:Lra1;

    .line 8
    .line 9
    iget-object v2, p0, Lqa1;->b0:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v3, p0, Lqa1;->c0:Lra1;

    .line 12
    .line 13
    move-object v7, p2

    .line 14
    invoke-direct/range {v0 .. v7}, Lqa1;-><init>(Lra1;Ljava/lang/String;Lra1;Lwi1;JLkotlin/coroutines/Continuation;)V

    .line 15
    .line 16
    .line 17
    iput-object p1, v0, Lqa1;->Z:Ljava/lang/Object;

    .line 18
    .line 19
    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lup;

    .line 2
    .line 3
    check-cast p2, Lkotlin/coroutines/Continuation;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Lqa1;->e(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    check-cast p0, Lqa1;

    .line 10
    .line 11
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Lqa1;->k(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public final k(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    .line 1
    iget-object v0, p0, Lqa1;->Z:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lup;

    .line 4
    .line 5
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    invoke-static {p1}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iget-object p1, p0, Lqa1;->a0:Lra1;

    .line 12
    .line 13
    iget-object v1, p1, Lra1;->V:Lgo1;

    .line 14
    .line 15
    const-string v2, "Now loading "

    .line 16
    .line 17
    iget-object v3, p0, Lqa1;->b0:Ljava/lang/String;

    .line 18
    .line 19
    invoke-virtual {v2, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    invoke-virtual {v1, v2}, Lgo1;->c(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    iget-object v2, p1, Lra1;->b0:Lsa1;

    .line 27
    .line 28
    iget-object v2, v2, Lsa1;->a:Landroid/media/SoundPool;

    .line 29
    .line 30
    const/4 v4, 0x1

    .line 31
    invoke-virtual {v2, v3, v4}, Landroid/media/SoundPool;->load(Ljava/lang/String;I)I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    iget-object v3, p1, Lra1;->b0:Lsa1;

    .line 36
    .line 37
    iget-object v3, v3, Lsa1;->b:Ljava/util/Map;

    .line 38
    .line 39
    new-instance v4, Ljava/lang/Integer;

    .line 40
    .line 41
    invoke-direct {v4, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 42
    .line 43
    .line 44
    iget-object v5, p0, Lqa1;->c0:Lra1;

    .line 45
    .line 46
    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    .line 48
    .line 49
    new-instance v3, Ljava/lang/Integer;

    .line 50
    .line 51
    invoke-direct {v3, v2}, Ljava/lang/Integer;-><init>(I)V

    .line 52
    .line 53
    .line 54
    iput-object v3, p1, Lra1;->Y:Ljava/lang/Integer;

    .line 55
    .line 56
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 57
    .line 58
    .line 59
    move-result-wide v2

    .line 60
    iget-wide v4, p0, Lqa1;->e0:J

    .line 61
    .line 62
    sub-long/2addr v2, v4

    .line 63
    new-instance p1, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    const-string v4, "time to call load() for "

    .line 66
    .line 67
    invoke-direct {p1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    iget-object p0, p0, Lqa1;->d0:Lwi1;

    .line 71
    .line 72
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    const-string p0, ": "

    .line 76
    .line 77
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    invoke-virtual {p1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 81
    .line 82
    .line 83
    const-string p0, " player="

    .line 84
    .line 85
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 86
    .line 87
    .line 88
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 89
    .line 90
    .line 91
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-virtual {v1, p0}, Lgo1;->c(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 99
    .line 100
    return-object p0
.end method
