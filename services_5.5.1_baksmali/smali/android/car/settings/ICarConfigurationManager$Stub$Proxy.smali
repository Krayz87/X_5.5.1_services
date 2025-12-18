.class Landroid/car/settings/ICarConfigurationManager$Stub$Proxy;
.super Ljava/lang/Object;
.source "ICarConfigurationManager.java"

# interfaces
.implements Landroid/car/settings/ICarConfigurationManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/settings/ICarConfigurationManager$Stub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Proxy"
.end annotation


# static fields
.field public static sDefaultImpl:Landroid/car/settings/ICarConfigurationManager;


# instance fields
.field private mRemote:Landroid/os/IBinder;


# direct methods
.method constructor <init>(Landroid/os/IBinder;)V
    .locals 0
    .param p1, "remote"    # Landroid/os/IBinder;

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput-object p1, p0, Landroid/car/settings/ICarConfigurationManager$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    .line 93
    return-void
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 1

    .line 96
    iget-object v0, p0, Landroid/car/settings/ICarConfigurationManager$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    return-object v0
.end method

.method public getInterfaceDescriptor()Ljava/lang/String;
    .locals 1

    .line 100
    const-string v0, "android.car.settings.ICarConfigurationManager"

    return-object v0
.end method

.method public getSpeedBumpConfiguration()Landroid/car/settings/SpeedBumpConfiguration;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 108
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v0

    .line 109
    .local v0, "_data":Landroid/os/Parcel;
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    .line 112
    .local v1, "_reply":Landroid/os/Parcel;
    :try_start_0
    const-string v2, "android.car.settings.ICarConfigurationManager"

    invoke-virtual {v0, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    .line 113
    iget-object v2, p0, Landroid/car/settings/ICarConfigurationManager$Stub$Proxy;->mRemote:Landroid/os/IBinder;

    const/4 v3, 0x1

    const/4 v4, 0x0

    invoke-interface {v2, v3, v0, v1, v4}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v2

    .line 114
    .local v2, "_status":Z
    if-nez v2, :cond_0

    invoke-static {}, Landroid/car/settings/ICarConfigurationManager$Stub;->getDefaultImpl()Landroid/car/settings/ICarConfigurationManager;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 115
    invoke-static {}, Landroid/car/settings/ICarConfigurationManager$Stub;->getDefaultImpl()Landroid/car/settings/ICarConfigurationManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/car/settings/ICarConfigurationManager;->getSpeedBumpConfiguration()Landroid/car/settings/SpeedBumpConfiguration;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 127
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 115
    return-object v3

    .line 117
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Landroid/os/Parcel;->readException()V

    .line 118
    invoke-virtual {v1}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_1

    .line 119
    sget-object v3, Landroid/car/settings/SpeedBumpConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, v1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/settings/SpeedBumpConfiguration;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .local v3, "_result":Landroid/car/settings/SpeedBumpConfiguration;
    goto :goto_0

    .line 122
    .end local v3    # "_result":Landroid/car/settings/SpeedBumpConfiguration;
    :cond_1
    const/4 v3, 0x0

    .line 126
    .end local v2    # "_status":Z
    .restart local v3    # "_result":Landroid/car/settings/SpeedBumpConfiguration;
    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 127
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 128
    nop

    .line 129
    return-object v3

    .line 126
    .end local v3    # "_result":Landroid/car/settings/SpeedBumpConfiguration;
    :catchall_0
    move-exception v2

    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    .line 127
    invoke-virtual {v0}, Landroid/os/Parcel;->recycle()V

    .line 128
    throw v2
.end method
