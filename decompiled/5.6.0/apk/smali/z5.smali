.class public abstract Lz5;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lao;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lmo2;

    .line 2
    .line 3
    const/16 v1, 0x12

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lmo2;-><init>(I)V

    .line 6
    .line 7
    .line 8
    new-instance v1, Lth0;

    .line 9
    .line 10
    const/16 v2, 0x8

    .line 11
    .line 12
    invoke-direct {v1, v2}, Lth0;-><init>(I)V

    .line 13
    .line 14
    .line 15
    new-instance v2, Lao;

    .line 16
    .line 17
    const-string v3, "Auth.GOOGLE_SIGN_IN_API"

    .line 18
    .line 19
    invoke-direct {v2, v3, v1, v0}, Lao;-><init>(Ljava/lang/String;Lth0;Lmo2;)V

    .line 20
    .line 21
    .line 22
    sput-object v2, Lz5;->a:Lao;

    .line 23
    .line 24
    return-void
.end method
