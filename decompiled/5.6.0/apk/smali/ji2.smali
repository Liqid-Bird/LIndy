.class public final Lji2;
.super Ljava/lang/Object;
.source "r8-map-id-f014a6a2d861ddefe1638fee7c5df9ca9df448a2910f4f22e0904a8c1206e9bf"


# static fields
.field public static j:Loo2;

.field public static final k:Lvo2;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:Lei2;

.field public final d:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

.field public final e:Llf1;

.field public final f:Llf1;

.field public final g:Ljava/lang/String;

.field public final h:I

.field public final i:Ljava/util/HashMap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-string v0, "optional-module-barcode"

    .line 2
    .line 3
    const-string v1, "com.google.android.gms.vision.barcode"

    .line 4
    .line 5
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const/4 v1, 0x0

    .line 10
    aget-object v1, v0, v1

    .line 11
    .line 12
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 13
    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    aget-object v1, v0, v1

    .line 17
    .line 18
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 19
    .line 20
    .line 21
    new-instance v1, Lvo2;

    .line 22
    .line 23
    invoke-direct {v1, v0}, Lvo2;-><init>([Ljava/lang/Object;)V

    .line 24
    .line 25
    .line 26
    sput-object v1, Lji2;->k:Lvo2;

    .line 27
    .line 28
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;Lei2;)V
    .locals 3

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/HashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lji2;->i:Ljava/util/HashMap;

    .line 10
    .line 11
    new-instance v0, Ljava/util/HashMap;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lji2;->a:Ljava/lang/String;

    .line 21
    .line 22
    invoke-static {p1}, Lcom/google/mlkit/common/sdkinternal/CommonUtils;->getAppVersion(Landroid/content/Context;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v0

    .line 26
    iput-object v0, p0, Lji2;->b:Ljava/lang/String;

    .line 27
    .line 28
    iput-object p2, p0, Lji2;->d:Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;

    .line 29
    .line 30
    iput-object p3, p0, Lji2;->c:Lei2;

    .line 31
    .line 32
    invoke-static {}, Lbj2;->n()V

    .line 33
    .line 34
    .line 35
    const-string p3, "vision-common"

    .line 36
    .line 37
    iput-object p3, p0, Lji2;->g:Ljava/lang/String;

    .line 38
    .line 39
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getInstance()Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    new-instance v1, Lde0;

    .line 44
    .line 45
    const/4 v2, 0x2

    .line 46
    invoke-direct {v1, v2, p0}, Lde0;-><init>(ILjava/lang/Object;)V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0, v1}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->scheduleCallable(Ljava/util/concurrent/Callable;)Llf1;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    iput-object v0, p0, Lji2;->e:Llf1;

    .line 54
    .line 55
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->getInstance()Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 60
    .line 61
    .line 62
    new-instance v1, Lhi2;

    .line 63
    .line 64
    const/4 v2, 0x0

    .line 65
    invoke-direct {v1, p2, v2}, Lhi2;-><init>(Lcom/google/mlkit/common/sdkinternal/SharedPrefManager;I)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {v0, v1}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->scheduleCallable(Ljava/util/concurrent/Callable;)Llf1;

    .line 69
    .line 70
    .line 71
    move-result-object p2

    .line 72
    iput-object p2, p0, Lji2;->f:Llf1;

    .line 73
    .line 74
    sget-object p2, Lji2;->k:Lvo2;

    .line 75
    .line 76
    invoke-virtual {p2, p3}, Lvo2;->containsKey(Ljava/lang/Object;)Z

    .line 77
    .line 78
    .line 79
    move-result v0

    .line 80
    if-eqz v0, :cond_0

    .line 81
    .line 82
    invoke-virtual {p2, p3}, Lvo2;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 83
    .line 84
    .line 85
    move-result-object p2

    .line 86
    check-cast p2, Ljava/lang/String;

    .line 87
    .line 88
    invoke-static {p1, p2, v2}, Lmy;->d(Landroid/content/Context;Ljava/lang/String;Z)I

    .line 89
    .line 90
    .line 91
    move-result p1

    .line 92
    goto :goto_0

    .line 93
    :cond_0
    const/4 p1, -0x1

    .line 94
    :goto_0
    iput p1, p0, Lji2;->h:I

    .line 95
    .line 96
    return-void
