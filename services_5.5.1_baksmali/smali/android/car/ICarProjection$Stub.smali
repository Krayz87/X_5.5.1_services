.class public abstract Landroid/car/ICarProjection$Stub;
.super Landroid/os/Binder;
.source "ICarProjection.java"

# interfaces
.implements Landroid/car/ICarProjection;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ICarProjection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ICarProjection$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ICarProjection"

.field static final TRANSACTION_getAvailableWifiChannels:I = 0xd

.field static final TRANSACTION_getProjectionOptions:I = 0xc

.field static final TRANSACTION_registerKeyEventHandler:I = 0x3

.field static final TRANSACTION_registerProjectionRunner:I = 0x1

.field static final TRANSACTION_registerProjectionStatusListener:I = 0xa

.field static final TRANSACTION_releaseBluetoothProfileInhibit:I = 0x8

.field static final TRANSACTION_requestBluetoothProfileInhibit:I = 0x7

.field static final TRANSACTION_startProjectionAccessPoint:I = 0x5

.field static final TRANSACTION_stopProjectionAccessPoint:I = 0x6

.field static final TRANSACTION_unregisterKeyEventHandler:I = 0x4

.field static final TRANSACTION_unregisterProjectionRunner:I = 0x2

.field static final TRANSACTION_unregisterProjectionStatusListener:I = 0xb

