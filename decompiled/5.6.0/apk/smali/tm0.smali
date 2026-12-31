.class public final synthetic Ltm0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Landroid/nfc/NfcAdapter$ReaderCallback;


# instance fields
.field public final synthetic a:Landroid/nfc/NfcAdapter;

.field public final synthetic b:Lat/noah/mindy_glass/MainActivity;


# direct methods
.method public synthetic constructor <init>(Landroid/nfc/NfcAdapter;Lat/noah/mindy_glass/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Ltm0;->a:Landroid/nfc/NfcAdapter;

    .line 5
    .line 6
    iput-object p2, p0, Ltm0;->b:Lat/noah/mindy_glass/MainActivity;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onTagDiscovered(Landroid/nfc/Tag;)V
    .locals 4

    .line 1
    :try_start_0
    sget-object v0, Lum0;->a:[B

    .line 2
    .line 3
    invoke-static {p1}, Landroid/nfc/tech/IsoDep;->get(Landroid/nfc/Tag;)Landroid/nfc/tech/IsoDep;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-static {p1}, Lum0;->b(Landroid/nfc/tech/IsoDep;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 11
    goto :goto_0

    .line 12
    :catch_0
    const/4 p1, 0x0

    .line 13
    :goto_0
    if-eqz p1, :cond_0

    .line 14
    .line 15
    sget-object v0, Lum0;->i:Landroid/os/Handler;

    .line 16
    .line 17
    new-instance v1, Lf;

    .line 18
    .line 19
    const/16 v2, 0xb

    .line 20
    .line 21
    iget-object v3, p0, Ltm0;->a:Landroid/nfc/NfcAdapter;

    .line 22
    .line 23
    iget-object p0, p0, Ltm0;->b:Lat/noah/mindy_glass/MainActivity;

    .line 24
    .line 25
    invoke-direct {v1, p1, v3, p0, v2}, Lf;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 29
    .line 30
    .line 31
    :cond_0
    return-void
.end method
