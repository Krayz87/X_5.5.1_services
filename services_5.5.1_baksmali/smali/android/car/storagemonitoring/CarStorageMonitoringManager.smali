.class public final Landroid/car/storagemonitoring/CarStorageMonitoringManager;
.super Landroid/car/CarManagerBase;
.source "CarStorageMonitoringManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;,
        Landroid/car/storagemonitoring/CarStorageMonitoringManager$IoStatsListener;
    }
.end annotation


# static fields
.field public static final INTENT_EXCESSIVE_IO:Ljava/lang/String; = "android.car.storagemonitoring.EXCESSIVE_IO"

.field private static final MSG_IO_STATS_EVENT:I = 0x0

.field public static final PRE_EOL_INFO_NORMAL:I = 0x1

.field public static final PRE_EOL_INFO_UNKNOWN:I = 0x0

.field public static final PRE_EOL_INFO_URGENT:I = 0x3

.field public static final PRE_EOL_INFO_WARNING:I = 0x2

.field public static final SHUTDOWN_COST_INFO_MISSING:J = -0x1L

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mListenerToService:Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;

.field private final mListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/car/storagemonitoring/CarStorageMonitoringManager$IoStatsListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mMessageHandler:Lcom/android/car/internal/SingleMessageHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/car/internal/SingleMessageHandler<",
            "Landroid/car/storagemonitoring/IoStats;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 42
    const-class v0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 90
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 48
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListeners:Ljava/util/Set;

    .line 91
    invoke-static {p2}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/storagemonitoring/ICarStorageMonitoring;

    move-result-object v0

    iput-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    .line 92
    new-instance v0, Landroid/car/storagemonitoring/CarStorageMonitoringManager$1;

    invoke-virtual {p0}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Landroid/car/storagemonitoring/CarStorageMonitoringManager$1;-><init>(Landroid/car/storagemonitoring/CarStorageMonitoringManager;Landroid/os/Handler;I)V

    iput-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mMessageHandler:Lcom/android/car/internal/SingleMessageHandler;

    .line 100
    return-void
.end method

.method static synthetic access$000(Landroid/car/storagemonitoring/CarStorageMonitoringManager;)Lcom/android/car/internal/SingleMessageHandler;
    .locals 1
    .param p0, "x0"    # Landroid/car/storagemonitoring/CarStorageMonitoringManager;

    .line 41
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mMessageHandler:Lcom/android/car/internal/SingleMessageHandler;

    return-object v0
.end method

.method static synthetic access$100(Landroid/car/storagemonitoring/CarStorageMonitoringManager;)Ljava/util/Set;
    .locals 1
    .param p0, "x0"    # Landroid/car/storagemonitoring/CarStorageMonitoringManager;

    .line 41
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListeners:Ljava/util/Set;

    return-object v0
.end method


# virtual methods
.method public getAggregateIoStats()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/storagemonitoring/IoStatsEntry;",
            ">;"
        }
    .end annotation

    .line 227
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    invoke-interface {v0}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->getAggregateIoStats()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 228
    :catch_0
    move-exception v0

    .line 229
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public getBootIoStats()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/storagemonitoring/IoStatsEntry;",
            ">;"
        }
    .end annotation

    .line 180
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    invoke-interface {v0}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->getBootIoStats()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 181
    :catch_0
    move-exception v0

    .line 182
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public getIoStatsDeltas()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/storagemonitoring/IoStats;",
            ">;"
        }
    .end annotation

    .line 247
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    invoke-interface {v0}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->getIoStatsDeltas()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 248
    :catch_0
    move-exception v0

    .line 249
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public getPreEolIndicatorStatus()I
    .locals 2

    .line 123
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    invoke-interface {v0}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->getPreEolIndicatorStatus()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 124
    :catch_0
    move-exception v0

    .line 125
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method public getShutdownDiskWriteAmount()J
    .locals 3

    .line 210
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    invoke-interface {v0}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->getShutdownDiskWriteAmount()J

    move-result-wide v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 211
    :catch_0
    move-exception v0

    .line 212
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    int-to-long v1, v1

    return-wide v1
.end method

.method public getWearEstimate()Landroid/car/storagemonitoring/WearEstimate;
    .locals 2

    .line 141
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    invoke-interface {v0}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->getWearEstimate()Landroid/car/storagemonitoring/WearEstimate;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 142
    :catch_0
    move-exception v0

    .line 143
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/storagemonitoring/WearEstimate;

    return-object v1
.end method

.method public getWearEstimateHistory()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/storagemonitoring/WearEstimateChange;",
            ">;"
        }
    .end annotation

    .line 161
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    invoke-interface {v0}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->getWearEstimateHistory()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 162
    :catch_0
    move-exception v0

    .line 163
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 107
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 108
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListenerToService:Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;

    .line 109
    return-void
.end method

.method public registerListener(Landroid/car/storagemonitoring/CarStorageMonitoringManager$IoStatsListener;)V
    .locals 2
    .param p1, "listener"    # Landroid/car/storagemonitoring/CarStorageMonitoringManager$IoStatsListener;

    .line 264
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 265
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListenerToService:Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;

    if-nez v0, :cond_0

    .line 266
    new-instance v0, Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;

    invoke-direct {v0, p0}, Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;-><init>(Landroid/car/storagemonitoring/CarStorageMonitoringManager;)V

    iput-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListenerToService:Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;

    .line 268
    :cond_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    iget-object v1, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListenerToService:Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;

    invoke-interface {v0, v1}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->registerListener(Landroid/car/storagemonitoring/IIoStatsListener;)V

    .line 270
    :cond_1
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 273
    goto :goto_0

    .line 271
    :catch_0
    move-exception v0

    .line 272
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 274
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public unregisterListener(Landroid/car/storagemonitoring/CarStorageMonitoringManager$IoStatsListener;)V
    .locals 2
    .param p1, "listener"    # Landroid/car/storagemonitoring/CarStorageMonitoringManager$IoStatsListener;

    .line 282
    :try_start_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListeners:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 283
    return-void

    .line 285
    :cond_0
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListeners:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 286
    iget-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mService:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    iget-object v1, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListenerToService:Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;

    invoke-interface {v0, v1}, Landroid/car/storagemonitoring/ICarStorageMonitoring;->unregisterListener(Landroid/car/storagemonitoring/IIoStatsListener;)V

    .line 287
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->mListenerToService:Landroid/car/storagemonitoring/CarStorageMonitoringManager$ListenerToService;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 291
    :cond_1
    goto :goto_0

    .line 289
    :catch_0
    move-exception v0

    .line 290
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/storagemonitoring/CarStorageMonitoringManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 292
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method
