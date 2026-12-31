.class public abstract Ldu1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lmr1;

.field public static final b:Lmr1;

.field public static final c:Lmr1;

.field public static final d:Lmr1;

.field public static final e:Lmr1;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lmr1;

    .line 2
    .line 3
    const-string v1, "STATE_REG"

    .line 4
    .line 5
    const/16 v2, 0x19

    .line 6
    .line 7
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Ldu1;->a:Lmr1;

    .line 11
    .line 12
    new-instance v0, Lmr1;

    .line 13
    .line 14
    const-string v1, "STATE_COMPLETED"

    .line 15
    .line 16
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Ldu1;->b:Lmr1;

    .line 20
    .line 21
    new-instance v0, Lmr1;

    .line 22
    .line 23
    const-string v1, "STATE_CANCELLED"

    .line 24
    .line 25
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 26
    .line 27
    .line 28
    sput-object v0, Ldu1;->c:Lmr1;

    .line 29
    .line 30
    new-instance v0, Lmr1;

    .line 31
    .line 32
    const-string v1, "NO_RESULT"

    .line 33
    .line 34
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    sput-object v0, Ldu1;->d:Lmr1;

    .line 38
    .line 39
    new-instance v0, Lmr1;

    .line 40
    .line 41
    const-string v1, "PARAM_CLAUSE_0"

    .line 42
    .line 43
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 44
    .line 45
    .line 46
    sput-object v0, Ldu1;->e:Lmr1;

    .line 47
    .line 48
    return-void
.end method
