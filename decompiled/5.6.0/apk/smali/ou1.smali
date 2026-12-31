.class public abstract Lou1;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Ly10;

.field public static final b:Ly10;

.field public static final c:[Ly10;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 1
    new-instance v0, Ly10;

    .line 2
    .line 3
    const-string v1, "auth_blockstore"

    .line 4
    .line 5
    const-wide/16 v2, 0x3

    .line 6
    .line 7
    invoke-direct {v0, v1, v2, v3}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 8
    .line 9
    .line 10
    new-instance v1, Ly10;

    .line 11
    .line 12
    const-string v4, "blockstore_data_transfer"

    .line 13
    .line 14
    const-wide/16 v5, 0x1

    .line 15
    .line 16
    invoke-direct {v1, v4, v5, v6}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 17
    .line 18
    .line 19
    move-wide v3, v2

    .line 20
    new-instance v2, Ly10;

    .line 21
    .line 22
    const-string v7, "blockstore_notify_app_restore"

    .line 23
    .line 24
    invoke-direct {v2, v7, v5, v6}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 25
    .line 26
    .line 27
    move-wide v7, v3

    .line 28
    new-instance v3, Ly10;

    .line 29
    .line 30
    const-string v4, "blockstore_store_bytes_with_options"

    .line 31
    .line 32
    const-wide/16 v9, 0x2

    .line 33
    .line 34
    invoke-direct {v3, v4, v9, v10}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 35
    .line 36
    .line 37
    new-instance v4, Ly10;

    .line 38
    .line 39
    const-string v11, "blockstore_is_end_to_end_encryption_available"

    .line 40
    .line 41
    invoke-direct {v4, v11, v5, v6}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 42
    .line 43
    .line 44
    move-wide v11, v5

    .line 45
    new-instance v5, Ly10;

    .line 46
    .line 47
    const-string v6, "blockstore_enable_cloud_backup"

    .line 48
    .line 49
    invoke-direct {v5, v6, v11, v12}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 50
    .line 51
    .line 52
    new-instance v6, Ly10;

    .line 53
    .line 54
    const-string v13, "blockstore_delete_bytes"

    .line 55
    .line 56
    invoke-direct {v6, v13, v9, v10}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 57
    .line 58
    .line 59
    move-wide v8, v7

    .line 60
    new-instance v7, Ly10;

    .line 61
    .line 62
    const-string v10, "blockstore_retrieve_bytes_with_options"

    .line 63
    .line 64
    invoke-direct {v7, v10, v8, v9}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 65
    .line 66
    .line 67
    new-instance v8, Ly10;

    .line 68
    .line 69
    const-string v9, "auth_clear_restore_credential"

    .line 70
    .line 71
    invoke-direct {v8, v9, v11, v12}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 72
    .line 73
    .line 74
    sput-object v8, Lou1;->a:Ly10;

    .line 75
    .line 76
    new-instance v9, Ly10;

    .line 77
    .line 78
    const-string v10, "auth_create_restore_credential"

    .line 79
    .line 80
    invoke-direct {v9, v10, v11, v12}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 81
    .line 82
    .line 83
    new-instance v10, Ly10;

    .line 84
    .line 85
    const-string v13, "auth_get_restore_credential"

    .line 86
    .line 87
    invoke-direct {v10, v13, v11, v12}, Ly10;-><init>(Ljava/lang/String;J)V

    .line 88
    .line 89
    .line 90
    sput-object v10, Lou1;->b:Ly10;

    .line 91
    .line 92
    filled-new-array/range {v0 .. v10}, [Ly10;

    .line 93
    .line 94
    .line 95
    move-result-object v0

    .line 96
    sput-object v0, Lou1;->c:[Ly10;

    .line 97
    .line 98
    return-void
.end method
