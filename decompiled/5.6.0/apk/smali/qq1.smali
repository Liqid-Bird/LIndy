.class public final synthetic Lqq1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lv01;


# instance fields
.field public V:Ljava/lang/Object;


# virtual methods
.method public accept(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 3

    .line 1
    check-cast p2, Lmf1;

    .line 2
    .line 3
    iget-object p0, p0, Lqq1;->V:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast p0, Lnq1;

    .line 6
    .line 7
    check-cast p1, Lrq1;

    .line 8
    .line 9
    new-instance v0, Lpq1;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-direct {v0, p0, p2, v1}, Lpq1;-><init>(Lgc0;Lmf1;I)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Lcom/google/android/gms/common/internal/a;->p()Landroid/os/IInterface;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    check-cast p1, Lpr1;

    .line 20
    .line 21
    invoke-static {}, Lti2;->a()Ly3;

    .line 22
    .line 23
    .line 24
    move-result-object p2

    .line 25
    iget-object p0, p0, Lnq1;->k:Ljava/lang/String;

    .line 26
    .line 27
    invoke-virtual {p1}, Luo1;->b()Landroid/os/Parcel;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    sget v2, Lbr1;->a:I

    .line 32
    .line 33
    invoke-virtual {v1, v0}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-static {v1, p2}, Lbr1;->b(Landroid/os/Parcel;Landroid/os/Parcelable;)V

    .line 40
    .line 41
    .line 42
    const/4 p0, 0x2

    .line 43
    invoke-virtual {p1, p0, v1}, Luo1;->c(ILandroid/os/Parcel;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method
