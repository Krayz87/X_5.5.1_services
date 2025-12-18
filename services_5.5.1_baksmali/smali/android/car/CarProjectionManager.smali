.class public final Landroid/car/CarProjectionManager;
.super Landroid/car/CarManagerBase;
.source "CarProjectionManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;,
        Landroid/car/CarProjectionManager$KeyEventHandlerRecord;,
        Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;,
        Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;,
        Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;,
        Landroid/car/CarProjectionManager$ProjectionStatusListener;,
        Landroid/car/CarProjectionManager$KeyEventNum;,
        Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;,
        Landroid/car/CarProjectionManager$CarProjectionListener;
    }
.end annotation


# static fields
.field public static final KEY_EVENT_CALL_KEY_DOWN:I = 0x4

.field public static final KEY_EVENT_CALL_LONG_PRESS_KEY_DOWN:I = 0x6

.field public static final KEY_EVENT_CALL_LONG_PRESS_KEY_UP:I = 0x7

.field public static final KEY_EVENT_CALL_SHORT_PRESS_KEY_UP:I = 0x5

.field public static final KEY_EVENT_VOICE_SEARCH_KEY_DOWN:I = 0x0

.field public static final KEY_EVENT_VOICE_SEARCH_LONG_PRESS_KEY_DOWN:I = 0x2

.field public static final KEY_EVENT_VOICE_SEARCH_LONG_PRESS_KEY_UP:I = 0x3

.field public static final KEY_EVENT_VOICE_SEARCH_SHORT_PRESS_KEY_UP:I = 0x1

.field public static final NUM_KEY_EVENTS:I = 0x8

.field public static final PROJECTION_AP_FAILED:I = 0x2

.field public static final PROJECTION_AP_STARTED:I = 0x0

.field public static final PROJECTION_AP_STOPPED:I = 0x1

.field public static final PROJECTION_LONG_PRESS_VOICE_SEARCH:I = 0x2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final PROJECTION_VOICE_SEARCH:I = 0x1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final TAG:Ljava/lang/String;

.field private static final mAccessPointProxyToken:Landroid/os/IBinder;


# instance fields
.field private final mBinderHandler:Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;

.field private mCarProjectionStatusListener:Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;

.field private mHandledEvents:Ljava/util/BitSet;

.field private final mHandlerExecutor:Ljava/util/concurrent/Executor;

.field private final mKeyEventHandlers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;",
            "Landroid/car/CarProjectionManager$KeyEventHandlerRecord;",
            ">;"
        }
    .end annotation
.end field

.field private final mLegacyListenerTranslator:Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;

.field private mListener:Landroid/car/CarProjectionManager$CarProjectionListener;

.field private final mLock:Ljava/lang/Object;

.field private mProjectionAccessPointCallbackProxy:Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;

.field private final mProjectionStatusListeners:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Landroid/car/CarProjectionManager$ProjectionStatusListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Landroid/car/ICarProjection;

.field private final mToken:Landroid/os/Binder;

