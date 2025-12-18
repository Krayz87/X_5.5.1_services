.class public Lcom/android/server/location/AppOpsHelper;
.super Ljava/lang/Object;
.source "AppOpsHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;
    }
.end annotation


# instance fields
.field private mAppOps:Landroid/app/AppOpsManager;

.field private final mContext:Landroid/content/Context;

.field private final mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .line 64
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    iput-object p1, p0, Lcom/android/server/location/AppOpsHelper;->mContext:Landroid/content/Context;

    .line 66
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 67
    return-void
.end method

.method static synthetic access$000(Lcom/android/server/location/AppOpsHelper;Ljava/lang/String;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/location/AppOpsHelper;
    .param p1, "x1"    # Ljava/lang/String;

    .line 44
    invoke-direct {p0, p1}, Lcom/android/server/location/AppOpsHelper;->onAppOpChanged(Ljava/lang/String;)V

    return-void
.end method

.method private noteOpNoThrow(ILcom/android/server/location/CallerIdentity;)Z
    .locals 11
    .param p1, "appOp"    # I
    .param p2, "callerIdentity"    # Lcom/android/server/location/CallerIdentity;

    .line 265
    monitor-enter p0

    .line 266
    :try_start_0
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkState(Z)V

    .line 267
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 269
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 271
    .local v3, "identity":J
    :try_start_1
    iget-object v5, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    iget v7, p2, Lcom/android/server/location/CallerIdentity;->uid:I

    iget-object v8, p2, Lcom/android/server/location/CallerIdentity;->packageName:Ljava/lang/String;

    iget-object v9, p2, Lcom/android/server/location/CallerIdentity;->featureId:Ljava/lang/String;

    iget-object v10, p2, Lcom/android/server/location/CallerIdentity;->listenerId:Ljava/lang/String;

    move v6, p1

    invoke-virtual/range {v5 .. v10}, Landroid/app/AppOpsManager;->noteOpNoThrow(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 278
    :goto_1
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 271
    return v1

    .line 278
    :catchall_0
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 279
    throw v0

    .line 267
    .end local v3    # "identity":J
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method private onAppOpChanged(Ljava/lang/String;)V
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;

    .line 91
    sget-boolean v0, Lcom/android/server/location/LocationManagerService;->D:Z

    if-eqz v0, :cond_0

    .line 92
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "location appop changed for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "LocationManagerService"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    :cond_0
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;

    .line 96
    .local v1, "listener":Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;
    invoke-interface {v1, p1}, Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;->onAppOpsChanged(Ljava/lang/String;)V

    .line 97
    .end local v1    # "listener":Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;
    goto :goto_0

    .line 98
    :cond_1
    return-void
.end method

.method private startLocationMonitoring(ILcom/android/server/location/CallerIdentity;)Z
    .locals 12
    .param p1, "appOp"    # I
    .param p2, "callerIdentity"    # Lcom/android/server/location/CallerIdentity;

    .line 229
    monitor-enter p0

    .line 230
    :try_start_0
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkState(Z)V

    .line 231
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 233
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 235
    .local v3, "identity":J
    :try_start_1
    iget-object v5, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    iget v7, p2, Lcom/android/server/location/CallerIdentity;->uid:I

    iget-object v8, p2, Lcom/android/server/location/CallerIdentity;->packageName:Ljava/lang/String;

    const/4 v9, 0x0

    iget-object v10, p2, Lcom/android/server/location/CallerIdentity;->featureId:Ljava/lang/String;

    iget-object v11, p2, Lcom/android/server/location/CallerIdentity;->listenerId:Ljava/lang/String;

    move v6, p1

    invoke-virtual/range {v5 .. v11}, Landroid/app/AppOpsManager;->startOpNoThrow(IILjava/lang/String;ZLjava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 243
    :goto_1
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 235
    return v1

    .line 243
    :catchall_0
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 244
    throw v0

    .line 231
    .end local v3    # "identity":J
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method private stopLocationMonitoring(ILcom/android/server/location/CallerIdentity;)V
    .locals 6
    .param p1, "appOp"    # I
    .param p2, "callerIdentity"    # Lcom/android/server/location/CallerIdentity;

    .line 248
    monitor-enter p0

    .line 249
    :try_start_0
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkState(Z)V

    .line 250
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 252
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v0

    .line 254
    .local v0, "identity":J
    :try_start_1
    iget-object v2, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    iget v3, p2, Lcom/android/server/location/CallerIdentity;->uid:I

    iget-object v4, p2, Lcom/android/server/location/CallerIdentity;->packageName:Ljava/lang/String;

    iget-object v5, p2, Lcom/android/server/location/CallerIdentity;->featureId:Ljava/lang/String;

    invoke-virtual {v2, p1, v3, v4, v5}, Landroid/app/AppOpsManager;->finishOp(IILjava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 260
    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 261
    nop

    .line 262
    return-void

    .line 260
    :catchall_0
    move-exception v2

    invoke-static {v0, v1}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 261
    throw v2

    .line 250
    .end local v0    # "identity":J
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method


# virtual methods
.method public addListener(Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;

    .line 104
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    .line 105
    return-void
.end method

.method public checkLocationAccess(Lcom/android/server/location/CallerIdentity;)Z
    .locals 8
    .param p1, "callerIdentity"    # Lcom/android/server/location/CallerIdentity;

    .line 123
    monitor-enter p0

    .line 124
    :try_start_0
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkState(Z)V

    .line 125
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 127
    iget v0, p1, Lcom/android/server/location/CallerIdentity;->permissionLevel:I

    if-nez v0, :cond_1

    .line 128
    return v2

    .line 131
    :cond_1
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 133
    .local v3, "identity":J
    :try_start_1
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mContext:Landroid/content/Context;

    iget v5, p1, Lcom/android/server/location/CallerIdentity;->permissionLevel:I

    .line 134
    invoke-static {v5}, Lcom/android/server/location/CallerIdentity;->asPermission(I)Ljava/lang/String;

    move-result-object v5

    iget v6, p1, Lcom/android/server/location/CallerIdentity;->pid:I

    iget v7, p1, Lcom/android/server/location/CallerIdentity;->uid:I

    .line 133
    invoke-virtual {v0, v5, v6, v7}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_2

    .line 136
    nop

    .line 144
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 136
    return v2

    .line 139
    :cond_2
    :try_start_2
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    iget v5, p1, Lcom/android/server/location/CallerIdentity;->permissionLevel:I

    .line 140
    invoke-static {v5}, Lcom/android/server/location/CallerIdentity;->asAppOp(I)I

    move-result v5

    iget v6, p1, Lcom/android/server/location/CallerIdentity;->uid:I

    iget-object v7, p1, Lcom/android/server/location/CallerIdentity;->packageName:Ljava/lang/String;

    .line 139
    invoke-virtual {v0, v5, v6, v7}, Landroid/app/AppOpsManager;->checkOpNoThrow(IILjava/lang/String;)I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    move v1, v2

    .line 144
    :goto_1
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 139
    return v1

    .line 144
    :catchall_0
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 145
    throw v0

    .line 125
    .end local v3    # "identity":J
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method public noteLocationAccess(Lcom/android/server/location/CallerIdentity;)Z
    .locals 7
    .param p1, "callerIdentity"    # Lcom/android/server/location/CallerIdentity;

    .line 154
    iget v0, p1, Lcom/android/server/location/CallerIdentity;->permissionLevel:I

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 155
    return v1

    .line 158
    :cond_0
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 160
    .local v2, "identity":J
    :try_start_0
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mContext:Landroid/content/Context;

    iget v4, p1, Lcom/android/server/location/CallerIdentity;->permissionLevel:I

    .line 161
    invoke-static {v4}, Lcom/android/server/location/CallerIdentity;->asPermission(I)Ljava/lang/String;

    move-result-object v4

    iget v5, p1, Lcom/android/server/location/CallerIdentity;->pid:I

    iget v6, p1, Lcom/android/server/location/CallerIdentity;->uid:I

    .line 160
    invoke-virtual {v0, v4, v5, v6}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_1

    .line 163
    nop

    .line 166
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 163
    return v1

    .line 166
    :cond_1
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 167
    nop

    .line 169
    iget v0, p1, Lcom/android/server/location/CallerIdentity;->permissionLevel:I

    invoke-static {v0}, Lcom/android/server/location/CallerIdentity;->asAppOp(I)I

    move-result v0

    invoke-direct {p0, v0, p1}, Lcom/android/server/location/AppOpsHelper;->noteOpNoThrow(ILcom/android/server/location/CallerIdentity;)Z

    move-result v0

    return v0

    .line 166
    :catchall_0
    move-exception v0

    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 167
    throw v0
.end method

.method public noteMockLocationAccess(Lcom/android/server/location/CallerIdentity;)Z
    .locals 11
    .param p1, "callerIdentity"    # Lcom/android/server/location/CallerIdentity;

    .line 210
    monitor-enter p0

    .line 211
    :try_start_0
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    invoke-static {v0}, Lcom/android/internal/util/Preconditions;->checkState(Z)V

    .line 212
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 214
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 217
    .local v3, "identity":J
    :try_start_1
    iget-object v5, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    const/16 v6, 0x3a

    iget v7, p1, Lcom/android/server/location/CallerIdentity;->uid:I

    iget-object v8, p1, Lcom/android/server/location/CallerIdentity;->packageName:Ljava/lang/String;

    iget-object v9, p1, Lcom/android/server/location/CallerIdentity;->featureId:Ljava/lang/String;

    iget-object v10, p1, Lcom/android/server/location/CallerIdentity;->listenerId:Ljava/lang/String;

    invoke-virtual/range {v5 .. v10}, Landroid/app/AppOpsManager;->noteOp(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    .line 224
    :goto_1
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 217
    return v1

    .line 224
    :catchall_0
    move-exception v0

    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 225
    throw v0

    .line 212
    .end local v3    # "identity":J
    :catchall_1
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0
.end method

.method public declared-synchronized onSystemReady()V
    .locals 5

    monitor-enter p0

    .line 71
    :try_start_0
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 72
    monitor-exit p0

    return-void

    .line 75
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mContext:Landroid/content/Context;

    const-class v1, Landroid/app/AppOpsManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mAppOps:Landroid/app/AppOpsManager;

    .line 76
    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    new-instance v4, Lcom/android/server/location/AppOpsHelper$1;

    invoke-direct {v4, p0}, Lcom/android/server/location/AppOpsHelper$1;-><init>(Lcom/android/server/location/AppOpsHelper;)V

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/app/AppOpsManager;->startWatchingMode(ILjava/lang/String;ILandroid/app/AppOpsManager$OnOpChangedListener;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    monitor-exit p0

    return-void

    .line 70
    .end local p0    # "this":Lcom/android/server/location/AppOpsHelper;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public removeListener(Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;)V
    .locals 1
    .param p1, "listener"    # Lcom/android/server/location/AppOpsHelper$LocationAppOpListener;

    .line 111
    iget-object v0, p0, Lcom/android/server/location/AppOpsHelper;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    .line 112
    return-void
.end method

.method public startHighPowerLocationMonitoring(Lcom/android/server/location/CallerIdentity;)Z
    .locals 1
    .param p1, "identity"    # Lcom/android/server/location/CallerIdentity;

    .line 195
    const/16 v0, 0x2a

    invoke-direct {p0, v0, p1}, Lcom/android/server/location/AppOpsHelper;->startLocationMonitoring(ILcom/android/server/location/CallerIdentity;)Z

    move-result v0

    return v0
.end method

.method public startLocationMonitoring(Lcom/android/server/location/CallerIdentity;)Z
    .locals 1
    .param p1, "identity"    # Lcom/android/server/location/CallerIdentity;

    .line 179
    const/16 v0, 0x29

    invoke-direct {p0, v0, p1}, Lcom/android/server/location/AppOpsHelper;->startLocationMonitoring(ILcom/android/server/location/CallerIdentity;)Z

    move-result v0

    return v0
.end method

.method public stopHighPowerLocationMonitoring(Lcom/android/server/location/CallerIdentity;)V
    .locals 1
    .param p1, "identity"    # Lcom/android/server/location/CallerIdentity;

    .line 202
    const/16 v0, 0x2a

    invoke-direct {p0, v0, p1}, Lcom/android/server/location/AppOpsHelper;->stopLocationMonitoring(ILcom/android/server/location/CallerIdentity;)V

    .line 203
    return-void
.end method

.method public stopLocationMonitoring(Lcom/android/server/location/CallerIdentity;)V
    .locals 1
    .param p1, "identity"    # Lcom/android/server/location/CallerIdentity;

    .line 187
    const/16 v0, 0x29

    invoke-direct {p0, v0, p1}, Lcom/android/server/location/AppOpsHelper;->stopLocationMonitoring(ILcom/android/server/location/CallerIdentity;)V

    .line 188
    return-void
.end method
