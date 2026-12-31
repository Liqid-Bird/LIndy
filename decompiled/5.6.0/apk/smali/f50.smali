.class public final Lf50;
.super Ljava/lang/RuntimeException;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final V:Ljava/lang/String;

.field public final W:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lf50;->V:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lf50;->W:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final getMessage()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Lf50;->W:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method
