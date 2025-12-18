.class public final Landroid/car/vms/VmsSubscriberManager;
.super Landroid/car/CarManagerBase;
.source "VmsSubscriberManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/vms/VmsSubscriberManager$SubscriberCallbackWrapper;,
        Landroid/car/vms/VmsSubscriberManager$VmsSubscriberClientCallback;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final CLIENT_READY_TIMEOUT_MS:J = 0x1f4L

.field private static final DEFAULT_PUBLISHER_INFO:[B


# instance fields
.field private mClient:Landroid/car/vms/VmsClient;

.field private mClientCallback:Landroid/car/vms/VmsClientManager$VmsClientCallback;

.field private final mClientManager:Landroid/car/vms/VmsClientManager;

.field private final mLock:Ljava/lang/Object;

.field private final mSubscriptionHelper:Landroid/car/vms/VmsSubscriptionHelper;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 50
    const/4 v0, 0x0

    new-array v0, v0, [B

    sput-object v0, Landroid/car/vms/VmsSubscriberManager;->DEFAULT_PUBLISHER_INFO:[B

    return-void
.end method

.method private constructor <init>(Landroid/car/Car;Landroid/car/vms/VmsClientManager;)V
    .locals 2
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "clientManager"    # Landroid/car/vms/VmsClientManager;

    .line 96
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 74
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mLock:Ljava/lang/Object;

    .line 82
    new-instance v0, Landroid/car/vms/VmsSubscriptionHelper;

    new-instance v1, Landroid/car/vms/-$$Lambda$VmsSubscriberManager$Kh9xFYpfnlxarctdo5xQ4xv7YRc;

    invoke-direct {v1, p0}, Landroid/car/vms/-$$Lambda$VmsSubscriberManager$Kh9xFYpfnlxarctdo5xQ4xv7YRc;-><init>(Landroid/car/vms/VmsSubscriberManager;)V

    invoke-direct {v0, v1}, Landroid/car/vms/VmsSubscriptionHelper;-><init>(Ljava/util/function/Consumer;)V

    iput-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mSubscriptionHelper:Landroid/car/vms/VmsSubscriptionHelper;

    .line 97
    iput-object p2, p0, Landroid/car/vms/VmsSubscriberManager;->mClientManager:Landroid/car/vms/VmsClientManager;

    .line 98
    return-void
.end method

.method static synthetic access$000(Landroid/car/vms/VmsSubscriberManager;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroid/car/vms/VmsSubscriberManager;

    .line 48
    iget-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$102(Landroid/car/vms/VmsSubscriberManager;Landroid/car/vms/VmsClient;)Landroid/car/vms/VmsClient;
    .locals 0
    .param p0, "x0"    # Landroid/car/vms/VmsSubscriberManager;
    .param p1, "x1"    # Landroid/car/vms/VmsClient;

    .line 48
    iput-object p1, p0, Landroid/car/vms/VmsSubscriberManager;->mClient:Landroid/car/vms/VmsClient;

    return-object p1
.end method

.method private getVmsClient()Landroid/car/vms/VmsClient;
    .locals 3

    .line 241
    iget-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 242
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsSubscriberManager;->mClient:Landroid/car/vms/VmsClient;

    if-eqz v1, :cond_0

    .line 245
    iget-object v1, p0, Landroid/car/vms/VmsSubscriberManager;->mClient:Landroid/car/vms/VmsClient;

    monitor-exit v0

    return-object v1

    .line 243
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "VMS client connection is not ready"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/vms/VmsSubscriberManager;
    throw v1

    .line 246
    .restart local p0    # "this":Landroid/car/vms/VmsSubscriberManager;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static synthetic lambda$Kh9xFYpfnlxarctdo5xQ4xv7YRc(Landroid/car/vms/VmsSubscriberManager;Ljava/util/Set;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/car/vms/VmsSubscriberManager;->setSubscriptions(Ljava/util/Set;)V

    return-void
.end method

.method private setSubscriptions(Ljava/util/Set;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Landroid/car/vms/VmsAssociatedLayer;",
            ">;)V"
        }
    .end annotation

    .line 237
    .local p1, "subscriptions":Ljava/util/Set;, "Ljava/util/Set<Landroid/car/vms/VmsAssociatedLayer;>;"
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriberManager;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/car/vms/VmsClient;->setSubscriptions(Ljava/util/Set;)V

    .line 238
    return-void
.end method

.method public static wrap(Landroid/car/Car;Landroid/car/vms/VmsClientManager;)Landroid/car/vms/VmsSubscriberManager;
    .locals 1
    .param p0, "car"    # Landroid/car/Car;
    .param p1, "clientManager"    # Landroid/car/vms/VmsClientManager;

    .line 89
    if-nez p1, :cond_0

    .line 90
    const/4 v0, 0x0

    return-object v0

    .line 92
    :cond_0
    new-instance v0, Landroid/car/vms/VmsSubscriberManager;

    invoke-direct {v0, p0, p1}, Landroid/car/vms/VmsSubscriberManager;-><init>(Landroid/car/Car;Landroid/car/vms/VmsClientManager;)V

    return-object v0
.end method


# virtual methods
.method public clearVmsSubscriberClientCallback()V
    .locals 3

    .line 141
    iget-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 142
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsSubscriberManager;->mClientManager:Landroid/car/vms/VmsClientManager;

    iget-object v2, p0, Landroid/car/vms/VmsSubscriberManager;->mClientCallback:Landroid/car/vms/VmsClientManager$VmsClientCallback;

    invoke-virtual {v1, v2}, Landroid/car/vms/VmsClientManager;->unregisterVmsClientCallback(Landroid/car/vms/VmsClientManager$VmsClientCallback;)V

    .line 143
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/vms/VmsSubscriberManager;->mClient:Landroid/car/vms/VmsClient;

    .line 144
    iput-object v1, p0, Landroid/car/vms/VmsSubscriberManager;->mClientCallback:Landroid/car/vms/VmsClientManager$VmsClientCallback;

    .line 145
    monitor-exit v0

    .line 146
    return-void

    .line 145
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAvailableLayers()Landroid/car/vms/VmsAvailableLayers;
    .locals 1

    .line 167
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriberManager;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    invoke-virtual {v0}, Landroid/car/vms/VmsClient;->getAvailableLayers()Landroid/car/vms/VmsAvailableLayers;

    move-result-object v0

    return-object v0
.end method

.method public getPublisherInfo(I)[B
    .locals 2
    .param p1, "publisherId"    # I

    .line 156
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriberManager;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/car/vms/VmsClient;->getProviderDescription(I)[B

    move-result-object v0

    .line 157
    .local v0, "publisherInfo":[B
    if-eqz v0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    sget-object v1, Landroid/car/vms/VmsSubscriberManager;->DEFAULT_PUBLISHER_INFO:[B

    :goto_0
    return-object v1
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 234
    return-void
.end method

.method public setVmsSubscriberClientCallback(Ljava/util/concurrent/Executor;Landroid/car/vms/VmsSubscriberManager$VmsSubscriberClientCallback;)V
    .locals 5
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "clientCallback"    # Landroid/car/vms/VmsSubscriberManager$VmsSubscriberClientCallback;

    .line 110
    const-string v0, "clientCallback cannot be null"

    invoke-static {p2, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 111
    const-string v0, "executor cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 113
    iget-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 114
    :try_start_0
    iget-object v1, p0, Landroid/car/vms/VmsSubscriberManager;->mClientCallback:Landroid/car/vms/VmsClientManager$VmsClientCallback;

    if-nez v1, :cond_1

    .line 117
    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 118
    .local v1, "clientReady":Ljava/util/concurrent/CountDownLatch;
    new-instance v3, Landroid/car/vms/VmsSubscriberManager$SubscriberCallbackWrapper;

    invoke-direct {v3, p0, p2, v1}, Landroid/car/vms/VmsSubscriberManager$SubscriberCallbackWrapper;-><init>(Landroid/car/vms/VmsSubscriberManager;Landroid/car/vms/VmsSubscriberManager$VmsSubscriberClientCallback;Ljava/util/concurrent/CountDownLatch;)V

    iput-object v3, p0, Landroid/car/vms/VmsSubscriberManager;->mClientCallback:Landroid/car/vms/VmsClientManager$VmsClientCallback;

    .line 120
    iget-object v4, p0, Landroid/car/vms/VmsSubscriberManager;->mClientManager:Landroid/car/vms/VmsClientManager;

    invoke-virtual {v4, p1, v3, v2}, Landroid/car/vms/VmsClientManager;->registerVmsClientCallback(Ljava/util/concurrent/Executor;Landroid/car/vms/VmsClientManager$VmsClientCallback;Z)V

    .line 122
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    const-wide/16 v2, 0x1f4

    :try_start_1
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v0}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 134
    nop

    .line 135
    return-void

    .line 127
    :cond_0
    invoke-virtual {p0}, Landroid/car/vms/VmsSubscriberManager;->clearVmsSubscriberClientCallback()V

    .line 128
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Subscriber client is not ready"

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local v1    # "clientReady":Ljava/util/concurrent/CountDownLatch;
    .end local p0    # "this":Landroid/car/vms/VmsSubscriberManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "clientCallback":Landroid/car/vms/VmsSubscriberManager$VmsSubscriberClientCallback;
    throw v0
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0

    .line 130
    .restart local v1    # "clientReady":Ljava/util/concurrent/CountDownLatch;
    .restart local p0    # "this":Landroid/car/vms/VmsSubscriberManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "clientCallback":Landroid/car/vms/VmsSubscriberManager$VmsSubscriberClientCallback;
    :catch_0
    move-exception v0

    .line 131
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {p0}, Landroid/car/vms/VmsSubscriberManager;->clearVmsSubscriberClientCallback()V

    .line 132
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Thread;->interrupt()V

    .line 133
    new-instance v2, Ljava/lang/IllegalStateException;

    const-string v3, "Interrupted while waiting for subscriber client"

    invoke-direct {v2, v3, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    .line 115
    .end local v0    # "e":Ljava/lang/InterruptedException;
    .end local v1    # "clientReady":Ljava/util/concurrent/CountDownLatch;
    :cond_1
    :try_start_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Client callback is already configured."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/vms/VmsSubscriberManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "clientCallback":Landroid/car/vms/VmsSubscriberManager$VmsSubscriberClientCallback;
    throw v1

    .line 122
    .restart local p0    # "this":Landroid/car/vms/VmsSubscriberManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "clientCallback":Landroid/car/vms/VmsSubscriberManager$VmsSubscriberClientCallback;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public startMonitoring()V
    .locals 2

    .line 197
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriberManager;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/car/vms/VmsClient;->setMonitoringEnabled(Z)V

    .line 198
    return-void
.end method

.method public stopMonitoring()V
    .locals 2

    .line 227
    invoke-direct {p0}, Landroid/car/vms/VmsSubscriberManager;->getVmsClient()Landroid/car/vms/VmsClient;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/car/vms/VmsClient;->setMonitoringEnabled(Z)V

    .line 228
    return-void
.end method

.method public subscribe(Landroid/car/vms/VmsLayer;)V
    .locals 1
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;

    .line 178
    iget-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mSubscriptionHelper:Landroid/car/vms/VmsSubscriptionHelper;

    invoke-virtual {v0, p1}, Landroid/car/vms/VmsSubscriptionHelper;->subscribe(Landroid/car/vms/VmsLayer;)V

    .line 179
    return-void
.end method

.method public subscribe(Landroid/car/vms/VmsLayer;I)V
    .locals 1
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;
    .param p2, "publisherId"    # I

    .line 190
    iget-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mSubscriptionHelper:Landroid/car/vms/VmsSubscriptionHelper;

    invoke-virtual {v0, p1, p2}, Landroid/car/vms/VmsSubscriptionHelper;->subscribe(Landroid/car/vms/VmsLayer;I)V

    .line 191
    return-void
.end method

.method public unsubscribe(Landroid/car/vms/VmsLayer;)V
    .locals 1
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;

    .line 208
    iget-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mSubscriptionHelper:Landroid/car/vms/VmsSubscriptionHelper;

    invoke-virtual {v0, p1}, Landroid/car/vms/VmsSubscriptionHelper;->unsubscribe(Landroid/car/vms/VmsLayer;)V

    .line 209
    return-void
.end method

.method public unsubscribe(Landroid/car/vms/VmsLayer;I)V
    .locals 1
    .param p1, "layer"    # Landroid/car/vms/VmsLayer;
    .param p2, "publisherId"    # I

    .line 220
    iget-object v0, p0, Landroid/car/vms/VmsSubscriberManager;->mSubscriptionHelper:Landroid/car/vms/VmsSubscriptionHelper;

    invoke-virtual {v0, p1, p2}, Landroid/car/vms/VmsSubscriptionHelper;->unsubscribe(Landroid/car/vms/VmsLayer;I)V

    .line 221
    return-void
.end method