.end method


# virtual methods
.method public final a(Lwi2;Lyb2;)V
    .locals 10

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-object v2, p0, Lji2;->i:Ljava/util/HashMap;

    .line 6
    .line 7
    invoke-virtual {v2, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    if-nez v3, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    invoke-virtual {v2, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    check-cast v3, Ljava/lang/Long;

    .line 19
    .line 20
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    .line 21
    .line 22
    .line 23
    move-result-wide v3

    .line 24
    sub-long v3, v0, v3

    .line 25
    .line 26
    const-wide/16 v5, 0x7530

    .line 27
    .line 28
    cmp-long v3, v3, v5

    .line 29
    .line 30
    if-gtz v3, :cond_1

    .line 31
    .line 32
    return-void

    .line 33
    :cond_1
    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    invoke-virtual {v2, p2, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    iget v0, p1, Lwi2;->a:I

    .line 41
    .line 42
    iget v1, p1, Lwi2;->b:I

    .line 43
    .line 44
    iget v2, p1, Lwi2;->c:I

    .line 45
    .line 46
    iget v3, p1, Lwi2;->d:I

    .line 47
    .line 48
    iget v4, p1, Lwi2;->e:I

    .line 49
    .line 50
    iget-wide v5, p1, Lwi2;->f:J

    .line 51
    .line 52
    iget p1, p1, Lwi2;->g:I

    .line 53
    .line 54
    new-instance v7, Ldh1;

    .line 55
    .line 56
    const/16 v8, 0x8

    .line 57
    .line 58
    invoke-direct {v7, v8}, Ldh1;-><init>(I)V

    .line 59
    .line 60
    .line 61
    const/4 v8, -0x1

    .line 62
    const/16 v9, 0x11

    .line 63
    .line 64
    if-eq v0, v8, :cond_6

    .line 65
    .line 66
    const/16 v8, 0x23

    .line 67
    .line 68
    if-eq v0, v8, :cond_5

    .line 69
    .line 70
    const v8, 0x32315659

    .line 71
    .line 72
    .line 73
    if-eq v0, v8, :cond_4

    .line 74
    .line 75
    const/16 v8, 0x10

    .line 76
    .line 77
    if-eq v0, v8, :cond_3

    .line 78
    .line 79
    if-eq v0, v9, :cond_2

    .line 80
    .line 81
    sget-object v0, Lab2;->zza:Lab2;

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :cond_2
    sget-object v0, Lab2;->zzc:Lab2;

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :cond_3
    sget-object v0, Lab2;->zzb:Lab2;

    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_4
    sget-object v0, Lab2;->zzd:Lab2;

    .line 91
    .line 92
    goto :goto_1

    .line 93
    :cond_5
    sget-object v0, Lab2;->zze:Lab2;

    .line 94
    .line 95
    goto :goto_1

    .line 96
    :cond_6
    sget-object v0, Lab2;->zzg:Lab2;

    .line 97
    .line 98
    :goto_1
    iput-object v0, v7, Ldh1;->d:Ljava/lang/Object;

    .line 99
    .line 100
    const/4 v0, 0x1

    .line 101
    if-eq v1, v0, :cond_a

    .line 102
    .line 103
    const/4 v0, 0x2

    .line 104
    if-eq v1, v0, :cond_9

    .line 105
    .line 106
    const/4 v0, 0x3

    .line 107
    if-eq v1, v0, :cond_8

    .line 108
    .line 109
    const/4 v0, 0x4

    .line 110
    if-eq v1, v0, :cond_7

    .line 111
    .line 112
    sget-object v0, Llb2;->zzf:Llb2;

    .line 113
    .line 114
    goto :goto_2

    .line 115
    :cond_7
    sget-object v0, Llb2;->zze:Llb2;

    .line 116
    .line 117
    goto :goto_2

    .line 118
    :cond_8
    sget-object v0, Llb2;->zzd:Llb2;

    .line 119
    .line 120
    goto :goto_2

    .line 121
    :cond_9
    sget-object v0, Llb2;->zzc:Llb2;

    .line 122
    .line 123
    goto :goto_2

    .line 124
    :cond_a
    sget-object v0, Llb2;->zzb:Llb2;

    .line 125
    .line 126
    :goto_2
    iput-object v0, v7, Ldh1;->c:Ljava/lang/Object;

    .line 127
    .line 128
    const v0, 0x7fffffff

    .line 129
    .line 130
    .line 131
    and-int v1, v2, v0

    .line 132
    .line 133
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 134
    .line 135
    .line 136
    move-result-object v1

    .line 137
    iput-object v1, v7, Ldh1;->e:Ljava/lang/Object;

    .line 138
    .line 139
    and-int v1, v3, v0

    .line 140
    .line 141
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    iput-object v1, v7, Ldh1;->g:Ljava/lang/Object;

    .line 146
    .line 147
    and-int v1, v4, v0

    .line 148
    .line 149
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 150
    .line 151
    .line 152
    move-result-object v1

    .line 153
    iput-object v1, v7, Ldh1;->f:Ljava/lang/Object;

    .line 154
    .line 155
    const-wide v1, 0x7fffffffffffffffL

    .line 156
    .line 157
    .line 158
    .line 159
    .line 160
    and-long/2addr v1, v5

    .line 161
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 162
    .line 163
    .line 164
    move-result-object v1

    .line 165
    iput-object v1, v7, Ldh1;->b:Ljava/lang/Object;

    .line 166
    .line 167
    and-int/2addr p1, v0

    .line 168
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 169
    .line 170
    .line 171
    move-result-object p1

    .line 172
    iput-object p1, v7, Ldh1;->h:Ljava/lang/Object;

    .line 173
    .line 174
    new-instance p1, Lob2;

    .line 175
    .line 176
    invoke-direct {p1, v7}, Lob2;-><init>(Ldh1;)V

    .line 177
    .line 178
    .line 179
    new-instance v0, Le31;

    .line 180
    .line 181
    invoke-direct {v0, v9}, Le31;-><init>(I)V

    .line 182
    .line 183
    .line 184
    iput-object p1, v0, Le31;->X:Ljava/lang/Object;

    .line 185
    .line 186
    new-instance v3, Lyo1;

    .line 187
    .line 188
    invoke-direct {v3, v0}, Lyo1;-><init>(Le31;)V

    .line 189
    .line 190
    .line 191
    iget-object p1, p0, Lji2;->e:Llf1;

    .line 192
    .line 193
    invoke-virtual {p1}, Llf1;->g()Z

    .line 194
    .line 195
    .line 196
    move-result v0

    .line 197
    if-eqz v0, :cond_b

    .line 198
    .line 199
    invoke-virtual {p1}, Llf1;->f()Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object p1

    .line 203
    check-cast p1, Ljava/lang/String;

    .line 204
    .line 205
    :goto_3
    move-object v5, p1

    .line 206
    goto :goto_4

    .line 207
    :cond_b
    sget-object p1, Lfl0;->c:Lfl0;

    .line 208
    .line 209
    iget-object v0, p0, Lji2;->g:Ljava/lang/String;

    .line 210
    .line 211
    invoke-virtual {p1, v0}, Lfl0;->a(Ljava/lang/String;)Ljava/lang/String;

    .line 212
    .line 213
    .line 214
    move-result-object p1

    .line 215
    goto :goto_3

    .line 216
    :goto_4
    invoke-static {}, Lcom/google/mlkit/common/sdkinternal/MLTaskExecutor;->workerThreadExecutor()Ljava/util/concurrent/Executor;

    .line 217
    .line 218
    .line 219
    move-result-object p1

    .line 220
    new-instance v1, Lii2;

    .line 221
    .line 222
    const/4 v6, 0x0

    .line 223
    move-object v2, p0

    .line 224
    move-object v4, p2

    .line 225
    invoke-direct/range {v1 .. v6}, Lii2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    .line 226
    .line 227
    .line 228
    invoke-interface {p1, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 229
    .line 230
    .line 231
    return-void
.end method
