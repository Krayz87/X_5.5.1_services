.class public final Landroid/car/hardware/CarSensorManager;
.super Landroid/car/CarManagerBase;
.source "CarSensorManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/CarSensorManager$CarSensorListeners;,
        Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;,
        Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;,
        Landroid/car/hardware/CarSensorManager$SensorRate;,
        Landroid/car/hardware/CarSensorManager$SensorType;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final ID_SENSOR_ACCRPEDLRATACCRPEDLRAT:I = 0x60000205

.field public static final ID_SENSOR_ADATARAWSAFEALAT:I = 0x60000209

.field public static final ID_SENSOR_ADATARAWSAFEALGT:I = 0x6000020a

.field public static final ID_SENSOR_BRKPEDLRRATPERC:I = 0x60000204

.field public static final ID_SENSOR_ISGINVRT:I = 0x60000202

.field public static final ID_SENSOR_PTSTSFORRACE:I = 0x60000201

.field public static final ID_SENSOR_STEERERRREQ:I = 0x60000207

.field public static final ID_SENSOR_STEERWHLSNSRAG:I = 0x60000206

.field public static final ID_SENSOR_SUSPFAILRSTSSUSPFAILRSTS:I = 0x60000208

.field public static final ID_SENSOR_TYPE_BATTERY_COLOR:I = 0x60000214

.field public static final ID_SENSOR_TYPE_BRAKE_ROTORS_TEMP:I = 0x6000020f

.field public static final ID_SENSOR_TYPE_DCDC_PWR_CNS1:I = 0x6000020d

.field public static final ID_SENSOR_TYPE_DCDC_PWR_CNS2:I = 0x6000020e

.field public static final ID_SENSOR_TYPE_DCHA_LIMIT:I = 0x60000210

.field public static final ID_SENSOR_TYPE_DCHA_PWR_ACT:I = 0x60000211

.field public static final ID_SENSOR_TYPE_DYN_EGY_CONS1:I = 0x6000020b

.field public static final ID_SENSOR_TYPE_DYN_EGY_CONS2:I = 0x6000020c

.field public static final ID_SENSOR_TYPE_EV_BATTERY_TEMP:I = 0x60000212

.field public static final ID_SENSOR_TYPE_RESRVD_CCM_SIG:I = 0x60000213

.field public static final ID_SENSOR_TYPE_SAFE_BELT_DRIVER:I = 0x60000215

.field public static final ID_SENSOR_TYPE_SAFE_BELT_PASSENGER:I = 0x60000216

.field public static final ID_SENSOR_TYPE_SEAT_OCCUPATION_STATUS_DRIVER:I = 0x60000217

.field public static final ID_SENSOR_TYPE_SEAT_OCCUPATION_STATUS_PASSENGER:I = 0x60000218

.field public static final ID_SENSOR_WARN_DRVRASSCSYSDISP:I = 0x60000101

.field public static final ID_SENSOR_WARN_END:I = 0x600001ff

.field public static final ID_SENSOR_WARN_START:I = 0x60000100

.field public static final ID_SENSOR_WHLMOTSYSINVRT:I = 0x60000203

.field private static final INDEX_WHEEL_DISTANCE_ENABLE_FLAG:I = 0x0

.field private static final INDEX_WHEEL_DISTANCE_FRONT_LEFT:I = 0x1

.field private static final INDEX_WHEEL_DISTANCE_FRONT_RIGHT:I = 0x2

.field private static final INDEX_WHEEL_DISTANCE_REAR_LEFT:I = 0x4

.field private static final INDEX_WHEEL_DISTANCE_REAR_RIGHT:I = 0x3

.field private static final MSG_SENSOR_EVENTS:I = 0x0

.field public static final SENSOR_RATE_FAST:I = 0x1

.field public static final SENSOR_RATE_FASTEST:I = 0x0

.field public static final SENSOR_RATE_NORMAL:I = 0x3

.field public static final SENSOR_RATE_ONCHANGE:I = 0x0

.field public static final SENSOR_RATE_SLOW:I = 0x4

