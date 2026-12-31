.class public final Lka2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final b:Lka2;


# instance fields
.field public final a:Lhv1;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lka2;

    .line 2
    .line 3
    invoke-direct {v0}, Lka2;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lka2;->b:Lka2;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lpa2;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance v1, Lhv1;

    .line 10
    .line 11
    invoke-direct {v1, v0}, Lhv1;-><init>(Ljava/lang/Object;)V

    .line 12
    .line 13
    .line 14
    iput-object v1, p0, Lka2;->a:Lhv1;

    .line 15
    .line 16
    return-void
.end method
