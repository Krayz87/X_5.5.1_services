.class public final Landroid/car/content/pm/CarPackageManager;
.super Landroid/car/CarManagerBase;
.source "CarPackageManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/content/pm/CarPackageManager$SetPolicyFlags;
    }
.end annotation


# static fields
.field public static final FLAG_SET_POLICY_ADD:I = 0x2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FLAG_SET_POLICY_REMOVE:I = 0x4
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field public static final FLAG_SET_POLICY_WAIT_FOR_CHANGE:I = 0x1
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String; = "CarPackageManager"


# instance fields
.field private final mService:Landroid/car/content/pm/ICarPackageManager;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 1
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 78
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 79
    invoke-static {p2}, Landroid/car/content/pm/ICarPackageManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/content/pm/ICarPackageManager;

    move-result-object v0

    iput-object v0, p0, Landroid/car/content/pm/CarPackageManager;->mService:Landroid/car/content/pm/ICarPackageManager;

    .line 80
    return-void
.end method


# virtual methods
.method public isActivityBackedBySafeActivity(Landroid/content/ComponentName;)Z
    .locals 2
    .param p1, "activityName"    # Landroid/content/ComponentName;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 155
    :try_start_0
    iget-object v0, p0, Landroid/car/content/pm/CarPackageManager;->mService:Landroid/car/content/pm/ICarPackageManager;

    invoke-interface {v0, p1}, Landroid/car/content/pm/ICarPackageManager;->isActivityBackedBySafeActivity(Landroid/content/ComponentName;)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 156
    :catch_0
    move-exception v0

    .line 157
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/content/pm/CarPackageManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public isActivityDistractionOptimized(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;

    .line 186
    :try_start_0
    iget-object v0, p0, Landroid/car/content/pm/CarPackageManager;->mService:Landroid/car/content/pm/ICarPackageManager;

    invoke-interface {v0, p1, p2}, Landroid/car/content/pm/ICarPackageManager;->isActivityDistractionOptimized(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 187
    :catch_0
    move-exception v0

    .line 188
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/content/pm/CarPackageManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public isPendingIntentDistractionOptimized(Landroid/app/PendingIntent;)Z
    .locals 2
    .param p1, "pendingIntent"    # Landroid/app/PendingIntent;

    .line 202
    :try_start_0
    iget-object v0, p0, Landroid/car/content/pm/CarPackageManager;->mService:Landroid/car/content/pm/ICarPackageManager;

    invoke-interface {v0, p1}, Landroid/car/content/pm/ICarPackageManager;->isPendingIntentDistractionOptimized(Landroid/app/PendingIntent;)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 203
    :catch_0
    move-exception v0

    .line 204
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/content/pm/CarPackageManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public isServiceDistractionOptimized(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "className"    # Ljava/lang/String;

    .line 218
    :try_start_0
    iget-object v0, p0, Landroid/car/content/pm/CarPackageManager;->mService:Landroid/car/content/pm/ICarPackageManager;

    invoke-interface {v0, p1, p2}, Landroid/car/content/pm/ICarPackageManager;->isServiceDistractionOptimized(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 219
    :catch_0
    move-exception v0

    .line 220
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/content/pm/CarPackageManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 86
    return-void
.end method

.method public restartTask(I)V
    .locals 1
    .param p1, "taskId"    # I

    .line 132
    :try_start_0
    iget-object v0, p0, Landroid/car/content/pm/CarPackageManager;->mService:Landroid/car/content/pm/ICarPackageManager;

    invoke-interface {v0, p1}, Landroid/car/content/pm/ICarPackageManager;->restartTask(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 135
    goto :goto_0

    .line 133
    :catch_0
    move-exception v0

    .line 134
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/content/pm/CarPackageManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 136
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public setAppBlockingPolicy(Ljava/lang/String;Landroid/car/content/pm/CarAppBlockingPolicy;I)V
    .locals 2
    .param p1, "packageName"    # Ljava/lang/String;
    .param p2, "policy"    # Landroid/car/content/pm/CarAppBlockingPolicy;
    .param p3, "flags"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 111
    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_1

    .line 112
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->isCurrentThread()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 113
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "FLAG_SET_POLICY_WAIT_FOR_CHANGE cannot be used in main thread"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 117
    :cond_1
    :goto_0
    :try_start_0
    iget-object v0, p0, Landroid/car/content/pm/CarPackageManager;->mService:Landroid/car/content/pm/ICarPackageManager;

    invoke-interface {v0, p1, p2, p3}, Landroid/car/content/pm/ICarPackageManager;->setAppBlockingPolicy(Ljava/lang/String;Landroid/car/content/pm/CarAppBlockingPolicy;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    goto :goto_1

    .line 118
    :catch_0
    move-exception v0

    .line 119
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/content/pm/CarPackageManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 121
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_1
    return-void
.end method

.method public setEnableActivityBlocking(Z)V
    .locals 1
    .param p1, "enable"    # Z

    .line 169
    :try_start_0
    iget-object v0, p0, Landroid/car/content/pm/CarPackageManager;->mService:Landroid/car/content/pm/ICarPackageManager;

    invoke-interface {v0, p1}, Landroid/car/content/pm/ICarPackageManager;->setEnableActivityBlocking(Z)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 172
    goto :goto_0

    .line 170
    :catch_0
    move-exception v0

    .line 171
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/content/pm/CarPackageManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 173
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method
