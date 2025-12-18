.class Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;
.super Ljava/lang/Object;
.source "ICarSettingPropertyEventListener.java"

# interfaces
.implements Landroid/car/hardware/property/ICarSettingPropertyEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Landroid/car/hardware/property/ICarSettingPropertyEventListener;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 0
    .param p1, "remote"    # Landroid/os/IBinder;

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 104
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 107
    iget-object v0, p0, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .locals 1

    .line 111
    const-string v0, "android.car.hardware.property.ICarSettingPropertyEventListener"

    return-object v0
.end method

.method public onEvent(II)V
    .locals 4
    .param p1, "prop"    # I
    .param p2, "state"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 119
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 121
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_0
    const-string v1, "android.car.hardware.property.ICarSettingPropertyEventListener"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 122
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 123
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 124
    iget-object v1, p0, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-interface {v1, v3, v0, v2, v3}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    .line 125
    .local v1, "_status":Z
    if-nez v1, :cond_0

    invoke-static {}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->getDefaultImpl()Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 126
    invoke-static {}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->getDefaultImpl()Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Landroid/car/hardware/property/ICarSettingPropertyEventListener;->onEvent(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 131
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 127
    return-void

    .line 131
    .end local v1    # "_status":Z
    :cond_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 132
    nop

    .line 133
    return-void

    .line 131
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 132
    throw v1
.end method

.method public onValueChangEvent(II)V
    .locals 5
    .param p1, "prop"    # I
    .param p2, "value"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 140
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 142
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_0
    const-string v1, "android.car.hardware.property.ICarSettingPropertyEventListener"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 143
    invoke-virtual {v0, p1}, Landroid/os/Parcel;->writeInt(I)V

    .line 144
    invoke-virtual {v0, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 145
    iget-object v1, p0, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {v1, v2, v0, v3, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    .line 146
    .local v1, "_status":Z
    if-nez v1, :cond_0

    invoke-static {}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->getDefaultImpl()Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 147
    invoke-static {}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->getDefaultImpl()Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    move-result-object v2

    invoke-interface {v2, p1, p2}, Landroid/car/hardware/property/ICarSettingPropertyEventListener;->onValueChangEvent(II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 148
    return-void

    .line 152
    .end local v1    # "_status":Z
    :cond_0
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 153
    nop

    .line 154
    return-void

    .line 152
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 153
    throw v1
.end method
