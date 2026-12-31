.class public final Lbx0;
.super Lab0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field private static final DEFAULT_INSTANCE:Lbx0;

.field private static volatile PARSER:Ldv0; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldv0;"
        }
    .end annotation
.end field

.field public static final STRINGS_FIELD_NUMBER:I = 0x1


# instance fields
.field private strings_:Lqh0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lqh0;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lbx0;

    .line 2
    .line 3
    invoke-direct {v0}, Lbx0;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lbx0;->DEFAULT_INSTANCE:Lbx0;

    .line 7
    .line 8
    const-class v1, Lbx0;

    .line 9
    .line 10
    invoke-static {v1, v0}, Lab0;->j(Ljava/lang/Class;Lab0;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Lab0;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Ljy0;->Y:Ljy0;

    .line 5
    .line 6
    iput-object v0, p0, Lbx0;->strings_:Lqh0;

    .line 7
    .line 8
    return-void
.end method

.method public static m()Lbx0;
    .locals 1

    .line 1
    sget-object v0, Lbx0;->DEFAULT_INSTANCE:Lbx0;

    .line 2
    .line 3
    return-object v0
.end method

.method public static o()Lax0;
    .locals 2

    .line 1
    sget-object v0, Lbx0;->DEFAULT_INSTANCE:Lbx0;

    .line 2
    .line 3
    sget-object v1, Lza0;->NEW_BUILDER:Lza0;

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Lbx0;->c(Lza0;)Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    check-cast v0, Lxa0;

    .line 10
    .line 11
    check-cast v0, Lax0;

    .line 12
    .line 13
    return-object v0
.end method


# virtual methods
.method public final c(Lza0;)Ljava/lang/Object;
    .locals 2

    .line 1
    sget-object p0, Lww0;->a:[I

    .line 2
    .line 3
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    aget p0, p0, p1

    .line 8
    .line 9
    const/4 p1, 0x0

    .line 10
    packed-switch p0, :pswitch_data_0

    .line 11
    .line 12
    .line 13
    invoke-static {}, Lb5;->u()V

    .line 14
    .line 15
    .line 16
    :pswitch_0
    return-object p1

    .line 17
    :pswitch_1
    const/4 p0, 0x1

    .line 18
    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    return-object p0

    .line 23
    :pswitch_2
    sget-object p0, Lbx0;->PARSER:Ldv0;

    .line 24
    .line 25
    if-nez p0, :cond_1

    .line 26
    .line 27
    const-class p1, Lbx0;

    .line 28
    .line 29
    monitor-enter p1

    .line 30
    :try_start_0
    sget-object p0, Lbx0;->PARSER:Ldv0;

    .line 31
    .line 32
    if-nez p0, :cond_0

    .line 33
    .line 34
    new-instance p0, Lya0;

    .line 35
    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    .line 38
    .line 39
    sput-object p0, Lbx0;->PARSER:Ldv0;

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :catchall_0
    move-exception p0

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    :goto_0
    monitor-exit p1

    .line 45
    return-object p0

    .line 46
    :goto_1
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 47
    throw p0

    .line 48
    :cond_1
    return-object p0

    .line 49
    :pswitch_3
    sget-object p0, Lbx0;->DEFAULT_INSTANCE:Lbx0;

    .line 50
    .line 51
    return-object p0

    .line 52
    :pswitch_4
    const-string p0, "strings_"

    .line 53
    .line 54
    filled-new-array {p0}, [Ljava/lang/Object;

    .line 55
    .line 56
    .line 57
    move-result-object p0

    .line 58
    const-string p1, "\u0001\u0001\u0000\u0000\u0001\u0001\u0001\u0000\u0001\u0000\u0001\u001a"

    .line 59
    .line 60
    sget-object v0, Lbx0;->DEFAULT_INSTANCE:Lbx0;

    .line 61
    .line 62
    new-instance v1, La01;

    .line 63
    .line 64
    invoke-direct {v1, v0, p1, p0}, La01;-><init>(Lab0;Ljava/lang/String;[Ljava/lang/Object;)V

    .line 65
    .line 66
    .line 67
    return-object v1

    .line 68
    :pswitch_5
    new-instance p0, Lax0;

    .line 69
    .line 70
    sget-object p1, Lbx0;->DEFAULT_INSTANCE:Lbx0;

    .line 71
    .line 72
    invoke-direct {p0, p1}, Lxa0;-><init>(Lab0;)V

    .line 73
    .line 74
    .line 75
    return-object p0

    .line 76
    :pswitch_6
    new-instance p0, Lbx0;

    .line 77
    .line 78
    invoke-direct {p0}, Lbx0;-><init>()V

    .line 79
    .line 80
    .line 81
    return-object p0

    .line 82
    nop

    .line 83
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final l(Ljava/util/Set;)V
    .locals 3

    .line 1
    iget-object v0, p0, Lbx0;->strings_:Lqh0;

    .line 2
    .line 3
    move-object v1, v0

    .line 4
    check-cast v1, Ljy0;

    .line 5
    .line 6
    iget-boolean v1, v1, Ljy0;->V:Z

    .line 7
    .line 8
    if-nez v1, :cond_1

    .line 9
    .line 10
    check-cast v0, Ljy0;

    .line 11
    .line 12
    iget v1, v0, Ljy0;->X:I

    .line 13
    .line 14
    if-nez v1, :cond_0

    .line 15
    .line 16
    const/16 v1, 0xa

    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_0
    mul-int/lit8 v1, v1, 0x2

    .line 20
    .line 21
    :goto_0
    invoke-virtual {v0, v1}, Ljy0;->c(I)Ljy0;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    iput-object v0, p0, Lbx0;->strings_:Lqh0;

    .line 26
    .line 27
    :cond_1
    sget-object p0, Lrh0;->a:Ljava/nio/charset/Charset;

    .line 28
    .line 29
    instance-of p0, v0, Ljava/util/ArrayList;

    .line 30
    .line 31
    if-eqz p0, :cond_2

    .line 32
    .line 33
    move-object p0, v0

    .line 34
    check-cast p0, Ljava/util/ArrayList;

    .line 35
    .line 36
    move-object v1, v0

    .line 37
    check-cast v1, Ljy0;

    .line 38
    .line 39
    iget v1, v1, Ljy0;->X:I

    .line 40
    .line 41
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    add-int/2addr v2, v1

    .line 46
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 47
    .line 48
    .line 49
    :cond_2
    check-cast v0, Ljy0;

    .line 50
    .line 51
    iget p0, v0, Ljy0;->X:I

    .line 52
    .line 53
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-eqz v1, :cond_5

    .line 62
    .line 63
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v1

    .line 67
    if-nez v1, :cond_4

    .line 68
    .line 69
    new-instance p1, Ljava/lang/StringBuilder;

    .line 70
    .line 71
    const-string v1, "Element at index "

    .line 72
    .line 73
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    iget v1, v0, Ljy0;->X:I

    .line 77
    .line 78
    sub-int/2addr v1, p0

    .line 79
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 80
    .line 81
    .line 82
    const-string v1, " is null."

    .line 83
    .line 84
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object p1

    .line 91
    iget v1, v0, Ljy0;->X:I

    .line 92
    .line 93
    add-int/lit8 v1, v1, -0x1

    .line 94
    .line 95
    :goto_2
    if-lt v1, p0, :cond_3

    .line 96
    .line 97
    invoke-virtual {v0, v1}, Ljy0;->remove(I)Ljava/lang/Object;

    .line 98
    .line 99
    .line 100
    add-int/lit8 v1, v1, -0x1

    .line 101
    .line 102
    goto :goto_2

    .line 103
    :cond_3
    invoke-static {p1}, Lox0;->e(Ljava/lang/String;)V

    .line 104
    .line 105
    .line 106
    return-void

    .line 107
    :cond_4
    invoke-virtual {v0, v1}, Ljy0;->add(Ljava/lang/Object;)Z

    .line 108
    .line 109
    .line 110
    goto :goto_1

    .line 111
    :cond_5
    return-void
.end method

.method public final n()Lqh0;
    .locals 0

    .line 1
    iget-object p0, p0, Lbx0;->strings_:Lqh0;

    .line 2
    .line 3
    return-object p0
.end method
