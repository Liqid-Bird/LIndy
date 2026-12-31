.class public final Lsd0;
.super Lwd0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final b:Lsd0;

.field public static final c:Lsd0;


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lsd0;

    .line 2
    .line 3
    const-string v1, "GRAPH_STARTED"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lwd0;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lsd0;->b:Lsd0;

    .line 9
    .line 10
    new-instance v0, Lsd0;

    .line 11
    .line 12
    const-string v1, "GRAPH_STARTING"

    .line 13
    .line 14
    invoke-direct {v0, v1}, Lwd0;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    sput-object v0, Lsd0;->c:Lsd0;

    .line 18
    .line 19
    return-void
.end method
