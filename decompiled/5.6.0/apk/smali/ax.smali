.class public final Lax;
.super Lcx;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lvp;
.implements Lkotlin/coroutines/Continuation;


# static fields
.field public static final synthetic c0:J


# instance fields
.field public final Y:Lnp;

.field public final Z:Lap;

.field private volatile synthetic _reusableCancellableContinuation$volatile:Ljava/lang/Object;

.field public a0:Ljava/lang/Object;

.field public final b0:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    sget-object v0, Ld5;->a:Lsun/misc/Unsafe;

    .line 2
    .line 3
    const-class v1, Lax;

    .line 4
    .line 5
    const-string v2, "_reusableCancellableContinuation$volatile"

    .line 6
    .line 7
    invoke-virtual {v1, v2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-virtual {v0, v1}, Lsun/misc/Unsafe;->objectFieldOffset(Ljava/lang/reflect/Field;)J

    .line 12
    .line 13
    .line 14
    move-result-wide v0

    .line 15
    sput-wide v0, Lax;->c0:J

    .line 16
    .line 17
    return-void
.end method

.method public constructor <init>(Lnp;Lap;)V
    .locals 1

    .line 1
    const/4 v0, -0x1

    .line 2
    invoke-direct {p0, v0}, Lcx;-><init>(I)V

    .line 3
    .line 4
    .line 5
    iput-object p1, p0, Lax;->Y:Lnp;

    .line 6
    .line 7
    iput-object p2, p0, Lax;->Z:Lap;

    .line 8
    .line 9
    sget-object p1, Lth1;->a:Lmr1;

    .line 10
    .line 11
    iput-object p1, p0, Lax;->a0:Ljava/lang/Object;

    .line 12
    .line 13
    invoke-interface {p2}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-static {p1}, Lku1;->b(Lkp;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, p0, Lax;->b0:Ljava/lang/Object;

    .line 22
    .line 23
    return-void
.end method


# virtual methods
.method public final c()Lvp;
    .locals 0

    .line 1
    iget-object p0, p0, Lax;->Z:Lap;

    .line 2
    .line 3
    return-object p0
.end method

.method public final d()Lkotlin/coroutines/Continuation;
    .locals 0

    .line 1
    return-object p0
.end method

.method public final getContext()Lkp;
    .locals 0

    .line 1
    iget-object p0, p0, Lax;->Z:Lap;

    .line 2
    .line 3
    invoke-interface {p0}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final j()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object v0, p0, Lax;->a0:Ljava/lang/Object;

    .line 2
    .line 3
    sget-object v1, Lth1;->a:Lmr1;

    .line 4
    .line 5
    iput-object v1, p0, Lax;->a0:Ljava/lang/Object;

    .line 6
    .line 7
    return-object v0
.end method

.method public final resumeWith(Ljava/lang/Object;)V
    .locals 8

    .line 1
    invoke-static {p1}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    move-object v2, p1

    .line 9
    goto :goto_0

    .line 10
    :cond_0
    new-instance v2, Lcn;

    .line 11
    .line 12
    invoke-direct {v2, v1, v0}, Lcn;-><init>(ZLjava/lang/Throwable;)V

    .line 13
    .line 14
    .line 15
    :goto_0
    iget-object v0, p0, Lax;->Y:Lnp;

    .line 16
    .line 17
    iget-object v3, p0, Lax;->Z:Lap;

    .line 18
    .line 19
    invoke-interface {v3}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 20
    .line 21
    .line 22
    move-result-object v4

    .line 23
    :try_start_0
    invoke-virtual {v0, v4}, Lnp;->y(Lkp;)Z

    .line 24
    .line 25
    .line 26
    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 27
    if-eqz v4, :cond_1

    .line 28
    .line 29
    iput-object v2, p0, Lax;->a0:Ljava/lang/Object;

    .line 30
    .line 31
    iput v1, p0, Lcx;->X:I

    .line 32
    .line 33
    invoke-interface {v3}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-static {v0, p1, p0}, Lth1;->e(Lnp;Lkp;Ljava/lang/Runnable;)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :cond_1
    invoke-static {}, Llg1;->a()Li00;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    iget-wide v4, v0, Li00;->X:J

    .line 46
    .line 47
    const-wide v6, 0x100000000L

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    cmp-long v4, v4, v6

    .line 53
    .line 54
    if-ltz v4, :cond_3

    .line 55
    .line 56
    iput-object v2, p0, Lax;->a0:Ljava/lang/Object;

    .line 57
    .line 58
    iput v1, p0, Lcx;->X:I

    .line 59
    .line 60
    iget-object p1, v0, Li00;->Z:Ls4;

    .line 61
    .line 62
    if-nez p1, :cond_2

    .line 63
    .line 64
    new-instance p1, Ls4;

    .line 65
    .line 66
    invoke-direct {p1}, Ls4;-><init>()V

    .line 67
    .line 68
    .line 69
    iput-object p1, v0, Li00;->Z:Ls4;

    .line 70
    .line 71
    :cond_2
    invoke-virtual {p1, p0}, Ls4;->addLast(Ljava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    return-void

    .line 75
    :cond_3
    const/4 v1, 0x1

    .line 76
    invoke-virtual {v0, v1}, Li00;->B(Z)V

    .line 77
    .line 78
    .line 79
    :try_start_1
    invoke-interface {v3}, Lkotlin/coroutines/Continuation;->getContext()Lkp;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    iget-object v4, p0, Lax;->b0:Ljava/lang/Object;

    .line 84
    .line 85
    invoke-static {v2, v4}, Lku1;->c(Lkp;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    :try_start_2
    invoke-interface {v3, p1}, Lkotlin/coroutines/Continuation;->resumeWith(Ljava/lang/Object;)V

    .line 90
    .line 91
    .line 92
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 93
    .line 94
    :try_start_3
    invoke-static {v2, v4}, Lku1;->a(Lkp;Ljava/lang/Object;)V

    .line 95
    .line 96
    .line 97
    :cond_4
    invoke-virtual {v0}, Li00;->E()Z

    .line 98
    .line 99
    .line 100
    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 101
    if-nez p1, :cond_4

    .line 102
    .line 103
    :goto_1
    invoke-virtual {v0, v1}, Li00;->A(Z)V

    .line 104
    .line 105
    .line 106
    goto :goto_3

    .line 107
    :catchall_0
    move-exception p1

    .line 108
    goto :goto_2

    .line 109
    :catchall_1
    move-exception p1

    .line 110
    :try_start_4
    invoke-static {v2, v4}, Lku1;->a(Lkp;Ljava/lang/Object;)V

    .line 111
    .line 112
    .line 113
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 114
    :goto_2
    :try_start_5
    invoke-virtual {p0, p1}, Lcx;->i(Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 115
    .line 116
    .line 117
    goto :goto_1

    .line 118
    :goto_3
    return-void

    .line 119
    :catchall_2
    move-exception p0

    .line 120
    invoke-virtual {v0, v1}, Li00;->A(Z)V

    .line 121
    .line 122
    .line 123
    throw p0

    .line 124
    :catchall_3
    move-exception p0

    .line 125
    new-instance p1, Lzw;

    .line 126
    .line 127
    invoke-direct {p1, p0, v0, v4}, Lzw;-><init>(Ljava/lang/Throwable;Lnp;Lkp;)V

    .line 128
    .line 129
    .line 130
    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "DispatchedContinuation["

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Lax;->Y:Lnp;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", "

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object p0, p0, Lax;->Z:Lap;

    .line 19
    .line 20
    invoke-static {p0}, Ltu;->b(Lkotlin/coroutines/Continuation;)Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    const/16 p0, 0x5d

    .line 28
    .line 29
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    return-object p0
.end method
