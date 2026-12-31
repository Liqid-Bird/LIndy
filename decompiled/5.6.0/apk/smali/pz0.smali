.class public final Lpz0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final b:Loz0;

.field public static final c:Lpz0;


# instance fields
.field public final a:Lbs0;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Loz0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-direct {v0, v1, v2, v2}, Loz0;-><init>(ZLjava/util/HashSet;Ljava/util/HashSet;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lpz0;->b:Loz0;

    .line 9
    .line 10
    new-instance v0, Lpz0;

    .line 11
    .line 12
    invoke-direct {v0}, Lpz0;-><init>()V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lpz0;->c:Lpz0;

    .line 16
    .line 17
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lbs0;

    .line 5
    .line 6
    sget-object v1, Lpz0;->b:Loz0;

    .line 7
    .line 8
    invoke-direct {v0, v1}, Lbs0;-><init>(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lpz0;->a:Lbs0;

    .line 12
    .line 13
    return-void
.end method
