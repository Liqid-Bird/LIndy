.class public final enum Lyt1;
.super Ljava/lang/Enum;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final enum zza:Lyt1;

.field public static final enum zzb:Lyt1;

.field public static final enum zzc:Lyt1;

.field private static final synthetic zzd:[Lyt1;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .line 1
    new-instance v0, Lyt1;

    .line 2
    .line 3
    const-string v1, "DEFAULT"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lyt1;->zza:Lyt1;

    .line 10
    .line 11
    new-instance v1, Lyt1;

    .line 12
    .line 13
    const-string v2, "SIGNED"

    .line 14
    .line 15
    const/4 v3, 0x1

    .line 16
    invoke-direct {v1, v2, v3}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lyt1;->zzb:Lyt1;

    .line 20
    .line 21
    new-instance v2, Lyt1;

    .line 22
    .line 23
    const-string v3, "FIXED"

    .line 24
    .line 25
    const/4 v4, 0x2

    .line 26
    invoke-direct {v2, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 27
    .line 28
    .line 29
    sput-object v2, Lyt1;->zzc:Lyt1;

    .line 30
    .line 31
    filled-new-array {v0, v1, v2}, [Lyt1;

    .line 32
    .line 33
    .line 34
    move-result-object v0

    .line 35
    sput-object v0, Lyt1;->zzd:[Lyt1;

    .line 36
    .line 37
    return-void
.end method

.method public static values()[Lyt1;
    .locals 1

    .line 1
    sget-object v0, Lyt1;->zzd:[Lyt1;

    .line 2
    .line 3
    invoke-virtual {v0}, [Lyt1;->clone()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, [Lyt1;

    .line 8
    .line 9
    return-object v0
.end method
