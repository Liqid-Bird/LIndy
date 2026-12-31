.class public final Lxs1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lcl1;


# instance fields
.field public final synthetic a:I

.field public b:Z

.field public c:Z

.field public d:Li20;

.field public final e:Ljt0;


# direct methods
.method public synthetic constructor <init>(Ljt0;I)V
    .locals 0

    .line 1
    iput p2, p0, Lxs1;->a:I

    .line 2
    .line 3
    const/4 p2, 0x0

    .line 4
    iput-boolean p2, p0, Lxs1;->b:Z

    .line 5
    .line 6
    iput-boolean p2, p0, Lxs1;->c:Z

    .line 7
    .line 8
    iput-object p1, p0, Lxs1;->e:Ljt0;

    .line 9
    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    .line 12
    .line 13
    return-void
.end method


# virtual methods
.method public final add(Ljava/lang/String;)Lcl1;
    .locals 4

    .line 1
    iget v0, p0, Lxs1;->a:I

    .line 2
    .line 3
    const-string v1, "Cannot encode a second value in the ValueEncoderContext"

    .line 4
    .line 5
    iget-object v2, p0, Lxs1;->e:Ljt0;

    .line 6
    .line 7
    const/4 v3, 0x1

    .line 8
    packed-switch v0, :pswitch_data_0

    .line 9
    .line 10
    .line 11
    iget-boolean v0, p0, Lxs1;->b:Z

    .line 12
    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    iput-boolean v3, p0, Lxs1;->b:Z

    .line 16
    .line 17
    check-cast v2, Leu1;

    .line 18
    .line 19
    iget-object v0, p0, Lxs1;->d:Li20;

    .line 20
    .line 21
    iget-boolean v1, p0, Lxs1;->c:Z

    .line 22
    .line 23
    invoke-virtual {v2, v0, p1, v1}, Leu1;->a(Li20;Ljava/lang/Object;Z)Ljt0;

    .line 24
    .line 25
    .line 26
    return-object p0

    .line 27
    :cond_0
    new-instance p0, Ltz;

    .line 28
    .line 29
    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    throw p0

    .line 33
    :pswitch_0
    iget-boolean v0, p0, Lxs1;->b:Z

    .line 34
    .line 35
    if-nez v0, :cond_1

    .line 36
    .line 37
    iput-boolean v3, p0, Lxs1;->b:Z

    .line 38
    .line 39
    check-cast v2, Lrs1;

    .line 40
    .line 41
    iget-object v0, p0, Lxs1;->d:Li20;

    .line 42
    .line 43
    iget-boolean v1, p0, Lxs1;->c:Z

    .line 44
    .line 45
    invoke-virtual {v2, v0, p1, v1}, Lrs1;->a(Li20;Ljava/lang/Object;Z)Ljt0;

    .line 46
    .line 47
    .line 48
    return-object p0

    .line 49
    :cond_1
    new-instance p0, Ltz;

    .line 50
    .line 51
    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    throw p0

    .line 55
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final add(Z)Lcl1;
    .locals 4

    iget v0, p0, Lxs1;->a:I

    const-string v1, "Cannot encode a second value in the ValueEncoderContext"

    iget-object v2, p0, Lxs1;->e:Ljt0;

    const/4 v3, 0x1

    packed-switch v0, :pswitch_data_0

    .line 55
    iget-boolean v0, p0, Lxs1;->b:Z

    if-nez v0, :cond_0

    iput-boolean v3, p0, Lxs1;->b:Z

    .line 56
    check-cast v2, Leu1;

    iget-object v0, p0, Lxs1;->d:Li20;

    iget-boolean v1, p0, Lxs1;->c:Z

    .line 57
    invoke-virtual {v2, v0, p1, v1}, Leu1;->b(Li20;IZ)V

    return-object p0

    .line 58
    :cond_0
    new-instance p0, Ltz;

    .line 59
    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 60
    throw p0

    .line 61
    :pswitch_0
    iget-boolean v0, p0, Lxs1;->b:Z

    if-nez v0, :cond_1

    iput-boolean v3, p0, Lxs1;->b:Z

    .line 62
    check-cast v2, Lrs1;

    iget-object v0, p0, Lxs1;->d:Li20;

    iget-boolean v1, p0, Lxs1;->c:Z

    .line 63
    invoke-virtual {v2, v0, p1, v1}, Lrs1;->b(Li20;IZ)V

    return-object p0

    .line 64
    :cond_1
    new-instance p0, Ltz;

    .line 65
    invoke-direct {p0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .line 66
    throw p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
