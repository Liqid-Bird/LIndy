.class public final synthetic Lag0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Leg0;

.field public final synthetic X:I


# direct methods
.method public synthetic constructor <init>(Leg0;II)V
    .locals 0

    .line 1
    iput p3, p0, Lag0;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lag0;->W:Leg0;

    .line 4
    .line 5
    iput p2, p0, Lag0;->X:I

    .line 6
    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget v0, p0, Lag0;->V:I

    .line 2
    .line 3
    const-string v1, "flutter_image_picker_pending_image_uri"

    .line 4
    .line 5
    const-string v2, "flutter_image_picker_shared_preference"

    .line 6
    .line 7
    const/4 v3, -0x1

    .line 8
    iget v4, p0, Lag0;->X:I

    .line 9
    .line 10
    iget-object p0, p0, Lag0;->W:Leg0;

    .line 11
    .line 12
    const-string v5, ""

    .line 13
    .line 14
    const/4 v6, 0x0

    .line 15
    const/4 v7, 0x0

    .line 16
    packed-switch v0, :pswitch_data_0

    .line 17
    .line 18
    .line 19
    if-ne v4, v3, :cond_2

    .line 20
    .line 21
    iget-object v0, p0, Leg0;->d0:Landroid/net/Uri;

    .line 22
    .line 23
    iget-object v3, p0, Leg0;->a0:Lv21;

    .line 24
    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    goto :goto_0

    .line 28
    :cond_0
    iget-object v0, p0, Leg0;->Y:Lyc0;

    .line 29
    .line 30
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v0, Lm40;

    .line 33
    .line 34
    invoke-virtual {v0, v2, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    :goto_0
    new-instance v1, Lyf0;

    .line 47
    .line 48
    invoke-direct {v1, p0, v7}, Lyf0;-><init>(Leg0;I)V

    .line 49
    .line 50
    .line 51
    iget-object p0, v3, Lv21;->W:Ljava/lang/Object;

    .line 52
    .line 53
    check-cast p0, Lm40;

    .line 54
    .line 55
    if-eqz v0, :cond_1

    .line 56
    .line 57
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v5

    .line 61
    :cond_1
    filled-new-array {v5}, [Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    new-instance v2, Lbg0;

    .line 66
    .line 67
    invoke-direct {v2, v1}, Lbg0;-><init>(Lyf0;)V

    .line 68
    .line 69
    .line 70
    invoke-static {p0, v0, v6, v2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 71
    .line 72
    .line 73
    goto :goto_1

    .line 74
    :cond_2
    invoke-virtual {p0, v6}, Leg0;->f(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    :goto_1
    return-void

    .line 78
    :pswitch_0
    if-ne v4, v3, :cond_5

    .line 79
    .line 80
    iget-object v0, p0, Leg0;->d0:Landroid/net/Uri;

    .line 81
    .line 82
    iget-object v3, p0, Leg0;->a0:Lv21;

    .line 83
    .line 84
    if-eqz v0, :cond_3

    .line 85
    .line 86
    goto :goto_2

    .line 87
    :cond_3
    iget-object v0, p0, Leg0;->Y:Lyc0;

    .line 88
    .line 89
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 90
    .line 91
    check-cast v0, Lm40;

    .line 92
    .line 93
    invoke-virtual {v0, v2, v7}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    .line 102
    .line 103
    .line 104
    move-result-object v0

    .line 105
    :goto_2
    new-instance v1, Lyf0;

    .line 106
    .line 107
    const/4 v2, 0x1

    .line 108
    invoke-direct {v1, p0, v2}, Lyf0;-><init>(Leg0;I)V

    .line 109
    .line 110
    .line 111
    iget-object p0, v3, Lv21;->W:Ljava/lang/Object;

    .line 112
    .line 113
    check-cast p0, Lm40;

    .line 114
    .line 115
    if-eqz v0, :cond_4

    .line 116
    .line 117
    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v5

    .line 121
    :cond_4
    filled-new-array {v5}, [Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    new-instance v2, Lbg0;

    .line 126
    .line 127
    invoke-direct {v2, v1}, Lbg0;-><init>(Lyf0;)V

    .line 128
    .line 129
    .line 130
    invoke-static {p0, v0, v6, v2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 131
    .line 132
    .line 133
    goto :goto_3

    .line 134
    :cond_5
    invoke-virtual {p0, v6}, Leg0;->f(Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    :goto_3
    return-void

    .line 138
    nop

    .line 139
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
