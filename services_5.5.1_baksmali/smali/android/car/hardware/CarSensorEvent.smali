.class public Landroid/car/hardware/CarSensorEvent;
.super Ljava/lang/Object;
.source "CarSensorEvent.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;,
        Landroid/car/hardware/CarSensorEvent$CarInPM25State;,
        Landroid/car/hardware/CarSensorEvent$CarGearSts;,
        Landroid/car/hardware/CarSensorEvent$CarLatAcc;,
        Landroid/car/hardware/CarSensorEvent$CarLonAcc;,
        Landroid/car/hardware/CarSensorEvent$CarYawRate;,
        Landroid/car/hardware/CarSensorEvent$CarSteerAngle;,
        Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;,
        Landroid/car/hardware/CarSensorEvent$CarVehicleSpeed;,
        Landroid/car/hardware/CarSensorEvent$CarFuelRed;,
        Landroid/car/hardware/CarSensorEvent$CarEnduranceMileage;,
        Landroid/car/hardware/CarSensorEvent$CarFuelLevel;,
        Landroid/car/hardware/CarSensorEvent$CarIgnitionState;,
        Landroid/car/hardware/CarSensorEvent$CarIndoorCO2;,
        Landroid/car/hardware/CarSensorEvent$CarSnowFlakeLit;,
        Landroid/car/hardware/CarSensorEvent$CarInsideTempData;,
        Landroid/car/hardware/CarSensorEvent$CarOutTempData;,
        Landroid/car/hardware/CarSensorEvent$CarInPM25Data;,
        Landroid/car/hardware/CarSensorEvent$CarOutPM25Data;,
        Landroid/car/hardware/CarSensorEvent$CarEngineOilLevelData;,
        Landroid/car/hardware/CarSensorEvent$CarEvBatteryChargeRateData;,
        Landroid/car/hardware/CarSensorEvent$CarEvChargePortConnectedData;,
        Landroid/car/hardware/CarSensorEvent$CarEvChargePortOpenData;,
        Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;,
        Landroid/car/hardware/CarSensorEvent$CarFuelDoorOpenData;,
        Landroid/car/hardware/CarSensorEvent$CarTractionControlActiveData;,
        Landroid/car/hardware/CarSensorEvent$CarAbsActiveData;,
        Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;,
        Landroid/car/hardware/CarSensorEvent$DrivingStatusData;,
        Landroid/car/hardware/CarSensorEvent$CarSpeedData;,
        Landroid/car/hardware/CarSensorEvent$RpmData;,
        Landroid/car/hardware/CarSensorEvent$OdometerData;,
        Landroid/car/hardware/CarSensorEvent$FuelLevelData;,
        Landroid/car/hardware/CarSensorEvent$ParkingBrakeData;,
        Landroid/car/hardware/CarSensorEvent$GearData;,
        Landroid/car/hardware/CarSensorEvent$NightData;,
        Landroid/car/hardware/CarSensorEvent$IgnitionStateData;,
        Landroid/car/hardware/CarSensorEvent$EnvironmentData;
    }
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/hardware/CarSensorEvent;",
            ">;"
        }
    .end annotation
.end field

.field public static final DRIVE_STATUS_FULLY_RESTRICTED:I = 0x1f

.field public static final DRIVE_STATUS_LIMIT_MESSAGE_LEN:I = 0x10

.field public static final DRIVE_STATUS_NO_CONFIG:I = 0x8

.field public static final DRIVE_STATUS_NO_KEYBOARD_INPUT:I = 0x2

.field public static final DRIVE_STATUS_NO_VIDEO:I = 0x1

.field public static final DRIVE_STATUS_NO_VOICE_INPUT:I = 0x4

.field public static final DRIVE_STATUS_UNRESTRICTED:I = 0x0

.field public static final GEAR_DRIVE:I = 0x64

.field public static final GEAR_EIGHTH:I = 0x8

.field public static final GEAR_FIFTH:I = 0x5

.field public static final GEAR_FIRST:I = 0x1

.field public static final GEAR_FOURTH:I = 0x4

.field public static final GEAR_NEUTRAL:I = 0x0

.field public static final GEAR_NINTH:I = 0x9

.field public static final GEAR_PARK:I = 0x65

.field public static final GEAR_REVERSE:I = 0x66

.field public static final GEAR_SECOND:I = 0x2

.field public static final GEAR_SEVENTH:I = 0x7

