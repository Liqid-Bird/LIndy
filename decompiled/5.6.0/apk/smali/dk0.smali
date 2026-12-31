.class public final Ldk0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lnq0;
.implements Lnw0;
.implements Lly0;
.implements Ls9;
.implements Lf31;
.implements Lj9;
.implements Lla0;
.implements Lbf1;
.implements Ltm1;
.implements Lxt0;


# static fields
.field public static Y:Ldk0;

.field public static Z:Lyx;


# instance fields
.field public final synthetic V:I

.field public W:Ljava/lang/Object;

.field public X:Ljava/lang/Object;


# direct methods
.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Ldk0;->V:I

    sparse-switch p1, :sswitch_data_0

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 141
    new-instance p1, Landroid/util/LongSparseArray;

    invoke-direct {p1}, Landroid/util/LongSparseArray;-><init>()V

    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 142
    new-instance p1, Ljava/util/PriorityQueue;

    invoke-direct {p1}, Ljava/util/PriorityQueue;-><init>()V

    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    return-void

    .line 143
    :sswitch_0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 144
    const-class p1, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;

    .line 145
    sget-object v0, Lkw;->a:Lrz0;

    invoke-virtual {v0, p1}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    move-result-object p1

    .line 146
    check-cast p1, Landroidx/camera/core/internal/compat/quirk/ImageCaptureFailedForSpecificCombinationQuirk;

    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 147
    const-class p1, Landroidx/camera/core/internal/compat/quirk/PreviewGreenTintQuirk;

    .line 148
    sget-object v0, Lkw;->a:Lrz0;

    invoke-virtual {v0, p1}, Lrz0;->b(Ljava/lang/Class;)Lnz0;

    move-result-object p1

    .line 149
    check-cast p1, Landroidx/camera/core/internal/compat/quirk/PreviewGreenTintQuirk;

    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    return-void

    .line 150
    :sswitch_1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 151
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    return-void

    .line 152
    :sswitch_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void

    :sswitch_data_0
    .sparse-switch
        0xc -> :sswitch_2
        0xf -> :sswitch_1
        0x14 -> :sswitch_0
    .end sparse-switch
.end method

