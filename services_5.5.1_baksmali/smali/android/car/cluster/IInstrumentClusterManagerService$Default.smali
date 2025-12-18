.class public Landroid/car/cluster/IInstrumentClusterManagerService$Default;
.super Ljava/lang/Object;
.source "IInstrumentClusterManagerService.java"

# interfaces
.implements Landroid/car/cluster/IInstrumentClusterManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/cluster/IInstrumentClusterManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 27
    const/4 v0, 0x0

    return-object v0
.end method

.method public registerCallback(Landroid/car/cluster/IInstrumentClusterManagerCallback;)V
    .locals 0
    .param p1, "callback"    # Landroid/car/cluster/IInstrumentClusterManagerCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    return-void
.end method

.method public startClusterActivity(Landroid/content/Intent;)V
    .locals 0
    .param p1, "intent"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    return-void
.end method

.method public unregisterCallback(Landroid/car/cluster/IInstrumentClusterManagerCallback;)V
    .locals 0
    .param p1, "callback"    # Landroid/car/cluster/IInstrumentClusterManagerCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 24
    return-void
.end method
