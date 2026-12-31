.class public final Lvf0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final synthetic a:Lvf0;

.field public static final b:Lcf1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lvf0;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lvf0;->a:Lvf0;

    .line 7
    .line 8
    new-instance v0, Lt1;

    .line 9
    .line 10
    const/4 v1, 0x7

    .line 11
    invoke-direct {v0, v1}, Lt1;-><init>(I)V

    .line 12
    .line 13
    .line 14
    new-instance v1, Lcf1;

    .line 15
    .line 16
    invoke-direct {v1, v0}, Lcf1;-><init>(Lj90;)V

    .line 17
    .line 18
    .line 19
    sput-object v1, Lvf0;->b:Lcf1;

    .line 20
    .line 21
    return-void
.end method

.method public static a(Lu9;Lhg0;)V
    .locals 14

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance v0, Lbj2;

    .line 5
    .line 6
    const/16 v1, 0x15

    .line 7
    .line 8
    invoke-direct {v0, v1}, Lbj2;-><init>(I)V

    .line 9
    .line 10
    .line 11
    invoke-interface {p0, v0}, Lu9;->b(Lbj2;)Lbj2;

    .line 12
    .line 13
    .line 14
    move-result-object v6

    .line 15
    new-instance v2, Lx0;

    .line 16
    .line 17
    const-string v0, "dev.flutter.pigeon.image_picker_android.ImagePickerApi.pickImages"

    .line 18
    .line 19
    const-string v1, ""

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v4

    .line 25
    sget-object v0, Lvf0;->b:Lcf1;

    .line 26
    .line 27
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 28
    .line 29
    .line 30
    move-result-object v3

    .line 31
    move-object v5, v3

    .line 32
    check-cast v5, Lop0;

    .line 33
    .line 34
    const/4 v7, 0x2

    .line 35
    move-object v3, p0

    .line 36
    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 37
    .line 38
    .line 39
    const/4 v12, 0x0

    .line 40
    if-eqz p1, :cond_0

    .line 41
    .line 42
    new-instance p0, Luf0;

    .line 43
    .line 44
    const/4 v4, 0x0

    .line 45
    invoke-direct {p0, p1, v4}, Luf0;-><init>(Lwf0;I)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v2, p0}, Lx0;->D(Li9;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    invoke-virtual {v2, v12}, Lx0;->D(Li9;)V

    .line 53
    .line 54
    .line 55
    :goto_0
    new-instance v2, Lx0;

    .line 56
    .line 57
    const-string p0, "dev.flutter.pigeon.image_picker_android.ImagePickerApi.pickVideos"

    .line 58
    .line 59
    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 60
    .line 61
    .line 62
    move-result-object v4

    .line 63
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    move-object v5, p0

    .line 68
    check-cast v5, Lop0;

    .line 69
    .line 70
    const/4 v7, 0x2

    .line 71
    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 72
    .line 73
    .line 74
    if-eqz p1, :cond_1

    .line 75
    .line 76
    new-instance p0, Luf0;

    .line 77
    .line 78
    const/4 v4, 0x1

    .line 79
    invoke-direct {p0, p1, v4}, Luf0;-><init>(Lwf0;I)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v2, p0}, Lx0;->D(Li9;)V

    .line 83
    .line 84
    .line 85
    goto :goto_1

    .line 86
    :cond_1
    invoke-virtual {v2, v12}, Lx0;->D(Li9;)V

    .line 87
    .line 88
    .line 89
    :goto_1
    new-instance v8, Lx0;

    .line 90
    .line 91
    const-string p0, "dev.flutter.pigeon.image_picker_android.ImagePickerApi.pickMedia"

    .line 92
    .line 93
    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v10

    .line 97
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    move-object v11, p0

    .line 102
    check-cast v11, Lop0;

    .line 103
    .line 104
    const/4 v13, 0x2

    .line 105
    move-object v9, v3

    .line 106
    invoke-direct/range {v8 .. v13}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 107
    .line 108
    .line 109
    if-eqz p1, :cond_2

    .line 110
    .line 111
    new-instance p0, Luf0;

    .line 112
    .line 113
    const/4 v2, 0x2

    .line 114
    invoke-direct {p0, p1, v2}, Luf0;-><init>(Lwf0;I)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {v8, p0}, Lx0;->D(Li9;)V

    .line 118
    .line 119
    .line 120
    goto :goto_2

    .line 121
    :cond_2
    invoke-virtual {v8, v12}, Lx0;->D(Li9;)V

    .line 122
    .line 123
    .line 124
    :goto_2
    new-instance v2, Lx0;

    .line 125
    .line 126
    const-string p0, "dev.flutter.pigeon.image_picker_android.ImagePickerApi.retrieveLostResults"

    .line 127
    .line 128
    invoke-virtual {p0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v4

    .line 132
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object p0

    .line 136
    move-object v5, p0

    .line 137
    check-cast v5, Lop0;

    .line 138
    .line 139
    const/4 v7, 0x2

    .line 140
    invoke-direct/range {v2 .. v7}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 141
    .line 142
    .line 143
    if-eqz p1, :cond_3

    .line 144
    .line 145
    new-instance p0, Luf0;

    .line 146
    .line 147
    const/4 v0, 0x3

    .line 148
    invoke-direct {p0, p1, v0}, Luf0;-><init>(Lwf0;I)V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v2, p0}, Lx0;->D(Li9;)V

    .line 152
    .line 153
    .line 154
    return-void

    .line 155
    :cond_3
    invoke-virtual {v2, v12}, Lx0;->D(Li9;)V

    .line 156
    .line 157
    .line 158
    return-void
.end method
