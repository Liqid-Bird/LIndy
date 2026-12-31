.class public final synthetic Lkp0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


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
    iput-object p1, p0, Lkp0;->a:Lgo1;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onError(Landroid/media/MediaPlayer;II)Z
    .locals 5

    .line 1
    iget-object p0, p0, Lkp0;->a:Lgo1;

    .line 2
    .line 3
    iget-object p1, p0, Lgo1;->b:Lc9;

    .line 4
    .line 5
    iget-object v0, p0, Lgo1;->a:Ly5;

    .line 6
    .line 7
    const/16 v1, 0x64

    .line 8
    .line 9
    const-string v2, "}"

    .line 10
    .line 11
    if-ne p2, v1, :cond_0

    .line 12
    .line 13
    const-string p2, "MEDIA_ERROR_SERVER_DIED"

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const-string v1, "MEDIA_ERROR_UNKNOWN {what:"

    .line 17
    .line 18
    invoke-static {v1, v2, p2}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p2

    .line 22
    :goto_0
    const/high16 v1, -0x80000000

    .line 23
    .line 24
    const-string v3, "MEDIA_ERROR_SYSTEM"

    .line 25
    .line 26
    if-eq p3, v1, :cond_5

    .line 27
    .line 28
    const/16 v1, -0x3f2

    .line 29
    .line 30
    if-eq p3, v1, :cond_4

    .line 31
    .line 32
    const/16 v1, -0x3ef

    .line 33
    .line 34
    if-eq p3, v1, :cond_3

    .line 35
    .line 36
    const/16 v1, -0x3ec

    .line 37
    .line 38
    if-eq p3, v1, :cond_2

    .line 39
    .line 40
    const/16 v1, -0x6e

    .line 41
    .line 42
    if-eq p3, v1, :cond_1

    .line 43
    .line 44
    const-string v1, "MEDIA_ERROR_UNKNOWN {extra:"

    .line 45
    .line 46
    invoke-static {v1, v2, p3}, Lgp;->k(Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object p3

    .line 50
    goto :goto_1

    .line 51
    :cond_1
    const-string p3, "MEDIA_ERROR_TIMED_OUT"

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_2
    const-string p3, "MEDIA_ERROR_IO"

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_3
    const-string p3, "MEDIA_ERROR_MALFORMED"

    .line 58
    .line 59
    goto :goto_1

    .line 60
    :cond_4
    const-string p3, "MEDIA_ERROR_UNSUPPORTED"

    .line 61
    .line 62
    goto :goto_1

    .line 63
    :cond_5
    move-object p3, v3

    .line 64
    :goto_1
    iget-boolean v1, p0, Lgo1;->m:Z

    .line 65
    .line 66
    const/4 v2, 0x0

    .line 67
    const-string v4, "AndroidAudioError"

    .line 68
    .line 69
    if-nez v1, :cond_6

    .line 70
    .line 71
    invoke-virtual {p3, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    move-result v1

    .line 75
    if-eqz v1, :cond_6

    .line 76
    .line 77
    new-instance p0, Ljava/lang/StringBuilder;

    .line 78
    .line 79
    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    const-string p2, ", "

    .line 83
    .line 84
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object p0

    .line 94
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    iget-object p1, p1, Lc9;->c:Lg00;

    .line 98
    .line 99
    if-eqz p1, :cond_7

    .line 100
    .line 101
    const-string p2, "Failed to set source. For troubleshooting, see: https://github.com/bluefireteam/audioplayers/blob/main/troubleshooting.md"

    .line 102
    .line 103
    invoke-virtual {p1, v4, p2, p0}, Lg00;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 104
    .line 105
    .line 106
    return v2

    .line 107
    :cond_6
    invoke-virtual {p0, v2}, Lgo1;->h(Z)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 111
    .line 112
    .line 113
    iget-object p0, p1, Lc9;->c:Lg00;

    .line 114
    .line 115
    if-eqz p0, :cond_7

    .line 116
    .line 117
    invoke-virtual {p0, v4, p2, p3}, Lg00;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 118
    .line 119
    .line 120
    :cond_7
    return v2
.end method
