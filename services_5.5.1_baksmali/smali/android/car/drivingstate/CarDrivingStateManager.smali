.class public final Landroid/car/drivingstate/CarDrivingStateManager;
.super Landroid/car/CarManagerBase;
.source "CarDrivingStateManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/drivingstate/CarDrivingStateManager$EventCallbackHandler;,
        Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;,
        Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    }
.end annotation


# static fields
.field private static final DBG:Z = false

.field private static final MSG_HANDLE_DRIVING_STATE_CHANGE:I = 0x0

.field private static final TAG:Ljava/lang/String; = "CarDrivingStateMgr"

.field private static final VDBG:Z = false


# instance fields
.field private final mDrivingService:Landroid/car/drivingstate/ICarDrivingState;

.field private mDrvStateEventListener:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;

.field private final mEventCallbackHandler:Landroid/car/drivingstate/CarDrivingStateManager$EventCallbackHandler;

.field private mListenerToService:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 2
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 56
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 57
    invoke-static {p2}, Landroid/car/drivingstate/ICarDrivingState$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarDrivingState;

    move-result-object v0

    iput-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrivingService:Landroid/car/drivingstate/ICarDrivingState;

    .line 58
    new-instance v0, Landroid/car/drivingstate/CarDrivingStateManager$EventCallbackHandler;

    invoke-virtual {p0}, Landroid/car/drivingstate/CarDrivingStateManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/car/drivingstate/CarDrivingStateManager$EventCallbackHandler;-><init>(Landroid/car/drivingstate/CarDrivingStateManager;Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mEventCallbackHandler:Landroid/car/drivingstate/CarDrivingStateManager$EventCallbackHandler;

    .line 59
    return-void
.end method

.method static synthetic access$000(Landroid/car/drivingstate/CarDrivingStateManager;Landroid/car/drivingstate/CarDrivingStateEvent;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/drivingstate/CarDrivingStateManager;
    .param p1, "x1"    # Landroid/car/drivingstate/CarDrivingStateEvent;

    .line 42
    invoke-direct {p0, p1}, Landroid/car/drivingstate/CarDrivingStateManager;->handleDrivingStateChanged(Landroid/car/drivingstate/CarDrivingStateEvent;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/drivingstate/CarDrivingStateManager;Landroid/car/drivingstate/CarDrivingStateEvent;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/drivingstate/CarDrivingStateManager;
    .param p1, "x1"    # Landroid/car/drivingstate/CarDrivingStateEvent;

    .line 42
    invoke-direct {p0, p1}, Landroid/car/drivingstate/CarDrivingStateManager;->dispatchDrivingStateChangeToClient(Landroid/car/drivingstate/CarDrivingStateEvent;)V

    return-void
.end method

.method private dispatchDrivingStateChangeToClient(Landroid/car/drivingstate/CarDrivingStateEvent;)V
    .locals 1
    .param p1, "event"    # Landroid/car/drivingstate/CarDrivingStateEvent;

    .line 241
    if-nez p1, :cond_0

    .line 242
    return-void

    .line 245
    :cond_0
    monitor-enter p0

    .line 246
    :try_start_0
    iget-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrvStateEventListener:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;

    .line 247
    .local v0, "listener":Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 248
    if-eqz v0, :cond_1

    .line 249
    invoke-interface {v0, p1}, Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;->onDrivingStateChanged(Landroid/car/drivingstate/CarDrivingStateEvent;)V

    .line 251
    :cond_1
    return-void

    .line 247
    .end local v0    # "listener":Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private handleDrivingStateChanged(Landroid/car/drivingstate/CarDrivingStateEvent;)V
    .locals 2
    .param p1, "event"    # Landroid/car/drivingstate/CarDrivingStateEvent;

    .line 207
    iget-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mEventCallbackHandler:Landroid/car/drivingstate/CarDrivingStateManager$EventCallbackHandler;

    .line 208
    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/car/drivingstate/CarDrivingStateManager$EventCallbackHandler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    .line 207
    invoke-virtual {v0, v1}, Landroid/car/drivingstate/CarDrivingStateManager$EventCallbackHandler;->sendMessage(Landroid/os/Message;)Z

    .line 210
    return-void
.end method


# virtual methods
.method public getCurrentCarDrivingState()Landroid/car/drivingstate/CarDrivingStateEvent;
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 150
    :try_start_0
    iget-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrivingService:Landroid/car/drivingstate/ICarDrivingState;

    invoke-interface {v0}, Landroid/car/drivingstate/ICarDrivingState;->getCurrentDrivingState()Landroid/car/drivingstate/CarDrivingStateEvent;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 151
    :catch_0
    move-exception v0

    .line 152
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/car/drivingstate/CarDrivingStateManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/drivingstate/CarDrivingStateEvent;

    return-object v1
.end method

.method public injectDrivingState(I)V
    .locals 3
    .param p1, "drivingState"    # I

    .line 168
    new-instance v0, Landroid/car/drivingstate/CarDrivingStateEvent;

    .line 169
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v1

    invoke-direct {v0, p1, v1, v2}, Landroid/car/drivingstate/CarDrivingStateEvent;-><init>(IJ)V

    .line 171
    .local v0, "event":Landroid/car/drivingstate/CarDrivingStateEvent;
    :try_start_0
    iget-object v1, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrivingService:Landroid/car/drivingstate/ICarDrivingState;

    invoke-interface {v1, v0}, Landroid/car/drivingstate/ICarDrivingState;->injectDrivingState(Landroid/car/drivingstate/CarDrivingStateEvent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    goto :goto_0

    .line 172
    :catch_0
    move-exception v1

    .line 173
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/drivingstate/CarDrivingStateManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 175
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method public declared-synchronized onCarDisconnected()V
    .locals 1

    monitor-enter p0

    .line 64
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mListenerToService:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;

    .line 65
    iput-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrvStateEventListener:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    monitor-exit p0

    return-void

    .line 63
    .end local p0    # "this":Landroid/car/drivingstate/CarDrivingStateManager;
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized registerListener(Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;)V
    .locals 2
    .param p1, "listener"    # Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    monitor-enter p0

    .line 91
    if-eqz p1, :cond_2

    .line 98
    :try_start_0
    iget-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrvStateEventListener:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    .line 102
    monitor-exit p0

    return-void

    .line 104
    :cond_0
    :try_start_1
    iput-object p1, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrvStateEventListener:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    :try_start_2
    iget-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mListenerToService:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;

    if-nez v0, :cond_1

    .line 107
    new-instance v0, Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;

    invoke-direct {v0, p0}, Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;-><init>(Landroid/car/drivingstate/CarDrivingStateManager;)V

    iput-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mListenerToService:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;

    .line 110
    .end local p0    # "this":Landroid/car/drivingstate/CarDrivingStateManager;
    :cond_1
    iget-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrivingService:Landroid/car/drivingstate/ICarDrivingState;

    iget-object v1, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mListenerToService:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;

    invoke-interface {v0, v1}, Landroid/car/drivingstate/ICarDrivingState;->registerDrivingStateChangeListener(Landroid/car/drivingstate/ICarDrivingStateChangeListener;)V
    :try_end_2
    .catch Landroid/os/RemoteException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 113
    goto :goto_0

    .line 111
    :catch_0
    move-exception v0

    .line 112
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_3
    invoke-virtual {p0, v0}, Landroid/car/drivingstate/CarDrivingStateManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 114
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    monitor-exit p0

    return-void

    .line 90
    .end local p1    # "listener":Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    :catchall_0
    move-exception p1

    goto :goto_1

    .line 95
    .restart local p1    # "listener":Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    :cond_2
    :try_start_4
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Listener is null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 90
    .end local p1    # "listener":Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    :goto_1
    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized unregisterListener()V
    .locals 2
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    monitor-enter p0

    .line 124
    :try_start_0
    iget-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrvStateEventListener:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 128
    monitor-exit p0

    return-void

    .line 131
    :cond_0
    :try_start_1
    iget-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrivingService:Landroid/car/drivingstate/ICarDrivingState;

    iget-object v1, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mListenerToService:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;

    invoke-interface {v0, v1}, Landroid/car/drivingstate/ICarDrivingState;->unregisterDrivingStateChangeListener(Landroid/car/drivingstate/ICarDrivingStateChangeListener;)V

    .line 132
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mDrvStateEventListener:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateEventListener;

    .line 133
    iput-object v0, p0, Landroid/car/drivingstate/CarDrivingStateManager;->mListenerToService:Landroid/car/drivingstate/CarDrivingStateManager$CarDrivingStateChangeListenerToService;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 136
    goto :goto_0

    .line 134
    .end local p0    # "this":Landroid/car/drivingstate/CarDrivingStateManager;
    :catch_0
    move-exception v0

    .line 135
    .local v0, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {p0, v0}, Landroid/car/drivingstate/CarDrivingStateManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 137
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    monitor-exit p0

    return-void

    .line 123
    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
