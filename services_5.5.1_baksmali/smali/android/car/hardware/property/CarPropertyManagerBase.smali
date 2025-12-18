.class public Landroid/car/hardware/property/CarPropertyManagerBase;
.super Ljava/lang/Object;
.source "CarPropertyManagerBase.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/property/CarPropertyManagerBase$EventCallbackHandler;,
        Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;,
        Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;
    }
.end annotation


# static fields
.field public static final PROP_STATUS_ACTIVE:I = 0x1

.field public static final PROP_STATUS_ERROR:I = 0x3

.field public static final PROP_STATUS_NOT_ACTIVE:I = 0x2

.field public static final PROP_STATUS_NOT_AVAILABLE:I = 0x4


# instance fields
.field private mCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;

.field private final mDbg:Z

.field private final mHandler:Landroid/os/Handler;

.field private mListenerToService:Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

.field private final mLock:Ljava/lang/Object;

.field private final mService:Landroid/car/hardware/property/ICarProperty;

.field private mSettingCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;

.field private mSettingListenerToService:Landroid/car/hardware/property/ICarSettingPropertyEventListener;

.field private final mSettingLock:Ljava/lang/Object;

.field private final mTag:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V
    .locals 3
    .param p1, "service"    # Landroid/os/IBinder;
    .param p2, "handler"    # Landroid/os/Handler;
    .param p3, "dbg"    # Z
    .param p4, "tag"    # Ljava/lang/String;

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mLock:Ljava/lang/Object;

    .line 61
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingLock:Ljava/lang/Object;

    .line 133
    iput-boolean p3, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    .line 134
    iput-object p4, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    .line 135
    invoke-static {p1}, Landroid/car/hardware/property/ICarProperty$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarProperty;

    move-result-object v0

    iput-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    .line 136
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CarPropertyManagerBase: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 137
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase$EventCallbackHandler;

    invoke-virtual {p2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Landroid/car/hardware/property/CarPropertyManagerBase$EventCallbackHandler;-><init>(Landroid/car/hardware/property/CarPropertyManagerBase;Landroid/os/Looper;)V

    iput-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mHandler:Landroid/os/Handler;

    .line 138
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/property/CarPropertyManagerBase;Landroid/car/hardware/property/CarPropertyEvent;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/property/CarPropertyManagerBase;
    .param p1, "x1"    # Landroid/car/hardware/property/CarPropertyEvent;

    .line 43
    invoke-direct {p0, p1}, Landroid/car/hardware/property/CarPropertyManagerBase;->dispatchEventToClient(Landroid/car/hardware/property/CarPropertyEvent;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/property/CarPropertyManagerBase;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/property/CarPropertyManagerBase;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->dispatchSettingEventToClient(II)V

    return-void
.end method

.method static synthetic access$200(Landroid/car/hardware/property/CarPropertyManagerBase;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/property/CarPropertyManagerBase;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->dispatchValueEventToClient(II)V

    return-void
.end method

.method static synthetic access$300(Landroid/car/hardware/property/CarPropertyManagerBase;Landroid/car/hardware/property/CarPropertyEvent;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/property/CarPropertyManagerBase;
    .param p1, "x1"    # Landroid/car/hardware/property/CarPropertyEvent;

    .line 43
    invoke-direct {p0, p1}, Landroid/car/hardware/property/CarPropertyManagerBase;->handleEvent(Landroid/car/hardware/property/CarPropertyEvent;)V

    return-void
.end method

.method static synthetic access$400(Landroid/car/hardware/property/CarPropertyManagerBase;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/property/CarPropertyManagerBase;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->handleSettingEvent(II)V

    return-void
.end method

.method static synthetic access$500(Landroid/car/hardware/property/CarPropertyManagerBase;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/property/CarPropertyManagerBase;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 43
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->handleValueChangEvent(II)V

    return-void
.end method

.method private dispatchEventToClient(Landroid/car/hardware/property/CarPropertyEvent;)V
    .locals 4
    .param p1, "event"    # Landroid/car/hardware/property/CarPropertyEvent;

    .line 430
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 431
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;

    .line 432
    .local v1, "listener":Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 434
    if-nez v1, :cond_0

    .line 435
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string v2, "Listener died, not dispatching event."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 436
    return-void

    .line 439
    :cond_0
    invoke-virtual {p1}, Landroid/car/hardware/property/CarPropertyEvent;->getCarPropertyValue()Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    .line 440
    .local v0, "propVal":Landroid/car/hardware/CarPropertyValue;
    invoke-virtual {p1}, Landroid/car/hardware/property/CarPropertyEvent;->getEventType()I

    move-result v2

    if-eqz v2, :cond_2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 445
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getPropertyId()I

    move-result v2

    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getAreaId()I

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;->onErrorEvent(II)V

    .line 446
    goto :goto_0

    .line 448
    :cond_1
    new-instance v2, Ljava/lang/IllegalArgumentException;

    invoke-direct {v2}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v2

    .line 442
    :cond_2
    invoke-interface {v1, v0}, Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 443
    nop

    .line 450
    :goto_0
    return-void

    .line 432
    .end local v0    # "propVal":Landroid/car/hardware/CarPropertyValue;
    .end local v1    # "listener":Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private dispatchSettingEventToClient(II)V
    .locals 3
    .param p1, "function"    # I
    .param p2, "state"    # I

    .line 454
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingLock:Ljava/lang/Object;

    monitor-enter v0

    .line 455
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;

    .line 456
    .local v1, "listener":Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 458
    if-nez v1, :cond_0

    .line 459
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string v2, " Setting Listener died, not dispatching event."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 460
    return-void

    .line 462
    :cond_0
    invoke-interface {v1, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;->onSettingChangeEvent(II)V

    .line 464
    return-void

    .line 456
    .end local v1    # "listener":Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private dispatchValueEventToClient(II)V
    .locals 3
    .param p1, "function"    # I
    .param p2, "value"    # I

    .line 468
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingLock:Ljava/lang/Object;

    monitor-enter v0

    .line 469
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;

    .line 470
    .local v1, "listener":Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 472
    if-nez v1, :cond_0

    .line 473
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string v2, " Setting Listener died, not dispatching event."

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 474
    return-void

    .line 476
    :cond_0
    invoke-interface {v1, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;->onValueChange(II)V

    .line 478
    return-void

    .line 470
    .end local v1    # "listener":Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private handleEvent(Landroid/car/hardware/property/CarPropertyEvent;)V
    .locals 2
    .param p1, "event"    # Landroid/car/hardware/property/CarPropertyEvent;

    .line 481
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 482
    return-void
.end method

.method private handleSettingEvent(II)V
    .locals 2
    .param p1, "funcitonid"    # I
    .param p2, "state"    # I

    .line 485
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 486
    return-void
.end method

.method private handleValueChangEvent(II)V
    .locals 2
    .param p1, "funcitonid"    # I
    .param p2, "value"    # I

    .line 489
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mHandler:Landroid/os/Handler;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 490
    return-void
.end method


# virtual methods
.method public getBooleanProperty(II)Z
    .locals 2
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 278
    const-class v0, Ljava/lang/Boolean;

    invoke-virtual {p0, v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getProperty(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    .line 279
    .local v0, "carProp":Landroid/car/hardware/CarPropertyValue;, "Landroid/car/hardware/CarPropertyValue<Ljava/lang/Boolean;>;"
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getFloatProperty(II)F
    .locals 2
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 289
    const-class v0, Ljava/lang/Float;

    invoke-virtual {p0, v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getProperty(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    .line 290
    .local v0, "carProp":Landroid/car/hardware/CarPropertyValue;, "Landroid/car/hardware/CarPropertyValue<Ljava/lang/Float;>;"
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getIntProperty(II)I
    .locals 2
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 300
    const-class v0, Ljava/lang/Integer;

    invoke-virtual {p0, v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getProperty(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    .line 301
    .local v0, "carProp":Landroid/car/hardware/CarPropertyValue;, "Landroid/car/hardware/CarPropertyValue<Ljava/lang/Integer;>;"
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public getPropStatus(II)I
    .locals 6
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 323
    const-string v0, ", area: 0x"

    const/4 v1, 0x4

    .line 325
    .local v1, "status":I
    :try_start_0
    iget-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-interface {v2, p1, p2}, Landroid/car/hardware/property/ICarProperty;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v2

    .line 326
    .local v2, "propVal":Landroid/car/hardware/CarPropertyValue;
    if-nez v2, :cond_0

    return v1

    .line 327
    :cond_0
    invoke-virtual {v2}, Landroid/car/hardware/CarPropertyValue;->getStatus()I

    move-result v3

    move v1, v3

    .line 328
    iget-boolean v3, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    if-eqz v3, :cond_1

    .line 329
    iget-object v3, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getPropertyStatus, propId: 0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 330
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", status = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 329
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 336
    .end local v2    # "propVal":Landroid/car/hardware/CarPropertyValue;
    :cond_1
    nop

    .line 338
    return v1

    .line 332
    :catch_0
    move-exception v2

    .line 333
    .local v2, "e":Landroid/os/RemoteException;
    iget-object v3, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getStatus failed with "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", propId: 0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 334
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 333
    invoke-static {v3, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 335
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, v2}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getProperty(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyValue;
    .locals 6
    .param p2, "propId"    # I
    .param p3, "area"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;II)",
            "Landroid/car/hardware/CarPropertyValue<",
            "TE;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 363
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    iget-boolean v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    const-string v1, ", area: 0x"

    if-eqz v0, :cond_0

    .line 364
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "getProperty, propId: 0x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 365
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ", class: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 364
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 368
    :cond_0
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-interface {v0, p2, p3}, Landroid/car/hardware/property/ICarProperty;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    .line 369
    .local v0, "propVal":Landroid/car/hardware/CarPropertyValue;, "Landroid/car/hardware/CarPropertyValue<TE;>;"
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 370
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    .line 371
    .local v2, "actualClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    if-ne v2, p1, :cond_1

    goto :goto_0

    .line 372
    :cond_1
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Invalid property type. Expected: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ", but was: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/hardware/property/CarPropertyManagerBase;
    .end local p1    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    .end local p2    # "propId":I
    .end local p3    # "area":I
    throw v3
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 376
    .end local v2    # "actualClass":Ljava/lang/Class;, "Ljava/lang/Class<*>;"
    .restart local p0    # "this":Landroid/car/hardware/property/CarPropertyManagerBase;
    .restart local p1    # "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    .restart local p2    # "propId":I
    .restart local p3    # "area":I
    :cond_2
    :goto_0
    return-object v0

    .line 377
    .end local v0    # "propVal":Landroid/car/hardware/CarPropertyValue;, "Landroid/car/hardware/CarPropertyValue<TE;>;"
    :catch_0
    move-exception v0

    .line 378
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getProperty failed with "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", propId: 0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 379
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 378
    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 380
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getPropertyList()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/hardware/CarPropertyConfig;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 264
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-interface {v0}, Landroid/car/hardware/property/ICarProperty;->getPropertyList()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 265
    :catch_0
    move-exception v0

    .line 266
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string v2, "Exception in getPropertyList"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 267
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public getPropertyStatus(II)I
    .locals 6
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 343
    const-string v0, " area:0x"

    const/4 v1, 0x4

    .line 345
    .local v1, "status":I
    :try_start_0
    iget-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-interface {v2, p1, p2}, Landroid/car/hardware/property/ICarProperty;->getPropertyStatus(II)I

    move-result v2

    move v1, v2

    .line 346
    iget-boolean v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    if-eqz v2, :cond_0

    .line 347
    iget-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "getPropertyStatus, propId: 0x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", status = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 354
    :cond_0
    nop

    .line 356
    return v1

    .line 350
    :catch_0
    move-exception v2

    .line 351
    .local v2, "e":Landroid/os/RemoteException;
    iget-object v3, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "getPropStatus failed with "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", propId: 0x"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 352
    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 351
    invoke-static {v3, v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 353
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0, v2}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v0
.end method

.method public getStringProperty(II)Ljava/lang/String;
    .locals 2
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 311
    const-class v0, Ljava/lang/String;

    invoke-virtual {p0, v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getProperty(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    .line 312
    .local v0, "carProp":Landroid/car/hardware/CarPropertyValue;, "Landroid/car/hardware/CarPropertyValue<Ljava/lang/String;>;"
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    return-object v1
.end method

.method public onCarDisconnected()V
    .locals 2

    .line 497
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 498
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mListenerToService:Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

    .line 499
    .local v1, "listenerToService":Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 501
    if-eqz v1, :cond_0

    .line 502
    invoke-virtual {p0}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 504
    :cond_0
    return-void

    .line 499
    .end local v1    # "listenerToService":Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V
    .locals 4
    .param p1, "callback"    # Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 143
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;

    if-eqz v1, :cond_1

    .line 144
    iget-boolean v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    if-eqz v1, :cond_0

    .line 145
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CarPropertyManagerBase:registerCallback "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 147
    :cond_0
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Callback is already registered."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/hardware/property/CarPropertyManagerBase;
    .end local p1    # "callback":Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;
    throw v1

    .line 150
    .restart local p0    # "this":Landroid/car/hardware/property/CarPropertyManagerBase;
    .restart local p1    # "callback":Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;
    :cond_1
    iput-object p1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;

    .line 151
    new-instance v1, Landroid/car/hardware/property/CarPropertyManagerBase$1;

    invoke-direct {v1, p0}, Landroid/car/hardware/property/CarPropertyManagerBase$1;-><init>(Landroid/car/hardware/property/CarPropertyManagerBase;)V

    iput-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mListenerToService:Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

    .line 157
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    :try_start_1
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-interface {v0, v1}, Landroid/car/hardware/property/ICarProperty;->registerCallback(Landroid/car/hardware/property/ICarPropertyCallbackEventListener;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    .line 166
    goto :goto_0

    .line 164
    :catch_0
    move-exception v0

    .line 165
    .local v0, "ex":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Landroid/car/Car;->checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V

    .line 167
    .end local v0    # "ex":Ljava/lang/IllegalStateException;
    :goto_0
    return-void

    .line 161
    :catch_1
    move-exception v0

    .line 162
    .local v0, "ex":Landroid/os/RemoteException;
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string v2, "Could not connect: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 163
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1

    .line 157
    .end local v0    # "ex":Landroid/os/RemoteException;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public registerSettingCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;)V
    .locals 3
    .param p1, "callback"    # Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 171
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 172
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;

    if-nez v1, :cond_1

    .line 176
    iput-object p1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;

    .line 178
    new-instance v1, Landroid/car/hardware/property/CarPropertyManagerBase$2;

    invoke-direct {v1, p0}, Landroid/car/hardware/property/CarPropertyManagerBase$2;-><init>(Landroid/car/hardware/property/CarPropertyManagerBase;)V

    iput-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingListenerToService:Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    .line 190
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 194
    :try_start_1
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-interface {v0, v1}, Landroid/car/hardware/property/ICarProperty;->registerSettingListener(Landroid/car/hardware/property/ICarSettingPropertyEventListener;)V

    .line 195
    iget-boolean v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    if-eqz v0, :cond_0

    .line 196
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string v1, " manager base registerSettingListener to service"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    .line 203
    :cond_0
    goto :goto_0

    .line 201
    :catch_0
    move-exception v0

    .line 202
    .local v0, "ex":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Landroid/car/Car;->checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V

    .line 204
    .end local v0    # "ex":Ljava/lang/IllegalStateException;
    :goto_0
    return-void

    .line 198
    :catch_1
    move-exception v0

    .line 199
    .local v0, "ex":Landroid/os/RemoteException;
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string/jumbo v2, "setting callback Could not connect: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 200
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1

    .line 173
    .end local v0    # "ex":Landroid/os/RemoteException;
    :cond_1
    :try_start_2
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Setting Callback is already registered."

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .end local p0    # "this":Landroid/car/hardware/property/CarPropertyManagerBase;
    .end local p1    # "callback":Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;
    throw v1

    .line 190
    .restart local p0    # "this":Landroid/car/hardware/property/CarPropertyManagerBase;
    .restart local p1    # "callback":Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public setBooleanProperty(IIZ)V
    .locals 2
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .param p3, "val"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 408
    const-class v0, Ljava/lang/Boolean;

    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, p1, p2, v1}, Landroid/car/hardware/property/CarPropertyManagerBase;->setProperty(Ljava/lang/Class;IILjava/lang/Object;)V

    .line 409
    return-void
.end method

.method public setFloatProperty(IIF)V
    .locals 2
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .param p3, "val"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 412
    const-class v0, Ljava/lang/Float;

    invoke-static {p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {p0, v0, p1, p2, v1}, Landroid/car/hardware/property/CarPropertyManagerBase;->setProperty(Ljava/lang/Class;IILjava/lang/Object;)V

    .line 413
    return-void
.end method

.method public setIntArrayProperty(II[I)V
    .locals 4
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .param p3, "val"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 421
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    new-instance v1, Landroid/car/hardware/CarPropertyValue;

    invoke-direct {v1, p1, p2, p3}, Landroid/car/hardware/CarPropertyValue;-><init>(IILjava/lang/Object;)V

    invoke-interface {v0, v1}, Landroid/car/hardware/property/ICarProperty;->setPropertyZk(Landroid/car/hardware/CarPropertyValue;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 425
    nop

    .line 426
    return-void

    .line 422
    :catch_0
    move-exception v0

    .line 423
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setPropertyZk failed with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 424
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public setIntProperty(III)V
    .locals 2
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .param p3, "val"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 416
    const-class v0, Ljava/lang/Integer;

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, p1, p2, v1}, Landroid/car/hardware/property/CarPropertyManagerBase;->setProperty(Ljava/lang/Class;IILjava/lang/Object;)V

    .line 417
    return-void
.end method

.method public setProperty(Ljava/lang/Class;IILjava/lang/Object;)V
    .locals 4
    .param p2, "propId"    # I
    .param p3, "area"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;IITE;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 386
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    .local p4, "val":Ljava/lang/Object;, "TE;"
    iget-boolean v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    if-eqz v0, :cond_0

    .line 387
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "setProperty, propId: 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", area: 0x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 388
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", class: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, ", val: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 387
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 391
    :cond_0
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    new-instance v1, Landroid/car/hardware/CarPropertyValue;

    invoke-direct {v1, p2, p3, p4}, Landroid/car/hardware/CarPropertyValue;-><init>(IILjava/lang/Object;)V

    invoke-interface {v0, v1}, Landroid/car/hardware/property/ICarProperty;->setPropertyZk(Landroid/car/hardware/CarPropertyValue;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 395
    nop

    .line 396
    return-void

    .line 392
    :catch_0
    move-exception v0

    .line 393
    .local v0, "e":Landroid/os/RemoteException;
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "setProperty failed with "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Landroid/os/RemoteException;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 394
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1
.end method

.method public unregisterCallback()V
    .locals 4

    .line 233
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 234
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mListenerToService:Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

    .line 235
    .local v1, "listenerToService":Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;

    .line 236
    iput-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mListenerToService:Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

    .line 237
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 239
    if-nez v1, :cond_1

    .line 240
    iget-boolean v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    if-eqz v0, :cond_0

    .line 241
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string/jumbo v2, "unregisterListener: listener was not registered"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 243
    :cond_0
    return-void

    .line 247
    :cond_1
    :try_start_1
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-interface {v0, v1}, Landroid/car/hardware/property/ICarProperty;->unregisterCallback(Landroid/car/hardware/property/ICarPropertyCallbackEventListener;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 251
    :catch_0
    move-exception v0

    .line 252
    .local v0, "ex":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Landroid/car/Car;->hideCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V

    goto :goto_1

    .line 248
    .end local v0    # "ex":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v0

    .line 249
    .local v0, "ex":Landroid/os/RemoteException;
    iget-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string v3, "Failed to unregister listener"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 253
    .end local v0    # "ex":Landroid/os/RemoteException;
    :goto_0
    nop

    .line 254
    :goto_1
    return-void

    .line 237
    .end local v1    # "listenerToService":Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public unregisterSettingCallback()V
    .locals 4

    .line 208
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 209
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingListenerToService:Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    .line 210
    .local v1, "settingListenerToService":Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    const/4 v2, 0x0

    iput-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingCallback:Landroid/car/hardware/property/CarPropertyManagerBase$CarSettingPropertyEventCallback;

    .line 211
    iput-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mSettingListenerToService:Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    .line 212
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 214
    if-nez v1, :cond_1

    .line 215
    iget-boolean v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mDbg:Z

    if-eqz v0, :cond_0

    .line 216
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string/jumbo v2, "unregisterListener: setting listener was not registered"

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    :cond_0
    return-void

    .line 222
    :cond_1
    :try_start_1
    iget-object v0, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mService:Landroid/car/hardware/property/ICarProperty;

    invoke-interface {v0, v1}, Landroid/car/hardware/property/ICarProperty;->unregisterSettingListener(Landroid/car/hardware/property/ICarSettingPropertyEventListener;)V
    :try_end_1
    .catch Landroid/os/RemoteException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 226
    :catch_0
    move-exception v0

    .line 227
    .local v0, "ex":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Landroid/car/Car;->hideCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V

    goto :goto_1

    .line 223
    .end local v0    # "ex":Ljava/lang/IllegalStateException;
    :catch_1
    move-exception v0

    .line 224
    .local v0, "ex":Landroid/os/RemoteException;
    iget-object v2, p0, Landroid/car/hardware/property/CarPropertyManagerBase;->mTag:Ljava/lang/String;

    const-string v3, "Failed to unregister setting listener"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 228
    .end local v0    # "ex":Landroid/os/RemoteException;
    :goto_0
    nop

    .line 229
    :goto_1
    return-void

    .line 212
    .end local v1    # "settingListenerToService":Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method
