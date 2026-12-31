.class public final Lx20;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final synthetic a:Lx20;

.field public static final b:Lcf1;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lx20;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lx20;->a:Lx20;

    .line 7
    .line 8
    new-instance v0, Lt1;

    .line 9
    .line 10
    const/4 v1, 0x3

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
    sput-object v1, Lx20;->b:Lcf1;

    .line 20
    .line 21
    return-void
.end method

.method public static a(Lx20;Lu9;Ly20;)V
    .locals 13

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 5
    .line 6
    .line 7
    const-string p0, ""

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-lez v0, :cond_0

    .line 14
    .line 15
    const-string v0, "."

    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    :cond_0
    new-instance v0, Lx0;

    .line 22
    .line 23
    const-string v1, "dev.flutter.pigeon.file_selector_android.FileSelectorApi.openFile"

    .line 24
    .line 25
    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    sget-object v6, Lx20;->b:Lcf1;

    .line 30
    .line 31
    invoke-virtual {v6}, Lcf1;->getValue()Ljava/lang/Object;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    move-object v3, v1

    .line 36
    check-cast v3, Lop0;

    .line 37
    .line 38
    const/4 v5, 0x2

    .line 39
    const/4 v11, 0x0

    .line 40
    move-object v1, p1

    .line 41
    move-object v4, v11

    .line 42
    invoke-direct/range {v0 .. v5}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 43
    .line 44
    .line 45
    move-object v8, v1

    .line 46
    if-eqz p2, :cond_1

    .line 47
    .line 48
    new-instance p1, Lv20;

    .line 49
    .line 50
    const/4 v1, 0x0

    .line 51
    invoke-direct {p1, p2, v1}, Lv20;-><init>(Ly20;I)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v0, p1}, Lx0;->D(Li9;)V

    .line 55
    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    invoke-virtual {v0, v11}, Lx0;->D(Li9;)V

    .line 59
    .line 60
    .line 61
    :goto_0
    new-instance v7, Lx0;

    .line 62
    .line 63
    const-string p1, "dev.flutter.pigeon.file_selector_android.FileSelectorApi.openFiles"

    .line 64
    .line 65
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v9

    .line 69
    invoke-virtual {v6}, Lcf1;->getValue()Ljava/lang/Object;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    move-object v10, p1

    .line 74
    check-cast v10, Lop0;

    .line 75
    .line 76
    const/4 v12, 0x2

    .line 77
    invoke-direct/range {v7 .. v12}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 78
    .line 79
    .line 80
    if-eqz p2, :cond_2

    .line 81
    .line 82
    new-instance p1, Lv20;

    .line 83
    .line 84
    const/4 v0, 0x1

    .line 85
    invoke-direct {p1, p2, v0}, Lv20;-><init>(Ly20;I)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v7, p1}, Lx0;->D(Li9;)V

    .line 89
    .line 90
    .line 91
    goto :goto_1

    .line 92
    :cond_2
    invoke-virtual {v7, v11}, Lx0;->D(Li9;)V

    .line 93
    .line 94
    .line 95
    :goto_1
    new-instance v7, Lx0;

    .line 96
    .line 97
    const-string p1, "dev.flutter.pigeon.file_selector_android.FileSelectorApi.getDirectoryPath"

    .line 98
    .line 99
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object v9

    .line 103
    invoke-virtual {v6}, Lcf1;->getValue()Ljava/lang/Object;

    .line 104
    .line 105
    .line 106
    move-result-object p0

    .line 107
    move-object v10, p0

    .line 108
    check-cast v10, Lop0;

    .line 109
    .line 110
    const/4 v12, 0x2

    .line 111
    invoke-direct/range {v7 .. v12}, Lx0;-><init>(Lu9;Ljava/lang/String;Ljava/lang/Object;Lbj2;I)V

    .line 112
    .line 113
    .line 114
    if-eqz p2, :cond_3

    .line 115
    .line 116
    new-instance p0, Lv20;

    .line 117
    .line 118
    const/4 p1, 0x2

    .line 119
    invoke-direct {p0, p2, p1}, Lv20;-><init>(Ly20;I)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v7, p0}, Lx0;->D(Li9;)V

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    :cond_3
    invoke-virtual {v7, v11}, Lx0;->D(Li9;)V

    .line 127
    .line 128
    .line 129
    return-void
.end method
