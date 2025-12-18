.class public abstract Landroid/car/ICarBluetoothUserService$Stub;
.super Landroid/os/Binder;
.source "ICarBluetoothUserService.java"

# interfaces
.implements Landroid/car/ICarBluetoothUserService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ICarBluetoothUserService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ICarBluetoothUserService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ICarBluetoothUserService"

.field static final TRANSACTION_bluetoothConnectToProfile:I = 0x4

.field static final TRANSACTION_bluetoothDisconnectFromProfile:I = 0x5

.field static final TRANSACTION_closeBluetoothConnectionProxies:I = 0x2

.field static final TRANSACTION_getProfilePriority:I = 0x6

.field static final TRANSACTION_isBluetoothConnectionProxyAvailable:I = 0x3

.field static final TRANSACTION_setProfilePriority:I = 0x7

.field static final TRANSACTION_setupBluetoothConnectionProxies:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 49
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 50
    const-string v0, "android.car.ICarBluetoothUserService"

    invoke-virtual {p0, p0, v0}, Landroid/car/ICarBluetoothUserService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 51
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ICarBluetoothUserService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 58
    if-nez p0, :cond_0

    .line 59
    const/4 v0, 0x0

    return-object v0

    .line 61
    :cond_0
    const-string v0, "android.car.ICarBluetoothUserService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 62
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/ICarBluetoothUserService;

    if-eqz v1, :cond_1

    .line 63
    move-object v1, v0

    check-cast v1, Landroid/car/ICarBluetoothUserService;

    return-object v1

    .line 65
    :cond_1
    new-instance v1, Landroid/car/ICarBluetoothUserService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/ICarBluetoothUserService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/ICarBluetoothUserService;
    .locals 1

    .line 388
    sget-object v0, Landroid/car/ICarBluetoothUserService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBluetoothUserService;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ICarBluetoothUserService;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/ICarBluetoothUserService;

    .line 378
    sget-object v0, Landroid/car/ICarBluetoothUserService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBluetoothUserService;

    if-nez v0, :cond_1

    .line 381
    if-eqz p0, :cond_0

    .line 382
    sput-object p0, Landroid/car/ICarBluetoothUserService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBluetoothUserService;

    .line 383
    const/4 v0, 0x1

    return v0

    .line 385
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 379
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 69
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 5
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 73
    const-string v0, "android.car.ICarBluetoothUserService"

    .line 74
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_4

    packed-switch p1, :pswitch_data_0

    .line 176
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 158
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 160
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 162
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_0

    .line 163
    sget-object v3, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .local v3, "_arg1":Landroid/bluetooth/BluetoothDevice;
    goto :goto_0

    .line 166
    .end local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    :cond_0
    const/4 v3, 0x0

    .line 169
    .restart local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 170
    .local v4, "_arg2":I
    invoke-virtual {p0, v1, v3, v4}, Landroid/car/ICarBluetoothUserService$Stub;->setProfilePriority(ILandroid/bluetooth/BluetoothDevice;I)V

    .line 171
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 172
    return v2

    .line 141
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    .end local v4    # "_arg2":I
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 143
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 145
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_1

    .line 146
    sget-object v3, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .restart local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    goto :goto_1

    .line 149
    .end local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    :cond_1
    const/4 v3, 0x0

    .line 151
    .restart local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    :goto_1
    invoke-virtual {p0, v1, v3}, Landroid/car/ICarBluetoothUserService$Stub;->getProfilePriority(ILandroid/bluetooth/BluetoothDevice;)I

    move-result v4

    .line 152
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 153
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    return v2

    .line 124
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    .end local v4    # "_result":I
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 128
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_2

    .line 129
    sget-object v3, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .restart local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    goto :goto_2

    .line 132
    .end local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    :cond_2
    const/4 v3, 0x0

    .line 134
    .restart local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    :goto_2
    invoke-virtual {p0, v1, v3}, Landroid/car/ICarBluetoothUserService$Stub;->bluetoothDisconnectFromProfile(ILandroid/bluetooth/BluetoothDevice;)Z

    move-result v4

    .line 135
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 136
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 137
    return v2

    .line 107
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    .end local v4    # "_result":Z
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 109
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 111
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_3

    .line 112
    sget-object v3, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/bluetooth/BluetoothDevice;

    .restart local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    goto :goto_3

    .line 115
    .end local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    :cond_3
    const/4 v3, 0x0

    .line 117
    .restart local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    :goto_3
    invoke-virtual {p0, v1, v3}, Landroid/car/ICarBluetoothUserService$Stub;->bluetoothConnectToProfile(ILandroid/bluetooth/BluetoothDevice;)Z

    move-result v4

    .line 118
    .restart local v4    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 119
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 120
    return v2

    .line 97
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Landroid/bluetooth/BluetoothDevice;
    .end local v4    # "_result":Z
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 99
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 100
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/ICarBluetoothUserService$Stub;->isBluetoothConnectionProxyAvailable(I)Z

    move-result v3

    .line 101
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 102
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    return v2

    .line 90
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p0}, Landroid/car/ICarBluetoothUserService$Stub;->closeBluetoothConnectionProxies()V

    .line 92
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 93
    return v2

    .line 83
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0}, Landroid/car/ICarBluetoothUserService$Stub;->setupBluetoothConnectionProxies()V

    .line 85
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 86
    return v2

    .line 78
    :cond_4
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 79
    return v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
