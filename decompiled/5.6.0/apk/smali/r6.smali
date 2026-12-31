.class public final Lr6;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lit0;


# static fields
.field public static final a:Lr6;

.field public static final b:Li20;

.field public static final c:Li20;

.field public static final d:Li20;

.field public static final e:Li20;

.field public static final f:Li20;

.field public static final g:Li20;

.field public static final h:Li20;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lr6;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lr6;->a:Lr6;

    .line 7
    .line 8
    const-string v0, "eventTimeMs"

    .line 9
    .line 10
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    sput-object v0, Lr6;->b:Li20;

    .line 15
    .line 16
    const-string v0, "eventCode"

    .line 17
    .line 18
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    sput-object v0, Lr6;->c:Li20;

    .line 23
    .line 24
    const-string v0, "eventUptimeMs"

    .line 25
    .line 26
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    sput-object v0, Lr6;->d:Li20;

    .line 31
    .line 32
    const-string v0, "sourceExtension"

    .line 33
    .line 34
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    sput-object v0, Lr6;->e:Li20;

    .line 39
    .line 40
    const-string v0, "sourceExtensionJsonProto3"

    .line 41
    .line 42
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    sput-object v0, Lr6;->f:Li20;

    .line 47
    .line 48
    const-string v0, "timezoneOffsetSeconds"

    .line 49
    .line 50
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    sput-object v0, Lr6;->g:Li20;

    .line 55
    .line 56
    const-string v0, "networkConnectionInfo"

    .line 57
    .line 58
    invoke-static {v0}, Li20;->c(Ljava/lang/String;)Li20;

    .line 59
    .line 60
    .line 61
    move-result-object v0

    .line 62
    sput-object v0, Lr6;->h:Li20;

    .line 63
    .line 64
    return-void
.end method


# virtual methods
.method public final encode(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 2

    .line 1
    check-cast p1, Ldo0;

    .line 2
    .line 3
    check-cast p2, Ljt0;

    .line 4
    .line 5
    move-object p0, p1

    .line 6
    check-cast p0, Lu7;

    .line 7
    .line 8
    iget-wide v0, p0, Lu7;->a:J

    .line 9
    .line 10
    sget-object p0, Lr6;->b:Li20;

    .line 11
    .line 12
    invoke-interface {p2, p0, v0, v1}, Ljt0;->add(Li20;J)Ljt0;

    .line 13
    .line 14
    .line 15
    check-cast p1, Lu7;

    .line 16
    .line 17
    iget-object p0, p1, Lu7;->b:Ljava/lang/Integer;

    .line 18
    .line 19
    sget-object v0, Lr6;->c:Li20;

    .line 20
    .line 21
    invoke-interface {p2, v0, p0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 22
    .line 23
    .line 24
    sget-object p0, Lr6;->d:Li20;

    .line 25
    .line 26
    iget-wide v0, p1, Lu7;->c:J

    .line 27
    .line 28
    invoke-interface {p2, p0, v0, v1}, Ljt0;->add(Li20;J)Ljt0;

    .line 29
    .line 30
    .line 31
    sget-object p0, Lr6;->e:Li20;

    .line 32
    .line 33
    iget-object v0, p1, Lu7;->d:[B

    .line 34
    .line 35
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 36
    .line 37
    .line 38
    sget-object p0, Lr6;->f:Li20;

    .line 39
    .line 40
    iget-object v0, p1, Lu7;->e:Ljava/lang/String;

    .line 41
    .line 42
    invoke-interface {p2, p0, v0}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 43
    .line 44
    .line 45
    sget-object p0, Lr6;->g:Li20;

    .line 46
    .line 47
    iget-wide v0, p1, Lu7;->f:J

    .line 48
    .line 49
    invoke-interface {p2, p0, v0, v1}, Ljt0;->add(Li20;J)Ljt0;

    .line 50
    .line 51
    .line 52
    sget-object p0, Lr6;->h:Li20;

    .line 53
    .line 54
    iget-object p1, p1, Lu7;->g:Lrs0;

    .line 55
    .line 56
    invoke-interface {p2, p0, p1}, Ljt0;->add(Li20;Ljava/lang/Object;)Ljt0;

    .line 57
    .line 58
    .line 59
    return-void
.end method
