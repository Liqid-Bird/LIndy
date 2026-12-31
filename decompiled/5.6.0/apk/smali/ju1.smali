.class public abstract Lju1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lmr1;

.field public static final b:Lmr1;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lmr1;

    .line 2
    .line 3
    const-string v1, "NONE"

    .line 4
    .line 5
    const/16 v2, 0x19

    .line 6
    .line 7
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Lju1;->a:Lmr1;

    .line 11
    .line 12
    new-instance v0, Lmr1;

    .line 13
    .line 14
    const-string v1, "PENDING"

    .line 15
    .line 16
    invoke-direct {v0, v2, v1}, Lmr1;-><init>(ILjava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lju1;->b:Lmr1;

    .line 20
    .line 21
    return-void
.end method

.method public static final a(Ljava/lang/Object;)Ltb1;
    .locals 1

    .line 1
    new-instance v0, Ltb1;

    .line 2
    .line 3
    if-nez p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Lmt1;->a:Lmr1;

    .line 6
    .line 7
    :cond_0
    invoke-direct {v0, p0}, Ltb1;-><init>(Ljava/lang/Object;)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method