.field public static final GEAR_SIXTH:I = 0x6

.field public static final GEAR_TENTH:I = 0xa

.field public static final GEAR_THIRD:I = 0x3

.field public static final IGNITION_STATE_ACC:I = 0x3

.field public static final IGNITION_STATE_LOCK:I = 0x1

.field public static final IGNITION_STATE_OFF:I = 0x2

.field public static final IGNITION_STATE_ON:I = 0x4

.field public static final IGNITION_STATE_START:I = 0x5

.field public static final IGNITION_STATE_UNDEFINED:I = 0x0

.field public static final INDEX_ENVIRONMENT_PRESSURE:I = 0x1

.field public static final INDEX_ENVIRONMENT_TEMPERATURE:I = 0x0

.field public static final INDEX_FUEL_LEVEL_IN_DISTANCE:I = 0x1

.field public static final INDEX_FUEL_LEVEL_IN_PERCENTILE:I = 0x0

.field public static final INDEX_FUEL_LOW_WARNING:I = 0x0

.field public static final INDEX_WHEEL_DISTANCE_FRONT_LEFT:I = 0x1

.field public static final INDEX_WHEEL_DISTANCE_FRONT_RIGHT:I = 0x2

.field public static final INDEX_WHEEL_DISTANCE_REAR_LEFT:I = 0x4

.field public static final INDEX_WHEEL_DISTANCE_REAR_RIGHT:I = 0x3

.field public static final INDEX_WHEEL_DISTANCE_RESET_COUNT:I = 0x0

.field public static final INDEX_WHEEL_SPEED_FRONT_LEFT:I = 0x0

.field public static final INDEX_WHEEL_SPEED_FRONT_RIGHT:I = 0x1

.field public static final INDEX_WHEEL_SPEED_REAR_LEFT:I = 0x3

.field public static final INDEX_WHEEL_SPEED_REAR_RIGHT:I = 0x2

.field private static final MILLI_IN_NANOS:J = 0xf4240L


# instance fields
.field public availability:I

