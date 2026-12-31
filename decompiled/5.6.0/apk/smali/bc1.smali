.class public final Lbc1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ldj1;


# instance fields
.field public final a:Lo30;

.field public final b:Lnk1;

.field public final c:Lfs0;

.field public d:Lkj1;

.field public final e:Ljava/util/LinkedList;


# direct methods
.method public constructor <init>(Lo30;Lnk1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    iput-object p1, p0, Lbc1;->a:Lo30;

    .line 11
    .line 12
    iput-object p2, p0, Lbc1;->b:Lnk1;

    .line 13
    .line 14
    new-instance p1, Lfs0;

    .line 15
    .line 16
    invoke-direct {p1}, Lfs0;-><init>()V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Lbc1;->c:Lfs0;

    .line 20
    .line 21
    new-instance p1, Ljava/util/LinkedList;

    .line 22
    .line 23
    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    .line 24
    .line 25
    .line 26
    iput-object p1, p0, Lbc1;->e:Ljava/util/LinkedList;

    .line 27
    .line 28
    return-void
.end method


# virtual methods
.method public final a(Lyb1;Lkj1;Lap;)Ljava/lang/Object;
    .locals 6

    .line 1
    instance-of v0, p3, Lac1;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p3

    .line 6
    check-cast v0, Lac1;

    .line 7
    .line 8
    iget v1, v0, Lac1;->a0:I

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
    iput v1, v0, Lac1;->a0:I

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lac1;

    .line 21
    .line 22
    invoke-direct {v0, p0, p3}, Lac1;-><init>(Lbc1;Lap;)V

    .line 23
    .line 24
    .line 25
    :goto_0
    iget-object p3, v0, Lac1;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    invoke-static {}, Lgi0;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    iget v2, v0, Lac1;->a0:I

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    const/4 v4, 0x1

    .line 35
    const-string v5, "CXCP"

    .line 36
    .line 37
    if-eqz v2, :cond_2

    .line 38
    .line 39
    if-ne v2, v4, :cond_1

    .line 40
    .line 41
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 42
    .line 43
    .line 44
    goto :goto_1

    .line 45
    :cond_1
    const-string p0, "call to \'resume\' before \'invoke\' with coroutine"

    .line 46
    .line 47
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 48
    .line 49
    .line 50
    return-object v3

    .line 51
    :cond_2
    invoke-static {p3}, Lkotlin/a;->b(Ljava/lang/Object;)V

    .line 52
    .line 53
    .line 54
    invoke-static {v5}, Lnf2;->e(Ljava/lang/String;)Z

    .line 55
    .line 56
    .line 57
    move-result p3

    .line 58
    if-eqz p3, :cond_3

    .line 59
    .line 60
    new-instance p3, Ljava/lang/StringBuilder;

    .line 61
    .line 62
    const-string v2, "StillCaptureRequestControl: submitting "

    .line 63
    .line 64
    invoke-direct {p3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string p1, " at "

    .line 71
    .line 72
    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object p1

    .line 82
    invoke-static {v5, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    .line 84
    .line 85
    :cond_3
    iput v4, v0, Lac1;->a0:I

    .line 86
    .line 87
    iget-object p0, p0, Lbc1;->a:Lo30;

    .line 88
    .line 89
    invoke-virtual {p0, v0}, Lo30;->a(Lap;)Ljava/lang/Object;

    .line 90
    .line 91
    .line 92
    move-result-object p3

    .line 93
    if-ne p3, v1, :cond_4

    .line 94
    .line 95
    return-object v1

    .line 96
    :cond_4
    :goto_1
    check-cast p3, Ljava/lang/Number;

    .line 97
    .line 98
    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    .line 99
    .line 100
    .line 101
    invoke-static {v5}, Lnf2;->e(Ljava/lang/String;)Z

    .line 102
    .line 103
    .line 104
    move-result p0

    .line 105
    if-eqz p0, :cond_5

    .line 106
    .line 107
    const-string p0, "StillCaptureRequestControl: Issuing single capture"

    .line 108
    .line 109
    invoke-static {v5, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 110
    .line 111
    .line 112
    :cond_5
    throw v3
.end method

.method public final b(Lkj1;)V
    .locals 2

    .line 1
    iput-object p1, p0, Lbc1;->d:Lkj1;

    .line 2
    .line 3
    iget-object p1, p0, Lbc1;->b:Lnk1;

    .line 4
    .line 5
    iget-object p1, p1, Lnk1;->e:Lwo;

    .line 6
    .line 7
    new-instance v0, Lzb1;

    .line 8
    .line 9
    const/4 v1, 0x0

    .line 10
    invoke-direct {v0, p0, v1}, Lzb1;-><init>(Lbc1;Lkotlin/coroutines/Continuation;)V

    .line 11
    .line 12
    .line 13
    const/4 p0, 0x3

    .line 14
    invoke-static {p1, v1, v1, v0, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 15
    .line 16
    .line 17
    return-void
.end method

.method public final reset()V
    .locals 4

    .line 1
    iget-object v0, p0, Lbc1;->b:Lnk1;

    .line 2
    .line 3
    iget-object v0, v0, Lnk1;->e:Lwo;

    .line 4
    .line 5
    new-instance v1, Llb;

    .line 6
    .line 7
    const/16 v2, 0xf

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    invoke-direct {v1, p0, v3, v2}, Llb;-><init>(Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 11
    .line 12
    .line 13
    const/4 p0, 0x3

    .line 14
    invoke-static {v0, v3, v3, v1, p0}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 15
    .line 16
    .line 17
    return-void
.end method
