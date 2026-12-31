.class public final Lui1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lip;


# instance fields
.field public final V:Lui1;

.field public final W:Lru;


# direct methods
.method public constructor <init>(Lui1;Lru;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lui1;->V:Lui1;

    .line 5
    .line 6
    iput-object p2, p0, Lui1;->W:Lru;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final c(Lru;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lui1;->W:Lru;

    .line 2
    .line 3
    if-eq v0, p1, :cond_1

    .line 4
    .line 5
    iget-object p0, p0, Lui1;->V:Lui1;

    .line 6
    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0, p1}, Lui1;->c(Lru;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void

    .line 13
    :cond_1
    const-string p0, "Calling updateData inside updateData on the same DataStore instance is not supported\nsince updates made in the parent updateData call will not be visible to the nested\nupdateData call. See https://issuetracker.google.com/issues/241760537 for details."

    .line 14
    .line 15
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    return-void
.end method

.method public final getKey()Ljp;
    .locals 0

    .line 1
    sget-object p0, Lmo2;->o0:Lmo2;

    .line 2
    .line 3
    return-object p0
.end method

.method public final i(Ljava/lang/Object;Lz90;)Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-interface {p2, p1, p0}, Lz90;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final bridge l(Lkp;)Lkp;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lk92;->c(Lip;Lkp;)Lkp;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final bridge o(Ljp;)Lip;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lk92;->a(Lip;Ljp;)Lip;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public final bridge u(Ljp;)Lkp;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lk92;->b(Lip;Ljp;)Lkp;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