.field public static final SENSOR_RATE_SLOWEST:I = 0x5

.field public static final SENSOR_RATE_UI:I = 0x2

.field public static final SENSOR_TYPE_ABS_ACTIVE:I = 0x1120040a

.field public static final SENSOR_TYPE_BATTERY_LEVEL:I = 0x6000002c

.field public static final SENSOR_TYPE_CAR_SPEED:I = 0x2

.field public static final SENSOR_TYPE_DRIVING_STATUS:I = 0xb

.field public static final SENSOR_TYPE_ENGINE_OIL_LEVEL:I = 0x20

.field public static final SENSOR_TYPE_ENVIRONMENT:I = 0xc

.field public static final SENSOR_TYPE_ENV_OUTSIDE_TEMPERATURE:I = 0x11600703

.field public static final SENSOR_TYPE_EV_BATTERY_CHARGE_RATE:I = 0x1f

.field public static final SENSOR_TYPE_EV_BATTERY_LEVEL:I = 0x1c

.field public static final SENSOR_TYPE_EV_CHARGE_PORT_CONNECTED:I = 0x1e

.field public static final SENSOR_TYPE_EV_CHARGE_PORT_OPEN:I = 0x1d

.field public static final SENSOR_TYPE_FUEL_DOOR_OPEN:I = 0x1b

.field public static final SENSOR_TYPE_FUEL_LEVEL:I = 0x5

.field public static final SENSOR_TYPE_GEAR:I = 0x7

.field public static final SENSOR_TYPE_IGNITION_STATE:I = 0x11400409

.field private static final SENSOR_TYPE_MAX:I = 0x1120040b

.field public static final SENSOR_TYPE_NIGHT:I = 0x9

.field public static final SENSOR_TYPE_ODOMETER:I = 0x4

.field public static final SENSOR_TYPE_PARKING_BRAKE:I = 0x6

.field public static final SENSOR_TYPE_POTENTIAL_ENDURANCE_MILEAGE:I = 0x6000002d

.field public static final SENSOR_TYPE_RESERVED1:I = 0x1

.field public static final SENSOR_TYPE_RESERVED10:I = 0xa

.field public static final SENSOR_TYPE_RESERVED13:I = 0xd

.field public static final SENSOR_TYPE_RESERVED14:I = 0xe

.field public static final SENSOR_TYPE_RESERVED15:I = 0xf

.field public static final SENSOR_TYPE_RESERVED16:I = 0x10

.field public static final SENSOR_TYPE_RESERVED17:I = 0x11

.field public static final SENSOR_TYPE_RESERVED18:I = 0x12

.field public static final SENSOR_TYPE_RESERVED19:I = 0x13

.field public static final SENSOR_TYPE_RESERVED20:I = 0x14

.field public static final SENSOR_TYPE_RESERVED21:I = 0x15

.field public static final SENSOR_TYPE_RESERVED26:I = 0x1a

.field public static final SENSOR_TYPE_RESERVED8:I = 0x8

.field public static final SENSOR_TYPE_RPM:I = 0x3

.field public static final SENSOR_TYPE_TRACTION_CONTROL_ACTIVE:I = 0x1120040b

.field public static final SENSOR_TYPE_VENDOR_EXTENSION_END:I = 0x6fffffff

.field public static final SENSOR_TYPE_VENDOR_EXTENSION_START:I = 0x60000000

.field public static final SENSOR_TYPE_WHEEL_TICK_DISTANCE:I = 0x11510306

.field public static final SENSOR_TYPE_YFVE_AQI_LEVEL_INDOOR:I = 0x60000013

.field public static final SENSOR_TYPE_YFVE_CO2_LEVEL_INDOOR:I = 0x60000015

.field public static final SENSOR_TYPE_YFVE_ENDURANCE_MILEAGE:I = 0x60000009

.field public static final SENSOR_TYPE_YFVE_ENDURANCE_MILEAGE_FORMAT:I = 0x60000034

.field public static final SENSOR_TYPE_YFVE_FUEL_LEVEL:I = 0x60000008

