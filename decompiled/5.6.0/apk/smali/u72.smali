.class public final Lu72;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final c:Lu72;


# instance fields
.field public final a:Z

.field public final b:Lcs1;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 1
    const/4 v0, 0x4

    .line 2
    new-array v1, v0, [Ljava/lang/Object;

    .line 3
    .line 4
    new-instance v2, Lu72;

    .line 5
    .line 6
    const/4 v3, 0x0

    .line 7
    invoke-static {v1, v3}, Lcs1;->j([Ljava/lang/Object;I)Lts1;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    invoke-direct {v2, v3, v1}, Lu72;-><init>(ZLts1;)V

    .line 12
    .line 13
    .line 14
    sput-object v2, Lu72;->c:Lu72;

    .line 15
    .line 16
    new-array v1, v0, [Ljava/lang/Object;

    .line 17
    .line 18
    new-instance v2, Luy1;

    .line 19
    .line 20
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 21
    .line 22
    .line 23
    array-length v4, v1

    .line 24
    const/4 v5, 0x1

    .line 25
    if-ge v4, v5, :cond_0

    .line 26
    .line 27
    invoke-static {v4, v5}, Lxi2;->a(II)I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    invoke-static {v1, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    :cond_0
    move-object v4, v1

    .line 36
    add-int/2addr v5, v3

    .line 37
    aput-object v2, v1, v3

    .line 38
    .line 39
    invoke-static {v4, v5}, Lcs1;->j([Ljava/lang/Object;I)Lts1;

    .line 40
    .line 41
    .line 42
    new-array v0, v0, [Ljava/lang/Object;

    .line 43
    .line 44
    invoke-static {v0, v3}, Lcs1;->j([Ljava/lang/Object;I)Lts1;

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public synthetic constructor <init>(ZLts1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Lu72;->a:Z

    .line 5
    .line 6
    iput-object p2, p0, Lu72;->b:Lcs1;

    .line 7
    .line 8
    return-void
.end method
