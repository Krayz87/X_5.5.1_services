.class public final Landroid/car/CarPowerYfveManager;
.super Landroid/car/CarManagerBase;
.source "CarPowerYfveManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/CarPowerYfveManager$CarPowerListenerToService;,
        Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    }
.end annotation


# static fields
.field public static final CARMODE_CRASH:I = 0x3

.field public static final CARMODE_DYNO:I = 0x5

.field public static final CARMODE_FACTORY:I = 0x2

.field public static final CARMODE_NORMAL:I = 0x0

.field public static final CARMODE_TRANSPORT:I = 0x1

.field public static final SCSD_STATE_FULLRUN:I = 0x7

.field public static final SCSD_STATE_LOCAL:I = 0x6

.field public static final SCSD_STATE_NONE:I = 0x0

.field public static final SCSD_STATE_NUMBER:I = 0x8

.field public static final SCSD_STATE_OFF:I = 0x1

.field public static final SCSD_STATE_PARTIAL:I = 0x2

.field public static final SCSD_STATE_STANDBY:I = 0x5

.field public static final SCSD_STATE_STANDBY_IN:I = 0x4

.field public static final SCSD_STATE_STANDBY_OUT:I = 0x3

.field private static final TAG:Ljava/lang/String; = "CarPowerYfveManager"

.field public static final USAGEMODE_ABANDONED:I = 0x0

.field public static final USAGEMODE_ACTIVE:I = 0x3

.field public static final USAGEMODE_CONVENIENCE:I = 0x2

.field public static final USAGEMODE_DRIVING:I = 0x4

.field public static final USAGEMODE_INACTIVE:I = 0x1


# instance fields
.field private mCarPowerListenerToService:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

.field private final mHandler:Landroid/os/Handler;

.field private final mListeners:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/CarPowerYfveManager$OnPowerChangedListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Landroid/car/ICarPower;


# direct methods
.method constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 1
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 75
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 48
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/CarPowerYfveManager;->mListeners:Landroid/util/ArraySet;

    .line 76
    invoke-static {p2}, Landroid/car/ICarPower$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarPower;

    move-result-object v0

    iput-object v0, p0, Landroid/car/CarPowerYfveManager;->mService:Landroid/car/ICarPower;

    .line 77
    iput-object p3, p0, Landroid/car/CarPowerYfveManager;->mHandler:Landroid/os/Handler;

    .line 78
    return-void
.end method

.method static synthetic access$000(Landroid/car/CarPowerYfveManager;I)V
    .locals 0
    .param p0, "x0"    # Landroid/car/CarPowerYfveManager;
    .param p1, "x1"    # I

    .line 42
    invoke-direct {p0, p1}, Landroid/car/CarPowerYfveManager;->handlePowerSysStateChangeStart(I)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/CarPowerYfveManager;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Landroid/car/CarPowerYfveManager;

    .line 42
    iget-object v0, p0, Landroid/car/CarPowerYfveManager;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$200(Landroid/car/CarPowerYfveManager;I)V
    .locals 0
    .param p0, "x0"    # Landroid/car/CarPowerYfveManager;
    .param p1, "x1"    # I

    .line 42
    invoke-direct {p0, p1}, Landroid/car/CarPowerYfveManager;->handlePowerSysStateChangeComplete(I)V

    return-void
.end method

.method static synthetic access$300(Landroid/car/CarPowerYfveManager;I)V
    .locals 0
    .param p0, "x0"    # Landroid/car/CarPowerYfveManager;
    .param p1, "x1"    # I

    .line 42
    invoke-direct {p0, p1}, Landroid/car/CarPowerYfveManager;->handlePowerCarModeStateChanged(I)V

    return-void
.end method

.method static synthetic access$400(Landroid/car/CarPowerYfveManager;I)V
    .locals 0
    .param p0, "x0"    # Landroid/car/CarPowerYfveManager;
    .param p1, "x1"    # I

    .line 42
    invoke-direct {p0, p1}, Landroid/car/CarPowerYfveManager;->handlePowerUsageModeStateChanged(I)V

    return-void
.end method