.field public static final SENSOR_TYPE_YFVE_FUEL_RED:I = 0x6000000a

.field public static final SENSOR_TYPE_YFVE_GEAR_STATE:I = 0x60000011

.field public static final SENSOR_TYPE_YFVE_IGNITION_STATE:I = 0x60000007

.field public static final SENSOR_TYPE_YFVE_INDOOR_CO2:I = 0x60000006

.field public static final SENSOR_TYPE_YFVE_INSIDE_AIRTEMP:I = 0x60000005

.field public static final SENSOR_TYPE_YFVE_INSIDE_PM25:I = 0x60000002

.field public static final SENSOR_TYPE_YFVE_INSIDE_PM25_STATE:I = 0x60000012

.field public static final SENSOR_TYPE_YFVE_LAT_ACC:I = 0x60000010

.field public static final SENSOR_TYPE_YFVE_LON_ACC:I = 0x6000000f

.field public static final SENSOR_TYPE_YFVE_OUTSIDE_PM25:I = 0x60000001

.field public static final SENSOR_TYPE_YFVE_OUTSIDE_TEMP:I = 0x60000003

.field public static final SENSOR_TYPE_YFVE_PM25_LEVEL_INDOOR:I = 0x60000014

.field public static final SENSOR_TYPE_YFVE_PM25_STATE_AMBIENT:I = 0x60000016

.field public static final SENSOR_TYPE_YFVE_SNOW_FLAKE_LIT:I = 0x60000004

.field public static final SENSOR_TYPE_YFVE_STEER_ANGLE:I = 0x6000000d

.field public static final SENSOR_TYPE_YFVE_TPMS_TIREWARNSENSOR_FL:I = 0x60000030

.field public static final SENSOR_TYPE_YFVE_TPMS_TIREWARNSENSOR_FR:I = 0x60000031

.field public static final SENSOR_TYPE_YFVE_TPMS_TIREWARNSENSOR_RL:I = 0x60000032

.field public static final SENSOR_TYPE_YFVE_TPMS_TIREWARNSENSOR_RR:I = 0x60000033

.field public static final SENSOR_TYPE_YFVE_VEHICLE_SPEED:I = 0x6000000b

.field public static final SENSOR_TYPE_YFVE_WHEEL_SPEED:I = 0x6000000c

.field public static final SENSOR_TYPE_YFVE_YAW_RATE:I = 0x6000000e

.field public static final SM_SENSOR_TYPE_EV_BATTERY_STATE:I = 0x6000002e

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_AVAIL_FRONT_LEFT:I = 0x60000040

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_AVAIL_FRONT_RIGHT:I = 0x60000041

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_AVAIL_REAR_LEFT:I = 0x60000042

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_AVAIL_REAR_RIGHT:I = 0x60000043

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_FRONT_LEFT:I = 0x60000017

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_FRONT_RIGHT:I = 0x60000018

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_REAR_LEFT:I = 0x60000019

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_REAR_RIGHT:I = 0x6000001a

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_STATUS_FRONT_LEFT:I = 0x6000004c

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_STATUS_FRONT_RIGHT:I = 0x6000004d

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_STATUS_REAR_LEFT:I = 0x6000004e

.field public static final SM_TPMS_YFVE_TIRE_PRESSURE_STATUS_REAR_RIGHT:I = 0x6000004f

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_AVAIL_FRONT_LEFT:I = 0x60000044

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_AVAIL_FRONT_RIGHT:I = 0x60000045

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_AVAIL_REAR_LEFT:I = 0x60000046

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_AVAIL_REAR_RIGHT:I = 0x60000047

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_FRONT_LEFT:I = 0x6000001b

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_FRONT_RIGHT:I = 0x6000001c

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_REAR_LEFT:I = 0x6000001d

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_REAR_RIGHT:I = 0x6000001e

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_STATUS_FRONT_LEFT:I = 0x60000048

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_STATUS_FRONT_RIGHT:I = 0x60000049

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_STATUS_REAR_LEFT:I = 0x6000004a

