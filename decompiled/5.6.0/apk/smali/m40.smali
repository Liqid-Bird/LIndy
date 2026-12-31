.class public abstract Lm40;
.super Landroid/app/Activity;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lyl0;


# static fields
.field public static final Z:I


# instance fields
.field public V:Z

.field public W:Lp40;

.field public final X:Lam0;

.field public final Y:Landroid/window/OnBackInvokedCallback;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    invoke-static {}, Landroid/view/View;->generateViewId()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    sput v0, Lm40;->Z:I

    .line 6
    .line 7
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lm40;->V:Z

    .line 6
    .line 7
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 8
    .line 9
    const/16 v1, 0x21

    .line 10
    .line 11
    if-ge v0, v1, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/16 v1, 0x22

    .line 16
    .line 17
    if-lt v0, v1, :cond_1

    .line 18
    .line 19
    new-instance v0, Ll40;

    .line 20
    .line 21
    const/4 v1, 0x0

    .line 22
    invoke-direct {v0, v1, p0}, Ll40;-><init>(ILjava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    new-instance v0, Lk40;

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    invoke-direct {v0, v1, p0}, Lk40;-><init>(ILjava/lang/Object;)V

    .line 30
    .line 31
    .line 32
    :goto_0
    iput-object v0, p0, Lm40;->Y:Landroid/window/OnBackInvokedCallback;

    .line 33
    .line 34
    new-instance v0, Lam0;

    .line 35
    .line 36
    invoke-direct {v0, p0}, Lam0;-><init>(Lyl0;)V

    .line 37
    .line 38
    .line 39
    iput-object v0, p0, Lm40;->X:Lam0;

    .line 40
    .line 41
    return-void
.end method


# virtual methods
.method public final c()Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    .line 6
    .line 7
    and-int/lit8 v0, v0, 0x2

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v1, "android.intent.action.RUN"

    .line 20
    .line 21
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-eqz v0, :cond_0

    .line 26
    .line 27
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    invoke-virtual {p0}, Landroid/content/Intent;->getDataString()Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p0

    .line 35
    if-eqz p0, :cond_0

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_0
    const/4 p0, 0x0

    .line 39
    return-object p0
.end method

.method public final d()Lq40;
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "background_mode"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    invoke-virtual {p0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-static {p0}, Lq40;->valueOf(Ljava/lang/String;)Lq40;

    .line 22
    .line 23
    .line 24
    move-result-object p0

    .line 25
    return-object p0

    .line 26
    :cond_0
    sget-object p0, Lq40;->opaque:Lq40;

    .line 27
    .line 28
    return-object p0
.end method

.method public final e()Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "cached_engine_id"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-static {p0, v1}, Lpe2;->b(Lm40;Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    return-object p0
.end method

.method public final f()Ljava/util/List;
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "dart_entrypoint_args"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v0, :cond_2

    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    if-eqz v0, :cond_1

    .line 19
    .line 20
    invoke-static {p0}, Lpe2;->a(Landroid/app/Activity;)Z

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    if-nez p0, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getSerializableExtra(Ljava/lang/String;)Ljava/io/Serializable;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    :cond_1
    :goto_0
    check-cast v2, Ljava/util/List;

    .line 32
    .line 33
    :cond_2
    return-object v2
.end method

.method public final g()Lam0;
    .locals 0

    .line 1
    iget-object p0, p0, Lm40;->X:Lam0;

    .line 2
    .line 3
    return-object p0
.end method

.method public final h()Ljava/lang/String;
    .locals 1

    .line 1
    const-string v0, "dart_entrypoint"

    .line 2
    .line 3
    invoke-static {p0, v0}, Lpe2;->b(Lm40;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    return-object v0

    .line 10
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lm40;->j()Landroid/os/Bundle;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    if-eqz p0, :cond_1

    .line 15
    .line 16
    const-string v0, "io.flutter.Entrypoint"

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    goto :goto_0

    .line 23
    :cond_1
    const/4 p0, 0x0

    .line 24
    :goto_0
    if-eqz p0, :cond_2

    .line 25
    .line 26
    return-object p0

    .line 27
    :catch_0
    :cond_2
    const-string p0, "main"

    .line 28
    .line 29
    return-object p0
.end method

.method public final i()Ljava/lang/String;
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "route"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    invoke-static {p0, v1}, Lpe2;->b(Lm40;Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    return-object v0

    .line 20
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lm40;->j()Landroid/os/Bundle;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    invoke-static {p0, v0}, Lr40;->a(Lm40;Landroid/os/Bundle;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p0
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    return-object p0

    .line 29
    :catch_0
    const/4 v0, 0x0

    .line 30
    invoke-static {p0, v0}, Lr40;->a(Lm40;Landroid/os/Bundle;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method

.method public final j()Landroid/os/Bundle;
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {p0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    const/16 v1, 0x80

    .line 10
    .line 11
    invoke-virtual {v0, p0, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    iget-object p0, p0, Landroid/content/pm/ActivityInfo;->metaData:Landroid/os/Bundle;

    .line 18
    .line 19
    return-object p0

    .line 20
    :cond_0
    const/4 p0, 0x0

    .line 21
    return-object p0
.end method

.method public final k(Z)V
    .locals 2

    .line 1
    const/16 v0, 0x21

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    iget-boolean v1, p0, Lm40;->V:Z

    .line 6
    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 10
    .line 11
    if-lt p1, v0, :cond_1

    .line 12
    .line 13
    invoke-static {p0}, Ll1;->j(Lm40;)Landroid/window/OnBackInvokedDispatcher;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    iget-object v0, p0, Lm40;->Y:Landroid/window/OnBackInvokedCallback;

    .line 18
    .line 19
    invoke-static {p1, v0}, Ll1;->u(Landroid/window/OnBackInvokedDispatcher;Landroid/window/OnBackInvokedCallback;)V

    .line 20
    .line 21
    .line 22
    const/4 p1, 0x1

    .line 23
    iput-boolean p1, p0, Lm40;->V:Z

    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    if-nez p1, :cond_1

    .line 27
    .line 28
    iget-boolean p1, p0, Lm40;->V:Z

    .line 29
    .line 30
    if-eqz p1, :cond_1

    .line 31
    .line 32
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 33
    .line 34
    if-lt p1, v0, :cond_1

    .line 35
    .line 36
    invoke-static {p0}, Ll1;->j(Lm40;)Landroid/window/OnBackInvokedDispatcher;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    iget-object v0, p0, Lm40;->Y:Landroid/window/OnBackInvokedCallback;

    .line 41
    .line 42
    invoke-static {p1, v0}, Ll1;->A(Landroid/window/OnBackInvokedDispatcher;Landroid/window/OnBackInvokedCallback;)V

    .line 43
    .line 44
    .line 45
    const/4 p1, 0x0

    .line 46
    iput-boolean p1, p0, Lm40;->V:Z

    .line 47
    .line 48
    :cond_1
    return-void
.end method

.method public final l()Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const/4 v1, 0x0

    .line 6
    const-string v2, "destroy_engine_with_activity"

    .line 7
    .line 8
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    invoke-virtual {p0}, Lm40;->e()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    if-nez v1, :cond_1

    .line 17
    .line 18
    iget-object v1, p0, Lm40;->W:Lp40;

    .line 19
    .line 20
    iget-boolean v1, v1, Lp40;->g:Z

    .line 21
    .line 22
    if-eqz v1, :cond_0

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    const/4 v0, 0x1

    .line 30
    invoke-virtual {p0, v2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 31
    .line 32
    .line 33
    move-result p0

    .line 34
    return p0

    .line 35
    :cond_1
    :goto_0
    return v0
.end method

.method public final m()Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "enable_state_restoration"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/4 v2, 0x0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    invoke-virtual {p0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    return p0

    .line 23
    :cond_0
    invoke-virtual {p0}, Lm40;->e()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    if-eqz p0, :cond_1

    .line 28
    .line 29
    return v2

    .line 30
    :cond_1
    const/4 p0, 0x1

    .line 31
    return p0
.end method

.method public final n(Ljava/lang/String;)Z
    .locals 5

    .line 1
    iget-object v0, p0, Lm40;->W:Lp40;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const-string v2, " "

    .line 5
    .line 6
    const-string v3, "FlutterActivity "

    .line 7
    .line 8
    const-string v4, "FlutterActivity"

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    new-instance v0, Ljava/lang/StringBuilder;

    .line 13
    .line 14
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 18
    .line 19
    .line 20
    move-result p0

    .line 21
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string p0, " called after release."

    .line 31
    .line 32
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 40
    .line 41
    .line 42
    return v1

    .line 43
    :cond_0
    iget-boolean v0, v0, Lp40;->j:Z

    .line 44
    .line 45
    if-nez v0, :cond_1

    .line 46
    .line 47
    new-instance v0, Ljava/lang/StringBuilder;

    .line 48
    .line 49
    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    .line 53
    .line 54
    .line 55
    move-result p0

    .line 56
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 57
    .line 58
    .line 59
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    const-string p0, " called after detach."

    .line 66
    .line 67
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    invoke-static {v4, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    return v1

    .line 78
    :cond_1
    const/4 p0, 0x1

    .line 79
    return p0
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 1
    const-string v0, "onActivityResult"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_5

    .line 8
    .line 9
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 10
    .line 11
    invoke-virtual {p0}, Lp40;->c()V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 15
    .line 16
    if-eqz v0, :cond_4

    .line 17
    .line 18
    invoke-static {p3}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 22
    .line 23
    iget-object p0, p0, Lv40;->d:Ljw;

    .line 24
    .line 25
    invoke-virtual {p0}, Ljw;->f()Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_3

    .line 30
    .line 31
    const-string v0, "FlutterEngineConnectionRegistry#onActivityResult"

    .line 32
    .line 33
    invoke-static {v0}, Lhh1;->b(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    :try_start_0
    iget-object p0, p0, Ljw;->h:Ljava/lang/Object;

    .line 37
    .line 38
    check-cast p0, Lx40;

    .line 39
    .line 40
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    new-instance v0, Ljava/util/HashSet;

    .line 44
    .line 45
    iget-object p0, p0, Lx40;->d:Ljava/util/HashSet;

    .line 46
    .line 47
    invoke-direct {v0, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 51
    .line 52
    .line 53
    move-result-object p0

    .line 54
    const/4 v0, 0x0

    .line 55
    :cond_0
    move v1, v0

    .line 56
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 57
    .line 58
    .line 59
    move-result v2

    .line 60
    if-eqz v2, :cond_2

    .line 61
    .line 62
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 63
    .line 64
    .line 65
    move-result-object v2

    .line 66
    check-cast v2, Low0;

    .line 67
    .line 68
    invoke-interface {v2, p1, p2, p3}, Low0;->a(IILandroid/content/Intent;)Z

    .line 69
    .line 70
    .line 71
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 72
    if-nez v2, :cond_1

    .line 73
    .line 74
    if-eqz v1, :cond_0

    .line 75
    .line 76
    :cond_1
    const/4 v1, 0x1

    .line 77
    goto :goto_0

    .line 78
    :catchall_0
    move-exception p0

    .line 79
    goto :goto_1

    .line 80
    :cond_2
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 81
    .line 82
    .line 83
    return-void

    .line 84
    :goto_1
    :try_start_1
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 85
    .line 86
    .line 87
    goto :goto_2

    .line 88
    :catchall_1
    move-exception p1

    .line 89
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 90
    .line 91
    .line 92
    :goto_2
    throw p0

    .line 93
    :cond_3
    const-string p0, "FlutterEngineCxnRegstry"

    .line 94
    .line 95
    const-string p1, "Attempted to notify ActivityAware plugins of onActivityResult, but no Activity was attached."

    .line 96
    .line 97
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 98
    .line 99
    .line 100
    return-void

    .line 101
    :cond_4
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 102
    .line 103
    const-string p1, "onActivityResult() invoked before FlutterFragment was attached to an Activity."

    .line 104
    .line 105
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 106
    .line 107
    .line 108
    :cond_5
    return-void
.end method

.method public final onBackPressed()V
    .locals 2

    .line 1
    const-string v0, "onBackPressed"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 10
    .line 11
    invoke-virtual {p0}, Lp40;->c()V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 15
    .line 16
    if-eqz p0, :cond_0

    .line 17
    .line 18
    iget-object p0, p0, Lv40;->i:Ld50;

    .line 19
    .line 20
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 21
    .line 22
    check-cast p0, Lx0;

    .line 23
    .line 24
    const-string v0, "popRoute"

    .line 25
    .line 26
    const/4 v1, 0x0

    .line 27
    invoke-virtual {p0, v0, v1, v1}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_0
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 32
    .line 33
    const-string v0, "Invoked onBackPressed() before FlutterFragment was attached to an Activity."

    .line 34
    .line 35
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 36
    .line 37
    .line 38
    :cond_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 14

    .line 1
    :try_start_0
    invoke-virtual {p0}, Lm40;->j()Landroid/os/Bundle;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const-string v1, "io.flutter.embedding.android.NormalTheme"

    .line 8
    .line 9
    const/4 v2, -0x1

    .line 10
    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;I)I

    .line 11
    .line 12
    .line 13
    move-result v0

    .line 14
    if-eq v0, v2, :cond_0

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Landroid/content/Context;->setTheme(I)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 17
    .line 18
    .line 19
    goto :goto_0

    .line 20
    :catch_0
    const-string v0, "FlutterActivity"

    .line 21
    .line 22
    const-string v1, "Could not read meta-data for FlutterActivity. Using the launch theme as normal theme."

    .line 23
    .line 24
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 28
    .line 29
    .line 30
    if-eqz p1, :cond_1

    .line 31
    .line 32
    const-string v0, "enableOnBackInvokedCallbackState"

    .line 33
    .line 34
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    invoke-virtual {p0, v0}, Lm40;->k(Z)V

    .line 39
    .line 40
    .line 41
    :cond_1
    new-instance v0, Lp40;

    .line 42
    .line 43
    invoke-direct {v0, p0}, Lp40;-><init>(Lm40;)V

    .line 44
    .line 45
    .line 46
    iput-object v0, p0, Lm40;->W:Lp40;

    .line 47
    .line 48
    invoke-virtual {v0}, Lp40;->c()V

    .line 49
    .line 50
    .line 51
    iget-object v1, v0, Lp40;->b:Lv40;

    .line 52
    .line 53
    const/4 v2, 0x0

    .line 54
    const/4 v3, 0x0

    .line 55
    const/4 v4, 0x1

    .line 56
    if-nez v1, :cond_c

    .line 57
    .line 58
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 59
    .line 60
    invoke-virtual {v1}, Lm40;->e()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v1

    .line 64
    if-eqz v1, :cond_4

    .line 65
    .line 66
    sget-object v5, Lw40;->b:Lw40;

    .line 67
    .line 68
    if-nez v5, :cond_2

    .line 69
    .line 70
    new-instance v5, Lw40;

    .line 71
    .line 72
    invoke-direct {v5, v2}, Lw40;-><init>(I)V

    .line 73
    .line 74
    .line 75
    sput-object v5, Lw40;->b:Lw40;

    .line 76
    .line 77
    :cond_2
    iget-object v5, v5, Lw40;->a:Ljava/util/HashMap;

    .line 78
    .line 79
    invoke-virtual {v5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    .line 81
    .line 82
    move-result-object v5

    .line 83
    check-cast v5, Lv40;

    .line 84
    .line 85
    iput-object v5, v0, Lp40;->b:Lv40;

    .line 86
    .line 87
    iput-boolean v4, v0, Lp40;->g:Z

    .line 88
    .line 89
    if-eqz v5, :cond_3

    .line 90
    .line 91
    goto/16 :goto_7

    .line 92
    .line 93
    :cond_3
    const-string p0, "The requested cached FlutterEngine did not exist in the FlutterEngineCache: \'"

    .line 94
    .line 95
    const-string p1, "\'"

    .line 96
    .line 97
    invoke-static {p0, v1, p1}, Lgp;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p0

    .line 101
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    return-void

    .line 105
    :cond_4
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 106
    .line 107
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 108
    .line 109
    .line 110
    iput-object v3, v0, Lp40;->b:Lv40;

    .line 111
    .line 112
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 113
    .line 114
    invoke-virtual {v1}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 115
    .line 116
    .line 117
    move-result-object v5

    .line 118
    const-string v6, "cached_engine_group_id"

    .line 119
    .line 120
    invoke-virtual {v5, v6}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 121
    .line 122
    .line 123
    move-result v5

    .line 124
    if-eqz v5, :cond_5

    .line 125
    .line 126
    invoke-static {v1, v6}, Lpe2;->b(Lm40;Ljava/lang/String;)Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    goto :goto_1

    .line 131
    :cond_5
    move-object v1, v3

    .line 132
    :goto_1
    if-eqz v1, :cond_9

    .line 133
    .line 134
    sget-object v5, Ld50;->X:Ld50;

    .line 135
    .line 136
    if-nez v5, :cond_7

    .line 137
    .line 138
    const-class v5, Ld50;

    .line 139
    .line 140
    monitor-enter v5

    .line 141
    :try_start_1
    sget-object v6, Ld50;->X:Ld50;

    .line 142
    .line 143
    if-nez v6, :cond_6

    .line 144
    .line 145
    new-instance v6, Ld50;

    .line 146
    .line 147
    invoke-direct {v6, v2}, Ld50;-><init>(I)V

    .line 148
    .line 149
    .line 150
    sput-object v6, Ld50;->X:Ld50;

    .line 151
    .line 152
    goto :goto_2

    .line 153
    :catchall_0
    move-exception v0

    .line 154
    move-object p0, v0

    .line 155
    goto :goto_3

    .line 156
    :cond_6
    :goto_2
    monitor-exit v5

    .line 157
    goto :goto_4

    .line 158
    :goto_3
    monitor-exit v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 159
    throw p0

    .line 160
    :cond_7
    :goto_4
    sget-object v5, Ld50;->X:Ld50;

    .line 161
    .line 162
    iget-object v5, v5, Ld50;->W:Ljava/lang/Object;

    .line 163
    .line 164
    check-cast v5, Ljava/util/HashMap;

    .line 165
    .line 166
    invoke-virtual {v5, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 167
    .line 168
    .line 169
    move-result-object v5

    .line 170
    check-cast v5, Lc50;

    .line 171
    .line 172
    if-eqz v5, :cond_8

    .line 173
    .line 174
    new-instance v1, Lb50;

    .line 175
    .line 176
    iget-object v6, v0, Lp40;->a:Lm40;

    .line 177
    .line 178
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 179
    .line 180
    .line 181
    invoke-direct {v1, v6}, Lb50;-><init>(Lm40;)V

    .line 182
    .line 183
    .line 184
    invoke-virtual {v0, v1}, Lp40;->a(Lb50;)V

    .line 185
    .line 186
    .line 187
    invoke-virtual {v5, v1}, Lc50;->a(Lb50;)Lv40;

    .line 188
    .line 189
    .line 190
    move-result-object v1

    .line 191
    iput-object v1, v0, Lp40;->b:Lv40;

    .line 192
    .line 193
    iput-boolean v2, v0, Lp40;->g:Z

    .line 194
    .line 195
    goto/16 :goto_7

    .line 196
    .line 197
    :cond_8
    const-string p0, "The requested cached FlutterEngineGroup did not exist in the FlutterEngineGroupCache: \'"

    .line 198
    .line 199
    const-string p1, "\'"

    .line 200
    .line 201
    invoke-static {p0, v1, p1}, Lgp;->l(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 202
    .line 203
    .line 204
    move-result-object p0

    .line 205
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 206
    .line 207
    .line 208
    return-void

    .line 209
    :cond_9
    new-instance v1, Lc50;

    .line 210
    .line 211
    iget-object v5, v0, Lp40;->a:Lm40;

    .line 212
    .line 213
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 214
    .line 215
    .line 216
    iget-object v6, v0, Lp40;->a:Lm40;

    .line 217
    .line 218
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 219
    .line 220
    .line 221
    const-string v7, "FlutterShellArgs is deprecated and will be removed in the next stable release. Migrate to getFlutterEngineFlags. See https://docs.flutter.dev/release/breaking-changes/restrict-android-engine-flags-release-mode for details."

    .line 222
    .line 223
    const-class v8, Lm40;

    .line 224
    .line 225
    :try_start_2
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 226
    .line 227
    .line 228
    move-result-object v9

    .line 229
    const-string v10, "getFlutterShellArgs"

    .line 230
    .line 231
    invoke-virtual {v9, v10, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 232
    .line 233
    .line 234
    move-result-object v9

    .line 235
    invoke-virtual {v9}, Ljava/lang/reflect/Method;->getDeclaringClass()Ljava/lang/Class;

    .line 236
    .line 237
    .line 238
    move-result-object v9

    .line 239
    if-eq v9, v8, :cond_b

    .line 240
    .line 241
    invoke-virtual {v9}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 242
    .line 243
    .line 244
    move-result-object v10

    .line 245
    const-string v11, "Mockito"

    .line 246
    .line 247
    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 248
    .line 249
    .line 250
    move-result v11

    .line 251
    if-nez v11, :cond_b

    .line 252
    .line 253
    const-string v11, "ByteBuddy"

    .line 254
    .line 255
    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 256
    .line 257
    .line 258
    move-result v11

    .line 259
    if-nez v11, :cond_b

    .line 260
    .line 261
    const-string v11, "$Proxy"

    .line 262
    .line 263
    invoke-virtual {v10, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 264
    .line 265
    .line 266
    move-result v10

    .line 267
    if-nez v10, :cond_b

    .line 268
    .line 269
    invoke-virtual {v9}, Ljava/lang/Class;->isSynthetic()Z

    .line 270
    .line 271
    .line 272
    move-result v9

    .line 273
    if-eqz v9, :cond_a

    .line 274
    .line 275
    goto :goto_5

    .line 276
    :cond_a
    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object v8

    .line 280
    invoke-static {v8, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/NoSuchMethodException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_1

    .line 281
    .line 282
    .line 283
    const-string v8, "FlutterActivity"

    .line 284
    .line 285
    invoke-static {v8, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 286
    .line 287
    .line 288
    invoke-virtual {v6}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 289
    .line 290
    .line 291
    move-result-object v6

    .line 292
    invoke-static {v6}, Led2;->a(Landroid/content/Intent;)V

    .line 293
    .line 294
    .line 295
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 296
    .line 297
    new-instance v7, Ljava/util/HashSet;

    .line 298
    .line 299
    invoke-direct {v7, v6}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 300
    .line 301
    .line 302
    invoke-virtual {v7}, Ljava/util/HashSet;->size()I

    .line 303
    .line 304
    .line 305
    move-result v6

    .line 306
    new-array v6, v6, [Ljava/lang/String;

    .line 307
    .line 308
    invoke-virtual {v7, v6}, Ljava/util/HashSet;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 309
    .line 310
    .line 311
    move-result-object v6

    .line 312
    check-cast v6, [Ljava/lang/String;

    .line 313
    .line 314
    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 315
    .line 316
    .line 317
    move-result-object v6

    .line 318
    goto :goto_6

    .line 319
    :catch_1
    :cond_b
    :goto_5
    invoke-virtual {v6}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 320
    .line 321
    .line 322
    move-result-object v6

    .line 323
    invoke-static {v6}, Led2;->a(Landroid/content/Intent;)V

    .line 324
    .line 325
    .line 326
    sget-object v6, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 327
    .line 328
    :goto_6
    new-array v7, v2, [Ljava/lang/String;

    .line 329
    .line 330
    invoke-interface {v6, v7}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 331
    .line 332
    .line 333
    move-result-object v6

    .line 334
    check-cast v6, [Ljava/lang/String;

    .line 335
    .line 336
    invoke-direct {v1, v5, v6}, Lc50;-><init>(Lm40;[Ljava/lang/String;)V

    .line 337
    .line 338
    .line 339
    new-instance v5, Lb50;

    .line 340
    .line 341
    iget-object v6, v0, Lp40;->a:Lm40;

    .line 342
    .line 343
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 344
    .line 345
    .line 346
    invoke-direct {v5, v6}, Lb50;-><init>(Lm40;)V

    .line 347
    .line 348
    .line 349
    iput-boolean v2, v5, Lb50;->e:Z

    .line 350
    .line 351
    iget-object v6, v0, Lp40;->a:Lm40;

    .line 352
    .line 353
    invoke-virtual {v6}, Lm40;->m()Z

    .line 354
    .line 355
    .line 356
    move-result v6

    .line 357
    iput-boolean v6, v5, Lb50;->f:Z

    .line 358
    .line 359
    invoke-virtual {v0, v5}, Lp40;->a(Lb50;)V

    .line 360
    .line 361
    .line 362
    invoke-virtual {v1, v5}, Lc50;->a(Lb50;)Lv40;

    .line 363
    .line 364
    .line 365
    move-result-object v1

    .line 366
    iput-object v1, v0, Lp40;->b:Lv40;

    .line 367
    .line 368
    iput-boolean v2, v0, Lp40;->g:Z

    .line 369
    .line 370
    :cond_c
    :goto_7
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 371
    .line 372
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 373
    .line 374
    .line 375
    iget-object v1, v0, Lp40;->b:Lv40;

    .line 376
    .line 377
    iget-object v1, v1, Lv40;->d:Ljw;

    .line 378
    .line 379
    iget-object v5, v0, Lp40;->a:Lm40;

    .line 380
    .line 381
    iget-object v5, v5, Lm40;->X:Lam0;

    .line 382
    .line 383
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 384
    .line 385
    .line 386
    const-string v6, "FlutterEngineConnectionRegistry#attachToActivity"

    .line 387
    .line 388
    invoke-static {v6}, Lhh1;->b(Ljava/lang/String;)V

    .line 389
    .line 390
    .line 391
    :try_start_3
    iget-object v6, v1, Ljw;->g:Ljava/lang/Object;

    .line 392
    .line 393
    check-cast v6, Lp40;

    .line 394
    .line 395
    if-eqz v6, :cond_d

    .line 396
    .line 397
    invoke-virtual {v6}, Lp40;->b()V

    .line 398
    .line 399
    .line 400
    :cond_d
    invoke-virtual {v1}, Ljw;->e()V

    .line 401
    .line 402
    .line 403
    iput-object v0, v1, Ljw;->g:Ljava/lang/Object;

    .line 404
    .line 405
    iget-object v6, v0, Lp40;->a:Lm40;

    .line 406
    .line 407
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 408
    .line 409
    .line 410
    invoke-virtual {v1, v6, v5}, Ljw;->b(Lm40;Lll0;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 411
    .line 412
    .line 413
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 414
    .line 415
    .line 416
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 417
    .line 418
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 419
    .line 420
    .line 421
    iget-object v5, v0, Lp40;->a:Lm40;

    .line 422
    .line 423
    iget-object v6, v0, Lp40;->b:Lv40;

    .line 424
    .line 425
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 426
    .line 427
    .line 428
    new-instance v7, Lbs0;

    .line 429
    .line 430
    iget-object v6, v6, Lv40;->l:Ldk0;

    .line 431
    .line 432
    invoke-direct {v7, v5, v6, v5}, Lbs0;-><init>(Lm40;Ldk0;Lm40;)V

    .line 433
    .line 434
    .line 435
    iput-object v7, v0, Lp40;->d:Lbs0;

    .line 436
    .line 437
    iget-object v5, v0, Lp40;->a:Lm40;

    .line 438
    .line 439
    iget-object v6, v0, Lp40;->b:Lv40;

    .line 440
    .line 441
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 442
    .line 443
    .line 444
    new-instance v5, Lat;

    .line 445
    .line 446
    sget v7, Lm40;->Z:I

    .line 447
    .line 448
    iget-object v6, v6, Lv40;->n:Lmr1;

    .line 449
    .line 450
    invoke-direct {v5, v7, v1, v6}, Lat;-><init>(ILm40;Lmr1;)V

    .line 451
    .line 452
    .line 453
    iput-object v5, v0, Lp40;->e:Lat;

    .line 454
    .line 455
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 456
    .line 457
    iget-object v5, v0, Lp40;->b:Lv40;

    .line 458
    .line 459
    check-cast v1, Lat/noah/mindy_glass/MainActivity;

    .line 460
    .line 461
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 462
    .line 463
    .line 464
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 465
    .line 466
    .line 467
    iget-object v6, v5, Lv40;->c:Llt;

    .line 468
    .line 469
    iget-object v8, v1, Lm40;->W:Lp40;

    .line 470
    .line 471
    iget-boolean v8, v8, Lp40;->g:Z

    .line 472
    .line 473
    if-eqz v8, :cond_e

    .line 474
    .line 475
    goto :goto_8

    .line 476
    :cond_e
    invoke-static {v5}, Lqd2;->a(Lv40;)V

    .line 477
    .line 478
    .line 479
    :goto_8
    new-instance v5, Lx0;

    .line 480
    .line 481
    iget-object v8, v6, Llt;->Z:Lv21;

    .line 482
    .line 483
    const-string v9, "lindy/widget"

    .line 484
    .line 485
    invoke-direct {v5, v8, v9}, Lx0;-><init>(Lu9;Ljava/lang/String;)V

    .line 486
    .line 487
    .line 488
    new-instance v8, Lep;

    .line 489
    .line 490
    const/16 v9, 0x16

    .line 491
    .line 492
    invoke-direct {v8, v9, v1}, Lep;-><init>(ILjava/lang/Object;)V

    .line 493
    .line 494
    .line 495
    invoke-virtual {v5, v8}, Lx0;->E(Lnq0;)V

    .line 496
    .line 497
    .line 498
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 499
    .line 500
    .line 501
    move-result-object v5

    .line 502
    new-instance v8, Lx0;

    .line 503
    .line 504
    iget-object v9, v6, Llt;->Z:Lv21;

    .line 505
    .line 506
    const-string v10, "lindy/native"

    .line 507
    .line 508
    invoke-direct {v8, v9, v10}, Lx0;-><init>(Lu9;Ljava/lang/String;)V

    .line 509
    .line 510
    .line 511
    new-instance v9, Lwj;

    .line 512
    .line 513
    const/4 v10, 0x4

    .line 514
    invoke-direct {v9, v10, v1, v5}, Lwj;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 515
    .line 516
    .line 517
    invoke-virtual {v8, v9}, Lx0;->E(Lnq0;)V

    .line 518
    .line 519
    .line 520
    sget-object v5, Lum0;->a:[B

    .line 521
    .line 522
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 523
    .line 524
    .line 525
    move-result-object v5

    .line 526
    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 527
    .line 528
    .line 529
    invoke-static {v5}, Lum0;->a(Landroid/content/Context;)V

    .line 530
    .line 531
    .line 532
    new-instance v5, Lo4;

    .line 533
    .line 534
    iget-object v6, v6, Llt;->Z:Lv21;

    .line 535
    .line 536
    const-string v8, "lindy/tilt"

    .line 537
    .line 538
    invoke-direct {v5, v6, v8}, Lo4;-><init>(Lu9;Ljava/lang/String;)V

    .line 539
    .line 540
    .line 541
    iget-object v1, v1, Lat/noah/mindy_glass/MainActivity;->b0:Lcf1;

    .line 542
    .line 543
    invoke-virtual {v1}, Lcf1;->getValue()Ljava/lang/Object;

    .line 544
    .line 545
    .line 546
    move-result-object v1

    .line 547
    check-cast v1, Lwm0;

    .line 548
    .line 549
    invoke-virtual {v5, v1}, Lo4;->x(Lh00;)V

    .line 550
    .line 551
    .line 552
    iput-boolean v4, v0, Lp40;->j:Z

    .line 553
    .line 554
    iget-object v0, p0, Lm40;->W:Lp40;

    .line 555
    .line 556
    invoke-virtual {v0}, Lp40;->c()V

    .line 557
    .line 558
    .line 559
    if-eqz p1, :cond_f

    .line 560
    .line 561
    const-string v1, "plugins"

    .line 562
    .line 563
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    .line 564
    .line 565
    .line 566
    const-string v1, "framework"

    .line 567
    .line 568
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getByteArray(Ljava/lang/String;)[B

    .line 569
    .line 570
    .line 571
    move-result-object p1

    .line 572
    goto :goto_9

    .line 573
    :cond_f
    move-object p1, v3

    .line 574
    :goto_9
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 575
    .line 576
    invoke-virtual {v1}, Lm40;->m()Z

    .line 577
    .line 578
    .line 579
    move-result v1

    .line 580
    if-eqz v1, :cond_12

    .line 581
    .line 582
    iget-object v1, v0, Lp40;->b:Lv40;

    .line 583
    .line 584
    iget-object v1, v1, Lv40;->k:Ld21;

    .line 585
    .line 586
    iput-boolean v4, v1, Ld21;->b:Z

    .line 587
    .line 588
    iget-object v5, v1, Ld21;->f:Ljava/lang/Object;

    .line 589
    .line 590
    check-cast v5, Lg60;

    .line 591
    .line 592
    if-eqz v5, :cond_10

    .line 593
    .line 594
    invoke-static {p1}, Ld21;->b([B)Ljava/util/HashMap;

    .line 595
    .line 596
    .line 597
    move-result-object v6

    .line 598
    invoke-virtual {v5, v6}, Lg60;->d(Ljava/lang/Object;)V

    .line 599
    .line 600
    .line 601
    iput-object v3, v1, Ld21;->f:Ljava/lang/Object;

    .line 602
    .line 603
    iput-object p1, v1, Ld21;->d:Ljava/lang/Object;

    .line 604
    .line 605
    goto :goto_a

    .line 606
    :cond_10
    iget-boolean v5, v1, Ld21;->c:Z

    .line 607
    .line 608
    if-eqz v5, :cond_11

    .line 609
    .line 610
    iget-object v5, v1, Ld21;->e:Ljava/lang/Object;

    .line 611
    .line 612
    check-cast v5, Lx0;

    .line 613
    .line 614
    const-string v6, "push"

    .line 615
    .line 616
    invoke-static {p1}, Ld21;->b([B)Ljava/util/HashMap;

    .line 617
    .line 618
    .line 619
    move-result-object v8

    .line 620
    new-instance v9, Lg60;

    .line 621
    .line 622
    const/4 v10, 0x2

    .line 623
    invoke-direct {v9, v10, v1, p1}, Lg60;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    .line 624
    .line 625
    .line 626
    invoke-virtual {v5, v6, v8, v9}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 627
    .line 628
    .line 629
    goto :goto_a

    .line 630
    :cond_11
    iput-object p1, v1, Ld21;->d:Ljava/lang/Object;

    .line 631
    .line 632
    :cond_12
    :goto_a
    iget-object p1, v0, Lp40;->a:Lm40;

    .line 633
    .line 634
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 635
    .line 636
    .line 637
    iget-object p1, v0, Lp40;->b:Lv40;

    .line 638
    .line 639
    iget-object p1, p1, Lv40;->d:Ljw;

    .line 640
    .line 641
    invoke-virtual {p1}, Ljw;->f()Z

    .line 642
    .line 643
    .line 644
    move-result v0

    .line 645
    if-eqz v0, :cond_15

    .line 646
    .line 647
    const-string v0, "FlutterEngineConnectionRegistry#onRestoreInstanceState"

    .line 648
    .line 649
    invoke-static {v0}, Lhh1;->b(Ljava/lang/String;)V

    .line 650
    .line 651
    .line 652
    :try_start_4
    iget-object p1, p1, Ljw;->h:Ljava/lang/Object;

    .line 653
    .line 654
    check-cast p1, Lx40;

    .line 655
    .line 656
    iget-object p1, p1, Lx40;->g:Ljava/util/HashSet;

    .line 657
    .line 658
    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 659
    .line 660
    .line 661
    move-result-object p1

    .line 662
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    .line 663
    .line 664
    .line 665
    move-result v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 666
    if-nez v0, :cond_13

    .line 667
    .line 668
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 669
    .line 670
    .line 671
    goto :goto_c

    .line 672
    :cond_13
    :try_start_5
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 673
    .line 674
    .line 675
    move-result-object p0

    .line 676
    if-nez p0, :cond_14

    .line 677
    .line 678
    throw v3

    .line 679
    :cond_14
    new-instance p0, Ljava/lang/ClassCastException;

    .line 680
    .line 681
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 682
    .line 683
    .line 684
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 685
    :catchall_1
    move-exception v0

    .line 686
    move-object p0, v0

    .line 687
    :try_start_6
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 688
    .line 689
    .line 690
    goto :goto_b

    .line 691
    :catchall_2
    move-exception v0

    .line 692
    move-object p1, v0

    .line 693
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 694
    .line 695
    .line 696
    :goto_b
    throw p0

    .line 697
    :cond_15
    const-string p1, "FlutterEngineCxnRegstry"

    .line 698
    .line 699
    const-string v0, "Attempted to notify ActivityAware plugins of onRestoreInstanceState, but no Activity was attached."

    .line 700
    .line 701
    invoke-static {p1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 702
    .line 703
    .line 704
    :goto_c
    iget-object p1, p0, Lm40;->X:Lam0;

    .line 705
    .line 706
    sget-object v0, Ljl0;->ON_CREATE:Ljl0;

    .line 707
    .line 708
    invoke-virtual {p1, v0}, Lam0;->e(Ljl0;)V

    .line 709
    .line 710
    .line 711
    invoke-virtual {p0}, Lm40;->d()Lq40;

    .line 712
    .line 713
    .line 714
    move-result-object p1

    .line 715
    sget-object v0, Lq40;->transparent:Lq40;

    .line 716
    .line 717
    if-ne p1, v0, :cond_16

    .line 718
    .line 719
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 720
    .line 721
    .line 722
    move-result-object p1

    .line 723
    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    .line 724
    .line 725
    invoke-direct {v0, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    .line 726
    .line 727
    .line 728
    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 729
    .line 730
    .line 731
    :cond_16
    iget-object p1, p0, Lm40;->W:Lp40;

    .line 732
    .line 733
    invoke-virtual {p0}, Lm40;->d()Lq40;

    .line 734
    .line 735
    .line 736
    move-result-object v0

    .line 737
    sget-object v1, Lq40;->opaque:Lq40;

    .line 738
    .line 739
    if-ne v0, v1, :cond_17

    .line 740
    .line 741
    sget-object v0, Lx01;->surface:Lx01;

    .line 742
    .line 743
    goto :goto_d

    .line 744
    :cond_17
    sget-object v0, Lx01;->texture:Lx01;

    .line 745
    .line 746
    :goto_d
    sget-object v5, Lx01;->surface:Lx01;

    .line 747
    .line 748
    if-ne v0, v5, :cond_18

    .line 749
    .line 750
    move v0, v4

    .line 751
    goto :goto_e

    .line 752
    :cond_18
    move v0, v2

    .line 753
    :goto_e
    invoke-virtual {p1}, Lp40;->c()V

    .line 754
    .line 755
    .line 756
    iget-object v6, p1, Lp40;->a:Lm40;

    .line 757
    .line 758
    invoke-virtual {v6}, Lm40;->d()Lq40;

    .line 759
    .line 760
    .line 761
    move-result-object v6

    .line 762
    if-ne v6, v1, :cond_19

    .line 763
    .line 764
    move-object v6, v5

    .line 765
    goto :goto_f

    .line 766
    :cond_19
    sget-object v6, Lx01;->texture:Lx01;

    .line 767
    .line 768
    :goto_f
    if-ne v6, v5, :cond_1c

    .line 769
    .line 770
    new-instance v5, Lj60;

    .line 771
    .line 772
    iget-object v6, p1, Lp40;->a:Lm40;

    .line 773
    .line 774
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 775
    .line 776
    .line 777
    iget-object v8, p1, Lp40;->a:Lm40;

    .line 778
    .line 779
    invoke-virtual {v8}, Lm40;->d()Lq40;

    .line 780
    .line 781
    .line 782
    move-result-object v8

    .line 783
    if-ne v8, v1, :cond_1a

    .line 784
    .line 785
    sget-object v1, Llh1;->opaque:Llh1;

    .line 786
    .line 787
    goto :goto_10

    .line 788
    :cond_1a
    sget-object v1, Llh1;->transparent:Llh1;

    .line 789
    .line 790
    :goto_10
    sget-object v8, Llh1;->transparent:Llh1;

    .line 791
    .line 792
    if-ne v1, v8, :cond_1b

    .line 793
    .line 794
    move v1, v4

    .line 795
    goto :goto_11

    .line 796
    :cond_1b
    move v1, v2

    .line 797
    :goto_11
    invoke-direct {v5, v6, v1}, Lj60;-><init>(Landroid/content/Context;Z)V

    .line 798
    .line 799
    .line 800
    iget-object v1, p1, Lp40;->a:Lm40;

    .line 801
    .line 802
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 803
    .line 804
    .line 805
    new-instance v1, Lt60;

    .line 806
    .line 807
    iget-object v6, p1, Lp40;->a:Lm40;

    .line 808
    .line 809
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 810
    .line 811
    .line 812
    invoke-direct {v1, v6, v5}, Lt60;-><init>(Landroid/content/Context;Lj60;)V

    .line 813
    .line 814
    .line 815
    iput-object v1, p1, Lp40;->c:Lt60;

    .line 816
    .line 817
    goto :goto_14

    .line 818
    :cond_1c
    new-instance v5, Ll60;

    .line 819
    .line 820
    iget-object v6, p1, Lp40;->a:Lm40;

    .line 821
    .line 822
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 823
    .line 824
    .line 825
    invoke-direct {v5, v6}, Ll60;-><init>(Landroid/content/Context;)V

    .line 826
    .line 827
    .line 828
    iget-object v6, p1, Lp40;->a:Lm40;

    .line 829
    .line 830
    invoke-virtual {v6}, Lm40;->d()Lq40;

    .line 831
    .line 832
    .line 833
    move-result-object v6

    .line 834
    if-ne v6, v1, :cond_1d

    .line 835
    .line 836
    sget-object v1, Llh1;->opaque:Llh1;

    .line 837
    .line 838
    goto :goto_12

    .line 839
    :cond_1d
    sget-object v1, Llh1;->transparent:Llh1;

    .line 840
    .line 841
    :goto_12
    sget-object v6, Llh1;->opaque:Llh1;

    .line 842
    .line 843
    if-ne v1, v6, :cond_1e

    .line 844
    .line 845
    move v1, v4

    .line 846
    goto :goto_13

    .line 847
    :cond_1e
    move v1, v2

    .line 848
    :goto_13
    invoke-virtual {v5, v1}, Landroid/view/TextureView;->setOpaque(Z)V

    .line 849
    .line 850
    .line 851
    iget-object v1, p1, Lp40;->a:Lm40;

    .line 852
    .line 853
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 854
    .line 855
    .line 856
    new-instance v1, Lt60;

    .line 857
    .line 858
    iget-object v6, p1, Lp40;->a:Lm40;

    .line 859
    .line 860
    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 861
    .line 862
    .line 863
    invoke-direct {v1, v6, v5}, Lt60;-><init>(Landroid/content/Context;Ll60;)V

    .line 864
    .line 865
    .line 866
    iput-object v1, p1, Lp40;->c:Lt60;

    .line 867
    .line 868
    :goto_14
    iget-object v5, p1, Lp40;->l:Ln40;

    .line 869
    .line 870
    iget-object v1, v1, Lt60;->e0:Ljava/util/HashSet;

    .line 871
    .line 872
    invoke-virtual {v1, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 873
    .line 874
    .line 875
    iget-object v1, p1, Lp40;->a:Lm40;

    .line 876
    .line 877
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 878
    .line 879
    .line 880
    iget-object v9, p1, Lp40;->c:Lt60;

    .line 881
    .line 882
    iget-object v1, p1, Lp40;->b:Lv40;

    .line 883
    .line 884
    iget-object v5, v9, Lt60;->v0:Ln40;

    .line 885
    .line 886
    invoke-static {v1}, Ljava/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    .line 887
    .line 888
    .line 889
    invoke-virtual {v9}, Lt60;->c()Z

    .line 890
    .line 891
    .line 892
    move-result v6

    .line 893
    if-eqz v6, :cond_20

    .line 894
    .line 895
    iget-object v6, v9, Lt60;->g0:Lv40;

    .line 896
    .line 897
    if-ne v1, v6, :cond_1f

    .line 898
    .line 899
    goto/16 :goto_1b

    .line 900
    .line 901
    :cond_1f
    invoke-virtual {v9}, Lt60;->a()V

    .line 902
    .line 903
    .line 904
    :cond_20
    iput-object v1, v9, Lt60;->g0:Lv40;

    .line 905
    .line 906
    iget-object v6, v1, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 907
    .line 908
    iget-boolean v8, v6, Lio/flutter/embedding/engine/renderer/e;->d:Z

    .line 909
    .line 910
    iput-boolean v8, v9, Lt60;->f0:Z

    .line 911
    .line 912
    iget-object v8, v9, Lt60;->c0:Ly01;

    .line 913
    .line 914
    invoke-interface {v8, v6}, Ly01;->c(Lio/flutter/embedding/engine/renderer/e;)V

    .line 915
    .line 916
    .line 917
    invoke-virtual {v6, v5}, Lio/flutter/embedding/engine/renderer/e;->a(Lm60;)V

    .line 918
    .line 919
    .line 920
    iget-boolean v8, v9, Lt60;->V:Z

    .line 921
    .line 922
    if-eqz v8, :cond_21

    .line 923
    .line 924
    iget-object v8, v9, Lt60;->u0:Lq60;

    .line 925
    .line 926
    iget-object v6, v6, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 927
    .line 928
    invoke-virtual {v6, v8}, Lio/flutter/embedding/engine/FlutterJNI;->addResizingFlutterUiListener(Ln60;)V

    .line 929
    .line 930
    .line 931
    :cond_21
    new-instance v6, Ldk0;

    .line 932
    .line 933
    iget-object v8, v9, Lt60;->g0:Lv40;

    .line 934
    .line 935
    iget-object v8, v8, Lv40;->h:Lmr1;

    .line 936
    .line 937
    invoke-direct {v6, v9, v8}, Ldk0;-><init>(Lur0;Lmr1;)V

    .line 938
    .line 939
    .line 940
    iput-object v6, v9, Lt60;->i0:Ldk0;

    .line 941
    .line 942
    new-instance v8, Lio/flutter/plugin/editing/b;

    .line 943
    .line 944
    iget-object v6, v9, Lt60;->g0:Lv40;

    .line 945
    .line 946
    iget-object v10, v6, Lv40;->r:Ldk0;

    .line 947
    .line 948
    iget-object v11, v6, Lv40;->m:Lv21;

    .line 949
    .line 950
    iget-object v12, v6, Lv40;->s:Llw0;

    .line 951
    .line 952
    iget-object v13, v6, Lv40;->t:Lkw0;

    .line 953
    .line 954
    invoke-direct/range {v8 .. v13}, Lio/flutter/plugin/editing/b;-><init>(Landroid/view/View;Ldk0;Lv21;Llw0;Lkw0;)V

    .line 955
    .line 956
    .line 957
    iput-object v8, v9, Lt60;->j0:Lio/flutter/plugin/editing/b;

    .line 958
    .line 959
    :try_start_7
    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 960
    .line 961
    .line 962
    move-result-object v6

    .line 963
    const-string v8, "textservices"

    .line 964
    .line 965
    invoke-virtual {v6, v8}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 966
    .line 967
    .line 968
    move-result-object v6

    .line 969
    check-cast v6, Landroid/view/textservice/TextServicesManager;

    .line 970
    .line 971
    iput-object v6, v9, Lt60;->p0:Landroid/view/textservice/TextServicesManager;

    .line 972
    .line 973
    new-instance v8, Lfb1;

    .line 974
    .line 975
    iget-object v10, v9, Lt60;->g0:Lv40;

    .line 976
    .line 977
    iget-object v10, v10, Lv40;->p:Ld50;

    .line 978
    .line 979
    invoke-direct {v8, v6, v10}, Lfb1;-><init>(Landroid/view/textservice/TextServicesManager;Ld50;)V

    .line 980
    .line 981
    .line 982
    iput-object v8, v9, Lt60;->k0:Lfb1;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2

    .line 983
    .line 984
    goto :goto_15

    .line 985
    :catch_2
    const-string v6, "FlutterView"

    .line 986
    .line 987
    const-string v8, "TextServicesManager not supported by device, spell check disabled."

    .line 988
    .line 989
    invoke-static {v6, v8}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 990
    .line 991
    .line 992
    :goto_15
    new-instance v6, Ldk0;

    .line 993
    .line 994
    iget-object v8, v9, Lt60;->j0:Lio/flutter/plugin/editing/b;

    .line 995
    .line 996
    iget-object v8, v8, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 997
    .line 998
    iget-object v10, v9, Lt60;->g0:Lv40;

    .line 999
    .line 1000
    iget-object v10, v10, Lv40;->m:Lv21;

    .line 1001
    .line 1002
    invoke-direct {v6, v9, v8, v10}, Ldk0;-><init>(Landroid/view/View;Landroid/view/inputmethod/InputMethodManager;Lv21;)V

    .line 1003
    .line 1004
    .line 1005
    iget-object v6, v9, Lt60;->g0:Lv40;

    .line 1006
    .line 1007
    iget-object v6, v6, Lv40;->e:Lwn0;

    .line 1008
    .line 1009
    iput-object v6, v9, Lt60;->l0:Lwn0;

    .line 1010
    .line 1011
    new-instance v6, Lo4;

    .line 1012
    .line 1013
    invoke-direct {v6, v9}, Lo4;-><init>(Lgk0;)V

    .line 1014
    .line 1015
    .line 1016
    iput-object v6, v9, Lt60;->m0:Lo4;

    .line 1017
    .line 1018
    new-instance v6, Lo3;

    .line 1019
    .line 1020
    iget-object v8, v9, Lt60;->g0:Lv40;

    .line 1021
    .line 1022
    iget-object v8, v8, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 1023
    .line 1024
    invoke-direct {v6, v8, v2}, Lo3;-><init>(Lio/flutter/embedding/engine/renderer/e;Z)V

    .line 1025
    .line 1026
    .line 1027
    iput-object v6, v9, Lt60;->n0:Lo3;

    .line 1028
    .line 1029
    new-instance v8, Lio/flutter/view/e;

    .line 1030
    .line 1031
    iget-object v10, v1, Lv40;->f:Lo4;

    .line 1032
    .line 1033
    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 1034
    .line 1035
    .line 1036
    move-result-object v6

    .line 1037
    const-string v11, "accessibility"

    .line 1038
    .line 1039
    invoke-virtual {v6, v11}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 1040
    .line 1041
    .line 1042
    move-result-object v6

    .line 1043
    move-object v11, v6

    .line 1044
    check-cast v11, Landroid/view/accessibility/AccessibilityManager;

    .line 1045
    .line 1046
    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 1047
    .line 1048
    .line 1049
    move-result-object v6

    .line 1050
    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 1051
    .line 1052
    .line 1053
    move-result-object v12

    .line 1054
    iget-object v13, v1, Lv40;->u:Lx0;

    .line 1055
    .line 1056
    invoke-direct/range {v8 .. v13}, Lio/flutter/view/e;-><init>(Landroid/view/View;Lo4;Landroid/view/accessibility/AccessibilityManager;Landroid/content/ContentResolver;Liw0;)V

    .line 1057
    .line 1058
    .line 1059
    iput-object v8, v9, Lt60;->o0:Lio/flutter/view/e;

    .line 1060
    .line 1061
    iget-object v6, v9, Lt60;->s0:Ld50;

    .line 1062
    .line 1063
    iput-object v6, v8, Lio/flutter/view/e;->r:Ld50;

    .line 1064
    .line 1065
    iget-object v6, v8, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 1066
    .line 1067
    invoke-virtual {v6}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    .line 1068
    .line 1069
    .line 1070
    move-result v6

    .line 1071
    iget-object v8, v9, Lt60;->o0:Lio/flutter/view/e;

    .line 1072
    .line 1073
    iget-object v8, v8, Lio/flutter/view/e;->c:Landroid/view/accessibility/AccessibilityManager;

    .line 1074
    .line 1075
    invoke-virtual {v8}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    .line 1076
    .line 1077
    .line 1078
    move-result v8

    .line 1079
    iget-object v10, v9, Lt60;->g0:Lv40;

    .line 1080
    .line 1081
    iget-object v10, v10, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 1082
    .line 1083
    iget-object v10, v10, Lio/flutter/embedding/engine/renderer/e;->a:Lio/flutter/embedding/engine/FlutterJNI;

    .line 1084
    .line 1085
    invoke-virtual {v10}, Lio/flutter/embedding/engine/FlutterJNI;->getIsSoftwareRenderingEnabled()Z

    .line 1086
    .line 1087
    .line 1088
    move-result v10

    .line 1089
    if-nez v10, :cond_23

    .line 1090
    .line 1091
    if-nez v6, :cond_22

    .line 1092
    .line 1093
    if-nez v8, :cond_22

    .line 1094
    .line 1095
    move v6, v4

    .line 1096
    goto :goto_16

    .line 1097
    :cond_22
    move v6, v2

    .line 1098
    :goto_16
    invoke-virtual {v9, v6}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 1099
    .line 1100
    .line 1101
    goto :goto_17

    .line 1102
    :cond_23
    invoke-virtual {v9, v2}, Landroid/view/View;->setWillNotDraw(Z)V

    .line 1103
    .line 1104
    .line 1105
    :goto_17
    iget-object v6, v9, Lt60;->g0:Lv40;

    .line 1106
    .line 1107
    iget-object v8, v6, Lv40;->s:Llw0;

    .line 1108
    .line 1109
    iget-object v10, v9, Lt60;->o0:Lio/flutter/view/e;

    .line 1110
    .line 1111
    iget-object v8, v8, Llw0;->c0:Ls0;

    .line 1112
    .line 1113
    iput-object v10, v8, Ls0;->a:Lio/flutter/view/e;

    .line 1114
    .line 1115
    iget-object v6, v6, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 1116
    .line 1117
    new-instance v8, Lo3;

    .line 1118
    .line 1119
    invoke-direct {v8, v6, v4}, Lo3;-><init>(Lio/flutter/embedding/engine/renderer/e;Z)V

    .line 1120
    .line 1121
    .line 1122
    iget-object v6, v9, Lt60;->g0:Lv40;

    .line 1123
    .line 1124
    iget-object v8, v6, Lv40;->t:Lkw0;

    .line 1125
    .line 1126
    iget-object v10, v9, Lt60;->o0:Lio/flutter/view/e;

    .line 1127
    .line 1128
    iget-object v8, v8, Lkw0;->a0:Ls0;

    .line 1129
    .line 1130
    iput-object v10, v8, Ls0;->a:Lio/flutter/view/e;

    .line 1131
    .line 1132
    iget-object v6, v6, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 1133
    .line 1134
    new-instance v8, Lo3;

    .line 1135
    .line 1136
    invoke-direct {v8, v6, v4}, Lo3;-><init>(Lio/flutter/embedding/engine/renderer/e;Z)V

    .line 1137
    .line 1138
    .line 1139
    iget-object v4, v9, Lt60;->j0:Lio/flutter/plugin/editing/b;

    .line 1140
    .line 1141
    iget-object v4, v4, Lio/flutter/plugin/editing/b;->b:Landroid/view/inputmethod/InputMethodManager;

    .line 1142
    .line 1143
    invoke-virtual {v4, v9}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 1144
    .line 1145
    .line 1146
    invoke-virtual {v9}, Lt60;->d()V

    .line 1147
    .line 1148
    .line 1149
    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    .line 1150
    .line 1151
    .line 1152
    move-result-object v4

    .line 1153
    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 1154
    .line 1155
    .line 1156
    move-result-object v4

    .line 1157
    const-string v6, "show_password"

    .line 1158
    .line 1159
    invoke-static {v6}, Landroid/provider/Settings$System;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 1160
    .line 1161
    .line 1162
    move-result-object v6

    .line 1163
    iget-object v8, v9, Lt60;->t0:Lss;

    .line 1164
    .line 1165
    invoke-virtual {v4, v6, v2, v8}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 1166
    .line 1167
    .line 1168
    invoke-virtual {v9}, Lt60;->e()V

    .line 1169
    .line 1170
    .line 1171
    iget-object v4, v1, Lv40;->s:Llw0;

    .line 1172
    .line 1173
    iget-object v6, v4, Llw0;->f0:Landroid/util/SparseArray;

    .line 1174
    .line 1175
    iget-object v8, v4, Llw0;->g0:Landroid/util/SparseArray;

    .line 1176
    .line 1177
    iget-object v10, v4, Llw0;->i0:Landroid/util/SparseArray;

    .line 1178
    .line 1179
    iput-object v9, v4, Llw0;->X:Lt60;

    .line 1180
    .line 1181
    move v11, v2

    .line 1182
    :goto_18
    invoke-virtual {v10}, Landroid/util/SparseArray;->size()I

    .line 1183
    .line 1184
    .line 1185
    move-result v12

    .line 1186
    if-ge v11, v12, :cond_24

    .line 1187
    .line 1188
    invoke-virtual {v10, v11}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1189
    .line 1190
    .line 1191
    move-result-object v12

    .line 1192
    check-cast v12, Lhw0;

    .line 1193
    .line 1194
    iget-object v13, v4, Llw0;->X:Lt60;

    .line 1195
    .line 1196
    invoke-virtual {v13, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1197
    .line 1198
    .line 1199
    add-int/lit8 v11, v11, 0x1

    .line 1200
    .line 1201
    goto :goto_18

    .line 1202
    :cond_24
    move v10, v2

    .line 1203
    :goto_19
    invoke-virtual {v8}, Landroid/util/SparseArray;->size()I

    .line 1204
    .line 1205
    .line 1206
    move-result v11

    .line 1207
    if-ge v10, v11, :cond_26

    .line 1208
    .line 1209
    invoke-virtual {v8, v10}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1210
    .line 1211
    .line 1212
    move-result-object v11

    .line 1213
    if-nez v11, :cond_25

    .line 1214
    .line 1215
    iget-object v11, v4, Llw0;->X:Lt60;

    .line 1216
    .line 1217
    invoke-virtual {v11, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1218
    .line 1219
    .line 1220
    add-int/lit8 v10, v10, 0x1

    .line 1221
    .line 1222
    goto :goto_19

    .line 1223
    :cond_25
    invoke-static {}, Lox0;->a()V

    .line 1224
    .line 1225
    .line 1226
    return-void

    .line 1227
    :cond_26
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    .line 1228
    .line 1229
    .line 1230
    move-result v4

    .line 1231
    if-gtz v4, :cond_31

    .line 1232
    .line 1233
    iget-object v1, v1, Lv40;->t:Lkw0;

    .line 1234
    .line 1235
    iget-object v4, v1, Lkw0;->b0:Landroid/util/SparseArray;

    .line 1236
    .line 1237
    iget-object v6, v1, Lkw0;->c0:Landroid/util/SparseArray;

    .line 1238
    .line 1239
    iput-object v9, v1, Lkw0;->X:Lt60;

    .line 1240
    .line 1241
    move v8, v2

    .line 1242
    :goto_1a
    invoke-virtual {v6}, Landroid/util/SparseArray;->size()I

    .line 1243
    .line 1244
    .line 1245
    move-result v10

    .line 1246
    if-ge v8, v10, :cond_28

    .line 1247
    .line 1248
    invoke-virtual {v6, v8}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1249
    .line 1250
    .line 1251
    move-result-object v10

    .line 1252
    if-nez v10, :cond_27

    .line 1253
    .line 1254
    iget-object v10, v1, Lkw0;->X:Lt60;

    .line 1255
    .line 1256
    invoke-virtual {v10, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    .line 1257
    .line 1258
    .line 1259
    add-int/lit8 v8, v8, 0x1

    .line 1260
    .line 1261
    goto :goto_1a

    .line 1262
    :cond_27
    invoke-static {}, Lox0;->a()V

    .line 1263
    .line 1264
    .line 1265
    return-void

    .line 1266
    :cond_28
    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    .line 1267
    .line 1268
    .line 1269
    move-result v1

    .line 1270
    if-gtz v1, :cond_30

    .line 1271
    .line 1272
    iget-object v1, v9, Lt60;->h0:Ljava/util/HashSet;

    .line 1273
    .line 1274
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 1275
    .line 1276
    .line 1277
    move-result-object v1

    .line 1278
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 1279
    .line 1280
    .line 1281
    move-result v2

    .line 1282
    if-nez v2, :cond_2f

    .line 1283
    .line 1284
    iget-boolean v1, v9, Lt60;->f0:Z

    .line 1285
    .line 1286
    if-eqz v1, :cond_29

    .line 1287
    .line 1288
    invoke-virtual {v5}, Ln40;->b()V

    .line 1289
    .line 1290
    .line 1291
    :cond_29
    :goto_1b
    iget-object v1, p1, Lp40;->c:Lt60;

    .line 1292
    .line 1293
    invoke-virtual {v1, v7}, Landroid/view/View;->setId(I)V

    .line 1294
    .line 1295
    .line 1296
    if-eqz v0, :cond_2d

    .line 1297
    .line 1298
    iget-object v0, p1, Lp40;->c:Lt60;

    .line 1299
    .line 1300
    iget-object v1, p1, Lp40;->a:Lm40;

    .line 1301
    .line 1302
    invoke-virtual {v1}, Lm40;->d()Lq40;

    .line 1303
    .line 1304
    .line 1305
    move-result-object v1

    .line 1306
    sget-object v2, Lq40;->opaque:Lq40;

    .line 1307
    .line 1308
    if-ne v1, v2, :cond_2a

    .line 1309
    .line 1310
    sget-object v1, Lx01;->surface:Lx01;

    .line 1311
    .line 1312
    goto :goto_1c

    .line 1313
    :cond_2a
    sget-object v1, Lx01;->texture:Lx01;

    .line 1314
    .line 1315
    :goto_1c
    sget-object v2, Lx01;->surface:Lx01;

    .line 1316
    .line 1317
    if-ne v1, v2, :cond_2c

    .line 1318
    .line 1319
    iget-object v1, p1, Lp40;->f:Lo40;

    .line 1320
    .line 1321
    if-eqz v1, :cond_2b

    .line 1322
    .line 1323
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 1324
    .line 1325
    .line 1326
    move-result-object v1

    .line 1327
    iget-object v2, p1, Lp40;->f:Lo40;

    .line 1328
    .line 1329
    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1330
    .line 1331
    .line 1332
    :cond_2b
    new-instance v1, Lo40;

    .line 1333
    .line 1334
    invoke-direct {v1, p1, v0}, Lo40;-><init>(Lp40;Lt60;)V

    .line 1335
    .line 1336
    .line 1337
    iput-object v1, p1, Lp40;->f:Lo40;

    .line 1338
    .line 1339
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 1340
    .line 1341
    .line 1342
    move-result-object v0

    .line 1343
    iget-object v1, p1, Lp40;->f:Lo40;

    .line 1344
    .line 1345
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1346
    .line 1347
    .line 1348
    goto :goto_1d

    .line 1349
    :cond_2c
    const-string p0, "Cannot delay the first Android view draw when the render mode is not set to `RenderMode.surface`."

    .line 1350
    .line 1351
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 1352
    .line 1353
    .line 1354
    return-void

    .line 1355
    :cond_2d
    :goto_1d
    iget-object p1, p1, Lp40;->c:Lt60;

    .line 1356
    .line 1357
    invoke-virtual {p0, p1}, Landroid/app/Activity;->setContentView(Landroid/view/View;)V

    .line 1358
    .line 1359
    .line 1360
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 1361
    .line 1362
    .line 1363
    move-result-object p0

    .line 1364
    const/high16 p1, -0x80000000

    .line 1365
    .line 1366
    invoke-virtual {p0, p1}, Landroid/view/Window;->addFlags(I)V

    .line 1367
    .line 1368
    .line 1369
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 1370
    .line 1371
    const/16 v0, 0x23

    .line 1372
    .line 1373
    if-ge p1, v0, :cond_2e

    .line 1374
    .line 1375
    const/high16 p1, 0x40000000    # 2.0f

    .line 1376
    .line 1377
    invoke-virtual {p0, p1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 1378
    .line 1379
    .line 1380
    :cond_2e
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 1381
    .line 1382
    .line 1383
    move-result-object p0

    .line 1384
    const/16 p1, 0x500

    .line 1385
    .line 1386
    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 1387
    .line 1388
    .line 1389
    return-void

    .line 1390
    :cond_2f
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 1391
    .line 1392
    .line 1393
    move-result-object p0

    .line 1394
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1395
    .line 1396
    .line 1397
    invoke-static {}, Lox0;->a()V

    .line 1398
    .line 1399
    .line 1400
    return-void

    .line 1401
    :cond_30
    invoke-virtual {v4, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1402
    .line 1403
    .line 1404
    move-result-object p0

    .line 1405
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1406
    .line 1407
    .line 1408
    invoke-static {}, Lox0;->a()V

    .line 1409
    .line 1410
    .line 1411
    return-void

    .line 1412
    :cond_31
    invoke-virtual {v6, v2}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    .line 1413
    .line 1414
    .line 1415
    move-result-object p0

    .line 1416
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 1417
    .line 1418
    .line 1419
    invoke-static {}, Lox0;->a()V

    .line 1420
    .line 1421
    .line 1422
    return-void

    .line 1423
    :catchall_3
    move-exception v0

    .line 1424
    move-object p0, v0

    .line 1425
    :try_start_8
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 1426
    .line 1427
    .line 1428
    goto :goto_1e

    .line 1429
    :catchall_4
    move-exception v0

    .line 1430
    move-object p1, v0

    .line 1431
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1432
    .line 1433
    .line 1434
    :goto_1e
    throw p0
.end method

.method public onDestroy()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 2
    .line 3
    .line 4
    const-string v0, "onDestroy"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lm40;->W:Lp40;

    .line 13
    .line 14
    invoke-virtual {v0}, Lp40;->e()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lm40;->W:Lp40;

    .line 18
    .line 19
    invoke-virtual {v0}, Lp40;->f()V

    .line 20
    .line 21
    .line 22
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 23
    .line 24
    const/16 v1, 0x21

    .line 25
    .line 26
    if-lt v0, v1, :cond_1

    .line 27
    .line 28
    invoke-static {p0}, Ll1;->j(Lm40;)Landroid/window/OnBackInvokedDispatcher;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iget-object v1, p0, Lm40;->Y:Landroid/window/OnBackInvokedCallback;

    .line 33
    .line 34
    invoke-static {v0, v1}, Ll1;->A(Landroid/window/OnBackInvokedDispatcher;Landroid/window/OnBackInvokedCallback;)V

    .line 35
    .line 36
    .line 37
    const/4 v0, 0x0

    .line 38
    iput-boolean v0, p0, Lm40;->V:Z

    .line 39
    .line 40
    :cond_1
    iget-object v0, p0, Lm40;->W:Lp40;

    .line 41
    .line 42
    if-eqz v0, :cond_2

    .line 43
    .line 44
    const/4 v1, 0x0

    .line 45
    iput-object v1, v0, Lp40;->a:Lm40;

    .line 46
    .line 47
    iput-object v1, v0, Lp40;->b:Lv40;

    .line 48
    .line 49
    iput-object v1, v0, Lp40;->c:Lt60;

    .line 50
    .line 51
    iput-object v1, v0, Lp40;->d:Lbs0;

    .line 52
    .line 53
    iput-object v1, v0, Lp40;->e:Lat;

    .line 54
    .line 55
    iput-object v1, p0, Lm40;->W:Lp40;

    .line 56
    .line 57
    :cond_2
    iget-object p0, p0, Lm40;->X:Lam0;

    .line 58
    .line 59
    sget-object v0, Ljl0;->ON_DESTROY:Ljl0;

    .line 60
    .line 61
    invoke-virtual {p0, v0}, Lam0;->e(Ljl0;)V

    .line 62
    .line 63
    .line 64
    return-void
.end method

.method public onNewIntent(Landroid/content/Intent;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 2
    .line 3
    .line 4
    const-string v0, "onNewIntent"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_4

    .line 11
    .line 12
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 13
    .line 14
    invoke-virtual {p0}, Lp40;->c()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 18
    .line 19
    if-eqz v0, :cond_3

    .line 20
    .line 21
    iget-object v0, v0, Lv40;->d:Ljw;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljw;->f()Z

    .line 24
    .line 25
    .line 26
    move-result v1

    .line 27
    const/4 v2, 0x0

    .line 28
    if-eqz v1, :cond_2

    .line 29
    .line 30
    const-string v1, "FlutterEngineConnectionRegistry#onNewIntent"

    .line 31
    .line 32
    invoke-static {v1}, Lhh1;->b(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    :try_start_0
    iget-object v0, v0, Ljw;->h:Ljava/lang/Object;

    .line 36
    .line 37
    check-cast v0, Lx40;

    .line 38
    .line 39
    iget-object v0, v0, Lx40;->e:Ljava/util/HashSet;

    .line 40
    .line 41
    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 46
    .line 47
    .line 48
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    if-nez v1, :cond_0

    .line 50
    .line 51
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 52
    .line 53
    .line 54
    goto :goto_1

    .line 55
    :cond_0
    :try_start_1
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    if-nez p0, :cond_1

    .line 60
    .line 61
    throw v2

    .line 62
    :cond_1
    new-instance p0, Ljava/lang/ClassCastException;

    .line 63
    .line 64
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 65
    .line 66
    .line 67
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 68
    :catchall_0
    move-exception p0

    .line 69
    :try_start_2
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 70
    .line 71
    .line 72
    goto :goto_0

    .line 73
    :catchall_1
    move-exception p1

    .line 74
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 75
    .line 76
    .line 77
    :goto_0
    throw p0

    .line 78
    :cond_2
    const-string v0, "FlutterEngineCxnRegstry"

    .line 79
    .line 80
    const-string v1, "Attempted to notify ActivityAware plugins of onNewIntent, but no Activity was attached."

    .line 81
    .line 82
    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    .line 84
    .line 85
    :goto_1
    invoke-virtual {p0, p1}, Lp40;->d(Landroid/content/Intent;)Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    if-eqz p1, :cond_4

    .line 90
    .line 91
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 92
    .line 93
    .line 94
    move-result v0

    .line 95
    if-nez v0, :cond_4

    .line 96
    .line 97
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 98
    .line 99
    iget-object p0, p0, Lv40;->i:Ld50;

    .line 100
    .line 101
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 102
    .line 103
    .line 104
    new-instance v0, Ljava/util/HashMap;

    .line 105
    .line 106
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 107
    .line 108
    .line 109
    const-string v1, "location"

    .line 110
    .line 111
    invoke-virtual {v0, v1, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 112
    .line 113
    .line 114
    iget-object p0, p0, Ld50;->W:Ljava/lang/Object;

    .line 115
    .line 116
    check-cast p0, Lx0;

    .line 117
    .line 118
    const-string p1, "pushRouteInformation"

    .line 119
    .line 120
    invoke-virtual {p0, p1, v0, v2}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :cond_3
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 125
    .line 126
    const-string p1, "onNewIntent() invoked before FlutterFragment was attached to an Activity."

    .line 127
    .line 128
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 129
    .line 130
    .line 131
    :cond_4
    return-void
.end method

.method public final onPause()V
    .locals 3

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 2
    .line 3
    .line 4
    const-string v0, "onPause"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    iget-object v0, p0, Lm40;->W:Lp40;

    .line 13
    .line 14
    invoke-virtual {v0}, Lp40;->c()V

    .line 15
    .line 16
    .line 17
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    iget-object v0, v0, Lp40;->b:Lv40;

    .line 23
    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    iget-object v0, v0, Lv40;->g:Lc80;

    .line 27
    .line 28
    sget-object v1, Lsl0;->INACTIVE:Lsl0;

    .line 29
    .line 30
    iget-boolean v2, v0, Lc80;->a:Z

    .line 31
    .line 32
    invoke-virtual {v0, v1, v2}, Lc80;->a(Lsl0;Z)V

    .line 33
    .line 34
    .line 35
    :cond_0
    iget-object p0, p0, Lm40;->X:Lam0;

    .line 36
    .line 37
    sget-object v0, Ljl0;->ON_PAUSE:Ljl0;

    .line 38
    .line 39
    invoke-virtual {p0, v0}, Lam0;->e(Ljl0;)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public final onPostResume()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onPostResume()V

    .line 2
    .line 3
    .line 4
    const-string v0, "onPostResume"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_3

    .line 11
    .line 12
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 13
    .line 14
    invoke-virtual {p0}, Lp40;->c()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 18
    .line 19
    if-eqz v0, :cond_2

    .line 20
    .line 21
    iget-object v0, p0, Lp40;->d:Lbs0;

    .line 22
    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    invoke-virtual {v0}, Lbs0;->d()V

    .line 26
    .line 27
    .line 28
    :cond_0
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 29
    .line 30
    iget-object p0, p0, Lv40;->s:Llw0;

    .line 31
    .line 32
    iget-object p0, p0, Llw0;->d0:Ljava/util/HashMap;

    .line 33
    .line 34
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-nez v0, :cond_1

    .line 47
    .line 48
    goto :goto_0

    .line 49
    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    check-cast p0, Llm1;

    .line 54
    .line 55
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 56
    .line 57
    .line 58
    const/4 p0, 0x0

    .line 59
    throw p0

    .line 60
    :cond_2
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 61
    .line 62
    const-string v0, "onPostResume() invoked before FlutterFragment was attached to an Activity."

    .line 63
    .line 64
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 65
    .line 66
    .line 67
    :cond_3
    :goto_0
    return-void
.end method

.method public final onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 3

    .line 1
    const-string v0, "onRequestPermissionsResult"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_5

    .line 8
    .line 9
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 10
    .line 11
    invoke-virtual {p0}, Lp40;->c()V

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 15
    .line 16
    if-eqz v0, :cond_4

    .line 17
    .line 18
    invoke-static {p2}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    invoke-static {p3}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 25
    .line 26
    iget-object p0, p0, Lv40;->d:Ljw;

    .line 27
    .line 28
    invoke-virtual {p0}, Ljw;->f()Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_3

    .line 33
    .line 34
    const-string v0, "FlutterEngineConnectionRegistry#onRequestPermissionsResult"

    .line 35
    .line 36
    invoke-static {v0}, Lhh1;->b(Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    :try_start_0
    iget-object p0, p0, Ljw;->h:Ljava/lang/Object;

    .line 40
    .line 41
    check-cast p0, Lx40;

    .line 42
    .line 43
    iget-object p0, p0, Lx40;->c:Ljava/util/HashSet;

    .line 44
    .line 45
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 46
    .line 47
    .line 48
    move-result-object p0

    .line 49
    const/4 v0, 0x0

    .line 50
    :cond_0
    move v1, v0

    .line 51
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    if-eqz v2, :cond_2

    .line 56
    .line 57
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    check-cast v2, Lpw0;

    .line 62
    .line 63
    invoke-interface {v2, p1, p2, p3}, Lpw0;->b(I[Ljava/lang/String;[I)Z

    .line 64
    .line 65
    .line 66
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 67
    if-nez v2, :cond_1

    .line 68
    .line 69
    if-eqz v1, :cond_0

    .line 70
    .line 71
    :cond_1
    const/4 v1, 0x1

    .line 72
    goto :goto_0

    .line 73
    :catchall_0
    move-exception p0

    .line 74
    goto :goto_1

    .line 75
    :cond_2
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 76
    .line 77
    .line 78
    return-void

    .line 79
    :goto_1
    :try_start_1
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 80
    .line 81
    .line 82
    goto :goto_2

    .line 83
    :catchall_1
    move-exception p1

    .line 84
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 85
    .line 86
    .line 87
    :goto_2
    throw p0

    .line 88
    :cond_3
    const-string p0, "FlutterEngineCxnRegstry"

    .line 89
    .line 90
    const-string p1, "Attempted to notify ActivityAware plugins of onRequestPermissionsResult, but no Activity was attached."

    .line 91
    .line 92
    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .line 94
    .line 95
    return-void

    .line 96
    :cond_4
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 97
    .line 98
    const-string p1, "onRequestPermissionResult() invoked before FlutterFragment was attached to an Activity."

    .line 99
    .line 100
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 101
    .line 102
    .line 103
    :cond_5
    return-void
.end method

.method public onResume()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lm40;->X:Lam0;

    .line 5
    .line 6
    sget-object v1, Ljl0;->ON_RESUME:Ljl0;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Lam0;->e(Ljl0;)V

    .line 9
    .line 10
    .line 11
    const-string v0, "onResume"

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 20
    .line 21
    invoke-virtual {p0}, Lp40;->c()V

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 25
    .line 26
    iget-object v0, v0, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 27
    .line 28
    invoke-virtual {v0}, Lio/flutter/embedding/engine/renderer/e;->g()V

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 34
    .line 35
    .line 36
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 37
    .line 38
    if-eqz p0, :cond_0

    .line 39
    .line 40
    iget-object p0, p0, Lv40;->g:Lc80;

    .line 41
    .line 42
    sget-object v0, Lsl0;->RESUMED:Lsl0;

    .line 43
    .line 44
    iget-boolean v1, p0, Lc80;->a:Z

    .line 45
    .line 46
    invoke-virtual {p0, v0, v1}, Lc80;->a(Lsl0;Z)V

    .line 47
    .line 48
    .line 49
    :cond_0
    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    const-string v0, "onSaveInstanceState"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_4

    .line 11
    .line 12
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 13
    .line 14
    invoke-virtual {p0}, Lp40;->c()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 18
    .line 19
    invoke-virtual {v0}, Lm40;->m()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_0

    .line 24
    .line 25
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 26
    .line 27
    iget-object v0, v0, Lv40;->k:Ld21;

    .line 28
    .line 29
    iget-object v0, v0, Ld21;->d:Ljava/lang/Object;

    .line 30
    .line 31
    check-cast v0, [B

    .line 32
    .line 33
    const-string v1, "framework"

    .line 34
    .line 35
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putByteArray(Ljava/lang/String;[B)V

    .line 36
    .line 37
    .line 38
    :cond_0
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 41
    .line 42
    .line 43
    new-instance v0, Landroid/os/Bundle;

    .line 44
    .line 45
    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 46
    .line 47
    .line 48
    iget-object v1, p0, Lp40;->b:Lv40;

    .line 49
    .line 50
    iget-object v1, v1, Lv40;->d:Ljw;

    .line 51
    .line 52
    invoke-virtual {v1}, Ljw;->f()Z

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    if-eqz v2, :cond_3

    .line 57
    .line 58
    const-string v2, "FlutterEngineConnectionRegistry#onSaveInstanceState"

    .line 59
    .line 60
    invoke-static {v2}, Lhh1;->b(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    :try_start_0
    iget-object v1, v1, Ljw;->h:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v1, Lx40;

    .line 66
    .line 67
    iget-object v1, v1, Lx40;->g:Ljava/util/HashSet;

    .line 68
    .line 69
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 70
    .line 71
    .line 72
    move-result-object v1

    .line 73
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 74
    .line 75
    .line 76
    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 77
    if-nez v2, :cond_1

    .line 78
    .line 79
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 80
    .line 81
    .line 82
    goto :goto_1

    .line 83
    :cond_1
    :try_start_1
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    if-nez p0, :cond_2

    .line 88
    .line 89
    const/4 p0, 0x0

    .line 90
    throw p0

    .line 91
    :cond_2
    new-instance p0, Ljava/lang/ClassCastException;

    .line 92
    .line 93
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 94
    .line 95
    .line 96
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 97
    :catchall_0
    move-exception p0

    .line 98
    :try_start_2
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 99
    .line 100
    .line 101
    goto :goto_0

    .line 102
    :catchall_1
    move-exception p1

    .line 103
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 104
    .line 105
    .line 106
    :goto_0
    throw p0

    .line 107
    :cond_3
    const-string v1, "FlutterEngineCxnRegstry"

    .line 108
    .line 109
    const-string v2, "Attempted to notify ActivityAware plugins of onSaveInstanceState, but no Activity was attached."

    .line 110
    .line 111
    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    .line 113
    .line 114
    :goto_1
    const-string v1, "plugins"

    .line 115
    .line 116
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 117
    .line 118
    .line 119
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 120
    .line 121
    invoke-virtual {v0}, Lm40;->e()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    if-eqz v0, :cond_4

    .line 126
    .line 127
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 128
    .line 129
    invoke-virtual {v0}, Lm40;->l()Z

    .line 130
    .line 131
    .line 132
    move-result v0

    .line 133
    if-nez v0, :cond_4

    .line 134
    .line 135
    iget-object p0, p0, Lp40;->a:Lm40;

    .line 136
    .line 137
    iget-boolean p0, p0, Lm40;->V:Z

    .line 138
    .line 139
    const-string v0, "enableOnBackInvokedCallbackState"

    .line 140
    .line 141
    invoke-virtual {p1, v0, p0}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 142
    .line 143
    .line 144
    :cond_4
    return-void
.end method

.method public final onStart()V
    .locals 5

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lm40;->X:Lam0;

    .line 5
    .line 6
    sget-object v1, Ljl0;->ON_START:Ljl0;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Lam0;->e(Ljl0;)V

    .line 9
    .line 10
    .line 11
    const-string v0, "onStart"

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_7

    .line 18
    .line 19
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 20
    .line 21
    invoke-virtual {p0}, Lp40;->c()V

    .line 22
    .line 23
    .line 24
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 25
    .line 26
    invoke-virtual {v0}, Lm40;->e()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    if-eqz v0, :cond_0

    .line 31
    .line 32
    goto/16 :goto_2

    .line 33
    .line 34
    :cond_0
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 35
    .line 36
    iget-object v0, v0, Lv40;->c:Llt;

    .line 37
    .line 38
    iget-boolean v0, v0, Llt;->a0:Z

    .line 39
    .line 40
    if-eqz v0, :cond_1

    .line 41
    .line 42
    goto/16 :goto_2

    .line 43
    .line 44
    :cond_1
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 45
    .line 46
    invoke-virtual {v0}, Lm40;->i()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    if-nez v0, :cond_2

    .line 51
    .line 52
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 53
    .line 54
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 55
    .line 56
    .line 57
    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    invoke-virtual {p0, v0}, Lp40;->d(Landroid/content/Intent;)Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    if-nez v0, :cond_2

    .line 66
    .line 67
    const-string v0, "/"

    .line 68
    .line 69
    :cond_2
    iget-object v1, p0, Lp40;->a:Lm40;

    .line 70
    .line 71
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 72
    .line 73
    .line 74
    const/4 v2, 0x0

    .line 75
    :try_start_0
    invoke-virtual {v1}, Lm40;->j()Landroid/os/Bundle;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    if-eqz v1, :cond_3

    .line 80
    .line 81
    const-string v3, "io.flutter.EntrypointUri"

    .line 82
    .line 83
    invoke-virtual {v1, v3}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v1
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    goto :goto_0

    .line 88
    :catch_0
    :cond_3
    move-object v1, v2

    .line 89
    :goto_0
    iget-object v3, p0, Lp40;->a:Lm40;

    .line 90
    .line 91
    invoke-virtual {v3}, Lm40;->h()Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    iget-object v3, p0, Lp40;->b:Lv40;

    .line 95
    .line 96
    iget-object v3, v3, Lv40;->i:Ld50;

    .line 97
    .line 98
    iget-object v3, v3, Ld50;->W:Ljava/lang/Object;

    .line 99
    .line 100
    check-cast v3, Lx0;

    .line 101
    .line 102
    const-string v4, "setInitialRoute"

    .line 103
    .line 104
    invoke-virtual {v3, v4, v0, v2}, Lx0;->s(Ljava/lang/String;Ljava/lang/Object;Lg60;)V

    .line 105
    .line 106
    .line 107
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 108
    .line 109
    invoke-virtual {v0}, Lm40;->c()Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    if-eqz v0, :cond_4

    .line 114
    .line 115
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 116
    .line 117
    .line 118
    move-result v2

    .line 119
    if-eqz v2, :cond_5

    .line 120
    .line 121
    :cond_4
    invoke-static {}, Lo4;->t()Lo4;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    iget-object v0, v0, Lo4;->W:Ljava/lang/Object;

    .line 126
    .line 127
    check-cast v0, Lp50;

    .line 128
    .line 129
    iget-object v0, v0, Lp50;->e:Lo4;

    .line 130
    .line 131
    iget-object v0, v0, Lo4;->X:Ljava/lang/Object;

    .line 132
    .line 133
    check-cast v0, Ljava/lang/String;

    .line 134
    .line 135
    :cond_5
    iget-object v2, p0, Lp40;->a:Lm40;

    .line 136
    .line 137
    if-nez v1, :cond_6

    .line 138
    .line 139
    new-instance v1, Lkt;

    .line 140
    .line 141
    invoke-virtual {v2}, Lm40;->h()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    invoke-direct {v1, v0, v2}, Lkt;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    goto :goto_1

    .line 149
    :cond_6
    new-instance v3, Lkt;

    .line 150
    .line 151
    invoke-virtual {v2}, Lm40;->h()Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v2

    .line 155
    invoke-direct {v3, v0, v1, v2}, Lkt;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    move-object v1, v3

    .line 159
    :goto_1
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 160
    .line 161
    iget-object v0, v0, Lv40;->c:Llt;

    .line 162
    .line 163
    iget-object v2, p0, Lp40;->a:Lm40;

    .line 164
    .line 165
    invoke-virtual {v2}, Lm40;->f()Ljava/util/List;

    .line 166
    .line 167
    .line 168
    move-result-object v2

    .line 169
    invoke-virtual {v0, v1, v2}, Llt;->a(Lkt;Ljava/util/List;)V

    .line 170
    .line 171
    .line 172
    :goto_2
    iget-object v0, p0, Lp40;->k:Ljava/lang/Integer;

    .line 173
    .line 174
    if-eqz v0, :cond_7

    .line 175
    .line 176
    iget-object p0, p0, Lp40;->c:Lt60;

    .line 177
    .line 178
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    .line 179
    .line 180
    .line 181
    move-result v0

    .line 182
    invoke-virtual {p0, v0}, Lt60;->setVisibility(I)V

    .line 183
    .line 184
    .line 185
    :cond_7
    return-void
.end method

.method public final onStop()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 2
    .line 3
    .line 4
    const-string v0, "onStop"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    iget-object v0, p0, Lm40;->W:Lp40;

    .line 13
    .line 14
    invoke-virtual {v0}, Lp40;->c()V

    .line 15
    .line 16
    .line 17
    iget-object v1, v0, Lp40;->a:Lm40;

    .line 18
    .line 19
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    iget-object v1, v0, Lp40;->b:Lv40;

    .line 23
    .line 24
    if-eqz v1, :cond_0

    .line 25
    .line 26
    iget-object v1, v1, Lv40;->g:Lc80;

    .line 27
    .line 28
    sget-object v2, Lsl0;->PAUSED:Lsl0;

    .line 29
    .line 30
    iget-boolean v3, v1, Lc80;->a:Z

    .line 31
    .line 32
    invoke-virtual {v1, v2, v3}, Lc80;->a(Lsl0;Z)V

    .line 33
    .line 34
    .line 35
    :cond_0
    iget-object v1, v0, Lp40;->c:Lt60;

    .line 36
    .line 37
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 42
    .line 43
    .line 44
    move-result-object v1

    .line 45
    iput-object v1, v0, Lp40;->k:Ljava/lang/Integer;

    .line 46
    .line 47
    iget-object v1, v0, Lp40;->c:Lt60;

    .line 48
    .line 49
    const/16 v2, 0x8

    .line 50
    .line 51
    invoke-virtual {v1, v2}, Lt60;->setVisibility(I)V

    .line 52
    .line 53
    .line 54
    iget-object v0, v0, Lp40;->b:Lv40;

    .line 55
    .line 56
    if-eqz v0, :cond_1

    .line 57
    .line 58
    iget-object v0, v0, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 59
    .line 60
    const/16 v1, 0x28

    .line 61
    .line 62
    invoke-virtual {v0, v1}, Lio/flutter/embedding/engine/renderer/e;->d(I)V

    .line 63
    .line 64
    .line 65
    :cond_1
    iget-object p0, p0, Lm40;->X:Lam0;

    .line 66
    .line 67
    sget-object v0, Ljl0;->ON_STOP:Ljl0;

    .line 68
    .line 69
    invoke-virtual {p0, v0}, Lam0;->e(Ljl0;)V

    .line 70
    .line 71
    .line 72
    return-void
.end method

.method public final onTrimMemory(I)V
    .locals 5

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onTrimMemory(I)V

    .line 2
    .line 3
    .line 4
    const-string v0, "onTrimMemory"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_4

    .line 11
    .line 12
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 13
    .line 14
    invoke-virtual {p0}, Lp40;->c()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 18
    .line 19
    if-eqz v0, :cond_4

    .line 20
    .line 21
    iget-boolean v1, p0, Lp40;->i:Z

    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    const/16 v1, 0xa

    .line 27
    .line 28
    if-lt p1, v1, :cond_1

    .line 29
    .line 30
    iget-object v0, v0, Lv40;->c:Llt;

    .line 31
    .line 32
    iget-object v0, v0, Llt;->V:Lio/flutter/embedding/engine/FlutterJNI;

    .line 33
    .line 34
    invoke-virtual {v0}, Lio/flutter/embedding/engine/FlutterJNI;->isAttached()Z

    .line 35
    .line 36
    .line 37
    move-result v1

    .line 38
    if-eqz v1, :cond_0

    .line 39
    .line 40
    invoke-virtual {v0}, Lio/flutter/embedding/engine/FlutterJNI;->notifyLowMemoryWarning()V

    .line 41
    .line 42
    .line 43
    :cond_0
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 44
    .line 45
    iget-object v0, v0, Lv40;->q:Loe1;

    .line 46
    .line 47
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 48
    .line 49
    .line 50
    new-instance v1, Ljava/util/HashMap;

    .line 51
    .line 52
    const/4 v3, 0x1

    .line 53
    invoke-direct {v1, v3}, Ljava/util/HashMap;-><init>(I)V

    .line 54
    .line 55
    .line 56
    const-string v3, "type"

    .line 57
    .line 58
    const-string v4, "memoryPressure"

    .line 59
    .line 60
    invoke-virtual {v1, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    .line 62
    .line 63
    iget-object v0, v0, Loe1;->V:Ljava/lang/Object;

    .line 64
    .line 65
    check-cast v0, Lx0;

    .line 66
    .line 67
    invoke-virtual {v0, v1, v2}, Lx0;->B(Ljava/io/Serializable;Lj9;)V

    .line 68
    .line 69
    .line 70
    :cond_1
    iget-object v0, p0, Lp40;->b:Lv40;

    .line 71
    .line 72
    iget-object v0, v0, Lv40;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 73
    .line 74
    invoke-virtual {v0, p1}, Lio/flutter/embedding/engine/renderer/e;->d(I)V

    .line 75
    .line 76
    .line 77
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 78
    .line 79
    iget-object p0, p0, Lv40;->s:Llw0;

    .line 80
    .line 81
    const/16 v0, 0x28

    .line 82
    .line 83
    if-ge p1, v0, :cond_2

    .line 84
    .line 85
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    .line 87
    .line 88
    return-void

    .line 89
    :cond_2
    iget-object p0, p0, Llw0;->d0:Ljava/util/HashMap;

    .line 90
    .line 91
    invoke-virtual {p0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    .line 92
    .line 93
    .line 94
    move-result-object p0

    .line 95
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 96
    .line 97
    .line 98
    move-result-object p0

    .line 99
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 100
    .line 101
    .line 102
    move-result p1

    .line 103
    if-nez p1, :cond_3

    .line 104
    .line 105
    goto :goto_0

    .line 106
    :cond_3
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    check-cast p0, Llm1;

    .line 111
    .line 112
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    .line 114
    .line 115
    throw v2

    .line 116
    :cond_4
    :goto_0
    return-void
.end method

.method public final onUserLeaveHint()V
    .locals 1

    .line 1
    const-string v0, "onUserLeaveHint"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_4

    .line 8
    .line 9
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 10
    .line 11
    invoke-virtual {p0}, Lp40;->c()V

    .line 12
    .line 13
    .line 14
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 15
    .line 16
    if-eqz p0, :cond_3

    .line 17
    .line 18
    iget-object p0, p0, Lv40;->d:Ljw;

    .line 19
    .line 20
    invoke-virtual {p0}, Ljw;->f()Z

    .line 21
    .line 22
    .line 23
    move-result v0

    .line 24
    if-eqz v0, :cond_2

    .line 25
    .line 26
    const-string v0, "FlutterEngineConnectionRegistry#onUserLeaveHint"

    .line 27
    .line 28
    invoke-static {v0}, Lhh1;->b(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    :try_start_0
    iget-object p0, p0, Ljw;->h:Ljava/lang/Object;

    .line 32
    .line 33
    check-cast p0, Lx40;

    .line 34
    .line 35
    iget-object p0, p0, Lx40;->f:Ljava/util/HashSet;

    .line 36
    .line 37
    invoke-virtual {p0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 42
    .line 43
    .line 44
    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    if-nez v0, :cond_0

    .line 46
    .line 47
    invoke-static {}, Landroid/os/Trace;->endSection()V

    .line 48
    .line 49
    .line 50
    return-void

    .line 51
    :cond_0
    :try_start_1
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    if-nez p0, :cond_1

    .line 56
    .line 57
    const/4 p0, 0x0

    .line 58
    throw p0

    .line 59
    :cond_1
    new-instance p0, Ljava/lang/ClassCastException;

    .line 60
    .line 61
    invoke-direct {p0}, Ljava/lang/ClassCastException;-><init>()V

    .line 62
    .line 63
    .line 64
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 65
    :catchall_0
    move-exception p0

    .line 66
    :try_start_2
    invoke-static {}, Landroid/os/Trace;->endSection()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 67
    .line 68
    .line 69
    goto :goto_0

    .line 70
    :catchall_1
    move-exception v0

    .line 71
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 72
    .line 73
    .line 74
    :goto_0
    throw p0

    .line 75
    :cond_2
    const-string p0, "FlutterEngineCxnRegstry"

    .line 76
    .line 77
    const-string v0, "Attempted to notify ActivityAware plugins of onUserLeaveHint, but no Activity was attached."

    .line 78
    .line 79
    invoke-static {p0, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    .line 81
    .line 82
    return-void

    .line 83
    :cond_3
    const-string p0, "FlutterActivityAndFragmentDelegate"

    .line 84
    .line 85
    const-string v0, "onUserLeaveHint() invoked before FlutterFragment was attached to an Activity."

    .line 86
    .line 87
    invoke-static {p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 88
    .line 89
    .line 90
    :cond_4
    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    .line 2
    .line 3
    .line 4
    const-string v0, "onWindowFocusChanged"

    .line 5
    .line 6
    invoke-virtual {p0, v0}, Lm40;->n(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v0

    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    iget-object p0, p0, Lm40;->W:Lp40;

    .line 13
    .line 14
    invoke-virtual {p0}, Lp40;->c()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lp40;->a:Lm40;

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lp40;->b:Lv40;

    .line 23
    .line 24
    if-eqz p0, :cond_1

    .line 25
    .line 26
    iget-object p0, p0, Lv40;->g:Lc80;

    .line 27
    .line 28
    if-eqz p1, :cond_0

    .line 29
    .line 30
    iget-object p1, p0, Lc80;->b:Ljava/io/Serializable;

    .line 31
    .line 32
    check-cast p1, Lsl0;

    .line 33
    .line 34
    const/4 v0, 0x1

    .line 35
    invoke-virtual {p0, p1, v0}, Lc80;->a(Lsl0;Z)V

    .line 36
    .line 37
    .line 38
    return-void

    .line 39
    :cond_0
    iget-object p1, p0, Lc80;->b:Ljava/io/Serializable;

    .line 40
    .line 41
    check-cast p1, Lsl0;

    .line 42
    .line 43
    const/4 v0, 0x0

    .line 44
    invoke-virtual {p0, p1, v0}, Lc80;->a(Lsl0;Z)V

    .line 45
    .line 46
    .line 47
    :cond_1
    return-void
.end method
