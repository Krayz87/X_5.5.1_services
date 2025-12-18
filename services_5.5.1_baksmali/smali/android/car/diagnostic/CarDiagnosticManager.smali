.class public final Landroid/car/diagnostic/CarDiagnosticManager;
.super Landroid/car/CarManagerBase;
.source "CarDiagnosticManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;,
        Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticEventListenerToService;,
        Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;,
        Landroid/car/diagnostic/CarDiagnosticManager$FrameType;
    }
.end annotation


# static fields
.field public static final FRAME_TYPES:[I

.field public static final FRAME_TYPE_FREEZE:I = 0x1

.field public static final FRAME_TYPE_LIVE:I

.field private static final MSG_DIAGNOSTIC_EVENTS:I


# instance fields
.field private final mActiveListeners:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;",
            ">;"
        }
    .end annotation
.end field

.field private final mHandlerCallback:Lcom/android/car/internal/SingleMessageHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/car/internal/SingleMessageHandler<",
            "Landroid/car/diagnostic/CarDiagnosticEvent;",
            ">;"
        }
    .end annotation
.end field

.field private final mListenerToService:Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticEventListenerToService;

.field private final mService:Landroid/car/diagnostic/ICarDiagnostic;

.field private final mVendorExtensionPermission:Lcom/android/car/internal/CarPermission;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 57
    const/4 v0, 0x2

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Landroid/car/diagnostic/CarDiagnosticManager;->FRAME_TYPES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x1
    .end array-data
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 76
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 65
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    .line 77
    invoke-static {p2}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/diagnostic/ICarDiagnostic;

    move-result-object v0

    iput-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    .line 78
    new-instance v0, Landroid/car/diagnostic/CarDiagnosticManager$1;

    .line 79
    invoke-virtual {p0}, Landroid/car/diagnostic/CarDiagnosticManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v1, v2}, Landroid/car/diagnostic/CarDiagnosticManager$1;-><init>(Landroid/car/diagnostic/CarDiagnosticManager;Landroid/os/Looper;I)V

    iput-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mHandlerCallback:Lcom/android/car/internal/SingleMessageHandler;

    .line 91
    new-instance v0, Lcom/android/car/internal/CarPermission;

    invoke-virtual {p0}, Landroid/car/diagnostic/CarDiagnosticManager;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "android.car.permission.CAR_VENDOR_EXTENSION"

    invoke-direct {v0, v1, v2}, Lcom/android/car/internal/CarPermission;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mVendorExtensionPermission:Lcom/android/car/internal/CarPermission;

    .line 93
    new-instance v0, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticEventListenerToService;

    invoke-direct {v0, p0}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticEventListenerToService;-><init>(Landroid/car/diagnostic/CarDiagnosticManager;)V

    iput-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mListenerToService:Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticEventListenerToService;

    .line 94
    return-void
.end method

.method static synthetic access$000(Landroid/car/diagnostic/CarDiagnosticManager;)Landroid/util/SparseArray;
    .locals 1
    .param p0, "x0"    # Landroid/car/diagnostic/CarDiagnosticManager;

    .line 48
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$100(Landroid/car/diagnostic/CarDiagnosticManager;)Lcom/android/car/internal/SingleMessageHandler;
    .locals 1
    .param p0, "x0"    # Landroid/car/diagnostic/CarDiagnosticManager;

    .line 48
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mHandlerCallback:Lcom/android/car/internal/SingleMessageHandler;

    return-object v0
.end method

.method static synthetic access$200(Landroid/car/diagnostic/CarDiagnosticManager;)Lcom/android/car/internal/CarPermission;
    .locals 1
    .param p0, "x0"    # Landroid/car/diagnostic/CarDiagnosticManager;

    .line 48
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mVendorExtensionPermission:Lcom/android/car/internal/CarPermission;

    return-object v0
.end method

.method private assertFrameType(I)V
    .locals 4
    .param p1, "frameType"    # I

    .line 116
    if-eqz p1, :cond_1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 122
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v0, v2

    .line 121
    const-string v2, "%d is not a valid diagnostic frame type"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 119
    :cond_1
    :goto_0
    return-void
