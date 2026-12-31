.class public Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;
.super Lc0;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"

# interfaces
.implements Lcom/google/android/gms/common/internal/ReflectedParcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final V:Ljava/util/List;

.field public final W:Ljava/lang/String;

.field public final X:Z

.field public final Y:Z

.field public final Z:Landroid/accounts/Account;

.field public final a0:Ljava/lang/String;

.field public final b0:Ljava/lang/String;

.field public final c0:Z

.field public final d0:Landroid/os/Bundle;

.field public final e0:Z

.field public final f0:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lq01;

    .line 2
    .line 3
    const/16 v1, 0x14

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lq01;-><init>(I)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 9
    .line 10
    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/lang/String;ZZLandroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;ZLandroid/os/Bundle;ZI)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    :cond_0
    const-string v1, "requestedScopes cannot be null or empty"

    .line 15
    .line 16
    invoke-static {v1, v0}, Lkg2;->a(Ljava/lang/String;Z)V

    .line 17
    .line 18
    .line 19
    iput-object p1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->V:Ljava/util/List;

    .line 20
    .line 21
    iput-object p2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->W:Ljava/lang/String;

    .line 22
    .line 23
    iput-boolean p3, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->X:Z

    .line 24
    .line 25
    iput-boolean p4, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Y:Z

    .line 26
    .line 27
    iput-object p5, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Z:Landroid/accounts/Account;

    .line 28
    .line 29
    iput-object p6, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->a0:Ljava/lang/String;

    .line 30
    .line 31
    iput-object p7, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->b0:Ljava/lang/String;

    .line 32
    .line 33
    iput-boolean p8, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->c0:Z

    .line 34
    .line 35
    iput-object p9, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->d0:Landroid/os/Bundle;

    .line 36
    .line 37
    iput-boolean p10, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->e0:Z

    .line 38
    .line 39
    iput p11, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->f0:I

    .line 40
    .line 41
    return-void
.end method

