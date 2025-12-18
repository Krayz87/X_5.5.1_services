.class public abstract Landroid/car/trust/ICarTrustAgentEnrollment$Stub;
.super Landroid/os/Binder;
.source "ICarTrustAgentEnrollment.java"

# interfaces
.implements Landroid/car/trust/ICarTrustAgentEnrollment;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/trust/ICarTrustAgentEnrollment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/trust/ICarTrustAgentEnrollment$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.trust.ICarTrustAgentEnrollment"

.field static final TRANSACTION_enrollmentHandshakeAccepted:I = 0x3

.field static final TRANSACTION_getEnrolledDeviceInfosForUser:I = 0xa

.field static final TRANSACTION_isEscrowTokenActive:I = 0x5

.field static final TRANSACTION_registerBleCallback:I = 0xd

.field static final TRANSACTION_registerEnrollmentCallback:I = 0xb

.field static final TRANSACTION_removeAllTrustedDevices:I = 0x7

.field static final TRANSACTION_removeEscrowToken:I = 0x6

.field static final TRANSACTION_setTrustedDeviceEnrollmentEnabled:I = 0x8

.field static final TRANSACTION_setTrustedDeviceUnlockEnabled:I = 0x9

.field static final TRANSACTION_startEnrollmentAdvertising:I = 0x1

.field static final TRANSACTION_stopEnrollmentAdvertising:I = 0x2

.field static final TRANSACTION_terminateEnrollmentHandshake:I = 0x4

.field static final TRANSACTION_unregisterBleCallback:I = 0xe

