.class public final Lv80;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public a:I

.field public b:Lw70;

.field public c:Z

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:Lkl0;

.field public i:Lkl0;


# direct methods
.method public constructor <init>(ILw70;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput p1, p0, Lv80;->a:I

    .line 5
    .line 6
    iput-object p2, p0, Lv80;->b:Lw70;

    .line 7
    .line 8
    const/4 p1, 0x0

    .line 9
    iput-boolean p1, p0, Lv80;->c:Z

    .line 10
    .line 11
    sget-object p1, Lkl0;->RESUMED:Lkl0;

    .line 12
    .line 13
    iput-object p1, p0, Lv80;->h:Lkl0;

    .line 14
    .line 15
    iput-object p1, p0, Lv80;->i:Lkl0;

    .line 16
    .line 17
    return-void
.end method

.method public constructor <init>(ILw70;I)V
    .locals 0

    .line 18
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 19
    iput p1, p0, Lv80;->a:I

    .line 20
    iput-object p2, p0, Lv80;->b:Lw70;

    const/4 p1, 0x1

    .line 21
    iput-boolean p1, p0, Lv80;->c:Z

    .line 22
    sget-object p1, Lkl0;->RESUMED:Lkl0;

    iput-object p1, p0, Lv80;->h:Lkl0;

    .line 23
    iput-object p1, p0, Lv80;->i:Lkl0;

    return-void
.end method
