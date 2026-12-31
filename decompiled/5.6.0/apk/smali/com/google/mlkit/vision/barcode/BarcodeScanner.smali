.class public interface abstract Lcom/google/mlkit/vision/barcode/BarcodeScanner;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lcom/google/mlkit/vision/interfaces/Detector;
.implements Lfu0;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/google/mlkit/vision/interfaces/Detector<",
        "Ljava/util/List<",
        "Lcom/google/mlkit/vision/barcode/common/Barcode;",
        ">;>;",
        "Lfu0;"
    }
.end annotation


# virtual methods
.method public abstract close()V
    .annotation runtime Lau0;
        value = .enum Ljl0;->ON_DESTROY:Ljl0;
    .end annotation
.end method

.method public abstract synthetic getOptionalFeatures()[Ly10;
.end method

.method public abstract process(Lcom/google/mlkit/vision/common/InputImage;)Llf1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/mlkit/vision/common/InputImage;",
            ")",
            "Llf1;"
        }
    .end annotation
.end method

.method public abstract process(Lqq0;)Llf1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lqq0;",
            ")",
            "Llf1;"
        }
    .end annotation
.end method
