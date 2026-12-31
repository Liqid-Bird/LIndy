.class public final Lfc0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final c:Lfc0;


# instance fields
.field public final a:Lbj2;

.field public final b:Landroid/os/Looper;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lbj2;

    .line 2
    .line 3
    const/16 v1, 0x13

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lbj2;-><init>(I)V

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    new-instance v2, Lfc0;

    .line 13
    .line 14
    invoke-direct {v2, v0, v1}, Lfc0;-><init>(Lbj2;Landroid/os/Looper;)V

    .line 15
    .line 16
    .line 17
    sput-object v2, Lfc0;->c:Lfc0;

    .line 18
    .line 19
    return-void
.end method

.method public constructor <init>(Lbj2;Landroid/os/Looper;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lfc0;->a:Lbj2;

    .line 5
    .line 6
    iput-object p2, p0, Lfc0;->b:Landroid/os/Looper;

    .line 7
    .line 8
    return-void
.end method
