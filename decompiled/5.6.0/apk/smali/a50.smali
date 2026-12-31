.class public final La50;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lu40;


# instance fields
.field public final synthetic a:Lv40;

.field public final synthetic b:Lc50;


# direct methods
.method public constructor <init>(Lc50;Lv40;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p2, p0, La50;->a:Lv40;

    .line 5
    .line 6
    iput-object p1, p0, La50;->b:Lc50;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    .line 1
    iget-object v0, p0, La50;->b:Lc50;

    .line 2
    .line 3
    iget-object v0, v0, Lc50;->a:Ljava/util/ArrayList;

    .line 4
    .line 5
    iget-object p0, p0, La50;->a:Lv40;

    .line 6
    .line 7
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public final b()V
    .locals 0

    .line 1
    return-void
.end method