.field public static final SM_TPMS_YFVE_TIRE_TEMPERATURE_STATUS_REAR_RIGHT:I = 0x6000004b

.field public static final SM_TPMS_YFVE_TIRE_TPMS_SYS_STATES:I = 0x6000002b

.field public static final SM_TPMS_YFVE_TIRE_WARNING_FRONT_LEFT:I = 0x6000001f

.field public static final SM_TPMS_YFVE_TIRE_WARNING_FRONT_LEFT_QUICKLEAKING:I = 0x60000027

.field public static final SM_TPMS_YFVE_TIRE_WARNING_FRONT_LEFT_TEMPERATURE:I = 0x60000023

.field public static final SM_TPMS_YFVE_TIRE_WARNING_FRONT_RIGHT:I = 0x60000020

.field public static final SM_TPMS_YFVE_TIRE_WARNING_FRONT_RIGHT_QUICKLEAKING:I = 0x60000028

.field public static final SM_TPMS_YFVE_TIRE_WARNING_FRONT_RIGHT_TEMPERATURE:I = 0x60000024

.field public static final SM_TPMS_YFVE_TIRE_WARNING_REAR_LEFT:I = 0x60000021

.field public static final SM_TPMS_YFVE_TIRE_WARNING_REAR_LEFT_QUICKLEAKING:I = 0x60000029

.field public static final SM_TPMS_YFVE_TIRE_WARNING_REAR_LEFT_TEMPERATURE:I = 0x60000025

.field public static final SM_TPMS_YFVE_TIRE_WARNING_REAR_RIGHT:I = 0x60000022

.field public static final SM_TPMS_YFVE_TIRE_WARNING_REAR_RIGHT_QUICKLEAKING:I = 0x6000002a

.field public static final SM_TPMS_YFVE_TIRE_WARNING_REAR_RIGHT_TEMPERATURE:I = 0x60000026

.field private static final TAG:Ljava/lang/String; = "CarSensorManager"

.field private static final WHEEL_TICK_DISTANCE_BUNDLE_SIZE:I = 0x6


# instance fields
.field private final mActiveSensorListeners:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroid/car/hardware/CarSensorManager$CarSensorListeners;",
            ">;"
        }
    .end annotation
.end field

.field private mCarSensorEventListenerToService:Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;

.field private final mHandlerCallback:Lcom/android/car/internal/SingleMessageHandler;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/android/car/internal/SingleMessageHandler<",
            "Landroid/car/hardware/CarSensorEvent;",
            ">;"
        }
    .end annotation
.end field

