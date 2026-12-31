.class public final Lhn0;
.super Landroid/view/inputmethod/BaseInputConnection;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# instance fields
.field public final synthetic a:Ljn0;


# direct methods
.method public constructor <init>(Landroid/view/View;Ljn0;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lhn0;->a:Ljn0;

    .line 2
    .line 3
    const/4 p2, 0x1

    .line 4
    invoke-direct {p0, p1, p2}, Landroid/view/inputmethod/BaseInputConnection;-><init>(Landroid/view/View;Z)V

    .line 5
    .line 6
    .line 7
    return-void
.end method


# virtual methods
.method public final getEditable()Landroid/text/Editable;
    .locals 0

    .line 1
    iget-object p0, p0, Lhn0;->a:Ljn0;

    .line 2
    .line 3
    return-object p0
.end method
