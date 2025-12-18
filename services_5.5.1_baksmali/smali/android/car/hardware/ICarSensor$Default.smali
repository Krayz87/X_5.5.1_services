.class public Landroid/car/hardware/ICarSensor$Default;
.super Ljava/lang/Object;
.source "ICarSensor.java"

# interfaces
.implements Landroid/car/hardware/ICarSensor;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/ICarSensor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 49
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLatestSensorEvent(I)Landroid/car/hardware/CarSensorEvent;
    .locals 1
    .param p1, "sensorType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 31
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSensorConfig(I)Landroid/car/hardware/CarSensorConfig;
    .locals 1
    .param p1, "sensorType"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 45
    const/4 v0, 0x0

    return-object v0
.end method

.method public getSupportedSensors()[I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 13
    const/4 v0, 0x0

    return-object v0
.end method

.method public registerOrUpdateSensorListener(IILandroid/car/hardware/ICarSensorEventListener;)Z
    .locals 1
    .param p1, "sensorType"    # I
    .param p2, "rate"    # I
    .param p3, "callback"    # Landroid/car/hardware/ICarSensorEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 23
    const/4 v0, 0x0

    return v0
.end method

.method public unregisterSensorListener(ILandroid/car/hardware/ICarSensorEventListener;)V
    .locals 0
    .param p1, "sensorType"    # I
    .param p2, "callback"    # Landroid/car/hardware/ICarSensorEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 39
    return-void
.end method
