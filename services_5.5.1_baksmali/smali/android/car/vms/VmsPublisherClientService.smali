.class public abstract Landroid/car/vms/VmsPublisherClientService;
.super Landroid/app/Service;
.source "VmsPublisherClientService.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/vms/VmsPublisherClientService$PublisherClientCallback;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final DBG:Z = false

.field private static final TAG:Ljava/lang/String; = "VmsPublisherClientService"


# instance fields
.field private mCar:Landroid/car/Car;

.field private mClient:Landroid/car/vms/VmsClient;

.field private final mClientCallback:Landroid/car/vms/VmsClientManager$VmsClientCallback;

.field private final mHandler:Landroid/os/Handler;

.field private final mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 62
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/car/vms/VmsPublisherClientService;->mHandler:Landroid/os/Handler;

    .line 63
    new-instance v0, Landroid/car/vms/VmsPublisherClientService$PublisherClientCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/vms/VmsPublisherClientService$PublisherClientCallback;-><init>(Landroid/car/vms/VmsPublisherClientService;Landroid/car/vms/VmsPublisherClientService$1;)V

    iput-object v0, p0, Landroid/car/vms/VmsPublisherClientService;->mClientCallback:Landroid/car/vms/VmsClientManager$VmsClientCallback;

    .line 65
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/vms/VmsPublisherClientService;->mLock:Ljava/lang/Object;

    return-void
.end method

