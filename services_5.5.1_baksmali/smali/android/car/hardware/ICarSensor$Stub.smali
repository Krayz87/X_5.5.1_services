.class public abstract Landroid/car/hardware/ICarSensor$Stub;
.super Landroid/os/Binder;
.source "ICarSensor.java"

# interfaces
.implements Landroid/car/hardware/ICarSensor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/ICarSensor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/ICarSensor$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.hardware.ICarSensor"

.field static final TRANSACTION_getLatestSensorEvent:I = 0x3

.field static final TRANSACTION_getSensorConfig:I = 0x5

.field static final TRANSACTION_getSupportedSensors:I = 0x1

.field static final TRANSACTION_registerOrUpdateSensorListener:I = 0x2

.field static final TRANSACTION_unregisterSensorListener:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 58
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 59
    const-string v0, "android.car.hardware.ICarSensor"

    invoke-virtual {p0, p0, v0}, Landroid/car/hardware/ICarSensor$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 60
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/hardware/ICarSensor;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 67
    if-nez p0, :cond_0

    .line 68
    const/4 v0, 0x0

    return-object v0

    .line 70
    :cond_0
    const-string v0, "android.car.hardware.ICarSensor"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 71
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/hardware/ICarSensor;

    if-eqz v1, :cond_1

    .line 72
    move-object v1, v0

    check-cast v1, Landroid/car/hardware/ICarSensor;

    return-object v1

    .line 74
    :cond_1
    new-instance v1, Landroid/car/hardware/ICarSensor$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/hardware/ICarSensor$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/hardware/ICarSensor;
    .locals 1

    .line 329
    sget-object v0, Landroid/car/hardware/ICarSensor$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/ICarSensor;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/hardware/ICarSensor;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/hardware/ICarSensor;

    .line 319
    sget-object v0, Landroid/car/hardware/ICarSensor$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/ICarSensor;

    if-nez v0, :cond_1

    .line 322
    if-eqz p0, :cond_0

    .line 323
    sput-object p0, Landroid/car/hardware/ICarSensor$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/ICarSensor;

    .line 324
    const/4 v0, 0x1

    return v0

    .line 326
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 320
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 78
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 6
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 82
    const-string v0, "android.car.hardware.ICarSensor"

    .line 83
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_7

    const/4 v2, 0x2

    if-eq p1, v2, :cond_6

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-eq p1, v2, :cond_4

    const/4 v2, 0x4

    if-eq p1, v2, :cond_3

    const/4 v2, 0x5

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 157
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 87
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 88
    return v1

    .line 141
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 143
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 144
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/hardware/ICarSensor$Stub;->getSensorConfig(I)Landroid/car/hardware/CarSensorConfig;

    move-result-object v4

    .line 145
    .local v4, "_result":Landroid/car/hardware/CarSensorConfig;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 146
    if-eqz v4, :cond_2

    .line 147
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 148
    invoke-virtual {v4, p3, v1}, Landroid/car/hardware/CarSensorConfig;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 151
    :cond_2
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 153
    :goto_0
    return v1

    .line 130
    .end local v2    # "_arg0":I
    .end local v4    # "_result":Landroid/car/hardware/CarSensorConfig;
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 132
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 134
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/car/hardware/ICarSensorEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/ICarSensorEventListener;

    move-result-object v3

    .line 135
    .local v3, "_arg1":Landroid/car/hardware/ICarSensorEventListener;
    invoke-virtual {p0, v2, v3}, Landroid/car/hardware/ICarSensor$Stub;->unregisterSensorListener(ILandroid/car/hardware/ICarSensorEventListener;)V

    .line 136
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 137
    return v1

    .line 114
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/car/hardware/ICarSensorEventListener;
    :cond_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 116
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 117
    .restart local v2    # "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/hardware/ICarSensor$Stub;->getLatestSensorEvent(I)Landroid/car/hardware/CarSensorEvent;

    move-result-object v4

    .line 118
    .local v4, "_result":Landroid/car/hardware/CarSensorEvent;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 119
    if-eqz v4, :cond_5

    .line 120
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 121
    invoke-virtual {v4, p3, v1}, Landroid/car/hardware/CarSensorEvent;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1

    .line 124
    :cond_5
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 126
    :goto_1
    return v1

    .line 100
    .end local v2    # "_arg0":I
    .end local v4    # "_result":Landroid/car/hardware/CarSensorEvent;
    :cond_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 104
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 106
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/car/hardware/ICarSensorEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/ICarSensorEventListener;

    move-result-object v4

    .line 107
    .local v4, "_arg2":Landroid/car/hardware/ICarSensorEventListener;
    invoke-virtual {p0, v2, v3, v4}, Landroid/car/hardware/ICarSensor$Stub;->registerOrUpdateSensorListener(IILandroid/car/hardware/ICarSensorEventListener;)Z

    move-result v5

    .line 108
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    return v1

    .line 92
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/car/hardware/ICarSensorEventListener;
    .end local v5    # "_result":Z
    :cond_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p0}, Landroid/car/hardware/ICarSensor$Stub;->getSupportedSensors()[I

    move-result-object v2

    .line 94
    .local v2, "_result":[I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 95
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 96
    return v1
.end method
