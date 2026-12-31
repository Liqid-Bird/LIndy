.class public final Lw32;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lit0;


# static fields
.field public static final a:Lw32;

.field public static final b:Li20;

.field public static final c:Li20;

.field public static final d:Li20;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    new-instance v0, Lw32;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lw32;->a:Lw32;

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
    const-string v3, "modelType"

    .line 29
    .line 30
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 31
    .line 32
    .line 33
    sput-object v2, Lw32;->b:Li20;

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
    const-string v3, "isSuccessful"

    .line 54
    .line 55
    invoke-direct {v2, v3, v1}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 56
    .line 57
    .line 58
    sput-object v2, Lw32;->c:Li20;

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
    move-result-object v0

    .line 72
    new-instance v1, Li20;

    .line 73
    .line 74
    invoke-static {v0}, Lgp;->s(Ljava/util/HashMap;)Ljava/util/Map;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    const-string v2, "modelName"

    .line 79
    .line 80
    invoke-direct {v1, v2, v0}, Li20;-><init>(Ljava/lang/String;Ljava/util/Map;)V

    .line 81
    .line 82
    .line 83
    sput-object v1, Lw32;->d:Li20;

    .line 84
    .line 85
    return-void
.end method


# virtual methods
.method public final encode(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1

    .line 1
    check-cast p1, Leh2;

    .line 2
    .line 3
    check-cast p2, Ljt0;

    .line 4
    .line 5
    sget-object p0, Lw32;->b:Li20;

    .line 6
    .line 7
    iget-object v0, p1, Leh2;->a:Lkj2;

    .line 8
    .line 9
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 10
    .line 11
    .line 12
    sget-object p0, Lw32;->c:Li20;

    .line 13
    .line 14
    iget-object p1, p1, Leh2;->b:Ljava/lang/Boolean;

    .line 15
    .line 16
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 17
    .line 18
    .line 19
    sget-object p0, Lw32;->d:Li20;

    .line 20
    .line 21
    const/4 p1, 0x0

    .line 22
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 23
    .line 24
    .line 25
    return-void
.end method
