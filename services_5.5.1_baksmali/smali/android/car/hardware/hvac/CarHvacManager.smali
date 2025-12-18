.class public final Landroid/car/hardware/hvac/CarHvacManager;
.super Landroid/car/CarManagerBase;
.source "CarHvacManager.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/hvac/CarHvacManager$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;,
        Landroid/car/hardware/hvac/CarHvacManager$PropertyId;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field private static final DBG:Z = true

.field public static final FAN_DIRECTION_DEFROST:I = 0x4

.field public static final FAN_DIRECTION_FACE:I = 0x1

.field public static final FAN_DIRECTION_FLOOR:I = 0x2

.field public static final FAN_POSITION_DEFROST_AND_FLOOR:I = 0x5

.field public static final FAN_POSITION_FACE:I = 0x1

.field public static final ID_HVAC_FRAG_END:I = 0x54ff

.field public static final ID_HVAC_FRAG_START:I = 0x5400

.field public static final ID_HVAC_FUNC_AIRVENT_SWITCH:I = 0x5026

.field public static final ID_HVAC_FUNC_AIR_FRAG_CH_AVL_TIME_RES:I = 0x5401

.field public static final ID_HVAC_FUNC_BLOWING_MODE:I = 0x5021

.field public static final ID_HVAC_FUNC_ELEC_AIR_DIR_POS:I = 0x5500

.field public static final ID_HVAC_FUNC_SEAT_AIRVENT_SWITCH:I = 0x5301

.field public static final ID_HVAC_SEAT_HEAT_END:I = 0x52ff

.field public static final ID_HVAC_SEAT_HEAT_START:I = 0x5200

.field public static final ID_HVAC_SEAT_VENTN_END:I = 0x53ff

.field public static final ID_HVAC_SEAT_VENTN_START:I = 0x5300

.field public static final ID_HVAC_YFVE_AUTO_TEMPERATUR_CONFIRM:I = 0x501f

.field public static final ID_HVAC_YFVE_FRAG_CH1_USEUP_WRN:I = 0x5022

.field public static final ID_HVAC_YFVE_FRAG_CH2_USEUP_WRN:I = 0x5023

.field public static final ID_HVAC_YFVE_FRAG_CH3_USEUP_WRN:I = 0x5024

.field public static final ID_HVAC_YFVE_PM25_HIGHT_CONFIRM:I = 0x501e

.field public static final ID_HVAC_YFVE_STEER_WHL_HEATNG_AUT:I = 0x5025

.field public static final ID_MIRROR_DEFROSTER_ON:I = 0x1440050c

.field public static final ID_OUTSIDE_AIR_TEMP:I = 0x11600703

.field public static final ID_STEERING_WHEEL_HEAT:I = 0x1140050d

.field public static final ID_TEMPERATURE_DISPLAY_UNITS:I = 0x1140050e

.field public static final ID_WINDOW_DEFROSTER_ON:I = 0x13200504

.field public static final ID_ZONED_AC_ON:I = 0x15200505

.field public static final ID_ZONED_AIR_RECIRCULATION_ON:I = 0x15200508

.field public static final ID_ZONED_AUTOMATIC_MODE_ON:I = 0x1520050a

.field public static final ID_ZONED_AUTO_DEFROST:I = 0x4018

.field public static final ID_ZONED_AUTO_FAN_SETTING:I = 0x4016

.field public static final ID_ZONED_AUTO_SEAT_HEATING:I = 0x401b

.field public static final ID_ZONED_AUTO_SEAT_HEATING_TIME:I = 0x401c

.field public static final ID_ZONED_AUTO_SEAT_VENTILATION:I = 0x4019

.field public static final ID_ZONED_AUTO_SEAT_VENTILATION_TIME:I = 0x401a

.field public static final ID_ZONED_CIRCULATION_TIMER:I = 0x4017

.field public static final ID_ZONED_DUAL_ZONE_ON:I = 0x15200509

.field public static final ID_ZONED_ECO_SWITCH:I = 0x4015

.field public static final ID_ZONED_FAN_DIRECTION:I = 0x15400501

.field public static final ID_ZONED_FAN_DIRECTION_AVAILABLE:I = 0x15410511

.field public static final ID_ZONED_FAN_POSITION:I = 0x4007

.field public static final ID_ZONED_FAN_POSITION_AVAILABLE:I = 0x4006

.field public static final ID_ZONED_FAN_SPEED_RPM:I = 0x1540050f

.field public static final ID_ZONED_FAN_SPEED_SETPOINT:I = 0x15400500

.field public static final ID_ZONED_HVAC_AQS_SWITCH:I = 0x5007

.field public static final ID_ZONED_HVAC_AUTO_RECIRC_ON:I = 0x15200512

.field public static final ID_ZONED_HVAC_AUTO_STEERING_WHEEL_HEAT:I = 0x5003

.field public static final ID_ZONED_HVAC_AUTO_STEERING_WHEEL_HEAT_TIME:I = 0x5004