.field private mVoiceSearchFilter:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 75
    const-class v0, Landroid/car/CarProjectionManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/CarProjectionManager;->TAG:Ljava/lang/String;

    .line 223
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    sput-object v0, Landroid/car/CarProjectionManager;->mAccessPointProxyToken:Landroid/os/IBinder;

    return-void
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 2
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 246
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 77
    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mToken:Landroid/os/Binder;

    .line 78
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    .line 205
    new-instance v0, Landroid/car/-$$Lambda$CarProjectionManager$BMXU8XLW9el2hlnphNAT6ETl2JM;

    invoke-direct {v0, p0}, Landroid/car/-$$Lambda$CarProjectionManager$BMXU8XLW9el2hlnphNAT6ETl2JM;-><init>(Landroid/car/CarProjectionManager;)V

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mLegacyListenerTranslator:Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;

    .line 208
    new-instance v0, Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;-><init>(Landroid/car/CarProjectionManager;Landroid/car/CarProjectionManager$1;)V

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mBinderHandler:Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;

    .line 211
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mKeyEventHandlers:Ljava/util/Map;

    .line 214
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mHandledEvents:Ljava/util/BitSet;

    .line 219
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mProjectionStatusListeners:Ljava/util/Set;

    .line 247
    invoke-static {p2}, Landroid/car/ICarProjection$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarProjection;

    move-result-object v0

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    .line 248
    invoke-virtual {p0}, Landroid/car/CarProjectionManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v0

    .line 249
    .local v0, "handler":Landroid/os/Handler;
    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Landroid/car/-$$Lambda$LfzJt661qZfn2w-6SYHFbD3aMy0;

    invoke-direct {v1, v0}, Landroid/car/-$$Lambda$LfzJt661qZfn2w-6SYHFbD3aMy0;-><init>(Landroid/os/Handler;)V

    iput-object v1, p0, Landroid/car/CarProjectionManager;->mHandlerExecutor:Ljava/util/concurrent/Executor;

    .line 250
    return-void
.end method

