.class public final Lw31;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Ljava/lang/ClassLoader;

.field public final b:Lso;

.field public final c:Lso;


# direct methods
.method public constructor <init>(Ljava/lang/ClassLoader;Lso;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lw31;->a:Ljava/lang/ClassLoader;

    .line 5
    .line 6
    iput-object p2, p0, Lw31;->b:Lso;

    .line 7
    .line 8
    new-instance p2, Lso;

    .line 9
    .line 10
    invoke-direct {p2, p1}, Lso;-><init>(Ljava/lang/ClassLoader;)V

    .line 11
    .line 12
    .line 13
    iput-object p2, p0, Lw31;->c:Lso;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final a()Landroidx/window/extensions/layout/WindowLayoutComponent;
    .locals 5

    .line 1
    iget-object v0, p0, Lw31;->c:Lso;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :try_start_0
    iget-object v2, v0, Lso;->a:Ljava/lang/ClassLoader;

    .line 5
    .line 6
    const-string v3, "androidx.window.extensions.WindowExtensionsProvider"

    .line 7
    .line 8
    invoke-virtual {v2, v3}, Ljava/lang/ClassLoader;->loadClass(Ljava/lang/String;)Ljava/lang/Class;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_0} :catch_0

    .line 13
    .line 14
    .line 15
    new-instance v2, Lu31;

    .line 16
    .line 17
    invoke-direct {v2, v1, v0}, Lu31;-><init>(ILjava/lang/Object;)V

    .line 18
    .line 19
    .line 20
    const-string v0, "WindowExtensionsProvider#getWindowExtensions is not valid"

    .line 21
    .line 22
    invoke-static {v0, v2}, Ltg2;->a(Ljava/lang/String;Lj90;)Z

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    new-instance v0, Lv31;

    .line 29
    .line 30
    const/4 v2, 0x3

    .line 31
    invoke-direct {v0, p0, v2}, Lv31;-><init>(Lw31;I)V

    .line 32
    .line 33
    .line 34
    const-string v2, "WindowExtensions#getWindowLayoutComponent is not valid"

    .line 35
    .line 36
    invoke-static {v2, v0}, Ltg2;->a(Ljava/lang/String;Lj90;)Z

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-eqz v0, :cond_1

    .line 41
    .line 42
    new-instance v0, Lv31;

    .line 43
    .line 44
    invoke-direct {v0, p0, v1}, Lv31;-><init>(Lw31;I)V

    .line 45
    .line 46
    .line 47
    const-string v2, "FoldingFeature class is not valid"

    .line 48
    .line 49
    invoke-static {v2, v0}, Ltg2;->a(Ljava/lang/String;Lj90;)Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_1

    .line 54
    .line 55
    invoke-static {}, Lq10;->a()I

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    const/4 v2, 0x1

    .line 60
    if-ne v0, v2, :cond_0

    .line 61
    .line 62
    invoke-virtual {p0}, Lw31;->b()Z

    .line 63
    .line 64
    .line 65
    move-result v1

    .line 66
    goto :goto_0

    .line 67
    :cond_0
    const/4 v3, 0x2

    .line 68
    if-gt v3, v0, :cond_1

    .line 69
    .line 70
    const v4, 0x7fffffff

    .line 71
    .line 72
    .line 73
    if-gt v0, v4, :cond_1

    .line 74
    .line 75
    invoke-virtual {p0}, Lw31;->b()Z

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-eqz v0, :cond_1

    .line 80
    .line 81
    new-instance v0, Ljava/lang/StringBuilder;

    .line 82
    .line 83
    const-string v4, "WindowLayoutComponent#addWindowLayoutInfoListener("

    .line 84
    .line 85
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 86
    .line 87
    .line 88
    const-class v4, Landroid/content/Context;

    .line 89
    .line 90
    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 95
    .line 96
    .line 97
    const-string v4, ", androidx.window.extensions.core.util.function.Consumer) is not valid"

    .line 98
    .line 99
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 100
    .line 101
    .line 102
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    new-instance v4, Lv31;

    .line 107
    .line 108
    invoke-direct {v4, p0, v3}, Lv31;-><init>(Lw31;I)V

    .line 109
    .line 110
    .line 111
    invoke-static {v0, v4}, Ltg2;->a(Ljava/lang/String;Lj90;)Z

    .line 112
    .line 113
    .line 114
    move-result p0

    .line 115
    if-eqz p0, :cond_1

    .line 116
    .line 117
    move v1, v2

    .line 118
    :catch_0
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 119
    if-eqz v1, :cond_2

    .line 120
    .line 121
    :try_start_1
    invoke-static {}, Landroidx/window/extensions/WindowExtensionsProvider;->getWindowExtensions()Landroidx/window/extensions/WindowExtensions;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    invoke-interface {v0}, Landroidx/window/extensions/WindowExtensions;->getWindowLayoutComponent()Landroidx/window/extensions/layout/WindowLayoutComponent;

    .line 126
    .line 127
    .line 128
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_1 .. :try_end_1} :catch_1

    .line 129
    :catch_1
    :cond_2
    return-object p0
.end method

.method public final b()Z
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "WindowLayoutComponent#addWindowLayoutInfoListener("

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-class v1, Landroid/app/Activity;

    .line 9
    .line 10
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 15
    .line 16
    .line 17
    const-string v1, ", java.util.function.Consumer) is not valid"

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 20
    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    new-instance v1, Lv31;

    .line 27
    .line 28
    const/4 v2, 0x1

    .line 29
    invoke-direct {v1, p0, v2}, Lv31;-><init>(Lw31;I)V

    .line 30
    .line 31
    .line 32
    invoke-static {v0, v1}, Ltg2;->a(Ljava/lang/String;Lj90;)Z

    .line 33
    .line 34
    .line 35
    move-result p0

    .line 36
    return p0
.end method
