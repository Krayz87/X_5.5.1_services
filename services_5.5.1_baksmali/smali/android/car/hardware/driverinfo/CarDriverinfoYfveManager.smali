.class public final Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;
.super Landroid/car/CarManagerBase;
.source "CarDriverinfoYfveManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;,
        Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$PropertyId;
    }
.end annotation


# static fields
.field private static final DBG:Z = true

.field public static final ID_CAPACITY_UNITS:I = 0x8

.field public static final ID_DATE_FORMAT:I = 0xc

.field public static final ID_DISTANCE_UNITS:I = 0x6

.field public static final ID_FULE_UNITS:I = 0x7

.field public static final ID_LANGUAGE_INFO:I = 0x4

.field public static final ID_OVERSPEED_ALARM_ON:I = 0x1

.field public static final ID_OVERSPEED_SIZE:I = 0x2

.field public static final ID_PRESSURE_UNITS:I = 0x9

.field public static final ID_SPEED_UNITS:I = 0xa

.field public static final ID_TEMP_UNITS:I = 0x5

.field public static final ID_TIME_FORMAT:I = 0xb

.field public static final ID_TIME_INFO:I = 0x3

.field private static final TAG:Ljava/lang/String; = "CarDriverinfoYfveManager"


# instance fields
.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mListenerToBase:Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarPropertyEventListenerToBase;

.field private final mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 178
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 52
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mCallbacks:Landroid/util/ArraySet;

    .line 53
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mListenerToBase:Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarPropertyEventListenerToBase;

    .line 179
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const/4 v1, 0x1

    const-string v2, "CarDriverinfoYfveManager"

    invoke-direct {v0, p2, p3, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 180
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 48
    invoke-direct {p0, p1}, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 48
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 145
    monitor-enter p0

    .line 146
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 147
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 149
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;

    .line 150
    .local v2, "l":Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 151
    .end local v2    # "l":Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;
    goto :goto_0

    .line 153
    :cond_0
    return-void

    .line 147
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;>;"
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

    .line 157
    monitor-enter p0

    .line 158
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 159
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 160
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 161
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;

    .line 162
    .local v2, "l":Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;->onErrorEvent(II)V

    .line 163
    .end local v2    # "l":Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;
    goto :goto_0

    .line 165
    :cond_0
    return-void

    .line 159
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;>;"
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

    .line 239
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 251
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 263
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 227
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 268
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropStatus(II)I

    move-result v0

    return v0
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 310
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 311
    return-void
.end method

.method public declared-synchronized registerCallback(Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    .line 199
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 200
    new-instance v0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarPropertyEventListenerToBase;

    invoke-direct {v0, p0}, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;)V

    iput-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mListenerToBase:Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarPropertyEventListenerToBase;

    .line 201
    iget-object v1, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1, v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 203
    .end local p0    # "this":Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 204
    monitor-exit p0

    return-void

    .line 198
    .end local p1    # "callback":Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;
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

    .line 280
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setBooleanProperty(IIZ)V

    .line 281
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

    .line 292
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setFloatProperty(IIF)V

    .line 293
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

    .line 304
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 305
    return-void
.end method

.method public declared-synchronized unregisterCallback(Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;)V
    .locals 1
    .param p1, "callback"    # Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;

    monitor-enter p0

    .line 213
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 214
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 215
    iget-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 216
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;->mListenerToBase:Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarPropertyEventListenerToBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 218
    .end local p0    # "this":Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager;
    :cond_0
    monitor-exit p0

    return-void

    .line 212
    .end local p1    # "callback":Landroid/car/hardware/driverinfo/CarDriverinfoYfveManager$CarDriverinfoEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
