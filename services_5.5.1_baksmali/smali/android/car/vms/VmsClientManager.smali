.class public final Landroid/car/vms/VmsClientManager;
.super Landroid/car/CarManagerBase;
.source "VmsClientManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/vms/VmsClientManager$VmsClientCallback;
    }
.end annotation


# static fields
.field private static final DBG:Z = false

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBrokerService:Landroid/car/vms/IVmsBrokerService;

.field private final mClients:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/car/vms/VmsClientManager$VmsClientCallback;",
            "Landroid/car/vms/VmsClient;",
            ">;"
        }
    .end annotation
.end field

.field private final mLock:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-class v0, Landroid/car/vms/VmsClientManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/vms/VmsClientManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 1
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 93
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 85
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/vms/VmsClientManager;->mLock:Ljava/lang/Object;

    .line 86
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Landroid/car/vms/VmsClientManager;->mClients:Ljava/util/Map;

    .line 94
    invoke-static {p2}, Landroid/car/vms/IVmsBrokerService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/vms/IVmsBrokerService;

    move-result-object v0

    iput-object v0, p0, Landroid/car/vms/VmsClientManager;->mBrokerService:Landroid/car/vms/IVmsBrokerService;

    .line 95
    return-void
.end method

.method static synthetic lambda$registerVmsClientCallback$0(Landroid/car/vms/VmsClientManager$VmsClientCallback;Landroid/car/vms/VmsClient;Z)V
    .locals 1
    .param p0, "callback"    # Landroid/car/vms/VmsClientManager$VmsClientCallback;
    .param p1, "client"    # Landroid/car/vms/VmsClient;
    .param p2, "legacyClient"    # Z

    .line 150
    invoke-interface {p0, p1}, Landroid/car/vms/VmsClientManager$VmsClientCallback;->onClientConnected(Landroid/car/vms/VmsClient;)V

    .line 151
    if-nez p2, :cond_0

    .line 152
    invoke-virtual {p1}, Landroid/car/vms/VmsClient;->getAvailableLayers()Landroid/car/vms/VmsAvailableLayers;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/car/vms/VmsClientManager$VmsClientCallback;->onLayerAvailabilityChanged(Landroid/car/vms/VmsAvailableLayers;)V

    .line 153
    invoke-virtual {p1}, Landroid/car/vms/VmsClient;->getSubscriptionState()Landroid/car/vms/VmsSubscriptionState;

    move-result-object v0

    invoke-interface {p0, v0}, Landroid/car/vms/VmsClientManager$VmsClientCallback;->onSubscriptionStateChanged(Landroid/car/vms/VmsSubscriptionState;)V

    .line 155
    :cond_0
    return-void
.end method

.method public static synthetic lambda$te4JE2QTsm0GVKKWLVIwNfYvvck(Landroid/car/vms/VmsClientManager;Landroid/os/RemoteException;)V
    .locals 0

    invoke-virtual {p0, p1}, Landroid/car/CarManagerBase;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    return-void
.end method


# virtual methods
.method protected onCarDisconnected()V
    .locals 4

    .line 189
    iget-object v0, p0, Landroid/car/vms/VmsClientManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 190
    :try_start_0
    sget-object v1, Landroid/car/vms/VmsClientManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Car disconnected with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Landroid/car/vms/VmsClientManager;->mClients:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " active clients"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    iget-object v1, p0, Landroid/car/vms/VmsClientManager;->mClients:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 192
    monitor-exit v0

    .line 193
    return-void

    .line 192
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public registerVmsClientCallback(Ljava/util/concurrent/Executor;Landroid/car/vms/VmsClientManager$VmsClientCallback;)V
    .locals 1
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/car/vms/VmsClientManager$VmsClientCallback;

    .line 109
    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0}, Landroid/car/vms/VmsClientManager;->registerVmsClientCallback(Ljava/util/concurrent/Executor;Landroid/car/vms/VmsClientManager$VmsClientCallback;Z)V

    .line 110
    return-void
.end method