.field private final mSensorConfigIds:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Landroid/car/hardware/ICarSensor;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/content/Context;Landroid/os/Handler;)V
    .locals 7
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "context"    # Landroid/content/Context;
    .param p4, "handler"    # Landroid/os/Handler;

    .line 597
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 536
    new-instance v0, Landroid/util/ArraySet;

    const/16 v1, 0x12

    new-array v1, v1, [Ljava/lang/Integer;

    .line 537
    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x0

    aput-object v3, v1, v4

    .line 538
    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, 0x1

    aput-object v5, v1, v6

    .line 539
    const/4 v5, 0x4

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v2

    .line 540
    const/4 v2, 0x5

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v3

    .line 541
    const/4 v3, 0x6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v5

    .line 542
    const/4 v5, 0x7

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v2

    .line 543
    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v1, v3

    .line 544
    const v3, 0x11600703

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v5

    .line 545
    const v3, 0x11400409

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v5, 0x8

    aput-object v3, v1, v5

    .line 546
    const v3, 0x11510306

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 547
    const v2, 0x1120040a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xa

    aput-object v2, v1, v3

    .line 548
    const v2, 0x1120040b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xb

    aput-object v2, v1, v3

    .line 549
    const/16 v2, 0x1b

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xc

    aput-object v2, v1, v3

    .line 550
    const/16 v2, 0x1c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xd

    aput-object v2, v1, v3

    .line 551
    const/16 v2, 0x1d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xe

    aput-object v2, v1, v3

    .line 552
    const/16 v2, 0x1e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0xf

    aput-object v2, v1, v3

    .line 553
    const/16 v2, 0x1f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x10

    aput-object v2, v1, v3

    .line 554
    const/16 v2, 0x20

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/16 v3, 0x11

    aput-object v2, v1, v3

    .line 536
    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Landroid/car/hardware/CarSensorManager;->mSensorConfigIds:Landroid/util/ArraySet;

    .line 590
    new-instance v0, Landroid/util/SparseArray;

    invoke-direct {v0}, Landroid/util/SparseArray;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    .line 598
    invoke-static {p2}, Landroid/car/hardware/ICarSensor$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/ICarSensor;

    move-result-object v0

    iput-object v0, p0, Landroid/car/hardware/CarSensorManager;->mService:Landroid/car/hardware/ICarSensor;

    .line 599
    new-instance v0, Landroid/car/hardware/CarSensorManager$1;

    invoke-virtual {p4}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, p0, v1, v4}, Landroid/car/hardware/CarSensorManager$1;-><init>(Landroid/car/hardware/CarSensorManager;Landroid/os/Looper;I)V

    iput-object v0, p0, Landroid/car/hardware/CarSensorManager;->mHandlerCallback:Lcom/android/car/internal/SingleMessageHandler;

    .line 612
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/CarSensorManager;)Landroid/util/SparseArray;
    .locals 1
    .param p0, "x0"    # Landroid/car/hardware/CarSensorManager;

    .line 61
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    return-object v0
.end method

.method static synthetic access$100(Landroid/car/hardware/CarSensorManager;Ljava/util/List;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/CarSensorManager;
    .param p1, "x1"    # Ljava/util/List;

    .line 61
    invoke-direct {p0, p1}, Landroid/car/hardware/CarSensorManager;->handleOnSensorChanged(Ljava/util/List;)V

    return-void
.end method

.method private assertSensorType(I)V
    .locals 3
    .param p1, "sensorType"    # I

    .line 848
    if-eqz p1, :cond_1

    const v0, 0x1120040b

    if-le p1, v0, :cond_0

    const/high16 v0, 0x60000000

    if-lt p1, v0, :cond_1

    const v0, 0x6fffffff

    if-gt p1, v0, :cond_1

    .line 853
    :cond_0
    return-void

    .line 851
    :cond_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "invalid sensor type "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private createWheelDistanceTickBundle(Ljava/util/List;)Landroid/os/Bundle;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)",
            "Landroid/os/Bundle;"
        }
    .end annotation

    .line 933
    .local p1, "configArray":Ljava/util/List;, "Ljava/util/List<Ljava/lang/Integer;>;"
    new-instance v0, Landroid/os/Bundle;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    .line 934
    .local v0, "b":Landroid/os/Bundle;
    nop

    .line 935
    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 934
    const-string v2, "android.car.wheelTickDistanceSupportedWheels"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 936
    nop

    .line 937
    const/4 v1, 0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 936
    const-string v2, "android.car.wheelTickDistanceFrontLeftUmPerTick"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 938
    nop

    .line 939
    const/4 v1, 0x2

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 938
    const-string v2, "android.car.wheelTickDistanceFrontRightUmPerTick"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 940
    nop

    .line 941
    const/4 v1, 0x3

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 940
    const-string v2, "android.car.wheelTickDistanceRearRightUmPerTick"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 942
    nop

    .line 943
    const/4 v1, 0x4

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 942
    const-string v2, "android.car.wheelTickDistanceRearLeftUmPerTick"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 944
    return-object v0
.end method

