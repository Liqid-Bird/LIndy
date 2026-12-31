.class public abstract Landroidx/camera/core/internal/compat/quirk/BackportedFixQuirk;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lnz0;


# static fields
.field public static final a:Lcf1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lt1;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lt1;-><init>(I)V

    .line 5
    .line 6
    .line 7
    new-instance v1, Lcf1;

    .line 8
    .line 9
    invoke-direct {v1, v0}, Lcf1;-><init>(Lj90;)V

    .line 10
    .line 11
    .line 12
    sput-object v1, Landroidx/camera/core/internal/compat/quirk/BackportedFixQuirk;->a:Lcf1;

    .line 13
    .line 14
    return-void
.end method
