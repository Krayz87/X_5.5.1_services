.class public Landroid/car/vms/IVmsBrokerService$Default;
.super Ljava/lang/Object;
.source "IVmsBrokerService.java"

# interfaces
.implements Landroid/car/vms/IVmsBrokerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/vms/IVmsBrokerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 57
    const/4 v0, 0x0

    return-object v0
.end method

.method public getProviderInfo(Landroid/os/IBinder;I)Landroid/car/vms/VmsProviderInfo;
    .locals 1
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "providerId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 28
    const/4 v0, 0x0

    return-object v0
.end method

.method public publishLargePacket(Landroid/os/IBinder;ILandroid/car/vms/VmsLayer;Landroid/os/SharedMemory;)V
    .locals 0
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "providerId"    # I
    .param p3, "layer"    # Landroid/car/vms/VmsLayer;
    .param p4, "packet"    # Landroid/os/SharedMemory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 54
    return-void
.end method

.method public publishPacket(Landroid/os/IBinder;ILandroid/car/vms/VmsLayer;[B)V
    .locals 0
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "providerId"    # I
    .param p3, "layer"    # Landroid/car/vms/VmsLayer;
    .param p4, "packet"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 51
    return-void
.end method

.method public registerClient(Landroid/os/IBinder;Landroid/car/vms/IVmsClientCallback;Z)Landroid/car/vms/VmsRegistrationInfo;
    .locals 1
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "callback"    # Landroid/car/vms/IVmsClientCallback;
    .param p3, "legacyClient"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    const/4 v0, 0x0

    return-object v0
.end method

.method public registerProvider(Landroid/os/IBinder;Landroid/car/vms/VmsProviderInfo;)I
    .locals 1
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "providerInfo"    # Landroid/car/vms/VmsProviderInfo;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 44
    const/4 v0, 0x0

    return v0
.end method

.method public setMonitoringEnabled(Landroid/os/IBinder;Z)V
    .locals 0
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "enabled"    # Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 38
    return-void
.end method

.method public setProviderOfferings(Landroid/os/IBinder;ILjava/util/List;)V
    .locals 0
    .param p1, "token"    # Landroid/os/IBinder;
    .param p2, "providerId"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            "I",
            "Ljava/util/List<",
            "Landroid/car/vms/VmsLayerDependency;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 48
    .local p3, "offerings":Ljava/util/List;, "Ljava/util/List<Landroid/car/vms/VmsLayerDependency;>;"
    return-void
.end method

.method public setSubscriptions(Landroid/os/IBinder;Ljava/util/List;)V
    .locals 0
    .param p1, "token"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/IBinder;",
            "Ljava/util/List<",
            "Landroid/car/vms/VmsAssociatedLayer;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 35
    .local p2, "layers":Ljava/util/List;, "Ljava/util/List<Landroid/car/vms/VmsAssociatedLayer;>;"
    return-void
.end method

.method public unregisterClient(Landroid/os/IBinder;)V
    .locals 0
    .param p1, "token"    # Landroid/os/IBinder;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    return-void
.end method
