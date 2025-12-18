.class public final Landroid/car/diagnostic/CarDiagnosticEvent;
.super Ljava/lang/Object;
.source "CarDiagnosticEvent.java"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/diagnostic/CarDiagnosticEvent$CompressionIgnitionMonitors;,
        Landroid/car/diagnostic/CarDiagnosticEvent$SparkIgnitionMonitors;,
        Landroid/car/diagnostic/CarDiagnosticEvent$CommonIgnitionMonitors;,
        Landroid/car/diagnostic/CarDiagnosticEvent$IgnitionMonitor;,
        Landroid/car/diagnostic/CarDiagnosticEvent$FuelType;,
        Landroid/car/diagnostic/CarDiagnosticEvent$SecondaryAirStatus;,
        Landroid/car/diagnostic/CarDiagnosticEvent$FuelSystemStatus;,
        Landroid/car/diagnostic/CarDiagnosticEvent$Builder;
    }
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/car/diagnostic/CarDiagnosticEvent;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final dtc:Ljava/lang/String;

.field public final frameType:I

.field private final mFloatValues:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final mIntValues:Landroid/util/SparseIntArray;

.field public final timestamp:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 168
    new-instance v0, Landroid/car/diagnostic/CarDiagnosticEvent$1;

    invoke-direct {v0}, Landroid/car/diagnostic/CarDiagnosticEvent$1;-><init>()V

    sput-object v0, Landroid/car/diagnostic/CarDiagnosticEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method

.method private constructor <init>(IJLandroid/util/SparseArray;Landroid/util/SparseIntArray;Ljava/lang/String;)V
    .locals 0
    .param p1, "frameType"    # I
    .param p2, "timestamp"    # J
    .param p5, "intValues"    # Landroid/util/SparseIntArray;
    .param p6, "dtc"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IJ",
            "Landroid/util/SparseArray<",
            "Ljava/lang/Float;",
            ">;",
            "Landroid/util/SparseIntArray;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 184
    .local p4, "floatValues":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Float;>;"
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    iput p1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    .line 186
    iput-wide p2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    .line 187
    iput-object p4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    .line 188
    iput-object p5, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    .line 189
    iput-object p6, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    .line 190
    return-void
.end method

