.class public Landroid/car/hardware/device/CarDeviceYfveManager;
.super Landroid/car/CarManagerBase;
.source "CarDeviceYfveManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/device/CarDeviceYfveManager$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;,
        Landroid/car/hardware/device/CarDeviceYfveManager$PropertyId;
    }
.end annotation


# static fields
.field private static final DEBUG:Z = true

.field public static final ID_IHUID:I = 0x1

.field public static final ID_ISMOBLENETWORK_CONFIGURED:I = 0x19

.field public static final ID_IS_A_DVR_DEVICE:Z = false

.field public static final ID_IS_A_REAR_VIEW_CAMERA:Z = false

.field public static final ID_IS_TBOX_CONFIGURED:I = 0x18

.field public static final ID_MAX_SCREEN_BRIGHTNESS:I = 0x14

.field public static final ID_MCU_FIRMWARE_VERSION:I = 0x3

.field public static final ID_MCU_HARDWARE_VERSION:I = 0x2

.field public static final ID_MIN_SCREEN_BRIGHTNESS:I = 0x13

.field public static final ID_OPERATOR_CODE:I = 0x4

.field public static final ID_OPERATOR_NAME:I = 0x5

.field public static final ID_PARTNO:I = 0x16

.field public static final ID_PROJECT_CODE:I = 0x6

.field public static final ID_SERIALNO:I = 0x15

.field public static final ID_SET_DAYNIGHT_MODE:I = 0x12

.field public static final ID_SUPPLIER_CODE:I = 0x7

.field public static final ID_SWS_AREA_LEFT_X_DATA:I = 0x21

.field public static final ID_SWS_AREA_LEFT_Y_DATA:I = 0x22

.field public static final ID_SWS_AREA_RIGHT_X1_DATA:I = 0x23

.field public static final ID_SWS_AREA_RIGHT_X2_DATA:I = 0x24

.field public static final ID_SWS_AREA_RIGHT_Y1_DATA:I = 0x25

.field public static final ID_SWS_AREA_RIGHT_Y2_DATA:I = 0x26

.field public static final ID_SYSTEMMODE_STATE:I = 0x20

.field public static final ID_VEHICLETYPE_CONFIG:I = 0x17

.field public static final ID_VEHICLE_COUNTRY_CODE:I = 0x8

.field public static final ID_VEHICLE_TYPE:I = 0x9

.field public static final ID_VIN_CODE:I = 0x10

.field public static final ID_XDSN:I = 0x11

.field private static final TAG:Ljava/lang/String; = "CarDeviceYfveManager"


# instance fields
.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mListenerToBase:Landroid/car/hardware/device/CarDeviceYfveManager$CarPropertyEventListenerToBase;

.field private final mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 308
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 65
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mCallbacks:Landroid/util/ArraySet;

    .line 66
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mListenerToBase:Landroid/car/hardware/device/CarDeviceYfveManager$CarPropertyEventListenerToBase;

    .line 309
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const/4 v1, 0x1

    const-string v2, "CarDeviceYfveManager"

    invoke-direct {v0, p2, p3, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 310
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/device/CarDeviceYfveManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/device/CarDeviceYfveManager;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 59
    invoke-direct {p0, p1}, Landroid/car/hardware/device/CarDeviceYfveManager;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/device/CarDeviceYfveManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/device/CarDeviceYfveManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 59
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/device/CarDeviceYfveManager;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 285
    monitor-enter p0

    .line 286
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 287
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 288
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 289
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;

    .line 290
    .local v2, "l":Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 291
    .end local v2    # "l":Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;
    goto :goto_0

    .line 293
    :cond_0
    return-void

    .line 287
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private handleOnErrorEvent(II)V
    .locals 3
    .param p1, "propertyId"    # I
    .param p2, "zone"    # I

    .line 297
    monitor-enter p0

    .line 298
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 299
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 301
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;

    .line 302
    .local v2, "l":Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;->onErrorEvent(II)V

    .line 303
    .end local v2    # "l":Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;
    goto :goto_0

    .line 305
    :cond_0
    return-void

    .line 299
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public getBooleanProperty(II)Z
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 348
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getBooleanProperty(II)Z

    move-result v0

    return v0
.end method

.method public getFloatProperty(II)F
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 360
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getFloatProperty(II)F

    move-result v0

    return v0
.end method

.method public getIntProperty(II)I
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 372
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getIntProperty(II)I

    move-result v0

    return v0
.end method

.method public getPropertyList()Ljava/util/List;
    .locals 1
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

    .line 336
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropertyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getPropertyStatus(II)I
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 390
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropStatus(II)I

    move-result v0

    return v0
.end method

.method public getStringProperty(II)Ljava/lang/String;
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 385
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getStringProperty(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 434
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 435
    return-void
.end method

.method public declared-synchronized registerCallback(Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    .line 318
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 319
    new-instance v0, Landroid/car/hardware/device/CarDeviceYfveManager$CarPropertyEventListenerToBase;

    invoke-direct {v0, p0}, Landroid/car/hardware/device/CarDeviceYfveManager$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/device/CarDeviceYfveManager;)V

    iput-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mListenerToBase:Landroid/car/hardware/device/CarDeviceYfveManager$CarPropertyEventListenerToBase;

    .line 320
    iget-object v1, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1, v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 322
    .end local p0    # "this":Landroid/car/hardware/device/CarDeviceYfveManager;
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 323
    monitor-exit p0

    return-void

    .line 317
    .end local p1    # "callback":Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setBooleanProperty(IIZ)V
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 402
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setBooleanProperty(IIZ)V

    .line 403
    return-void
.end method

.method public setFloatProperty(IIF)V
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # F
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 414
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setFloatProperty(IIF)V

    .line 415
    return-void
.end method

.method public setIntProperty(III)V
    .locals 2
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 426
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 428
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "setIntProperty propertyId:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", val:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "CarDeviceYfveManager"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 430
    return-void
.end method

.method public declared-synchronized unregisterCallback(Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;)V
    .locals 1
    .param p1, "callback"    # Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;

    monitor-enter p0

    .line 327
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 328
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 329
    iget-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 330
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/device/CarDeviceYfveManager;->mListenerToBase:Landroid/car/hardware/device/CarDeviceYfveManager$CarPropertyEventListenerToBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 332
    .end local p0    # "this":Landroid/car/hardware/device/CarDeviceYfveManager;
    :cond_0
    monitor-exit p0

    return-void

    .line 326
    .end local p1    # "callback":Landroid/car/hardware/device/CarDeviceYfveManager$CarDeviceEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