.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 153
    iput p1, p0, Ldk0;->V:I

    iput-object p2, p0, Ldk0;->W:Ljava/lang/Object;

    iput-object p3, p0, Ldk0;->X:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x4

    iput v0, p0, Ldk0;->V:I

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 165
    iput-object v0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 166
    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    const/16 v0, 0xb

    iput v0, p0, Ldk0;->V:I

    .line 113
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 114
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "FlutterSecureStorageConfiguration:"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    .line 115
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 116
    const-string p2, "FlutterSecureStorageConfiguration"

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Landroid/view/View;Landroid/view/inputmethod/InputMethodManager;Lv21;)V
    .locals 2

    const/16 v0, 0x11

    iput v0, p0, Ldk0;->V:I

    .line 119
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 120
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_0

    .line 121
    invoke-static {p1}, Ltx0;->c(Landroid/view/View;)V

    .line 122
    :cond_0
    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    .line 123
    iput-object p2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 124
    iput-object p0, p3, Lv21;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ldh1;Lq61;)V
    .locals 1

    const/4 v0, 0x6

    iput v0, p0, Ldk0;->V:I

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 94
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 95
    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 96
    iput-object p2, p0, Ldk0;->X:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lgo1;)V
    .locals 2

    const/4 v0, 0x3

    iput v0, p0, Ldk0;->V:I

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 98
    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 99
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    .line 100
    new-instance v1, Lhp0;

    invoke-direct {v1, p1}, Lhp0;-><init>(Lgo1;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 101
    new-instance v1, Lip0;

    invoke-direct {v1, p1}, Lip0;-><init>(Lgo1;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 102
    new-instance v1, Ljp0;

    invoke-direct {v1, p1}, Ljp0;-><init>(Lgo1;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnSeekCompleteListener(Landroid/media/MediaPlayer$OnSeekCompleteListener;)V

    .line 103
    new-instance v1, Lkp0;

    invoke-direct {v1, p1}, Lkp0;-><init>(Lgo1;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    .line 104
    new-instance v1, Llp0;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnBufferingUpdateListener(Landroid/media/MediaPlayer$OnBufferingUpdateListener;)V

    .line 105
    iget-object p1, p1, Lgo1;->c:Lr5;

    .line 106
    invoke-virtual {p1}, Lr5;->a()Landroid/media/AudioAttributes;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 107
    iput-object v0, p0, Ldk0;->X:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;IZ)V
    .locals 0

    .line 93
    iput p3, p0, Ldk0;->V:I

    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    iput-object p2, p0, Ldk0;->W:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Llt;I)V
    .locals 8

    .line 1
    iput p2, p0, Ldk0;->V:I

    .line 2
    .line 3
    sparse-switch p2, :sswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    new-instance p2, Lv21;

    .line 10
    .line 11
    const/16 v0, 0x12

    .line 12
    .line 13
    invoke-direct {p2, v0, p0}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    new-instance v1, Lx0;

    .line 17
    .line 18
    sget-object v4, Lbj2;->d0:Lbj2;

    .line 19
    .line 20
    const/4 v5, 0x0

    .line 21
    const/16 v6, 0xc

    .line 22
    .line 23
    const-string v3, "flutter/localization"

    .line 24
    .line 25
    move-object v2, p1

    .line 26
    invoke-direct/range {v1 .. v6}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 27
    .line 28
    .line 29
    iput-object v1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 30
    .line 31
    invoke-virtual {v1, p2}, Lx0;->E(Lnq0;)V

    .line 32
    .line 33
    .line 34
    return-void

    .line 35
    :sswitch_0
    move-object v3, p1

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    new-instance p1, Lte1;

    .line 40
    .line 41
    const/4 p2, 0x1

    .line 42
    invoke-direct {p1, p2, p0}, Lte1;-><init>(ILjava/lang/Object;)V

    .line 43
    .line 44
    .line 45
    new-instance v2, Lx0;

    .line 46
    .line 47
    sget-object v5, Lbj2;->d0:Lbj2;

    .line 48
    .line 49
    const/4 v6, 0x0

    .line 50
    const/16 v7, 0xc

    .line 51
    .line 52
    const-string v4, "flutter/textinput"

    .line 53
    .line 54
    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 55
    .line 56
    .line 57
    iput-object v2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 58
    .line 59
    invoke-virtual {v2, p1}, Lx0;->E(Lnq0;)V

    .line 60
    .line 61
    .line 62
    return-void

    .line 63
    :sswitch_1
    move-object v3, p1

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    .line 66
    .line 67
    new-instance p1, Ld50;

    .line 68
    .line 69
    const/16 p2, 0x14

    .line 70
    .line 71
    invoke-direct {p1, p2, p0}, Ld50;-><init>(ILjava/lang/Object;)V

    .line 72
    .line 73
    .line 74
    new-instance v2, Lx0;

    .line 75
    .line 76
    sget-object v5, Lbj2;->d0:Lbj2;

    .line 77
    .line 78
    const/4 v6, 0x0

    .line 79
    const/16 v7, 0xc

    .line 80
    .line 81
    const-string v4, "flutter/platform"

    .line 82
    .line 83
    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 84
    .line 85
    .line 86
    iput-object v2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 87
    .line 88
    invoke-virtual {v2, p1}, Lx0;->E(Lnq0;)V

    .line 89
    .line 90
    .line 91
    return-void

    .line 92
    nop

    .line 93
    :sswitch_data_0
    .sparse-switch
        0xd -> :sswitch_1
        0x19 -> :sswitch_0
    .end sparse-switch
.end method

.method public constructor <init>(Llt;Landroid/content/pm/PackageManager;)V
    .locals 8

    const/16 v0, 0xe

    iput v0, p0, Ldk0;->V:I

    .line 154
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 155
    new-instance v0, Lv21;

    const/16 v1, 0x18

    invoke-direct {v0, v1, p0}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 156
    iput-object p2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 157
    iget-object v3, p1, Llt;->Z:Lv21;

    .line 158
    new-instance p0, Lbj2;

    const/16 p1, 0x15

    .line 159
    invoke-direct {p0, p1}, Lbj2;-><init>(I)V

    .line 160
    invoke-virtual {v3, p0}, Lv21;->b(Lbj2;)Lbj2;

    move-result-object v6

    .line 161
    new-instance v2, Lx0;

    .line 162
    sget-object v5, Llb1;->V:Llb1;

    const/16 v7, 0xc

    const-string v4, "flutter/processtext"

    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 163
    invoke-virtual {v2, v0}, Lx0;->E(Lnq0;)V

    return-void
.end method

.method public constructor <init>(Lmr1;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Ldk0;->V:I

    .line 117
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    .line 118
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lox0;)V
    .locals 1

    const/16 p1, 0x1c

    iput p1, p0, Ldk0;->V:I

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    .line 139
    new-instance p1, Ljava/util/ArrayDeque;

    const/4 v0, 0x3

    invoke-direct {p1, v0}, Ljava/util/ArrayDeque;-><init>(I)V

    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lsi;)V
    .locals 1

    const/16 v0, 0x15

    iput v0, p0, Ldk0;->V:I

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 168
    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    const/4 p1, 0x0

    .line 169
    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lte1;)V
    .locals 2

    const/16 v0, 0x1b

    iput v0, p0, Ldk0;->V:I

    .line 125
    new-instance v0, Lao;

    const/4 v1, 0x7

    invoke-direct {v0, v1}, Lao;-><init>(I)V

    .line 126
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 127
    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 128
    iput-object v0, p0, Ldk0;->X:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lur0;Lmr1;)V
    .locals 1

    const/16 v0, 0xa

    iput v0, p0, Ldk0;->V:I

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 110
    iput-object p2, p0, Ldk0;->X:Ljava/lang/Object;

    .line 111
    new-instance p1, Lv21;

    const/16 v0, 0x14

    invoke-direct {p1, v0, p0}, Lv21;-><init>(ILjava/lang/Object;)V

    .line 112
    iput-object p1, p2, Lmr1;->W:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ly5;)V
    .locals 1

    const/16 v0, 0x13

    iput v0, p0, Ldk0;->V:I

    .line 170
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 171
    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 172
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Lyl0;Lzl1;)V
    .locals 2

    const/4 v0, 0x1

    iput v0, p0, Ldk0;->V:I

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 130
    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 131
    new-instance p1, Le31;

    sget-object v0, Ltn0;->e:Lm80;

    invoke-direct {p1, p2, v0}, Le31;-><init>(Lzl1;Lyl1;)V

    .line 132
    const-class p2, Ltn0;

    invoke-virtual {p2}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 133
    const-string v1, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Le31;->d(Ljava/lang/Class;Ljava/lang/String;)Lxl1;

    move-result-object p1

    .line 134
    check-cast p1, Ltn0;

    .line 135
    iput-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    return-void

    .line 136
    :cond_0
    const-string p0, "Local and anonymous classes can not be ViewModels"

    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public static k(Ljava/lang/String;IIII)Ljava/util/HashMap;
    .locals 2

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "text"

    .line 7
    .line 8
    invoke-virtual {v0, v1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    const-string p0, "selectionBase"

    .line 12
    .line 13
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    const-string p0, "selectionExtent"

    .line 21
    .line 22
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    const-string p0, "composingBase"

    .line 30
    .line 31
    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 32
    .line 33
    .line 34
    move-result-object p1

    .line 35
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    const-string p0, "composingExtent"

    .line 39
    .line 40
    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    invoke-virtual {v0, p0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    .line 46
    .line 47
    return-object v0
.end method

.method public static n(Lorg/json/JSONObject;)Ldh1;
    .locals 12

    .line 1
    const-string v0, "statusBarColor"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/4 v2, 0x0

    .line 8
    if-nez v1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    move-object v4, v0

    .line 19
    goto :goto_0

    .line 20
    :cond_0
    move-object v4, v2

    .line 21
    :goto_0
    const-string v0, "statusBarIconBrightness"

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    if-nez v1, :cond_1

    .line 28
    .line 29
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    invoke-static {v0}, Lnv0;->a(Ljava/lang/String;)Lnv0;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    move-object v5, v0

    .line 38
    goto :goto_1

    .line 39
    :cond_1
    move-object v5, v2

    .line 40
    :goto_1
    const-string v0, "systemStatusBarContrastEnforced"

    .line 41
    .line 42
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 43
    .line 44
    .line 45
    move-result v1

    .line 46
    if-nez v1, :cond_2

    .line 47
    .line 48
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 53
    .line 54
    .line 55
    move-result-object v0

    .line 56
    move-object v6, v0

    .line 57
    goto :goto_2

    .line 58
    :cond_2
    move-object v6, v2

    .line 59
    :goto_2
    const-string v0, "systemNavigationBarColor"

    .line 60
    .line 61
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    if-nez v1, :cond_3

    .line 66
    .line 67
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 68
    .line 69
    .line 70
    move-result v0

    .line 71
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    move-object v7, v0

    .line 76
    goto :goto_3

    .line 77
    :cond_3
    move-object v7, v2

    .line 78
    :goto_3
    const-string v0, "systemNavigationBarIconBrightness"

    .line 79
    .line 80
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 81
    .line 82
    .line 83
    move-result v1

    .line 84
    if-nez v1, :cond_4

    .line 85
    .line 86
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v0

    .line 90
    invoke-static {v0}, Lnv0;->a(Ljava/lang/String;)Lnv0;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    move-object v8, v0

    .line 95
    goto :goto_4

    .line 96
    :cond_4
    move-object v8, v2

    .line 97
    :goto_4
    const-string v0, "systemNavigationBarDividerColor"

    .line 98
    .line 99
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 100
    .line 101
    .line 102
    move-result v1

    .line 103
    if-nez v1, :cond_5

    .line 104
    .line 105
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    move-result v0

    .line 109
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    move-object v9, v0

    .line 114
    goto :goto_5

    .line 115
    :cond_5
    move-object v9, v2

    .line 116
    :goto_5
    const-string v0, "systemNavigationBarContrastEnforced"

    .line 117
    .line 118
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 119
    .line 120
    .line 121
    move-result v1

    .line 122
    if-nez v1, :cond_6

    .line 123
    .line 124
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    .line 125
    .line 126
    .line 127
    move-result p0

    .line 128
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 129
    .line 130
    .line 131
    move-result-object v2

    .line 132
    :cond_6
    move-object v10, v2

    .line 133
    new-instance v3, Ldh1;

    .line 134
    .line 135
    const/4 v11, 0x5

    .line 136
    invoke-direct/range {v3 .. v11}, Ldh1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 137
    .line 138
    .line 139
    return-object v3
.end method

.method public static o(Lorg/json/JSONArray;)Ljava/util/ArrayList;
    .locals 4

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    if-ge v1, v2, :cond_2

    .line 12
    .line 13
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-static {v2}, Ltv0;->a(Ljava/lang/String;)Ltv0;

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    invoke-virtual {v2}, Ljava/lang/Enum;->ordinal()I

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    const/4 v3, 0x1

    .line 28
    if-eq v2, v3, :cond_0

    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_0
    sget-object v2, Ltv0;->BOTTOM_OVERLAYS:Ltv0;

    .line 32
    .line 33
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    goto :goto_1

    .line 37
    :cond_1
    sget-object v2, Ltv0;->TOP_OVERLAYS:Ltv0;

    .line 38
    .line 39
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :cond_2
    return-object v0
.end method


# virtual methods
.method public a(Ljava/lang/Object;)V
    .locals 3

    .line 1
    iget v0, p0, Ldk0;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    check-cast p1, Ljava/lang/Void;

    .line 7
    .line 8
    iget-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 9
    .line 10
    check-cast p1, Lpo;

    .line 11
    .line 12
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Landroid/view/Surface;

    .line 15
    .line 16
    new-instance v0, Lk8;

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    invoke-direct {v0, v1, p0}, Lk8;-><init>(ILandroid/view/Surface;)V

    .line 20
    .line 21
    .line 22
    invoke-interface {p1, v0}, Lpo;->accept(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    return-void

    .line 26
    :pswitch_0
    check-cast p1, Ljava/lang/Void;

    .line 27
    .line 28
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 29
    .line 30
    check-cast p0, Lfb;

    .line 31
    .line 32
    const/4 p1, 0x0

    .line 33
    invoke-virtual {p0, p1}, Lfb;->a(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    invoke-static {p1, p0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 38
    .line 39
    .line 40
    return-void

    .line 41
    :pswitch_1
    check-cast p1, Lqe1;

    .line 42
    .line 43
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 47
    .line 48
    check-cast p0, Le31;

    .line 49
    .line 50
    iget-object p0, p0, Le31;->W:Ljava/lang/Object;

    .line 51
    .line 52
    check-cast p0, Ljv;

    .line 53
    .line 54
    iget-object v0, p0, Ljv;->e:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 55
    .line 56
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_0

    .line 61
    .line 62
    invoke-virtual {p1}, Lqe1;->close()V

    .line 63
    .line 64
    .line 65
    goto :goto_0

    .line 66
    :cond_0
    new-instance v0, Lc3;

    .line 67
    .line 68
    const/16 v1, 0x1a

    .line 69
    .line 70
    invoke-direct {v0, v1, p0, p1}, Lc3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 71
    .line 72
    .line 73
    new-instance v1, Ls5;

    .line 74
    .line 75
    const/16 v2, 0xb

    .line 76
    .line 77
    invoke-direct {v1, v2, p1}, Ls5;-><init>(ILjava/lang/Object;)V

    .line 78
    .line 79
    .line 80
    invoke-virtual {p0, v0, v1}, Ljv;->b(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    .line 81
    .line 82
    .line 83
    :goto_0
    return-void

    .line 84
    nop

    .line 85
    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public apply(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 21

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    iget-object v1, v0, Ldk0;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v1, Lh31;

    .line 6
    .line 7
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast v0, Lo8;

    .line 10
    .line 11
    move-object/from16 v2, p1

    .line 12
    .line 13
    check-cast v2, Landroid/database/sqlite/SQLiteDatabase;

    .line 14
    .line 15
    sget-object v3, Lh31;->Z:Lsz;

    .line 16
    .line 17
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 18
    .line 19
    .line 20
    new-instance v11, Ljava/util/ArrayList;

    .line 21
    .line 22
    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-static {v2, v0}, Lh31;->b(Landroid/database/sqlite/SQLiteDatabase;Lo8;)Ljava/lang/Long;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    const/4 v12, 0x0

    .line 30
    if-nez v3, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    const-string v19, "code"

    .line 34
    .line 35
    const-string v20, "inline"

    .line 36
    .line 37
    const-string v13, "_id"

    .line 38
    .line 39
    const-string v14, "transport_name"

    .line 40
    .line 41
    const-string v15, "timestamp_ms"

    .line 42
    .line 43
    const-string v16, "uptime_ms"

    .line 44
    .line 45
    const-string v17, "payload_encoding"

    .line 46
    .line 47
    const-string v18, "payload"

    .line 48
    .line 49
    filled-new-array/range {v13 .. v20}, [Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v4

    .line 53
    invoke-virtual {v3}, Ljava/lang/Long;->toString()Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v3

    .line 57
    filled-new-array {v3}, [Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v6

    .line 61
    iget-object v3, v1, Lh31;->Y:Lp7;

    .line 62
    .line 63
    iget v3, v3, Lp7;->b:I

    .line 64
    .line 65
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v10

    .line 69
    const-string v3, "events"

    .line 70
    .line 71
    const-string v5, "context_id = ?"

    .line 72
    .line 73
    const/4 v7, 0x0

    .line 74
    const/4 v8, 0x0

    .line 75
    const/4 v9, 0x0

    .line 76
    invoke-virtual/range {v2 .. v10}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 77
    .line 78
    .line 79
    move-result-object v3

    .line 80
    new-instance v4, Le31;

    .line 81
    .line 82
    invoke-direct {v4, v1, v11, v0, v12}, Le31;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 83
    .line 84
    .line 85
    invoke-static {v3, v4}, Lh31;->h(Landroid/database/Cursor;Lf31;)Ljava/lang/Object;

    .line 86
    .line 87
    .line 88
    :goto_0
    new-instance v0, Ljava/util/HashMap;

    .line 89
    .line 90
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 91
    .line 92
    .line 93
    new-instance v1, Ljava/lang/StringBuilder;

    .line 94
    .line 95
    const-string v3, "event_id IN ("

    .line 96
    .line 97
    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    :goto_1
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 101
    .line 102
    .line 103
    move-result v3

    .line 104
    if-ge v12, v3, :cond_2

    .line 105
    .line 106
    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v3

    .line 110
    check-cast v3, La8;

    .line 111
    .line 112
    iget-wide v3, v3, La8;->a:J

    .line 113
    .line 114
    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    .line 118
    .line 119
    .line 120
    move-result v3

    .line 121
    add-int/lit8 v3, v3, -0x1

    .line 122
    .line 123
    if-ge v12, v3, :cond_1

    .line 124
    .line 125
    const/16 v3, 0x2c

    .line 126
    .line 127
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    :cond_1
    add-int/lit8 v12, v12, 0x1

    .line 131
    .line 132
    goto :goto_1

    .line 133
    :cond_2
    const/16 v3, 0x29

    .line 134
    .line 135
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    const-string v3, "name"

    .line 139
    .line 140
    const-string v4, "value"

    .line 141
    .line 142
    const-string v5, "event_id"

    .line 143
    .line 144
    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v4

    .line 148
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 149
    .line 150
    .line 151
    move-result-object v5

    .line 152
    const/4 v8, 0x0

    .line 153
    const/4 v9, 0x0

    .line 154
    const-string v3, "event_metadata"

    .line 155
    .line 156
    const/4 v6, 0x0

    .line 157
    const/4 v7, 0x0

    .line 158
    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 159
    .line 160
    .line 161
    move-result-object v1

    .line 162
    new-instance v2, Lyc0;

    .line 163
    .line 164
    const/16 v3, 0x19

    .line 165
    .line 166
    invoke-direct {v2, v3, v0}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 167
    .line 168
    .line 169
    invoke-static {v1, v2}, Lh31;->h(Landroid/database/Cursor;Lf31;)Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    invoke-virtual {v11}, Ljava/util/ArrayList;->listIterator()Ljava/util/ListIterator;

    .line 173
    .line 174
    .line 175
    move-result-object v1

    .line 176
    :goto_2
    invoke-interface {v1}, Ljava/util/ListIterator;->hasNext()Z

    .line 177
    .line 178
    .line 179
    move-result v2

    .line 180
    if-eqz v2, :cond_5

    .line 181
    .line 182
    invoke-interface {v1}, Ljava/util/ListIterator;->next()Ljava/lang/Object;

    .line 183
    .line 184
    .line 185
    move-result-object v2

    .line 186
    check-cast v2, La8;

    .line 187
    .line 188
    iget-wide v3, v2, La8;->a:J

    .line 189
    .line 190
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 191
    .line 192
    .line 193
    move-result-object v5

    .line 194
    invoke-virtual {v0, v5}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    move-result v5

    .line 198
    if-nez v5, :cond_3

    .line 199
    .line 200
    goto :goto_2

    .line 201
    :cond_3
    iget-object v5, v2, La8;->c:Lo7;

    .line 202
    .line 203
    invoke-virtual {v5}, Lo7;->c()Lb4;

    .line 204
    .line 205
    .line 206
    move-result-object v5

    .line 207
    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 208
    .line 209
    .line 210
    move-result-object v6

    .line 211
    invoke-virtual {v0, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 212
    .line 213
    .line 214
    move-result-object v6

    .line 215
    check-cast v6, Ljava/util/Set;

    .line 216
    .line 217
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 218
    .line 219
    .line 220
    move-result-object v6

    .line 221
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 222
    .line 223
    .line 224
    move-result v7

    .line 225
    if-eqz v7, :cond_4

    .line 226
    .line 227
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 228
    .line 229
    .line 230
    move-result-object v7

    .line 231
    check-cast v7, Lg31;

    .line 232
    .line 233
    iget-object v8, v7, Lg31;->a:Ljava/lang/String;

    .line 234
    .line 235
    iget-object v7, v7, Lg31;->b:Ljava/lang/String;

    .line 236
    .line 237
    invoke-virtual {v5, v8, v7}, Lb4;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 238
    .line 239
    .line 240
    goto :goto_3

    .line 241
    :cond_4
    iget-object v2, v2, La8;->b:Lo8;

    .line 242
    .line 243
    invoke-virtual {v5}, Lb4;->c()Lo7;

    .line 244
    .line 245
    .line 246
    move-result-object v5

    .line 247
    new-instance v6, La8;

    .line 248
    .line 249
    invoke-direct {v6, v3, v4, v2, v5}, La8;-><init>(JLo8;Lo7;)V

    .line 250
    .line 251
    .line 252
    invoke-interface {v1, v6}, Ljava/util/ListIterator;->set(Ljava/lang/Object;)V

    .line 253
    .line 254
    .line 255
    goto :goto_2

    .line 256
    :cond_5
    return-object v11
.end method

.method public b(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public c()V
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->stop()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public d(Lr5;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p1}, Lr5;->a()Landroid/media/AudioAttributes;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 10
    .line 11
    .line 12
    iget-boolean p1, p1, Lr5;->b:Z

    .line 13
    .line 14
    if-eqz p1, :cond_1

    .line 15
    .line 16
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast p0, Lgo1;

    .line 19
    .line 20
    iget-object p0, p0, Lgo1;->a:Ly5;

    .line 21
    .line 22
    iget-object p0, p0, Ly5;->W:Landroid/content/Context;

    .line 23
    .line 24
    if-eqz p0, :cond_0

    .line 25
    .line 26
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    const/4 p1, 0x1

    .line 34
    invoke-virtual {v0, p0, p1}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 35
    .line 36
    .line 37
    return-void

    .line 38
    :cond_0
    const-string p0, "context"

    .line 39
    .line 40
    invoke-static {p0}, Lyh0;->c(Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    const/4 p0, 0x0

    .line 44
    throw p0

    .line 45
    :cond_1
    return-void
.end method

.method public e()V
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public f()Z
    .locals 0

    .line 1
    invoke-virtual {p0}, Ldk0;->getDuration()Ljava/lang/Integer;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-nez p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    const/4 p0, 0x0

    .line 15
    return p0

    .line 16
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 17
    return p0
.end method

.method public g(F)V
    .locals 1

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->getPlaybackParams()Landroid/media/PlaybackParams;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-virtual {v0, p1}, Landroid/media/PlaybackParams;->setSpeed(F)Landroid/media/PlaybackParams;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    invoke-virtual {p0, p1}, Landroid/media/MediaPlayer;->setPlaybackParams(Landroid/media/PlaybackParams;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public get()Ljava/lang/Object;
    .locals 2

    .line 1
    iget-object v0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Llh0;

    .line 4
    .line 5
    iget-object v0, v0, Llh0;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Landroid/content/Context;

    .line 8
    .line 9
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lmr1;

    .line 12
    .line 13
    invoke-virtual {p0}, Lmr1;->get()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    new-instance v1, Lcq0;

    .line 18
    .line 19
    check-cast p0, Lo4;

    .line 20
    .line 21
    invoke-direct {v1, v0, p0}, Lcq0;-><init>(Landroid/content/Context;Lo4;)V

    .line 22
    .line 23
    .line 24
    return-object v1
.end method

.method public getCurrentPosition()Ljava/lang/Integer;
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public getDuration()Ljava/lang/Integer;
    .locals 2

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->getDuration()I

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const/4 v1, -0x1

    .line 14
    if-ne p0, v1, :cond_0

    .line 15
    .line 16
    const/4 p0, 0x0

    .line 17
    return-object p0

    .line 18
    :cond_0
    return-object v0
.end method

.method public h(Lta1;)V
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Ldk0;->reset()V

    .line 5
    .line 6
    .line 7
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Landroid/media/MediaPlayer;

    .line 10
    .line 11
    invoke-interface {p1, p0}, Lta1;->a(Landroid/media/MediaPlayer;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public i(FF)V
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0, p1, p2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public j(ILtf;Ljava/util/ArrayList;Ljava/util/ArrayList;Lce;Landroid/util/Range;Z)Lsc1;
    .locals 30

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p2

    .line 4
    .line 5
    move-object/from16 v2, p3

    .line 6
    .line 7
    const/4 v12, 0x0

    .line 8
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 9
    .line 10
    .line 11
    move-result-object v3

    .line 12
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    invoke-virtual/range {p5 .. p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 16
    .line 17
    .line 18
    invoke-virtual/range {p6 .. p6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    new-instance v4, Ljava/util/ArrayList;

    .line 22
    .line 23
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-interface {v1}, Ltf;->f()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v5

    .line 30
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 31
    .line 32
    .line 33
    new-instance v6, Ljava/util/LinkedHashMap;

    .line 34
    .line 35
    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 36
    .line 37
    .line 38
    new-instance v7, Ljava/util/LinkedHashMap;

    .line 39
    .line 40
    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    .line 41
    .line 42
    .line 43
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    .line 44
    .line 45
    .line 46
    move-result v9

    .line 47
    move v10, v12

    .line 48
    :goto_0
    if-ge v10, v9, :cond_7

    .line 49
    .line 50
    move-object/from16 v11, p4

    .line 51
    .line 52
    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 53
    .line 54
    .line 55
    move-result-object v14

    .line 56
    add-int/lit8 v10, v10, 0x1

    .line 57
    .line 58
    check-cast v14, Laj1;

    .line 59
    .line 60
    iget-object v15, v14, Laj1;->i:Lh8;

    .line 61
    .line 62
    if-eqz v15, :cond_6

    .line 63
    .line 64
    iget-object v12, v0, Ldk0;->X:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v12, Lei;

    .line 67
    .line 68
    const/16 v16, 0x0

    .line 69
    .line 70
    if-eqz v12, :cond_5

    .line 71
    .line 72
    iget-object v13, v14, Laj1;->h:Lbk1;

    .line 73
    .line 74
    invoke-interface {v13}, Lsf0;->s()I

    .line 75
    .line 76
    .line 77
    move-result v13

    .line 78
    move/from16 v17, v9

    .line 79
    .line 80
    invoke-virtual {v14}, Laj1;->c()Landroid/util/Size;

    .line 81
    .line 82
    .line 83
    move-result-object v9

    .line 84
    if-eqz v9, :cond_4

    .line 85
    .line 86
    move/from16 v18, v10

    .line 87
    .line 88
    iget-object v10, v14, Laj1;->h:Lbk1;

    .line 89
    .line 90
    invoke-interface {v10}, Lbk1;->j()Ltc1;

    .line 91
    .line 92
    .line 93
    move-result-object v10

    .line 94
    iget-object v11, v12, Lei;->d:Ljava/util/Map;

    .line 95
    .line 96
    invoke-interface {v11, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    move-result v11

    .line 100
    const-string v8, "No such camera id in supported combination list: "

    .line 101
    .line 102
    invoke-virtual {v8, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v8

    .line 106
    invoke-static {v8, v11}, Lng2;->a(Ljava/lang/String;Z)V

    .line 107
    .line 108
    .line 109
    iget-object v8, v12, Lei;->c:Ljava/lang/Object;

    .line 110
    .line 111
    monitor-enter v8

    .line 112
    :try_start_0
    iget-object v11, v12, Lei;->d:Ljava/util/Map;

    .line 113
    .line 114
    invoke-interface {v11, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 115
    .line 116
    .line 117
    move-result-object v11

    .line 118
    check-cast v11, Lxd1;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 119
    .line 120
    monitor-exit v8

    .line 121
    if-eqz v11, :cond_3

    .line 122
    .line 123
    move/from16 v8, p1

    .line 124
    .line 125
    invoke-virtual {v11, v8, v13, v9, v10}, Lxd1;->p(IILandroid/util/Size;Ltc1;)Lde1;

    .line 126
    .line 127
    .line 128
    move-result-object v20

    .line 129
    iget-object v9, v14, Laj1;->h:Lbk1;

    .line 130
    .line 131
    invoke-interface {v9}, Lsf0;->s()I

    .line 132
    .line 133
    .line 134
    move-result v21

    .line 135
    invoke-virtual {v14}, Laj1;->c()Landroid/util/Size;

    .line 136
    .line 137
    .line 138
    move-result-object v22

    .line 139
    invoke-virtual/range {v22 .. v22}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 140
    .line 141
    .line 142
    iget-object v9, v15, Lh8;->c:Lay;

    .line 143
    .line 144
    new-instance v10, Ljava/util/ArrayList;

    .line 145
    .line 146
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 147
    .line 148
    .line 149
    instance-of v11, v14, Lqc1;

    .line 150
    .line 151
    if-eqz v11, :cond_0

    .line 152
    .line 153
    move-object v11, v14

    .line 154
    check-cast v11, Lqc1;

    .line 155
    .line 156
    iget-object v11, v11, Lqc1;->r:Lfm1;

    .line 157
    .line 158
    iget-object v11, v11, Lfm1;->V:Ljava/util/HashSet;

    .line 159
    .line 160
    invoke-virtual {v11}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 161
    .line 162
    .line 163
    move-result-object v11

    .line 164
    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    .line 165
    .line 166
    .line 167
    move-result v12

    .line 168
    if-eqz v12, :cond_1

    .line 169
    .line 170
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 171
    .line 172
    .line 173
    move-result-object v12

    .line 174
    check-cast v12, Laj1;

    .line 175
    .line 176
    iget-object v12, v12, Laj1;->h:Lbk1;

    .line 177
    .line 178
    invoke-interface {v12}, Lbk1;->k()Ldk1;

    .line 179
    .line 180
    .line 181
    move-result-object v12

    .line 182
    invoke-virtual {v10, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 183
    .line 184
    .line 185
    goto :goto_1

    .line 186
    :cond_0
    iget-object v11, v14, Laj1;->h:Lbk1;

    .line 187
    .line 188
    invoke-interface {v11}, Lbk1;->k()Ldk1;

    .line 189
    .line 190
    .line 191
    move-result-object v11

    .line 192
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 193
    .line 194
    .line 195
    :cond_1
    iget-object v11, v15, Lh8;->f:Lio;

    .line 196
    .line 197
    iget-object v12, v14, Laj1;->h:Lbk1;

    .line 198
    .line 199
    sget-object v13, Lbk1;->I:Lf7;

    .line 200
    .line 201
    invoke-interface {v12, v13, v3}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 202
    .line 203
    .line 204
    move-result-object v12

    .line 205
    check-cast v12, Ljava/lang/Integer;

    .line 206
    .line 207
    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    .line 208
    .line 209
    .line 210
    move-result v26

    .line 211
    iget-object v12, v14, Laj1;->h:Lbk1;

    .line 212
    .line 213
    sget-object v13, Lh8;->h:Landroid/util/Range;

    .line 214
    .line 215
    sget-object v8, Lbk1;->J:Lf7;

    .line 216
    .line 217
    invoke-interface {v12, v8, v13}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 218
    .line 219
    .line 220
    move-result-object v8

    .line 221
    move-object/from16 v27, v8

    .line 222
    .line 223
    check-cast v27, Landroid/util/Range;

    .line 224
    .line 225
    if-eqz v27, :cond_2

    .line 226
    .line 227
    iget-object v8, v14, Laj1;->h:Lbk1;

    .line 228
    .line 229
    sget-object v12, Lbk1;->K:Lf7;

    .line 230
    .line 231
    sget-object v13, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 232
    .line 233
    invoke-interface {v8, v12, v13}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object v8

    .line 237
    check-cast v8, Ljava/lang/Boolean;

    .line 238
    .line 239
    invoke-static {v8}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    .line 241
    .line 242
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    .line 243
    .line 244
    .line 245
    move-result v28

    .line 246
    iget-object v8, v14, Laj1;->h:Lbk1;

    .line 247
    .line 248
    invoke-virtual {v14}, Laj1;->c()Landroid/util/Size;

    .line 249
    .line 250
    .line 251
    move-result-object v12

    .line 252
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 253
    .line 254
    .line 255
    invoke-interface {v8, v12}, Lbk1;->n(Landroid/util/Size;)I

    .line 256
    .line 257
    .line 258
    move-result v29

    .line 259
    new-instance v19, Lx6;

    .line 260
    .line 261
    move-object/from16 v23, v9

    .line 262
    .line 263
    move-object/from16 v24, v10

    .line 264
    .line 265
    move-object/from16 v25, v11

    .line 266
    .line 267
    invoke-direct/range {v19 .. v29}, Lx6;-><init>(Lde1;ILandroid/util/Size;Lay;Ljava/util/List;Lio;ILandroid/util/Range;ZI)V

    .line 268
    .line 269
    .line 270
    move-object/from16 v8, v19

    .line 271
    .line 272
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 273
    .line 274
    .line 275
    invoke-interface {v7, v8, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    .line 277
    .line 278
    invoke-interface {v6, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 279
    .line 280
    .line 281
    move/from16 v9, v17

    .line 282
    .line 283
    move/from16 v10, v18

    .line 284
    .line 285
    const/4 v12, 0x0

    .line 286
    goto/16 :goto_0

    .line 287
    .line 288
    :cond_2
    const-string v0, "Required value was null."

    .line 289
    .line 290
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 291
    .line 292
    .line 293
    return-object v16

    .line 294
    :cond_3
    const-string v0, "No such camera id in supported combination list: "

    .line 295
    .line 296
    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 301
    .line 302
    .line 303
    return-object v16

    .line 304
    :catchall_0
    move-exception v0

    .line 305
    monitor-exit v8

    .line 306
    throw v0

    .line 307
    :cond_4
    const-string v0, "Attached surface resolution cannot be null for already attached use cases."

    .line 308
    .line 309
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 310
    .line 311
    .line 312
    return-object v16

    .line 313
    :cond_5
    const-string v0, "Required value was null."

    .line 314
    .line 315
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 316
    .line 317
    .line 318
    return-object v16

    .line 319
    :cond_6
    const/16 v16, 0x0

    .line 320
    .line 321
    const-string v0, "Attached stream spec cannot be null for already attached use cases."

    .line 322
    .line 323
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 324
    .line 325
    .line 326
    return-object v16

    .line 327
    :cond_7
    const/16 v16, 0x0

    .line 328
    .line 329
    new-instance v12, Landroid/util/Pair;

    .line 330
    .line 331
    invoke-direct {v12, v6, v7}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 332
    .line 333
    .line 334
    iget-object v4, v12, Landroid/util/Pair;->second:Ljava/lang/Object;

    .line 335
    .line 336
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 337
    .line 338
    .line 339
    move-object v13, v4

    .line 340
    check-cast v13, Ljava/util/Map;

    .line 341
    .line 342
    sget-object v4, Lce;->b:Lf7;

    .line 343
    .line 344
    sget-object v5, Lek1;->a:Lck1;

    .line 345
    .line 346
    move-object/from16 v6, p5

    .line 347
    .line 348
    invoke-interface {v6, v4, v5}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 349
    .line 350
    .line 351
    move-result-object v4

    .line 352
    check-cast v4, Lek1;

    .line 353
    .line 354
    iget-object v5, v0, Ldk0;->W:Ljava/lang/Object;

    .line 355
    .line 356
    check-cast v5, Lsi;

    .line 357
    .line 358
    move-object/from16 v6, p6

    .line 359
    .line 360
    invoke-static {v2, v4, v5, v6}, Lri;->w(Ljava/util/ArrayList;Lek1;Lek1;Landroid/util/Range;)Ljava/util/HashMap;

    .line 361
    .line 362
    .line 363
    move-result-object v4

    .line 364
    invoke-interface {v1}, Ltf;->f()Ljava/lang/String;

    .line 365
    .line 366
    .line 367
    move-result-object v5

    .line 368
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 369
    .line 370
    .line 371
    new-instance v14, Ljava/util/LinkedHashMap;

    .line 372
    .line 373
    invoke-direct {v14}, Ljava/util/LinkedHashMap;-><init>()V

    .line 374
    .line 375
    .line 376
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    .line 377
    .line 378
    .line 379
    move-result v6

    .line 380
    if-nez v6, :cond_4a

    .line 381
    .line 382
    new-instance v15, Ljava/util/LinkedHashMap;

    .line 383
    .line 384
    invoke-direct {v15}, Ljava/util/LinkedHashMap;-><init>()V

    .line 385
    .line 386
    .line 387
    new-instance v6, Ljava/util/LinkedHashMap;

    .line 388
    .line 389
    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    .line 390
    .line 391
    .line 392
    :try_start_1
    invoke-interface {v1}, Ltf;->y()Landroid/graphics/Rect;

    .line 393
    .line 394
    .line 395
    move-result-object v7
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_0

    .line 396
    goto :goto_2

    .line 397
    :catch_0
    move-object/from16 v7, v16

    .line 398
    .line 399
    :goto_2
    new-instance v8, Le31;

    .line 400
    .line 401
    if-eqz v7, :cond_8

    .line 402
    .line 403
    invoke-static {v7}, Lih1;->f(Landroid/graphics/Rect;)Landroid/util/Size;

    .line 404
    .line 405
    .line 406
    move-result-object v7

    .line 407
    goto :goto_3

    .line 408
    :cond_8
    move-object/from16 v7, v16

    .line 409
    .line 410
    :goto_3
    invoke-direct {v8, v1, v7}, Le31;-><init>(Ltf;Landroid/util/Size;)V

    .line 411
    .line 412
    .line 413
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 414
    .line 415
    .line 416
    move-result v7

    .line 417
    const/4 v9, 0x0

    .line 418
    :goto_4
    if-ge v9, v7, :cond_a

    .line 419
    .line 420
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 421
    .line 422
    .line 423
    move-result-object v10

    .line 424
    add-int/lit8 v9, v9, 0x1

    .line 425
    .line 426
    check-cast v10, Laj1;

    .line 427
    .line 428
    invoke-virtual {v4, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 429
    .line 430
    .line 431
    move-result-object v11

    .line 432
    if-eqz v11, :cond_9

    .line 433
    .line 434
    check-cast v11, Lmi;

    .line 435
    .line 436
    move/from16 p4, v7

    .line 437
    .line 438
    iget-object v7, v11, Lmi;->a:Lbk1;

    .line 439
    .line 440
    iget-object v11, v11, Lmi;->b:Lbk1;

    .line 441
    .line 442
    invoke-virtual {v10, v1, v7, v11}, Laj1;->o(Ltf;Lbk1;Lbk1;)Lbk1;

    .line 443
    .line 444
    .line 445
    move-result-object v7

    .line 446
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 447
    .line 448
    .line 449
    invoke-interface {v15, v7, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 450
    .line 451
    .line 452
    invoke-virtual {v8, v7}, Le31;->j(Lbk1;)Ljava/util/ArrayList;

    .line 453
    .line 454
    .line 455
    move-result-object v10

    .line 456
    invoke-interface {v6, v7, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    .line 458
    .line 459
    move/from16 v7, p4

    .line 460
    .line 461
    goto :goto_4

    .line 462
    :cond_9
    const-string v0, "Required value was null."

    .line 463
    .line 464
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 465
    .line 466
    .line 467
    return-object v16

    .line 468
    :cond_a
    new-instance v7, Lfp;

    .line 469
    .line 470
    const/16 v8, 0x8

    .line 471
    .line 472
    invoke-direct {v7, v8, v4, v1}, Lfp;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 473
    .line 474
    .line 475
    invoke-static {v2, v7}, Lzh2;->a(Ljava/util/ArrayList;Ll90;)Lll1;

    .line 476
    .line 477
    .line 478
    move-result-object v1

    .line 479
    iget-object v0, v0, Ldk0;->X:Ljava/lang/Object;

    .line 480
    .line 481
    check-cast v0, Lei;

    .line 482
    .line 483
    if-eqz v0, :cond_49

    .line 484
    .line 485
    new-instance v4, Ljava/util/ArrayList;

    .line 486
    .line 487
    invoke-interface {v13}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 488
    .line 489
    .line 490
    move-result-object v7

    .line 491
    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 492
    .line 493
    .line 494
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    .line 495
    .line 496
    .line 497
    move-result v7

    .line 498
    const/4 v9, 0x0

    .line 499
    :cond_b
    const/4 v10, 0x1

    .line 500
    if-ge v9, v7, :cond_c

    .line 501
    .line 502
    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 503
    .line 504
    .line 505
    move-result-object v11

    .line 506
    add-int/lit8 v9, v9, 0x1

    .line 507
    .line 508
    check-cast v11, Laj1;

    .line 509
    .line 510
    if-eqz v11, :cond_b

    .line 511
    .line 512
    invoke-static {v11}, Lzh2;->b(Laj1;)Z

    .line 513
    .line 514
    .line 515
    move-result v11

    .line 516
    if-ne v11, v10, :cond_b

    .line 517
    .line 518
    move v2, v10

    .line 519
    goto :goto_5

    .line 520
    :cond_c
    const/4 v2, 0x0

    .line 521
    :goto_5
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 522
    .line 523
    .line 524
    iget-object v7, v0, Lei;->d:Ljava/util/Map;

    .line 525
    .line 526
    invoke-interface {v7, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 527
    .line 528
    .line 529
    move-result v7

    .line 530
    const-string v9, "No such camera id in supported combination list: "

    .line 531
    .line 532
    invoke-virtual {v9, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 533
    .line 534
    .line 535
    move-result-object v9

    .line 536
    invoke-static {v9, v7}, Lng2;->a(Ljava/lang/String;Z)V

    .line 537
    .line 538
    .line 539
    iget-object v7, v0, Lei;->c:Ljava/lang/Object;

    .line 540
    .line 541
    monitor-enter v7

    .line 542
    :try_start_2
    iget-object v0, v0, Lei;->d:Ljava/util/Map;

    .line 543
    .line 544
    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 545
    .line 546
    .line 547
    move-result-object v0

    .line 548
    move-object v9, v0

    .line 549
    check-cast v9, Lxd1;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 550
    .line 551
    monitor-exit v7

    .line 552
    if-eqz v9, :cond_48

    .line 553
    .line 554
    iget-object v0, v9, Lxd1;->y:Lfx;

    .line 555
    .line 556
    iget-object v5, v0, Lfx;->c:Ljava/lang/Object;

    .line 557
    .line 558
    monitor-enter v5

    .line 559
    :try_start_3
    invoke-virtual {v0}, Lfx;->a()Landroid/util/Size;

    .line 560
    .line 561
    .line 562
    move-result-object v7

    .line 563
    iput-object v7, v0, Lfx;->f:Landroid/util/Size;

    .line 564
    .line 565
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 566
    .line 567
    monitor-exit v5

    .line 568
    iget-object v0, v9, Lxd1;->v:Lm8;

    .line 569
    .line 570
    if-nez v0, :cond_d

    .line 571
    .line 572
    invoke-virtual {v9}, Lxd1;->b()V

    .line 573
    .line 574
    .line 575
    goto :goto_6

    .line 576
    :cond_d
    iget-object v0, v9, Lxd1;->y:Lfx;

    .line 577
    .line 578
    invoke-virtual {v0}, Lfx;->c()Landroid/util/Size;

    .line 579
    .line 580
    .line 581
    move-result-object v20

    .line 582
    invoke-virtual {v9}, Lxd1;->l()Lm8;

    .line 583
    .line 584
    .line 585
    move-result-object v0

    .line 586
    iget-object v0, v0, Lm8;->a:Landroid/util/Size;

    .line 587
    .line 588
    invoke-virtual {v9}, Lxd1;->l()Lm8;

    .line 589
    .line 590
    .line 591
    move-result-object v5

    .line 592
    iget-object v5, v5, Lm8;->b:Ljava/util/LinkedHashMap;

    .line 593
    .line 594
    invoke-virtual {v9}, Lxd1;->l()Lm8;

    .line 595
    .line 596
    .line 597
    move-result-object v7

    .line 598
    iget-object v7, v7, Lm8;->d:Ljava/util/LinkedHashMap;

    .line 599
    .line 600
    invoke-virtual {v9}, Lxd1;->l()Lm8;

    .line 601
    .line 602
    .line 603
    move-result-object v11

    .line 604
    iget-object v11, v11, Lm8;->e:Landroid/util/Size;

    .line 605
    .line 606
    invoke-virtual {v9}, Lxd1;->l()Lm8;

    .line 607
    .line 608
    .line 609
    move-result-object v8

    .line 610
    iget-object v8, v8, Lm8;->f:Ljava/util/LinkedHashMap;

    .line 611
    .line 612
    invoke-virtual {v9}, Lxd1;->l()Lm8;

    .line 613
    .line 614
    .line 615
    move-result-object v10

    .line 616
    iget-object v10, v10, Lm8;->g:Ljava/util/LinkedHashMap;

    .line 617
    .line 618
    move-object/from16 v18, v0

    .line 619
    .line 620
    invoke-virtual {v9}, Lxd1;->l()Lm8;

    .line 621
    .line 622
    .line 623
    move-result-object v0

    .line 624
    iget-object v0, v0, Lm8;->h:Ljava/util/LinkedHashMap;

    .line 625
    .line 626
    move-object/from16 v25, v0

    .line 627
    .line 628
    invoke-virtual {v9}, Lxd1;->l()Lm8;

    .line 629
    .line 630
    .line 631
    move-result-object v0

    .line 632
    iget-object v0, v0, Lm8;->i:Ljava/util/LinkedHashMap;

    .line 633
    .line 634
    new-instance v17, Lm8;

    .line 635
    .line 636
    move-object/from16 v26, v0

    .line 637
    .line 638
    move-object/from16 v19, v5

    .line 639
    .line 640
    move-object/from16 v21, v7

    .line 641
    .line 642
    move-object/from16 v23, v8

    .line 643
    .line 644
    move-object/from16 v24, v10

    .line 645
    .line 646
    move-object/from16 v22, v11

    .line 647
    .line 648
    invoke-direct/range {v17 .. v26}, Lm8;-><init>(Landroid/util/Size;Ljava/util/LinkedHashMap;Landroid/util/Size;Ljava/util/LinkedHashMap;Landroid/util/Size;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;Ljava/util/LinkedHashMap;)V

    .line 649
    .line 650
    .line 651
    move-object/from16 v0, v17

    .line 652
    .line 653
    iput-object v0, v9, Lxd1;->v:Lm8;

    .line 654
    .line 655
    :goto_6
    sget-object v0, Lke0;->f:Landroid/util/Range;

    .line 656
    .line 657
    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    .line 658
    .line 659
    .line 660
    move-result-object v0

    .line 661
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 662
    .line 663
    .line 664
    new-instance v5, Ljava/util/ArrayList;

    .line 665
    .line 666
    invoke-static {v4}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 667
    .line 668
    .line 669
    move-result v7

    .line 670
    invoke-direct {v5, v7}, Ljava/util/ArrayList;-><init>(I)V

    .line 671
    .line 672
    .line 673
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 674
    .line 675
    .line 676
    move-result v7

    .line 677
    const/4 v8, 0x0

    .line 678
    :goto_7
    if-ge v8, v7, :cond_e

    .line 679
    .line 680
    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 681
    .line 682
    .line 683
    move-result-object v10

    .line 684
    add-int/lit8 v8, v8, 0x1

    .line 685
    .line 686
    check-cast v10, Lx6;

    .line 687
    .line 688
    iget v10, v10, Lx6;->g:I

    .line 689
    .line 690
    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 691
    .line 692
    .line 693
    move-result-object v10

    .line 694
    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 695
    .line 696
    .line 697
    goto :goto_7

    .line 698
    :cond_e
    new-instance v7, Ljava/util/ArrayList;

    .line 699
    .line 700
    invoke-static {v0}, Lhm;->g(Ljava/lang/Iterable;)I

    .line 701
    .line 702
    .line 703
    move-result v8

    .line 704
    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    .line 705
    .line 706
    .line 707
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 708
    .line 709
    .line 710
    move-result-object v0

    .line 711
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 712
    .line 713
    .line 714
    move-result v8

    .line 715
    if-eqz v8, :cond_f

    .line 716
    .line 717
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 718
    .line 719
    .line 720
    move-result-object v8

    .line 721
    check-cast v8, Lbk1;

    .line 722
    .line 723
    sget-object v10, Lbk1;->I:Lf7;

    .line 724
    .line 725
    invoke-interface {v8, v10, v3}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 726
    .line 727
    .line 728
    move-result-object v8

    .line 729
    check-cast v8, Ljava/lang/Integer;

    .line 730
    .line 731
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 732
    .line 733
    .line 734
    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 735
    .line 736
    .line 737
    goto :goto_8

    .line 738
    :cond_f
    invoke-static {v7, v5}, Lfm;->s(Ljava/lang/Iterable;Ljava/util/List;)Ljava/util/ArrayList;

    .line 739
    .line 740
    .line 741
    move-result-object v0

    .line 742
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 743
    .line 744
    .line 745
    move-result v5

    .line 746
    if-eqz v5, :cond_11

    .line 747
    .line 748
    :cond_10
    const/4 v7, 0x0

    .line 749
    goto :goto_9

    .line 750
    :cond_11
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 751
    .line 752
    .line 753
    move-result v5

    .line 754
    const/4 v7, 0x0

    .line 755
    :cond_12
    if-ge v7, v5, :cond_10

    .line 756
    .line 757
    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 758
    .line 759
    .line 760
    move-result-object v8

    .line 761
    add-int/lit8 v7, v7, 0x1

    .line 762
    .line 763
    check-cast v8, Ljava/lang/Number;

    .line 764
    .line 765
    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    .line 766
    .line 767
    .line 768
    move-result v8

    .line 769
    const/4 v10, 0x1

    .line 770
    if-ne v8, v10, :cond_12

    .line 771
    .line 772
    const/4 v7, 0x1

    .line 773
    :goto_9
    if-eqz v7, :cond_15

    .line 774
    .line 775
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    .line 776
    .line 777
    .line 778
    move-result v5

    .line 779
    if-eqz v5, :cond_13

    .line 780
    .line 781
    goto :goto_b

    .line 782
    :cond_13
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 783
    .line 784
    .line 785
    move-result v5

    .line 786
    const/4 v8, 0x0

    .line 787
    :goto_a
    if-ge v8, v5, :cond_15

    .line 788
    .line 789
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 790
    .line 791
    .line 792
    move-result-object v10

    .line 793
    add-int/lit8 v8, v8, 0x1

    .line 794
    .line 795
    check-cast v10, Ljava/lang/Number;

    .line 796
    .line 797
    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    .line 798
    .line 799
    .line 800
    move-result v10

    .line 801
    const/4 v11, 0x1

    .line 802
    if-ne v10, v11, :cond_14

    .line 803
    .line 804
    goto :goto_a

    .line 805
    :cond_14
    const-string v0, "All sessionTypes should be high-speed when any of them is high-speed"

    .line 806
    .line 807
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 808
    .line 809
    .line 810
    return-object v16

    .line 811
    :cond_15
    :goto_b
    if-eqz v7, :cond_1b

    .line 812
    .line 813
    iget-object v0, v9, Lxd1;->C:Lke0;

    .line 814
    .line 815
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 816
    .line 817
    .line 818
    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 819
    .line 820
    .line 821
    move-result-object v5

    .line 822
    invoke-static {v5}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 823
    .line 824
    .line 825
    move-result-object v5

    .line 826
    invoke-static {v5}, Lke0;->a(Ljava/util/List;)Ljava/util/List;

    .line 827
    .line 828
    .line 829
    move-result-object v5

    .line 830
    new-instance v8, Ljava/util/ArrayList;

    .line 831
    .line 832
    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 833
    .line 834
    .line 835
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 836
    .line 837
    .line 838
    move-result-object v5

    .line 839
    :goto_c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 840
    .line 841
    .line 842
    move-result v10

    .line 843
    if-eqz v10, :cond_17

    .line 844
    .line 845
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 846
    .line 847
    .line 848
    move-result-object v10

    .line 849
    move-object v11, v10

    .line 850
    check-cast v11, Landroid/util/Size;

    .line 851
    .line 852
    move/from16 p2, v2

    .line 853
    .line 854
    iget-object v2, v0, Lke0;->e:Lcf1;

    .line 855
    .line 856
    invoke-virtual {v2}, Lcf1;->getValue()Ljava/lang/Object;

    .line 857
    .line 858
    .line 859
    move-result-object v2

    .line 860
    check-cast v2, Ljava/util/List;

    .line 861
    .line 862
    invoke-interface {v2, v11}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 863
    .line 864
    .line 865
    move-result v2

    .line 866
    if-eqz v2, :cond_16

    .line 867
    .line 868
    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 869
    .line 870
    .line 871
    :cond_16
    move/from16 v2, p2

    .line 872
    .line 873
    goto :goto_c

    .line 874
    :cond_17
    move/from16 p2, v2

    .line 875
    .line 876
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 877
    .line 878
    invoke-interface {v6}, Ljava/util/Map;->size()I

    .line 879
    .line 880
    .line 881
    move-result v2

    .line 882
    invoke-static {v2}, Lbp0;->b(I)I

    .line 883
    .line 884
    .line 885
    move-result v2

    .line 886
    invoke-direct {v0, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    .line 887
    .line 888
    .line 889
    invoke-virtual {v6}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 890
    .line 891
    .line 892
    move-result-object v2

    .line 893
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 894
    .line 895
    .line 896
    move-result-object v2

    .line 897
    :goto_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 898
    .line 899
    .line 900
    move-result v5

    .line 901
    if-eqz v5, :cond_1a

    .line 902
    .line 903
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 904
    .line 905
    .line 906
    move-result-object v5

    .line 907
    check-cast v5, Ljava/util/Map$Entry;

    .line 908
    .line 909
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 910
    .line 911
    .line 912
    move-result-object v6

    .line 913
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 914
    .line 915
    .line 916
    move-result-object v5

    .line 917
    check-cast v5, Ljava/util/List;

    .line 918
    .line 919
    new-instance v10, Ljava/util/ArrayList;

    .line 920
    .line 921
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 922
    .line 923
    .line 924
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 925
    .line 926
    .line 927
    move-result-object v5

    .line 928
    :goto_e
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 929
    .line 930
    .line 931
    move-result v11

    .line 932
    if-eqz v11, :cond_19

    .line 933
    .line 934
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 935
    .line 936
    .line 937
    move-result-object v11

    .line 938
    move-object/from16 p3, v2

    .line 939
    .line 940
    move-object v2, v11

    .line 941
    check-cast v2, Landroid/util/Size;

    .line 942
    .line 943
    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 944
    .line 945
    .line 946
    move-result v2

    .line 947
    if-eqz v2, :cond_18

    .line 948
    .line 949
    invoke-virtual {v10, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 950
    .line 951
    .line 952
    :cond_18
    move-object/from16 v2, p3

    .line 953
    .line 954
    goto :goto_e

    .line 955
    :cond_19
    move-object/from16 p3, v2

    .line 956
    .line 957
    invoke-interface {v0, v6, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 958
    .line 959
    .line 960
    goto :goto_d

    .line 961
    :cond_1a
    move-object/from16 v17, v0

    .line 962
    .line 963
    goto :goto_f

    .line 964
    :cond_1b
    move/from16 p2, v2

    .line 965
    .line 966
    move-object/from16 v17, v6

    .line 967
    .line 968
    :goto_f
    invoke-interface/range {v17 .. v17}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 969
    .line 970
    .line 971
    move-result-object v0

    .line 972
    invoke-static {v0}, Lfm;->A(Ljava/lang/Iterable;)Ljava/util/List;

    .line 973
    .line 974
    .line 975
    move-result-object v2

    .line 976
    new-instance v5, Ljava/util/ArrayList;

    .line 977
    .line 978
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 979
    .line 980
    .line 981
    new-instance v0, Ljava/util/ArrayList;

    .line 982
    .line 983
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 984
    .line 985
    .line 986
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 987
    .line 988
    .line 989
    move-result-object v6

    .line 990
    :cond_1c
    :goto_10
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 991
    .line 992
    .line 993
    move-result v8

    .line 994
    if-eqz v8, :cond_1d

    .line 995
    .line 996
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 997
    .line 998
    .line 999
    move-result-object v8

    .line 1000
    check-cast v8, Lbk1;

    .line 1001
    .line 1002
    sget-object v10, Lbk1;->H:Lf7;

    .line 1003
    .line 1004
    invoke-interface {v8, v10, v3}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1005
    .line 1006
    .line 1007
    move-result-object v8

    .line 1008
    check-cast v8, Ljava/lang/Integer;

    .line 1009
    .line 1010
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1011
    .line 1012
    .line 1013
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 1014
    .line 1015
    .line 1016
    move-result v10

    .line 1017
    if-nez v10, :cond_1c

    .line 1018
    .line 1019
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1020
    .line 1021
    .line 1022
    goto :goto_10

    .line 1023
    :cond_1d
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 1024
    .line 1025
    .line 1026
    move-result v6

    .line 1027
    const/4 v10, 0x1

    .line 1028
    if-le v6, v10, :cond_1e

    .line 1029
    .line 1030
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 1031
    .line 1032
    .line 1033
    :cond_1e
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 1034
    .line 1035
    .line 1036
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    .line 1037
    .line 1038
    .line 1039
    move-result v6

    .line 1040
    const/4 v8, 0x0

    .line 1041
    :cond_1f
    if-ge v8, v6, :cond_21

    .line 1042
    .line 1043
    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1044
    .line 1045
    .line 1046
    move-result-object v11

    .line 1047
    add-int/lit8 v8, v8, 0x1

    .line 1048
    .line 1049
    check-cast v11, Ljava/lang/Number;

    .line 1050
    .line 1051
    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    .line 1052
    .line 1053
    .line 1054
    move-result v11

    .line 1055
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 1056
    .line 1057
    .line 1058
    move-result-object v18

    .line 1059
    :goto_11
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    .line 1060
    .line 1061
    .line 1062
    move-result v19

    .line 1063
    if-eqz v19, :cond_1f

    .line 1064
    .line 1065
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1066
    .line 1067
    .line 1068
    move-result-object v19

    .line 1069
    move-object/from16 v10, v19

    .line 1070
    .line 1071
    check-cast v10, Lbk1;

    .line 1072
    .line 1073
    move-object/from16 p3, v0

    .line 1074
    .line 1075
    sget-object v0, Lbk1;->H:Lf7;

    .line 1076
    .line 1077
    invoke-interface {v10, v0, v3}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1078
    .line 1079
    .line 1080
    move-result-object v0

    .line 1081
    check-cast v0, Ljava/lang/Integer;

    .line 1082
    .line 1083
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 1084
    .line 1085
    .line 1086
    move-result v0

    .line 1087
    if-ne v11, v0, :cond_20

    .line 1088
    .line 1089
    invoke-interface {v2, v10}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    .line 1090
    .line 1091
    .line 1092
    move-result v0

    .line 1093
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 1094
    .line 1095
    .line 1096
    move-result-object v0

    .line 1097
    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1098
    .line 1099
    .line 1100
    :cond_20
    move-object/from16 v0, p3

    .line 1101
    .line 1102
    const/4 v10, 0x1

    .line 1103
    goto :goto_11

    .line 1104
    :cond_21
    iget-object v0, v9, Lxd1;->B:Ld3;

    .line 1105
    .line 1106
    invoke-virtual {v0, v4, v2, v5}, Ld3;->n(Ljava/util/ArrayList;Ljava/util/List;Ljava/util/List;)Ljava/util/LinkedHashMap;

    .line 1107
    .line 1108
    .line 1109
    move-result-object v3

    .line 1110
    const-string v0, "CXCP"

    .line 1111
    .line 1112
    invoke-static {v0}, Lnf2;->e(Ljava/lang/String;)Z

    .line 1113
    .line 1114
    .line 1115
    move-result v0

    .line 1116
    if-eqz v0, :cond_22

    .line 1117
    .line 1118
    const-string v0, "CXCP"

    .line 1119
    .line 1120
    new-instance v6, Ljava/lang/StringBuilder;

    .line 1121
    .line 1122
    const-string v8, "resolvedDynamicRanges = "

    .line 1123
    .line 1124
    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1125
    .line 1126
    .line 1127
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1128
    .line 1129
    .line 1130
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1131
    .line 1132
    .line 1133
    move-result-object v6

    .line 1134
    invoke-static {v0, v6}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1135
    .line 1136
    .line 1137
    :cond_22
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1138
    .line 1139
    .line 1140
    move-result v0

    .line 1141
    const/4 v6, 0x0

    .line 1142
    :cond_23
    const/16 v8, 0x1005

    .line 1143
    .line 1144
    if-ge v6, v0, :cond_24

    .line 1145
    .line 1146
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1147
    .line 1148
    .line 1149
    move-result-object v10

    .line 1150
    add-int/lit8 v6, v6, 0x1

    .line 1151
    .line 1152
    check-cast v10, Lx6;

    .line 1153
    .line 1154
    iget v10, v10, Lx6;->b:I

    .line 1155
    .line 1156
    if-ne v10, v8, :cond_23

    .line 1157
    .line 1158
    :goto_12
    const/4 v6, 0x1

    .line 1159
    goto :goto_13

    .line 1160
    :cond_24
    invoke-interface/range {v17 .. v17}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 1161
    .line 1162
    .line 1163
    move-result-object v0

    .line 1164
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1165
    .line 1166
    .line 1167
    move-result-object v0

    .line 1168
    :cond_25
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1169
    .line 1170
    .line 1171
    move-result v6

    .line 1172
    if-eqz v6, :cond_26

    .line 1173
    .line 1174
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1175
    .line 1176
    .line 1177
    move-result-object v6

    .line 1178
    check-cast v6, Lbk1;

    .line 1179
    .line 1180
    invoke-interface {v6}, Lsf0;->s()I

    .line 1181
    .line 1182
    .line 1183
    move-result v6

    .line 1184
    if-ne v6, v8, :cond_25

    .line 1185
    .line 1186
    goto :goto_12

    .line 1187
    :cond_26
    const/4 v6, 0x0

    .line 1188
    :goto_13
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1189
    .line 1190
    .line 1191
    move-result v0

    .line 1192
    move-object/from16 v8, v16

    .line 1193
    .line 1194
    const/4 v10, 0x0

    .line 1195
    :goto_14
    if-ge v10, v0, :cond_29

    .line 1196
    .line 1197
    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1198
    .line 1199
    .line 1200
    move-result-object v11

    .line 1201
    add-int/lit8 v10, v10, 0x1

    .line 1202
    .line 1203
    check-cast v11, Lx6;

    .line 1204
    .line 1205
    iget-boolean v11, v11, Lx6;->i:Z

    .line 1206
    .line 1207
    move/from16 p3, v0

    .line 1208
    .line 1209
    if-eqz v8, :cond_28

    .line 1210
    .line 1211
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1212
    .line 1213
    .line 1214
    move-result-object v0

    .line 1215
    invoke-virtual {v8, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1216
    .line 1217
    .line 1218
    move-result v0

    .line 1219
    if-eqz v0, :cond_27

    .line 1220
    .line 1221
    goto :goto_15

    .line 1222
    :cond_27
    const-string v0, "All isStrictFpsRequired should be the same"

    .line 1223
    .line 1224
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1225
    .line 1226
    .line 1227
    return-object v16

    .line 1228
    :cond_28
    :goto_15
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1229
    .line 1230
    .line 1231
    move-result-object v8

    .line 1232
    move/from16 v0, p3

    .line 1233
    .line 1234
    goto :goto_14

    .line 1235
    :cond_29
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 1236
    .line 1237
    .line 1238
    move-result-object v0

    .line 1239
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1240
    .line 1241
    .line 1242
    move-result v10

    .line 1243
    if-eqz v10, :cond_2c

    .line 1244
    .line 1245
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1246
    .line 1247
    .line 1248
    move-result-object v10

    .line 1249
    check-cast v10, Lbk1;

    .line 1250
    .line 1251
    sget-object v11, Lbk1;->K:Lf7;

    .line 1252
    .line 1253
    move-object/from16 p3, v0

    .line 1254
    .line 1255
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 1256
    .line 1257
    invoke-interface {v10, v11, v0}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1258
    .line 1259
    .line 1260
    move-result-object v0

    .line 1261
    check-cast v0, Ljava/lang/Boolean;

    .line 1262
    .line 1263
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1264
    .line 1265
    .line 1266
    if-eqz v8, :cond_2b

    .line 1267
    .line 1268
    invoke-virtual {v8, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 1269
    .line 1270
    .line 1271
    move-result v8

    .line 1272
    if-eqz v8, :cond_2a

    .line 1273
    .line 1274
    goto :goto_17

    .line 1275
    :cond_2a
    const-string v0, "All isStrictFpsRequired should be the same"

    .line 1276
    .line 1277
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1278
    .line 1279
    .line 1280
    return-object v16

    .line 1281
    :cond_2b
    :goto_17
    move-object v8, v0

    .line 1282
    move-object/from16 v0, p3

    .line 1283
    .line 1284
    goto :goto_16

    .line 1285
    :cond_2c
    if-eqz v8, :cond_2d

    .line 1286
    .line 1287
    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1288
    .line 1289
    .line 1290
    move-result v0

    .line 1291
    goto :goto_18

    .line 1292
    :cond_2d
    const/4 v0, 0x0

    .line 1293
    :goto_18
    sget-object v8, Lh8;->h:Landroid/util/Range;

    .line 1294
    .line 1295
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1296
    .line 1297
    .line 1298
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    .line 1299
    .line 1300
    .line 1301
    move-result v10

    .line 1302
    const/4 v11, 0x0

    .line 1303
    :goto_19
    if-ge v11, v10, :cond_2e

    .line 1304
    .line 1305
    invoke-virtual {v4, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1306
    .line 1307
    .line 1308
    move-result-object v18

    .line 1309
    add-int/lit8 v11, v11, 0x1

    .line 1310
    .line 1311
    move-object/from16 p6, v3

    .line 1312
    .line 1313
    move-object/from16 v3, v18

    .line 1314
    .line 1315
    check-cast v3, Lx6;

    .line 1316
    .line 1317
    iget-object v3, v3, Lx6;->h:Landroid/util/Range;

    .line 1318
    .line 1319
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1320
    .line 1321
    .line 1322
    invoke-static {v3, v8, v0}, Lxd1;->n(Landroid/util/Range;Landroid/util/Range;Z)Landroid/util/Range;

    .line 1323
    .line 1324
    .line 1325
    move-result-object v8

    .line 1326
    move-object/from16 v3, p6

    .line 1327
    .line 1328
    goto :goto_19

    .line 1329
    :cond_2e
    move-object/from16 p6, v3

    .line 1330
    .line 1331
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    .line 1332
    .line 1333
    .line 1334
    move-result v3

    .line 1335
    move-object v10, v8

    .line 1336
    const/4 v8, 0x0

    .line 1337
    :goto_1a
    if-ge v8, v3, :cond_2f

    .line 1338
    .line 1339
    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 1340
    .line 1341
    .line 1342
    move-result-object v11

    .line 1343
    add-int/lit8 v8, v8, 0x1

    .line 1344
    .line 1345
    check-cast v11, Ljava/lang/Number;

    .line 1346
    .line 1347
    invoke-virtual {v11}, Ljava/lang/Number;->intValue()I

    .line 1348
    .line 1349
    .line 1350
    move-result v11

    .line 1351
    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 1352
    .line 1353
    .line 1354
    move-result-object v11

    .line 1355
    check-cast v11, Lbk1;

    .line 1356
    .line 1357
    move-object/from16 p3, v2

    .line 1358
    .line 1359
    sget-object v2, Lh8;->h:Landroid/util/Range;

    .line 1360
    .line 1361
    move/from16 p5, v3

    .line 1362
    .line 1363
    sget-object v3, Lbk1;->J:Lf7;

    .line 1364
    .line 1365
    invoke-interface {v11, v3, v2}, Ld01;->d(Lf7;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1366
    .line 1367
    .line 1368
    move-result-object v2

    .line 1369
    check-cast v2, Landroid/util/Range;

    .line 1370
    .line 1371
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1372
    .line 1373
    .line 1374
    invoke-static {v2, v10, v0}, Lxd1;->n(Landroid/util/Range;Landroid/util/Range;Z)Landroid/util/Range;

    .line 1375
    .line 1376
    .line 1377
    move-result-object v10

    .line 1378
    move-object/from16 v2, p3

    .line 1379
    .line 1380
    move/from16 v3, p5

    .line 1381
    .line 1382
    goto :goto_1a

    .line 1383
    :cond_2f
    move-object/from16 p3, v2

    .line 1384
    .line 1385
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 1386
    .line 1387
    .line 1388
    move-result-object v0

    .line 1389
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 1390
    .line 1391
    .line 1392
    move-result v11

    .line 1393
    sget-object v0, Lll1;->PREVIEW:Lll1;

    .line 1394
    .line 1395
    if-ne v1, v0, :cond_30

    .line 1396
    .line 1397
    const/4 v0, 0x1

    .line 1398
    goto :goto_1b

    .line 1399
    :cond_30
    const/4 v0, 0x0

    .line 1400
    :goto_1b
    const-string v2, "CXCP"

    .line 1401
    .line 1402
    invoke-static {v2}, Lnf2;->e(Ljava/lang/String;)Z

    .line 1403
    .line 1404
    .line 1405
    move-result v2

    .line 1406
    if-eqz v2, :cond_31

    .line 1407
    .line 1408
    const-string v2, "CXCP"

    .line 1409
    .line 1410
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1411
    .line 1412
    const-string v8, "getSuggestedStreamSpecifications: isPreviewStabilizationSupported = "

    .line 1413
    .line 1414
    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1415
    .line 1416
    .line 1417
    iget-boolean v8, v9, Lxd1;->t:Z

    .line 1418
    .line 1419
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1420
    .line 1421
    .line 1422
    const-string v8, ", isFeatureComboInvocation = "

    .line 1423
    .line 1424
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1425
    .line 1426
    .line 1427
    move/from16 v8, p7

    .line 1428
    .line 1429
    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 1430
    .line 1431
    .line 1432
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1433
    .line 1434
    .line 1435
    move-result-object v3

    .line 1436
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1437
    .line 1438
    .line 1439
    goto :goto_1c

    .line 1440
    :cond_31
    move/from16 v8, p7

    .line 1441
    .line 1442
    :goto_1c
    if-eqz v0, :cond_33

    .line 1443
    .line 1444
    iget-boolean v0, v9, Lxd1;->t:Z

    .line 1445
    .line 1446
    if-nez v0, :cond_33

    .line 1447
    .line 1448
    if-nez v8, :cond_32

    .line 1449
    .line 1450
    goto :goto_1d

    .line 1451
    :cond_32
    const-string v0, "Preview stabilization is not supported by the camera."

    .line 1452
    .line 1453
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 1454
    .line 1455
    .line 1456
    return-object v16

    .line 1457
    :cond_33
    :goto_1d
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1458
    .line 1459
    .line 1460
    invoke-virtual/range {p6 .. p6}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 1461
    .line 1462
    .line 1463
    move-result-object v0

    .line 1464
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 1465
    .line 1466
    .line 1467
    move-result-object v0

    .line 1468
    :cond_34
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 1469
    .line 1470
    .line 1471
    move-result v2

    .line 1472
    if-eqz v2, :cond_35

    .line 1473
    .line 1474
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1475
    .line 1476
    .line 1477
    move-result-object v2

    .line 1478
    check-cast v2, Lay;

    .line 1479
    .line 1480
    iget v2, v2, Lay;->b:I

    .line 1481
    .line 1482
    const/16 v3, 0xa

    .line 1483
    .line 1484
    if-ne v2, v3, :cond_34

    .line 1485
    .line 1486
    :goto_1e
    move-object v2, v5

    .line 1487
    move-object v5, v1

    .line 1488
    goto :goto_1f

    .line 1489
    :cond_35
    const/16 v3, 0x8

    .line 1490
    .line 1491
    goto :goto_1e

    .line 1492
    :goto_1f
    new-instance v1, Lvd1;

    .line 1493
    .line 1494
    move-object/from16 v18, v9

    .line 1495
    .line 1496
    const/4 v9, 0x0

    .line 1497
    move-object/from16 v20, p3

    .line 1498
    .line 1499
    move-object/from16 v22, p6

    .line 1500
    .line 1501
    move-object/from16 v21, v2

    .line 1502
    .line 1503
    move-object/from16 v23, v12

    .line 1504
    .line 1505
    move-object/from16 v19, v15

    .line 1506
    .line 1507
    move-object/from16 v15, v18

    .line 1508
    .line 1509
    const/4 v12, 0x1

    .line 1510
    move/from16 v2, p1

    .line 1511
    .line 1512
    move-object/from16 v18, v4

    .line 1513
    .line 1514
    move/from16 v4, p2

    .line 1515
    .line 1516
    invoke-direct/range {v1 .. v11}, Lvd1;-><init>(IIZLll1;ZZZZLandroid/util/Range;Z)V

    .line 1517
    .line 1518
    .line 1519
    invoke-virtual {v15, v1}, Lxd1;->s(Lvd1;)V

    .line 1520
    .line 1521
    .line 1522
    invoke-virtual/range {v22 .. v22}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    .line 1523
    .line 1524
    .line 1525
    move-result-object v0

    .line 1526
    if-nez p7, :cond_36

    .line 1527
    .line 1528
    sget-object v0, Lud1;->WITHOUT_FEATURE_COMBO:Lud1;

    .line 1529
    .line 1530
    goto :goto_21

    .line 1531
    :cond_36
    sget-object v2, Lay;->e:Lay;

    .line 1532
    .line 1533
    invoke-interface {v0, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    .line 1534
    .line 1535
    .line 1536
    move-result v0

    .line 1537
    invoke-virtual {v10}, Landroid/util/Range;->getUpper()Ljava/lang/Comparable;

    .line 1538
    .line 1539
    .line 1540
    move-result-object v2

    .line 1541
    check-cast v2, Ljava/lang/Integer;

    .line 1542
    .line 1543
    if-nez v2, :cond_37

    .line 1544
    .line 1545
    goto :goto_20

    .line 1546
    :cond_37
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 1547
    .line 1548
    .line 1549
    move-result v2

    .line 1550
    const/16 v3, 0x3c

    .line 1551
    .line 1552
    if-ne v2, v3, :cond_38

    .line 1553
    .line 1554
    add-int/lit8 v0, v0, 0x1

    .line 1555
    .line 1556
    :cond_38
    :goto_20
    sget-object v2, Lll1;->ON:Lll1;

    .line 1557
    .line 1558
    if-eq v5, v2, :cond_39

    .line 1559
    .line 1560
    sget-object v2, Lll1;->PREVIEW:Lll1;

    .line 1561
    .line 1562
    if-ne v5, v2, :cond_3a

    .line 1563
    .line 1564
    :cond_39
    add-int/lit8 v0, v0, 0x1

    .line 1565
    .line 1566
    :cond_3a
    if-eqz v6, :cond_3b

    .line 1567
    .line 1568
    add-int/lit8 v0, v0, 0x1

    .line 1569
    .line 1570
    :cond_3b
    if-le v0, v12, :cond_3c

    .line 1571
    .line 1572
    sget-object v0, Lud1;->WITH_FEATURE_COMBO:Lud1;

    .line 1573
    .line 1574
    goto :goto_21

    .line 1575
    :cond_3c
    if-ne v0, v12, :cond_3d

    .line 1576
    .line 1577
    sget-object v0, Lud1;->WITHOUT_FEATURE_COMBO_FIRST_AND_THEN_WITH_IT:Lud1;

    .line 1578
    .line 1579
    goto :goto_21

    .line 1580
    :cond_3d
    sget-object v0, Lud1;->WITHOUT_FEATURE_COMBO:Lud1;

    .line 1581
    .line 1582
    :goto_21
    const-string v2, "CXCP"

    .line 1583
    .line 1584
    invoke-static {v2}, Lnf2;->e(Ljava/lang/String;)Z

    .line 1585
    .line 1586
    .line 1587
    move-result v3

    .line 1588
    if-eqz v3, :cond_3e

    .line 1589
    .line 1590
    new-instance v3, Ljava/lang/StringBuilder;

    .line 1591
    .line 1592
    const-string v4, "resolveSpecsByCheckingMethod: checkingMethod = "

    .line 1593
    .line 1594
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1595
    .line 1596
    .line 1597
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 1598
    .line 1599
    .line 1600
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 1601
    .line 1602
    .line 1603
    move-result-object v3

    .line 1604
    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1605
    .line 1606
    .line 1607
    :cond_3e
    sget-object v3, Lwd1;->a:[I

    .line 1608
    .line 1609
    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    .line 1610
    .line 1611
    .line 1612
    move-result v0

    .line 1613
    aget v0, v3, v0

    .line 1614
    .line 1615
    const/16 v3, 0x37f

    .line 1616
    .line 1617
    if-eq v0, v12, :cond_43

    .line 1618
    .line 1619
    const/4 v4, 0x2

    .line 1620
    if-eq v0, v4, :cond_41

    .line 1621
    .line 1622
    const/4 v4, 0x3

    .line 1623
    if-ne v0, v4, :cond_40

    .line 1624
    .line 1625
    move-object/from16 v4, v16

    .line 1626
    .line 1627
    const/4 v0, 0x0

    .line 1628
    :try_start_4
    invoke-static {v1, v0, v4, v3}, Lvd1;->a(Lvd1;ZLandroid/util/Range;I)Lvd1;

    .line 1629
    .line 1630
    .line 1631
    move-result-object v0

    .line 1632
    invoke-virtual {v15, v0}, Lxd1;->s(Lvd1;)V
    :try_end_4
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_2

    .line 1633
    .line 1634
    .line 1635
    move-object/from16 p1, v0

    .line 1636
    .line 1637
    move-object/from16 p0, v15

    .line 1638
    .line 1639
    move-object/from16 p3, v17

    .line 1640
    .line 1641
    move-object/from16 p2, v18

    .line 1642
    .line 1643
    move-object/from16 p4, v20

    .line 1644
    .line 1645
    move-object/from16 p5, v21

    .line 1646
    .line 1647
    move-object/from16 p6, v22

    .line 1648
    .line 1649
    :try_start_5
    invoke-virtual/range {p0 .. p6}, Lxd1;->o(Lvd1;Ljava/util/ArrayList;Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;)Lxe1;

    .line 1650
    .line 1651
    .line 1652
    move-result-object v0
    :try_end_5
    .catch Ljava/lang/IllegalArgumentException; {:try_start_5 .. :try_end_5} :catch_1

    .line 1653
    const/4 v4, 0x0

    .line 1654
    goto/16 :goto_23

    .line 1655
    .line 1656
    :catch_1
    move-exception v0

    .line 1657
    move-object/from16 v15, p0

    .line 1658
    .line 1659
    move-object/from16 v18, p2

    .line 1660
    .line 1661
    move-object/from16 v6, p3

    .line 1662
    .line 1663
    move-object/from16 v20, p4

    .line 1664
    .line 1665
    move-object/from16 v21, p5

    .line 1666
    .line 1667
    move-object/from16 v22, p6

    .line 1668
    .line 1669
    goto :goto_22

    .line 1670
    :catch_2
    move-exception v0

    .line 1671
    move-object/from16 v6, v17

    .line 1672
    .line 1673
    :goto_22
    invoke-static {v2}, Lnf2;->e(Ljava/lang/String;)Z

    .line 1674
    .line 1675
    .line 1676
    move-result v4

    .line 1677
    if-eqz v4, :cond_3f

    .line 1678
    .line 1679
    const-string v4, "Failed to find a supported combination without feature combo, trying again with feature combo"

    .line 1680
    .line 1681
    invoke-static {v2, v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 1682
    .line 1683
    .line 1684
    :cond_3f
    const/4 v4, 0x0

    .line 1685
    invoke-static {v1, v12, v4, v3}, Lvd1;->a(Lvd1;ZLandroid/util/Range;I)Lvd1;

    .line 1686
    .line 1687
    .line 1688
    move-result-object v0

    .line 1689
    invoke-virtual {v15, v0}, Lxd1;->s(Lvd1;)V

    .line 1690
    .line 1691
    .line 1692
    move-object/from16 p1, v0

    .line 1693
    .line 1694
    move-object/from16 p3, v6

    .line 1695
    .line 1696
    move-object/from16 p0, v15

    .line 1697
    .line 1698
    move-object/from16 p2, v18

    .line 1699
    .line 1700
    move-object/from16 p4, v20

    .line 1701
    .line 1702
    move-object/from16 p5, v21

    .line 1703
    .line 1704
    move-object/from16 p6, v22

    .line 1705
    .line 1706
    invoke-virtual/range {p0 .. p6}, Lxd1;->o(Lvd1;Ljava/util/ArrayList;Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;)Lxe1;

    .line 1707
    .line 1708
    .line 1709
    move-result-object v0

    .line 1710
    goto :goto_23

    .line 1711
    :cond_40
    move-object/from16 v4, v16

    .line 1712
    .line 1713
    invoke-static {}, Lb5;->m()V

    .line 1714
    .line 1715
    .line 1716
    return-object v4

    .line 1717
    :cond_41
    move-object/from16 v6, v17

    .line 1718
    .line 1719
    if-eqz p7, :cond_42

    .line 1720
    .line 1721
    sget-object v0, Lh8;->h:Landroid/util/Range;

    .line 1722
    .line 1723
    :cond_42
    const/16 v0, 0x27f

    .line 1724
    .line 1725
    invoke-static {v1, v12, v10, v0}, Lvd1;->a(Lvd1;ZLandroid/util/Range;I)Lvd1;

    .line 1726
    .line 1727
    .line 1728
    move-result-object v0

    .line 1729
    invoke-virtual {v15, v0}, Lxd1;->s(Lvd1;)V

    .line 1730
    .line 1731
    .line 1732
    move-object/from16 p1, v0

    .line 1733
    .line 1734
    move-object/from16 p3, v6

    .line 1735
    .line 1736
    move-object/from16 p0, v15

    .line 1737
    .line 1738
    move-object/from16 p2, v18

    .line 1739
    .line 1740
    move-object/from16 p4, v20

    .line 1741
    .line 1742
    move-object/from16 p5, v21

    .line 1743
    .line 1744
    move-object/from16 p6, v22

    .line 1745
    .line 1746
    invoke-virtual/range {p0 .. p6}, Lxd1;->o(Lvd1;Ljava/util/ArrayList;Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;)Lxe1;

    .line 1747
    .line 1748
    .line 1749
    move-result-object v0

    .line 1750
    goto :goto_23

    .line 1751
    :cond_43
    move-object/from16 v4, v16

    .line 1752
    .line 1753
    move-object/from16 v6, v17

    .line 1754
    .line 1755
    const/4 v0, 0x0

    .line 1756
    invoke-static {v1, v0, v4, v3}, Lvd1;->a(Lvd1;ZLandroid/util/Range;I)Lvd1;

    .line 1757
    .line 1758
    .line 1759
    move-result-object v0

    .line 1760
    invoke-virtual {v15, v0}, Lxd1;->s(Lvd1;)V

    .line 1761
    .line 1762
    .line 1763
    move-object/from16 p1, v0

    .line 1764
    .line 1765
    move-object/from16 p3, v6

    .line 1766
    .line 1767
    move-object/from16 p0, v15

    .line 1768
    .line 1769
    move-object/from16 p2, v18

    .line 1770
    .line 1771
    move-object/from16 p4, v20

    .line 1772
    .line 1773
    move-object/from16 p5, v21

    .line 1774
    .line 1775
    move-object/from16 p6, v22

    .line 1776
    .line 1777
    invoke-virtual/range {p0 .. p6}, Lxd1;->o(Lvd1;Ljava/util/ArrayList;Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/LinkedHashMap;)Lxe1;

    .line 1778
    .line 1779
    .line 1780
    move-result-object v0

    .line 1781
    :goto_23
    iget-object v1, v0, Lxe1;->a:Ljava/util/LinkedHashMap;

    .line 1782
    .line 1783
    iget-object v2, v0, Lxe1;->b:Ljava/util/LinkedHashMap;

    .line 1784
    .line 1785
    iget v0, v0, Lxe1;->c:I

    .line 1786
    .line 1787
    invoke-virtual/range {v19 .. v19}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 1788
    .line 1789
    .line 1790
    move-result-object v3

    .line 1791
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1792
    .line 1793
    .line 1794
    move-result-object v3

    .line 1795
    :goto_24
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    .line 1796
    .line 1797
    .line 1798
    move-result v4

    .line 1799
    if-eqz v4, :cond_45

    .line 1800
    .line 1801
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1802
    .line 1803
    .line 1804
    move-result-object v4

    .line 1805
    check-cast v4, Ljava/util/Map$Entry;

    .line 1806
    .line 1807
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 1808
    .line 1809
    .line 1810
    move-result-object v5

    .line 1811
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1812
    .line 1813
    .line 1814
    move-result-object v4

    .line 1815
    invoke-virtual {v1, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1816
    .line 1817
    .line 1818
    move-result-object v4

    .line 1819
    if-eqz v4, :cond_44

    .line 1820
    .line 1821
    invoke-interface {v14, v5, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1822
    .line 1823
    .line 1824
    goto :goto_24

    .line 1825
    :cond_44
    const-string v0, "Required value was null."

    .line 1826
    .line 1827
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 1828
    .line 1829
    .line 1830
    const/16 v16, 0x0

    .line 1831
    .line 1832
    return-object v16

    .line 1833
    :cond_45
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    .line 1834
    .line 1835
    .line 1836
    move-result-object v1

    .line 1837
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 1838
    .line 1839
    .line 1840
    move-result-object v1

    .line 1841
    :cond_46
    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 1842
    .line 1843
    .line 1844
    move-result v2

    .line 1845
    if-eqz v2, :cond_4b

    .line 1846
    .line 1847
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1848
    .line 1849
    .line 1850
    move-result-object v2

    .line 1851
    check-cast v2, Ljava/util/Map$Entry;

    .line 1852
    .line 1853
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1854
    .line 1855
    .line 1856
    move-result-object v3

    .line 1857
    invoke-interface {v13, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 1858
    .line 1859
    .line 1860
    move-result v3

    .line 1861
    if-eqz v3, :cond_46

    .line 1862
    .line 1863
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 1864
    .line 1865
    .line 1866
    move-result-object v3

    .line 1867
    invoke-interface {v13, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1868
    .line 1869
    .line 1870
    move-result-object v3

    .line 1871
    if-eqz v3, :cond_47

    .line 1872
    .line 1873
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 1874
    .line 1875
    .line 1876
    move-result-object v2

    .line 1877
    invoke-interface {v14, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1878
    .line 1879
    .line 1880
    goto :goto_25

    .line 1881
    :cond_47
    const-string v0, "Required value was null."

    .line 1882
    .line 1883
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 1884
    .line 1885
    .line 1886
    const/16 v16, 0x0

    .line 1887
    .line 1888
    return-object v16

    .line 1889
    :catchall_1
    move-exception v0

    .line 1890
    monitor-exit v5

    .line 1891
    throw v0

    .line 1892
    :cond_48
    const-string v0, "No such camera id in supported combination list: "

    .line 1893
    .line 1894
    invoke-virtual {v0, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 1895
    .line 1896
    .line 1897
    move-result-object v0

    .line 1898
    invoke-static {v0}, Lb5;->v(Ljava/lang/String;)V

    .line 1899
    .line 1900
    .line 1901
    const/16 v16, 0x0

    .line 1902
    .line 1903
    return-object v16

    .line 1904
    :catchall_2
    move-exception v0

    .line 1905
    monitor-exit v7

    .line 1906
    throw v0

    .line 1907
    :cond_49
    const-string v0, "Required value was null."

    .line 1908
    .line 1909
    invoke-static {v0}, Lb5;->g(Ljava/lang/String;)V

    .line 1910
    .line 1911
    .line 1912
    return-object v16

    .line 1913
    :cond_4a
    move-object/from16 v23, v12

    .line 1914
    .line 1915
    const v0, 0x7fffffff

    .line 1916
    .line 1917
    .line 1918
    :cond_4b
    new-instance v1, Lsc1;

    .line 1919
    .line 1920
    move-object/from16 v2, v23

    .line 1921
    .line 1922
    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    .line 1923
    .line 1924
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1925
    .line 1926
    .line 1927
    check-cast v2, Ljava/util/Map;

    .line 1928
    .line 1929
    new-instance v3, Ljava/util/LinkedHashMap;

    .line 1930
    .line 1931
    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 1932
    .line 1933
    .line 1934
    invoke-virtual {v3, v14}, Ljava/util/AbstractMap;->putAll(Ljava/util/Map;)V

    .line 1935
    .line 1936
    .line 1937
    invoke-direct {v1, v3, v0}, Lsc1;-><init>(Ljava/util/Map;I)V

    .line 1938
    .line 1939
    .line 1940
    return-object v1
.end method

.method public l(Lr5;)V
    .locals 5

    .line 1
    invoke-virtual {p1}, Lr5;->a()Landroid/media/AudioAttributes;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    iget-object v0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v0, Ljava/util/HashMap;

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-nez v1, :cond_0

    .line 14
    .line 15
    new-instance v1, Landroid/media/SoundPool$Builder;

    .line 16
    .line 17
    invoke-direct {v1}, Landroid/media/SoundPool$Builder;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1, p1}, Landroid/media/SoundPool$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/SoundPool$Builder;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const/16 v2, 0x20

    .line 25
    .line 26
    invoke-virtual {v1, v2}, Landroid/media/SoundPool$Builder;->setMaxStreams(I)Landroid/media/SoundPool$Builder;

    .line 27
    .line 28
    .line 29
    move-result-object v1

    .line 30
    invoke-virtual {v1}, Landroid/media/SoundPool$Builder;->build()Landroid/media/SoundPool;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    iget-object v2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 35
    .line 36
    check-cast v2, Ly5;

    .line 37
    .line 38
    new-instance v3, Ljava/lang/StringBuilder;

    .line 39
    .line 40
    const-string v4, "Create SoundPool with "

    .line 41
    .line 42
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object v3

    .line 52
    invoke-virtual {v2, v3}, Ly5;->b(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    new-instance v2, Lsa1;

    .line 56
    .line 57
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 58
    .line 59
    .line 60
    invoke-direct {v2, v1}, Lsa1;-><init>(Landroid/media/SoundPool;)V

    .line 61
    .line 62
    .line 63
    new-instance v3, Lpa1;

    .line 64
    .line 65
    invoke-direct {v3, p0, v2}, Lpa1;-><init>(Ldk0;Lsa1;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v1, v3}, Landroid/media/SoundPool;->setOnLoadCompleteListener(Landroid/media/SoundPool$OnLoadCompleteListener;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0, p1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 72
    .line 73
    .line 74
    :cond_0
    return-void
.end method

.method public m(Ljava/nio/ByteBuffer;Lpt;)V
    .locals 5

    .line 1
    iget-object v0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lx0;

    .line 4
    .line 5
    iget-object v1, v0, Lx0;->Y:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v1, Loq0;

    .line 8
    .line 9
    invoke-interface {v1, p1}, Loq0;->g(Ljava/nio/ByteBuffer;)Lmq0;

    .line 10
    .line 11
    .line 12
    move-result-object p1

    .line 13
    :try_start_0
    iget-object v2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast v2, Lnq0;

    .line 16
    .line 17
    new-instance v3, Lg60;

    .line 18
    .line 19
    const/4 v4, 0x1

    .line 20
    invoke-direct {v3, v4, p0, p2}, Lg60;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    invoke-interface {v2, p1, v3}, Lnq0;->w(Lmq0;Lg60;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :catch_0
    move-exception p0

    .line 28
    new-instance p1, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    const-string v2, "MethodChannel#"

    .line 31
    .line 32
    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    iget-object v0, v0, Lx0;->W:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v0, Ljava/lang/String;

    .line 38
    .line 39
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 40
    .line 41
    .line 42
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    const-string v0, "Failed to handle method call"

    .line 47
    .line 48
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 49
    .line 50
    .line 51
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-static {p0}, Landroid/util/Log;->getStackTraceString(Ljava/lang/Throwable;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    invoke-interface {v1, p1, p0}, Loq0;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/nio/ByteBuffer;

    .line 60
    .line 61
    .line 62
    move-result-object p0

    .line 63
    invoke-virtual {p2, p0}, Lpt;->a(Ljava/nio/ByteBuffer;)V

    .line 64
    .line 65
    .line 66
    return-void
.end method

.method public onComplete(Llf1;)V
    .locals 0

    .line 1
    iget-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Lyo1;

    .line 4
    .line 5
    iget-object p1, p1, Lyo1;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p1, Ljava/util/Map;

    .line 8
    .line 9
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lmf1;

    .line 12
    .line 13
    invoke-interface {p1, p0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public p(Ljava/lang/Object;)V
    .locals 1

    .line 1
    iget-object p1, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p1, Le31;

    .line 4
    .line 5
    iget-object p1, p1, Le31;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    .line 8
    .line 9
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast p0, Lm61;

    .line 12
    .line 13
    invoke-virtual {p1, p0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->remove(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result p1

    .line 20
    if-nez p1, :cond_0

    .line 21
    .line 22
    new-instance p1, Ljava/lang/StringBuilder;

    .line 23
    .line 24
    const-string v0, "The queue becomes empty after removing config generation "

    .line 25
    .line 26
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    iget p0, p0, Lm61;->a:I

    .line 30
    .line 31
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    const-string p1, "SettingsChannel"

    .line 39
    .line 40
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 41
    .line 42
    .line 43
    :cond_0
    return-void
.end method

.method public pause()V
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->pause()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public q()Ljava/lang/Object;
    .locals 3

    .line 1
    iget-object v0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Ldh1;

    .line 4
    .line 5
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast p0, Lo8;

    .line 8
    .line 9
    iget-object v0, v0, Ldh1;->d:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Lh31;

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    new-instance v1, Ldk0;

    .line 17
    .line 18
    const/16 v2, 0x10

    .line 19
    .line 20
    invoke-direct {v1, v2, v0, p0}, Ldk0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    invoke-virtual {v0, v1}, Lh31;->d(Lf31;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Ljava/lang/Iterable;

    .line 28
    .line 29
    return-object p0
.end method

.method public r()Ljava/lang/Object;
    .locals 1

    .line 1
    iget-object v0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 5
    .line 6
    check-cast p0, Ljava/util/ArrayDeque;

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/util/ArrayDeque;->removeLast()Ljava/lang/Object;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    monitor-exit v0

    .line 13
    return-object p0

    .line 14
    :catchall_0
    move-exception p0

    .line 15
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    throw p0
.end method

.method public release()V
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->reset()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->release()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method public reset()V
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0}, Landroid/media/MediaPlayer;->reset()V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public s(Ljava/lang/String;Ljava/io/PrintWriter;)V
    .locals 10

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Ltn0;

    .line 4
    .line 5
    iget-object v0, p0, Ltn0;->c:Lbb1;

    .line 6
    .line 7
    iget v0, v0, Lbb1;->X:I

    .line 8
    .line 9
    if-lez v0, :cond_8

    .line 10
    .line 11
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    const-string v0, "Loaders:"

    .line 15
    .line 16
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const-string v0, "    "

    .line 20
    .line 21
    invoke-virtual {p1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    const/4 v1, 0x0

    .line 26
    move v2, v1

    .line 27
    :goto_0
    iget-object v3, p0, Ltn0;->c:Lbb1;

    .line 28
    .line 29
    iget v4, v3, Lbb1;->X:I

    .line 30
    .line 31
    if-ge v2, v4, :cond_8

    .line 32
    .line 33
    iget-object v3, v3, Lbb1;->W:[Ljava/lang/Object;

    .line 34
    .line 35
    aget-object v3, v3, v2

    .line 36
    .line 37
    check-cast v3, Lrn0;

    .line 38
    .line 39
    invoke-virtual {p2, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    const-string v4, "  #"

    .line 43
    .line 44
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    iget-object v4, p0, Ltn0;->c:Lbb1;

    .line 48
    .line 49
    iget-object v4, v4, Lbb1;->V:[I

    .line 50
    .line 51
    aget v4, v4, v2

    .line 52
    .line 53
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(I)V

    .line 54
    .line 55
    .line 56
    const-string v4, ": "

    .line 57
    .line 58
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v3}, Lrn0;->toString()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v4

    .line 65
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    const-string v4, "mId="

    .line 72
    .line 73
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(I)V

    .line 77
    .line 78
    .line 79
    const-string v5, " mArgs="

    .line 80
    .line 81
    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    const/4 v5, 0x0

    .line 85
    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    const-string v5, "mLoader="

    .line 92
    .line 93
    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 94
    .line 95
    .line 96
    iget-object v5, v3, Lrn0;->l:Lar1;

    .line 97
    .line 98
    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 99
    .line 100
    .line 101
    iget-object v5, v3, Lrn0;->l:Lar1;

    .line 102
    .line 103
    const-string v6, "  "

    .line 104
    .line 105
    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v7

    .line 109
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 110
    .line 111
    .line 112
    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->print(I)V

    .line 119
    .line 120
    .line 121
    const-string v4, " mListener="

    .line 122
    .line 123
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    iget-object v4, v5, Lar1;->a:Lrn0;

    .line 127
    .line 128
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 129
    .line 130
    .line 131
    iget-boolean v4, v5, Lar1;->b:Z

    .line 132
    .line 133
    const-string v8, "mStarted="

    .line 134
    .line 135
    if-nez v4, :cond_0

    .line 136
    .line 137
    iget-boolean v4, v5, Lar1;->e:Z

    .line 138
    .line 139
    if-nez v4, :cond_0

    .line 140
    .line 141
    goto :goto_1

    .line 142
    :cond_0
    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 143
    .line 144
    .line 145
    invoke-virtual {p2, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    iget-boolean v4, v5, Lar1;->b:Z

    .line 149
    .line 150
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Z)V

    .line 151
    .line 152
    .line 153
    const-string v4, " mContentChanged="

    .line 154
    .line 155
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    iget-boolean v4, v5, Lar1;->e:Z

    .line 159
    .line 160
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Z)V

    .line 161
    .line 162
    .line 163
    const-string v4, " mProcessingChange="

    .line 164
    .line 165
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Z)V

    .line 169
    .line 170
    .line 171
    :goto_1
    iget-boolean v4, v5, Lar1;->c:Z

    .line 172
    .line 173
    if-nez v4, :cond_1

    .line 174
    .line 175
    iget-boolean v4, v5, Lar1;->d:Z

    .line 176
    .line 177
    if-eqz v4, :cond_2

    .line 178
    .line 179
    :cond_1
    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 180
    .line 181
    .line 182
    const-string v4, "mAbandoned="

    .line 183
    .line 184
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 185
    .line 186
    .line 187
    iget-boolean v4, v5, Lar1;->c:Z

    .line 188
    .line 189
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Z)V

    .line 190
    .line 191
    .line 192
    const-string v4, " mReset="

    .line 193
    .line 194
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    iget-boolean v4, v5, Lar1;->d:Z

    .line 198
    .line 199
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Z)V

    .line 200
    .line 201
    .line 202
    :cond_2
    iget-object v4, v5, Lar1;->g:Li5;

    .line 203
    .line 204
    const-string v9, " waiting="

    .line 205
    .line 206
    if-eqz v4, :cond_3

    .line 207
    .line 208
    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 209
    .line 210
    .line 211
    const-string v4, "mTask="

    .line 212
    .line 213
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 214
    .line 215
    .line 216
    iget-object v4, v5, Lar1;->g:Li5;

    .line 217
    .line 218
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 219
    .line 220
    .line 221
    invoke-virtual {p2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 222
    .line 223
    .line 224
    iget-object v4, v5, Lar1;->g:Li5;

    .line 225
    .line 226
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 227
    .line 228
    .line 229
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Z)V

    .line 230
    .line 231
    .line 232
    :cond_3
    iget-object v4, v5, Lar1;->h:Li5;

    .line 233
    .line 234
    if-eqz v4, :cond_4

    .line 235
    .line 236
    invoke-virtual {p2, v7}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 237
    .line 238
    .line 239
    const-string v4, "mCancellingTask="

    .line 240
    .line 241
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 242
    .line 243
    .line 244
    iget-object v4, v5, Lar1;->h:Li5;

    .line 245
    .line 246
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/Object;)V

    .line 247
    .line 248
    .line 249
    invoke-virtual {p2, v9}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 250
    .line 251
    .line 252
    iget-object v4, v5, Lar1;->h:Li5;

    .line 253
    .line 254
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 255
    .line 256
    .line 257
    invoke-virtual {p2, v1}, Ljava/io/PrintWriter;->println(Z)V

    .line 258
    .line 259
    .line 260
    :cond_4
    iget-object v4, v3, Lrn0;->n:Lsn0;

    .line 261
    .line 262
    if-eqz v4, :cond_5

    .line 263
    .line 264
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 265
    .line 266
    .line 267
    const-string v4, "mCallbacks="

    .line 268
    .line 269
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 270
    .line 271
    .line 272
    iget-object v4, v3, Lrn0;->n:Lsn0;

    .line 273
    .line 274
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    .line 275
    .line 276
    .line 277
    iget-object v4, v3, Lrn0;->n:Lsn0;

    .line 278
    .line 279
    invoke-virtual {v0, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 280
    .line 281
    .line 282
    move-result-object v5

    .line 283
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 284
    .line 285
    .line 286
    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 287
    .line 288
    .line 289
    const-string v5, "mDeliveredData="

    .line 290
    .line 291
    invoke-virtual {p2, v5}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 292
    .line 293
    .line 294
    iget-boolean v4, v4, Lsn0;->b:Z

    .line 295
    .line 296
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Z)V

    .line 297
    .line 298
    .line 299
    :cond_5
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 300
    .line 301
    .line 302
    const-string v4, "mData="

    .line 303
    .line 304
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 305
    .line 306
    .line 307
    iget-object v4, v3, Lrn0;->l:Lar1;

    .line 308
    .line 309
    invoke-virtual {v3}, Lyr0;->d()Ljava/lang/Object;

    .line 310
    .line 311
    .line 312
    move-result-object v5

    .line 313
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 314
    .line 315
    .line 316
    new-instance v4, Ljava/lang/StringBuilder;

    .line 317
    .line 318
    const/16 v6, 0x40

    .line 319
    .line 320
    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 321
    .line 322
    .line 323
    if-nez v5, :cond_6

    .line 324
    .line 325
    const-string v5, "null"

    .line 326
    .line 327
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 328
    .line 329
    .line 330
    goto :goto_2

    .line 331
    :cond_6
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 332
    .line 333
    .line 334
    move-result-object v5

    .line 335
    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v6

    .line 339
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 340
    .line 341
    .line 342
    const-string v6, "{"

    .line 343
    .line 344
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    .line 346
    .line 347
    invoke-static {v5}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 348
    .line 349
    .line 350
    move-result v5

    .line 351
    invoke-static {v5}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 352
    .line 353
    .line 354
    move-result-object v5

    .line 355
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 356
    .line 357
    .line 358
    const-string v5, "}"

    .line 359
    .line 360
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 361
    .line 362
    .line 363
    :goto_2
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v4

    .line 367
    invoke-virtual {p2, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 368
    .line 369
    .line 370
    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 371
    .line 372
    .line 373
    invoke-virtual {p2, v8}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 374
    .line 375
    .line 376
    iget v3, v3, Lyr0;->c:I

    .line 377
    .line 378
    if-lez v3, :cond_7

    .line 379
    .line 380
    const/4 v3, 0x1

    .line 381
    goto :goto_3

    .line 382
    :cond_7
    move v3, v1

    .line 383
    :goto_3
    invoke-virtual {p2, v3}, Ljava/io/PrintWriter;->println(Z)V

    .line 384
    .line 385
    .line 386
    add-int/lit8 v2, v2, 0x1

    .line 387
    .line 388
    goto/16 :goto_0

    .line 389
    .line 390
    :cond_8
    return-void
.end method

.method public seekTo(I)V
    .locals 0

    .line 1
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast p0, Landroid/media/MediaPlayer;

    .line 4
    .line 5
    invoke-virtual {p0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 6
    .line 7
    .line 8
    return-void
.end method

.method public start()V
    .locals 1

    .line 1
    iget-object v0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lgo1;

    .line 4
    .line 5
    iget v0, v0, Lgo1;->i:F

    .line 6
    .line 7
    invoke-virtual {p0, v0}, Ldk0;->g(F)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public t(Ljava/lang/Throwable;)V
    .locals 3

    .line 1
    iget v0, p0, Ldk0;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    instance-of v0, p1, Lue1;

    .line 7
    .line 8
    new-instance v1, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    const-string v2, "Camera surface session should only fail with request cancellation. Instead failed due to:\n"

    .line 11
    .line 12
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p1

    .line 22
    invoke-static {p1, v0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 23
    .line 24
    .line 25
    iget-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 26
    .line 27
    check-cast p1, Lpo;

    .line 28
    .line 29
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast p0, Landroid/view/Surface;

    .line 32
    .line 33
    new-instance v0, Lk8;

    .line 34
    .line 35
    const/4 v1, 0x1

    .line 36
    invoke-direct {v0, v1, p0}, Lk8;-><init>(ILandroid/view/Surface;)V

    .line 37
    .line 38
    .line 39
    invoke-interface {p1, v0}, Lpo;->accept(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    return-void

    .line 43
    :pswitch_0
    instance-of p1, p1, Lue1;

    .line 44
    .line 45
    const/4 v0, 0x0

    .line 46
    if-eqz p1, :cond_0

    .line 47
    .line 48
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 49
    .line 50
    check-cast p0, Lib;

    .line 51
    .line 52
    const/4 p1, 0x0

    .line 53
    invoke-virtual {p0, p1}, Lib;->cancel(Z)Z

    .line 54
    .line 55
    .line 56
    move-result p0

    .line 57
    invoke-static {v0, p0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 58
    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_0
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 62
    .line 63
    check-cast p0, Lfb;

    .line 64
    .line 65
    invoke-virtual {p0, v0}, Lfb;->a(Ljava/lang/Object;)Z

    .line 66
    .line 67
    .line 68
    move-result p0

    .line 69
    invoke-static {v0, p0}, Lng2;->f(Ljava/lang/String;Z)V

    .line 70
    .line 71
    .line 72
    :goto_0
    return-void

    .line 73
    :pswitch_1
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 74
    .line 75
    check-cast p0, Lke1;

    .line 76
    .line 77
    iget p0, p0, Lke1;->f:I

    .line 78
    .line 79
    const/4 v0, 0x2

    .line 80
    const-string v1, "SurfaceProcessorNode"

    .line 81
    .line 82
    if-ne p0, v0, :cond_1

    .line 83
    .line 84
    instance-of v0, p1, Ljava/util/concurrent/CancellationException;

    .line 85
    .line 86
    if-eqz v0, :cond_1

    .line 87
    .line 88
    const-string p0, "Downstream VideoCapture failed to provide Surface."

    .line 89
    .line 90
    invoke-static {v1, p0}, Lnf2;->a(Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    goto :goto_1

    .line 94
    :cond_1
    invoke-static {p0}, Lhh2;->a(I)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    const-string v0, "Downstream node failed to provide Surface. Target: "

    .line 99
    .line 100
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object p0

    .line 104
    invoke-static {v1, p0, p1}, Lnf2;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 105
    .line 106
    .line 107
    :goto_1
    return-void

    .line 108
    nop

    .line 109
    :pswitch_data_0
    .packed-switch 0x16
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    iget v0, p0, Ldk0;->V:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    return-object p0

    .line 11
    :pswitch_0
    new-instance v0, Ljava/lang/StringBuilder;

    .line 12
    .line 13
    const/16 v1, 0x80

    .line 14
    .line 15
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 16
    .line 17
    .line 18
    const-string v1, "LoaderManager{"

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v1

    .line 31
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 32
    .line 33
    .line 34
    const-string v1, " in "

    .line 35
    .line 36
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 37
    .line 38
    .line 39
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p0, Lyl0;

    .line 42
    .line 43
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v1

    .line 51
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    const-string v1, "{"

    .line 55
    .line 56
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 60
    .line 61
    .line 62
    move-result p0

    .line 63
    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string p0, "}}"

    .line 71
    .line 72
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    return-object p0

    .line 80
    nop

    .line 81
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public u(Ljava/lang/String;)Lcom/google/android/datatransport/cct/CctBackendFactory;
    .locals 13

    .line 1
    const-string v0, "."

    .line 2
    .line 3
    const-string v1, "Could not instantiate "

    .line 4
    .line 5
    iget-object v2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 6
    .line 7
    check-cast v2, Ljava/util/Map;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    const-string v4, "BackendRegistry"

    .line 11
    .line 12
    if-nez v2, :cond_6

    .line 13
    .line 14
    iget-object v2, p0, Ldk0;->X:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast v2, Landroid/content/Context;

    .line 17
    .line 18
    :try_start_0
    invoke-virtual {v2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 19
    .line 20
    .line 21
    move-result-object v5

    .line 22
    if-nez v5, :cond_0

    .line 23
    .line 24
    const-string v2, "Context has no PackageManager."

    .line 25
    .line 26
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 27
    .line 28
    .line 29
    :goto_0
    move-object v2, v3

    .line 30
    goto :goto_1

    .line 31
    :cond_0
    new-instance v6, Landroid/content/ComponentName;

    .line 32
    .line 33
    const-class v7, Lcom/google/android/datatransport/runtime/backends/TransportBackendDiscovery;

    .line 34
    .line 35
    invoke-direct {v6, v2, v7}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 36
    .line 37
    .line 38
    const/16 v2, 0x80

    .line 39
    .line 40
    invoke-virtual {v5, v6, v2}, Landroid/content/pm/PackageManager;->getServiceInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ServiceInfo;

    .line 41
    .line 42
    .line 43
    move-result-object v2

    .line 44
    if-nez v2, :cond_1

    .line 45
    .line 46
    const-string v2, "TransportBackendDiscovery has no service info."

    .line 47
    .line 48
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_1
    iget-object v2, v2, Landroid/content/pm/ServiceInfo;->metaData:Landroid/os/Bundle;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 53
    .line 54
    goto :goto_1

    .line 55
    :catch_0
    const-string v2, "Application info not found."

    .line 56
    .line 57
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 58
    .line 59
    .line 60
    goto :goto_0

    .line 61
    :goto_1
    if-nez v2, :cond_2

    .line 62
    .line 63
    const-string v2, "Could not retrieve metadata, returning empty list of transport backends."

    .line 64
    .line 65
    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 66
    .line 67
    .line 68
    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 69
    .line 70
    goto :goto_4

    .line 71
    :cond_2
    new-instance v5, Ljava/util/HashMap;

    .line 72
    .line 73
    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 77
    .line 78
    .line 79
    move-result-object v6

    .line 80
    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 81
    .line 82
    .line 83
    move-result-object v6

    .line 84
    :cond_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    .line 85
    .line 86
    .line 87
    move-result v7

    .line 88
    if-eqz v7, :cond_5

    .line 89
    .line 90
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 91
    .line 92
    .line 93
    move-result-object v7

    .line 94
    check-cast v7, Ljava/lang/String;

    .line 95
    .line 96
    invoke-virtual {v2, v7}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v8

    .line 100
    instance-of v9, v8, Ljava/lang/String;

    .line 101
    .line 102
    if-eqz v9, :cond_3

    .line 103
    .line 104
    const-string v9, "backend:"

    .line 105
    .line 106
    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 107
    .line 108
    .line 109
    move-result v9

    .line 110
    if-eqz v9, :cond_3

    .line 111
    .line 112
    check-cast v8, Ljava/lang/String;

    .line 113
    .line 114
    const-string v9, ","

    .line 115
    .line 116
    const/4 v10, -0x1

    .line 117
    invoke-virtual {v8, v9, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v8

    .line 121
    array-length v9, v8

    .line 122
    const/4 v10, 0x0

    .line 123
    :goto_2
    if-ge v10, v9, :cond_3

    .line 124
    .line 125
    aget-object v11, v8, v10

    .line 126
    .line 127
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v11

    .line 131
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    .line 132
    .line 133
    .line 134
    move-result v12

    .line 135
    if-eqz v12, :cond_4

    .line 136
    .line 137
    goto :goto_3

    .line 138
    :cond_4
    const/16 v12, 0x8

    .line 139
    .line 140
    invoke-virtual {v7, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 141
    .line 142
    .line 143
    move-result-object v12

    .line 144
    invoke-virtual {v5, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    :goto_3
    add-int/lit8 v10, v10, 0x1

    .line 148
    .line 149
    goto :goto_2

    .line 150
    :cond_5
    move-object v2, v5

    .line 151
    :goto_4
    iput-object v2, p0, Ldk0;->W:Ljava/lang/Object;

    .line 152
    .line 153
    :cond_6
    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    check-cast p0, Ljava/lang/String;

    .line 158
    .line 159
    if-nez p0, :cond_7

    .line 160
    .line 161
    return-object v3

    .line 162
    :cond_7
    :try_start_1
    invoke-static {p0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 163
    .line 164
    .line 165
    move-result-object p1

    .line 166
    const-class v2, Lcom/google/android/datatransport/cct/CctBackendFactory;

    .line 167
    .line 168
    invoke-virtual {p1, v2}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    invoke-virtual {p1, v3}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    .line 173
    .line 174
    .line 175
    move-result-object p1

    .line 176
    invoke-virtual {p1, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    .line 177
    .line 178
    .line 179
    move-result-object p1

    .line 180
    check-cast p1, Lcom/google/android/datatransport/cct/CctBackendFactory;
    :try_end_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_5
    .catch Ljava/lang/IllegalAccessException; {:try_start_1 .. :try_end_1} :catch_4
    .catch Ljava/lang/InstantiationException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_1 .. :try_end_1} :catch_1

    .line 181
    .line 182
    return-object p1

    .line 183
    :catch_1
    move-exception p1

    .line 184
    goto :goto_5

    .line 185
    :catch_2
    move-exception p1

    .line 186
    goto :goto_6

    .line 187
    :catch_3
    move-exception p1

    .line 188
    goto :goto_7

    .line 189
    :catch_4
    move-exception p1

    .line 190
    goto :goto_8

    .line 191
    :catch_5
    move-exception p1

    .line 192
    goto :goto_9

    .line 193
    :goto_5
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 194
    .line 195
    .line 196
    move-result-object p0

    .line 197
    invoke-static {v4, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 198
    .line 199
    .line 200
    goto :goto_a

    .line 201
    :goto_6
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object p0

    .line 205
    invoke-static {v4, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 206
    .line 207
    .line 208
    goto :goto_a

    .line 209
    :goto_7
    new-instance v2, Ljava/lang/StringBuilder;

    .line 210
    .line 211
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 212
    .line 213
    .line 214
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 215
    .line 216
    .line 217
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 218
    .line 219
    .line 220
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 221
    .line 222
    .line 223
    move-result-object p0

    .line 224
    invoke-static {v4, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 225
    .line 226
    .line 227
    goto :goto_a

    .line 228
    :goto_8
    new-instance v2, Ljava/lang/StringBuilder;

    .line 229
    .line 230
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 237
    .line 238
    .line 239
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object p0

    .line 243
    invoke-static {v4, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 244
    .line 245
    .line 246
    goto :goto_a

    .line 247
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 248
    .line 249
    const-string v1, "Class "

    .line 250
    .line 251
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    const-string p0, " is not found."

    .line 258
    .line 259
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 260
    .line 261
    .line 262
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 263
    .line 264
    .line 265
    move-result-object p0

    .line 266
    invoke-static {v4, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 267
    .line 268
    .line 269
    :goto_a
    return-object v3
.end method

.method public v(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    iget-object v0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Landroid/content/SharedPreferences;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    return-object v0

    .line 13
    :cond_0
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p0, Landroid/content/SharedPreferences;

    .line 16
    .line 17
    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    return-object p0
.end method

.method public w(Lmq0;Lg60;)V
    .locals 7

    .line 1
    iget v0, p0, Ldk0;->V:I

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    packed-switch v0, :pswitch_data_0

    .line 5
    .line 6
    .line 7
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 8
    .line 9
    .line 10
    iget-object v0, p1, Lmq0;->b:Ljava/lang/Object;

    .line 11
    .line 12
    instance-of v2, v0, Ljava/util/Map;

    .line 13
    .line 14
    if-eqz v2, :cond_3

    .line 15
    .line 16
    iget-object v2, p0, Ldk0;->X:Ljava/lang/Object;

    .line 17
    .line 18
    check-cast v2, Lq61;

    .line 19
    .line 20
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    iget-object v3, v2, Lq61;->W:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 24
    .line 25
    const/4 v4, 0x1

    .line 26
    invoke-virtual {v3, v4, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    const-string v5, ""

    .line 31
    .line 32
    if-eqz v4, :cond_0

    .line 33
    .line 34
    sput-object v5, Ldev/fluttercommunity/plus/share/SharePlusPendingIntent;->a:Ljava/lang/String;

    .line 35
    .line 36
    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 37
    .line 38
    .line 39
    iput-object p2, v2, Lq61;->V:Lg60;

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    iget-object v4, v2, Lq61;->V:Lg60;

    .line 43
    .line 44
    if-eqz v4, :cond_1

    .line 45
    .line 46
    const-string v6, "dev.fluttercommunity.plus/share/unavailable"

    .line 47
    .line 48
    invoke-virtual {v4, v6}, Lg60;->d(Ljava/lang/Object;)V

    .line 49
    .line 50
    .line 51
    :cond_1
    sput-object v5, Ldev/fluttercommunity/plus/share/SharePlusPendingIntent;->a:Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {v3, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 54
    .line 55
    .line 56
    iput-object p2, v2, Lq61;->V:Lg60;

    .line 57
    .line 58
    :goto_0
    iget-object p1, p1, Lmq0;->a:Ljava/lang/String;

    .line 59
    .line 60
    const-string v1, "share"

    .line 61
    .line 62
    invoke-virtual {p1, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    if-eqz p1, :cond_2

    .line 67
    .line 68
    iget-object p1, p0, Ldk0;->W:Ljava/lang/Object;

    .line 69
    .line 70
    move-object v2, p1

    .line 71
    check-cast v2, Ldh1;

    .line 72
    .line 73
    move-object v4, v0

    .line 74
    check-cast v4, Ljava/util/Map;

    .line 75
    .line 76
    new-instance v3, Lfp;

    .line 77
    .line 78
    const/4 p1, 0x4

    .line 79
    invoke-direct {v3, p1, p0, p2}, Lfp;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 80
    .line 81
    .line 82
    iget-object p0, v2, Ldh1;->e:Ljava/lang/Object;

    .line 83
    .line 84
    check-cast p0, Lwo;

    .line 85
    .line 86
    new-instance v1, Llb;

    .line 87
    .line 88
    const/16 v6, 0xd

    .line 89
    .line 90
    const/4 v5, 0x0

    .line 91
    invoke-direct/range {v1 .. v6}, Llb;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Lkotlin/coroutines/Continuation;I)V

    .line 92
    .line 93
    .line 94
    const/4 p1, 0x3

    .line 95
    invoke-static {p0, v5, v5, v1, p1}, Liw1;->b(Lup;Lkp;Lxp;Lz90;I)Lib1;

    .line 96
    .line 97
    .line 98
    goto :goto_1

    .line 99
    :cond_2
    invoke-virtual {p2}, Lg60;->b()V

    .line 100
    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_3
    const-string p0, "Map arguments expected"

    .line 104
    .line 105
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 106
    .line 107
    .line 108
    :goto_1
    return-void

    .line 109
    :pswitch_0
    iget-object v0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 110
    .line 111
    check-cast v0, Lmr1;

    .line 112
    .line 113
    iget-object v0, v0, Lmr1;->W:Ljava/lang/Object;

    .line 114
    .line 115
    check-cast v0, Lo4;

    .line 116
    .line 117
    if-nez v0, :cond_4

    .line 118
    .line 119
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 120
    .line 121
    check-cast p0, Ljava/util/Map;

    .line 122
    .line 123
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 124
    .line 125
    .line 126
    goto :goto_3

    .line 127
    :cond_4
    iget-object p1, p1, Lmq0;->a:Ljava/lang/String;

    .line 128
    .line 129
    const-string v2, "getKeyboardState"

    .line 130
    .line 131
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 132
    .line 133
    .line 134
    move-result p1

    .line 135
    if-nez p1, :cond_5

    .line 136
    .line 137
    invoke-virtual {p2}, Lg60;->b()V

    .line 138
    .line 139
    .line 140
    goto :goto_3

    .line 141
    :cond_5
    :try_start_0
    iget-object p1, v0, Lo4;->W:Ljava/lang/Object;

    .line 142
    .line 143
    check-cast p1, [Lfk0;

    .line 144
    .line 145
    aget-object p1, p1, v1

    .line 146
    .line 147
    check-cast p1, Lck0;

    .line 148
    .line 149
    iget-object p1, p1, Lck0;->W:Ljava/util/HashMap;

    .line 150
    .line 151
    invoke-static {p1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 152
    .line 153
    .line 154
    move-result-object p1

    .line 155
    iput-object p1, p0, Ldk0;->W:Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 156
    .line 157
    goto :goto_2

    .line 158
    :catch_0
    move-exception v0

    .line 159
    move-object p1, v0

    .line 160
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object p1

    .line 164
    const/4 v0, 0x0

    .line 165
    const-string v1, "error"

    .line 166
    .line 167
    invoke-virtual {p2, v1, p1, v0}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 168
    .line 169
    .line 170
    :goto_2
    iget-object p0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 171
    .line 172
    check-cast p0, Ljava/util/Map;

    .line 173
    .line 174
    invoke-virtual {p2, p0}, Lg60;->d(Ljava/lang/Object;)V

    .line 175
    .line 176
    .line 177
    :goto_3
    return-void

    .line 178
    nop

    .line 179
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public x(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    .line 1
    const-string p0, "flutter"

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/System;->mapLibraryName(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    new-instance v0, Ljava/io/File;

    .line 8
    .line 9
    const-string v1, "lib"

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-virtual {p1, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    invoke-direct {v0, p1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    return-object v0
.end method

.method public varargs y(Ljava/lang/String;[Ljava/lang/Object;)V
    .locals 1

    .line 1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 2
    .line 3
    invoke-static {v0, p1, p2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 8
    .line 9
    check-cast p0, Lb5;

    .line 10
    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    invoke-static {p1}, Lio/flutter/embedding/engine/FlutterJNI;->b(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    :cond_0
    return-void
.end method

.method public z(Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-object v0, p0, Ldk0;->W:Ljava/lang/Object;

    .line 2
    .line 3
    check-cast v0, Lvi;

    .line 4
    .line 5
    const/4 v1, 0x0

    .line 6
    iput-boolean v1, v0, Lvi;->a:Z

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    iput-object v1, v0, Lvi;->b:Ljava/lang/Object;

    .line 10
    .line 11
    iget-object p0, p0, Ldk0;->X:Ljava/lang/Object;

    .line 12
    .line 13
    check-cast p0, Ld50;

    .line 14
    .line 15
    invoke-virtual {p0, p1}, Ld50;->r(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method
