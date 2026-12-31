.class public final synthetic Lvq;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lj90;


# instance fields
.field public final synthetic V:I

.field public final synthetic W:Ljava/lang/Object;

.field public final synthetic X:Ljava/lang/Object;

.field public final synthetic Y:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p4, p0, Lvq;->V:I

    .line 2
    .line 3
    iput-object p1, p0, Lvq;->W:Ljava/lang/Object;

    .line 4
    .line 5
    iput-object p2, p0, Lvq;->X:Ljava/lang/Object;

    .line 6
    .line 7
    iput-object p3, p0, Lvq;->Y:Ljava/lang/Object;

    .line 8
    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Object;
    .locals 11

    .line 1
    iget v0, p0, Lvq;->V:I

    .line 2
    .line 3
    iget-object v1, p0, Lvq;->Y:Ljava/lang/Object;

    .line 4
    .line 5
    iget-object v2, p0, Lvq;->X:Ljava/lang/Object;

    .line 6
    .line 7
    iget-object p0, p0, Lvq;->W:Ljava/lang/Object;

    .line 8
    .line 9
    packed-switch v0, :pswitch_data_0

    .line 10
    .line 11
    .line 12
    check-cast p0, Ld61;

    .line 13
    .line 14
    move-object v3, v2

    .line 15
    check-cast v3, Lhf;

    .line 16
    .line 17
    move-object v7, v1

    .line 18
    check-cast v7, Lxd0;

    .line 19
    .line 20
    iget-object v0, p0, Ld61;->e:Lcf1;

    .line 21
    .line 22
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    check-cast v0, Lz51;

    .line 27
    .line 28
    invoke-virtual {v0}, Lz51;->c()Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_0

    .line 33
    .line 34
    iget-object v0, p0, Ld61;->f:Lcf1;

    .line 35
    .line 36
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    check-cast v0, Lb61;

    .line 41
    .line 42
    :goto_0
    move-object v5, v0

    .line 43
    goto :goto_1

    .line 44
    :cond_0
    const/4 v0, 0x0

    .line 45
    goto :goto_0

    .line 46
    :goto_1
    const/4 v0, 0x0

    .line 47
    if-nez v5, :cond_1

    .line 48
    .line 49
    :goto_2
    move v4, v0

    .line 50
    goto :goto_3

    .line 51
    :cond_1
    iget v1, v5, Lb61;->h:I

    .line 52
    .line 53
    const/4 v2, 0x1

    .line 54
    if-ne v1, v2, :cond_2

    .line 55
    .line 56
    move v4, v2

    .line 57
    goto :goto_3

    .line 58
    :cond_2
    if-nez v1, :cond_3

    .line 59
    .line 60
    goto :goto_2

    .line 61
    :cond_3
    if-eqz v1, :cond_4

    .line 62
    .line 63
    if-eq v1, v2, :cond_4

    .line 64
    .line 65
    move v4, v1

    .line 66
    :goto_3
    iget-object v0, p0, Ld61;->c:Lcf1;

    .line 67
    .line 68
    invoke-virtual {v0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    move-object v9, v0

    .line 73
    check-cast v9, Ljava/util/Map;

    .line 74
    .line 75
    iget-object p0, p0, Ld61;->d:Lcf1;

    .line 76
    .line 77
    invoke-virtual {p0}, Lcf1;->getValue()Ljava/lang/Object;

    .line 78
    .line 79
    .line 80
    move-result-object p0

    .line 81
    move-object v10, p0

    .line 82
    check-cast v10, Ljava/util/Map;

    .line 83
    .line 84
    const/4 v6, 0x0

    .line 85
    const/4 v8, 0x0

    .line 86
    invoke-virtual/range {v3 .. v10}, Lhf;->a(ILb61;ZLxd0;Ljava/lang/Integer;Ljava/util/Map;Ljava/util/Map;)Lgf;

    .line 87
    .line 88
    .line 89
    move-result-object p0

    .line 90
    return-object p0

    .line 91
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    .line 92
    .line 93
    const-string v0, "Custom operating mode "

    .line 94
    .line 95
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 99
    .line 100
    .line 101
    const-string v0, " conflicts with standard modes"

    .line 102
    .line 103
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 104
    .line 105
    .line 106
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object p0

    .line 110
    const-string v0, "CXCP"

    .line 111
    .line 112
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    .line 114
    .line 115
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 116
    .line 117
    new-instance v0, Ljava/lang/IllegalArgumentException;

    .line 118
    .line 119
    invoke-virtual {p0}, Lkotlin/Unit;->toString()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object p0

    .line 123
    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    throw v0

    .line 127
    :pswitch_0
    check-cast p0, Ljava/util/concurrent/Executor;

    .line 128
    .line 129
    check-cast v2, Ljr;

    .line 130
    .line 131
    check-cast v1, Lgq;

    .line 132
    .line 133
    invoke-static {p0, v2, v1}, Landroidx/credentials/playservices/controllers/blockstore/createrestorecredential/CredentialProviderCreateRestoreCredentialController;->$r8$lambda$V4druqlY-hhCgN7H_7gBE-CCd2E(Ljava/util/concurrent/Executor;Ljr;Lgq;)Lkotlin/Unit;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    return-object p0

    .line 138
    :pswitch_1
    check-cast p0, Ljava/util/concurrent/Executor;

    .line 139
    .line 140
    check-cast v2, Ljr;

    .line 141
    .line 142
    invoke-static {p0, v2, v1}, Landroidx/credentials/playservices/controllers/CredentialProviderController;->$r8$lambda$79ayB0QihD1PtURqqgQNUCNY1mI(Ljava/util/concurrent/Executor;Ljr;Ljava/lang/Object;)Lkotlin/Unit;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    return-object p0

    .line 147
    :pswitch_2
    check-cast p0, Ljava/util/concurrent/Executor;

    .line 148
    .line 149
    check-cast v2, Ljr;

    .line 150
    .line 151
    check-cast v1, Lzq;

    .line 152
    .line 153
    invoke-static {p0, v2, v1}, Landroidx/credentials/playservices/controllers/identitycredentials/createpublickeycredential/CreatePublicKeyCredentialController;->$r8$lambda$DBCHD8NI2Uy6ofqKR01l45B4FoY(Ljava/util/concurrent/Executor;Ljr;Lzq;)Lkotlin/Unit;

    .line 154
    .line 155
    .line 156
    move-result-object p0

    .line 157
    return-object p0

    .line 158
    nop

    .line 159
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
