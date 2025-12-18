.class public final Landroid/car/watchdog/CarWatchdogManager;
.super Landroid/car/CarManagerBase;
.source "CarWatchdogManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/watchdog/CarWatchdogManager$SessionInfo;,
        Landroid/car/watchdog/CarWatchdogManager$ICarWatchdogClientImpl;,
        Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;,
        Landroid/car/watchdog/CarWatchdogManager$TimeoutLengthEnum;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = false

.field private static final INVALID_SESSION_ID:I = -0x1

.field private static final NUMBER_OF_CONDITIONS_TO_BE_MET:I = 0x2

.field private static final TAG:Ljava/lang/String;

.field public static final TIMEOUT_CRITICAL:I = 0x0

.field public static final TIMEOUT_MODERATE:I = 0x1

.field public static final TIMEOUT_NORMAL:I = 0x2

.field private static final WHAT_CHECK_MAIN_THREAD:I = 0x1


# instance fields
.field private mCallbackExecutor:Ljava/util/concurrent/Executor;

.field private final mClientImpl:Landroid/car/watchdog/CarWatchdogManager$ICarWatchdogClientImpl;

.field private final mLock:Ljava/lang/Object;

.field private final mMainHandler:Landroid/os/Handler;

.field private mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

.field private mRemainingConditions:I

.field private final mService:Landroid/car/watchdog/ICarWatchdogService;

.field private mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 52
    const-class v0, Landroid/car/watchdog/CarWatchdogManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/watchdog/CarWatchdogManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 2
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 131
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 80
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mMainHandler:Landroid/os/Handler;

    .line 82
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    .line 87
    new-instance v0, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    const/4 v1, -0x1

    invoke-direct {v0, p0, v1, v1}, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;-><init>(Landroid/car/watchdog/CarWatchdogManager;II)V

    iput-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    .line 132
    invoke-static {p2}, Landroid/car/watchdog/ICarWatchdogService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/watchdog/ICarWatchdogService;

    move-result-object v0

    iput-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mService:Landroid/car/watchdog/ICarWatchdogService;

    .line 133
    new-instance v0, Landroid/car/watchdog/CarWatchdogManager$ICarWatchdogClientImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/watchdog/CarWatchdogManager$ICarWatchdogClientImpl;-><init>(Landroid/car/watchdog/CarWatchdogManager;Landroid/car/watchdog/CarWatchdogManager$1;)V

    iput-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mClientImpl:Landroid/car/watchdog/CarWatchdogManager$ICarWatchdogClientImpl;

    .line 134
    return-void
.end method