.field static final TRANSACTION_updateProjectionStatus:I = 0x9


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 102
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 103
    const-string v0, "android.car.ICarProjection"

    invoke-virtual {p0, p0, v0}, Landroid/car/ICarProjection$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 104
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ICarProjection;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 111
    if-nez p0, :cond_0

    .line 112
    const/4 v0, 0x0

    return-object v0

    .line 114
    :cond_0
    const-string v0, "android.car.ICarProjection"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 115
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/ICarProjection;

    if-eqz v1, :cond_1

    .line 116
    move-object v1, v0

    check-cast v1, Landroid/car/ICarProjection;

    return-object v1

    .line 118
    :cond_1
    new-instance v1, Landroid/car/ICarProjection$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/ICarProjection$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/ICarProjection;
    .locals 1

    .line 687
    sget-object v0, Landroid/car/ICarProjection$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarProjection;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ICarProjection;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/ICarProjection;

    .line 677
    sget-object v0, Landroid/car/ICarProjection$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarProjection;

    if-nez v0, :cond_1

    .line 680
    if-eqz p0, :cond_0

    .line 681
    sput-object p0, Landroid/car/ICarProjection$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarProjection;

    .line 682
    const/4 v0, 0x1

    return v0

    .line 684
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 678
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 122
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

    .line 126
    const-string v0, "android.car.ICarProjection"

    .line 127
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_7

    packed-switch p1, :pswitch_data_0

    .line 305
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 295
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 297
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 298
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/ICarProjection$Stub;->getAvailableWifiChannels(I)[I

    move-result-object v3

    .line 299
    .local v3, "_result":[I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 300
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 301
    return v2

    .line 281
    .end local v1    # "_arg0":I
    .end local v3    # "_result":[I
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 282
    invoke-virtual {p0}, Landroid/car/ICarProjection$Stub;->getProjectionOptions()Landroid/os/Bundle;

    move-result-object v1

    .line 283
    .local v1, "_result":Landroid/os/Bundle;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 284
    if-eqz v1, :cond_0

    .line 285
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 286
    invoke-virtual {v1, p3, v2}, Landroid/os/Bundle;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 289
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 291
    :goto_0
    return v2

    .line 272
    .end local v1    # "_result":Landroid/os/Bundle;
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 274
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/ICarProjectionStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarProjectionStatusListener;

    move-result-object v1

    .line 275
    .local v1, "_arg0":Landroid/car/ICarProjectionStatusListener;
    invoke-virtual {p0, v1}, Landroid/car/ICarProjection$Stub;->unregisterProjectionStatusListener(Landroid/car/ICarProjectionStatusListener;)V

    .line 276
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 277
    return v2

    .line 263
    .end local v1    # "_arg0":Landroid/car/ICarProjectionStatusListener;
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 265
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/ICarProjectionStatusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarProjectionStatusListener;

    move-result-object v1

    .line 266
    .restart local v1    # "_arg0":Landroid/car/ICarProjectionStatusListener;
    invoke-virtual {p0, v1}, Landroid/car/ICarProjection$Stub;->registerProjectionStatusListener(Landroid/car/ICarProjectionStatusListener;)V

    .line 267
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 268
    return v2

    .line 247
    .end local v1    # "_arg0":Landroid/car/ICarProjectionStatusListener;
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 249
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_1

    .line 250
    sget-object v1, Landroid/car/projection/ProjectionStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/projection/ProjectionStatus;

    .local v1, "_arg0":Landroid/car/projection/ProjectionStatus;
    goto :goto_1

    .line 253
    .end local v1    # "_arg0":Landroid/car/projection/ProjectionStatus;
    :cond_1
    const/4 v1, 0x0

    .line 256
    .restart local v1    # "_arg0":Landroid/car/projection/ProjectionStatus;
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 257
    .local v3, "_arg1":Landroid/os/IBinder;
    invoke-virtual {p0, v1, v3}, Landroid/car/ICarProjection$Stub;->updateProjectionStatus(Landroid/car/projection/ProjectionStatus;Landroid/os/IBinder;)V

    .line 258
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 259
    return v2

    .line 228
    .end local v1    # "_arg0":Landroid/car/projection/ProjectionStatus;
    .end local v3    # "_arg1":Landroid/os/IBinder;
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 230
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_2

    .line 231
    sget-object v1, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .local v1, "_arg0":Landroid/bluetooth/BluetoothDevice;
    goto :goto_2

    .line 234
    .end local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :cond_2
    const/4 v1, 0x0

    .line 237
    .restart local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :goto_2
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 239
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    .line 240
    .local v4, "_arg2":Landroid/os/IBinder;
    invoke-virtual {p0, v1, v3, v4}, Landroid/car/ICarProjection$Stub;->releaseBluetoothProfileInhibit(Landroid/bluetooth/BluetoothDevice;ILandroid/os/IBinder;)Z

    move-result v5

    .line 241
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 242
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 243
    return v2

    .line 209
    .end local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/IBinder;
    .end local v5    # "_result":Z
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 211
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_3

    .line 212
    sget-object v1, Landroid/bluetooth/BluetoothDevice;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/bluetooth/BluetoothDevice;

    .restart local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    goto :goto_3

    .line 215
    .end local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :cond_3
    const/4 v1, 0x0

    .line 218
    .restart local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    :goto_3
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 220
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    .line 221
    .restart local v4    # "_arg2":Landroid/os/IBinder;
    invoke-virtual {p0, v1, v3, v4}, Landroid/car/ICarProjection$Stub;->requestBluetoothProfileInhibit(Landroid/bluetooth/BluetoothDevice;ILandroid/os/IBinder;)Z

    move-result v5

    .line 222
    .restart local v5    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 223
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 224
    return v2

    .line 200
    .end local v1    # "_arg0":Landroid/bluetooth/BluetoothDevice;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/os/IBinder;
    .end local v5    # "_result":Z
    :pswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 202
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 203
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p0, v1}, Landroid/car/ICarProjection$Stub;->stopProjectionAccessPoint(Landroid/os/IBinder;)V

    .line 204
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 205
    return v2

    .line 184
    .end local v1    # "_arg0":Landroid/os/IBinder;
    :pswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_4

    .line 187
    sget-object v1, Landroid/os/Messenger;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Messenger;

    .local v1, "_arg0":Landroid/os/Messenger;
    goto :goto_4

    .line 190
    .end local v1    # "_arg0":Landroid/os/Messenger;
    :cond_4
    const/4 v1, 0x0

    .line 193
    .restart local v1    # "_arg0":Landroid/os/Messenger;
    :goto_4
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 194
    .local v3, "_arg1":Landroid/os/IBinder;
    invoke-virtual {p0, v1, v3}, Landroid/car/ICarProjection$Stub;->startProjectionAccessPoint(Landroid/os/Messenger;Landroid/os/IBinder;)V

    .line 195
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 196
    return v2

    .line 175
    .end local v1    # "_arg0":Landroid/os/Messenger;
    .end local v3    # "_arg1":Landroid/os/IBinder;
    :pswitch_9
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 177
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/ICarProjectionKeyEventHandler$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarProjectionKeyEventHandler;

    move-result-object v1

    .line 178
    .local v1, "_arg0":Landroid/car/ICarProjectionKeyEventHandler;
    invoke-virtual {p0, v1}, Landroid/car/ICarProjection$Stub;->unregisterKeyEventHandler(Landroid/car/ICarProjectionKeyEventHandler;)V

    .line 179
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 180
    return v2

    .line 164
    .end local v1    # "_arg0":Landroid/car/ICarProjectionKeyEventHandler;
    :pswitch_a
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/ICarProjectionKeyEventHandler$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarProjectionKeyEventHandler;

    move-result-object v1

    .line 168
    .restart local v1    # "_arg0":Landroid/car/ICarProjectionKeyEventHandler;
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v3

    .line 169
    .local v3, "_arg1":[B
    invoke-virtual {p0, v1, v3}, Landroid/car/ICarProjection$Stub;->registerKeyEventHandler(Landroid/car/ICarProjectionKeyEventHandler;[B)V

    .line 170
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 171
    return v2

    .line 150
    .end local v1    # "_arg0":Landroid/car/ICarProjectionKeyEventHandler;
    .end local v3    # "_arg1":[B
    :pswitch_b
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 152
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_5

    .line 153
    sget-object v1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    .local v1, "_arg0":Landroid/content/Intent;
    goto :goto_5

    .line 156
    .end local v1    # "_arg0":Landroid/content/Intent;
    :cond_5
    const/4 v1, 0x0

    .line 158
    .restart local v1    # "_arg0":Landroid/content/Intent;
    :goto_5
    invoke-virtual {p0, v1}, Landroid/car/ICarProjection$Stub;->unregisterProjectionRunner(Landroid/content/Intent;)V

    .line 159
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 160
    return v2

    .line 136
    .end local v1    # "_arg0":Landroid/content/Intent;
    :pswitch_c
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 138
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_6

    .line 139
    sget-object v1, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    .restart local v1    # "_arg0":Landroid/content/Intent;
    goto :goto_6

    .line 142
    .end local v1    # "_arg0":Landroid/content/Intent;
    :cond_6
    const/4 v1, 0x0

    .line 144
    .restart local v1    # "_arg0":Landroid/content/Intent;
    :goto_6
    invoke-virtual {p0, v1}, Landroid/car/ICarProjection$Stub;->registerProjectionRunner(Landroid/content/Intent;)V

    .line 145
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 146
    return v2

    .line 131
    .end local v1    # "_arg0":Landroid/content/Intent;
    :cond_7
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 132
    return v2

    :pswitch_data_0
    .packed-switch 0x1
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
