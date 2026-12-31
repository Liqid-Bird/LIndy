.class public final synthetic Lhp0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/media/MediaPlayer$OnPreparedListener;


# instance fields
.field public final synthetic a:Lgo1;


# direct methods
.method public synthetic constructor <init>(Lgo1;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lhp0;->a:Lgo1;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onPrepared(Landroid/media/MediaPlayer;)V
    .locals 4

    .line 1
    iget-object p0, p0, Lhp0;->a:Lgo1;

    .line 2
    .line 3
    const/4 p1, 0x1

    .line 4
    invoke-virtual {p0, p1}, Lgo1;->h(Z)V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lgo1;->a:Ly5;

    .line 8
    .line 9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 10
    .line 11
    .line 12
    iget-object v0, p0, Lgo1;->b:Lc9;

    .line 13
    .line 14
    iget-boolean v1, p0, Lgo1;->m:Z

    .line 15
    .line 16
    if-eqz v1, :cond_0

    .line 17
    .line 18
    iget-object v1, p0, Lgo1;->e:Lnw0;

    .line 19
    .line 20
    if-eqz v1, :cond_0

    .line 21
    .line 22
    invoke-interface {v1}, Lnw0;->getDuration()Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const/4 v1, 0x0

    .line 28
    :goto_0
    if-eqz v1, :cond_1

    .line 29
    .line 30
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 31
    .line 32
    .line 33
    move-result v1

    .line 34
    goto :goto_1

    .line 35
    :cond_1
    const/4 v1, 0x0

    .line 36
    :goto_1
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    new-instance v2, Lbv0;

    .line 41
    .line 42
    const-string v3, "value"

    .line 43
    .line 44
    invoke-direct {v2, v3, v1}, Lbv0;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 45
    .line 46
    .line 47
    filled-new-array {v2}, [Lbv0;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-static {v1}, Lbp0;->a([Lbv0;)Ljava/util/HashMap;

    .line 52
    .line 53
    .line 54
    move-result-object v1

    .line 55
    const-string v2, "audio.onDuration"

    .line 56
    .line 57
    invoke-virtual {v0, v2, v1}, Lc9;->d(Ljava/lang/String;Ljava/util/HashMap;)V

    .line 58
    .line 59
    .line 60
    iget-boolean v0, p0, Lgo1;->n:Z

    .line 61
    .line 62
    if-eqz v0, :cond_2

    .line 63
    .line 64
    invoke-virtual {p0}, Lgo1;->f()V

    .line 65
    .line 66
    .line 67
    :cond_2
    iget v0, p0, Lgo1;->o:I

    .line 68
    .line 69
    if-ltz v0, :cond_4

    .line 70
    .line 71
    iget-object v0, p0, Lgo1;->e:Lnw0;

    .line 72
    .line 73
    if-eqz v0, :cond_3

    .line 74
    .line 75
    invoke-interface {v0}, Lnw0;->f()Z

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-ne v0, p1, :cond_3

    .line 80
    .line 81
    goto :goto_2

    .line 82
    :cond_3
    iget-object p1, p0, Lgo1;->e:Lnw0;

    .line 83
    .line 84
    if-eqz p1, :cond_4

    .line 85
    .line 86
    iget p0, p0, Lgo1;->o:I

    .line 87
    .line 88
    invoke-interface {p1, p0}, Lnw0;->seekTo(I)V

    .line 89
    .line 90
    .line 91
    :cond_4
    :goto_2
    return-void
.end method
