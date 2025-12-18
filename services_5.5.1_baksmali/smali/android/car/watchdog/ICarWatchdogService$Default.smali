.class public Landroid/car/watchdog/ICarWatchdogService$Default;
.super Ljava/lang/Object;
.source "ICarWatchdogService.java"

# interfaces
.implements Landroid/car/watchdog/ICarWatchdogService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/watchdog/ICarWatchdogService;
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

    .line 24
    const/4 v0, 0x0

    return-object v0
.end method

.method public registerClient(Landroid/car/watchdog/ICarWatchdogServiceCallback;I)V
    .locals 0
    .param p1, "client"    # Landroid/car/watchdog/ICarWatchdogServiceCallback;
    .param p2, "timeout"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 15
    return-void
.end method

.method public tellClientAlive(Landroid/car/watchdog/ICarWatchdogServiceCallback;I)V
    .locals 0
    .param p1, "client"    # Landroid/car/watchdog/ICarWatchdogServiceCallback;
    .param p2, "sessionId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public unregisterClient(Landroid/car/watchdog/ICarWatchdogServiceCallback;)V
    .locals 0
    .param p1, "client"    # Landroid/car/watchdog/ICarWatchdogServiceCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    return-void
.end method