.method private handlePowerCarModeStateChanged(I)V
    .locals 3
    .param p1, "state"    # I

    .line 191
    monitor-enter p0

    .line 192
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/CarPowerYfveManager;->mListeners:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 193
    .local v0, "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/CarPowerYfveManager$OnPowerChangedListener;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 195
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/CarPowerYfveManager$OnPowerChangedListener;

    .line 196
    .local v2, "l":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    invoke-interface {v2, p1}, Landroid/car/CarPowerYfveManager$OnPowerChangedListener;->onCarModeStateChanged(I)V

    .line 197
    .end local v2    # "l":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    goto :goto_0

    .line 199
    :cond_0
    return-void

    .line 193
    .end local v0    # "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/CarPowerYfveManager$OnPowerChangedListener;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private handlePowerSysStateChangeComplete(I)V
    .locals 3
    .param p1, "state"    # I

    .line 180
    monitor-enter p0

    .line 181
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/CarPowerYfveManager;->mListeners:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 182
    .local v0, "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/CarPowerYfveManager$OnPowerChangedListener;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 183
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 184
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/CarPowerYfveManager$OnPowerChangedListener;

    .line 185
    .local v2, "l":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    invoke-interface {v2, p1}, Landroid/car/CarPowerYfveManager$OnPowerChangedListener;->onSysStateChangeComplete(I)V

    .line 186
    .end local v2    # "l":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    goto :goto_0

    .line 188
    :cond_0
    return-void

    .line 182
    .end local v0    # "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/CarPowerYfveManager$OnPowerChangedListener;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private handlePowerSysStateChangeStart(I)V
    .locals 3
    .param p1, "state"    # I

    .line 169
    monitor-enter p0

    .line 170
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/CarPowerYfveManager;->mListeners:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 171
    .local v0, "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/CarPowerYfveManager$OnPowerChangedListener;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 172
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 173
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/CarPowerYfveManager$OnPowerChangedListener;

    .line 174
    .local v2, "l":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    invoke-interface {v2, p1}, Landroid/car/CarPowerYfveManager$OnPowerChangedListener;->onSysStateChangeStart(I)V

    .line 175
    .end local v2    # "l":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    goto :goto_0

    .line 177
    :cond_0
    return-void

    .line 171
    .end local v0    # "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/CarPowerYfveManager$OnPowerChangedListener;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private handlePowerUsageModeStateChanged(I)V
    .locals 3
    .param p1, "state"    # I

    .line 202
    monitor-enter p0

    .line 203
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/CarPowerYfveManager;->mListeners:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 204
    .local v0, "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/CarPowerYfveManager$OnPowerChangedListener;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 205
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 206
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/CarPowerYfveManager$OnPowerChangedListener;

    .line 207
    .local v2, "l":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    invoke-interface {v2, p1}, Landroid/car/CarPowerYfveManager$OnPowerChangedListener;->onUsageModeStateChanged(I)V

    .line 208
    .end local v2    # "l":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    goto :goto_0

    .line 210
    :cond_0
    return-void

    .line 204
    .end local v0    # "listeners":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/CarPowerYfveManager$OnPowerChangedListener;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private registerCarPowerListener()Z
    .locals 3

    .line 152
    iget-object v0, p0, Landroid/car/CarPowerYfveManager;->mCarPowerListenerToService:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 153
    new-instance v0, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

    invoke-direct {v0, p0, p0}, Landroid/car/CarPowerYfveManager$CarPowerListenerToService;-><init>(Landroid/car/CarPowerYfveManager;Landroid/car/CarPowerYfveManager;)V

    iput-object v0, p0, Landroid/car/CarPowerYfveManager;->mCarPowerListenerToService:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

    .line 159
    :try_start_0
    iget-object v2, p0, Landroid/car/CarPowerYfveManager;->mService:Landroid/car/ICarPower;

    invoke-interface {v2, v0}, Landroid/car/ICarPower;->registerCarPowerListener(Landroid/car/ICarPowerListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 163
    nop

    .line 164
    return v1

    .line 160
    :catch_0
    move-exception v0

    .line 161
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "CarPowerYfveManager"

    const-string/jumbo v2, "registerCarPowerListener RemoteException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 162
    const/4 v1, 0x0

    return v1

    .line 155
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_0
    return v1
.end method


# virtual methods
.method public declared-synchronized getCarModeState()I
    .locals 3

    monitor-enter p0

    .line 134
    :try_start_0
    iget-object v0, p0, Landroid/car/CarPowerYfveManager;->mService:Landroid/car/ICarPower;

    invoke-interface {v0}, Landroid/car/ICarPower;->getCarModeState()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 133
    .end local p0    # "this":Landroid/car/CarPowerYfveManager;
    :catchall_0
    move-exception v0

    goto :goto_0

    .line 135
    :catch_0
    move-exception v0

    .line 136
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1
    const-string v1, "CarPowerYfveManager"

    const-string/jumbo v2, "unregisterCallback RemoteException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 138
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    const/4 v0, -0x1

    monitor-exit p0

    return v0

    .line 133
    :goto_0
    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getUsageModeState()I
    .locals 3

    monitor-enter p0

    .line 143
    :try_start_0
    iget-object v0, p0, Landroid/car/CarPowerYfveManager;->mService:Landroid/car/ICarPower;

    invoke-interface {v0}, Landroid/car/ICarPower;->getUsageModeState()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 142
    .end local p0    # "this":Landroid/car/CarPowerYfveManager;
    :catchall_0
    move-exception v0

    goto :goto_0

    .line 144
    :catch_0
    move-exception v0

    .line 145
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_1
    const-string v1, "CarPowerYfveManager"

    const-string/jumbo v2, "unregisterCallback RemoteException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 147
    nop

    .end local v0    # "e":Landroid/os/RemoteException;
    const/4 v0, -0x1

    monitor-exit p0

    return v0

    .line 142
    :goto_0
    monitor-exit p0

    throw v0
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 214
    monitor-enter p0

    .line 215
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Landroid/car/CarPowerYfveManager;->mCarPowerListenerToService:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

    .line 216
    monitor-exit p0

    .line 217
    return-void

    .line 216
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public declared-synchronized registerListener(Landroid/car/CarPowerYfveManager$OnPowerChangedListener;)Z
    .locals 2
    .param p1, "listener"    # Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    monitor-enter p0

    .line 103
    if-eqz p1, :cond_0

    .line 107
    :try_start_0
    iget-object v0, p0, Landroid/car/CarPowerYfveManager;->mListeners:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 109
    invoke-direct {p0}, Landroid/car/CarPowerYfveManager;->registerCarPowerListener()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    .line 102
    .end local p0    # "this":Landroid/car/CarPowerYfveManager;
    .end local p1    # "listener":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    :catchall_0
    move-exception p1

    goto :goto_0

    .line 104
    .restart local p1    # "listener":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "null listener"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 102
    .end local p1    # "listener":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    :goto_0
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unregisterCallback(Landroid/car/CarPowerYfveManager$OnPowerChangedListener;)V
    .locals 3
    .param p1, "listener"    # Landroid/car/CarPowerYfveManager$OnPowerChangedListener;

    monitor-enter p0

    .line 121
    :try_start_0
    iget-object v0, p0, Landroid/car/CarPowerYfveManager;->mListeners:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 122
    iget-object v0, p0, Landroid/car/CarPowerYfveManager;->mListeners:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 124
    :try_start_1
    iget-object v0, p0, Landroid/car/CarPowerYfveManager;->mService:Landroid/car/ICarPower;

    iget-object v1, p0, Landroid/car/CarPowerYfveManager;->mCarPowerListenerToService:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;

    invoke-interface {v0, v1}, Landroid/car/ICarPower;->unregisterCarPowerListener(Landroid/car/ICarPowerListener;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 127
    goto :goto_0

    .line 125
    .end local p0    # "this":Landroid/car/CarPowerYfveManager;
    :catch_0
    move-exception v0

    .line 126
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_2
    const-string v1, "CarPowerYfveManager"

    const-string/jumbo v2, "unregisterCallback RemoteException"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 128
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/CarPowerYfveManager;->mCarPowerListenerToService:Landroid/car/CarPowerYfveManager$CarPowerListenerToService;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 130
    :cond_0
    monitor-exit p0

    return-void

    .line 120
    .end local p1    # "listener":Landroid/car/CarPowerYfveManager$OnPowerChangedListener;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