.field public final floatValues:[F

.field public final intValues:[I

.field public final longValues:[J

.field public sensorType:I

.field public timestamp:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 222
    new-instance v0, Landroid/car/hardware/CarSensorEvent$1;

    invoke-direct {v0}, Landroid/car/hardware/CarSensorEvent$1;-><init>()V

    sput-object v0, Landroid/car/hardware/CarSensorEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method public constructor <init>(IJIII)V
    .locals 1
    .param p1, "sensorType"    # I
    .param p2, "timestamp"    # J
    .param p4, "floatValueSize"    # I
    .param p5, "intValueSize"    # I
    .param p6, "longValueSize"    # I

    .line 235
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 236
    iput p1, p0, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    .line 237
    iput-wide p2, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    .line 238
    new-array v0, p4, [F

    iput-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    .line 239
    new-array v0, p5, [I

    iput-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    .line 240
    new-array v0, p6, [J

    iput-object v0, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    .line 241
    return-void
.end method

.method constructor <init>(IJ[F[I[J)V
    .locals 0
    .param p1, "sensorType"    # I
    .param p2, "timestamp"    # J
    .param p4, "floatValues"    # [F
    .param p5, "intValues"    # [I
    .param p6, "longValues"    # [J

    .line 245
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 246
    iput p1, p0, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    .line 247
    iput-wide p2, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    .line 248
    iput-object p4, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    .line 249
    iput-object p5, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    .line 250
    iput-object p6, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    .line 251
    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 2
    .param p1, "in"    # Landroid/os/Parcel;

    .line 186
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 187
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    .line 188
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    .line 189
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 190
    .local v0, "len":I
    new-array v1, v0, [F

    iput-object v1, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    .line 191
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readFloatArray([F)V

    .line 192
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 193
    new-array v1, v0, [I

    iput-object v1, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    .line 194
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readIntArray([I)V

    .line 196
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 197
    new-array v1, v0, [J

    iput-object v1, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    .line 198
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readLongArray([J)V

    .line 200
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v1

    iput v1, p0, Landroid/car/hardware/CarSensorEvent;->availability:I

    .line 201
    return-void
.end method

.method private checkType(I)V
    .locals 4
    .param p1, "type"    # I

    .line 254
    iget v0, p0, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    if-ne v0, p1, :cond_0

    .line 255
    return-void

    .line 257
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    .line 258
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget v3, p0, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v1, v2

    .line 257
    const-string v2, "Invalid sensor type: expected %d, got %d"

    invoke-static {v2, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public describeContents()I
    .locals 1

    .line 205
    const/4 v0, 0x0

    return v0
.end method

.method public getCarAbsActiveData(Landroid/car/hardware/CarSensorEvent$CarAbsActiveData;)Landroid/car/hardware/CarSensorEvent$CarAbsActiveData;
    .locals 3
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarAbsActiveData;

    .line 621
    const v0, 0x1120040a

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 622
    if-nez p1, :cond_0

    .line 623
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarAbsActiveData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarAbsActiveData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 625
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarAbsActiveData;->timestamp:J

    .line 626
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p1, Landroid/car/hardware/CarSensorEvent$CarAbsActiveData;->absIsActive:Z

    .line 627
    return-object p1
.end method

.method public getCarEnduranceMileage(Landroid/car/hardware/CarSensorEvent$CarEnduranceMileage;)Landroid/car/hardware/CarSensorEvent$CarEnduranceMileage;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarEnduranceMileage;

    .line 1091
    const v0, 0x60000009

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1092
    if-nez p1, :cond_0

    .line 1093
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarEnduranceMileage;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarEnduranceMileage;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1095
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarEnduranceMileage;->timestamp:J

    .line 1096
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarEnduranceMileage;->mileage:I

    .line 1097
    return-object p1
.end method

.method public getCarEngineOilLevelData(Landroid/car/hardware/CarSensorEvent$CarEngineOilLevelData;)Landroid/car/hardware/CarSensorEvent$CarEngineOilLevelData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarEngineOilLevelData;

    .line 837
    const/16 v0, 0x20

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 838
    if-nez p1, :cond_0

    .line 839
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarEngineOilLevelData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarEngineOilLevelData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 841
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarEngineOilLevelData;->timestamp:J

    .line 842
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarEngineOilLevelData;->engineOilLevel:I

    .line 843
    return-object p1
.end method

.method public getCarEvBatteryChargeRateData(Landroid/car/hardware/CarSensorEvent$CarEvBatteryChargeRateData;)Landroid/car/hardware/CarSensorEvent$CarEvBatteryChargeRateData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarEvBatteryChargeRateData;

    .line 809
    const/16 v0, 0x1f

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 810
    if-nez p1, :cond_0

    .line 811
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarEvBatteryChargeRateData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarEvBatteryChargeRateData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 813
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarEvBatteryChargeRateData;->timestamp:J

    .line 814
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarEvBatteryChargeRateData;->evChargeRate:F

    .line 815
    return-object p1
.end method

.method public getCarEvBatteryLevelData(Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;)Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;
    .locals 5
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;

    .line 710
    const/16 v0, 0x1c

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 711
    if-nez p1, :cond_0

    .line 712
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 714
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;->timestamp:J

    .line 715
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/high16 v1, -0x40800000    # -1.0f

    if-nez v0, :cond_1

    .line 716
    iput v1, p1, Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;->evBatteryLevel:F

    goto :goto_0

    .line 718
    :cond_1
    const/4 v2, 0x0

    aget v3, v0, v2

    const/4 v4, 0x0

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2

    .line 719
    iput v1, p1, Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;->evBatteryLevel:F

    goto :goto_0

    .line 721
    :cond_2
    aget v0, v0, v2

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarEvBatteryLevelData;->evBatteryLevel:F

    .line 724
    :goto_0
    return-object p1
.end method

.method public getCarEvChargePortConnectedData(Landroid/car/hardware/CarSensorEvent$CarEvChargePortConnectedData;)Landroid/car/hardware/CarSensorEvent$CarEvChargePortConnectedData;
    .locals 3
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarEvChargePortConnectedData;

    .line 777
    const/16 v0, 0x1e

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 778
    if-nez p1, :cond_0

    .line 779
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarEvChargePortConnectedData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarEvChargePortConnectedData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 781
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarEvChargePortConnectedData;->timestamp:J

    .line 782
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p1, Landroid/car/hardware/CarSensorEvent$CarEvChargePortConnectedData;->evChargePortIsConnected:Z

    .line 783
    return-object p1
.end method

.method public getCarEvChargePortOpenData(Landroid/car/hardware/CarSensorEvent$CarEvChargePortOpenData;)Landroid/car/hardware/CarSensorEvent$CarEvChargePortOpenData;
    .locals 3
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarEvChargePortOpenData;

    .line 747
    const/16 v0, 0x1d

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 748
    if-nez p1, :cond_0

    .line 749
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarEvChargePortOpenData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarEvChargePortOpenData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 751
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarEvChargePortOpenData;->timestamp:J

    .line 752
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p1, Landroid/car/hardware/CarSensorEvent$CarEvChargePortOpenData;->evChargePortIsOpen:Z

    .line 753
    return-object p1
.end method

.method public getCarFuelDoorOpenData(Landroid/car/hardware/CarSensorEvent$CarFuelDoorOpenData;)Landroid/car/hardware/CarSensorEvent$CarFuelDoorOpenData;
    .locals 3
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarFuelDoorOpenData;

    .line 680
    const/16 v0, 0x1b

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 681
    if-nez p1, :cond_0

    .line 682
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarFuelDoorOpenData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarFuelDoorOpenData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 684
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarFuelDoorOpenData;->timestamp:J

    .line 685
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p1, Landroid/car/hardware/CarSensorEvent$CarFuelDoorOpenData;->fuelDoorIsOpen:Z

    .line 686
    return-object p1
.end method

.method public getCarFuelLevel(Landroid/car/hardware/CarSensorEvent$CarFuelLevel;)Landroid/car/hardware/CarSensorEvent$CarFuelLevel;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarFuelLevel;

    .line 1063
    const v0, 0x60000008

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1064
    if-nez p1, :cond_0

    .line 1065
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarFuelLevel;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarFuelLevel;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1067
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarFuelLevel;->timestamp:J

    .line 1068
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarFuelLevel;->level:I

    .line 1069
    return-object p1
.end method

.method public getCarFuelRed(Landroid/car/hardware/CarSensorEvent$CarFuelRed;)Landroid/car/hardware/CarSensorEvent$CarFuelRed;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarFuelRed;

    .line 1119
    const v0, 0x6000000a

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1120
    if-nez p1, :cond_0

    .line 1121
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarFuelRed;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarFuelRed;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1123
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarFuelRed;->timestamp:J

    .line 1124
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarFuelRed;->fuel:I

    .line 1125
    return-object p1
.end method

.method public getCarGearSts(Landroid/car/hardware/CarSensorEvent$CarGearSts;)Landroid/car/hardware/CarSensorEvent$CarGearSts;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarGearSts;

    .line 1309
    const v0, 0x60000011

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1310
    if-nez p1, :cond_0

    .line 1311
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarGearSts;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarGearSts;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1313
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarGearSts;->timestamp:J

    .line 1314
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarGearSts;->gear:I

    .line 1315
    return-object p1
.end method

.method public getCarIgnitionState(Landroid/car/hardware/CarSensorEvent$CarIgnitionState;)Landroid/car/hardware/CarSensorEvent$CarIgnitionState;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarIgnitionState;

    .line 1035
    const v0, 0x60000007

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1036
    if-nez p1, :cond_0

    .line 1037
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarIgnitionState;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarIgnitionState;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1039
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarIgnitionState;->timestamp:J

    .line 1040
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarIgnitionState;->ignition:I

    .line 1041
    return-object p1
.end method

.method public getCarInAqiLevel(Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;)Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;

    .line 1364
    const v0, 0x60000013

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1365
    if-nez p1, :cond_0

    .line 1366
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1368
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;->timestamp:J

    .line 1369
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;->level:I

    .line 1370
    iget v0, p0, Landroid/car/hardware/CarSensorEvent;->availability:I

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarInAqiLevel;->availability:I

    .line 1371
    return-object p1
.end method

.method public getCarInPM25Data(Landroid/car/hardware/CarSensorEvent$CarInPM25Data;)Landroid/car/hardware/CarSensorEvent$CarInPM25Data;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarInPM25Data;

    .line 892
    const v0, 0x60000002

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 893
    if-nez p1, :cond_0

    .line 894
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarInPM25Data;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarInPM25Data;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 896
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarInPM25Data;->timestamp:J

    .line 897
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarInPM25Data;->pm25:I

    .line 898
    iget v0, p0, Landroid/car/hardware/CarSensorEvent;->availability:I

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarInPM25Data;->availability:I

    .line 899
    return-object p1
.end method

.method public getCarInPM25State(Landroid/car/hardware/CarSensorEvent$CarInPM25State;)Landroid/car/hardware/CarSensorEvent$CarInPM25State;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarInPM25State;

    .line 1336
    const v0, 0x60000012

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1337
    if-nez p1, :cond_0

    .line 1338
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarInPM25State;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarInPM25State;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1340
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarInPM25State;->timestamp:J

    .line 1341
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarInPM25State;->state:I

    .line 1342
    return-object p1
.end method

.method public getCarIndoorCO2(Landroid/car/hardware/CarSensorEvent$CarIndoorCO2;)Landroid/car/hardware/CarSensorEvent$CarIndoorCO2;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarIndoorCO2;

    .line 1007
    const v0, 0x60000006

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1008
    if-nez p1, :cond_0

    .line 1009
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarIndoorCO2;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarIndoorCO2;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1011
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarIndoorCO2;->timestamp:J

    .line 1012
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarIndoorCO2;->CO2:I

    .line 1013
    return-object p1
.end method

.method public getCarInsideTempData(Landroid/car/hardware/CarSensorEvent$CarInsideTempData;)Landroid/car/hardware/CarSensorEvent$CarInsideTempData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarInsideTempData;

    .line 951
    const v0, 0x60000005

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 952
    if-nez p1, :cond_0

    .line 953
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarInsideTempData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarInsideTempData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 955
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarInsideTempData;->timestamp:J

    .line 956
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarInsideTempData;->temp:F

    .line 957
    return-object p1
.end method

.method public getCarLatAcc(Landroid/car/hardware/CarSensorEvent$CarLatAcc;)Landroid/car/hardware/CarSensorEvent$CarLatAcc;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarLatAcc;

    .line 1283
    const v0, 0x60000010

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1284
    if-nez p1, :cond_0

    .line 1285
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarLatAcc;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarLatAcc;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1287
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarLatAcc;->timestamp:J

    .line 1288
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarLatAcc;->acc:I

    .line 1289
    return-object p1
.end method

.method public getCarLonAcc(Landroid/car/hardware/CarSensorEvent$CarLonAcc;)Landroid/car/hardware/CarSensorEvent$CarLonAcc;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarLonAcc;

    .line 1257
    const v0, 0x6000000f

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1258
    if-nez p1, :cond_0

    .line 1259
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarLonAcc;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarLonAcc;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1261
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarLonAcc;->timestamp:J

    .line 1262
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarLonAcc;->acc:I

    .line 1263
    return-object p1
.end method

.method public getCarOutPM25Data(Landroid/car/hardware/CarSensorEvent$CarOutPM25Data;)Landroid/car/hardware/CarSensorEvent$CarOutPM25Data;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarOutPM25Data;

    .line 865
    const v0, 0x60000001

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 866
    if-nez p1, :cond_0

    .line 867
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarOutPM25Data;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarOutPM25Data;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 869
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarOutPM25Data;->timestamp:J

    .line 870
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarOutPM25Data;->pm25:I

    .line 871
    return-object p1
.end method

.method public getCarOutTempData(Landroid/car/hardware/CarSensorEvent$CarOutTempData;)Landroid/car/hardware/CarSensorEvent$CarOutTempData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarOutTempData;

    .line 922
    const v0, 0x60000003

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 923
    if-nez p1, :cond_0

    .line 924
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarOutTempData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarOutTempData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 926
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarOutTempData;->timestamp:J

    .line 927
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarOutTempData;->temp:F

    .line 928
    iget v0, p0, Landroid/car/hardware/CarSensorEvent;->availability:I

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarOutTempData;->availability:I

    .line 929
    return-object p1
.end method

.method public getCarSnowFlakeLit(Landroid/car/hardware/CarSensorEvent$CarSnowFlakeLit;)Landroid/car/hardware/CarSensorEvent$CarSnowFlakeLit;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarSnowFlakeLit;

    .line 979
    const v0, 0x60000004

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 980
    if-nez p1, :cond_0

    .line 981
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarSnowFlakeLit;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarSnowFlakeLit;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 983
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarSnowFlakeLit;->timestamp:J

    .line 984
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarSnowFlakeLit;->snowFlakeLit:I

    .line 985
    return-object p1
.end method

.method public getCarSpeedData(Landroid/car/hardware/CarSensorEvent$CarSpeedData;)Landroid/car/hardware/CarSensorEvent$CarSpeedData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarSpeedData;

    .line 530
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 531
    if-nez p1, :cond_0

    .line 532
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarSpeedData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarSpeedData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 534
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarSpeedData;->timestamp:J

    .line 535
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarSpeedData;->carSpeed:F

    .line 536
    return-object p1
.end method

.method public getCarSteerAngle(Landroid/car/hardware/CarSensorEvent$CarSteerAngle;)Landroid/car/hardware/CarSensorEvent$CarSteerAngle;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarSteerAngle;

    .line 1205
    const v0, 0x6000000d

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1206
    if-nez p1, :cond_0

    .line 1207
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarSteerAngle;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarSteerAngle;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1209
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarSteerAngle;->timestamp:J

    .line 1210
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarSteerAngle;->angle:I

    .line 1211
    return-object p1
.end method

.method public getCarTractionControlActiveData(Landroid/car/hardware/CarSensorEvent$CarTractionControlActiveData;)Landroid/car/hardware/CarSensorEvent$CarTractionControlActiveData;
    .locals 3
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarTractionControlActiveData;

    .line 651
    const v0, 0x1120040b

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 652
    if-nez p1, :cond_0

    .line 653
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarTractionControlActiveData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarTractionControlActiveData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 655
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarTractionControlActiveData;->timestamp:J

    .line 656
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p1, Landroid/car/hardware/CarSensorEvent$CarTractionControlActiveData;->tractionControlIsActive:Z

    .line 657
    return-object p1
.end method

.method public getCarVehicleSpeed(Landroid/car/hardware/CarSensorEvent$CarVehicleSpeed;)Landroid/car/hardware/CarSensorEvent$CarVehicleSpeed;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarVehicleSpeed;

    .line 1147
    const v0, 0x6000000b

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1148
    if-nez p1, :cond_0

    .line 1149
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarVehicleSpeed;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarVehicleSpeed;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1151
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarVehicleSpeed;->timestamp:J

    .line 1152
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarVehicleSpeed;->speed:I

    .line 1153
    return-object p1
.end method

.method public getCarWheelSpeed(Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;)Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;

    .line 1176
    const v0, 0x6000000c

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1177
    if-nez p1, :cond_0

    .line 1178
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1180
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;->timestamp:J

    .line 1181
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;->frontLeftWheelSpeed:I

    .line 1182
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;->frontRightWheelSpeed:I

    .line 1183
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x2

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;->rearRightWheelSpeed:I

    .line 1184
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x3

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelSpeed;->rearLeftWheelSpeed:I

    .line 1185
    return-object p1
.end method

.method public getCarWheelTickDistanceData(Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;)Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;

    .line 589
    const v0, 0x11510306

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 590
    if-nez p1, :cond_0

    .line 591
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 593
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->timestamp:J

    .line 594
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    const/4 v1, 0x0

    aget-wide v0, v0, v1

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->sensorResetCount:J

    .line 595
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    const/4 v1, 0x1

    aget-wide v0, v0, v1

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->frontLeftWheelDistanceMm:J

    .line 596
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    const/4 v1, 0x2

    aget-wide v0, v0, v1

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->frontRightWheelDistanceMm:J

    .line 597
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    const/4 v1, 0x3

    aget-wide v0, v0, v1

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->rearRightWheelDistanceMm:J

    .line 598
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    const/4 v1, 0x4

    aget-wide v0, v0, v1

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarWheelTickDistanceData;->rearLeftWheelDistanceMm:J

    .line 599
    return-object p1
.end method

.method public getCarYawRate(Landroid/car/hardware/CarSensorEvent$CarYawRate;)Landroid/car/hardware/CarSensorEvent$CarYawRate;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$CarYawRate;

    .line 1231
    const v0, 0x6000000e

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 1232
    if-nez p1, :cond_0

    .line 1233
    new-instance v0, Landroid/car/hardware/CarSensorEvent$CarYawRate;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$CarYawRate;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 1235
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$CarYawRate;->timestamp:J

    .line 1236
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$CarYawRate;->rate:I

    .line 1237
    return-object p1
.end method

.method public getDrivingStatusData(Landroid/car/hardware/CarSensorEvent$DrivingStatusData;)Landroid/car/hardware/CarSensorEvent$DrivingStatusData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$DrivingStatusData;

    .line 558
    const/16 v0, 0xb

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 559
    if-nez p1, :cond_0

    .line 560
    new-instance v0, Landroid/car/hardware/CarSensorEvent$DrivingStatusData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$DrivingStatusData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 562
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$DrivingStatusData;->status:I

    .line 563
    return-object p1
.end method

.method public getEnvironmentData(Landroid/car/hardware/CarSensorEvent$EnvironmentData;)Landroid/car/hardware/CarSensorEvent$EnvironmentData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$EnvironmentData;

    .line 285
    const/16 v0, 0xc

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 286
    if-nez p1, :cond_0

    .line 287
    new-instance v0, Landroid/car/hardware/CarSensorEvent$EnvironmentData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$EnvironmentData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 289
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$EnvironmentData;->timestamp:J

    .line 290
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$EnvironmentData;->temperature:F

    .line 291
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x1

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$EnvironmentData;->pressure:F

    .line 292
    return-object p1
.end method

.method public getFuelLevelData(Landroid/car/hardware/CarSensorEvent$FuelLevelData;)Landroid/car/hardware/CarSensorEvent$FuelLevelData;
    .locals 7
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$FuelLevelData;

    .line 431
    const/4 v0, 0x5

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 432
    if-nez p1, :cond_0

    .line 433
    new-instance v0, Landroid/car/hardware/CarSensorEvent$FuelLevelData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$FuelLevelData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 435
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$FuelLevelData;->timestamp:J

    .line 436
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/high16 v1, -0x40800000    # -1.0f

    const/4 v2, -0x1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v0, :cond_1

    .line 437
    iput v2, p1, Landroid/car/hardware/CarSensorEvent$FuelLevelData;->level:I

    .line 438
    iput v1, p1, Landroid/car/hardware/CarSensorEvent$FuelLevelData;->range:F

    goto :goto_1

    .line 440
    :cond_1
    aget v5, v0, v4

    const/4 v6, 0x0

    cmpg-float v5, v5, v6

    if-gez v5, :cond_2

    .line 441
    iput v2, p1, Landroid/car/hardware/CarSensorEvent$FuelLevelData;->level:I

    goto :goto_0

    .line 443
    :cond_2
    aget v0, v0, v4

    float-to-int v0, v0

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$FuelLevelData;->level:I

    .line 445
    :goto_0
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    aget v2, v0, v3

    cmpg-float v2, v2, v6

    if-gez v2, :cond_3

    .line 446
    iput v1, p1, Landroid/car/hardware/CarSensorEvent$FuelLevelData;->range:F

    goto :goto_1

    .line 448
    :cond_3
    aget v0, v0, v3

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$FuelLevelData;->range:F

    .line 451
    :goto_1
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    aget v0, v0, v4

    if-ne v0, v3, :cond_4

    goto :goto_2

    :cond_4
    move v3, v4

    :goto_2
    iput-boolean v3, p1, Landroid/car/hardware/CarSensorEvent$FuelLevelData;->lowFuelWarning:Z

    .line 452
    return-object p1
.end method

.method public getGearData(Landroid/car/hardware/CarSensorEvent$GearData;)Landroid/car/hardware/CarSensorEvent$GearData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$GearData;

    .line 370
    const/4 v0, 0x7

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 371
    if-nez p1, :cond_0

    .line 372
    new-instance v0, Landroid/car/hardware/CarSensorEvent$GearData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$GearData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 374
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$GearData;->timestamp:J

    .line 375
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$GearData;->gear:I

    .line 376
    return-object p1
.end method

.method public getIgnitionStateData(Landroid/car/hardware/CarSensorEvent$IgnitionStateData;)Landroid/car/hardware/CarSensorEvent$IgnitionStateData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$IgnitionStateData;

    .line 314
    const v0, 0x11400409

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 315
    if-nez p1, :cond_0

    .line 316
    new-instance v0, Landroid/car/hardware/CarSensorEvent$IgnitionStateData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$IgnitionStateData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 318
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$IgnitionStateData;->timestamp:J

    .line 319
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$IgnitionStateData;->ignitionState:I

    .line 320
    return-object p1
.end method

.method public getNightData(Landroid/car/hardware/CarSensorEvent$NightData;)Landroid/car/hardware/CarSensorEvent$NightData;
    .locals 3
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$NightData;

    .line 342
    const/16 v0, 0x9

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 343
    if-nez p1, :cond_0

    .line 344
    new-instance v0, Landroid/car/hardware/CarSensorEvent$NightData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$NightData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 346
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$NightData;->timestamp:J

    .line 347
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p1, Landroid/car/hardware/CarSensorEvent$NightData;->isNightMode:Z

    .line 348
    return-object p1
.end method

.method public getOdometerData(Landroid/car/hardware/CarSensorEvent$OdometerData;)Landroid/car/hardware/CarSensorEvent$OdometerData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$OdometerData;

    .line 474
    const/4 v0, 0x4

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 475
    if-nez p1, :cond_0

    .line 476
    new-instance v0, Landroid/car/hardware/CarSensorEvent$OdometerData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$OdometerData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 478
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$OdometerData;->timestamp:J

    .line 479
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$OdometerData;->kms:F

    .line 480
    return-object p1
.end method

.method public getParkingBrakeData(Landroid/car/hardware/CarSensorEvent$ParkingBrakeData;)Landroid/car/hardware/CarSensorEvent$ParkingBrakeData;
    .locals 3
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$ParkingBrakeData;

    .line 398
    const/4 v0, 0x6

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 399
    if-nez p1, :cond_0

    .line 400
    new-instance v0, Landroid/car/hardware/CarSensorEvent$ParkingBrakeData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$ParkingBrakeData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 402
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$ParkingBrakeData;->timestamp:J

    .line 403
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    move v1, v2

    :cond_1
    iput-boolean v1, p1, Landroid/car/hardware/CarSensorEvent$ParkingBrakeData;->isEngaged:Z

    .line 404
    return-object p1
.end method

.method public getRpmData(Landroid/car/hardware/CarSensorEvent$RpmData;)Landroid/car/hardware/CarSensorEvent$RpmData;
    .locals 2
    .param p1, "data"    # Landroid/car/hardware/CarSensorEvent$RpmData;

    .line 502
    const/4 v0, 0x3

    invoke-direct {p0, v0}, Landroid/car/hardware/CarSensorEvent;->checkType(I)V

    .line 503
    if-nez p1, :cond_0

    .line 504
    new-instance v0, Landroid/car/hardware/CarSensorEvent$RpmData;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/car/hardware/CarSensorEvent$RpmData;-><init>(Landroid/car/hardware/CarSensorEvent$1;)V

    move-object p1, v0

    .line 506
    :cond_0
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    iput-wide v0, p1, Landroid/car/hardware/CarSensorEvent$RpmData;->timestamp:J

    .line 507
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const/4 v1, 0x0

    aget v0, v0, v1

    iput v0, p1, Landroid/car/hardware/CarSensorEvent$RpmData;->rpm:F

    .line 508
    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 8

    .line 1378
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 1379
    .local v0, "sb":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1380
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "type:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1381
    iget-object v1, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    const-string v2, " "

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    array-length v1, v1

    if-lez v1, :cond_0

    .line 1382
    const-string v1, " float values:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1383
    iget-object v1, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    array-length v4, v1

    move v5, v3

    :goto_0
    if-ge v5, v4, :cond_0

    aget v6, v1, v5

    .line 1384
    .local v6, "v":F
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1383
    .end local v6    # "v":F
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 1387
    :cond_0
    iget-object v1, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    if-eqz v1, :cond_1

    array-length v1, v1

    if-lez v1, :cond_1

    .line 1388
    const-string v1, " int values:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1389
    iget-object v1, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    array-length v4, v1

    move v5, v3

    :goto_1
    if-ge v5, v4, :cond_1

    aget v6, v1, v5

    .line 1390
    .local v6, "v":I
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1389
    .end local v6    # "v":I
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 1393
    :cond_1
    iget-object v1, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    if-eqz v1, :cond_2

    array-length v1, v1

    if-lez v1, :cond_2

    .line 1394
    const-string v1, " long values:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1395
    iget-object v1, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    array-length v4, v1

    :goto_2
    if-ge v3, v4, :cond_2

    aget-wide v5, v1, v3

    .line 1396
    .local v5, "v":J
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1395
    .end local v5    # "v":J
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 1399
    :cond_2
    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1400
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 2
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 210
    iget v0, p0, Landroid/car/hardware/CarSensorEvent;->sensorType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 211
    iget-wide v0, p0, Landroid/car/hardware/CarSensorEvent;->timestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 212
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    array-length v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 213
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->floatValues:[F

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeFloatArray([F)V

    .line 214
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    array-length v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 215
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->intValues:[I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 216
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    array-length v0, v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 217
    iget-object v0, p0, Landroid/car/hardware/CarSensorEvent;->longValues:[J

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 219
    iget v0, p0, Landroid/car/hardware/CarSensorEvent;->availability:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 220
    return-void
.end method
