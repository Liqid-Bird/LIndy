.class public abstract Ldt1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lmr1;

.field public static final b:Lmr1;

.field public static final c:Lmr1;

.field public static final d:Lmr1;

.field public static final e:Lmr1;

.field public static final f:Lfz;

.field public static final g:Lfz;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lmr1;

    .line 2
    .line 3
    const-string v1, "COMPLETING_ALREADY"

    .line 4
    .line 5
    const/16 v2, 0x19

    .line 6
    .line 7
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Ldt1;->a:Lmr1;

    .line 11
    .line 12
    new-instance v0, Lmr1;

    .line 13
    .line 14
    const-string v1, "COMPLETING_WAITING_CHILDREN"

    .line 15
    .line 16
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Ldt1;->b:Lmr1;

    .line 20
    .line 21
    new-instance v0, Lmr1;

    .line 22
    .line 23
    const-string v1, "COMPLETING_RETRY"

    .line 24
    .line 25
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    sput-object v0, Ldt1;->c:Lmr1;

    .line 29
    .line 30
    new-instance v0, Lmr1;

    .line 31
    .line 32
    const-string v1, "TOO_LATE_TO_CANCEL"

    .line 33
    .line 34
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    sput-object v0, Ldt1;->d:Lmr1;

    .line 38
    .line 39
    new-instance v0, Lmr1;

    .line 40
    .line 41
    const-string v1, "SEALED"

    .line 42
    .line 43
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    sput-object v0, Ldt1;->e:Lmr1;

    .line 47
    .line 48
    new-instance v0, Lfz;

    .line 49
    .line 50
    const/4 v1, 0x0

    .line 51
    invoke-direct {v0, v1}, Lfz;-><init>(Z)V

    .line 52
    .line 53
    .line 54
    sput-object v0, Ldt1;->f:Lfz;

    .line 55
    .line 56
    new-instance v0, Lfz;

    .line 57
    .line 58
    const/4 v1, 0x1

    .line 59
    invoke-direct {v0, v1}, Lfz;-><init>(Z)V

    .line 60
    .line 61
    .line 62
    sput-object v0, Ldt1;->g:Lfz;

    .line 63
    .line 64
    return-void
.end method

.method public static final a(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .line 1
    instance-of v0, p0, Leh0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-object v0, p0

    .line 6
    check-cast v0, Leh0;

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    :goto_0
    if-eqz v0, :cond_1

    .line 11
    .line 12
    iget-object p0, v0, Leh0;->a:Ldh0;

    .line 13
    .line 14
    :cond_1
    return-object p0
.end method