.method synthetic constructor <init>(IJLandroid/util/SparseArray;Landroid/util/SparseIntArray;Ljava/lang/String;Landroid/car/diagnostic/CarDiagnosticEvent$1;)V
    .locals 0
    .param p1, "x0"    # I
    .param p2, "x1"    # J
    .param p4, "x2"    # Landroid/util/SparseArray;
    .param p5, "x3"    # Landroid/util/SparseIntArray;
    .param p6, "x4"    # Ljava/lang/String;
    .param p7, "x5"    # Landroid/car/diagnostic/CarDiagnosticEvent$1;

    .line 39
    invoke-direct/range {p0 .. p6}, Landroid/car/diagnostic/CarDiagnosticEvent;-><init>(IJLandroid/util/SparseArray;Landroid/util/SparseIntArray;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 6
    .param p1, "in"    # Landroid/os/Parcel;

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 68
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    iput v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    .line 69
    invoke-virtual {p1}, Landroid/os/Parcel;->readLong()J

    move-result-wide v0

    iput-wide v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    .line 70
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 71
    .local v0, "len":I
    new-instance v1, Landroid/util/SparseArray;

    invoke-direct {v1, v0}, Landroid/util/SparseArray;-><init>(I)V

    iput-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    .line 72
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    if-ge v1, v0, :cond_0

    .line 73
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 74
    .local v2, "key":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v3

    .line 75
    .local v3, "value":F
    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    .line 72
    .end local v2    # "key":I
    .end local v3    # "value":F
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 77
    .end local v1    # "i":I
    :cond_0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 78
    new-instance v1, Landroid/util/SparseIntArray;

    invoke-direct {v1, v0}, Landroid/util/SparseIntArray;-><init>(I)V

    iput-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    .line 79
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_1
    if-ge v1, v0, :cond_1

    .line 80
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 81
    .restart local v2    # "key":I
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 82
    .local v3, "value":I
    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v4, v2, v3}, Landroid/util/SparseIntArray;->put(II)V

    .line 79
    .end local v2    # "key":I
    .end local v3    # "value":I
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 84
    .end local v1    # "i":I
    :cond_1
    const-class v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/os/Parcel;->readValue(Ljava/lang/ClassLoader;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iput-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    .line 86
    return-void
.end method


# virtual methods
.method public checkFreezeFrame()Landroid/car/diagnostic/CarDiagnosticEvent;
    .locals 2

    .line 354
    invoke-virtual {p0}, Landroid/car/diagnostic/CarDiagnosticEvent;->isFreezeFrame()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 355
    return-object p0

    .line 354
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "frame is not a freeze frame"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public checkLiveFrame()Landroid/car/diagnostic/CarDiagnosticEvent;
    .locals 2

    .line 348
    invoke-virtual {p0}, Landroid/car/diagnostic/CarDiagnosticEvent;->isLiveFrame()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 349
    return-object p0

    .line 348
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "frame is not a live frame"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public describeContents()I
    .locals 1

    .line 90
    const/4 v0, 0x0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 9
    .param p1, "otherObject"    # Ljava/lang/Object;

    .line 366
    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    .line 367
    return v0

    .line 369
    :cond_0
    const/4 v1, 0x0

    if-nez p1, :cond_1

    .line 370
    return v1

    .line 372
    :cond_1
    instance-of v2, p1, Landroid/car/diagnostic/CarDiagnosticEvent;

    if-nez v2, :cond_2

    .line 373
    return v1

    .line 375
    :cond_2
    move-object v2, p1

    check-cast v2, Landroid/car/diagnostic/CarDiagnosticEvent;

    .line 376
    .local v2, "otherEvent":Landroid/car/diagnostic/CarDiagnosticEvent;
    iget v3, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    iget v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    if-eq v3, v4, :cond_3

    .line 377
    return v1

    .line 379
    :cond_3
    iget-wide v3, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    iget-wide v5, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    cmp-long v3, v3, v5

    if-eqz v3, :cond_4

    .line 380
    return v1

    .line 382
    :cond_4
    iget-object v3, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v3}, Landroid/util/SparseIntArray;->size()I

    move-result v3

    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v4}, Landroid/util/SparseIntArray;->size()I

    move-result v4

    if-eq v3, v4, :cond_5

    .line 383
    return v1

    .line 385
    :cond_5
    iget-object v3, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-eq v3, v4, :cond_6

    .line 386
    return v1

    .line 388
    :cond_6
    iget-object v3, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    iget-object v4, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    invoke-static {v3, v4}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 389
    return v1

    .line 391
    :cond_7
    const/4 v3, 0x0

    .local v3, "i":I
    :goto_0
    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v4}, Landroid/util/SparseIntArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_a

    .line 392
    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v4

    .line 393
    .local v4, "key":I
    iget-object v5, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v3}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v5

    .line 394
    .local v5, "otherKey":I
    if-eq v4, v5, :cond_8

    .line 395
    return v1

    .line 397
    :cond_8
    iget-object v6, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v6, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v6

    .line 398
    .local v6, "value":I
    iget-object v7, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v7, v3}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v7

    .line 399
    .local v7, "otherValue":I
    if-eq v6, v7, :cond_9

    .line 400
    return v1

    .line 391
    .end local v4    # "key":I
    .end local v5    # "otherKey":I
    .end local v6    # "value":I
    .end local v7    # "otherValue":I
    :cond_9
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 403
    .end local v3    # "i":I
    :cond_a
    const/4 v3, 0x0

    .restart local v3    # "i":I
    :goto_1
    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v4}, Landroid/util/SparseArray;->size()I

    move-result v4

    if-ge v3, v4, :cond_d

    .line 404
    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    .line 405
    .restart local v4    # "key":I
    iget-object v5, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v5, v3}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    .line 406
    .restart local v5    # "otherKey":I
    if-eq v4, v5, :cond_b

    .line 407
    return v1

    .line 409
    :cond_b
    iget-object v6, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v6, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Float;

    invoke-virtual {v6}, Ljava/lang/Float;->floatValue()F

    move-result v6

    .line 410
    .local v6, "value":F
    iget-object v7, v2, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v7, v3}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Float;

    invoke-virtual {v7}, Ljava/lang/Float;->floatValue()F

    move-result v7

    .line 411
    .local v7, "otherValue":F
    cmpl-float v8, v6, v7

    if-eqz v8, :cond_c

    .line 412
    return v1

    .line 403
    .end local v4    # "key":I
    .end local v5    # "otherKey":I
    .end local v6    # "value":F
    .end local v7    # "otherValue":F
    :cond_c
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 415
    .end local v3    # "i":I
    :cond_d
    return v0
.end method

