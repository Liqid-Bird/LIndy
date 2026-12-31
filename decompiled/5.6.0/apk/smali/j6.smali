.class public final Lj6;
.super Lc0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lj6;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final V:Ljava/lang/String;

.field public final W:Ljava/lang/String;

.field public final X:Ljava/lang/String;

.field public final Y:Ljava/util/List;

.field public final Z:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

.field public final a0:Landroid/app/PendingIntent;

.field public final b0:Landroid/os/Bundle;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lq01;

    .line 2
    .line 3
    const/16 v1, 0x15

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lq01;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lj6;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;Landroid/app/PendingIntent;Landroid/os/Bundle;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lj6;->V:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lj6;->W:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lj6;->X:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {p4}, Lkg2;->f(Ljava/lang/Object;)V

    .line 11
    .line 12
    .line 13
    iput-object p4, p0, Lj6;->Y:Ljava/util/List;

    .line 14
    .line 15
    iput-object p5, p0, Lj6;->Z:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 16
    .line 17
    iput-object p6, p0, Lj6;->a0:Landroid/app/PendingIntent;

    .line 18
    .line 19
    iput-object p7, p0, Lj6;->b0:Landroid/os/Bundle;

    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 2

    .line 1
    instance-of v0, p1, Lj6;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    check-cast p1, Lj6;

    .line 7
    .line 8
    iget-object v0, p0, Lj6;->V:Ljava/lang/String;

    .line 9
    .line 10
    iget-object v1, p1, Lj6;->V:Ljava/lang/String;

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
    iget-object v0, p0, Lj6;->W:Ljava/lang/String;

    .line 19
    .line 20
    iget-object v1, p1, Lj6;->W:Ljava/lang/String;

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
    iget-object v0, p0, Lj6;->X:Ljava/lang/String;

    .line 29
    .line 30
    iget-object v1, p1, Lj6;->X:Ljava/lang/String;

    .line 31
    .line 32
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v0

    .line 36
    if-eqz v0, :cond_1

    .line 37
    .line 38
    iget-object v0, p0, Lj6;->Y:Ljava/util/List;

    .line 39
    .line 40
    iget-object v1, p1, Lj6;->Y:Ljava/util/List;

    .line 41
    .line 42
    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    iget-object v0, p0, Lj6;->a0:Landroid/app/PendingIntent;

    .line 49
    .line 50
    iget-object v1, p1, Lj6;->a0:Landroid/app/PendingIntent;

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
    iget-object v0, p0, Lj6;->Z:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 59
    .line 60
    iget-object v1, p1, Lj6;->Z:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 61
    .line 62
    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    if-eqz v0, :cond_1

    .line 67
    .line 68
    iget-object p0, p0, Lj6;->b0:Landroid/os/Bundle;

    .line 69
    .line 70
    iget-object p1, p1, Lj6;->b0:Landroid/os/Bundle;

    .line 71
    .line 72
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 73
    .line 74
    .line 75
    move-result p0

    .line 76
    if-eqz p0, :cond_1

    .line 77
    .line 78
    const/4 p0, 0x1

    .line 79
    return p0

    .line 80
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 81
    return p0
.end method

.method public final hashCode()I
    .locals 7

    .line 1
    iget-object v5, p0, Lj6;->Z:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 2
    .line 3
    iget-object v6, p0, Lj6;->b0:Landroid/os/Bundle;

    .line 4
    .line 5
    iget-object v0, p0, Lj6;->V:Ljava/lang/String;

    .line 6
    .line 7
    iget-object v1, p0, Lj6;->W:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v2, p0, Lj6;->X:Ljava/lang/String;

    .line 10
    .line 11
    iget-object v3, p0, Lj6;->Y:Ljava/util/List;

    .line 12
    .line 13
    iget-object v4, p0, Lj6;->a0:Landroid/app/PendingIntent;

    .line 14
    .line 15
    filled-new-array/range {v0 .. v6}, [Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0

    .line 19
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 3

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
    iget-object v2, p0, Lj6;->V:Ljava/lang/String;

    .line 9
    .line 10
    invoke-static {p1, v1, v2}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    iget-object v2, p0, Lj6;->W:Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {p1, v1, v2}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const/4 v1, 0x3

    .line 20
    iget-object v2, p0, Lj6;->X:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {p1, v1, v2}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 23
    .line 24
    .line 25
    const/4 v1, 0x4

    .line 26
    iget-object v2, p0, Lj6;->Y:Ljava/util/List;

    .line 27
    .line 28
    invoke-static {p1, v1, v2}, Lxg2;->g(Landroid/os/Parcel;ILjava/util/List;)V

    .line 29
    .line 30
    .line 31
    const/4 v1, 0x5

    .line 32
    iget-object v2, p0, Lj6;->Z:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 33
    .line 34
    invoke-static {p1, v1, v2, p2}, Lxg2;->d(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 35
    .line 36
    .line 37
    const/4 v1, 0x6

    .line 38
    iget-object v2, p0, Lj6;->a0:Landroid/app/PendingIntent;

    .line 39
    .line 40
    invoke-static {p1, v1, v2, p2}, Lxg2;->d(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 41
    .line 42
    .line 43
    const/4 p2, 0x7

    .line 44
    iget-object p0, p0, Lj6;->b0:Landroid/os/Bundle;

    .line 45
    .line 46
    invoke-static {p1, p2, p0}, Lxg2;->a(Landroid/os/Parcel;ILandroid/os/Bundle;)V

    .line 47
    .line 48
    .line 49
    invoke-static {v0, p1}, Lxg2;->l(ILandroid/os/Parcel;)V

    .line 50
    .line 51
    .line 52
    return-void
.end method
