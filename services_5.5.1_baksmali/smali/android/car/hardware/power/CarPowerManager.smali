.class public Landroid/car/hardware/power/CarPowerManager;
.super Landroid/car/CarManagerBase;
.source "CarPowerManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;,
        Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;
    }
.end annotation


# static fields
.field private static final DBG:Z = false

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mFuture:Ljava/util/concurrent/CompletableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CompletableFuture<",
            "Ljava/lang/Void;",
            ">;"
        }
    .end annotation
.end field

.field private mListener:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

.field private mListenerToService:Landroid/car/hardware/power/ICarPowerStateListener;

.field private mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

.field private final mLock:Ljava/lang/Object;

.field private final mService:Landroid/car/hardware/power/ICarPower;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 39
    const-class v0, Landroid/car/hardware/power/CarPowerManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/hardware/power/CarPowerManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 1
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 142
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 41
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mLock:Ljava/lang/Object;

    .line 143
    invoke-static {p2}, Landroid/car/hardware/power/ICarPower$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/power/ICarPower;

    move-result-object v0

    iput-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mService:Landroid/car/hardware/power/ICarPower;

    .line 144
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/power/CarPowerManager;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroid/car/hardware/power/CarPowerManager;

    .line 37
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$100(Landroid/car/hardware/power/CarPowerManager;I)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/power/CarPowerManager;
    .param p1, "x1"    # I

    .line 37
    invoke-direct {p0, p1}, Landroid/car/hardware/power/CarPowerManager;->updateFutureLocked(I)V

    return-void
.end method

.method static synthetic access$200(Landroid/car/hardware/power/CarPowerManager;)Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;
    .locals 1
    .param p0, "x0"    # Landroid/car/hardware/power/CarPowerManager;

    .line 37
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    return-object v0
.end method

.method static synthetic access$300(Landroid/car/hardware/power/CarPowerManager;)Ljava/util/concurrent/CompletableFuture;
    .locals 1
    .param p0, "x0"    # Landroid/car/hardware/power/CarPowerManager;

    .line 37
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mFuture:Ljava/util/concurrent/CompletableFuture;

    return-object v0
.end method

.method static synthetic access$400(Landroid/car/hardware/power/CarPowerManager;)Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;
    .locals 1
    .param p0, "x0"    # Landroid/car/hardware/power/CarPowerManager;

    .line 37
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mListener:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

    return-object v0
.end method

.method private cleanupFutureLocked()V
    .locals 2

    .line 325
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mFuture:Ljava/util/concurrent/CompletableFuture;

    if-eqz v0, :cond_1

    .line 326
    invoke-virtual {v0}, Ljava/util/concurrent/CompletableFuture;->isDone()Z

    move-result v0

    if-nez v0, :cond_0

    .line 327
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mFuture:Ljava/util/concurrent/CompletableFuture;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->cancel(Z)Z

    .line 329
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mFuture:Ljava/util/concurrent/CompletableFuture;

    .line 331
    :cond_1
    return-void
.end method

.method private setServiceForListenerLocked(Z)V
    .locals 2
    .param p1, "useCompletion"    # Z

    .line 229
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerToService:Landroid/car/hardware/power/ICarPowerStateListener;

    if-nez v0, :cond_1

    .line 230
    new-instance v0, Landroid/car/hardware/power/CarPowerManager$1;

    invoke-direct {v0, p0, p1}, Landroid/car/hardware/power/CarPowerManager$1;-><init>(Landroid/car/hardware/power/CarPowerManager;Z)V

    .line 259
    .local v0, "listenerToService":Landroid/car/hardware/power/ICarPowerStateListener;
    if-eqz p1, :cond_0

    .line 260
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mService:Landroid/car/hardware/power/ICarPower;

    invoke-interface {v1, v0}, Landroid/car/hardware/power/ICarPower;->registerListenerWithCompletion(Landroid/car/hardware/power/ICarPowerStateListener;)V

    goto :goto_0

    .line 262
    :cond_0
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mService:Landroid/car/hardware/power/ICarPower;

    invoke-interface {v1, v0}, Landroid/car/hardware/power/ICarPower;->registerListener(Landroid/car/hardware/power/ICarPowerStateListener;)V

    .line 264
    :goto_0
    iput-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerToService:Landroid/car/hardware/power/ICarPowerStateListener;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 267
    goto :goto_1

    .line 265
    :catch_0
    move-exception v1

    .line 266
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/hardware/power/CarPowerManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 269
    .end local v0    # "listenerToService":Landroid/car/hardware/power/ICarPowerStateListener;
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_1
    :goto_1
    return-void
