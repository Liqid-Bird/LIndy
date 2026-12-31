.class public final Ld72;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lit0;


# static fields
.field public static final a:Ld72;

.field public static final b:Li20;

.field public static final c:Li20;

.field public static final d:Li20;

.field public static final e:Li20;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Ld72;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Ld72;->a:Ld72;

    .line 7
    .line 8
    sget-object v0, Lyt1;->zza:Lyt1;

    .line 9
    .line 10
    new-instance v1, Llt1;

    .line 11
    .line 12
    const/4 v2, 0x1

    .line 13
    invoke-direct {v1, v2, v0}, Llt1;-><init>(ILyt1;)V

    .line 14
    .line 15
    .line 16
    const-class v0, Lau1;

    .line 17
    .line 18
    invoke-static {v0, v1}, Lgp;->r(Ljava/lang/Class;Llt1;)Ljava/util/HashMap;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    new-instance v2, Li20;

    .line 23
    .line 24
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 25
    .line 26
    .line 27
    move-result-object v1

    .line 28
    const-string v3, "modelInfo"

    .line 29
    .line 30
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 31
    .line 32
    .line 33
    sput-object v2, Ld72;->b:Li20;

    .line 34
    .line 35
    sget-object v1, Lyt1;->zza:Lyt1;

    .line 36
    .line 37
    new-instance v2, Llt1;

    .line 38
    .line 39
    const/4 v3, 0x2

    .line 40
    invoke-direct {v2, v3, v1}, Llt1;-><init>(ILyt1;)V

    .line 41
    .line 42
    .line 43
    invoke-static {v0, v2}, Lgp;->r(Ljava/lang/Class;Llt1;)Ljava/util/HashMap;

    .line 44
    .line 45
    .line 46
    move-result-object v1

    .line 47
    new-instance v2, Li20;

    .line 48
    .line 49
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    const-string v3, "initialDownloadConditions"

    .line 54
    .line 55
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 56
    .line 57
    .line 58
    sput-object v2, Ld72;->c:Li20;

    .line 59
    .line 60
    sget-object v1, Lyt1;->zza:Lyt1;

    .line 61
    .line 62
    new-instance v2, Llt1;

    .line 63
    .line 64
    const/4 v3, 0x3

    .line 65
    invoke-direct {v2, v3, v1}, Llt1;-><init>(ILyt1;)V

    .line 66
    .line 67
    .line 68
    invoke-static {v0, v2}, Lgp;->r(Ljava/lang/Class;Llt1;)Ljava/util/HashMap;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    new-instance v2, Li20;

    .line 73
    .line 74
    invoke-static {v1}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 75
    .line 76
    .line 77
    move-result-object v1

    .line 78
    const-string v3, "updateDownloadConditions"

    .line 79
    .line 80
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 81
    .line 82
    .line 83
    sput-object v2, Ld72;->d:Li20;

    .line 84
    .line 85
    sget-object v1, Lyt1;->zza:Lyt1;

    .line 86
    .line 87
    new-instance v2, Llt1;

    .line 88
    .line 89
    const/4 v3, 0x4

    .line 90
    invoke-direct {v2, v3, v1}, Llt1;-><init>(ILyt1;)V

    .line 91
    .line 92
    .line 93
    invoke-static {v0, v2}, Lgp;->r(Ljava/lang/Class;Llt1;)Ljava/util/HashMap;

    .line 94
    .line 95
    .line 96
    move-result-object v0

    .line 97
    new-instance v1, Li20;

    .line 98
    .line 99
    invoke-static {v0}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 100
    .line 101
    .line 102
    move-result-object v0

    .line 103
    const-string v2, "isModelUpdateEnabled"

    .line 104
    .line 105
    invoke-direct {v1, v2, v0}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 106
    .line 107
    .line 108
    sput-object v1, Ld72;->e:Li20;

    .line 109
    .line 110
    return-void
.end method


# virtual methods
.method public final encode(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    .line 1
    check-cast p1, Loj2;

    .line 2
    .line 3
    check-cast p2, Ljt0;

    .line 4
    .line 5
    sget-object p0, Ld72;->b:Li20;

    .line 6
    .line 7
    iget-object p1, p1, Loj2;->a:Lmj2;

    .line 8
    .line 9
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 10
    .line 11
    .line 12
    sget-object p0, Ld72;->c:Li20;

    .line 13
    .line 14
    const/4 p1, 0x0

    .line 15
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 16
    .line 17
    .line 18
    sget-object p0, Ld72;->d:Li20;

    .line 19
    .line 20
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 21
    .line 22
    .line 23
    sget-object p0, Ld72;->e:Li20;

    .line 24
    .line 25
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 26
    .line 27
    .line 28
    return-void
.end method
