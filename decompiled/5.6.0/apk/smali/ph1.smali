.class public final Lph1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lo8;

.field public final b:Lsz;

.field public final c:Ljh1;

.field public final d:Lqh1;


# direct methods
.method public constructor <init>(Lo8;Lsz;Ljh1;Lqh1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lph1;->a:Lo8;

    .line 5
    .line 6
    iput-object p2, p0, Lph1;->b:Lsz;

    .line 7
    .line 8
    iput-object p3, p0, Lph1;->c:Ljh1;

    .line 9
    .line 10
    iput-object p4, p0, Lph1;->d:Lqh1;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a(Le00;)V
    .locals 6

    .line 1
    if-eqz p1, :cond_2

    .line 2
    .line 3
    iget-object v0, p0, Lph1;->d:Lqh1;

    .line 4
    .line 5
    iget-object v1, v0, Lqh1;->c:Lfv;

    .line 6
    .line 7
    check-cast p1, Ln7;

    .line 8
    .line 9
    iget-object v2, p1, Ln7;->b:Lmx0;

    .line 10
    .line 11
    invoke-static {}, Lo8;->a()Lo4;

    .line 12
    .line 13
    .line 14
    move-result-object v3

    .line 15
    iget-object v4, p0, Lph1;->a:Lo8;

    .line 16
    .line 17
    iget-object v5, v4, Lo8;->a:Ljava/lang/String;

    .line 18
    .line 19
    if-eqz v5, :cond_1

    .line 20
    .line 21
    iput-object v5, v3, Lo4;->W:Ljava/lang/Object;

    .line 22
    .line 23
    if-eqz v2, :cond_0

    .line 24
    .line 25
    iput-object v2, v3, Lo4;->Y:Ljava/lang/Object;

    .line 26
    .line 27
    iget-object v2, v4, Lo8;->b:[B

    .line 28
    .line 29
    iput-object v2, v3, Lo4;->X:Ljava/lang/Object;

    .line 30
    .line 31
    invoke-virtual {v3}, Lo4;->d()Lo8;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    new-instance v3, Lb4;

    .line 36
    .line 37
    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    .line 38
    .line 39
    .line 40
    new-instance v4, Ljava/util/HashMap;

    .line 41
    .line 42
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 43
    .line 44
    .line 45
    iput-object v4, v3, Lb4;->a0:Ljava/lang/Object;

    .line 46
    .line 47
    iget-object v4, v0, Lqh1;->a:Lo00;

    .line 48
    .line 49
    invoke-virtual {v4}, Lo00;->l()J

    .line 50
    .line 51
    .line 52
    move-result-wide v4

    .line 53
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    iput-object v4, v3, Lb4;->Y:Ljava/lang/Object;

    .line 58
    .line 59
    iget-object v0, v0, Lqh1;->b:Lo00;

    .line 60
    .line 61
    invoke-virtual {v0}, Lo00;->l()J

    .line 62
    .line 63
    .line 64
    move-result-wide v4

    .line 65
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 66
    .line 67
    .line 68
    move-result-object v0

    .line 69
    iput-object v0, v3, Lb4;->Z:Ljava/lang/Object;

    .line 70
    .line 71
    const-string v0, "FIREBASE_ML_SDK"

    .line 72
    .line 73
    iput-object v0, v3, Lb4;->V:Ljava/lang/Object;

    .line 74
    .line 75
    new-instance v0, Lmz;

    .line 76
    .line 77
    iget-object p1, p1, Ln7;->a:Ljava/lang/Object;

    .line 78
    .line 79
    iget-object v4, p0, Lph1;->c:Ljh1;

    .line 80
    .line 81
    invoke-interface {v4, p1}, Ljh1;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    .line 82
    .line 83
    .line 84
    move-result-object p1

    .line 85
    check-cast p1, [B

    .line 86
    .line 87
    iget-object p0, p0, Lph1;->b:Lsz;

    .line 88
    .line 89
    invoke-direct {v0, p0, p1}, Lmz;-><init>(Lsz;[B)V

    .line 90
    .line 91
    .line 92
    iput-object v0, v3, Lb4;->X:Ljava/lang/Object;

    .line 93
    .line 94
    const/4 p0, 0x0

    .line 95
    iput-object p0, v3, Lb4;->W:Ljava/lang/Object;

    .line 96
    .line 97
    invoke-virtual {v3}, Lb4;->c()Lo7;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    iget-object p1, v1, Lfv;->b:Ljava/util/concurrent/Executor;

    .line 102
    .line 103
    new-instance v0, Ldv;

    .line 104
    .line 105
    invoke-direct {v0, v1, v2, p0}, Ldv;-><init>(Lfv;Lo8;Lo7;)V

    .line 106
    .line 107
    .line 108
    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 109
    .line 110
    .line 111
    return-void

    .line 112
    :cond_0
    const-string p0, "Null priority"

    .line 113
    .line 114
    invoke-static {p0}, Lox0;->e(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    return-void

    .line 118
    :cond_1
    const-string p0, "Null backendName"

    .line 119
    .line 120
    invoke-static {p0}, Lox0;->e(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :cond_2
    const-string p0, "Null event"

    .line 125
    .line 126
    invoke-static {p0}, Lox0;->e(Ljava/lang/String;)V

    .line 127
    .line 128
    .line 129
    return-void
.end method