.method static synthetic access$100(Landroid/car/vms/VmsPublisherClientService;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroid/car/vms/VmsPublisherClientService;

    .line 57
    iget-object v0, p0, Landroid/car/vms/VmsPublisherClientService;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$202(Landroid/car/vms/VmsPublisherClientService;Landroid/car/vms/VmsClient;)Landroid/car/vms/VmsClient;
    .locals 0
    .param p0, "x0"    # Landroid/car/vms/VmsPublisherClientService;
    .param p1, "x1"    # Landroid/car/vms/VmsClient;

    .line 57
    iput-object p1, p0, Landroid/car/vms/VmsPublisherClientService;->mClient:Landroid/car/vms/VmsClient;

    return-object p1
.end method

.method private getVmsClient()Landroid/car/vms/VmsClient;
    .locals 3

    .line 177
    iget-object v0, p0, Landroid/car/vms/VmsPublisherClientService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 178
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsPublisherClientService;->mClient:Landroid/car/vms/VmsClient;

    if-eqz v1, :cond_0

    .line 181
    iget-object v1, p0, Landroid/car/vms/VmsPublisherClientService;->mClient:Landroid/car/vms/VmsClient;

    monitor-exit v0

    return-object v1

    .line 179
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "VMS client connection is not ready"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/vms/VmsPublisherClientService;
    throw v1

    .line 182
    .restart local p0    # "this":Landroid/car/vms/VmsPublisherClientService;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method


# virtual methods
.method public final getPublisherId([B)I
    .locals 1
    .param p1, "publisherInfo"    # [B

    .line 163
    invoke-direct {p0}, Landroid/car/vms/VmsPublisherClientService;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/car/vms/VmsClient;->registerProvider([B)I

    move-result v0

    return v0
.end method

.method public final getSubscriptions()Landroid/car/vms/VmsSubscriptionState;
    .locals 1

    .line 173
    invoke-direct {p0}, Landroid/car/vms/VmsPublisherClientService;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    invoke-virtual {v0}, Landroid/car/vms/VmsClient;->getSubscriptionState()Landroid/car/vms/VmsSubscriptionState;

    move-result-object v0

    return-object v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1
    .param p1, "intent"    # Landroid/content/Intent;

    .line 94
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    return-object v0
.end method

.method protected onCarLifecycleChanged(Landroid/car/Car;Z)V
    .locals 4
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "ready"    # Z

    .line 103
    if-eqz p2, :cond_1

    .line 104
    nop

    .line 105
    const-string/jumbo v0, "vehicle_map_service"

    invoke-virtual {p1, v0}, Landroid/car/Car;->getCarManager(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/vms/VmsClientManager;

    .line 107
    .local v0, "clientManager":Landroid/car/vms/VmsClientManager;
    if-nez v0, :cond_0

    .line 108
    const-string v1, "VmsPublisherClientService"

    const-string v2, "VmsClientManager is not available"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 109
    return-void

    .line 111
    :cond_0
    new-instance v1, Landroid/os/HandlerExecutor;

    iget-object v2, p0, Landroid/car/vms/VmsPublisherClientService;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2}, Landroid/os/HandlerExecutor;-><init>(Landroid/os/Handler;)V

    iget-object v2, p0, Landroid/car/vms/VmsPublisherClientService;->mClientCallback:Landroid/car/vms/VmsClientManager$VmsClientCallback;

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, v3}, Landroid/car/vms/VmsClientManager;->registerVmsClientCallback(Ljava/util/concurrent/Executor;Landroid/car/vms/VmsClientManager$VmsClientCallback;Z)V

    .line 114
    .end local v0    # "clientManager":Landroid/car/vms/VmsClientManager;
    :cond_1
    return-void
.end method

.method public onCreate()V
    .locals 5

    .line 74
    iget-object v0, p0, Landroid/car/vms/VmsPublisherClientService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 75
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsPublisherClientService;->mHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x0

    new-instance v4, Landroid/car/vms/-$$Lambda$eVj-YyTGA2eIOCe2FB9y4gQzPvk;

    invoke-direct {v4, p0}, Landroid/car/vms/-$$Lambda$eVj-YyTGA2eIOCe2FB9y4gQzPvk;-><init>(Landroid/car/vms/VmsPublisherClientService;)V

    invoke-static {p0, v1, v2, v3, v4}, Landroid/car/Car;->createCar(Landroid/content/Context;Landroid/os/Handler;JLandroid/car/Car$CarServiceLifecycleListener;)Landroid/car/Car;

    move-result-object v1

    iput-object v1, p0, Landroid/car/vms/VmsPublisherClientService;->mCar:Landroid/car/Car;

    .line 77
    monitor-exit v0

    .line 78
    return-void

    .line 77
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public onDestroy()V
    .locals 2

    .line 83
    iget-object v0, p0, Landroid/car/vms/VmsPublisherClientService;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 84
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsPublisherClientService;->mCar:Landroid/car/Car;

    if-eqz v1, :cond_0

    .line 85
    iget-object v1, p0, Landroid/car/vms/VmsPublisherClientService;->mCar:Landroid/car/Car;

    invoke-virtual {v1}, Landroid/car/Car;->disconnect()V

    .line 86
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/vms/VmsPublisherClientService;->mCar:Landroid/car/Car;

    .line 88
    :cond_0
    monitor-exit v0

    .line 89
    return-void

    .line 88
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method protected abstract onVmsPublisherServiceReady()V
.end method

.method public abstract onVmsSubscriptionChange(Landroid/car/vms/VmsSubscriptionState;)V
.end method

.method public final publish(Landroid/car/vms/VmsLayer;I[B)V
    .locals 1
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;
    .param p2, "publisherId"    # I
    .param p3, "payload"    # [B

    .line 139
    invoke-direct {p0}, Landroid/car/vms/VmsPublisherClientService;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    invoke-virtual {v0, p2, p1, p3}, Landroid/car/vms/VmsClient;->publishPacket(ILandroid/car/vms/VmsLayer;[B)V

    .line 140
    return-void
.end method

.method public final setLayersOffering(Landroid/car/vms/VmsLayersOffering;)V
    .locals 3
    .param p1, "offering"    # Landroid/car/vms/VmsLayersOffering;

    .line 149
    invoke-direct {p0}, Landroid/car/vms/VmsPublisherClientService;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    invoke-virtual {p1}, Landroid/car/vms/VmsLayersOffering;->getPublisherId()I

    move-result v1

    invoke-virtual {p1}, Landroid/car/vms/VmsLayersOffering;->getDependencies()Ljava/util/Set;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/car/vms/VmsClient;->setProviderOfferings(ILjava/util/Set;)V

    .line 150
    return-void
.end method
