.class public Lcom/google/mlkit/vision/barcode/common/Barcode$GeoPoint;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/mlkit/vision/barcode/common/Barcode;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GeoPoint"
.end annotation


# instance fields
.field private final zza:D

.field private final zzb:D


# direct methods
.method public constructor <init>(DD)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-wide p1, p0, Lcom/google/mlkit/vision/barcode/common/Barcode$GeoPoint;->zza:D

    .line 5
    .line 6
    iput-wide p3, p0, Lcom/google/mlkit/vision/barcode/common/Barcode$GeoPoint;->zzb:D

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public getLat()D
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/google/mlkit/vision/barcode/common/Barcode$GeoPoint;->zza:D

    .line 2
    .line 3
    return-wide v0
.end method

.method public getLng()D
    .locals 2

    .line 1
    iget-wide v0, p0, Lcom/google/mlkit/vision/barcode/common/Barcode$GeoPoint;->zzb:D

    .line 2
    .line 3
    return-wide v0
.end method
