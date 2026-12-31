.class public final Lah;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lp21;


# instance fields
.field public final synthetic b:I

.field public final c:Lp21;


# direct methods
.method public constructor <init>(JI)V
    .locals 1

    .line 1
    iput p3, p0, Lah;->b:I

    .line 2
    .line 3
    packed-switch p3, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p3, Lah;

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    invoke-direct {p3, p1, p2, v0}, Lah;-><init>(JI)V

    .line 13
    .line 14
    .line 15
    iput-object p3, p0, Lah;->c:Lp21;

    .line 16
    .line 17
    return-void

    .line 18
    :pswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    .line 20
    .line 21
    new-instance p3, Ltg1;

    .line 22
    .line 23
    new-instance v0, Lzg;

    .line 24
    .line 25
    invoke-direct {v0, p1, p2}, Lzg;-><init>(J)V

    .line 26
    .line 27
    .line 28
    invoke-direct {p3, p1, p2, v0}, Ltg1;-><init>(JLp21;)V

    .line 29
    .line 30
    .line 31
    iput-object p3, p0, Lah;->c:Lp21;

    .line 32
    .line 33
    return-void

    .line 34
    nop

    .line 35
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method public final a(Lyg;)Lo21;
    .locals 1

    .line 1
    iget v0, p0, Lah;->b:I

    .line 2
    .line 3
    iget-object p0, p0, Lah;->c:Lp21;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Ltg1;

    .line 9
    .line 10
    invoke-virtual {p0, p1}, Ltg1;->a(Lyg;)Lo21;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0

    .line 15
    :pswitch_0
    check-cast p0, Lah;

    .line 16
    .line 17
    iget-object p0, p0, Lah;->c:Lp21;

    .line 18
    .line 19
    check-cast p0, Ltg1;

    .line 20
    .line 21
    invoke-virtual {p0, p1}, Ltg1;->a(Lyg;)Lo21;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    iget-boolean p0, p0, Lo21;->b:Z

    .line 26
    .line 27
    if-nez p0, :cond_1

    .line 28
    .line 29
    iget-object p0, p1, Lyg;->c:Ljava/io/Serializable;

    .line 30
    .line 31
    check-cast p0, Ljava/lang/Throwable;

    .line 32
    .line 33
    instance-of p1, p0, Lti;

    .line 34
    .line 35
    if-eqz p1, :cond_0

    .line 36
    .line 37
    const-string p1, "CameraX"

    .line 38
    .line 39
    const-string v0, "The device might underreport the amount of the cameras. Finish the initialize task since we are already reaching the maximum number of retries."

    .line 40
    .line 41
    invoke-static {p1, v0}, Lnf2;->b(Ljava/lang/String;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    check-cast p0, Lti;

    .line 45
    .line 46
    iget p0, p0, Lti;->V:I

    .line 47
    .line 48
    if-lez p0, :cond_0

    .line 49
    .line 50
    sget-object p0, Lo21;->f:Lo21;

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :cond_0
    sget-object p0, Lo21;->d:Lo21;

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_1
    sget-object p0, Lo21;->e:Lo21;

    .line 57
    .line 58
    :goto_0
    return-object p0

    .line 59
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final b()J
    .locals 2

    .line 1
    iget v0, p0, Lah;->b:I

    .line 2
    .line 3
    iget-object p0, p0, Lah;->c:Lp21;

    .line 4
    .line 5
    packed-switch v0, :pswitch_data_0

    .line 6
    .line 7
    .line 8
    check-cast p0, Ltg1;

    .line 9
    .line 10
    iget-wide v0, p0, Ltg1;->b:J

    .line 11
    .line 12
    return-wide v0

    .line 13
    :pswitch_0
    check-cast p0, Lah;

    .line 14
    .line 15
    iget-object p0, p0, Lah;->c:Lp21;

    .line 16
    .line 17
    check-cast p0, Ltg1;

    .line 18
    .line 19
    iget-wide v0, p0, Ltg1;->b:J

    .line 20
    .line 21
    return-wide v0

    .line 22
    nop

    .line 23
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