.method public static b(Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;)Li6;
    .locals 12

    .line 1
    new-instance v0, Li6;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    iput v1, v0, Li6;->j:I

    .line 8
    .line 9
    iget-object v2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->V:Ljava/util/List;

    .line 10
    .line 11
    const/4 v3, 0x1

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result v4

    .line 18
    if-nez v4, :cond_0

    .line 19
    .line 20
    move v4, v3

    .line 21
    goto :goto_0

    .line 22
    :cond_0
    move v4, v1

    .line 23
    :goto_0
    const-string v5, "requestedScopes cannot be null or empty"

    .line 24
    .line 25
    invoke-static {v5, v4}, Lkg2;->a(Ljava/lang/String;Z)V

    .line 26
    .line 27
    .line 28
    iput-object v2, v0, Li6;->a:Ljava/util/List;

    .line 29
    .line 30
    iget-object v2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->d0:Landroid/os/Bundle;

    .line 31
    .line 32
    if-eqz v2, :cond_5

    .line 33
    .line 34
    invoke-virtual {v2}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 35
    .line 36
    .line 37
    move-result-object v4

    .line 38
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v5

    .line 46
    if-eqz v5, :cond_5

    .line 47
    .line 48
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v5

    .line 52
    check-cast v5, Ljava/lang/String;

    .line 53
    .line 54
    invoke-virtual {v2, v5}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 55
    .line 56
    .line 57
    move-result-object v6

    .line 58
    invoke-static {}, Lcom/google/android/gms/auth/api/identity/a;->values()[Lcom/google/android/gms/auth/api/identity/a;

    .line 59
    .line 60
    .line 61
    move-result-object v7

    .line 62
    array-length v8, v7

    .line 63
    move v9, v1

    .line 64
    :goto_2
    if-ge v9, v8, :cond_3

    .line 65
    .line 66
    aget-object v10, v7, v9

    .line 67
    .line 68
    iget-object v11, v10, Lcom/google/android/gms/auth/api/identity/a;->zba:Ljava/lang/String;

    .line 69
    .line 70
    invoke-virtual {v11, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    move-result v11

    .line 74
    if-eqz v11, :cond_2

    .line 75
    .line 76
    goto :goto_3

    .line 77
    :cond_2
    add-int/lit8 v9, v9, 0x1

    .line 78
    .line 79
    goto :goto_2

    .line 80
    :cond_3
    const/4 v10, 0x0

    .line 81
    :goto_3
    if-eqz v6, :cond_1

    .line 82
    .line 83
    if-eqz v10, :cond_1

    .line 84
    .line 85
    iget-object v5, v0, Li6;->h:Landroid/os/Bundle;

    .line 86
    .line 87
    if-nez v5, :cond_4

    .line 88
    .line 89
    new-instance v5, Landroid/os/Bundle;

    .line 90
    .line 91
    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    .line 92
    .line 93
    .line 94
    iput-object v5, v0, Li6;->h:Landroid/os/Bundle;

    .line 95
    .line 96
    :cond_4
    iget-object v7, v10, Lcom/google/android/gms/auth/api/identity/a;->zba:Ljava/lang/String;

    .line 97
    .line 98
    invoke-virtual {v5, v7, v6}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_5
    iget-boolean v1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->c0:Z

    .line 103
    .line 104
    iget-object v2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->a0:Ljava/lang/String;

    .line 105
    .line 106
    iget-object v4, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Z:Landroid/accounts/Account;

    .line 107
    .line 108
    iget-object v5, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->W:Ljava/lang/String;

    .line 109
    .line 110
    if-eqz v2, :cond_6

    .line 111
    .line 112
    invoke-static {v2}, Lkg2;->d(Ljava/lang/String;)V

    .line 113
    .line 114
    .line 115
    iput-object v2, v0, Li6;->f:Ljava/lang/String;

    .line 116
    .line 117
    :cond_6
    if-eqz v4, :cond_7

    .line 118
    .line 119
    iput-object v4, v0, Li6;->e:Landroid/accounts/Account;

    .line 120
    .line 121
    :cond_7
    iget-boolean v2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Y:Z

    .line 122
    .line 123
    if-eqz v2, :cond_8

    .line 124
    .line 125
    if-eqz v5, :cond_8

    .line 126
    .line 127
    invoke-virtual {v0, v5}, Li6;->a(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    iput-object v5, v0, Li6;->b:Ljava/lang/String;

    .line 131
    .line 132
    iput-boolean v3, v0, Li6;->d:Z

    .line 133
    .line 134
    :cond_8
    iget-boolean v2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->X:Z

    .line 135
    .line 136
    if-eqz v2, :cond_9

    .line 137
    .line 138
    if-eqz v5, :cond_9

    .line 139
    .line 140
    invoke-virtual {v0, v5}, Li6;->a(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    iput-object v5, v0, Li6;->b:Ljava/lang/String;

    .line 144
    .line 145
    iput-boolean v3, v0, Li6;->c:Z

    .line 146
    .line 147
    iput-boolean v1, v0, Li6;->g:Z

    .line 148
    .line 149
    if-eqz v1, :cond_9

    .line 150
    .line 151
    iget v1, v0, Li6;->j:I

    .line 152
    .line 153
    or-int/2addr v1, v3

    .line 154
    iput v1, v0, Li6;->j:I

    .line 155
    .line 156
    :cond_9
    iget-boolean v1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->e0:Z

    .line 157
    .line 158
    iput-boolean v1, v0, Li6;->i:Z

    .line 159
    .line 160
    iget p0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->f0:I

    .line 161
    .line 162
    iput p0, v0, Li6;->j:I

    .line 163
    .line 164
    return-object v0
.end method

.method public static c(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    .locals 6

    .line 1
    const/4 v0, 0x1

    .line 2
    if-ne p0, p1, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    const/4 v1, 0x0

    .line 6
    if-eqz p0, :cond_8

    .line 7
    .line 8
    if-nez p1, :cond_1

    .line 9
    .line 10
    goto :goto_0

    .line 11
    :cond_1
    invoke-virtual {p0}, Landroid/os/BaseBundle;->size()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    invoke-virtual {p1}, Landroid/os/BaseBundle;->size()I

    .line 16
    .line 17
    .line 18
    move-result v3

    .line 19
    if-eq v2, v3, :cond_2

    .line 20
    .line 21
    return v1

    .line 22
    :cond_2
    invoke-virtual {p0}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-virtual {p1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    .line 27
    .line 28
    .line 29
    move-result-object v3

    .line 30
    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    if-nez v3, :cond_3

    .line 35
    .line 36
    return v1

    .line 37
    :cond_3
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    :cond_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 42
    .line 43
    .line 44
    move-result v3

    .line 45
    if-eqz v3, :cond_7

    .line 46
    .line 47
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    check-cast v3, Ljava/lang/String;

    .line 52
    .line 53
    invoke-virtual {p0, v3}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    invoke-virtual {p1, v3}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    .line 58
    .line 59
    .line 60
    move-result-object v3

    .line 61
    instance-of v5, v4, Landroid/os/Bundle;

    .line 62
    .line 63
    if-eqz v5, :cond_5

    .line 64
    .line 65
    instance-of v5, v3, Landroid/os/Bundle;

    .line 66
    .line 67
    if-eqz v5, :cond_5

    .line 68
    .line 69
    check-cast v4, Landroid/os/Bundle;

    .line 70
    .line 71
    check-cast v3, Landroid/os/Bundle;

    .line 72
    .line 73
    invoke-static {v4, v3}, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->c(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    .line 74
    .line 75
    .line 76
    move-result v3

    .line 77
    if-nez v3, :cond_4

    .line 78
    .line 79
    return v1

    .line 80
    :cond_5
    if-eqz v4, :cond_6

    .line 81
    .line 82
    if-eqz v3, :cond_6

    .line 83
    .line 84
    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 85
    .line 86
    .line 87
    move-result-object v5

    .line 88
    invoke-virtual {v5}, Ljava/lang/Class;->isArray()Z

    .line 89
    .line 90
    .line 91
    move-result v5

    .line 92
    if-eqz v5, :cond_6

    .line 93
    .line 94
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    invoke-virtual {v5}, Ljava/lang/Class;->isArray()Z

    .line 99
    .line 100
    .line 101
    move-result v5

    .line 102
    if-eqz v5, :cond_6

    .line 103
    .line 104
    invoke-static {v4, v3}, Ljava/util/Objects;->deepEquals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 105
    .line 106
    .line 107
    move-result v3

    .line 108
    if-nez v3, :cond_4

    .line 109
    .line 110
    return v1

    .line 111
    :cond_6
    invoke-static {v4, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v3

    .line 115
    if-nez v3, :cond_4

    .line 116
    .line 117
    return v1

    .line 118
    :cond_7
    return v0

    .line 119
    :cond_8
    :goto_0
    return v1
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .locals 5

    .line 1
    instance-of v0, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    check-cast p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;

    .line 8
    .line 9
    iget-object v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->V:Ljava/util/List;

    .line 10
    .line 11
    invoke-interface {v0}, Ljava/util/List;->size()I

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    iget-object v3, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->V:Ljava/util/List;

    .line 16
    .line 17
    invoke-interface {v3}, Ljava/util/List;->size()I

    .line 18
    .line 19
    .line 20
    move-result v4

    .line 21
    if-ne v2, v4, :cond_3

    .line 22
    .line 23
    invoke-interface {v0, v3}, Ljava/util/List;->containsAll(Ljava/util/Collection;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-nez v0, :cond_1

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    iget-object v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->d0:Landroid/os/Bundle;

    .line 31
    .line 32
    iget-object v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->d0:Landroid/os/Bundle;

    .line 33
    .line 34
    invoke-static {v0, v2}, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->c(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    .line 35
    .line 36
    .line 37
    move-result v0

    .line 38
    if-nez v0, :cond_2

    .line 39
    .line 40
    return v1

    .line 41
    :cond_2
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->X:Z

    .line 42
    .line 43
    iget-boolean v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->X:Z

    .line 44
    .line 45
    if-ne v0, v2, :cond_3

    .line 46
    .line 47
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->c0:Z

    .line 48
    .line 49
    iget-boolean v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->c0:Z

    .line 50
    .line 51
    if-ne v0, v2, :cond_3

    .line 52
    .line 53
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Y:Z

    .line 54
    .line 55
    iget-boolean v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Y:Z

    .line 56
    .line 57
    if-ne v0, v2, :cond_3

    .line 58
    .line 59
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->e0:Z

    .line 60
    .line 61
    iget-boolean v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->e0:Z

    .line 62
    .line 63
    if-ne v0, v2, :cond_3

    .line 64
    .line 65
    iget v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->f0:I

    .line 66
    .line 67
    iget v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->f0:I

    .line 68
    .line 69
    if-ne v0, v2, :cond_3

    .line 70
    .line 71
    iget-object v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->W:Ljava/lang/String;

    .line 72
    .line 73
    iget-object v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->W:Ljava/lang/String;

    .line 74
    .line 75
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    if-eqz v0, :cond_3

    .line 80
    .line 81
    iget-object v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Z:Landroid/accounts/Account;

    .line 82
    .line 83
    iget-object v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Z:Landroid/accounts/Account;

    .line 84
    .line 85
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    if-eqz v0, :cond_3

    .line 90
    .line 91
    iget-object v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->a0:Ljava/lang/String;

    .line 92
    .line 93
    iget-object v2, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->a0:Ljava/lang/String;

    .line 94
    .line 95
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 96
    .line 97
    .line 98
    move-result v0

    .line 99
    if-eqz v0, :cond_3

    .line 100
    .line 101
    iget-object p0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->b0:Ljava/lang/String;

    .line 102
    .line 103
    iget-object p1, p1, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->b0:Ljava/lang/String;

    .line 104
    .line 105
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    .line 106
    .line 107
    .line 108
    move-result p0

    .line 109
    if-eqz p0, :cond_3

    .line 110
    .line 111
    const/4 p0, 0x1

    .line 112
    return p0

    .line 113
    :cond_3
    :goto_0
    return v1
.end method

.method public final hashCode()I
    .locals 12

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->X:Z

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 4
    .line 5
    .line 6
    move-result-object v3

    .line 7
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->c0:Z

    .line 8
    .line 9
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 10
    .line 11
    .line 12
    move-result-object v4

    .line 13
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Y:Z

    .line 14
    .line 15
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 16
    .line 17
    .line 18
    move-result-object v5

    .line 19
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->e0:Z

    .line 20
    .line 21
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 22
    .line 23
    .line 24
    move-result-object v10

    .line 25
    iget v0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->f0:I

    .line 26
    .line 27
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 28
    .line 29
    .line 30
    move-result-object v11

    .line 31
    iget-object v1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->V:Ljava/util/List;

    .line 32
    .line 33
    iget-object v2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->W:Ljava/lang/String;

    .line 34
    .line 35
    iget-object v6, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Z:Landroid/accounts/Account;

    .line 36
    .line 37
    iget-object v7, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->a0:Ljava/lang/String;

    .line 38
    .line 39
    iget-object v8, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->b0:Ljava/lang/String;

    .line 40
    .line 41
    iget-object v9, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->d0:Landroid/os/Bundle;

    .line 42
    .line 43
    filled-new-array/range {v1 .. v11}, [Ljava/lang/Object;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    invoke-static {p0}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    .line 48
    .line 49
    .line 50
    move-result p0

    .line 51
    return p0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .locals 4

    .line 1
    const/16 v0, 0x4f45

    .line 2
    .line 3
    invoke-static {v0, p1}, Lxg2;->k(ILandroid/os/Parcel;)I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x1

    .line 8
    iget-object v2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->V:Ljava/util/List;

    .line 9
    .line 10
    invoke-static {p1, v1, v2}, Lxg2;->i(Landroid/os/Parcel;ILjava/util/List;)V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x2

    .line 14
    iget-object v2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->W:Ljava/lang/String;

    .line 15
    .line 16
    invoke-static {p1, v1, v2}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const/4 v1, 0x3

    .line 20
    const/4 v2, 0x4

    .line 21
    invoke-static {p1, v1, v2}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 22
    .line 23
    .line 24
    iget-boolean v1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->X:Z

    .line 25
    .line 26
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 27
    .line 28
    .line 29
    invoke-static {p1, v2, v2}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 30
    .line 31
    .line 32
    iget-boolean v1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Y:Z

    .line 33
    .line 34
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 35
    .line 36
    .line 37
    const/4 v1, 0x5

    .line 38
    iget-object v3, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->Z:Landroid/accounts/Account;

    .line 39
    .line 40
    invoke-static {p1, v1, v3, p2}, Lxg2;->d(Landroid/os/Parcel;ILandroid/os/Parcelable;I)V

    .line 41
    .line 42
    .line 43
    const/4 p2, 0x6

    .line 44
    iget-object v1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->a0:Ljava/lang/String;

    .line 45
    .line 46
    invoke-static {p1, p2, v1}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 47
    .line 48
    .line 49
    const/4 p2, 0x7

    .line 50
    iget-object v1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->b0:Ljava/lang/String;

    .line 51
    .line 52
    invoke-static {p1, p2, v1}, Lxg2;->e(Landroid/os/Parcel;ILjava/lang/String;)V

    .line 53
    .line 54
    .line 55
    const/16 p2, 0x8

    .line 56
    .line 57
    invoke-static {p1, p2, v2}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 58
    .line 59
    .line 60
    iget-boolean p2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->c0:Z

    .line 61
    .line 62
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 63
    .line 64
    .line 65
    const/16 p2, 0x9

    .line 66
    .line 67
    iget-object v1, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->d0:Landroid/os/Bundle;

    .line 68
    .line 69
    invoke-static {p1, p2, v1}, Lxg2;->a(Landroid/os/Parcel;ILandroid/os/Bundle;)V

    .line 70
    .line 71
    .line 72
    const/16 p2, 0xa

    .line 73
    .line 74
    invoke-static {p1, p2, v2}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 75
    .line 76
    .line 77
    iget-boolean p2, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->e0:Z

    .line 78
    .line 79
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 80
    .line 81
    .line 82
    const/16 p2, 0xb

    .line 83
    .line 84
    invoke-static {p1, p2, v2}, Lxg2;->j(Landroid/os/Parcel;II)V

    .line 85
    .line 86
    .line 87
    iget p0, p0, Lcom/google/android/gms/auth/api/identity/AuthorizationRequest;->f0:I

    .line 88
    .line 89
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeInt(I)V

    .line 90
    .line 91
    .line 92
    invoke-static {v0, p1}, Lxg2;->l(ILandroid/os/Parcel;)V

    .line 93
    .line 94
    .line 95
    return-void
.end method
