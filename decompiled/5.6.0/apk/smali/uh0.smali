.class public final Luh0;
.super Lap1;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/os/IInterface;


# instance fields
.field public final synthetic b:I

.field public final synthetic c:Lmf1;


# direct methods
.method public constructor <init>(Lmf1;I)V
    .locals 0

    .line 1
    iput p2, p0, Luh0;->b:I

    .line 2
    .line 3
    iput-object p1, p0, Luh0;->c:Lmf1;

    .line 4
    .line 5
    invoke-direct {p0}, Lap1;-><init>()V

    .line 6
    .line 7
    .line 8
    const-string p1, "com.google.android.gms.identitycredentials.internal.IIdentityCredentialCallbacks"

    .line 9
    .line 10
    invoke-virtual {p0, p0, p1}, Landroid/os/Binder;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    return-void
.end method