.method private doUnregisterListenerLocked(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;Ljava/lang/Integer;)V
    .locals 5
    .param p1, "listener"    # Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;
    .param p2, "sensor"    # Ljava/lang/Integer;

    .line 780
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/car/hardware/CarSensorManager$CarSensorListeners;

    .line 781
    .local v0, "listeners":Landroid/car/hardware/CarSensorManager$CarSensorListeners;
    if-eqz v0, :cond_2

    .line 782
    const/4 v1, 0x0

    .line 783
    .local v1, "needsServerUpdate":Z
    invoke-virtual {v0, p1}, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 784
    invoke-virtual {v0, p1}, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->remove(Ljava/lang/Object;)Z

    move-result v1

    .line 786
    :cond_0
    invoke-virtual {v0}, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 788
    :try_start_0
    iget-object v2, p0, Landroid/car/hardware/CarSensorManager;->mService:Landroid/car/hardware/ICarSensor;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    iget-object v4, p0, Landroid/car/hardware/CarSensorManager;->mCarSensorEventListenerToService:Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;

    invoke-interface {v2, v3, v4}, Landroid/car/hardware/ICarSensor;->unregisterSensorListener(ILandroid/car/hardware/ICarSensorEventListener;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 792
    goto :goto_0

    .line 790
    :catch_0
    move-exception v2

    .line 793
    :goto_0
    iget-object v2, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/util/SparseArray;->remove(I)V

    goto :goto_1

    .line 794
    :cond_1
    if-eqz v1, :cond_2

    .line 796
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v0}, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->getRate()I

    move-result v3

    invoke-direct {p0, v2, v3}, Landroid/car/hardware/CarSensorManager;->registerOrUpdateSensorListener(II)Z
    :try_end_1
    .catch Landroid/car/CarNotConnectedException; {:try_start_1 .. :try_end_1} :catch_1

    .line 799
    goto :goto_1

    .line 797
    :catch_1
    move-exception v2

    .line 802
    .end local v1    # "needsServerUpdate":Z
    :cond_2
    :goto_1
    return-void
.end method

.method private handleCarServiceRemoteExceptionAndThrow(Landroid/os/RemoteException;)V
    .locals 3
    .param p1, "e"    # Landroid/os/RemoteException;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 841
    const-string v0, "CAR.L.SENSOR"

    const/4 v1, 0x4

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 842
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "RemoteException from car service:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Landroid/os/RemoteException;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 844
    :cond_0
    new-instance v0, Landroid/car/CarNotConnectedException;

    invoke-direct {v0}, Landroid/car/CarNotConnectedException;-><init>()V

    throw v0
.end method

.method private handleOnSensorChanged(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/car/hardware/CarSensorEvent;",
            ">;)V"
        }
    .end annotation

    .line 856
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Landroid/car/hardware/CarSensorEvent;>;"
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mHandlerCallback:Lcom/android/car/internal/SingleMessageHandler;

    invoke-virtual {v0, p1}, Lcom/android/car/internal/SingleMessageHandler;->sendEvents(Ljava/util/List;)V

    .line 857
    return-void
.end method