.method static synthetic access$200()Ljava/lang/String;
    .locals 1

    .line 74
    sget-object v0, Landroid/car/CarProjectionManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$500(Landroid/car/CarProjectionManager;)Ljava/lang/Object;
    .locals 1
    .param p0, "x0"    # Landroid/car/CarProjectionManager;

    .line 74
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic access$600(Landroid/car/CarProjectionManager;)Ljava/util/Map;
    .locals 1
    .param p0, "x0"    # Landroid/car/CarProjectionManager;

    .line 74
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mKeyEventHandlers:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic access$700(Landroid/car/CarProjectionManager;ILjava/lang/String;Ljava/util/List;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/CarProjectionManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # Ljava/lang/String;
    .param p3, "x3"    # Ljava/util/List;

    .line 74
    invoke-direct {p0, p1, p2, p3}, Landroid/car/CarProjectionManager;->handleProjectionStatusChanged(ILjava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method private handleProjectionStatusChanged(ILjava/lang/String;Ljava/util/List;)V
    .locals 3
    .param p1, "state"    # I
    .param p2, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/car/projection/ProjectionStatus;",
            ">;)V"
        }
    .end annotation

    .line 684
    .local p3, "details":Ljava/util/List;, "Ljava/util/List<Landroid/car/projection/ProjectionStatus;>;"
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 685
    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, p0, Landroid/car/CarProjectionManager;->mProjectionStatusListeners:Ljava/util/Set;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 686
    .local v1, "listeners":Ljava/util/List;, "Ljava/util/List<Landroid/car/CarProjectionManager$ProjectionStatusListener;>;"
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 687
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/CarProjectionManager$ProjectionStatusListener;

    .line 688
    .local v2, "listener":Landroid/car/CarProjectionManager$ProjectionStatusListener;
    invoke-interface {v2, p1, p2, p3}, Landroid/car/CarProjectionManager$ProjectionStatusListener;->onProjectionStatusChanged(ILjava/lang/String;Ljava/util/List;)V

    .line 689
    .end local v2    # "listener":Landroid/car/CarProjectionManager$ProjectionStatusListener;
    goto :goto_0

    .line 690
    :cond_0
    return-void

    .line 686
    .end local v1    # "listeners":Ljava/util/List;, "Ljava/util/List<Landroid/car/CarProjectionManager$ProjectionStatusListener;>;"
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static synthetic lambda$BMXU8XLW9el2hlnphNAT6ETl2JM(Landroid/car/CarProjectionManager;I)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/car/CarProjectionManager;->translateKeyEventToLegacyListener(I)V

    return-void
.end method

.method private translateKeyEventToLegacyListener(I)V
    .locals 5
    .param p1, "keyEvent"    # I

    .line 318
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 319
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mListener:Landroid/car/CarProjectionManager$CarProjectionListener;

    if-nez v1, :cond_0

    .line 320
    monitor-exit v0

    return-void

    .line 322
    :cond_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mListener:Landroid/car/CarProjectionManager$CarProjectionListener;

    .line 324
    .local v1, "legacyListener":Landroid/car/CarProjectionManager$CarProjectionListener;
    const/4 v2, 0x1

    if-ne p1, v2, :cond_1

    .line 325
    const/4 v2, 0x0

    .local v2, "fromLongPress":Z
    goto :goto_0

    .line 326
    .end local v2    # "fromLongPress":Z
    :cond_1
    const/4 v2, 0x2

    if-ne p1, v2, :cond_2

    .line 327
    const/4 v2, 0x1

    .line 332
    .restart local v2    # "fromLongPress":Z
    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 334
    sget-object v0, Landroid/car/CarProjectionManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Voice assistant request, long-press = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 336
    invoke-interface {v1, v2}, Landroid/car/CarProjectionManager$CarProjectionListener;->onVoiceAssistantRequest(Z)V

    .line 337
    return-void

    .line 329
    .end local v2    # "fromLongPress":Z
    :cond_2
    :try_start_1
    sget-object v2, Landroid/car/CarProjectionManager;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Unexpected key event "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 330
    monitor-exit v0

    return-void

    .line 332
    .end local v1    # "legacyListener":Landroid/car/CarProjectionManager$CarProjectionListener;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static translateVoiceSearchFilter(I)Ljava/util/Set;
    .locals 3
    .param p0, "voiceSearchFilter"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 303
    new-instance v0, Landroid/util/ArraySet;

    invoke-static {p0}, Ljava/lang/Integer;->bitCount(I)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(I)V

    .line 304
    .local v0, "rv":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .line 305
    .local v1, "i":I
    and-int/lit8 v2, p0, 0x1

    if-eqz v2, :cond_0

    .line 306
    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 308
    :cond_0
    and-int/lit8 v2, p0, 0x2

    if-eqz v2, :cond_1

    .line 309
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 311
    :cond_1
    return-object v0
.end method

.method private unregisterProjectionStatusListenerFromCarServiceLocked()V
    .locals 2

    .line 674
    :try_start_0
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    iget-object v1, p0, Landroid/car/CarProjectionManager;->mCarProjectionStatusListener:Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;

    invoke-interface {v0, v1}, Landroid/car/ICarProjection;->unregisterProjectionStatusListener(Landroid/car/ICarProjectionStatusListener;)V

    .line 675
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/CarProjectionManager;->mCarProjectionStatusListener:Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 678
    goto :goto_0

    .line 676
    :catch_0
    move-exception v0

    .line 677
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 679
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method

.method private updateHandledEventsLocked()V
    .locals 4

    .line 432
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    .line 434
    .local v0, "events":Ljava/util/BitSet;
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mKeyEventHandlers:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;

    .line 435
    .local v2, "record":Landroid/car/CarProjectionManager$KeyEventHandlerRecord;
    iget-object v3, v2, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;->mSubscribedEvents:Ljava/util/BitSet;

    invoke-virtual {v0, v3}, Ljava/util/BitSet;->or(Ljava/util/BitSet;)V

    .line 436
    .end local v2    # "record":Landroid/car/CarProjectionManager$KeyEventHandlerRecord;
    goto :goto_0

    .line 438
    :cond_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mHandledEvents:Ljava/util/BitSet;

    invoke-virtual {v0, v1}, Ljava/util/BitSet;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 440
    return-void

    .line 444
    :cond_1
    :try_start_0
    invoke-virtual {v0}, Ljava/util/BitSet;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 445
    sget-object v1, Landroid/car/CarProjectionManager;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Registering handler with system for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 446
    invoke-virtual {v0}, Ljava/util/BitSet;->toByteArray()[B

    move-result-object v1

    .line 447
    .local v1, "eventMask":[B
    iget-object v2, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    iget-object v3, p0, Landroid/car/CarProjectionManager;->mBinderHandler:Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;

    invoke-interface {v2, v3, v1}, Landroid/car/ICarProjection;->registerKeyEventHandler(Landroid/car/ICarProjectionKeyEventHandler;[B)V

    .line 448
    .end local v1    # "eventMask":[B
    goto :goto_1

    .line 449
    :cond_2
    sget-object v1, Landroid/car/CarProjectionManager;->TAG:Ljava/lang/String;

    const-string v2, "Unregistering handler with system"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 450
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    iget-object v2, p0, Landroid/car/CarProjectionManager;->mBinderHandler:Landroid/car/CarProjectionManager$ICarProjectionKeyEventHandlerImpl;

    invoke-interface {v1, v2}, Landroid/car/ICarProjection;->unregisterKeyEventHandler(Landroid/car/ICarProjectionKeyEventHandler;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 455
    :goto_1
    nop

    .line 457
    iput-object v0, p0, Landroid/car/CarProjectionManager;->mHandledEvents:Ljava/util/BitSet;

    .line 458
    return-void

    .line 452
    :catch_0
    move-exception v1

    .line 453
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 454
    return-void
.end method


# virtual methods
.method public addKeyEventHandler(Ljava/util/Set;Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;)V
    .locals 1
    .param p2, "eventHandler"    # Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;",
            ")V"
        }
    .end annotation

    .line 360
    .local p1, "events":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0, p2}, Landroid/car/CarProjectionManager;->addKeyEventHandler(Ljava/util/Set;Ljava/util/concurrent/Executor;Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;)V

    .line 361
    return-void
.end method

.method public addKeyEventHandler(Ljava/util/Set;Ljava/util/concurrent/Executor;Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;)V
    .locals 5
    .param p2, "executor"    # Ljava/util/concurrent/Executor;
    .param p3, "eventHandler"    # Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;",
            "Ljava/util/concurrent/Executor;",
            "Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;",
            ")V"
        }
    .end annotation

    .line 386
    .local p1, "events":Ljava/util/Set;, "Ljava/util/Set<Ljava/lang/Integer;>;"
    new-instance v0, Ljava/util/BitSet;

    invoke-direct {v0}, Ljava/util/BitSet;-><init>()V

    .line 387
    .local v0, "eventMask":Ljava/util/BitSet;
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 388
    .local v2, "event":I
    if-ltz v2, :cond_0

    const/16 v3, 0x8

    if-ge v2, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    const-string v4, "Invalid key event"

    invoke-static {v3, v4}, Lcom/android/internal/util/Preconditions;->checkArgument(ZLjava/lang/Object;)V

    .line 389
    invoke-virtual {v0, v2}, Ljava/util/BitSet;->set(I)V

    .line 390
    .end local v2    # "event":I
    goto :goto_0

    .line 392
    :cond_1
    invoke-virtual {v0}, Ljava/util/BitSet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 393
    invoke-virtual {p0, p3}, Landroid/car/CarProjectionManager;->removeKeyEventHandler(Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;)V

    .line 394
    return-void

    .line 397
    :cond_2
    if-nez p2, :cond_3

    .line 398
    iget-object p2, p0, Landroid/car/CarProjectionManager;->mHandlerExecutor:Ljava/util/concurrent/Executor;

    .line 401
    :cond_3
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v1

    .line 402
    :try_start_0
    iget-object v2, p0, Landroid/car/CarProjectionManager;->mKeyEventHandlers:Ljava/util/Map;

    invoke-interface {v2, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;

    .line 403
    .local v2, "record":Landroid/car/CarProjectionManager$KeyEventHandlerRecord;
    if-nez v2, :cond_4

    .line 404
    new-instance v3, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;

    invoke-direct {v3, p2, v0}, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;-><init>(Ljava/util/concurrent/Executor;Ljava/util/BitSet;)V

    move-object v2, v3

    .line 405
    iget-object v3, p0, Landroid/car/CarProjectionManager;->mKeyEventHandlers:Ljava/util/Map;

    invoke-interface {v3, p3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 407
    :cond_4
    iput-object p2, v2, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;->mExecutor:Ljava/util/concurrent/Executor;

    .line 408
    iput-object v0, v2, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;->mSubscribedEvents:Ljava/util/BitSet;

    .line 411
    :goto_2
    invoke-direct {p0}, Landroid/car/CarProjectionManager;->updateHandledEventsLocked()V

    .line 412
    .end local v2    # "record":Landroid/car/CarProjectionManager$KeyEventHandlerRecord;
    monitor-exit v1

    .line 413
    return-void

    .line 412
    :catchall_0
    move-exception v2

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method public getAvailableWifiChannels(I)Ljava/util/List;
    .locals 6
    .param p1, "band"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 534
    :try_start_0
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    invoke-interface {v0, p1}, Landroid/car/ICarProjection;->getAvailableWifiChannels(I)[I

    move-result-object v0

    .line 535
    .local v0, "channels":[I
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 536
    .local v1, "channelList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_0

    aget v4, v0, v3

    .line 537
    .local v4, "v":I
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 536
    nop

    .end local v4    # "v":I
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 539
    :cond_0
    return-object v1

    .line 540
    .end local v0    # "channels":[I
    .end local v1    # "channelList":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    :catch_0
    move-exception v0

    .line 541
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public getProjectionOptions()Landroid/os/Bundle;
    .locals 2

    .line 699
    :try_start_0
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    invoke-interface {v0}, Landroid/car/ICarProjection;->getProjectionOptions()Landroid/os/Bundle;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 700
    :catch_0
    move-exception v0

    .line 701
    .local v0, "e":Landroid/os/RemoteException;
    sget-object v1, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    invoke-virtual {p0, v0, v1}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Bundle;

    return-object v1
.end method

.method public synthetic lambda$registerProjectionStatusListener$0$CarProjectionManager(Landroid/car/CarProjectionManager$ProjectionStatusListener;)V
    .locals 3
    .param p1, "listener"    # Landroid/car/CarProjectionManager$ProjectionStatusListener;

    .line 646
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mCarProjectionStatusListener:Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;

    .line 647
    invoke-static {v0}, Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;->access$800(Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;)I

    move-result v0

    iget-object v1, p0, Landroid/car/CarProjectionManager;->mCarProjectionStatusListener:Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;

    .line 648
    invoke-static {v1}, Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;->access$900(Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Landroid/car/CarProjectionManager;->mCarProjectionStatusListener:Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;

    .line 649
    invoke-static {v2}, Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;->access$1000(Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;)Ljava/util/List;

    move-result-object v2

    .line 646
    invoke-interface {p1, v0, v1, v2}, Landroid/car/CarProjectionManager$ProjectionStatusListener;->onProjectionStatusChanged(ILjava/lang/String;Ljava/util/List;)V

    return-void
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 498
    return-void
.end method

.method public registerProjectionListener(Landroid/car/CarProjectionManager$CarProjectionListener;I)V
    .locals 3
    .param p1, "listener"    # Landroid/car/CarProjectionManager$CarProjectionListener;
    .param p2, "voiceSearchFilter"    # I

    .line 269
    const-string/jumbo v0, "listener cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 270
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 271
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mListener:Landroid/car/CarProjectionManager$CarProjectionListener;

    if-eqz v1, :cond_0

    iget v1, p0, Landroid/car/CarProjectionManager;->mVoiceSearchFilter:I

    if-eq v1, p2, :cond_1

    .line 272
    :cond_0
    nop

    .line 273
    invoke-static {p2}, Landroid/car/CarProjectionManager;->translateVoiceSearchFilter(I)Ljava/util/Set;

    move-result-object v1

    iget-object v2, p0, Landroid/car/CarProjectionManager;->mLegacyListenerTranslator:Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;

    .line 272
    invoke-virtual {p0, v1, v2}, Landroid/car/CarProjectionManager;->addKeyEventHandler(Ljava/util/Set;Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;)V

    .line 276
    :cond_1
    iput-object p1, p0, Landroid/car/CarProjectionManager;->mListener:Landroid/car/CarProjectionManager$CarProjectionListener;

    .line 277
    iput p2, p0, Landroid/car/CarProjectionManager;->mVoiceSearchFilter:I

    .line 278
    monitor-exit v0

    .line 279
    return-void

    .line 278
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public registerProjectionRunner(Landroid/content/Intent;)V
    .locals 2
    .param p1, "serviceIntent"    # Landroid/content/Intent;

    .line 467
    const-string/jumbo v0, "serviceIntent cannot be null"

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 468
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 470
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    invoke-interface {v1, p1}, Landroid/car/ICarProjection;->registerProjectionRunner(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 473
    goto :goto_0

    .line 474
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 471
    :catch_0
    move-exception v1

    .line 472
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_1
    invoke-virtual {p0, v1}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 474
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    monitor-exit v0

    .line 475
    return-void

    .line 474
    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public registerProjectionStatusListener(Landroid/car/CarProjectionManager$ProjectionStatusListener;)V
    .locals 3
    .param p1, "listener"    # Landroid/car/CarProjectionManager$ProjectionStatusListener;

    .line 631
    const-string/jumbo v0, "listener cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 632
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 633
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mProjectionStatusListeners:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 635
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mCarProjectionStatusListener:Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;

    if-nez v1, :cond_0

    .line 636
    new-instance v1, Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;-><init>(Landroid/car/CarProjectionManager;Landroid/car/CarProjectionManager$1;)V

    iput-object v1, p0, Landroid/car/CarProjectionManager;->mCarProjectionStatusListener:Landroid/car/CarProjectionManager$CarProjectionStatusListenerImpl;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 638
    :try_start_1
    iget-object v2, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    invoke-interface {v2, v1}, Landroid/car/ICarProjection;->registerProjectionStatusListener(Landroid/car/ICarProjectionStatusListener;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 639
    :catch_0
    move-exception v1

    .line 640
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {p0, v1}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 641
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    goto :goto_1

    .line 645
    :cond_0
    invoke-virtual {p0}, Landroid/car/CarProjectionManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    new-instance v2, Landroid/car/-$$Lambda$CarProjectionManager$7qT6feincVoa0SR_azEEG39PNts;

    invoke-direct {v2, p0, p1}, Landroid/car/-$$Lambda$CarProjectionManager$7qT6feincVoa0SR_azEEG39PNts;-><init>(Landroid/car/CarProjectionManager;Landroid/car/CarProjectionManager$ProjectionStatusListener;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 651
    :goto_1
    monitor-exit v0

    .line 652
    return-void

    .line 651
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public regsiterProjectionListener(Landroid/car/CarProjectionManager$CarProjectionListener;I)V
    .locals 0
    .param p1, "listener"    # Landroid/car/CarProjectionManager$CarProjectionListener;
    .param p2, "voiceSearchFilter"    # I

    .line 257
    invoke-virtual {p0, p1, p2}, Landroid/car/CarProjectionManager;->registerProjectionListener(Landroid/car/CarProjectionManager$CarProjectionListener;I)V

    .line 258
    return-void
.end method

.method public releaseBluetoothProfileInhibit(Landroid/bluetooth/BluetoothDevice;I)Z
    .locals 2
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "profile"    # I

    .line 595
    const-string v0, "device cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 597
    :try_start_0
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    iget-object v1, p0, Landroid/car/CarProjectionManager;->mToken:Landroid/os/Binder;

    invoke-interface {v0, p1, p2, v1}, Landroid/car/ICarProjection;->releaseBluetoothProfileInhibit(Landroid/bluetooth/BluetoothDevice;ILandroid/os/IBinder;)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 598
    :catch_0
    move-exception v0

    .line 599
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public removeKeyEventHandler(Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;)V
    .locals 2
    .param p1, "eventHandler"    # Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;

    .line 422
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 423
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mKeyEventHandlers:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarProjectionManager$KeyEventHandlerRecord;

    .line 424
    .local v1, "record":Landroid/car/CarProjectionManager$KeyEventHandlerRecord;
    if-eqz v1, :cond_0

    .line 425
    invoke-direct {p0}, Landroid/car/CarProjectionManager;->updateHandledEventsLocked()V

    .line 427
    .end local v1    # "record":Landroid/car/CarProjectionManager$KeyEventHandlerRecord;
    :cond_0
    monitor-exit v0

    .line 428
    return-void

    .line 427
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public requestBluetoothProfileInhibit(Landroid/bluetooth/BluetoothDevice;I)Z
    .locals 2
    .param p1, "device"    # Landroid/bluetooth/BluetoothDevice;
    .param p2, "profile"    # I

    .line 577
    const-string v0, "device cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 579
    :try_start_0
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    iget-object v1, p0, Landroid/car/CarProjectionManager;->mToken:Landroid/os/Binder;

    invoke-interface {v0, p1, p2, v1}, Landroid/car/ICarProjection;->requestBluetoothProfileInhibit(Landroid/bluetooth/BluetoothDevice;ILandroid/os/IBinder;)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 580
    :catch_0
    move-exception v0

    .line 581
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public startProjectionAccessPoint(Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;)V
    .locals 6
    .param p1, "callback"    # Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;

    .line 511
    const-string v0, "callback cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 512
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 513
    :try_start_0
    invoke-virtual {p0}, Landroid/car/CarProjectionManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    .line 514
    .local v1, "looper":Landroid/os/Looper;
    new-instance v2, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;

    invoke-direct {v2, p0, v1, p1}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;-><init>(Landroid/car/CarProjectionManager;Landroid/os/Looper;Landroid/car/CarProjectionManager$ProjectionAccessPointCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 517
    .local v2, "proxy":Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;
    :try_start_1
    iget-object v3, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    invoke-virtual {v2}, Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;->getMessenger()Landroid/os/Messenger;

    move-result-object v4

    sget-object v5, Landroid/car/CarProjectionManager;->mAccessPointProxyToken:Landroid/os/IBinder;

    invoke-interface {v3, v4, v5}, Landroid/car/ICarProjection;->startProjectionAccessPoint(Landroid/os/Messenger;Landroid/os/IBinder;)V

    .line 518
    iput-object v2, p0, Landroid/car/CarProjectionManager;->mProjectionAccessPointCallbackProxy:Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 521
    goto :goto_0

    .line 519
    :catch_0
    move-exception v3

    .line 520
    .local v3, "e":Landroid/os/RemoteException;
    :try_start_2
    invoke-virtual {p0, v3}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 522
    .end local v1    # "looper":Landroid/os/Looper;
    .end local v2    # "proxy":Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;
    .end local v3    # "e":Landroid/os/RemoteException;
    :goto_0
    monitor-exit v0

    .line 523
    return-void

    .line 522
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public stopProjectionAccessPoint()V
    .locals 3

    .line 551
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 552
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mProjectionAccessPointCallbackProxy:Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;

    .line 553
    .local v1, "proxy":Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/car/CarProjectionManager;->mProjectionAccessPointCallbackProxy:Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;

    .line 554
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 555
    if-nez v1, :cond_0

    .line 556
    return-void

    .line 560
    :cond_0
    :try_start_1
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    sget-object v2, Landroid/car/CarProjectionManager;->mAccessPointProxyToken:Landroid/os/IBinder;

    invoke-interface {v0, v2}, Landroid/car/ICarProjection;->stopProjectionAccessPoint(Landroid/os/IBinder;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_0

    .line 563
    goto :goto_0

    .line 561
    :catch_0
    move-exception v0

    .line 562
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 564
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void

    .line 554
    .end local v1    # "proxy":Landroid/car/CarProjectionManager$ProjectionAccessPointCallbackProxy;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public unregisterProjectionListener()V
    .locals 2

    .line 294
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 295
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mLegacyListenerTranslator:Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;

    invoke-virtual {p0, v1}, Landroid/car/CarProjectionManager;->removeKeyEventHandler(Landroid/car/CarProjectionManager$ProjectionKeyEventHandler;)V

    .line 296
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/CarProjectionManager;->mListener:Landroid/car/CarProjectionManager$CarProjectionListener;

    .line 297
    const/4 v1, 0x0

    iput v1, p0, Landroid/car/CarProjectionManager;->mVoiceSearchFilter:I

    .line 298
    monitor-exit v0

    .line 299
    return-void

    .line 298
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unregisterProjectionRunner(Landroid/content/Intent;)V
    .locals 2
    .param p1, "serviceIntent"    # Landroid/content/Intent;

    .line 484
    const-string/jumbo v0, "serviceIntent cannot be null"

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 485
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 487
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    invoke-interface {v1, p1}, Landroid/car/ICarProjection;->unregisterProjectionRunner(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 490
    goto :goto_0

    .line 491
    :catchall_0
    move-exception v1

    goto :goto_1

    .line 488
    :catch_0
    move-exception v1

    .line 489
    .local v1, "e":Landroid/os/RemoteException;
    :try_start_1
    invoke-virtual {p0, v1}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 491
    .end local v1    # "e":Landroid/os/RemoteException;
    :goto_0
    monitor-exit v0

    .line 492
    return-void

    .line 491
    :goto_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public unregisterProjectionStatusListener(Landroid/car/CarProjectionManager$ProjectionStatusListener;)V
    .locals 2
    .param p1, "listener"    # Landroid/car/CarProjectionManager$ProjectionStatusListener;

    .line 662
    const-string/jumbo v0, "listener cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 663
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 664
    :try_start_0
    iget-object v1, p0, Landroid/car/CarProjectionManager;->mProjectionStatusListeners:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Landroid/car/CarProjectionManager;->mProjectionStatusListeners:Ljava/util/Set;

    .line 665
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 668
    :cond_0
    invoke-direct {p0}, Landroid/car/CarProjectionManager;->unregisterProjectionStatusListenerFromCarServiceLocked()V

    .line 669
    monitor-exit v0

    .line 670
    return-void

    .line 666
    :cond_1
    :goto_0
    monitor-exit v0

    return-void

    .line 669
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unregsiterProjectionListener()V
    .locals 0

    .line 286
    invoke-virtual {p0}, Landroid/car/CarProjectionManager;->unregisterProjectionListener()V

    .line 287
    return-void
.end method

.method public updateProjectionStatus(Landroid/car/projection/ProjectionStatus;)V
    .locals 2
    .param p1, "status"    # Landroid/car/projection/ProjectionStatus;

    .line 613
    const-string/jumbo v0, "status cannot be null"

    invoke-static {p1, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 615
    :try_start_0
    iget-object v0, p0, Landroid/car/CarProjectionManager;->mService:Landroid/car/ICarProjection;

    iget-object v1, p0, Landroid/car/CarProjectionManager;->mToken:Landroid/os/Binder;

    invoke-interface {v0, p1, v1}, Landroid/car/ICarProjection;->updateProjectionStatus(Landroid/car/projection/ProjectionStatus;Landroid/os/IBinder;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 618
    goto :goto_0

    .line 616
    :catch_0
    move-exception v0

    .line 617
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/CarProjectionManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 619
    .end local v0    # "e":Landroid/os/RemoteException;
    :goto_0
    return-void
.end method