.end method

.method private doUnregisterListenerLocked(Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;I)V
    .locals 4
    .param p1, "listener"    # Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;
    .param p2, "frameType"    # I

    .line 171
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    invoke-virtual {v0, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;

    .line 172
    .local v0, "listeners":Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;
    if-eqz v0, :cond_2

    .line 173
    const/4 v1, 0x0

    .line 174
    .local v1, "needsServerUpdate":Z
    invoke-virtual {v0, p1}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 175
    invoke-virtual {v0, p1}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->remove(Ljava/lang/Object;)Z

    move-result v1

    .line 177
    :cond_0
    invoke-virtual {v0}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 179
    :try_start_0
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    iget-object v3, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mListenerToService:Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticEventListenerToService;

    invoke-interface {v2, p2, v3}, Landroid/car/diagnostic/ICarDiagnostic;->unregisterDiagnosticListener(ILandroid/car/diagnostic/ICarDiagnosticEventListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 184
    goto :goto_0

    .line 181
    :catch_0
    move-exception v2

    .line 182
    .local v2, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v2}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 185
    .end local v2    # "e":Landroid/os/RemoteException;
    :goto_0
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_1

    .line 186
    :cond_1
    if-eqz v1, :cond_2

    .line 187
    invoke-virtual {v0}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->getRate()I

    move-result v2

    invoke-direct {p0, p2, v2}, Landroid/car/diagnostic/CarDiagnosticManager;->registerOrUpdateDiagnosticListener(II)Z

    .line 190
    .end local v1    # "needsServerUpdate":Z
    :cond_2
    :goto_1
    return-void
.end method

.method private registerOrUpdateDiagnosticListener(II)Z
    .locals 2
    .param p1, "frameType"    # I
    .param p2, "rate"    # I

    .line 194
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mListenerToService:Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticEventListenerToService;

    invoke-interface {v0, p1, p2, v1}, Landroid/car/diagnostic/ICarDiagnostic;->registerOrUpdateDiagnosticListener(IILandroid/car/diagnostic/ICarDiagnosticEventListener;)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 195
    :catch_0
    move-exception v0

    .line 196
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method


# virtual methods
.method public varargs clearFreezeFrames([J)Z
    .locals 2
    .param p1, "timestamps"    # [J

    .line 261
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0, p1}, Landroid/car/diagnostic/ICarDiagnostic;->clearFreezeFrames([J)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 262
    :catch_0
    move-exception v0

    .line 263
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public getFreezeFrame(J)Landroid/car/diagnostic/CarDiagnosticEvent;
    .locals 2
    .param p1, "timestamp"    # J

    .line 243
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0, p1, p2}, Landroid/car/diagnostic/ICarDiagnostic;->getFreezeFrame(J)Landroid/car/diagnostic/CarDiagnosticEvent;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 244
    :catch_0
    move-exception v0

    .line 245
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/diagnostic/CarDiagnosticEvent;

    return-object v1
.end method

.method public getFreezeFrameTimestamps()[J
    .locals 2

    .line 226
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0}, Landroid/car/diagnostic/ICarDiagnostic;->getFreezeFrameTimestamps()[J

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 227
    :catch_0
    move-exception v0

    .line 228
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    new-array v1, v1, [J

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [J

    return-object v1
.end method

.method public getLatestLiveFrame()Landroid/car/diagnostic/CarDiagnosticEvent;
    .locals 2

    .line 209
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0}, Landroid/car/diagnostic/ICarDiagnostic;->getLatestLiveFrame()Landroid/car/diagnostic/CarDiagnosticEvent;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 210
    :catch_0
    move-exception v0

    .line 211
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/diagnostic/CarDiagnosticEvent;

    return-object v1
.end method

.method public isClearFreezeFramesSupported()Z
    .locals 2

    .line 315
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0}, Landroid/car/diagnostic/ICarDiagnostic;->isClearFreezeFramesSupported()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 316
    :catch_0
    move-exception v0

    .line 317
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public isFreezeFrameNotificationSupported()Z
    .locals 2

    .line 285
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0}, Landroid/car/diagnostic/ICarDiagnostic;->isFreezeFrameNotificationSupported()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 286
    :catch_0
    move-exception v0

    .line 287
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public isGetFreezeFrameSupported()Z
    .locals 2

    .line 297
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0}, Landroid/car/diagnostic/ICarDiagnostic;->isGetFreezeFrameSupported()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 298
    :catch_0
    move-exception v0

    .line 299
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public isLiveFrameSupported()Z
    .locals 2

    .line 273
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0}, Landroid/car/diagnostic/ICarDiagnostic;->isLiveFrameSupported()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 274
    :catch_0
    move-exception v0

    .line 275
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public isSelectiveClearFreezeFramesSupported()Z
    .locals 2

    .line 333
    :try_start_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mService:Landroid/car/diagnostic/ICarDiagnostic;

    invoke-interface {v0}, Landroid/car/diagnostic/ICarDiagnostic;->isSelectiveClearFreezeFramesSupported()Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 334
    :catch_0
    move-exception v0

    .line 335
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/diagnostic/CarDiagnosticManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public onCarDisconnected()V
    .locals 2

    .line 98
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    monitor-enter v0

    .line 99
    :try_start_0
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 100
    monitor-exit v0

    .line 101
    return-void

    .line 100
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public registerListener(Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;II)Z
    .locals 4
    .param p1, "listener"    # Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;
    .param p2, "frameType"    # I
    .param p3, "rate"    # I

    .line 136
    invoke-direct {p0, p2}, Landroid/car/diagnostic/CarDiagnosticManager;->assertFrameType(I)V

    .line 137
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    monitor-enter v0

    .line 138
    const/4 v1, 0x0

    .line 139
    .local v1, "needsServerUpdate":Z
    :try_start_0
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;

    .line 140
    .local v2, "listeners":Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;
    if-nez v2, :cond_0

    .line 141
    new-instance v3, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;

    invoke-direct {v3, p0, p3}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;-><init>(Landroid/car/diagnostic/CarDiagnosticManager;I)V

    move-object v2, v3

    .line 142
    iget-object v3, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    invoke-virtual {v3, p2, v2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 143
    const/4 v1, 0x1

    .line 145
    :cond_0
    invoke-virtual {v2, p1, p3}, Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;->addAndUpdateRate(Ljava/lang/Object;I)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 146
    const/4 v1, 0x1

    .line 148
    :cond_1
    if-eqz v1, :cond_2

    .line 149
    invoke-direct {p0, p2, p3}, Landroid/car/diagnostic/CarDiagnosticManager;->registerOrUpdateDiagnosticListener(II)Z

    move-result v3

    if-nez v3, :cond_2

    .line 150
    const/4 v3, 0x0

    monitor-exit v0

    return v3

    .line 153
    .end local v1    # "needsServerUpdate":Z
    .end local v2    # "listeners":Landroid/car/diagnostic/CarDiagnosticManager$CarDiagnosticListeners;
    :cond_2
    monitor-exit v0

    .line 154
    const/4 v0, 0x1

    return v0

    .line 153
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unregisterListener(Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;)V
    .locals 5
    .param p1, "listener"    # Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;

    .line 162
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticManager;->mActiveListeners:Landroid/util/SparseArray;

    monitor-enter v0

    .line 163
    :try_start_0
    sget-object v1, Landroid/car/diagnostic/CarDiagnosticManager;->FRAME_TYPES:[I

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget v4, v1, v3

    .line 164
    .local v4, "frameType":I
    invoke-direct {p0, p1, v4}, Landroid/car/diagnostic/CarDiagnosticManager;->doUnregisterListenerLocked(Landroid/car/diagnostic/CarDiagnosticManager$OnDiagnosticEventListener;I)V

    .line 163
    .end local v4    # "frameType":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 166
    :cond_0
    monitor-exit v0

    .line 167
    return-void

    .line 166
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
