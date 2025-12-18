.class public final Landroid/car/hardware/light/CarLightYfveManager;
.super Landroid/car/CarManagerBase;
.source "CarLightYfveManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/light/CarLightYfveManager$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;,
        Landroid/car/hardware/light/CarLightYfveManager$PropertyId;
    }
.end annotation


# static fields
.field private static final DBG:Z = true

.field public static final ID_BCM_FUNC_LIGHT_DIPPED_BEAM:I = 0x4019

.field public static final ID_BCM_FUNC_LIGHT_DRL_LAMPS:I = 0x402a

.field public static final ID_BCM_FUNC_LIGHT_HAZARD_FLASHERS:I = 0x4029

.field public static final ID_BCM_FUNC_LIGHT_LEFT_TRUN_SIGNAL:I = 0x401b

.field public static final ID_BCM_FUNC_LIGHT_MAIN_BEAM:I = 0x4018

.field public static final ID_BCM_FUNC_LIGHT_REVERSING_LAMPS:I = 0x401a

.field public static final ID_BCM_FUNC_LIGHT_RIGHT_TRUN_SIGNAL:I = 0x401c

.field public static final ID_BCM_FUNC_LIGHT_STOP_LAMPS:I = 0x401d

.field public static final ID_CAR_READ_LIGHT_CONTROL:I = 0x400e

.field public static final ID_LAMP_AMBIENCE_LIGHT:I = 0x400d

.field public static final ID_LAMP_EXTERIOR_LIGHT_CONTROL:I = 0x400c

.field public static final ID_LIGHT_AMBIENTLIEFFECTSTATUSBREATHINGEFFECTSTATUS:I = 0x4016

.field public static final ID_LIGHT_AMBLIENDURANCEMILGOPENREQ:I = 0x4015

.field public static final ID_LIGHT_AMBLIGOODBYEAUDREQ:I = 0x4013

.field public static final ID_LIGHT_AMBLIRADARCORRLNREQ:I = 0x4014

.field public static final ID_LIGHT_AMBLISPEECHCORRLNREQ:I = 0x4017

.field public static final ID_LIGHT_AMBLIWELCOMEAUDREQ:I = 0x4011

.field public static final ID_LIGHT_AMBLIWELCOMESHOWTYP:I = 0x4010

.field public static final ID_LIGHT_GOODBYELIOPENREQ:I = 0x4012

.field public static final ID_MAX_GLOBAL_PROPERTY_ID:I = 0x3fff

.field public static final ID_SETTING_FUNC_AMBIENCE_LIGHT_MUSIC_SHOW_MODE:I = 0x4026

.field public static final ID_SETTING_FUNC_AMBIENCE_LIGHT_THEME_COLOR:I = 0x4027

.field public static final ID_SETTING_FUNC_AMBIENCE_ZONES_SYNC:I = 0x400f

.field public static final ID_SETTING_FUNC_LAMP_CARPET_DOWN_SWT:I = 0x4025

.field public static final ID_SETTING_FUNC_LAMP_CARPET_ONOFF:I = 0x401e

.field public static final ID_SETTING_FUNC_LAMP_CARPET_PERC:I = 0x401f

.field public static final ID_SETTING_FUNC_LAMP_CARPET_THEME:I = 0x4020

.field public static final ID_SETTING_FUNC_LAMP_CARPET_THEME_DOWNLOAD_REQ:I = 0x4023

.field public static final ID_SETTING_FUNC_LAMP_CARPET_THEME_FINISH:I = 0x4024

.field public static final ID_SETTING_FUNC_LAMP_CARPET_TRIAL_PERC:I = 0x4021

.field public static final ID_SETTING_FUNC_LAMP_CARPET_TRIAL_THEME:I = 0x4022

.field public static final ID_SETTING_FUNC_TRANSITION_MODE:I = 0x4028

.field public static final ID_TRAFFIC_LIGHT_ATTENTION:I = 0x4010

.field public static final ID_ZONED_AMBIENCE_LIGHT_BRIGHTNESS_DRIVING:I = 0x400a

.field public static final ID_ZONED_AMBIENCE_LIGHT_COLOR_SET:I = 0x400b

