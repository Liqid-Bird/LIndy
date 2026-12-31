.class public final Lhr0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lpw0;


# instance fields
.field public final V:Ldk0;

.field public W:Z


# direct methods
.method public constructor <init>(Ldk0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lhr0;->V:Ldk0;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final b(I[Ljava/lang/String;[I)Z
    .locals 1

    .line 1
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    iget-boolean p2, p0, Lhr0;->W:Z

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    if-nez p2, :cond_3

    .line 11
    .line 12
    const/16 p2, 0x786

    .line 13
    .line 14
    if-eq p1, p2, :cond_0

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_0
    const/4 p1, 0x1

    .line 18
    iput-boolean p1, p0, Lhr0;->W:Z

    .line 19
    .line 20
    array-length p2, p3

    .line 21
    iget-object p0, p0, Lhr0;->V:Ldk0;

    .line 22
    .line 23
    if-nez p2, :cond_1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    aget p2, p3, v0

    .line 27
    .line 28
    if-eqz p2, :cond_2

    .line 29
    .line 30
    :goto_0
    const-string p2, "MOBILE_SCANNER_CAMERA_PERMISSION_DENIED"

    .line 31
    .line 32
    invoke-virtual {p0, p2}, Ldk0;->z(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    return p1

    .line 36
    :cond_2
    const/4 p2, 0x0

    .line 37
    invoke-virtual {p0, p2}, Ldk0;->z(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    return p1

    .line 41
    :cond_3
    :goto_1
    return v0
.end method