.method public static isSensorSupported([II)Z
    .locals 4
    .param p0, "sensorList"    # [I
    .param p1, "sensorType"    # I

    .line 672
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget v3, p0, v2

    .line 673
    .local v3, "sensorSupported":I
    if-ne p1, v3, :cond_0

    .line 674
    const/4 v0, 0x1

    return v0

    .line 672
    .end local v3    # "sensorSupported":I
    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 677
    :cond_1
    return v1
.end method

.method private registerOrUpdateSensorListener(II)Z
    .locals 2
    .param p1, "sensor"    # I
    .param p2, "rate"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 807
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mService:Landroid/car/hardware/ICarSensor;

    iget-object v1, p0, Landroid/car/hardware/CarSensorManager;->mCarSensorEventListenerToService:Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;

    invoke-interface {v0, p1, p2, v1}, Landroid/car/hardware/ICarSensor;->registerOrUpdateSensorListener(IILandroid/car/hardware/ICarSensorEventListener;)Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v0, :cond_0

    .line 809
    const/4 v0, 0x0

    return v0

    .line 813
    :catch_0
    move-exception v0

    .line 814
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1

    .line 811
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_1
    move-exception v0

    .line 812
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Landroid/car/CarApiUtil;->checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V

    .line 815
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    :cond_0
    nop

    .line 816
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public getLatestSensorEvent(I)Landroid/car/hardware/CarSensorEvent;
    .locals 1
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 830
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mService:Landroid/car/hardware/ICarSensor;

    invoke-interface {v0, p1}, Landroid/car/hardware/ICarSensor;->getLatestSensorEvent(I)Landroid/car/hardware/CarSensorEvent;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 833
    :catch_0
    move-exception v0

    .line 834
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorManager;->handleCarServiceRemoteExceptionAndThrow(Landroid/os/RemoteException;)V

    goto :goto_0

    .line 831
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_1
    move-exception v0

    .line 832
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Landroid/car/CarApiUtil;->checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V

    .line 835
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    nop

    .line 836
    :goto_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSensorConfig(I)Landroid/car/hardware/CarSensorConfig;
    .locals 3
    .param p1, "type"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 916
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mService:Landroid/car/hardware/ICarSensor;

    invoke-interface {v0, p1}, Landroid/car/hardware/ICarSensor;->getSensorConfig(I)Landroid/car/hardware/CarSensorConfig;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 919
    :catch_0
    move-exception v0

    .line 920
    .local v0, "e":Landroid/os/RemoteException;
    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorManager;->handleCarServiceRemoteExceptionAndThrow(Landroid/os/RemoteException;)V

    goto :goto_0

    .line 917
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_1
    move-exception v0

    .line 918
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Landroid/car/CarApiUtil;->checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V

    .line 921
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    nop

    .line 922
    :goto_0
    new-instance v0, Landroid/car/hardware/CarSensorConfig;

    const/4 v1, 0x0

    sget-object v2, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    invoke-direct {v0, v1, v2}, Landroid/car/hardware/CarSensorConfig;-><init>(ILandroid/os/Bundle;)V

    return-object v0
.end method

.method public getSupportedSensors()[I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 630
    :try_start_0
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mService:Landroid/car/hardware/ICarSensor;

    invoke-interface {v0}, Landroid/car/hardware/ICarSensor;->getSupportedSensors()[I

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 633
    :catch_0
    move-exception v0

    .line 634
    .local v0, "e":Landroid/os/RemoteException;
    new-instance v1, Landroid/car/CarNotConnectedException;

    invoke-direct {v1, v0}, Landroid/car/CarNotConnectedException;-><init>(Ljava/lang/Exception;)V

    throw v1

    .line 631
    .end local v0    # "e":Landroid/os/RemoteException;
    :catch_1
    move-exception v0

    .line 632
    .local v0, "e":Ljava/lang/IllegalStateException;
    invoke-static {v0}, Landroid/car/CarApiUtil;->checkCarNotConnectedExceptionFromCarService(Ljava/lang/IllegalStateException;)V

    .line 635
    .end local v0    # "e":Ljava/lang/IllegalStateException;
    nop

    .line 636
    const/4 v0, 0x0

    new-array v0, v0, [I

    return-object v0
.end method

.method public isSensorSupported(I)Z
    .locals 5
    .param p1, "sensorType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 655
    invoke-virtual {p0}, Landroid/car/hardware/CarSensorManager;->getSupportedSensors()[I

    move-result-object v0

    .line 656
    .local v0, "sensors":[I
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    .line 657
    .local v4, "sensorSupported":I
    if-ne p1, v4, :cond_0

    .line 658
    const/4 v1, 0x1

    return v1

    .line 656
    .end local v4    # "sensorSupported":I
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 661
    :cond_1
    return v2
.end method

.method public onCarDisconnected()V
    .locals 2

    .line 617
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    monitor-enter v0

    .line 618
    :try_start_0
    iget-object v1, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clear()V

    .line 619
    const/4 v1, 0x0

    iput-object v1, p0, Landroid/car/hardware/CarSensorManager;->mCarSensorEventListenerToService:Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;

    .line 620
    monitor-exit v0

    .line 621
    return-void

    .line 620
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public registerListener(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;II)Z
    .locals 5
    .param p1, "listener"    # Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;
    .param p2, "sensorType"    # I
    .param p3, "rate"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;,
            Ljava/lang/IllegalArgumentException;
        }
    .end annotation

    .line 724
    const/4 v0, 0x1

    if-eqz p3, :cond_1

    const/4 v1, 0x3

    if-eq p3, v1, :cond_1

    const/4 v1, 0x2

    if-eq p3, v1, :cond_1

    if-eq p3, v0, :cond_1

    const/4 v1, 0x4

    if-eq p3, v1, :cond_1

    const/4 v1, 0x5

    if-ne p3, v1, :cond_0

    goto :goto_0

    .line 727
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "wrong rate "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 729
    :cond_1
    :goto_0
    iget-object v1, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    monitor-enter v1

    .line 730
    :try_start_0
    iget-object v2, p0, Landroid/car/hardware/CarSensorManager;->mCarSensorEventListenerToService:Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;

    if-nez v2, :cond_2

    .line 731
    new-instance v2, Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;

    invoke-direct {v2, p0}, Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;-><init>(Landroid/car/hardware/CarSensorManager;)V

    iput-object v2, p0, Landroid/car/hardware/CarSensorManager;->mCarSensorEventListenerToService:Landroid/car/hardware/CarSensorManager$CarSensorEventListenerToService;

    .line 733
    :cond_2
    const/4 v2, 0x0

    .line 735
    .local v2, "needsServerUpdate":Z
    iget-object v3, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    invoke-virtual {v3, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/hardware/CarSensorManager$CarSensorListeners;

    .line 736
    .local v3, "listeners":Landroid/car/hardware/CarSensorManager$CarSensorListeners;
    if-nez v3, :cond_3

    .line 737
    new-instance v4, Landroid/car/hardware/CarSensorManager$CarSensorListeners;

    invoke-direct {v4, p0, p3}, Landroid/car/hardware/CarSensorManager$CarSensorListeners;-><init>(Landroid/car/hardware/CarSensorManager;I)V

    move-object v3, v4

    .line 738
    iget-object v4, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    invoke-virtual {v4, p2, v3}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 739
    const/4 v2, 0x1

    .line 741
    :cond_3
    invoke-virtual {v3, p1, p3}, Landroid/car/hardware/CarSensorManager$CarSensorListeners;->addAndUpdateRate(Ljava/lang/Object;I)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 742
    const/4 v2, 0x1

    .line 744
    :cond_4
    if-eqz v2, :cond_5

    .line 745
    invoke-direct {p0, p2, p3}, Landroid/car/hardware/CarSensorManager;->registerOrUpdateSensorListener(II)Z

    move-result v4

    if-nez v4, :cond_5

    .line 746
    const/4 v0, 0x0

    monitor-exit v1

    return v0

    .line 749
    .end local v2    # "needsServerUpdate":Z
    .end local v3    # "listeners":Landroid/car/hardware/CarSensorManager$CarSensorListeners;
    :cond_5
    monitor-exit v1

    .line 750
    return v0

    .line 749
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public unregisterListener(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;)V
    .locals 3
    .param p1, "listener"    # Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;

    .line 760
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    monitor-enter v0

    .line 761
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    :try_start_0
    iget-object v2, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 762
    iget-object v2, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Landroid/car/hardware/CarSensorManager;->doUnregisterListenerLocked(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;Ljava/lang/Integer;)V

    .line 761
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 764
    .end local v1    # "i":I
    :cond_0
    monitor-exit v0

    .line 765
    return-void

    .line 764
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public unregisterListener(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;I)V
    .locals 2
    .param p1, "listener"    # Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;
    .param p2, "sensorType"    # I

    .line 774
    iget-object v0, p0, Landroid/car/hardware/CarSensorManager;->mActiveSensorListeners:Landroid/util/SparseArray;

    monitor-enter v0

    .line 775
    :try_start_0
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-direct {p0, p1, v1}, Landroid/car/hardware/CarSensorManager;->doUnregisterListenerLocked(Landroid/car/hardware/CarSensorManager$OnSensorChangedListener;Ljava/lang/Integer;)V

    .line 776
    monitor-exit v0

    .line 777
    return-void

    .line 776
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
