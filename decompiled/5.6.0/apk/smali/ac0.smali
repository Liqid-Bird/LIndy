.class public final Lac0;
.super Lc0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lac0;",
            ">;"
        }
    .end annotation
.end field

.field public static final j0:[Lcom/google/android/gms/common/api/Scope;

.field public static final k0:[Ly10;


# instance fields
.field public final V:I

.field public final W:I

.field public final X:I

.field public Y:Ljava/lang/String;

.field public Z:Landroid/os/IBinder;

.field public a0:[Lcom/google/android/gms/common/api/Scope;

.field public b0:Landroid/os/Bundle;

.field public c0:Landroid/accounts/Account;

.field public d0:[Ly10;

.field public e0:[Ly10;

.field public final f0:Z

.field public final g0:I

.field public h0:Z

.field public final i0:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lut1;

    .line 2
    .line 3
    const/16 v1, 0x13

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lut1;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lac0;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    new-array v1, v0, [Lcom/google/android/gms/common/api/Scope;

    .line 12
    .line 13
    sput-object v1, Lac0;->j0:[Lcom/google/android/gms/common/api/Scope;

    .line 14
    .line 15
    new-array v0, v0, [Ly10;

    .line 16
    .line 17
    sput-object v0, Lac0;->k0:[Ly10;

    .line 18
    .line 19
    return-void
.end method

.method public constructor <init>(IIILjava/lang/String;Landroid/os/IBinder;[Lcom/google/android/gms/common/api/Scope;Landroid/os/Bundle;Landroid/accounts/Account;[Ly10;[Ly10;ZIZLjava/lang/String;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-nez p6, :cond_0

    .line 2
    sget-object v1, Lac0;->j0:[Lcom/google/android/gms/common/api/Scope;

    goto :goto_0

    :cond_0
    move-object v1, p6

    :goto_0
    if-nez p7, :cond_1

    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    goto :goto_1

    :cond_1
    move-object v2, p7

    :goto_1
    sget-object v3, Lac0;->k0:[Ly10;

    if-nez p9, :cond_2

    move-object v4, v3

    goto :goto_2

    :cond_2
    move-object/from16 v4, p9

    :goto_2
    if-nez p10, :cond_3

    goto :goto_3

    :cond_3
    move-object/from16 v3, p10

    :goto_3
    iput p1, p0, Lac0;->V:I

    iput p2, p0, Lac0;->W:I

    iput p3, p0, Lac0;->X:I

    .line 3
    const-string p2, "com.google.android.gms"

    invoke-virtual {p2, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_4

    iput-object p2, p0, Lac0;->Y:Ljava/lang/String;

    goto :goto_4

    .line 4
    :cond_4
    iput-object p4, p0, Lac0;->Y:Ljava/lang/String;

    :goto_4
    const/4 p2, 0x2

    if-ge p1, p2, :cond_7

    const/4 p1, 0x0

    if-eqz p5, :cond_6

    .line 5
    sget p3, Lb1;->b:I

    .line 6
    const-string p3, "com.google.android.gms.common.internal.IAccountAccessor"

    invoke-interface {p5, p3}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    instance-of v5, v0, Lle0;

    if-eqz v5, :cond_5

    .line 7
    check-cast v0, Lle0;

    goto :goto_5

    :cond_5
    new-instance v0, Lno2;

    .line 8
    invoke-direct {v0, p5, p3, p2}, Luo1;-><init>(Landroid/os/IBinder;Ljava/lang/String;I)V

    .line 9
    :goto_5
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v5

    .line 10
    :try_start_0
    check-cast v0, Lno2;

    .line 11
    invoke-virtual {v0}, Luo1;->e()Landroid/os/Parcel;

    move-result-object p3

    .line 12
    invoke-virtual {v0, p2, p3}, Luo1;->d(ILandroid/os/Parcel;)Landroid/os/Parcel;

    move-result-object p2

    sget-object p3, Landroid/accounts/Account;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 13
    invoke-static {p2, p3}, Law1;->a(Landroid/os/Parcel;Landroid/os/Parcelable$Creator;)Landroid/os/Parcelable;

    move-result-object p3

    check-cast p3, Landroid/accounts/Account;

    .line 14
    invoke-virtual {p2}, Landroid/os/Parcel;->recycle()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    move-object p1, p3

    goto :goto_6

    :catch_0
    :try_start_1
    const-string p2, "AccountAccessor"

    const-string p3, "Remote account accessor probably died"

    .line 16
    invoke-static {p2, p3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 17
    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object p0, v0

    invoke-static {v5, v6}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 18
    throw p0

    .line 19
    :cond_6
    :goto_6
    iput-object p1, p0, Lac0;->c0:Landroid/accounts/Account;

    goto :goto_7

    :cond_7
    iput-object p5, p0, Lac0;->Z:Landroid/os/IBinder;

    move-object p1, p8

    goto :goto_6

    :goto_7
    iput-object v1, p0, Lac0;->a0:[Lcom/google/android/gms/common/api/Scope;

    iput-object v2, p0, Lac0;->b0:Landroid/os/Bundle;

    iput-object v4, p0, Lac0;->d0:[Ly10;

    iput-object v3, p0, Lac0;->e0:[Ly10;

    move/from16 p1, p11

    iput-boolean p1, p0, Lac0;->f0:Z

    move/from16 p1, p12

    iput p1, p0, Lac0;->g0:I

    move/from16 p1, p13

    iput-boolean p1, p0, Lac0;->h0:Z

    move-object/from16 p1, p14

    iput-object p1, p0, Lac0;->i0:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Lut1;->a(Lac0;Landroid/os/Parcel;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method
