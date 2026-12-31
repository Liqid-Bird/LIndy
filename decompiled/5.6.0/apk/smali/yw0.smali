.class public abstract Lyw0;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static final a:Lxo0;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 1
    sget-object v0, Lco1;->STRING:Lco1;

    .line 2
    .line 3
    sget-object v1, Lco1;->MESSAGE:Lco1;

    .line 4
    .line 5
    invoke-static {}, Lex0;->n()Lex0;

    .line 6
    .line 7
    .line 8
    move-result-object v2

    .line 9
    new-instance v3, Lxo0;

    .line 10
    .line 11
    invoke-direct {v3, v0, v1, v2}, Lxo0;-><init>(Lco1;Lco1;Lex0;)V

    .line 12
    .line 13
    .line 14
    sput-object v3, Lyw0;->a:Lxo0;

    .line 15
    .line 16
    return-void
.end method
