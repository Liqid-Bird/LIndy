.class public final synthetic Lcom/google/mlkit/common/sdkinternal/zzq;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lfu0;


# instance fields
.field public final synthetic zza:[Ly10;


# direct methods
.method public synthetic constructor <init>([Ly10;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/google/mlkit/common/sdkinternal/zzq;->zza:[Ly10;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final getOptionalFeatures()[Ly10;
    .locals 1

    .line 1
    sget-object v0, Lcom/google/mlkit/common/sdkinternal/OptionalModuleUtils;->EMPTY_FEATURES:[Ly10;

    .line 2
    .line 3
    iget-object p0, p0, Lcom/google/mlkit/common/sdkinternal/zzq;->zza:[Ly10;

    .line 4
    .line 5
    return-object p0
.end method
