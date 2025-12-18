.class public Landroid/car/vms/IVmsClientCallback$Default;
.super Ljava/lang/Object;
.source "IVmsClientCallback.java"

# interfaces
.implements Landroid/car/vms/IVmsClientCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/vms/IVmsClientCallback;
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

    .line 29
    const/4 v0, 0x0

    return-object v0
.end method

.method public onLargePacketReceived(ILandroid/car/vms/VmsLayer;Landroid/os/SharedMemory;)V
    .locals 0
    .param p1, "providerId"    # I
    .param p2, "layer"    # Landroid/car/vms/VmsLayer;
    .param p3, "packet"    # Landroid/os/SharedMemory;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 26
    return-void
.end method

.method public onLayerAvailabilityChanged(Landroid/car/vms/VmsAvailableLayers;)V
    .locals 0
    .param p1, "availableLayers"    # Landroid/car/vms/VmsAvailableLayers;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 17
    return-void
.end method

.method public onPacketReceived(ILandroid/car/vms/VmsLayer;[B)V
    .locals 0
    .param p1, "providerId"    # I
    .param p2, "layer"    # Landroid/car/vms/VmsLayer;
    .param p3, "packet"    # [B
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 23
    return-void
.end method

.method public onSubscriptionStateChanged(Landroid/car/vms/VmsSubscriptionState;)V
    .locals 0
    .param p1, "subscriptionState"    # Landroid/car/vms/VmsSubscriptionState;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 20
    return-void
.end method