.method registerVmsClientCallback(Ljava/util/concurrent/Executor;Landroid/car/vms/VmsClientManager$VmsClientCallback;Z)V
    .locals 9
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "callback"    # Landroid/car/vms/VmsClientManager$VmsClientCallback;
    .param p3, "legacyClient"    # Z

    .line 120
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 121
    const-string v0, "callback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 123
    iget-object v0, p0, Landroid/car/vms/VmsClientManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 124
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsClientManager;->mClients:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 125
    sget-object v1, Landroid/car/vms/VmsClientManager;->TAG:Ljava/lang/String;

    const-string v2, "VmsClient already registered"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 126
    monitor-exit v0

    return-void

    .line 129
    :cond_0
    new-instance v1, Landroid/car/vms/VmsClient;

    iget-object v3, p0, Landroid/car/vms/VmsClientManager;->mBrokerService:Landroid/car/vms/IVmsBrokerService;

    const/4 v7, 0x1

    new-instance v8, Landroid/car/vms/-$$Lambda$VmsClientManager$te4JE2QTsm0GVKKWLVIwNfYvvck;

    invoke-direct {v8, p0}, Landroid/car/vms/-$$Lambda$VmsClientManager$te4JE2QTsm0GVKKWLVIwNfYvvck;-><init>(Landroid/car/vms/VmsClientManager;)V

    move-object v2, v1

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    invoke-direct/range {v2 .. v8}, Landroid/car/vms/VmsClient;-><init>(Landroid/car/vms/IVmsBrokerService;Ljava/util/concurrent/Executor;Landroid/car/vms/VmsClientManager$VmsClientCallback;ZZLjava/util/function/Consumer;)V

    .line 132
    .local v1, "client":Landroid/car/vms/VmsClient;
    iget-object v2, p0, Landroid/car/vms/VmsClientManager;->mClients:Ljava/util/Map;

    invoke-interface {v2, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 134
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 138
    :try_start_1
    invoke-virtual {v1}, Landroid/car/vms/VmsClient;->register()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 146
    nop

    .line 149
    new-instance v0, Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;

    invoke-direct {v0, p2, v1, p3}, Landroid/car/vms/-$$Lambda$VmsClientManager$gQvIX4HpwUP0enZIjCLAFH_WyuM;-><init>(Landroid/car/vms/VmsClientManager$VmsClientCallback;Landroid/car/vms/VmsClient;Z)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 156
    return-void

    .line 139
    :catch_0
    move-exception v0

    move-object v2, v0

    .line 140
    .local v2, "e":Landroid/os/RemoteException;
    sget-object v0, Landroid/car/vms/VmsClientManager;->TAG:Ljava/lang/String;

    const-string v3, "Error while registering"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 141
    iget-object v3, p0, Landroid/car/vms/VmsClientManager;->mLock:Ljava/lang/Object;

    monitor-enter v3

    .line 142
    :try_start_2
    iget-object v0, p0, Landroid/car/vms/VmsClientManager;->mClients:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    monitor-exit v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 144
    invoke-virtual {p0, v2}, Landroid/car/vms/VmsClientManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 145
    return-void

    .line 143
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    .line 134
    .end local v1    # "client":Landroid/car/vms/VmsClient;
    .end local v2    # "e":Landroid/os/RemoteException;
    :catchall_1
    move-exception v1

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method public unregisterVmsClientCallback(Landroid/car/vms/VmsClientManager$VmsClientCallback;)V
    .locals 3
    .param p1, "callback"    # Landroid/car/vms/VmsClientManager$VmsClientCallback;

    .line 168
    iget-object v0, p0, Landroid/car/vms/VmsClientManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 169
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsClientManager;->mClients:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/vms/VmsClient;

    .line 170
    .local v1, "client":Landroid/car/vms/VmsClient;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 171
    if-nez v1, :cond_0

    .line 172
    sget-object v0, Landroid/car/vms/VmsClientManager;->TAG:Ljava/lang/String;

    const-string v2, "Unregister called for unknown callback"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    return-void

    .line 178
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/car/vms/VmsClient;->unregister()V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 181
    goto :goto_0

    .line 179
    :catch_0
    move-exception v0

    .line 180
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/vms/VmsClientManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 182
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 170
    .end local v1    # "client":Landroid/car/vms/VmsClient;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