.end method

.method private updateFutureLocked(I)V
    .locals 2
    .param p1, "state"    # I

    .line 298
    invoke-direct {p0}, Landroid/car/hardware/power/CarPowerManager;->cleanupFutureLocked()V

    .line 299
    const/4 v0, 0x7

    if-ne p1, v0, :cond_0

    .line 303
    new-instance v0, Ljava/util/concurrent/CompletableFuture;

    invoke-direct {v0}, Ljava/util/concurrent/CompletableFuture;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mFuture:Ljava/util/concurrent/CompletableFuture;

    .line 304
    new-instance v1, Landroid/car/hardware/power/-$$Lambda$CarPowerManager$OcodOGJnKRrwqzJK2haZpw0lWow;

    invoke-direct {v1, p0}, Landroid/car/hardware/power/-$$Lambda$CarPowerManager$OcodOGJnKRrwqzJK2haZpw0lWow;-><init>(Landroid/car/hardware/power/CarPowerManager;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CompletableFuture;->whenComplete(Ljava/util/function/BiConsumer;)Ljava/util/concurrent/CompletableFuture;

    .line 322
    :cond_0
    return-void
.end method


# virtual methods
.method public clearListener()V
    .locals 3

    .line 277
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 278
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerToService:Landroid/car/hardware/power/ICarPowerStateListener;

    .line 279
    .local v1, "listenerToService":Landroid/car/hardware/power/ICarPowerStateListener;
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerToService:Landroid/car/hardware/power/ICarPowerStateListener;

    .line 280
    iput-object v2, p0, Landroid/car/hardware/power/CarPowerManager;->mListener:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

    .line 281
    iput-object v2, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    .line 282
    invoke-direct {p0}, Landroid/car/hardware/power/CarPowerManager;->cleanupFutureLocked()V

    .line 283
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    if-nez v1, :cond_0

    .line 286
    sget-object v0, Landroid/car/hardware/power/CarPowerManager;->TAG:Ljava/lang/String;

    const-string/jumbo v2, "unregisterListener: listener was not registered"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 287
    return-void

    .line 291
    :cond_0
    :try_start_1
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mService:Landroid/car/hardware/power/ICarPower;

    invoke-interface {v0, v1}, Landroid/car/hardware/power/ICarPower;->unregisterListener(Landroid/car/hardware/power/ICarPowerStateListener;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 294
    goto :goto_0

    .line 292
    :catch_0
    move-exception v0

    .line 293
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/hardware/power/CarPowerManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 295
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 283
    .end local v1    # "listenerToService":Landroid/car/hardware/power/ICarPowerStateListener;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public getPowerState()I
    .locals 2

    .line 178
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mService:Landroid/car/hardware/power/ICarPower;

    invoke-interface {v0}, Landroid/car/hardware/power/ICarPower;->getPowerState()I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 179
    :catch_0
    move-exception v0

    .line 180
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/hardware/power/CarPowerManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method public synthetic lambda$updateFutureLocked$0$CarPowerManager(Ljava/lang/Void;Ljava/lang/Throwable;)V
    .locals 4
    .param p1, "result"    # Ljava/lang/Void;
    .param p2, "exception"    # Ljava/lang/Throwable;

    .line 305
    if-eqz p2, :cond_0

    instance-of v0, p2, Ljava/util/concurrent/CancellationException;

    if-nez v0, :cond_0

    .line 306
    sget-object v0, Landroid/car/hardware/power/CarPowerManager;->TAG:Ljava/lang/String;

    const-string v1, "Exception occurred while waiting for future"

    invoke-static {v0, v1, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 309
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 310
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerToService:Landroid/car/hardware/power/ICarPowerStateListener;

    .line 311
    .local v1, "listenerToService":Landroid/car/hardware/power/ICarPowerStateListener;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 313
    :try_start_1
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mService:Landroid/car/hardware/power/ICarPower;

    invoke-interface {v0, v1}, Landroid/car/hardware/power/ICarPower;->finished(Landroid/car/hardware/power/ICarPowerStateListener;)V

    .line 314
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    if-eqz v0, :cond_1

    .line 315
    sget-object v0, Landroid/car/hardware/power/CarPowerManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " finished"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 319
    :cond_1
    goto :goto_0

    .line 317
    :catch_0
    move-exception v0

    .line 318
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/hardware/power/CarPowerManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 320
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 311
    .end local v1    # "listenerToService":Landroid/car/hardware/power/ICarPowerStateListener;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public onCarDisconnected()V
    .locals 2

    .line 336
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 337
    const/4 v1, 0x0

    :try_start_0
    iput-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mListener:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

    .line 338
    iput-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    .line 339
    monitor-exit v0

    .line 340
    return-void

    .line 339
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public requestShutdownOnNextSuspend()V
    .locals 1

    .line 152
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mService:Landroid/car/hardware/power/ICarPower;

    invoke-interface {v0}, Landroid/car/hardware/power/ICarPower;->requestShutdownOnNextSuspend()V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 155
    goto :goto_0

    .line 153
    :catch_0
    move-exception v0

    .line 154
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/hardware/power/CarPowerManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 156
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public scheduleNextWakeupTime(I)V
    .locals 1
    .param p1, "seconds"    # I

    .line 164
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mService:Landroid/car/hardware/power/ICarPower;

    invoke-interface {v0, p1}, Landroid/car/hardware/power/ICarPower;->scheduleNextWakeupTime(I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 167
    goto :goto_0

    .line 165
    :catch_0
    move-exception v0

    .line 166
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/hardware/power/CarPowerManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 168
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public setListener(Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;)V
    .locals 3
    .param p1, "listener"    # Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

    .line 194
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 195
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mListener:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

    if-nez v1, :cond_0

    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    if-nez v1, :cond_0

    .line 199
    iput-object p1, p0, Landroid/car/hardware/power/CarPowerManager;->mListener:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

    .line 200
    const/4 v1, 0x0

    invoke-direct {p0, v1}, Landroid/car/hardware/power/CarPowerManager;->setServiceForListenerLocked(Z)V

    .line 201
    monitor-exit v0

    .line 202
    return-void

    .line 196
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Listener must be cleared first"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/hardware/power/CarPowerManager;
    .end local p1    # "listener":Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;
    throw v1

    .line 201
    .restart local p0    # "this":Landroid/car/hardware/power/CarPowerManager;
    .restart local p1    # "listener":Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setListenerWithCompletion(Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;)V
    .locals 3
    .param p1, "listener"    # Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    .line 218
    iget-object v0, p0, Landroid/car/hardware/power/CarPowerManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 219
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mListener:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListener;

    if-nez v1, :cond_0

    iget-object v1, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    if-nez v1, :cond_0

    .line 223
    iput-object p1, p0, Landroid/car/hardware/power/CarPowerManager;->mListenerWithCompletion:Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;

    .line 224
    const/4 v1, 0x1

    invoke-direct {p0, v1}, Landroid/car/hardware/power/CarPowerManager;->setServiceForListenerLocked(Z)V

    .line 225
    monitor-exit v0

    .line 226
    return-void

    .line 220
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Listener must be cleared first"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/hardware/power/CarPowerManager;
    .end local p1    # "listener":Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;
    throw v1

    .line 225
    .restart local p0    # "this":Landroid/car/hardware/power/CarPowerManager;
    .restart local p1    # "listener":Landroid/car/hardware/power/CarPowerManager$CarPowerStateListenerWithCompletion;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
