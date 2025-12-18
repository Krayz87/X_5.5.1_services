.class Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub$Proxy;
.super Ljava/lang/Object;
.source "ICarPropertyCallbackEventListener.java"

# interfaces
.implements Landroid/car/hardware/property/ICarPropertyCallbackEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Landroid/car/hardware/property/ICarPropertyCallbackEventListener;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 0
    .param p1, "remote"    # Landroid/os/IBinder;

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    iput-object p1, p0, Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 90
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 93
    iget-object v0, p0, Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .locals 1

    .line 97
    const-string v0, "android.car.hardware.property.ICarPropertyCallbackEventListener"

    return-object v0
.end method

.method public onEvent(Landroid/car/hardware/property/CarPropertyEvent;)V
    .locals 4
    .param p1, "event"    # Landroid/car/hardware/property/CarPropertyEvent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 105
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 107
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_0
    const-string v1, "android.car.hardware.property.ICarPropertyCallbackEventListener"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 108
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    .line 109
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 110
    invoke-virtual {p1, v0, v1}, Landroid/car/hardware/property/CarPropertyEvent;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 113
    :cond_0
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 115
    :goto_0
    iget-object v1, p0, Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, v3, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    .line 116
    .local v1, "_status":Z
    if-nez v1, :cond_1

    invoke-static {}, Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub;->getDefaultImpl()Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 117
    invoke-static {}, Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub;->getDefaultImpl()Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

    move-result-object v2

    invoke-interface {v2, p1}, Landroid/car/hardware/property/ICarPropertyCallbackEventListener;->onEvent(Landroid/car/hardware/property/CarPropertyEvent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 122
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 118
    return-void

    .line 122
    .end local v1    # "_status":Z
    :cond_1
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 123
    nop

    .line 124
    return-void

    .line 122
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 123
    throw v1
.end method
