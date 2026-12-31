.class public abstract Lhf1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lzp0;

.field public static final b:Lzp0;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    sget-object v0, Lzp0;->c:Ljava/util/HashMap;

    .line 2
    .line 3
    const-class v0, Lgf1;

    .line 4
    .line 5
    invoke-static {v0}, Ln01;->a(Ljava/lang/Class;)Lfl;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "camerax.tag_bundle"

    .line 10
    .line 11
    invoke-static {v1, v0}, Lxf2;->a(Ljava/lang/String;Lfl;)Lzp0;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    sput-object v0, Lhf1;->a:Lzp0;

    .line 16
    .line 17
    const-class v0, Ljava/lang/Integer;

    .line 18
    .line 19
    invoke-static {v0}, Ln01;->a(Ljava/lang/Class;)Lfl;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "use_case_camera_state.tag"

    .line 24
    .line 25
    invoke-static {v1, v0}, Lxf2;->a(Ljava/lang/String;Lfl;)Lzp0;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    sput-object v0, Lhf1;->b:Lzp0;

    .line 30
    .line 31
    return-void
.end method