.field public static final ID_ZONED_HVAC_FUNC_AIR_FRAGRANCE_LEVEL:I = 0x500a

.field public static final ID_ZONED_HVAC_FUNC_AIR_FRAGRANCE_SLOT:I = 0x501a

.field public static final ID_ZONED_HVAC_FUNC_AIR_FRAGRANCE_TYPE_ID:I = 0x501b

.field public static final ID_ZONED_HVAC_FUNC_AUTO_CLOSE_WINDOW_REMIND:I = 0x5010

.field public static final ID_ZONED_HVAC_FUNC_AUTO_CLOSE_WINDOW_REMIND_CONFIRM:I = 0x5017

.field public static final ID_ZONED_HVAC_FUNC_AUTO_CLOSE_WINDOW_REMIND_REQUEST:I = 0x5018

.field public static final ID_ZONED_HVAC_FUNC_AUTO_DEFROST_CONFIRM:I = 0x5012

.field public static final ID_ZONED_HVAC_FUNC_AUTO_DEFROST_REQUEST:I = 0x5011

.field public static final ID_ZONED_HVAC_FUNC_AUTO_DEHUMIDIFICATION_CONFIRM:I = 0x5015

.field public static final ID_ZONED_HVAC_FUNC_AUTO_DEHUMIDIFICATION_REQUEST:I = 0x5016

.field public static final ID_ZONED_HVAC_FUNC_AUTO_ION:I = 0x500f

.field public static final ID_ZONED_HVAC_FUNC_AUTO_ION_CONFIRM:I = 0x5013

.field public static final ID_ZONED_HVAC_FUNC_AUTO_ION_REQUEST:I = 0x5014

.field public static final ID_ZONED_HVAC_FUNC_AUTO_REFRESHING_FRAGRANCE:I = 0x501c

.field public static final ID_ZONED_HVAC_FUNC_AUTO_SECOND_ROW_CLIMATE:I = 0x5019

.field public static final ID_ZONED_HVAC_FUNC_CIRCULATION_LONG_TOUCH:I = 0x5020

.field public static final ID_ZONED_HVAC_FUNC_CO2_HIGHER_CONFIRM:I = 0x500d

.field public static final ID_ZONED_HVAC_FUNC_CO2_HIGHER_REQUEST:I = 0x500c

.field public static final ID_ZONED_HVAC_FUNC_CO2_SWITCH:I = 0x500b

.field public static final ID_ZONED_HVAC_FUNC_SEAT_MASSAGE:I = 0x5008

.field public static final ID_ZONED_HVAC_FUNC_SEAT_MASSAGE_PROGRAM:I = 0x500e

.field public static final ID_ZONED_HVAC_FUNC_SEAT_MASSAGE_SWITCH:I = 0x5009

.field public static final ID_ZONED_HVAC_OVERHEAT_PROTECTION:I = 0x5002

.field public static final ID_ZONED_HVAC_PETMOD_EXITWARN:I = 0x5101

.field public static final ID_ZONED_HVAC_POWER_ON:I = 0x15200510

.field public static final ID_ZONED_HVAC_SEAT_VENTILATION:I = 0x4010

.field public static final ID_ZONED_HVAC_SWEEPING_HORIZONTAL_POS:I = 0x5005

.field public static final ID_ZONED_HVAC_SWEEPING_VERTICAL_POS:I = 0x5006

.field public static final ID_ZONED_HVAC_TEMP_MAX:I = 0x4011

.field public static final ID_ZONED_HVAC_TEMP_MIN:I = 0x4012

.field public static final ID_ZONED_HVAC_TEMP_STEP:I = 0x4013

.field public static final ID_ZONED_HVAC_TEMP_UNIT:I = 0x4014

.field public static final ID_ZONED_HVAC_WARN_END:I = 0x51ff

.field public static final ID_ZONED_HVAC_WARN_START:I = 0x5100

.field public static final ID_ZONED_MAX_AC_ON:I = 0x15200506

.field public static final ID_ZONED_MAX_DEFROST_ON:I = 0x15200507

.field public static final ID_ZONED_SEAT_TEMP:I = 0x1540050b

.field public static final ID_ZONED_TEMP_ACTUAL:I = 0x15600502

.field public static final ID_ZONED_TEMP_SETPOINT:I = 0x15600503

.field public static final ID_ZONED_YFVE_AUTO_DEFROSTER_ON:I = 0x501d

.field public static final ID_ZONED_YFVE_AUTO_DEHUMIDIFICATION:I = 0x4023

.field public static final ID_ZONED_YFVE_DEFROSTER_ON:I = 0x401d

.field public static final ID_ZONED_YFVE_DIRECTION_MODE:I = 0x4022

.field public static final ID_ZONED_YFVE_MAX_DEFROSTER_ON:I = 0x401e

.field public static final ID_ZONED_YFVE_PRE_CLIMATISATION:I = 0x4024

.field public static final ID_ZONED_YFVE_STEERING_WHEEL_TEMP:I = 0x4020

