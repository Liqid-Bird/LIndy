.class public final Lek2;
.super Lhl2;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final transient X:I

.field public final transient Y:I

.field public final synthetic Z:Lhl2;


# direct methods
.method public constructor <init>(Lhl2;II)V
    .locals 0

    .line 1
    iput-object p1, p0, Lek2;->Z:Lhl2;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    .line 4
    .line 5
    .line 6
    iput p2, p0, Lek2;->X:I

    .line 7
    .line 8
    iput p3, p0, Lek2;->Y:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final b()I
    .locals 2

    .line 1
    iget-object v0, p0, Lek2;->Z:Lhl2;

    .line 2
    .line 3
    invoke-virtual {v0}, Lfg2;->c()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget v1, p0, Lek2;->X:I

    .line 8
    .line 9
    add-int/2addr v0, v1

    .line 10
    iget p0, p0, Lek2;->Y:I

    .line 11
    .line 12
    add-int/2addr v0, p0

    .line 13
    return v0
.end method

.method public final c()I
    .locals 1

    .line 1
    iget-object v0, p0, Lek2;->Z:Lhl2;

    .line 2
    .line 3
    invoke-virtual {v0}, Lfg2;->c()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    iget p0, p0, Lek2;->X:I

    .line 8
    .line 9
    add-int/2addr v0, p0

    .line 10
    return v0
.end method

.method public final d()[Ljava/lang/Object;
    .locals 0

    .line 1
    iget-object p0, p0, Lek2;->Z:Lhl2;

    .line 2
    .line 3
    invoke-virtual {p0}, Lfg2;->d()[Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    return-object p0
.end method

.method public final e(II)Lhl2;
    .locals 1

    .line 1
    iget v0, p0, Lek2;->Y:I

    .line 2
    .line 3
    invoke-static {p1, p2, v0}, Lxj2;->b(III)V

    .line 4
    .line 5
    .line 6
    iget v0, p0, Lek2;->X:I

    .line 7
    .line 8
    add-int/2addr p1, v0

    .line 9
    add-int/2addr p2, v0

    .line 10
    iget-object p0, p0, Lek2;->Z:Lhl2;

    .line 11
    .line 12
    invoke-virtual {p0, p1, p2}, Lhl2;->e(II)Lhl2;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public final get(I)Ljava/lang/Object;
    .locals 1

    .line 1
    iget v0, p0, Lek2;->Y:I

    .line 2
    .line 3
    invoke-static {p1, v0}, Lxj2;->a(II)V

    .line 4
    .line 5
    .line 6
    iget v0, p0, Lek2;->X:I

    .line 7
    .line 8
    add-int/2addr p1, v0

    .line 9
    iget-object p0, p0, Lek2;->Z:Lhl2;

    .line 10
    .line 11
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object p0

    .line 15
    return-object p0
.end method

.method public final size()I
    .locals 0

    .line 1
    iget p0, p0, Lek2;->Y:I

    .line 2
    .line 3
    return p0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .locals 0

    .line 1
    invoke-virtual {p0, p1, p2}, Lek2;->e(II)Lhl2;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
