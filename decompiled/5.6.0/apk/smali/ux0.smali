.class public final synthetic Lux0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic V:Lvx0;

.field public final synthetic W:Lg60;

.field public final synthetic X:Landroid/content/pm/ResolveInfo;

.field public final synthetic Y:Ljava/lang/String;

.field public final synthetic Z:Z


# direct methods
.method public synthetic constructor <init>(Lvx0;Lg60;Landroid/content/pm/ResolveInfo;Ljava/lang/String;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lux0;->V:Lvx0;

    .line 5
    .line 6
    iput-object p2, p0, Lux0;->W:Lg60;

    .line 7
    .line 8
    iput-object p3, p0, Lux0;->X:Landroid/content/pm/ResolveInfo;

    .line 9
    .line 10
    iput-object p4, p0, Lux0;->Y:Ljava/lang/String;

    .line 11
    .line 12
    iput-boolean p5, p0, Lux0;->Z:Z

    .line 13
    .line 14
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 1
    iget-object v0, p0, Lux0;->V:Lvx0;

    .line 2
    .line 3
    iget-object v1, p0, Lux0;->W:Lg60;

    .line 4
    .line 5
    iget-object v2, p0, Lux0;->X:Landroid/content/pm/ResolveInfo;

    .line 6
    .line 7
    iget-object v3, p0, Lux0;->Y:Ljava/lang/String;

    .line 8
    .line 9
    iget-boolean p0, p0, Lux0;->Z:Z

    .line 10
    .line 11
    iget-object v4, v0, Lvx0;->X:Li1;

    .line 12
    .line 13
    if-nez v4, :cond_0

    .line 14
    .line 15
    const-string p0, "Plugin not bound to an Activity"

    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    const-string v2, "error"

    .line 19
    .line 20
    invoke-virtual {v1, v2, p0, v0}, Lg60;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    iget-object v6, v0, Lvx0;->Z:Ljava/util/HashMap;

    .line 33
    .line 34
    invoke-virtual {v6, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 35
    .line 36
    .line 37
    new-instance v1, Landroid/content/Intent;

    .line 38
    .line 39
    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    .line 40
    .line 41
    .line 42
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    .line 43
    .line 44
    iget-object v5, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    .line 45
    .line 46
    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->name:Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {v1, v5, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 49
    .line 50
    .line 51
    const-string v2, "android.intent.action.PROCESS_TEXT"

    .line 52
    .line 53
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 54
    .line 55
    .line 56
    const-string v2, "text/plain"

    .line 57
    .line 58
    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 59
    .line 60
    .line 61
    const-string v2, "android.intent.extra.PROCESS_TEXT"

    .line 62
    .line 63
    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 64
    .line 65
    .line 66
    const-string v2, "android.intent.extra.PROCESS_TEXT_READONLY"

    .line 67
    .line 68
    invoke-virtual {v1, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 69
    .line 70
    .line 71
    iget-object p0, v0, Lvx0;->X:Li1;

    .line 72
    .line 73
    check-cast p0, Lx40;

    .line 74
    .line 75
    iget-object p0, p0, Lx40;->a:Lm40;

    .line 76
    .line 77
    invoke-virtual {p0, v1, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 78
    .line 79
    .line 80
    return-void
.end method