.method public getFuelSystemStatus()Ljava/lang/Integer;
    .locals 1

    .line 911
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/car/diagnostic/CarDiagnosticEvent;->getSystemIntegerSensor(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getFuelType()Ljava/lang/Integer;
    .locals 1

    .line 951
    const/16 v0, 0x15

    invoke-virtual {p0, v0}, Landroid/car/diagnostic/CarDiagnosticEvent;->getSystemIntegerSensor(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getIgnitionMonitors()Landroid/car/diagnostic/CarDiagnosticEvent$CommonIgnitionMonitors;
    .locals 5

    .line 928
    nop

    .line 929
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/car/diagnostic/CarDiagnosticEvent;->getSystemIntegerSensor(I)Ljava/lang/Integer;

    move-result-object v0

    .line 931
    .local v0, "ignitionMonitorsType":Ljava/lang/Integer;
    nop

    .line 932
    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Landroid/car/diagnostic/CarDiagnosticEvent;->getSystemIntegerSensor(I)Ljava/lang/Integer;

    move-result-object v1

    .line 934
    .local v1, "ignitionMonitorsBitmask":Ljava/lang/Integer;
    const/4 v2, 0x0

    if-nez v0, :cond_0

    return-object v2

    .line 935
    :cond_0
    if-nez v1, :cond_1

    return-object v2

    .line 936
    :cond_1
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_2

    .line 942
    return-object v2

    .line 940
    :cond_2
    new-instance v2, Landroid/car/diagnostic/CarDiagnosticEvent$CompressionIgnitionMonitors;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v2, v3}, Landroid/car/diagnostic/CarDiagnosticEvent$CompressionIgnitionMonitors;-><init>(I)V

    return-object v2

    .line 938
    :cond_3
    new-instance v2, Landroid/car/diagnostic/CarDiagnosticEvent$SparkIgnitionMonitors;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v2, v3}, Landroid/car/diagnostic/CarDiagnosticEvent$SparkIgnitionMonitors;-><init>(I)V

    return-object v2
.end method