.field public static final ID_ZONED_YFVE_SWEEPING_MODE:I = 0x4021

.field private static final TAG:Ljava/lang/String; = "CarHvacManager"


# instance fields
.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private final mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

.field private mListenerToBase:Landroid/car/hardware/hvac/CarHvacManager$CarPropertyEventListenerToBase;

.field private final mLock:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "handler"    # Landroid/os/Handler;

    .line 608
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 62
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mListenerToBase:Landroid/car/hardware/hvac/CarHvacManager$CarPropertyEventListenerToBase;

    .line 65
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mLock:Ljava/lang/Object;

    .line 67
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCallbacks:Landroid/util/ArraySet;

    .line 609
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const/4 v1, 0x1

    const-string v2, "CarHvacManager"

    invoke-direct {v0, p2, p4, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 610
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/hvac/CarHvacManager;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/hvac/CarHvacManager;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 55
    invoke-direct {p0, p1}, Landroid/car/hardware/hvac/CarHvacManager;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/hvac/CarHvacManager;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/hvac/CarHvacManager;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 55
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/hvac/CarHvacManager;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 577
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 578
    :try_start_0
    new-instance v1, Landroid/util/ArraySet;

    iget-object v2, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 579
    .local v1, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;>;"
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 580
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 581
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;

    .line 582
    .local v2, "l":Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 583
    .end local v2    # "l":Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;
    goto :goto_0

    .line 585
    :cond_0
    return-void

    .line 579
    .end local v1    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;>;"
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private handleOnErrorEvent(II)V
    .locals 3
    .param p1, "propertyId"    # I
    .param p2, "zone"    # I

    .line 589
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 590
    :try_start_0
    new-instance v1, Landroid/util/ArraySet;

    iget-object v2, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v1, v2}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 591
    .local v1, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;>;"
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 592
    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 593
    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;

    .line 594
    .local v2, "l":Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;->onErrorEvent(II)V

    .line 595
    .end local v2    # "l":Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;
    goto :goto_0

    .line 597
    :cond_0
    return-void

    .line 591
    .end local v1    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;>;"
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method


# virtual methods
.method public getBooleanProperty(II)Z
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I

    .line 664
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getBooleanProperty(II)Z

    move-result v0

    return v0
.end method

.method public getCarHvacPropertyStatus(II)I
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 695
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropertyStatus(II)I

    move-result v0

    return v0
.end method

.method public getFloatProperty(II)F
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I

    .line 674
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getFloatProperty(II)F

    move-result v0

    return v0
.end method

.method public getIntProperty(II)I
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I

    .line 684
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 646
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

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

    .line 689
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropStatus(II)I

    move-result v0

    return v0
.end method

.method public isPropertyAvailable(II)Z
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I

    .line 654
    const/4 v0, 0x1

    return v0
.end method

.method public onCarDisconnected()V
    .locals 2

    .line 735
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 736
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->clear()V

    .line 737
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 738
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 739
    return-void

    .line 737
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public registerCallback(Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;)V
    .locals 3
    .param p1, "callback"    # Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;

    .line 617
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 618
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 619
    new-instance v1, Landroid/car/hardware/hvac/CarHvacManager$CarPropertyEventListenerToBase;

    invoke-direct {v1, p0}, Landroid/car/hardware/hvac/CarHvacManager$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/hvac/CarHvacManager;)V

    iput-object v1, p0, Landroid/car/hardware/hvac/CarHvacManager;->mListenerToBase:Landroid/car/hardware/hvac/CarHvacManager$CarPropertyEventListenerToBase;

    .line 620
    iget-object v2, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v2, v1}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 622
    :cond_0
    iget-object v1, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z

    .line 623
    monitor-exit v0

    .line 624
    return-void

    .line 623
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public setBooleanProperty(IIZ)V
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # Z

    .line 705
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setBooleanProperty(IIZ)V

    .line 706
    return-void
.end method

.method public setFloatProperty(IIF)V
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # F

    .line 715
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setFloatProperty(IIF)V

    .line 716
    return-void
.end method

.method public setIntProperty(III)V
    .locals 2
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # I

    .line 726
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarHvacManager"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", area: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 727
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", val: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 726
    const-string/jumbo v1, "wyongch"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 729
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 731
    return-void
.end method

.method public unregisterCallback(Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/hvac/CarHvacManager$CarHvacEventCallback;

    .line 632
    iget-object v0, p0, Landroid/car/hardware/hvac/CarHvacManager;->mLock:Ljava/lang/Object;

    monitor-enter v0

    .line 633
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 634
    iget-object v1, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v1}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 635
    iget-object v1, p0, Landroid/car/hardware/hvac/CarHvacManager;->mCarPropertyMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 636
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/hardware/hvac/CarHvacManager;->mListenerToBase:Landroid/car/hardware/hvac/CarHvacManager$CarPropertyEventListenerToBase;

    .line 638
    :cond_0
    monitor-exit v0

    .line 639
    return-void

    .line 638
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
