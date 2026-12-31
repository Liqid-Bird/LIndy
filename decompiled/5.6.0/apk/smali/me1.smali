.class public final Lme1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lm60;


# instance fields
.field public final synthetic a:Ljava/lang/Runnable;

.field public final synthetic b:Lpe1;


# direct methods
.method public constructor <init>(Lpe1;Ljava/lang/Runnable;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, Lme1;->a:Ljava/lang/Runnable;

    .line 5
    .line 6
    iput-object p1, p0, Lme1;->b:Lpe1;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 0

    .line 1
    return-void
.end method

.method public final b()V
    .locals 1

    .line 1
    iget-object v0, p0, Lme1;->a:Ljava/lang/Runnable;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lme1;->b:Lpe1;

    .line 7
    .line 8
    iget-object v0, v0, Lpe1;->b:Lio/flutter/embedding/engine/renderer/e;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0, p0}, Lio/flutter/embedding/engine/renderer/e;->e(Lm60;)V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method
