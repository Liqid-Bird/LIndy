.class public abstract Lnc;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lk5;

.field public static final b:Ll5;

.field public static final c:Ll5;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Lmv1;->b(I)Lk5;

    .line 3
    .line 4
    .line 5
    move-result-object v0

    .line 6
    sput-object v0, Lnc;->a:Lk5;

    .line 7
    .line 8
    new-instance v0, Ll5;

    .line 9
    .line 10
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    const-wide/16 v1, 0x0

    .line 14
    .line 15
    iput-wide v1, v0, Ll5;->a:J

    .line 16
    .line 17
    sput-object v0, Lnc;->b:Ll5;

    .line 18
    .line 19
    new-instance v0, Ll5;

    .line 20
    .line 21
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-wide v1, v0, Ll5;->a:J

    .line 25
    .line 26
    sput-object v0, Lnc;->c:Ll5;

    .line 27
    .line 28
    return-void
.end method
