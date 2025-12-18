.class public abstract Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;
.super Landroid/os/Binder;
.source "ICarTrustAgentEnrollmentCallback.java"

# interfaces
.implements Landroid/car/trust/ICarTrustAgentEnrollmentCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/trust/ICarTrustAgentEnrollmentCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.trust.ICarTrustAgentEnrollmentCallback"

.field static final TRANSACTION_onAuthStringAvailable:I = 0x2

.field static final TRANSACTION_onEnrollmentHandshakeFailure:I = 0x1

.field static final TRANSACTION_onEscrowTokenActiveStateChanged:I = 0x5

.field static final TRANSACTION_onEscrowTokenAdded:I = 0x3

.field static final TRANSACTION_onEscrowTokenRemoved:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 60
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 61
    const-string v0, "android.car.trust.ICarTrustAgentEnrollmentCallback"

    invoke-virtual {p0, p0, v0}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 62
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/trust/ICarTrustAgentEnrollmentCallback;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 69
    if-nez p0, :cond_0

    .line 70
    const/4 v0, 0x0

    return-object v0

    .line 72
    :cond_0
    const-string v0, "android.car.trust.ICarTrustAgentEnrollmentCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 73
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/trust/ICarTrustAgentEnrollmentCallback;

    if-eqz v1, :cond_1

    .line 74
    move-object v1, v0

    check-cast v1, Landroid/car/trust/ICarTrustAgentEnrollmentCallback;

    return-object v1

    .line 76
    :cond_1
    new-instance v1, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/trust/ICarTrustAgentEnrollmentCallback;
    .locals 1

    .line 302
    sget-object v0, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/trust/ICarTrustAgentEnrollmentCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/trust/ICarTrustAgentEnrollmentCallback;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/trust/ICarTrustAgentEnrollmentCallback;

    .line 292
    sget-object v0, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/trust/ICarTrustAgentEnrollmentCallback;

    if-nez v0, :cond_1

    .line 295
    if-eqz p0, :cond_0

    .line 296
    sput-object p0, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/trust/ICarTrustAgentEnrollmentCallback;

    .line 297
    const/4 v0, 0x1

    return v0

    .line 299
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 293
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 80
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

    .line 84
    const-string v0, "android.car.trust.ICarTrustAgentEnrollmentCallback"

    .line 85
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_7

    const/4 v2, 0x2

    if-eq p1, v2, :cond_5

    const/4 v2, 0x3

    if-eq p1, v2, :cond_4

    const/4 v2, 0x4

    if-eq p1, v2, :cond_3

    const/4 v2, 0x5

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 150
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 89
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 90
    return v1

    .line 140
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 142
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 144
    .local v2, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_2

    move v4, v1

    goto :goto_0

    :cond_2
    const/4 v4, 0x0

    .line 145
    .local v4, "_arg1":Z
    :goto_0
    invoke-virtual {p0, v2, v3, v4}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;->onEscrowTokenActiveStateChanged(JZ)V

    .line 146
    return v1

    .line 132
    .end local v2    # "_arg0":J
    .end local v4    # "_arg1":Z
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 134
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 135
    .restart local v2    # "_arg0":J
    invoke-virtual {p0, v2, v3}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;->onEscrowTokenRemoved(J)V

    .line 136
    return v1

    .line 124
    .end local v2    # "_arg0":J
    :cond_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v2

    .line 127
    .restart local v2    # "_arg0":J
    invoke-virtual {p0, v2, v3}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;->onEscrowTokenAdded(J)V

    .line 128
    return v1

    .line 109
    .end local v2    # "_arg0":J
    :cond_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 111
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_6

    .line 112
    sget-object v2, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothDevice;

    .local v2, "_arg0":Landroid/bluetooth/BluetoothDevice;
    goto :goto_1

    .line 115
    .end local v2    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :cond_6
    const/4 v2, 0x0

    .line 118
    .restart local v2    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 119
    .local v3, "_arg1":Ljava/lang/String;
    invoke-virtual {p0, v2, v3}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;->onAuthStringAvailable(Landroid/bluetooth/BluetoothDevice;Ljava/lang/String;)V

    .line 120
    return v1

    .line 94
    .end local v2    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    .end local v3    # "_arg1":Ljava/lang/String;
    :cond_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_8

    .line 97
    sget-object v2, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/bluetooth/BluetoothDevice;

    .restart local v2    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    goto :goto_2

    .line 100
    .end local v2    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :cond_8
    const/4 v2, 0x0

    .line 103
    .restart local v2    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :goto_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 104
    .local v3, "_arg1":I
    invoke-virtual {p0, v2, v3}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;->onEnrollmentHandshakeFailure(Landroid/bluetooth/BluetoothDevice;I)V

    .line 105
    return v1
.end method
