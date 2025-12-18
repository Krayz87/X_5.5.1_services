.class public Landroid/car/hardware/power/ICarPower$Default;
.super Ljava/lang/Object;
.source "ICarPower.java"

# interfaces
.implements Landroid/car/hardware/power/ICarPower;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/power/ICarPower;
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

    .line 35
    const/4 v0, 0x0

    return-object v0
.end method

.method public finished(Landroid/car/hardware/power/ICarPowerStateListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/car/hardware/power/ICarPowerStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 22
    return-void
.end method

.method public getPowerState()I
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 31
    const/4 v0, 0x0

    return v0
.end method

.method public registerListener(Landroid/car/hardware/power/ICarPowerStateListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/car/hardware/power/ICarPowerStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 13
    return-void
.end method

.method public registerListenerWithCompletion(Landroid/car/hardware/power/ICarPowerStateListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/car/hardware/power/ICarPowerStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    return-void
.end method

.method public requestShutdownOnNextSuspend()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 19
    return-void
.end method

.method public scheduleNextWakeupTime(I)V
    .locals 0
    .param p1, "seconds"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    return-void
.end method

.method public unregisterListener(Landroid/car/hardware/power/ICarPowerStateListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/car/hardware/power/ICarPowerStateListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 16
    return-void
.end method