.method public getSecondaryAirStatus()Ljava/lang/Integer;
    .locals 1

    .line 919
    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Landroid/car/diagnostic/CarDiagnosticEvent;->getSystemIntegerSensor(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getSystemFloatSensor(IF)F
    .locals 2
    .param p1, "sensor"    # I
    .param p2, "defaultValue"    # F

    .line 475
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public getSystemFloatSensor(I)Ljava/lang/Float;
    .locals 2
    .param p1, "sensor"    # I

    .line 511
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    .line 512
    .local v0, "index":I
    if-gez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 513
    :cond_0
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    return-object v1
.end method

.method public getSystemIntegerSensor(II)I
    .locals 1
    .param p1, "sensor"    # I
    .param p2, "defaultValue"    # I

    .line 466
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    return v0
.end method

.method public getSystemIntegerSensor(I)Ljava/lang/Integer;
    .locals 2
    .param p1, "sensor"    # I

    .line 500
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v0

    .line 501
    .local v0, "index":I
    if-gez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 502
    :cond_0
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method public getVendorFloatSensor(IF)F
    .locals 2
    .param p1, "sensor"    # I
    .param p2, "defaultValue"    # F

    .line 491
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-static {p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->get(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    return v0
.end method

.method public getVendorFloatSensor(I)Ljava/lang/Float;
    .locals 2
    .param p1, "sensor"    # I

    .line 531
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->indexOfKey(I)I

    move-result v0

    .line 532
    .local v0, "index":I
    if-gez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 533
    :cond_0
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    return-object v1
.end method

.method public getVendorIntegerSensor(II)I
    .locals 1
    .param p1, "sensor"    # I
    .param p2, "defaultValue"    # I

    .line 483
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseIntArray;->get(II)I

    move-result v0

    return v0
.end method

.method public getVendorIntegerSensor(I)Ljava/lang/Integer;
    .locals 2
    .param p1, "sensor"    # I

    .line 521
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseIntArray;->indexOfKey(I)I

    move-result v0

    .line 522
    .local v0, "index":I
    if-gez v0, :cond_0

    const/4 v1, 0x0

    return-object v1

    .line 523
    :cond_0
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1
.end method

.method public hashCode()I
    .locals 11

    .line 420
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Integer;

    .line 421
    .local v0, "intKeys":[Ljava/lang/Integer;
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/Integer;

    .line 422
    .local v1, "floatKeys":[Ljava/lang/Integer;
    array-length v2, v0

    new-array v2, v2, [Ljava/lang/Integer;

    .line 423
    .local v2, "intValues":[Ljava/lang/Integer;
    array-length v3, v1

    new-array v3, v3, [Ljava/lang/Float;

    .line 424
    .local v3, "floatValues":[Ljava/lang/Float;
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_0
    array-length v5, v0

    if-ge v4, v5, :cond_0

    .line 425
    iget-object v5, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v0, v4

    .line 426
    iget-object v5, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v2, v4

    .line 424
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 428
    .end local v4    # "i":I
    :cond_0
    const/4 v4, 0x0

    .restart local v4    # "i":I
    :goto_1
    array-length v5, v1

    if-ge v4, v5, :cond_1

    .line 429
    iget-object v5, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    aput-object v5, v1, v4

    .line 430
    iget-object v5, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v5, v4}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Float;

    aput-object v5, v3, v4

    .line 428
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 432
    .end local v4    # "i":I
    :cond_1
    move-object v4, v0

    check-cast v4, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v4

    .line 433
    .local v4, "intKeysHash":I
    move-object v5, v2

    check-cast v5, [Ljava/lang/Object;

    invoke-static {v5}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v5

    .line 434
    .local v5, "intValuesHash":I
    move-object v6, v1

    check-cast v6, [Ljava/lang/Object;

    invoke-static {v6}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v6

    .line 435
    .local v6, "floatKeysHash":I
    move-object v7, v3

    check-cast v7, [Ljava/lang/Object;

    invoke-static {v7}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v7

    .line 436
    .local v7, "floatValuesHash":I
    const/4 v8, 0x7

    new-array v8, v8, [Ljava/lang/Object;

    const/4 v9, 0x0

    iget v10, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    iget-wide v9, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    .line 437
    invoke-static {v9, v10}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    const/4 v10, 0x1

    aput-object v9, v8, v10

    const/4 v9, 0x2

    iget-object v10, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    aput-object v10, v8, v9

    const/4 v9, 0x3

    .line 439
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x4

    .line 440
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x5

    .line 441
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    const/4 v9, 0x6

    .line 442
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    aput-object v10, v8, v9

    .line 436
    invoke-static {v8}, Ljava/util/Objects;->hash([Ljava/lang/Object;)I

    move-result v8

    return v8
.end method

.method public isEarlierThan(Landroid/car/diagnostic/CarDiagnosticEvent;)Z
    .locals 4
    .param p1, "otherEvent"    # Landroid/car/diagnostic/CarDiagnosticEvent;

    .line 360
    invoke-static {p1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 361
    iget-wide v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    iget-wide v2, p1, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public isEmptyFrame()Z
    .locals 4

    .line 340
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    .line 341
    .local v0, "empty":Z
    :goto_0
    iget-object v3, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v3}, Landroid/util/SparseArray;->size()I

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    and-int/2addr v0, v1

    .line 342
    invoke-virtual {p0}, Landroid/car/diagnostic/CarDiagnosticEvent;->isFreezeFrame()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    and-int/2addr v0, v1

    .line 343
    :cond_2
    return v0
.end method

.method public isFreezeFrame()Z
    .locals 2

    .line 335
    iget v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    const/4 v1, 0x1

    if-ne v1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public isLiveFrame()Z
    .locals 1

    .line 330
    iget v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 4

    .line 447
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/Object;

    .line 453
    invoke-virtual {p0}, Landroid/car/diagnostic/CarDiagnosticEvent;->isLiveFrame()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "live"

    goto :goto_0

    :cond_0
    const-string v1, "freeze"

    :goto_0
    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    iget-wide v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    .line 454
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    aput-object v2, v0, v1

    const/4 v1, 0x3

    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    .line 456
    invoke-virtual {v2}, Landroid/util/SparseIntArray;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    .line 457
    invoke-virtual {v2}, Landroid/util/SparseArray;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 447
    const-string v1, "%s diagnostic frame {\n\ttimestamp: %d, DTC: %s\n\tmIntValues: %s\n\tmFloatValues: %s\n}"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public withVendorSensorsRemoved()Landroid/car/diagnostic/CarDiagnosticEvent;
    .locals 10

    .line 311
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->clone()Landroid/util/SparseIntArray;

    move-result-object v0

    .line 312
    .local v0, "newIntValues":Landroid/util/SparseIntArray;
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->clone()Landroid/util/SparseArray;

    move-result-object v8

    .line 313
    .local v8, "newFloatValues":Landroid/util/SparseArray;, "Landroid/util/SparseArray<Ljava/lang/Float;>;"
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v2}, Landroid/util/SparseIntArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 314
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v2

    .line 315
    .local v2, "key":I
    const/16 v3, 0x1f

    if-lt v2, v3, :cond_0

    .line 316
    invoke-virtual {v0, v2}, Landroid/util/SparseIntArray;->delete(I)V

    .line 313
    .end local v2    # "key":I
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 319
    .end local v1    # "i":I
    :cond_1
    const/4 v1, 0x0

    .restart local v1    # "i":I
    :goto_1
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 320
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v2

    .line 321
    .restart local v2    # "key":I
    const/16 v3, 0x46

    if-lt v2, v3, :cond_2

    .line 322
    invoke-virtual {v8, v2}, Landroid/util/SparseArray;->delete(I)V

    .line 319
    .end local v2    # "key":I
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 325
    .end local v1    # "i":I
    :cond_3
    new-instance v9, Landroid/car/diagnostic/CarDiagnosticEvent;

    iget v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    iget-wide v3, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    iget-object v7, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    move-object v1, v9

    move-object v5, v8

    move-object v6, v0

    invoke-direct/range {v1 .. v7}, Landroid/car/diagnostic/CarDiagnosticEvent;-><init>(IJLandroid/util/SparseArray;Landroid/util/SparseIntArray;Ljava/lang/String;)V

    return-object v9
.end method

.method public writeToJson(Landroid/util/JsonWriter;)V
    .locals 6
    .param p1, "jsonWriter"    # Landroid/util/JsonWriter;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 127
    invoke-virtual {p1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    .line 129
    const-string/jumbo v0, "type"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 130
    iget v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 135
    const-string v0, "freeze"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 136
    goto :goto_0

    .line 138
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "unknown frameType "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 132
    :cond_1
    const-string/jumbo v0, "live"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 133
    nop

    .line 141
    :goto_0
    const-string/jumbo v0, "timestamp"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    iget-wide v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    invoke-virtual {v0, v1, v2}, Landroid/util/JsonWriter;->value(J)Landroid/util/JsonWriter;

    .line 143
    const-string/jumbo v0, "intValues"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginArray()Landroid/util/JsonWriter;

    .line 144
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_1
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    const-string/jumbo v2, "value"

    const-string v3, "id"

    if-ge v0, v1, :cond_2

    .line 145
    invoke-virtual {p1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    .line 146
    invoke-virtual {p1, v3}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v1

    iget-object v3, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v3, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v1, v3, v4}, Landroid/util/JsonWriter;->value(J)Landroid/util/JsonWriter;

    .line 147
    invoke-virtual {p1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v1

    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v0}, Landroid/util/SparseIntArray;->valueAt(I)I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {v1, v2, v3}, Landroid/util/JsonWriter;->value(J)Landroid/util/JsonWriter;

    .line 148
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    .line 144
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 150
    .end local v0    # "i":I
    :cond_2
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endArray()Landroid/util/JsonWriter;

    .line 152
    const-string v0, "floatValues"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginArray()Landroid/util/JsonWriter;

    .line 153
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_2
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 154
    invoke-virtual {p1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    .line 155
    invoke-virtual {p1, v3}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v1

    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v4

    int-to-long v4, v4

    invoke-virtual {v1, v4, v5}, Landroid/util/JsonWriter;->value(J)Landroid/util/JsonWriter;

    .line 156
    invoke-virtual {p1, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v1

    iget-object v4, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v4, v0}, Landroid/util/SparseArray;->valueAt(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v1, v4}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    .line 157
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    .line 153
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 159
    .end local v0    # "i":I
    :cond_3
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endArray()Landroid/util/JsonWriter;

    .line 161
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    if-eqz v0, :cond_4

    .line 162
    const-string/jumbo v0, "stringValue"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 165
    :cond_4
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    .line 166
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 3
    .param p1, "dest"    # Landroid/os/Parcel;
    .param p2, "flags"    # I

    .line 95
    iget v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->frameType:I

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 96
    iget-wide v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->timestamp:J

    invoke-virtual {p1, v0, v1}, Landroid/os/Parcel;->writeLong(J)V

    .line 97
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v1}, Landroid/util/SparseArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    .line 99
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseArray;->keyAt(I)I

    move-result v1

    .line 100
    .local v1, "key":I
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 101
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mFloatValues:Landroid/util/SparseArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeFloat(F)V

    .line 98
    .end local v1    # "key":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 103
    .end local v0    # "i":I
    :cond_0
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v0}, Landroid/util/SparseIntArray;->size()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    const/4 v0, 0x0

    .restart local v0    # "i":I
    :goto_1
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 105
    iget-object v1, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v1, v0}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v1

    .line 106
    .restart local v1    # "key":I
    invoke-virtual {p1, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 107
    iget-object v2, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->mIntValues:Landroid/util/SparseIntArray;

    invoke-virtual {v2, v1}, Landroid/util/SparseIntArray;->get(I)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 104
    .end local v1    # "key":I
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 109
    .end local v0    # "i":I
    :cond_1
    iget-object v0, p0, Landroid/car/diagnostic/CarDiagnosticEvent;->dtc:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeValue(Ljava/lang/Object;)V

    .line 110
    return-void
.end method
