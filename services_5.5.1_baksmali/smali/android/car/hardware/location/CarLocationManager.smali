.class public final Landroid/car/hardware/location/CarLocationManager;
.super Landroid/car/CarManagerBase;
.source "CarLocationManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;,
        Landroid/car/hardware/location/CarLocationManager$EHPPropertyId;,
        Landroid/car/hardware/location/CarLocationManager$PropertyId;
    }
.end annotation


# static fields
.field private static final DBG:Z = true

.field public static final ID_GPS_YFVE_POSNFROMSATLT_DATA:I = 0x72

.field public static final ID_LOCATION_EHP_END:I = 0x1ff

.field public static final ID_LOCATION_EHP_HZNDATA:I = 0x103

.field public static final ID_LOCATION_EHP_HZNEDGE:I = 0x107

.field public static final ID_LOCATION_EHP_HZNPOSN:I = 0x102

.field public static final ID_LOCATION_EHP_HZNPROFLONG:I = 0x106

.field public static final ID_LOCATION_EHP_HZNPROFSHO:I = 0x104

.field public static final ID_LOCATION_EHP_HZNSEG:I = 0x101

.field public static final ID_LOCATION_EHP_HZNSPLYELECTCSTS:I = 0x105

.field public static final ID_LOCATION_EHP_START:I = 0x100

.field public static final ID_MAX_GLOBAL_PROPERTY_ID:I = 0x0

.field public static final ID_NAVI_YFVE_GNSSSOLUTIOND_DATA:I = 0x71

.field private static final TAG:Ljava/lang/String; = "CarLocationManager"


# instance fields
.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mListenerToBase:Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;

.field private final mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 250
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 56
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mCallbacks:Landroid/util/ArraySet;

    .line 57
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mListenerToBase:Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;

    .line 251
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const/4 v1, 0x1

    const-string v2, "CarLocationManager"

    invoke-direct {v0, p2, p3, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 252
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/location/CarLocationManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/location/CarLocationManager;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 52
    invoke-direct {p0, p1}, Landroid/car/hardware/location/CarLocationManager;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/location/CarLocationManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/location/CarLocationManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 52
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/location/CarLocationManager;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 217
    monitor-enter p0

    .line 218
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/location/CarLocationManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 219
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 220
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 221
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;

    .line 222
    .local v2, "l":Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 223
    .end local v2    # "l":Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;
    goto :goto_0

    .line 225
    :cond_0
    return-void

    .line 219
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;>;"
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

    .line 229
    monitor-enter p0

    .line 230
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/location/CarLocationManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 231
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 233
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;

    .line 234
    .local v2, "l":Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;->onErrorEvent(II)V

    .line 235
    .end local v2    # "l":Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;
    goto :goto_0

    .line 237
    :cond_0
    return-void

    .line 231
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public static isZonedProperty(I)Z
    .locals 1
    .param p0, "propertyId"    # I

    .line 261
    if-lez p0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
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

    .line 316
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 329
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 342
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 303
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 347
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropStatus(II)I

    move-result v0

    return v0
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 407
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 408
    return-void
.end method

.method public declared-synchronized registerCallback(Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    .line 273
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 274
    new-instance v0, Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;

    invoke-direct {v0, p0}, Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/location/CarLocationManager;)V

    iput-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mListenerToBase:Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;

    .line 275
    iget-object v1, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1, v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 277
    .end local p0    # "this":Landroid/car/hardware/location/CarLocationManager;
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 278
    monitor-exit p0

    return-void

    .line 272
    .end local p1    # "callback":Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;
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

    .line 360
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setBooleanProperty(IIZ)V

    .line 361
    return-void
.end method

.method public setByteProperty(Ljava/lang/Class;IILjava/lang/Object;)V
    .locals 1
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

    .line 399
    .local p1, "propertyClass":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    .local p4, "value":Ljava/lang/Object;, "TE;"
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/car/hardware/property/CarPropertyManagerBase;->setProperty(Ljava/lang/Class;IILjava/lang/Object;)V

    .line 400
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

    .line 373
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setFloatProperty(IIF)V

    .line 374
    return-void
.end method

.method public setIntProperty(III)V
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 386
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 387
    return-void
.end method

.method public declared-synchronized unregisterCallback(Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;)V
    .locals 1
    .param p1, "callback"    # Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;

    monitor-enter p0

    .line 288
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 289
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 291
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/location/CarLocationManager;->mListenerToBase:Landroid/car/hardware/location/CarLocationManager$CarPropertyEventListenerToBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 293
    .end local p0    # "this":Landroid/car/hardware/location/CarLocationManager;
    :cond_0
    monitor-exit p0

    return-void

    .line 287
    .end local p1    # "callback":Landroid/car/hardware/location/CarLocationManager$CarLocationEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
