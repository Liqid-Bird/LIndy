.class public final Lor0;
.super Lgd2;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final a:Lgo1;

.field public final b:Ly1;

.field public final c:Lh;

.field public d:Lr5;

.field public e:Landroid/media/AudioFocusRequest;


# direct methods
.method public constructor <init>(Lgo1;Ly1;Lh;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lor0;->a:Lgo1;

    .line 5
    .line 6
    iput-object p2, p0, Lor0;->b:Ly1;

    .line 7
    .line 8
    iput-object p3, p0, Lor0;->c:Lh;

    .line 9
    .line 10
    iget-object p1, p1, Lgo1;->c:Lr5;

    .line 11
    .line 12
    iput-object p1, p0, Lor0;->d:Lr5;

    .line 13
    .line 14
    invoke-virtual {p0}, Lor0;->j()V

    .line 15
    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method public final a()Lr5;
    .locals 0

    .line 1
    iget-object p0, p0, Lor0;->d:Lr5;

    .line 2
    .line 3
    return-object p0
.end method

.method public final b()Lj90;
    .locals 0

    .line 1
    iget-object p0, p0, Lor0;->b:Ly1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final c()Ll90;
    .locals 0

    .line 1
    iget-object p0, p0, Lor0;->c:Lh;

    .line 2
    .line 3
    return-object p0
.end method

.method public final d()Lgo1;
    .locals 0

    .line 1
    iget-object p0, p0, Lor0;->a:Lgo1;

    .line 2
    .line 3
    return-object p0
.end method

.method public final f()V
    .locals 1

    .line 1
    invoke-virtual {p0}, Lor0;->g()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lor0;->e:Landroid/media/AudioFocusRequest;

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    invoke-virtual {p0}, Lor0;->d()Lgo1;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    iget-object p0, p0, Lgo1;->a:Ly5;

    .line 16
    .line 17
    invoke-virtual {p0}, Ly5;->a()Landroid/media/AudioManager;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    invoke-static {p0, v0}, Ly0;->t(Landroid/media/AudioManager;Landroid/media/AudioFocusRequest;)V

    .line 22
    .line 23
    .line 24
    :cond_0
    return-void
.end method

.method public final g()Z
    .locals 0

    .line 1
    iget-object p0, p0, Lor0;->e:Landroid/media/AudioFocusRequest;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method

.method public final h()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lor0;->d()Lgo1;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v0, v0, Lgo1;->a:Ly5;

    .line 6
    .line 7
    invoke-virtual {v0}, Ly5;->a()Landroid/media/AudioManager;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    iget-object v1, p0, Lor0;->e:Landroid/media/AudioFocusRequest;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 14
    .line 15
    .line 16
    invoke-static {v0, v1}, Ly0;->b(Landroid/media/AudioManager;Landroid/media/AudioFocusRequest;)I

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    invoke-virtual {p0, v0}, Lgd2;->e(I)V

    .line 21
    .line 22
    .line 23
    return-void
.end method

.method public final i(Lr5;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lor0;->d:Lr5;

    .line 2
    .line 3
    return-void
.end method

.method public final j()V
    .locals 3

    .line 1
    iget-object v0, p0, Lor0;->d:Lr5;

    .line 2
    .line 3
    iget v0, v0, Lr5;->e:I

    .line 4
    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x0

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    new-instance v0, Landroid/media/AudioFocusRequest$Builder;

    .line 10
    .line 11
    iget-object v0, p0, Lor0;->d:Lr5;

    .line 12
    .line 13
    iget v0, v0, Lr5;->e:I

    .line 14
    .line 15
    new-instance v1, Landroid/media/AudioFocusRequest$Builder;

    .line 16
    .line 17
    invoke-direct {v1, v0}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, Lor0;->d:Lr5;

    .line 21
    .line 22
    invoke-virtual {v0}, Lr5;->a()Landroid/media/AudioAttributes;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    invoke-virtual {v1, v0}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    new-instance v1, Lvk0;

    .line 31
    .line 32
    const/4 v2, 0x1

    .line 33
    invoke-direct {v1, p0, v2}, Lvk0;-><init>(Lgd2;I)V

    .line 34
    .line 35
    .line 36
    invoke-virtual {v0, v1}, Landroid/media/AudioFocusRequest$Builder;->setOnAudioFocusChangeListener(Landroid/media/AudioManager$OnAudioFocusChangeListener;)Landroid/media/AudioFocusRequest$Builder;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    invoke-virtual {v0}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;

    .line 41
    .line 42
    .line 43
    move-result-object v0

    .line 44
    :goto_0
    iput-object v0, p0, Lor0;->e:Landroid/media/AudioFocusRequest;

    .line 45
    .line 46
    return-void
.end method