.method static synthetic access$100(Landroid/car/watchdog/CarWatchdogManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/watchdog/CarWatchdogManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 50
    invoke-direct {p0, p1, p2}, Landroid/car/watchdog/CarWatchdogManager;->checkClientStatus(II)V

    return-void
.end method

.method static synthetic access$200(Landroid/car/watchdog/CarWatchdogManager;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/watchdog/CarWatchdogManager;

    .line 50
    invoke-direct {p0}, Landroid/car/watchdog/CarWatchdogManager;->notifyProcessTermination()V

    return-void
.end method

.method private checkClientStatus(II)V
    .locals 5
    .param p1, "sessionId"    # I
    .param p2, "timeout"    # I

    .line 241
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mMainHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeMessages(I)V

    .line 242
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 243
    :try_start_0
    iget-object v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    if-nez v2, :cond_0

    .line 244
    sget-object v1, Landroid/car/watchdog/CarWatchdogManager;->TAG:Ljava/lang/String;

    const-string v2, "Cannot check client status. The client has not been registered."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 245
    monitor-exit v0

    return-void

    .line 247
    :cond_0
    iget-object v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    iput p1, v2, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;->currentId:I

    .line 248
    iget-object v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    .line 249
    .local v2, "client":Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    iget-object v3, p0, Landroid/car/watchdog/CarWatchdogManager;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 250
    .local v3, "executor":Ljava/util/concurrent/Executor;
    const/4 v4, 0x2

    iput v4, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    .line 251
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 255
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mMainHandler:Landroid/os/Handler;

    sget-object v4, Landroid/car/watchdog/-$$Lambda$CarWatchdogManager$kFmjLtJdjtDl6LIbITNQIMVk37Y;->INSTANCE:Landroid/car/watchdog/-$$Lambda$CarWatchdogManager$kFmjLtJdjtDl6LIbITNQIMVk37Y;

    invoke-static {v4, p0}, Lcom/android/internal/util/function/pooled/PooledLambda;->obtainMessage(Ljava/util/function/Consumer;Ljava/lang/Object;)Landroid/os/Message;

    move-result-object v4

    .line 256
    invoke-virtual {v4, v1}, Landroid/os/Message;->setWhat(I)Landroid/os/Message;

    move-result-object v1

    .line 255
    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 258
    new-instance v0, Landroid/car/watchdog/-$$Lambda$CarWatchdogManager$dZ8USxGrd1QOKUXHqW13UuI_OcA;

    invoke-direct {v0, p0, v2, p1, p2}, Landroid/car/watchdog/-$$Lambda$CarWatchdogManager$dZ8USxGrd1QOKUXHqW13UuI_OcA;-><init>(Landroid/car/watchdog/CarWatchdogManager;Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;II)V

    invoke-interface {v3, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 275
    return-void

    .line 251
    .end local v2    # "client":Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .end local v3    # "executor":Ljava/util/concurrent/Executor;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private checkConditionLocked()Z
    .locals 2

    .line 291
    iget v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    if-gez v0, :cond_0

    .line 292
    sget-object v0, Landroid/car/watchdog/CarWatchdogManager;->TAG:Ljava/lang/String;

    const-string v1, "Remaining condition is less than zero: should not happen"

    invoke-static {v0, v1}, Landroid/util/Log;->wtf(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    :cond_0
    iget v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    if-nez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private checkMainThread()V
    .locals 3

    .line 280
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 281
    :try_start_0
    iget v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    .line 282
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    iget v1, v1, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;->currentId:I

    .line 283
    .local v1, "sessionId":I
    invoke-direct {p0}, Landroid/car/watchdog/CarWatchdogManager;->checkConditionLocked()Z

    move-result v2

    .line 284
    .local v2, "shouldReport":Z
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    if-eqz v2, :cond_0

    .line 286
    invoke-direct {p0, v1}, Landroid/car/watchdog/CarWatchdogManager;->reportToService(I)V

    .line 288
    :cond_0
    return-void

    .line 284
    .end local v1    # "sessionId":I
    .end local v2    # "shouldReport":Z
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static synthetic lambda$kFmjLtJdjtDl6LIbITNQIMVk37Y(Landroid/car/watchdog/CarWatchdogManager;)V
    .locals 0

    invoke-direct {p0}, Landroid/car/watchdog/CarWatchdogManager;->checkMainThread()V

    return-void
.end method

.method static synthetic lambda$notifyProcessTermination$1(Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;)V
    .locals 0
    .param p0, "client"    # Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    .line 316
    invoke-virtual {p0}, Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;->onPrepareProcessTermination()V

    return-void
.end method

.method private notifyProcessTermination()V
    .locals 3

    .line 308
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 309
    :try_start_0
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    if-nez v1, :cond_0

    .line 310
    sget-object v1, Landroid/car/watchdog/CarWatchdogManager;->TAG:Ljava/lang/String;

    const-string v2, "Cannot notify the client. The client has not been registered."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 311
    monitor-exit v0

    return-void

    .line 313
    :cond_0
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    .line 314
    .local v1, "client":Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    iget-object v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 315
    .local v2, "executor":Ljava/util/concurrent/Executor;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 316
    new-instance v0, Landroid/car/watchdog/-$$Lambda$CarWatchdogManager$169iZNfvofq4iuoUIGB9oxuYchQ;

    invoke-direct {v0, v1}, Landroid/car/watchdog/-$$Lambda$CarWatchdogManager$169iZNfvofq4iuoUIGB9oxuYchQ;-><init>(Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;)V

    invoke-interface {v2, v0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 317
    return-void

    .line 315
    .end local v1    # "client":Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .end local v2    # "executor":Ljava/util/concurrent/Executor;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private reportToService(I)V
    .locals 2
    .param p1, "sessionId"    # I

    .line 299
    :try_start_0
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mService:Landroid/car/watchdog/ICarWatchdogService;

    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mClientImpl:Landroid/car/watchdog/CarWatchdogManager$ICarWatchdogClientImpl;

    invoke-interface {v0, v1, p1}, Landroid/car/watchdog/ICarWatchdogService;->tellClientAlive(Landroid/car/watchdog/ICarWatchdogServiceCallback;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 302
    goto :goto_0

    .line 300
    :catch_0
    move-exception v0

    .line 301
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/watchdog/CarWatchdogManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 303
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method


# virtual methods
.method public synthetic lambda$checkClientStatus$0$CarWatchdogManager(Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;II)V
    .locals 3
    .param p1, "client"    # Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .param p2, "sessionId"    # I
    .param p3, "timeout"    # I

    .line 259
    invoke-virtual {p1, p2, p3}, Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;->onCheckHealthStatus(II)Z

    move-result v0

    .line 260
    .local v0, "checkDone":Z
    if-eqz v0, :cond_1

    .line 262
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 263
    :try_start_0
    iget-object v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    iget v2, v2, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;->lastReportedId:I

    if-ne v2, p2, :cond_0

    .line 264
    monitor-exit v1

    return-void

    .line 266
    :cond_0
    iget-object v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    iput p2, v2, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;->lastReportedId:I

    .line 267
    iget v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    .line 268
    invoke-direct {p0}, Landroid/car/watchdog/CarWatchdogManager;->checkConditionLocked()Z

    move-result v2

    .line 269
    .local v2, "shouldReport":Z
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 270
    if-eqz v2, :cond_1

    .line 271
    invoke-direct {p0, p2}, Landroid/car/watchdog/CarWatchdogManager;->reportToService(I)V

    goto :goto_0

    .line 269
    .end local v2    # "shouldReport":Z
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2

    .line 274
    :cond_1
    :goto_0
    return-void
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 236
    return-void
.end method

.method public registerClient(Ljava/util/concurrent/Executor;Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;I)V
    .locals 3
    .param p1, "executor"    # Ljava/util/concurrent/Executor;
    .param p2, "client"    # Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .param p3, "timeout"    # I

    .line 151
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 152
    :try_start_0
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    if-ne v1, p2, :cond_0

    .line 153
    monitor-exit v0

    return-void

    .line 155
    :cond_0
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    if-nez v1, :cond_1

    .line 159
    iput-object p2, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    .line 160
    iput-object p1, p0, Landroid/car/watchdog/CarWatchdogManager;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 161
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 163
    :try_start_1
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mService:Landroid/car/watchdog/ICarWatchdogService;

    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mClientImpl:Landroid/car/watchdog/CarWatchdogManager$ICarWatchdogClientImpl;

    invoke-interface {v0, v1, p3}, Landroid/car/watchdog/ICarWatchdogService;->registerClient(Landroid/car/watchdog/ICarWatchdogServiceCallback;I)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 172
    goto :goto_0

    .line 167
    :catch_0
    move-exception v0

    move-object v1, v0

    .line 168
    .local v1, "e":Landroid/os/RemoteException;
    iget-object v2, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    monitor-enter v2

    .line 169
    const/4 v0, 0x0

    :try_start_2
    iput-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    .line 170
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 171
    invoke-virtual {p0, v1}, Landroid/car/watchdog/CarWatchdogManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 173
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 170
    .restart local v1    # "e":Landroid/os/RemoteException;
    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    .line 156
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_1
    :try_start_4
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot register the client. Only one client can be registered."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/watchdog/CarWatchdogManager;
    .end local p1    # "executor":Ljava/util/concurrent/Executor;
    .end local p2    # "client":Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .end local p3    # "timeout":I
    throw v1

    .line 161
    .restart local p0    # "this":Landroid/car/watchdog/CarWatchdogManager;
    .restart local p1    # "executor":Ljava/util/concurrent/Executor;
    .restart local p2    # "client":Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .restart local p3    # "timeout":I
    :catchall_1
    move-exception v1

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    throw v1
.end method

.method public tellClientAlive(Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;I)V
    .locals 4
    .param p1, "client"    # Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .param p2, "sessionId"    # I

    .line 211
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 212
    :try_start_0
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    if-ne v1, p1, :cond_3

    .line 216
    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq p2, v1, :cond_0

    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    iget v1, v1, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;->currentId:I

    if-ne v1, p2, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const-string v3, "Cannot report client status. The given session id doesn\'t match the current one."

    invoke-static {v1, v3}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 219
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    iget v1, v1, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;->lastReportedId:I

    if-ne v1, p2, :cond_1

    .line 220
    sget-object v1, Landroid/car/watchdog/CarWatchdogManager;->TAG:Ljava/lang/String;

    const-string v2, "The given session id is already reported."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    monitor-exit v0

    return-void

    .line 223
    :cond_1
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mSession:Landroid/car/watchdog/CarWatchdogManager$SessionInfo;

    iput p2, v1, Landroid/car/watchdog/CarWatchdogManager$SessionInfo;->lastReportedId:I

    .line 224
    iget v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    sub-int/2addr v1, v2

    iput v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRemainingConditions:I

    .line 225
    invoke-direct {p0}, Landroid/car/watchdog/CarWatchdogManager;->checkConditionLocked()Z

    move-result v1

    .line 226
    .local v1, "shouldReport":Z
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 227
    if-eqz v1, :cond_2

    .line 228
    invoke-direct {p0, p2}, Landroid/car/watchdog/CarWatchdogManager;->reportToService(I)V

    .line 230
    :cond_2
    return-void

    .line 213
    .end local v1    # "shouldReport":Z
    :cond_3
    :try_start_1
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot report client status. The client has not been registered."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/watchdog/CarWatchdogManager;
    .end local p1    # "client":Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .end local p2    # "sessionId":I
    throw v1

    .line 226
    .restart local p0    # "this":Landroid/car/watchdog/CarWatchdogManager;
    .restart local p1    # "client":Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;
    .restart local p2    # "sessionId":I
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public unregisterClient(Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;)V
    .locals 3
    .param p1, "client"    # Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    .line 182
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 183
    :try_start_0
    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    if-eq v1, p1, :cond_0

    .line 184
    sget-object v1, Landroid/car/watchdog/CarWatchdogManager;->TAG:Ljava/lang/String;

    const-string v2, "Cannot unregister the client. It has not been registered."

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 185
    monitor-exit v0

    return-void

    .line 187
    :cond_0
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mRegisteredClient:Landroid/car/watchdog/CarWatchdogManager$CarWatchdogClientCallback;

    .line 188
    iput-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mCallbackExecutor:Ljava/util/concurrent/Executor;

    .line 189
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 191
    :try_start_1
    iget-object v0, p0, Landroid/car/watchdog/CarWatchdogManager;->mService:Landroid/car/watchdog/ICarWatchdogService;

    iget-object v1, p0, Landroid/car/watchdog/CarWatchdogManager;->mClientImpl:Landroid/car/watchdog/CarWatchdogManager$ICarWatchdogClientImpl;

    invoke-interface {v0, v1}, Landroid/car/watchdog/ICarWatchdogService;->unregisterClient(Landroid/car/watchdog/ICarWatchdogServiceCallback;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 197
    goto :goto_0

    .line 195
    :catch_0
    move-exception v0

    .line 196
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/watchdog/CarWatchdogManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 198
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 189
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