.field public static final ID_ZONED_AMBIENCE_LIGHT_MAINCOLOR:I = 0x4009

.field public static final ID_ZONED_LAMP_APPROACH_LIGHT:I = 0x4007

.field public static final ID_ZONED_LAMP_AUTOMATIC_COURTESY_LIGHT:I = 0x4004

.field public static final ID_ZONED_LAMP_BENDINGLIGHT:I = 0x4003

.field public static final ID_ZONED_LAMP_CORNERING_LIGHT:I = 0x4008

.field public static final ID_ZONED_LAMP_DAYTIME_RUNNING_LIGHT:I = 0x4006

.field public static final ID_ZONED_LAMP_HOME_SAFE_LIGHT:I = 0x4005

.field public static final ID_ZONED_LIGHT_FOG_LAMPS:I = 0x4001

.field public static final ID_ZONED_LIGHT_POSITION_LAMPS:I = 0x4002

.field private static final TAG:Ljava/lang/String; = "CarLightYfveManager"


# instance fields
.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mListenerToBase:Landroid/car/hardware/light/CarLightYfveManager$CarPropertyEventListenerToBase;

.field private final mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 391
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 39
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mCallbacks:Landroid/util/ArraySet;

    .line 40
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mListenerToBase:Landroid/car/hardware/light/CarLightYfveManager$CarPropertyEventListenerToBase;

    .line 392
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const/4 v1, 0x1

    const-string v2, "CarLightYfveManager"

    invoke-direct {v0, p2, p3, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 393
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/light/CarLightYfveManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/light/CarLightYfveManager;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 35
    invoke-direct {p0, p1}, Landroid/car/hardware/light/CarLightYfveManager;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/light/CarLightYfveManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/light/CarLightYfveManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/light/CarLightYfveManager;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 358
    monitor-enter p0

    .line 359
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/light/CarLightYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 360
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 361
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 362
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;

    .line 363
    .local v2, "l":Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 364
    .end local v2    # "l":Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;
    goto :goto_0

    .line 366
    :cond_0
    return-void

    .line 360
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;>;"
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

    .line 370
    monitor-enter p0

    .line 371
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/light/CarLightYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 372
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 373
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 374
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;

    .line 375
    .local v2, "l":Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;->onErrorEvent(II)V

    .line 376
    .end local v2    # "l":Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;
    goto :goto_0

    .line 378
    :cond_0
    return-void

    .line 372
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;>;"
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

    .line 401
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

    .line 452
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 464
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 476
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 440
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 481
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropStatus(II)I

    move-result v0

    return v0
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 523
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 524
    return-void
.end method

.method public declared-synchronized registerCallback(Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    .line 412
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 413
    new-instance v0, Landroid/car/hardware/light/CarLightYfveManager$CarPropertyEventListenerToBase;

    invoke-direct {v0, p0}, Landroid/car/hardware/light/CarLightYfveManager$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/light/CarLightYfveManager;)V

    iput-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mListenerToBase:Landroid/car/hardware/light/CarLightYfveManager$CarPropertyEventListenerToBase;

    .line 414
    iget-object v1, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1, v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 416
    .end local p0    # "this":Landroid/car/hardware/light/CarLightYfveManager;
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 417
    monitor-exit p0

    return-void

    .line 411
    .end local p1    # "callback":Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;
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

    .line 493
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setBooleanProperty(IIZ)V

    .line 494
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

    .line 505
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setFloatProperty(IIF)V

    .line 506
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

    .line 517
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 518
    return-void
.end method

.method public declared-synchronized unregisterCallback(Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;)V
    .locals 1
    .param p1, "callback"    # Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;

    monitor-enter p0

    .line 426
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 427
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 428
    iget-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 429
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/light/CarLightYfveManager;->mListenerToBase:Landroid/car/hardware/light/CarLightYfveManager$CarPropertyEventListenerToBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 431
    .end local p0    # "this":Landroid/car/hardware/light/CarLightYfveManager;
    :cond_0
    monitor-exit p0

    return-void

    .line 425
    .end local p1    # "callback":Landroid/car/hardware/light/CarLightYfveManager$CarLightEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
