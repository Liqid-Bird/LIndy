.class public final Lpa2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lfn;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget v0, Lsw1;->a0:I

    .line 2
    .line 3
    sget-object v0, Ley1;->g0:[Ljava/lang/Object;

    .line 4
    .line 5
    new-instance v0, Lry1;

    .line 6
    .line 7
    const-string v1, "FIDO"

    .line 8
    .line 9
    invoke-direct {v0, v1}, Lry1;-><init>(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    new-instance v0, Lfn;

    .line 13
    .line 14
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 15
    .line 16
    invoke-direct {v0, v1}, Lfn;-><init>(Ljava/lang/Object;)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lpa2;->a:Lfn;

    .line 20
    .line 21
    return-void
.end method
