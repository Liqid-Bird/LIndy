.class public abstract Lnf1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lni0;

.field public static final b:Lxw;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lni0;

    .line 2
    .line 3
    const/4 v1, 0x3

    .line 4
    invoke-direct {v0, v1}, Lni0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Lnf1;->a:Lni0;

    .line 8
    .line 9
    new-instance v0, Lxw;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, v1}, Lxw;-><init>(I)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Lnf1;->b:Lxw;

    .line 16
    .line 17
    return-void
.end method
