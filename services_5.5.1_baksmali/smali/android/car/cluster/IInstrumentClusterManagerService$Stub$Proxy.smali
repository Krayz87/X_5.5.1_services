.class Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;
.super Ljava/lang/Object;
.source "IInstrumentClusterManagerService.java"

# interfaces
.implements Landroid/car/cluster/IInstrumentClusterManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/cluster/IInstrumentClusterManagerService$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Landroid/car/cluster/IInstrumentClusterManagerService;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 0
    .param p1, "remote"    # Landroid/os/IBinder;

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 108
    iput-object p1, p0, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 109
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 112
    iget-object v0, p0, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .locals 1

    .line 116
    const-string v0, "android.car.cluster.IInstrumentClusterManagerService"

    return-object v0
.end method

.method public registerCallback(Landroid/car/cluster/IInstrumentClusterManagerCallback;)V
    .locals 5
    .param p1, "callback"    # Landroid/car/cluster/IInstrumentClusterManagerCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 142
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 144
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_0
    const-string v1, "android.car.cluster.IInstrumentClusterManagerService"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 145
    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/car/cluster/IInstrumentClusterManagerCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 146
    iget-object v2, p0, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x2

    const/4 v4, 0x1

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    .line 147
    .local v1, "_status":Z
    if-nez v1, :cond_1

    invoke-static {}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->getDefaultImpl()Landroid/car/cluster/IInstrumentClusterManagerService;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 148
    invoke-static {}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->getDefaultImpl()Landroid/car/cluster/IInstrumentClusterManagerService;

    move-result-object v2

    invoke-interface {v2, p1}, Landroid/car/cluster/IInstrumentClusterManagerService;->registerCallback(Landroid/car/cluster/IInstrumentClusterManagerCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 149
    return-void

    .line 153
    .end local v1    # "_status":Z
    :cond_1
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 154
    nop

    .line 155
    return-void

    .line 153
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 154
    throw v1
.end method

.method public startClusterActivity(Landroid/content/Intent;)V
    .locals 4
    .param p1, "intent"    # Landroid/content/Intent;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 120
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 122
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_0
    const-string v1, "android.car.cluster.IInstrumentClusterManagerService"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 123
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz p1, :cond_0

    .line 124
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 125
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 128
    :cond_0
    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    :goto_0
    iget-object v1, p0, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x0

    invoke-interface {v1, v2, v0, v3, v2}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    .line 131
    .local v1, "_status":Z
    if-nez v1, :cond_1

    invoke-static {}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->getDefaultImpl()Landroid/car/cluster/IInstrumentClusterManagerService;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 132
    invoke-static {}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->getDefaultImpl()Landroid/car/cluster/IInstrumentClusterManagerService;

    move-result-object v2

    invoke-interface {v2, p1}, Landroid/car/cluster/IInstrumentClusterManagerService;->startClusterActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 137
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 133
    return-void

    .line 137
    .end local v1    # "_status":Z
    :cond_1
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 138
    nop

    .line 139
    return-void

    .line 137
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 138
    throw v1
.end method

.method public unregisterCallback(Landroid/car/cluster/IInstrumentClusterManagerCallback;)V
    .locals 5
    .param p1, "callback"    # Landroid/car/cluster/IInstrumentClusterManagerCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 158
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 160
    .local v0, "_data":Landroid/os/Parcel;
    :try_start_0
    const-string v1, "android.car.cluster.IInstrumentClusterManagerService"

    invoke-virtual {v0, v1}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 161
    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Landroid/car/cluster/IInstrumentClusterManagerCallback;->asBinder()Landroid/os/IBinder;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 162
    iget-object v2, p0, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x3

    const/4 v4, 0x1

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    .line 163
    .local v1, "_status":Z
    if-nez v1, :cond_1

    invoke-static {}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->getDefaultImpl()Landroid/car/cluster/IInstrumentClusterManagerService;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 164
    invoke-static {}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->getDefaultImpl()Landroid/car/cluster/IInstrumentClusterManagerService;

    move-result-object v2

    invoke-interface {v2, p1}, Landroid/car/cluster/IInstrumentClusterManagerService;->unregisterCallback(Landroid/car/cluster/IInstrumentClusterManagerCallback;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 169
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 165
    return-void

    .line 169
    .end local v1    # "_status":Z
    :cond_1
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 170
    nop

    .line 171
    return-void

    .line 169
    :catchall_0
    move-exception v1

    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 170
    throw v1
.end method
