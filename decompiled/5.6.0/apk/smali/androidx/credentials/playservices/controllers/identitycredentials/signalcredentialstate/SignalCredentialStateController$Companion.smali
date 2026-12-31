.class public final Landroidx/credentials/playservices/controllers/identitycredentials/signalcredentialstate/SignalCredentialStateController$Companion;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/credentials/playservices/controllers/identitycredentials/signalcredentialstate/SignalCredentialStateController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Luu;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroidx/credentials/playservices/controllers/identitycredentials/signalcredentialstate/SignalCredentialStateController$Companion;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public final getInstance(Landroid/content/Context;)Landroidx/credentials/playservices/controllers/identitycredentials/signalcredentialstate/SignalCredentialStateController;
    .locals 0

    .line 1
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    new-instance p0, Landroidx/credentials/playservices/controllers/identitycredentials/signalcredentialstate/SignalCredentialStateController;

    .line 5
    .line 6
    invoke-direct {p0, p1}, Landroidx/credentials/playservices/controllers/identitycredentials/signalcredentialstate/SignalCredentialStateController;-><init>(Landroid/content/Context;)V

    .line 7
    .line 8
    .line 9
    return-object p0
.end method

.method public final parseRefillMinutesRegex(Ljava/lang/String;)J
    .locals 10

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    goto/16 :goto_5

    .line 4
    .line 5
    :cond_0
    const-string p0, "^SignalCredentialState has been called too frequently\\. Please retry later after (\\d+) minutes\\.$"

    .line 6
    .line 7
    invoke-static {p0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 12
    .line 13
    .line 14
    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    const/4 v0, 0x0

    .line 22
    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->find(I)Z

    .line 23
    .line 24
    .line 25
    move-result v1

    .line 26
    const/4 v2, 0x0

    .line 27
    if-nez v1, :cond_1

    .line 28
    .line 29
    move-object v1, v2

    .line 30
    goto :goto_0

    .line 31
    :cond_1
    new-instance v1, Lo4;

    .line 32
    .line 33
    invoke-direct {v1, p0, p1}, Lo4;-><init>(Ljava/util/regex/Matcher;Ljava/lang/CharSequence;)V

    .line 34
    .line 35
    .line 36
    :goto_0
    if-eqz v1, :cond_d

    .line 37
    .line 38
    iget-object p0, v1, Lo4;->X:Ljava/lang/Object;

    .line 39
    .line 40
    check-cast p0, Lep0;

    .line 41
    .line 42
    const/4 p1, 0x1

    .line 43
    invoke-virtual {p0, p1}, Lep0;->b(I)Lcp0;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    if-eqz p0, :cond_d

    .line 48
    .line 49
    iget-object p0, p0, Lcp0;->a:Ljava/lang/String;

    .line 50
    .line 51
    const/16 v1, 0xa

    .line 52
    .line 53
    invoke-static {v1}, Lg82;->a(I)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 57
    .line 58
    .line 59
    move-result v3

    .line 60
    if-nez v3, :cond_2

    .line 61
    .line 62
    goto :goto_4

    .line 63
    :cond_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    .line 64
    .line 65
    .line 66
    move-result v4

    .line 67
    const/16 v5, 0x30

    .line 68
    .line 69
    const v6, -0x7fffffff

    .line 70
    .line 71
    .line 72
    if-ge v4, v5, :cond_6

    .line 73
    .line 74
    if-ne v3, p1, :cond_3

    .line 75
    .line 76
    goto :goto_4

    .line 77
    :cond_3
    const/16 v5, 0x2b

    .line 78
    .line 79
    if-eq v4, v5, :cond_5

    .line 80
    .line 81
    const/16 v5, 0x2d

    .line 82
    .line 83
    if-eq v4, v5, :cond_4

    .line 84
    .line 85
    goto :goto_4

    .line 86
    :cond_4
    const/high16 v6, -0x80000000

    .line 87
    .line 88
    :goto_1
    move v4, p1

    .line 89
    goto :goto_2

    .line 90
    :cond_5
    move v4, v0

    .line 91
    goto :goto_2

    .line 92
    :cond_6
    move p1, v0

    .line 93
    goto :goto_1

    .line 94
    :goto_2
    const v5, -0x38e38e3

    .line 95
    .line 96
    .line 97
    move v7, v5

    .line 98
    :goto_3
    if-ge p1, v3, :cond_a

    .line 99
    .line 100
    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    .line 101
    .line 102
    .line 103
    move-result v8

    .line 104
    invoke-static {v8, v1}, Ljava/lang/Character;->digit(II)I

    .line 105
    .line 106
    .line 107
    move-result v8

    .line 108
    if-gez v8, :cond_7

    .line 109
    .line 110
    goto :goto_4

    .line 111
    :cond_7
    if-ge v0, v7, :cond_8

    .line 112
    .line 113
    if-ne v7, v5, :cond_c

    .line 114
    .line 115
    div-int/lit8 v7, v6, 0xa

    .line 116
    .line 117
    if-ge v0, v7, :cond_8

    .line 118
    .line 119
    goto :goto_4

    .line 120
    :cond_8
    mul-int/lit8 v0, v0, 0xa

    .line 121
    .line 122
    add-int v9, v6, v8

    .line 123
    .line 124
    if-ge v0, v9, :cond_9

    .line 125
    .line 126
    goto :goto_4

    .line 127
    :cond_9
    sub-int/2addr v0, v8

    .line 128
    add-int/lit8 p1, p1, 0x1

    .line 129
    .line 130
    goto :goto_3

    .line 131
    :cond_a
    if-eqz v4, :cond_b

    .line 132
    .line 133
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 134
    .line 135
    .line 136
    move-result-object v2

    .line 137
    goto :goto_4

    .line 138
    :cond_b
    neg-int p0, v0

    .line 139
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 140
    .line 141
    .line 142
    move-result-object v2

    .line 143
    :cond_c
    :goto_4
    if-eqz v2, :cond_d

    .line 144
    .line 145
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 146
    .line 147
    .line 148
    move-result p0

    .line 149
    int-to-long p0, p0

    .line 150
    return-wide p0

    .line 151
    :cond_d
    :goto_5
    const-wide/32 p0, 0x927c0

    .line 152
    .line 153
    .line 154
    return-wide p0
.end method
