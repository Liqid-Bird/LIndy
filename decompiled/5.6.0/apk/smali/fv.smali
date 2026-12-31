.class public final Lfv;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final f:Ljava/util/logging/Logger;


# instance fields
.field public final a:Lo4;

.field public final b:Ljava/util/concurrent/Executor;

.field public final c:Lcq0;

.field public final d:Lh31;

.field public final e:Lh31;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-class v0, Lqh1;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    sput-object v0, Lfv;->f:Ljava/util/logging/Logger;

    .line 12
    .line 13
    return-void
.end method

.method public constructor <init>(Ljava/util/concurrent/Executor;Lcq0;Lo4;Lh31;Lh31;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lfv;->b:Ljava/util/concurrent/Executor;

    .line 5
    .line 6
    iput-object p2, p0, Lfv;->c:Lcq0;

    .line 7
    .line 8
    iput-object p3, p0, Lfv;->a:Lo4;

    .line 9
    .line 10
    iput-object p4, p0, Lfv;->d:Lh31;

    .line 11
    .line 12
    iput-object p5, p0, Lfv;->e:Lh31;

    .line 13
    .line 14
    return-void
.end method
