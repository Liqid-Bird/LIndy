.class public Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;
.super Lrn;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static y0:Z = false


# instance fields
.field public final o0:Lyc0;

.field public final p0:Lam0;

.field public q0:Z

.field public r0:Z

.field public s0:Z

.field public t0:Z

.field public u0:Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;

.field public v0:Z

.field public w0:I

.field public x0:Landroid/content/Intent;


# direct methods
.method public constructor <init>()V
    .locals 4

    .line 1
    invoke-direct {p0}, Lrn;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ly70;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Ly70;-><init>(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;)V

    .line 7
    .line 8
    .line 9
    new-instance v1, Lyc0;

    .line 10
    .line 11
    const/16 v2, 0xd

    .line 12
    .line 13
    invoke-direct {v1, v2, v0}, Lyc0;-><init>(ILjava/lang/Object;)V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 17
    .line 18
    new-instance v0, Lam0;

    .line 19
    .line 20
    invoke-direct {v0, p0}, Lam0;-><init>(Lyl0;)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->p0:Lam0;

    .line 24
    .line 25
    const/4 v0, 0x1

    .line 26
    iput-boolean v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->s0:Z

    .line 27
    .line 28
    iget-object v1, p0, Lrn;->Y:Ld3;

    .line 29
    .line 30
    iget-object v1, v1, Ld3;->X:Ljava/lang/Object;

    .line 31
    .line 32
    check-cast v1, Ld21;

    .line 33
    .line 34
    new-instance v2, Lln;

    .line 35
    .line 36
    invoke-direct {v2, v0, p0}, Lln;-><init>(ILjava/lang/Object;)V

    .line 37
    .line 38
    .line 39
    const-string v3, "android:support:lifecycle"

    .line 40
    .line 41
    invoke-virtual {v1, v3, v2}, Ld21;->c(Ljava/lang/String;Lf41;)V

    .line 42
    .line 43
    .line 44
    new-instance v1, Lx70;

    .line 45
    .line 46
    const/4 v2, 0x0

    .line 47
    invoke-direct {v1, p0, v2}, Lx70;-><init>(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;I)V

    .line 48
    .line 49
    .line 50
    iget-object v3, p0, Lrn;->d0:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 51
    .line 52
    invoke-virtual {v3, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    new-instance v1, Lx70;

    .line 56
    .line 57
    invoke-direct {v1, p0, v0}, Lx70;-><init>(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;I)V

    .line 58
    .line 59
    .line 60
    iget-object v3, p0, Lrn;->f0:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 61
    .line 62
    invoke-virtual {v3, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    new-instance v1, Lmn;

    .line 66
    .line 67
    invoke-direct {v1, p0, v0}, Lmn;-><init>(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;I)V

    .line 68
    .line 69
    .line 70
    iget-object v0, p0, Lrn;->W:Lto;

    .line 71
    .line 72
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 73
    .line 74
    .line 75
    iget-object v3, v0, Lto;->b:Lrn;

    .line 76
    .line 77
    if-eqz v3, :cond_0

    .line 78
    .line 79
    invoke-virtual {v1, v3}, Lmn;->a(Lrn;)V

    .line 80
    .line 81
    .line 82
    :cond_0
    iget-object v0, v0, Lto;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    .line 83
    .line 84
    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    .line 85
    .line 86
    .line 87
    iput-boolean v2, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->t0:Z

    .line 88
    .line 89
    return-void
.end method

.method public static j(Lk80;Lkl0;)Z
    .locals 4

    .line 1
    iget-object p0, p0, Lk80;->c:Lx0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lx0;->r()Ljava/util/List;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    const/4 v0, 0x0

    .line 12
    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 13
    .line 14
    .line 15
    move-result v1

    .line 16
    if-eqz v1, :cond_4

    .line 17
    .line 18
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    check-cast v1, Lw70;

    .line 23
    .line 24
    if-nez v1, :cond_1

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    iget-object v2, v1, Lw70;->o0:Ly70;

    .line 28
    .line 29
    if-nez v2, :cond_2

    .line 30
    .line 31
    const/4 v2, 0x0

    .line 32
    goto :goto_1

    .line 33
    :cond_2
    iget-object v2, v2, Ly70;->Z:Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;

    .line 34
    .line 35
    :goto_1
    if-eqz v2, :cond_3

    .line 36
    .line 37
    invoke-virtual {v1}, Lw70;->h()Lk80;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-static {v2, p1}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->j(Lk80;Lkl0;)Z

    .line 42
    .line 43
    .line 44
    move-result v2

    .line 45
    or-int/2addr v0, v2

    .line 46
    :cond_3
    iget-object v2, v1, Lw70;->H0:Lam0;

    .line 47
    .line 48
    iget-object v2, v2, Lam0;->b:Lkl0;

    .line 49
    .line 50
    sget-object v3, Lkl0;->STARTED:Lkl0;

    .line 51
    .line 52
    invoke-virtual {v2, v3}, Lkl0;->a(Lkl0;)Z

    .line 53
    .line 54
    .line 55
    move-result v2

    .line 56
    if-eqz v2, :cond_0

    .line 57
    .line 58
    iget-object v0, v1, Lw70;->H0:Lam0;

    .line 59
    .line 60
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 61
    .line 62
    .line 63
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 64
    .line 65
    .line 66
    const-string v1, "setCurrentState"

    .line 67
    .line 68
    invoke-virtual {v0, v1}, Lam0;->d(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    invoke-virtual {v0, p1}, Lam0;->f(Lkl0;)V

    .line 72
    .line 73
    .line 74
    const/4 v0, 0x1

    .line 75
    goto :goto_0

    .line 76
    :cond_4
    return v0
.end method


# virtual methods
.method public final dispatchPopulateAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 3

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->dump(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    if-eqz p4, :cond_5

    .line 5
    .line 6
    array-length v0, p4

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    goto :goto_1

    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    aget-object v0, p4, v0

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    sparse-switch v1, :sswitch_data_0

    .line 18
    .line 19
    .line 20
    goto :goto_1

    .line 21
    :sswitch_0
    const-string v1, "--autofill"

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-nez v0, :cond_1

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 31
    .line 32
    const/16 v1, 0x1a

    .line 33
    .line 34
    if-lt v0, v1, :cond_5

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :sswitch_1
    const-string v1, "--contentcapture"

    .line 38
    .line 39
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-nez v0, :cond_2

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_2
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 47
    .line 48
    const/16 v1, 0x1d

    .line 49
    .line 50
    if-lt v0, v1, :cond_5

    .line 51
    .line 52
    goto :goto_0

    .line 53
    :sswitch_2
    const-string v1, "--list-dumpables"

    .line 54
    .line 55
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-nez v0, :cond_3

    .line 60
    .line 61
    goto :goto_1

    .line 62
    :sswitch_3
    const-string v1, "--dump-dumpable"

    .line 63
    .line 64
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v0

    .line 68
    if-nez v0, :cond_3

    .line 69
    .line 70
    goto :goto_1

    .line 71
    :cond_3
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 72
    .line 73
    const/16 v1, 0x21

    .line 74
    .line 75
    if-lt v0, v1, :cond_5

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :sswitch_4
    const-string v1, "--translation"

    .line 79
    .line 80
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result v0

    .line 84
    if-nez v0, :cond_4

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_4
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 88
    .line 89
    const/16 v1, 0x1f

    .line 90
    .line 91
    if-lt v0, v1, :cond_5

    .line 92
    .line 93
    :goto_0
    return-void

    .line 94
    :cond_5
    :goto_1
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    const-string v0, "Local FragmentActivity "

    .line 98
    .line 99
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 100
    .line 101
    .line 102
    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    .line 107
    .line 108
    .line 109
    move-result-object v0

    .line 110
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    const-string v0, " State:"

    .line 114
    .line 115
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 116
    .line 117
    .line 118
    new-instance v0, Ljava/lang/StringBuilder;

    .line 119
    .line 120
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 121
    .line 122
    .line 123
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    const-string v1, "  "

    .line 127
    .line 128
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 129
    .line 130
    .line 131
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v0

    .line 135
    invoke-virtual {p3, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    const-string v1, "mCreated="

    .line 139
    .line 140
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 141
    .line 142
    .line 143
    iget-boolean v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->q0:Z

    .line 144
    .line 145
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    .line 146
    .line 147
    .line 148
    const-string v1, " mResumed="

    .line 149
    .line 150
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    iget-boolean v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->r0:Z

    .line 154
    .line 155
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    .line 156
    .line 157
    .line 158
    const-string v1, " mStopped="

    .line 159
    .line 160
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    iget-boolean v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->s0:Z

    .line 164
    .line 165
    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(Z)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {p0}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    .line 169
    .line 170
    .line 171
    move-result-object v1

    .line 172
    if-eqz v1, :cond_6

    .line 173
    .line 174
    new-instance v1, Ldk0;

    .line 175
    .line 176
    invoke-interface {p0}, Lam1;->f()Lzl1;

    .line 177
    .line 178
    .line 179
    move-result-object v2

    .line 180
    invoke-direct {v1, p0, v2}, Ldk0;-><init>(Lyl0;Lzl1;)V

    .line 181
    .line 182
    .line 183
    invoke-virtual {v1, v0, p3}, Ldk0;->s(Ljava/lang/String;Ljava/io/PrintWriter;)V

    .line 184
    .line 185
    .line 186
    :cond_6
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 187
    .line 188
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 189
    .line 190
    check-cast p0, Ly70;

    .line 191
    .line 192
    iget-object p0, p0, Ly70;->Y:Lk80;

    .line 193
    .line 194
    invoke-virtual {p0, p1, p2, p3, p4}, Lk80;->v(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    .line 195
    .line 196
    .line 197
    return-void

    .line 198
    nop

    .line 199
    :sswitch_data_0
    .sparse-switch
        -0x2673d6ef -> :sswitch_4
        0x5fd0f67 -> :sswitch_3
        0x1c2b8816 -> :sswitch_2
        0x4519f64d -> :sswitch_1
        0x56b9c952 -> :sswitch_0
    .end sparse-switch
.end method

.method public final k(Landroid/os/Bundle;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Lrn;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    iget-object p1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->p0:Lam0;

    .line 5
    .line 6
    sget-object v0, Ljl0;->ON_CREATE:Ljl0;

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Lam0;->e(Ljl0;)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 12
    .line 13
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p0, Ly70;

    .line 16
    .line 17
    iget-object p0, p0, Ly70;->Y:Lk80;

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    iput-boolean p1, p0, Lk80;->G:Z

    .line 21
    .line 22
    iput-boolean p1, p0, Lk80;->H:Z

    .line 23
    .line 24
    iget-object v0, p0, Lk80;->N:Ln80;

    .line 25
    .line 26
    iput-boolean p1, v0, Ln80;->h:Z

    .line 27
    .line 28
    const/4 p1, 0x1

    .line 29
    invoke-virtual {p0, p1}, Lk80;->u(I)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public final l()V
    .locals 1

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 5
    .line 6
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Ly70;

    .line 9
    .line 10
    iget-object v0, v0, Ly70;->Y:Lk80;

    .line 11
    .line 12
    invoke-virtual {v0}, Lk80;->l()V

    .line 13
    .line 14
    .line 15
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->p0:Lam0;

    .line 16
    .line 17
    sget-object v0, Ljl0;->ON_DESTROY:Ljl0;

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Lam0;->e(Ljl0;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method public final m()V
    .locals 8

    .line 1
    invoke-interface {p0}, Lam1;->f()Lzl1;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Le31;

    .line 6
    .line 7
    sget-object v2, Ltn0;->e:Lm80;

    .line 8
    .line 9
    invoke-direct {v1, v0, v2}, Le31;-><init>(Lzl1;Lyl1;)V

    .line 10
    .line 11
    .line 12
    const-class v0, Ltn0;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    if-eqz v2, :cond_9

    .line 19
    .line 20
    const-string v3, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    .line 21
    .line 22
    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    invoke-virtual {v1, v0, v2}, Le31;->d(Ljava/lang/Class;Ljava/lang/String;)Lxl1;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    check-cast v0, Ltn0;

    .line 31
    .line 32
    new-instance v1, Loe1;

    .line 33
    .line 34
    invoke-direct {v1, p0}, Loe1;-><init>(Ljava/lang/Object;)V

    .line 35
    .line 36
    .line 37
    iget-boolean v2, v0, Ltn0;->d:Z

    .line 38
    .line 39
    iget-object v3, v0, Ltn0;->c:Lbb1;

    .line 40
    .line 41
    if-nez v2, :cond_8

    .line 42
    .line 43
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    if-ne v2, v4, :cond_7

    .line 52
    .line 53
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 54
    .line 55
    .line 56
    iget-object v2, v3, Lbb1;->V:[I

    .line 57
    .line 58
    iget v4, v3, Lbb1;->X:I

    .line 59
    .line 60
    const/4 v5, 0x0

    .line 61
    invoke-static {v2, v4, v5}, Loo0;->a([III)I

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    if-ltz v2, :cond_0

    .line 66
    .line 67
    iget-object v4, v3, Lbb1;->W:[Ljava/lang/Object;

    .line 68
    .line 69
    aget-object v2, v4, v2

    .line 70
    .line 71
    sget-object v4, Lgu1;->a:Ljava/lang/Object;

    .line 72
    .line 73
    if-ne v2, v4, :cond_1

    .line 74
    .line 75
    :cond_0
    const/4 v2, 0x0

    .line 76
    :cond_1
    check-cast v2, Lrn0;

    .line 77
    .line 78
    if-nez v2, :cond_5

    .line 79
    .line 80
    const-string v2, "Object returned from onCreateLoader must not be a non-static inner member class: "

    .line 81
    .line 82
    const/4 v4, 0x1

    .line 83
    :try_start_0
    iput-boolean v4, v0, Ltn0;->d:Z

    .line 84
    .line 85
    new-instance v4, Lar1;

    .line 86
    .line 87
    sget-object v6, Lfp1;->b:Ljava/util/Set;

    .line 88
    .line 89
    monitor-enter v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 90
    :try_start_1
    monitor-exit v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 91
    :try_start_2
    invoke-direct {v4, p0, v6}, Lar1;-><init>(Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;Ljava/util/Set;)V

    .line 92
    .line 93
    .line 94
    const-class v6, Lar1;

    .line 95
    .line 96
    invoke-virtual {v6}, Ljava/lang/Class;->isMemberClass()Z

    .line 97
    .line 98
    .line 99
    move-result v7

    .line 100
    if-eqz v7, :cond_3

    .line 101
    .line 102
    invoke-virtual {v6}, Ljava/lang/Class;->getModifiers()I

    .line 103
    .line 104
    .line 105
    move-result v6

    .line 106
    invoke-static {v6}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    .line 107
    .line 108
    .line 109
    move-result v6

    .line 110
    if-eqz v6, :cond_2

    .line 111
    .line 112
    goto :goto_0

    .line 113
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 114
    .line 115
    new-instance v1, Ljava/lang/StringBuilder;

    .line 116
    .line 117
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 121
    .line 122
    .line 123
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v1

    .line 127
    invoke-direct {p0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 128
    .line 129
    .line 130
    throw p0

    .line 131
    :catchall_0
    move-exception p0

    .line 132
    goto :goto_1

    .line 133
    :cond_3
    :goto_0
    new-instance v2, Lrn0;

    .line 134
    .line 135
    invoke-direct {v2, v4}, Lrn0;-><init>(Lar1;)V

    .line 136
    .line 137
    .line 138
    invoke-virtual {v3, v5, v2}, Lbb1;->a(ILjava/lang/Object;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 139
    .line 140
    .line 141
    iput-boolean v5, v0, Ltn0;->d:Z

    .line 142
    .line 143
    new-instance v0, Lsn0;

    .line 144
    .line 145
    iget-object v3, v2, Lrn0;->l:Lar1;

    .line 146
    .line 147
    invoke-direct {v0, v3, v1}, Lsn0;-><init>(Lar1;Loe1;)V

    .line 148
    .line 149
    .line 150
    invoke-virtual {v2, p0, v0}, Lyr0;->e(Lyl0;Lmt0;)V

    .line 151
    .line 152
    .line 153
    iget-object v1, v2, Lrn0;->n:Lsn0;

    .line 154
    .line 155
    if-eqz v1, :cond_4

    .line 156
    .line 157
    invoke-virtual {v2, v1}, Lrn0;->j(Lmt0;)V

    .line 158
    .line 159
    .line 160
    :cond_4
    iput-object p0, v2, Lrn0;->m:Lyl0;

    .line 161
    .line 162
    iput-object v0, v2, Lrn0;->n:Lsn0;

    .line 163
    .line 164
    goto :goto_2

    .line 165
    :catchall_1
    move-exception p0

    .line 166
    :try_start_3
    monitor-exit v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 167
    :try_start_4
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 168
    :goto_1
    iput-boolean v5, v0, Ltn0;->d:Z

    .line 169
    .line 170
    throw p0

    .line 171
    :cond_5
    new-instance v0, Lsn0;

    .line 172
    .line 173
    iget-object v3, v2, Lrn0;->l:Lar1;

    .line 174
    .line 175
    invoke-direct {v0, v3, v1}, Lsn0;-><init>(Lar1;Loe1;)V

    .line 176
    .line 177
    .line 178
    invoke-virtual {v2, p0, v0}, Lyr0;->e(Lyl0;Lmt0;)V

    .line 179
    .line 180
    .line 181
    iget-object v1, v2, Lrn0;->n:Lsn0;

    .line 182
    .line 183
    if-eqz v1, :cond_6

    .line 184
    .line 185
    invoke-virtual {v2, v1}, Lrn0;->j(Lmt0;)V

    .line 186
    .line 187
    .line 188
    :cond_6
    iput-object p0, v2, Lrn0;->m:Lyl0;

    .line 189
    .line 190
    iput-object v0, v2, Lrn0;->n:Lsn0;

    .line 191
    .line 192
    :goto_2
    sput-boolean v5, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->y0:Z

    .line 193
    .line 194
    return-void

    .line 195
    :cond_7
    const-string p0, "initLoader must be called on the main thread"

    .line 196
    .line 197
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 198
    .line 199
    .line 200
    return-void

    .line 201
    :cond_8
    const-string p0, "Called while creating a loader"

    .line 202
    .line 203
    invoke-static {p0}, Lb5;->g(Ljava/lang/String;)V

    .line 204
    .line 205
    .line 206
    return-void

    .line 207
    :cond_9
    const-string p0, "Local and anonymous classes can not be ViewModels"

    .line 208
    .line 209
    invoke-static {p0}, Lb5;->v(Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    return-void
.end method

.method public final n(I)V
    .locals 2

    .line 1
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    invoke-direct {v0, p1, v1, v1, v1}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;Landroid/app/PendingIntent;Lmo;)V

    .line 5
    .line 6
    .line 7
    new-instance p1, Landroid/content/Intent;

    .line 8
    .line 9
    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 10
    .line 11
    .line 12
    const-string v1, "googleSignInStatus"

    .line 13
    .line 14
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 15
    .line 16
    .line 17
    const/4 v0, 0x0

    .line 18
    invoke-virtual {p0, v0, p1}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 19
    .line 20
    .line 21
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 22
    .line 23
    .line 24
    sput-boolean v0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->y0:Z

    .line 25
    .line 26
    return-void
.end method

.method public final onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->t0:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    const/4 v0, 0x0

    .line 7
    invoke-virtual {p0, v0}, Landroid/app/Activity;->setResult(I)V

    .line 8
    .line 9
    .line 10
    const v0, 0xa002

    .line 11
    .line 12
    .line 13
    if-eq p1, v0, :cond_1

    .line 14
    .line 15
    :goto_0
    return-void

    .line 16
    :cond_1
    const/16 p1, 0x8

    .line 17
    .line 18
    if-eqz p3, :cond_6

    .line 19
    .line 20
    const-string v0, "signInAccount"

    .line 21
    .line 22
    const-class v1, Lcom/google/android/gms/auth/api/signin/SignInAccount;

    .line 23
    .line 24
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 25
    .line 26
    const/16 v3, 0x22

    .line 27
    .line 28
    if-lt v2, v3, :cond_2

    .line 29
    .line 30
    invoke-static {p3}, Lka;->d(Landroid/content/Intent;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    goto :goto_1

    .line 35
    :cond_2
    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {v1, v0}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v1

    .line 43
    if-eqz v1, :cond_3

    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_3
    const/4 v0, 0x0

    .line 47
    :goto_1
    check-cast v0, Lcom/google/android/gms/auth/api/signin/SignInAccount;

    .line 48
    .line 49
    if-eqz v0, :cond_4

    .line 50
    .line 51
    iget-object v0, v0, Lcom/google/android/gms/auth/api/signin/SignInAccount;->W:Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;

    .line 52
    .line 53
    if-eqz v0, :cond_4

    .line 54
    .line 55
    invoke-static {p0}, Lmr1;->H(Landroid/content/Context;)Lmr1;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    iget-object p1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->u0:Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;

    .line 60
    .line 61
    iget-object p1, p1, Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;->W:Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;

    .line 62
    .line 63
    monitor-enter v1

    .line 64
    :try_start_0
    iget-object v2, v1, Lmr1;->W:Ljava/lang/Object;

    .line 65
    .line 66
    check-cast v2, Lcc1;

    .line 67
    .line 68
    invoke-virtual {v2, v0, p1}, Lcc1;->c(Lcom/google/android/gms/auth/api/signin/GoogleSignInAccount;Lcom/google/android/gms/auth/api/signin/GoogleSignInOptions;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    .line 70
    .line 71
    monitor-exit v1

    .line 72
    const-string p1, "signInAccount"

    .line 73
    .line 74
    invoke-virtual {p3, p1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    const-string p1, "googleSignInAccount"

    .line 78
    .line 79
    invoke-virtual {p3, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 80
    .line 81
    .line 82
    const/4 p1, 0x1

    .line 83
    iput-boolean p1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->v0:Z

    .line 84
    .line 85
    iput p2, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->w0:I

    .line 86
    .line 87
    iput-object p3, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->x0:Landroid/content/Intent;

    .line 88
    .line 89
    invoke-virtual {p0}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->m()V

    .line 90
    .line 91
    .line 92
    return-void

    .line 93
    :catchall_0
    move-exception p0

    .line 94
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 95
    throw p0

    .line 96
    :cond_4
    const-string p2, "errorCode"

    .line 97
    .line 98
    invoke-virtual {p3, p2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    .line 99
    .line 100
    .line 101
    move-result p2

    .line 102
    if-eqz p2, :cond_6

    .line 103
    .line 104
    const-string p2, "errorCode"

    .line 105
    .line 106
    invoke-virtual {p3, p2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    .line 107
    .line 108
    .line 109
    move-result p1

    .line 110
    const/16 p2, 0xd

    .line 111
    .line 112
    if-ne p1, p2, :cond_5

    .line 113
    .line 114
    const/16 p1, 0x30d5

    .line 115
    .line 116
    :cond_5
    invoke-virtual {p0, p1}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->n(I)V

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :cond_6
    invoke-virtual {p0, p1}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->n(I)V

    .line 121
    .line 122
    .line 123
    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 1
    invoke-virtual {p0, p1}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->k(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    const/16 v2, 0x30d4

    .line 13
    .line 14
    const-string v3, "AuthSignInClient"

    .line 15
    .line 16
    if-nez v1, :cond_0

    .line 17
    .line 18
    const-string p1, "Null action"

    .line 19
    .line 20
    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 21
    .line 22
    .line 23
    invoke-virtual {p0, v2}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->n(I)V

    .line 24
    .line 25
    .line 26
    return-void

    .line 27
    :cond_0
    const-string v4, "com.google.android.gms.auth.NO_IMPL"

    .line 28
    .line 29
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v4

    .line 33
    if-eqz v4, :cond_1

    .line 34
    .line 35
    const-string p1, "Action not implemented"

    .line 36
    .line 37
    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 38
    .line 39
    .line 40
    invoke-virtual {p0, v2}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->n(I)V

    .line 41
    .line 42
    .line 43
    return-void

    .line 44
    :cond_1
    const-string v2, "com.google.android.gms.auth.GOOGLE_SIGN_IN"

    .line 45
    .line 46
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    if-nez v4, :cond_2

    .line 51
    .line 52
    const-string v4, "com.google.android.gms.auth.APPAUTH_SIGN_IN"

    .line 53
    .line 54
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 55
    .line 56
    .line 57
    move-result v4

    .line 58
    if-nez v4, :cond_2

    .line 59
    .line 60
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object p1

    .line 64
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p1

    .line 68
    const-string v0, "Unknown action: "

    .line 69
    .line 70
    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p1

    .line 74
    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 78
    .line 79
    .line 80
    return-void

    .line 81
    :cond_2
    const-string v4, "config"

    .line 82
    .line 83
    invoke-virtual {v0, v4}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    const/4 v5, 0x0

    .line 88
    if-nez v0, :cond_3

    .line 89
    .line 90
    const-string p1, "Activity started with no configuration."

    .line 91
    .line 92
    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    .line 94
    .line 95
    invoke-virtual {p0, v5}, Landroid/app/Activity;->setResult(I)V

    .line 96
    .line 97
    .line 98
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 99
    .line 100
    .line 101
    return-void

    .line 102
    :cond_3
    const-class v6, Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;

    .line 103
    .line 104
    invoke-static {v0, v4, v6}, Lpw1;->a(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    check-cast v0, Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;

    .line 109
    .line 110
    if-nez v0, :cond_4

    .line 111
    .line 112
    const-string p1, "Activity started with invalid configuration."

    .line 113
    .line 114
    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    .line 116
    .line 117
    invoke-virtual {p0, v5}, Landroid/app/Activity;->setResult(I)V

    .line 118
    .line 119
    .line 120
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 121
    .line 122
    .line 123
    return-void

    .line 124
    :cond_4
    iput-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->u0:Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;

    .line 125
    .line 126
    if-nez p1, :cond_7

    .line 127
    .line 128
    sget-boolean p1, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->y0:Z

    .line 129
    .line 130
    if-eqz p1, :cond_5

    .line 131
    .line 132
    invoke-virtual {p0, v5}, Landroid/app/Activity;->setResult(I)V

    .line 133
    .line 134
    .line 135
    const/16 p1, 0x30d6

    .line 136
    .line 137
    invoke-virtual {p0, p1}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->n(I)V

    .line 138
    .line 139
    .line 140
    return-void

    .line 141
    :cond_5
    const/4 p1, 0x1

    .line 142
    sput-boolean p1, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->y0:Z

    .line 143
    .line 144
    new-instance v0, Landroid/content/Intent;

    .line 145
    .line 146
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    move-result v1

    .line 153
    if-eqz v1, :cond_6

    .line 154
    .line 155
    const-string v1, "com.google.android.gms"

    .line 156
    .line 157
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 158
    .line 159
    .line 160
    goto :goto_0

    .line 161
    :cond_6
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 166
    .line 167
    .line 168
    :goto_0
    iget-object v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->u0:Lcom/google/android/gms/auth/api/signin/internal/SignInConfiguration;

    .line 169
    .line 170
    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 171
    .line 172
    .line 173
    const v1, 0xa002

    .line 174
    .line 175
    .line 176
    :try_start_0
    invoke-virtual {p0, v0, v1}, Lrn;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 177
    .line 178
    .line 179
    return-void

    .line 180
    :catch_0
    iput-boolean p1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->t0:Z

    .line 181
    .line 182
    const-string p1, "Could not launch sign in Intent. Google Play Service is probably being updated..."

    .line 183
    .line 184
    invoke-static {v3, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    .line 186
    .line 187
    const/16 p1, 0x11

    .line 188
    .line 189
    invoke-virtual {p0, p1}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->n(I)V

    .line 190
    .line 191
    .line 192
    return-void

    .line 193
    :cond_7
    const-string v0, "signingInGoogleApiClients"

    .line 194
    .line 195
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;)Z

    .line 196
    .line 197
    .line 198
    move-result v0

    .line 199
    iput-boolean v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->v0:Z

    .line 200
    .line 201
    if-eqz v0, :cond_9

    .line 202
    .line 203
    const-string v0, "signInResultCode"

    .line 204
    .line 205
    invoke-virtual {p1, v0}, Landroid/os/BaseBundle;->getInt(Ljava/lang/String;)I

    .line 206
    .line 207
    .line 208
    move-result v0

    .line 209
    iput v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->w0:I

    .line 210
    .line 211
    const-string v0, "signInResultData"

    .line 212
    .line 213
    const-class v1, Landroid/content/Intent;

    .line 214
    .line 215
    invoke-static {p1, v0, v1}, Lpw1;->a(Landroid/os/Bundle;Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    .line 216
    .line 217
    .line 218
    move-result-object p1

    .line 219
    check-cast p1, Landroid/content/Intent;

    .line 220
    .line 221
    if-nez p1, :cond_8

    .line 222
    .line 223
    const-string p1, "Sign in result data cannot be null"

    .line 224
    .line 225
    invoke-static {v3, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    .line 227
    .line 228
    invoke-virtual {p0, v5}, Landroid/app/Activity;->setResult(I)V

    .line 229
    .line 230
    .line 231
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    .line 232
    .line 233
    .line 234
    return-void

    .line 235
    :cond_8
    iput-object p1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->x0:Landroid/content/Intent;

    .line 236
    .line 237
    invoke-virtual {p0}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->m()V

    .line 238
    .line 239
    .line 240
    :cond_9
    return-void
.end method

.method public final onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 1

    .line 26
    iget-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 27
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    check-cast v0, Ly70;

    .line 28
    iget-object v0, v0, Ly70;->Y:Lk80;

    .line 29
    iget-object v0, v0, Lk80;->f:La80;

    .line 30
    invoke-virtual {v0, p1, p2, p3, p4}, La80;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object v0

    .line 31
    check-cast v0, Lz70;

    if-nez v0, :cond_0

    .line 32
    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/Activity;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    move-result-object p0

    return-object p0

    :cond_0
    return-object v0
.end method

.method public final onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 2
    .line 3
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 4
    .line 5
    check-cast v0, Ly70;

    .line 6
    .line 7
    iget-object v0, v0, Ly70;->Y:Lk80;

    .line 8
    .line 9
    iget-object v0, v0, Lk80;->f:La80;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-virtual {v0, v1, p1, p2, p3}, La80;->onCreateView(Landroid/view/View;Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    check-cast v0, Lz70;

    .line 17
    .line 18
    if-nez v0, :cond_0

    .line 19
    .line 20
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onCreateView(Ljava/lang/String;Landroid/content/Context;Landroid/util/AttributeSet;)Landroid/view/View;

    .line 21
    .line 22
    .line 23
    move-result-object p0

    .line 24
    return-object p0

    .line 25
    :cond_0
    return-object v0
.end method

.method public final onDestroy()V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->l()V

    .line 2
    .line 3
    .line 4
    const/4 p0, 0x0

    .line 5
    sput-boolean p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->y0:Z

    .line 6
    .line 7
    return-void
.end method

.method public final onMenuItemSelected(ILandroid/view/MenuItem;)Z
    .locals 0

    .line 1
    invoke-super {p0, p1, p2}, Lrn;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    if-eqz p2, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p2, 0x6

    .line 10
    if-ne p1, p2, :cond_1

    .line 11
    .line 12
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 13
    .line 14
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 15
    .line 16
    check-cast p0, Ly70;

    .line 17
    .line 18
    iget-object p0, p0, Ly70;->Y:Lk80;

    .line 19
    .line 20
    invoke-virtual {p0}, Lk80;->j()Z

    .line 21
    .line 22
    .line 23
    move-result p0

    .line 24
    return p0

    .line 25
    :cond_1
    const/4 p0, 0x0

    .line 26
    return p0
.end method

.method public final onPause()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    iput-boolean v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->r0:Z

    .line 6
    .line 7
    iget-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 8
    .line 9
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v0, Ly70;

    .line 12
    .line 13
    iget-object v0, v0, Ly70;->Y:Lk80;

    .line 14
    .line 15
    const/4 v1, 0x5

    .line 16
    invoke-virtual {v0, v1}, Lk80;->u(I)V

    .line 17
    .line 18
    .line 19
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->p0:Lam0;

    .line 20
    .line 21
    sget-object v0, Ljl0;->ON_PAUSE:Ljl0;

    .line 22
    .line 23
    invoke-virtual {p0, v0}, Lam0;->e(Ljl0;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method public final onPostResume()V
    .locals 2

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onPostResume()V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->p0:Lam0;

    .line 5
    .line 6
    sget-object v1, Ljl0;->ON_RESUME:Ljl0;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Lam0;->e(Ljl0;)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 12
    .line 13
    iget-object p0, p0, Lyc0;->W:Ljava/lang/Object;

    .line 14
    .line 15
    check-cast p0, Ly70;

    .line 16
    .line 17
    iget-object p0, p0, Ly70;->Y:Lk80;

    .line 18
    .line 19
    const/4 v0, 0x0

    .line 20
    iput-boolean v0, p0, Lk80;->G:Z

    .line 21
    .line 22
    iput-boolean v0, p0, Lk80;->H:Z

    .line 23
    .line 24
    iget-object v1, p0, Lk80;->N:Ln80;

    .line 25
    .line 26
    iput-boolean v0, v1, Ln80;->h:Z

    .line 27
    .line 28
    const/4 v0, 0x7

    .line 29
    invoke-virtual {p0, v0}, Lk80;->u(I)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public final onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lyc0;->C()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0, p1, p2, p3}, Lrn;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public final onResume()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lyc0;->C()V

    .line 4
    .line 5
    .line 6
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 7
    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    iput-boolean v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->r0:Z

    .line 11
    .line 12
    iget-object p0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 13
    .line 14
    check-cast p0, Ly70;

    .line 15
    .line 16
    iget-object p0, p0, Ly70;->Y:Lk80;

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Lk80;->z(Z)Z

    .line 19
    .line 20
    .line 21
    return-void
.end method

.method public final onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    invoke-super {p0, p1}, Lrn;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    const-string v0, "signingInGoogleApiClients"

    .line 5
    .line 6
    iget-boolean v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->v0:Z

    .line 7
    .line 8
    invoke-virtual {p1, v0, v1}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    .line 9
    .line 10
    .line 11
    iget-boolean v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->v0:Z

    .line 12
    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->w0:I

    .line 16
    .line 17
    const-string v1, "signInResultCode"

    .line 18
    .line 19
    invoke-virtual {p1, v1, v0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    .line 20
    .line 21
    .line 22
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->x0:Landroid/content/Intent;

    .line 23
    .line 24
    const-string v0, "signInResultData"

    .line 25
    .line 26
    invoke-virtual {p1, v0, p0}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 27
    .line 28
    .line 29
    :cond_0
    return-void
.end method

.method public final onStart()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lyc0;->C()V

    .line 4
    .line 5
    .line 6
    iget-object v0, v0, Lyc0;->W:Ljava/lang/Object;

    .line 7
    .line 8
    check-cast v0, Ly70;

    .line 9
    .line 10
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 11
    .line 12
    .line 13
    const/4 v1, 0x0

    .line 14
    iput-boolean v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->s0:Z

    .line 15
    .line 16
    iget-boolean v2, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->q0:Z

    .line 17
    .line 18
    const/4 v3, 0x1

    .line 19
    if-nez v2, :cond_0

    .line 20
    .line 21
    iput-boolean v3, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->q0:Z

    .line 22
    .line 23
    iget-object v2, v0, Ly70;->Y:Lk80;

    .line 24
    .line 25
    iput-boolean v1, v2, Lk80;->G:Z

    .line 26
    .line 27
    iput-boolean v1, v2, Lk80;->H:Z

    .line 28
    .line 29
    iget-object v4, v2, Lk80;->N:Ln80;

    .line 30
    .line 31
    iput-boolean v1, v4, Ln80;->h:Z

    .line 32
    .line 33
    const/4 v4, 0x4

    .line 34
    invoke-virtual {v2, v4}, Lk80;->u(I)V

    .line 35
    .line 36
    .line 37
    :cond_0
    iget-object v2, v0, Ly70;->Y:Lk80;

    .line 38
    .line 39
    invoke-virtual {v2, v3}, Lk80;->z(Z)Z

    .line 40
    .line 41
    .line 42
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->p0:Lam0;

    .line 43
    .line 44
    sget-object v2, Ljl0;->ON_START:Ljl0;

    .line 45
    .line 46
    invoke-virtual {p0, v2}, Lam0;->e(Ljl0;)V

    .line 47
    .line 48
    .line 49
    iget-object p0, v0, Ly70;->Y:Lk80;

    .line 50
    .line 51
    iput-boolean v1, p0, Lk80;->G:Z

    .line 52
    .line 53
    iput-boolean v1, p0, Lk80;->H:Z

    .line 54
    .line 55
    iget-object v0, p0, Lk80;->N:Ln80;

    .line 56
    .line 57
    iput-boolean v1, v0, Ln80;->h:Z

    .line 58
    .line 59
    const/4 v0, 0x5

    .line 60
    invoke-virtual {p0, v0}, Lk80;->u(I)V

    .line 61
    .line 62
    .line 63
    return-void
.end method

.method public final onStateNotSaved()V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 2
    .line 3
    invoke-virtual {p0}, Lyc0;->C()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onStop()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->s0:Z

    .line 6
    .line 7
    :cond_0
    iget-object v1, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->o0:Lyc0;

    .line 8
    .line 9
    iget-object v2, v1, Lyc0;->W:Ljava/lang/Object;

    .line 10
    .line 11
    check-cast v2, Ly70;

    .line 12
    .line 13
    iget-object v2, v2, Ly70;->Y:Lk80;

    .line 14
    .line 15
    sget-object v3, Lkl0;->CREATED:Lkl0;

    .line 16
    .line 17
    invoke-static {v2, v3}, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->j(Lk80;Lkl0;)Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    if-nez v2, :cond_0

    .line 22
    .line 23
    iget-object v1, v1, Lyc0;->W:Ljava/lang/Object;

    .line 24
    .line 25
    check-cast v1, Ly70;

    .line 26
    .line 27
    iget-object v1, v1, Ly70;->Y:Lk80;

    .line 28
    .line 29
    iput-boolean v0, v1, Lk80;->H:Z

    .line 30
    .line 31
    iget-object v2, v1, Lk80;->N:Ln80;

    .line 32
    .line 33
    iput-boolean v0, v2, Ln80;->h:Z

    .line 34
    .line 35
    const/4 v0, 0x4

    .line 36
    invoke-virtual {v1, v0}, Lk80;->u(I)V

    .line 37
    .line 38
    .line 39
    iget-object p0, p0, Lcom/google/android/gms/auth/api/signin/internal/SignInHubActivity;->p0:Lam0;

    .line 40
    .line 41
    sget-object v0, Ljl0;->ON_STOP:Ljl0;

    .line 42
    .line 43
    invoke-virtual {p0, v0}, Lam0;->e(Ljl0;)V

    .line 44
    .line 45
    .line 46
    return-void
.end method
