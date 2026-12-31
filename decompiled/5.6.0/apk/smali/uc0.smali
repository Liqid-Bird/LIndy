.class public final Luc0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Low0;
.implements Lqc0;


# instance fields
.field public final V:Landroid/content/Context;

.field public final W:Lvc0;

.field public final X:Llp;

.field public Y:Lm40;

.field public Z:Lw20;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lvc0;Llp;)V
    .locals 1

    .line 1
    sget-object v0, Lwc0;->V:Lwc0;

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object p1, p0, Luc0;->V:Landroid/content/Context;

    .line 10
    .line 11
    iput-object p2, p0, Luc0;->W:Lvc0;

    .line 12
    .line 13
    iput-object p3, p0, Luc0;->X:Llp;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final a(IILandroid/content/Intent;)Z
    .locals 2

    .line 1
    const p2, 0xd02e

    .line 2
    .line 3
    .line 4
    if-ne p1, p2, :cond_1

    .line 5
    .line 6
    iget-object p1, p0, Luc0;->Z:Lw20;

    .line 7
    .line 8
    if-eqz p1, :cond_0

    .line 9
    .line 10
    const/4 p2, 0x0

    .line 11
    iput-object p2, p0, Luc0;->Z:Lw20;

    .line 12
    .line 13
    :try_start_0
    sget-object v0, Lwc0;->V:Lwc0;

    .line 14
    .line 15
    iget-object p0, p0, Luc0;->V:Landroid/content/Context;

    .line 16
    .line 17
    invoke-virtual {v0, p0}, Lwc0;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    invoke-static {p3}, Lnq1;->d(Landroid/content/Intent;)Lj6;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    new-instance p3, Lmv0;

    .line 25
    .line 26
    iget-object v0, p0, Lj6;->W:Ljava/lang/String;

    .line 27
    .line 28
    iget-object v1, p0, Lj6;->V:Ljava/lang/String;

    .line 29
    .line 30
    iget-object p0, p0, Lj6;->Y:Ljava/util/List;

    .line 31
    .line 32
    invoke-direct {p3, v0, v1, p0}, Lmv0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 33
    .line 34
    .line 35
    invoke-static {p3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    invoke-virtual {p1, p0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lv3; {:try_start_0 .. :try_end_0} :catch_0

    .line 44
    .line 45
    .line 46
    const/4 p0, 0x1

    .line 47
    return p0

    .line 48
    :catch_0
    move-exception p0

    .line 49
    new-instance p3, Lk6;

    .line 50
    .line 51
    sget-object v0, Lm6;->API_EXCEPTION:Lm6;

    .line 52
    .line 53
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    invoke-direct {p3, v0, p0, p2}, Lk6;-><init>(Lm6;Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-static {p3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    move-result-object p0

    .line 64
    invoke-static {p0}, Lkotlin/Result;->box-impl(Ljava/lang/Object;)Lkotlin/Result;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    invoke-virtual {p1, p0}, Lw20;->d(Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_0
    const-string p0, "google_sign_in"

    .line 73
    .line 74
    const-string p1, "Unexpected authorization result callback"

    .line 75
    .line 76
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    .line 78
    .line 79
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 80
    return p0
.end method