.field static final TRANSACTION_unregisterEnrollmentCallback:I = 0xc


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 73
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 74
    const-string v0, "android.car.trust.ICarTrustAgentEnrollment"

    invoke-virtual {p0, p0, v0}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 75
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/trust/ICarTrustAgentEnrollment;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 82
    if-nez p0, :cond_0

    .line 83
    const/4 v0, 0x0

    return-object v0

    .line 85
    :cond_0
    const-string v0, "android.car.trust.ICarTrustAgentEnrollment"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 86
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/trust/ICarTrustAgentEnrollment;

    if-eqz v1, :cond_1

    .line 87
    move-object v1, v0

    check-cast v1, Landroid/car/trust/ICarTrustAgentEnrollment;

    return-object v1

    .line 89
    :cond_1
    new-instance v1, Landroid/car/trust/ICarTrustAgentEnrollment$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/trust/ICarTrustAgentEnrollment;
    .locals 1

    .line 562
    sget-object v0, Landroid/car/trust/ICarTrustAgentEnrollment$Stub$Proxy;->sDefaultImpl:Landroid/car/trust/ICarTrustAgentEnrollment;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/trust/ICarTrustAgentEnrollment;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/trust/ICarTrustAgentEnrollment;

    .line 552
    sget-object v0, Landroid/car/trust/ICarTrustAgentEnrollment$Stub$Proxy;->sDefaultImpl:Landroid/car/trust/ICarTrustAgentEnrollment;

    if-nez v0, :cond_1

    .line 555
    if-eqz p0, :cond_0

    .line 556
    sput-object p0, Landroid/car/trust/ICarTrustAgentEnrollment$Stub$Proxy;->sDefaultImpl:Landroid/car/trust/ICarTrustAgentEnrollment;

    .line 557
    const/4 v0, 0x1

    return v0

    .line 559
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 553
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 93
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 6
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 97
    const-string v0, "android.car.trust.ICarTrustAgentEnrollment"

    .line 98
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 238
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 229
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 231
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/trust/ICarTrustAgentBleCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/trust/ICarTrustAgentBleCallback;

    move-result-object v1

    .line 232
    .local v1, "_arg0":Landroid/car/trust/ICarTrustAgentBleCallback;
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->unregisterBleCallback(Landroid/car/trust/ICarTrustAgentBleCallback;)V

    .line 233
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 234
    return v2

    .line 220
    .end local v1    # "_arg0":Landroid/car/trust/ICarTrustAgentBleCallback;
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 222
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/trust/ICarTrustAgentBleCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/trust/ICarTrustAgentBleCallback;

    move-result-object v1

    .line 223
    .restart local v1    # "_arg0":Landroid/car/trust/ICarTrustAgentBleCallback;
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->registerBleCallback(Landroid/car/trust/ICarTrustAgentBleCallback;)V

    .line 224
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 225
    return v2

    .line 211
    .end local v1    # "_arg0":Landroid/car/trust/ICarTrustAgentBleCallback;
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 213
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/trust/ICarTrustAgentEnrollmentCallback;

    move-result-object v1

    .line 214
    .local v1, "_arg0":Landroid/car/trust/ICarTrustAgentEnrollmentCallback;
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->unregisterEnrollmentCallback(Landroid/car/trust/ICarTrustAgentEnrollmentCallback;)V

    .line 215
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 216
    return v2

    .line 202
    .end local v1    # "_arg0":Landroid/car/trust/ICarTrustAgentEnrollmentCallback;
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 204
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/trust/ICarTrustAgentEnrollmentCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/trust/ICarTrustAgentEnrollmentCallback;

    move-result-object v1

    .line 205
    .restart local v1    # "_arg0":Landroid/car/trust/ICarTrustAgentEnrollmentCallback;
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->registerEnrollmentCallback(Landroid/car/trust/ICarTrustAgentEnrollmentCallback;)V

    .line 206
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 207
    return v2

    .line 192
    .end local v1    # "_arg0":Landroid/car/trust/ICarTrustAgentEnrollmentCallback;
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 194
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 195
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->getEnrolledDeviceInfosForUser(I)Ljava/util/List;

    move-result-object v3

    .line 196
    .local v3, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/trust/TrustedDeviceInfo;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 197
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 198
    return v2

    .line 183
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/trust/TrustedDeviceInfo;>;"
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 185
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_0

    move v1, v2

    .line 186
    .local v1, "_arg0":Z
    :cond_0
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->setTrustedDeviceUnlockEnabled(Z)V

    .line 187
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 188
    return v2

    .line 174
    .end local v1    # "_arg0":Z
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 176
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_1

    move v1, v2

    .line 177
    .restart local v1    # "_arg0":Z
    :cond_1
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->setTrustedDeviceEnrollmentEnabled(Z)V

    .line 178
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 179
    return v2

    .line 165
    .end local v1    # "_arg0":Z
    :pswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 167
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 168
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->removeAllTrustedDevices(I)V

    .line 169
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 170
    return v2

    .line 154
    .end local v1    # "_arg0":I
    :pswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 156
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 158
    .local v3, "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 159
    .local v1, "_arg1":I
    invoke-virtual {p0, v3, v4, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->removeEscrowToken(JI)V

    .line 160
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 161
    return v2

    .line 142
    .end local v1    # "_arg1":I
    .end local v3    # "_arg0":J
    :pswitch_9
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 146
    .restart local v3    # "_arg0":J
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 147
    .restart local v1    # "_arg1":I
    invoke-virtual {p0, v3, v4, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->isEscrowTokenActive(JI)Z

    move-result v5

    .line 148
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 149
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    return v2

    .line 135
    .end local v1    # "_arg1":I
    .end local v3    # "_arg0":J
    .end local v5    # "_result":Z
    :pswitch_a
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p0}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->terminateEnrollmentHandshake()V

    .line 137
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 138
    return v2

    .line 121
    :pswitch_b
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 123
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_2

    .line 124
    sget-object v1, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .local v1, "_arg0":Landroid/bluetooth/BluetoothDevice;
    goto :goto_0

    .line 127
    .end local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :cond_2
    const/4 v1, 0x0

    .line 129
    .restart local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :goto_0
    invoke-virtual {p0, v1}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->enrollmentHandshakeAccepted(Landroid/bluetooth/BluetoothDevice;)V

    .line 130
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 131
    return v2

    .line 114
    .end local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :pswitch_c
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p0}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->stopEnrollmentAdvertising()V

    .line 116
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 117
    return v2

    .line 107
    :pswitch_d
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 108
    invoke-virtual {p0}, Landroid/car/trust/ICarTrustAgentEnrollment$Stub;->startEnrollmentAdvertising()V

    .line 109
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 110
    return v2

    .line 102
    :cond_3
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 103
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
