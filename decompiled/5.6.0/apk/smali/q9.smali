.class public final Lq9;
.super Lc0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lq9;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final V:Lp9;

.field public final W:Lm9;

.field public final X:Ljava/lang/String;

.field public final Y:Z

.field public final Z:I

.field public final a0:Lo9;

.field public final b0:Ln9;

.field public final c0:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lq01;

    .line 2
    .line 3
    const/16 v1, 0x16

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lq01;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lq9;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Lp9;Lm9;Ljava/lang/String;ZILo9;Ln9;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-static {p1}, Lkg2;->f(Ljava/lang/Object;)V

    .line 5
    .line 6
    .line 7
    iput-object p1, p0, Lq9;->V:Lp9;

    .line 8
    .line 9
    invoke-static {p2}, Lkg2;->f(Ljava/lang/Object;)V

    .line 10
    .line 11
    .line 12
    iput-object p2, p0, Lq9;->W:Lm9;

    .line 13
    .line 14
    iput-object p3, p0, Lq9;->X:Ljava/lang/String;

    .line 15
    .line 16
    iput-boolean p4, p0, Lq9;->Y:Z

    .line 17
    .line 18
    iput p5, p0, Lq9;->Z:I

    .line 19
    .line 20
    const/4 p1, 0x0

    .line 21
    const/4 p2, 0x0

    .line 22
    if-nez p6, :cond_0

    .line 23
    .line 24
    new-instance p6, Lo9;

    .line 25
    .line 26
    invoke-direct {p6, p2, p1, p1}, Lo9;-><init>(Z[BLjava/lang/String;)V

    .line 27
    .line 28
    .line 29
    :cond_0
    iput-object p6, p0, Lq9;->a0:Lo9;

    .line 30
    .line 31
    if-nez p7, :cond_1

    .line 32
    .line 33
    new-instance p7, Ln9;

    .line 34
    .line 35
    invoke-direct {p7, p1, p2}, Ln9;-><init>(Ljava/lang/String;Z)V

    .line 36
    .line 37
    .line 38
    :cond_1
    iput-object p7, p0, Lq9;->b0:Ln9;

    .line 39
    .line 40
    iput-boolean p8, p0, Lq9;->c0:Z

    .line 41
    .line 42
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    instance-of v0, p1, Lq9;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    check-cast p1, Lq9;

    .line 7
    .line 8
    iget-object v0, p0, Lq9;->V:Lp9;

    .line 9
    .line 10
    iget-object v1, p1, Lq9;->V:Lp9;

    .line 11
    .line 12
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 13
    .line 14
    .line 15
    move-result v0

    .line 16
    if-eqz v0, :cond_1

    .line 17
    .line 18
    iget-object v0, p0, Lq9;->W:Lm9;

    .line 19
    .line 20
    iget-object v1, p1, Lq9;->W:Lm9;

    .line 21
    .line 22
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    iget-object v0, p0, Lq9;->a0:Lo9;

    .line 29
    .line 30
    iget-object v1, p1, Lq9;->a0:Lo9;

    .line 31
    .line 32
    invoke-virtual {v0, v1}, Lo9;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_1

    .line 37
    .line 38
    iget-object v0, p0, Lq9;->b0:Ln9;

    .line 39
    .line 40
    iget-object v1, p1, Lq9;->b0:Ln9;

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Ln9;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    iget-object v0, p0, Lq9;->X:Ljava/lang/String;

    .line 49
    .line 50
    iget-object v1, p1, Lq9;->X:Ljava/lang/String;

    .line 51
    .line 52
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v0

    .line 56
    if-eqz v0, :cond_1

    .line 57
    .line 58
    iget-boolean v0, p0, Lq9;->Y:Z

    .line 59
    .line 60
    iget-boolean v1, p1, Lq9;->Y:Z

    .line 61
    .line 62
    if-ne v0, v1, :cond_1

    .line 63
    .line 64
    iget v0, p0, Lq9;->Z:I

    .line 65
    .line 66
    iget v1, p1, Lq9;->Z:I

    .line 67
    .line 68
    if-ne v0, v1, :cond_1

    .line 69
    .line 70
    iget-boolean p0, p0, Lq9;->c0:Z

    .line 71
    .line 72
    iget-boolean p1, p1, Lq9;->c0:Z

    .line 73
    .line 74
    if-ne p0, p1, :cond_1

    .line 75
    .line 76
    const/4 p0, 0x1

    .line 77
    return p0

    .line 78
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 79
    return p0
.end method

.method public final hashCode()I
    .locals 9

    .line 1
    iget-boolean v0, p0, Lq9;->Y:Z

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object v6

    .line 7
    iget v0, p0, Lq9;->Z:I

    .line 8
    .line 9
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v7

    .line 13
    iget-boolean v0, p0, Lq9;->c0:Z

    .line 14
    .line 15
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 16
    .line 17
    .line 18
    move-result-object v8

    .line 19
    iget-object v1, p0, Lq9;->V:Lp9;

    .line 20
    .line 21
    iget-object v2, p0, Lq9;->W:Lm9;

    .line 22
    .line 23
    iget-object v3, p0, Lq9;->a0:Lo9;

    .line 24
    .line 25
    iget-object v4, p0, Lq9;->b0:Ln9;

    .line 26
    .line 27
    iget-object v5, p0, Lq9;->X:Ljava/lang/String;

    .line 28
    .line 29
    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

    .line 1
    const/16 v0, 0x4f45

    .line 2
    .line 3
    invoke-static {v0, p1}, Lxg2;->k(ILandroid/os/Parcel;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    iget-object v2, p0, Lq9;->V:Lp9;

    .line 9
    .line 10
    invoke-static {p1, v1, v2, p2}, Lxg2;->d(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    iget-object v2, p0, Lq9;->W:Lm9;

    .line 15
    .line 16
    invoke-static {p1, v1, v2, p2}, Lxg2;->d(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 17
    .line 18
    .line 19
    const/4 v1, 0x3

    .line 20
    iget-object v2, p0, Lq9;->X:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {p1, v1, v2}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const/4 v1, 0x4

    .line 26
    invoke-static {p1, v1, v1}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 27
    .line 28
    .line 29
    iget-boolean v2, p0, Lq9;->Y:Z

    .line 30
    .line 31
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 32
    .line 33
    .line 34
    const/4 v2, 0x5

    .line 35
    invoke-static {p1, v2, v1}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 36
    .line 37
    .line 38
    iget v2, p0, Lq9;->Z:I

    .line 39
    .line 40
    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 41
    .line 42
    .line 43
    const/4 v2, 0x6

    .line 44
    iget-object v3, p0, Lq9;->a0:Lo9;

    .line 45
    .line 46
    invoke-static {p1, v2, v3, p2}, Lxg2;->d(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 47
    .line 48
    .line 49
    const/4 v2, 0x7

    .line 50
    iget-object v3, p0, Lq9;->b0:Ln9;

    .line 51
    .line 52
    invoke-static {p1, v2, v3, p2}, Lxg2;->d(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 53
    .line 54
    .line 55
    const/16 p2, 0x8

    .line 56
    .line 57
    invoke-static {p1, p2, v1}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 58
    .line 59
    .line 60
    iget-boolean p0, p0, Lq9;->c0:Z

    .line 61
    .line 62
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    .line 64
    .line 65
    invoke-static {v0, p1}, Lxg2;->l(ILandroid/os/Parcel;)V

    .line 66
    .line 67
    .line 68
    return-void
.end method
