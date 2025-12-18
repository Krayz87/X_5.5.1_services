.class public Landroid/car/hardware/air/CarAirYfveManager;
.super Landroid/car/CarManagerBase;
.source "CarAirYfveManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;,
        Landroid/car/hardware/air/CarAirYfveManager$PropertyId;
    }
.end annotation


# static fields
.field private static final DBG:Z = false

.field public static final ID_IONIZER_ON:I = 0x1

.field public static final ID_MAX_GLOBAL_PROPERTY_ID:I = 0x3fff

.field private static final TAG:Ljava/lang/String; = "CarAirYfveManager"


# instance fields
.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mListenerToBase:Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;

.field private final mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 123
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 32
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mCallbacks:Landroid/util/ArraySet;

    .line 33
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mListenerToBase:Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;

    .line 124
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const/4 v1, 0x0

    const-string v2, "CarAirYfveManager"

    invoke-direct {v0, p2, p3, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 125
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/air/CarAirYfveManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/air/CarAirYfveManager;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 27
    invoke-direct {p0, p1}, Landroid/car/hardware/air/CarAirYfveManager;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/air/CarAirYfveManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/air/CarAirYfveManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 27
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/air/CarAirYfveManager;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 98
    monitor-enter p0

    .line 99
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/air/CarAirYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 100
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 101
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 102
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;

    .line 103
    .local v2, "l":Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 104
    .end local v2    # "l":Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;
    goto :goto_0

    .line 106
    :cond_0
    return-void

    .line 100
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;>;"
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

    .line 110
    monitor-enter p0

    .line 111
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/air/CarAirYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 112
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 113
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 114
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;

    .line 115
    .local v2, "l":Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;->onErrorEvent(II)V

    .line 116
    .end local v2    # "l":Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;
    goto :goto_0

    .line 118
    :cond_0
    return-void

    .line 112
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;>;"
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

    .line 128
    const/16 v0, 0x3fff

    if-le p0, v0, :cond_0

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

    .line 164
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 176
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 188
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 152
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropertyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 229
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 230
    return-void
.end method

.method public declared-synchronized registerCallback(Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    .line 134
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 135
    new-instance v0, Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;

    invoke-direct {v0, p0}, Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/air/CarAirYfveManager;)V

    iput-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mListenerToBase:Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;

    .line 136
    iget-object v1, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1, v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 138
    .end local p0    # "this":Landroid/car/hardware/air/CarAirYfveManager;
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    monitor-exit p0

    return-void

    .line 133
    .end local p1    # "callback":Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;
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

    .line 200
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setBooleanProperty(IIZ)V

    .line 201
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

    .line 212
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setFloatProperty(IIF)V

    .line 213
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

    .line 224
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 225
    return-void
.end method

.method public declared-synchronized unregisterCallback(Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;)V
    .locals 1
    .param p1, "callback"    # Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;

    monitor-enter p0

    .line 143
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 144
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 145
    iget-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 146
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/air/CarAirYfveManager;->mListenerToBase:Landroid/car/hardware/air/CarAirYfveManager$CarPropertyEventListenerToBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    .end local p0    # "this":Landroid/car/hardware/air/CarAirYfveManager;
    :cond_0
    monitor-exit p0

    return-void

    .line 142
    .end local p1    # "callback":Landroid/car/hardware/air/CarAirYfveManager$CarAirEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
