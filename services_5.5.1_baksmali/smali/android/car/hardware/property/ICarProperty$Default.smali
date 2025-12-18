.class public Landroid/car/hardware/property/ICarProperty$Default;
.super Ljava/lang/Object;
.source "ICarProperty.java"

# interfaces
.implements Landroid/car/hardware/property/ICarProperty;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/property/ICarProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Default"
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public applyProfileData(I[I)Z
    .locals 1
    .param p1, "profileId"    # I
    .param p2, "data"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 53
    const/4 v0, 0x0

    return v0
.end method

.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 75
    const/4 v0, 0x0

    return-object v0
.end method

.method public getProfileData(I)[I
    .locals 1
    .param p1, "profileId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 57
    const/4 v0, 0x0

    return-object v0
.end method

.method public getProperty(II)Landroid/car/hardware/CarPropertyValue;
    .locals 1
    .param p1, "prop"    # I
    .param p2, "zone"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 25
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPropertyList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/hardware/CarPropertyConfig;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 21
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPropertyStatus(II)I
    .locals 1
    .param p1, "prop"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 43
    const/4 v0, 0x0

    return v0
.end method

.method public getReadPermission(I)Ljava/lang/String;
    .locals 1
    .param p1, "propId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 32
    const/4 v0, 0x0

    return-object v0
.end method

.method public getWritePermission(I)Ljava/lang/String;
    .locals 1
    .param p1, "propId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 36
    const/4 v0, 0x0

    return-object v0
.end method

.method public loginProfile(I)Z
    .locals 1
    .param p1, "profileId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 65
    const/4 v0, 0x0

    return v0
.end method

.method public registerCallback(Landroid/car/hardware/property/ICarPropertyCallbackEventListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 69
    return-void
.end method

.method public registerListener(IFLandroid/car/hardware/property/ICarPropertyEventListener;)V
    .locals 0
    .param p1, "propId"    # I
    .param p2, "rate"    # F
    .param p3, "callback"    # Landroid/car/hardware/property/ICarPropertyEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 15
    return-void
.end method

.method public registerSettingListener(Landroid/car/hardware/property/ICarSettingPropertyEventListener;)V
    .locals 0
    .param p1, "callback"    # Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 47
    return-void
.end method

.method public resetProfileData(I)Z
    .locals 1
    .param p1, "profileId"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 61
    const/4 v0, 0x0

    return v0
.end method

.method public setProperty(Landroid/car/hardware/CarPropertyValue;Landroid/car/hardware/property/ICarPropertyEventListener;)V
    .locals 0
    .param p1, "prop"    # Landroid/car/hardware/CarPropertyValue;
    .param p2, "callback"    # Landroid/car/hardware/property/ICarPropertyEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 29
    return-void
.end method

.method public setPropertyZk(Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p1, "prop"    # Landroid/car/hardware/CarPropertyValue;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 40
    return-void
.end method

.method public unregisterCallback(Landroid/car/hardware/property/ICarPropertyCallbackEventListener;)V
    .locals 0
    .param p1, "listener"    # Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 72
    return-void
.end method

.method public unregisterListener(ILandroid/car/hardware/property/ICarPropertyEventListener;)V
    .locals 0
    .param p1, "propId"    # I
    .param p2, "callback"    # Landroid/car/hardware/property/ICarPropertyEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 18
    return-void
.end method

.method public unregisterSettingListener(Landroid/car/hardware/property/ICarSettingPropertyEventListener;)V
    .locals 0
    .param p1, "callback"    # Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 50
    return-void
.end method
