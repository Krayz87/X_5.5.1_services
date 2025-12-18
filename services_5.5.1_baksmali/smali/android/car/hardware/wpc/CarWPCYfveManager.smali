.class public Landroid/car/hardware/wpc/CarWPCYfveManager;
.super Landroid/car/CarManagerBase;
.source "CarWPCYfveManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/wpc/CarWPCYfveManager$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;,
        Landroid/car/hardware/wpc/CarWPCYfveManager$PropertyId;,
        Landroid/car/hardware/wpc/CarWPCYfveManager$ChargingStatus;,
        Landroid/car/hardware/wpc/CarWPCYfveManager$WorkingMode;
    }
.end annotation


# static fields
.field public static final CHARGING_STATUS_CHARGING:I = 0x2

.field public static final CHARGING_STATUS_ERROR:I = 0x5

.field public static final CHARGING_STATUS_FOD:I = 0x9

.field public static final CHARGING_STATUS_FULLY_CHARGED:I = 0x3

.field public static final CHARGING_STATUS_INTERRUPT_PEPS:I = 0xa

.field public static final CHARGING_STATUS_NO_DEVICE:I = 0x1

.field public static final CHARGING_STATUS_OFF:I = -0x7fffffff

.field public static final CHARGING_STATUS_OVERHEAT_OR_FOD:I = 0x4

.field public static final CHARGING_STATUS_OVERHEAT_PROTECTED:I = 0x8

.field public static final CHARGING_STATUS_STANDBY:I = 0x7

.field public static final CHARGING_STATUS_TAKE_MOBILE_DEVICE:I = 0x6

.field private static final DBG:Z = false

.field private static final TAG:Ljava/lang/String; = "CarWPCYfveManager"

.field public static final WORKING_MODE_AUTO:I = 0x2

.field public static final WORKING_MODE_OFF:I = 0x1


# instance fields
.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mListenerToBase:Landroid/car/hardware/wpc/CarWPCYfveManager$CarPropertyEventListenerToBase;

.field private final mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 235
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 61
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mCallbacks:Landroid/util/ArraySet;

    .line 62
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mListenerToBase:Landroid/car/hardware/wpc/CarWPCYfveManager$CarPropertyEventListenerToBase;

    .line 236
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const/4 v1, 0x0

    const-string v2, "CarWPCYfveManager"

    invoke-direct {v0, p2, p3, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 237
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/wpc/CarWPCYfveManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/wpc/CarWPCYfveManager;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 56
    invoke-direct {p0, p1}, Landroid/car/hardware/wpc/CarWPCYfveManager;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/wpc/CarWPCYfveManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/wpc/CarWPCYfveManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 56
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/wpc/CarWPCYfveManager;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 211
    monitor-enter p0

    .line 212
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 213
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 214
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 215
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;

    .line 216
    .local v2, "l":Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 217
    .end local v2    # "l":Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;
    goto :goto_0

    .line 219
    :cond_0
    return-void

    .line 213
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;>;"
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

    .line 223
    monitor-enter p0

    .line 224
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 225
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 226
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 227
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;

    .line 228
    .local v2, "l":Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;->onErrorEvent(II)V

    .line 229
    .end local v2    # "l":Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;
    goto :goto_0

    .line 231
    :cond_0
    return-void

    .line 225
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;>;"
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

    .line 276
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 288
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 300
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 264
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 305
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropStatus(II)I

    move-result v0

    return v0
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 346
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 347
    return-void
.end method

.method public declared-synchronized registerCallback(Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    .line 246
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 247
    new-instance v0, Landroid/car/hardware/wpc/CarWPCYfveManager$CarPropertyEventListenerToBase;

    invoke-direct {v0, p0}, Landroid/car/hardware/wpc/CarWPCYfveManager$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/wpc/CarWPCYfveManager;)V

    iput-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mListenerToBase:Landroid/car/hardware/wpc/CarWPCYfveManager$CarPropertyEventListenerToBase;

    .line 248
    iget-object v1, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1, v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 250
    .end local p0    # "this":Landroid/car/hardware/wpc/CarWPCYfveManager;
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 251
    monitor-exit p0

    return-void

    .line 245
    .end local p1    # "callback":Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;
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

    .line 317
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setBooleanProperty(IIZ)V

    .line 318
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

    .line 329
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setFloatProperty(IIF)V

    .line 330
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

    .line 341
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 342
    return-void
.end method

.method public declared-synchronized unregisterCallback(Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;)V
    .locals 1
    .param p1, "callback"    # Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;

    monitor-enter p0

    .line 255
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 256
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 257
    iget-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 258
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/wpc/CarWPCYfveManager;->mListenerToBase:Landroid/car/hardware/wpc/CarWPCYfveManager$CarPropertyEventListenerToBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 260
    .end local p0    # "this":Landroid/car/hardware/wpc/CarWPCYfveManager;
    :cond_0
    monitor-exit p0

    return-void

    .line 254
    .end local p1    # "callback":Landroid/car/hardware/wpc/CarWPCYfveManager$CarWPCEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
