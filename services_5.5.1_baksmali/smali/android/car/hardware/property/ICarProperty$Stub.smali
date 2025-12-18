.class public abstract Landroid/car/hardware/property/ICarProperty$Stub;
.super Landroid/os/Binder;
.source "ICarProperty.java"

# interfaces
.implements Landroid/car/hardware/property/ICarProperty;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/property/ICarProperty;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/property/ICarProperty$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.hardware.property.ICarProperty"

.field static final TRANSACTION_applyProfileData:I = 0xc

.field static final TRANSACTION_getProfileData:I = 0xd

.field static final TRANSACTION_getProperty:I = 0x4

.field static final TRANSACTION_getPropertyList:I = 0x3

.field static final TRANSACTION_getPropertyStatus:I = 0x9

.field static final TRANSACTION_getReadPermission:I = 0x6

.field static final TRANSACTION_getWritePermission:I = 0x7

.field static final TRANSACTION_loginProfile:I = 0xf

.field static final TRANSACTION_registerCallback:I = 0x10

.field static final TRANSACTION_registerListener:I = 0x1

.field static final TRANSACTION_registerSettingListener:I = 0xa

.field static final TRANSACTION_resetProfileData:I = 0xe

.field static final TRANSACTION_setProperty:I = 0x5

.field static final TRANSACTION_setPropertyZk:I = 0x8

.field static final TRANSACTION_unregisterCallback:I = 0x11

.field static final TRANSACTION_unregisterListener:I = 0x2

.field static final TRANSACTION_unregisterSettingListener:I = 0xb


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 84
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 85
    const-string v0, "android.car.hardware.property.ICarProperty"

    invoke-virtual {p0, p0, v0}, Landroid/car/hardware/property/ICarProperty$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 86
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarProperty;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 93
    if-nez p0, :cond_0

    .line 94
    const/4 v0, 0x0

    return-object v0

    .line 96
    :cond_0
    const-string v0, "android.car.hardware.property.ICarProperty"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 97
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/hardware/property/ICarProperty;

    if-eqz v1, :cond_1

    .line 98
    move-object v1, v0

    check-cast v1, Landroid/car/hardware/property/ICarProperty;

    return-object v1

    .line 100
    :cond_1
    new-instance v1, Landroid/car/hardware/property/ICarProperty$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/hardware/property/ICarProperty$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/hardware/property/ICarProperty;
    .locals 1

    .line 724
    sget-object v0, Landroid/car/hardware/property/ICarProperty$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/property/ICarProperty;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/hardware/property/ICarProperty;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/hardware/property/ICarProperty;

    .line 714
    sget-object v0, Landroid/car/hardware/property/ICarProperty$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/property/ICarProperty;

    if-nez v0, :cond_1

    .line 717
    if-eqz p0, :cond_0

    .line 718
    sput-object p0, Landroid/car/hardware/property/ICarProperty$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/property/ICarProperty;

    .line 719
    const/4 v0, 0x1

    return v0

    .line 721
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 715
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 104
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

    .line 108
    const-string v0, "android.car.hardware.property.ICarProperty"

    .line 109
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_3

    packed-switch p1, :pswitch_data_0

    .line 308
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 299
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 301
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

    move-result-object v1

    .line 302
    .local v1, "_arg0":Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->unregisterCallback(Landroid/car/hardware/property/ICarPropertyCallbackEventListener;)V

    .line 303
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 304
    return v2

    .line 290
    .end local v1    # "_arg0":Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 292
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/hardware/property/ICarPropertyCallbackEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarPropertyCallbackEventListener;

    move-result-object v1

    .line 293
    .restart local v1    # "_arg0":Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->registerCallback(Landroid/car/hardware/property/ICarPropertyCallbackEventListener;)V

    .line 294
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 295
    return v2

    .line 280
    .end local v1    # "_arg0":Landroid/car/hardware/property/ICarPropertyCallbackEventListener;
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 282
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 283
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->loginProfile(I)Z

    move-result v3

    .line 284
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 285
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 286
    return v2

    .line 270
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 272
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 273
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->resetProfileData(I)Z

    move-result v3

    .line 274
    .restart local v3    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 275
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 276
    return v2

    .line 260
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 262
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 263
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->getProfileData(I)[I

    move-result-object v3

    .line 264
    .local v3, "_result":[I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 265
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 266
    return v2

    .line 248
    .end local v1    # "_arg0":I
    .end local v3    # "_result":[I
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 250
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 252
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 253
    .local v3, "_arg1":[I
    invoke-virtual {p0, v1, v3}, Landroid/car/hardware/property/ICarProperty$Stub;->applyProfileData(I[I)Z

    move-result v4

    .line 254
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 255
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 256
    return v2

    .line 239
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    .end local v4    # "_result":Z
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 241
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    move-result-object v1

    .line 242
    .local v1, "_arg0":Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->unregisterSettingListener(Landroid/car/hardware/property/ICarSettingPropertyEventListener;)V

    .line 243
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 244
    return v2

    .line 230
    .end local v1    # "_arg0":Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    :pswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 232
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    move-result-object v1

    .line 233
    .restart local v1    # "_arg0":Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->registerSettingListener(Landroid/car/hardware/property/ICarSettingPropertyEventListener;)V

    .line 234
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 235
    return v2

    .line 218
    .end local v1    # "_arg0":Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    :pswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 220
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 222
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 223
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/hardware/property/ICarProperty$Stub;->getPropertyStatus(II)I

    move-result v4

    .line 224
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 225
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 226
    return v2

    .line 204
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_result":I
    :pswitch_9
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 206
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_0

    .line 207
    sget-object v1, Landroid/car/hardware/CarPropertyValue;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/hardware/CarPropertyValue;

    .local v1, "_arg0":Landroid/car/hardware/CarPropertyValue;
    goto :goto_0

    .line 210
    .end local v1    # "_arg0":Landroid/car/hardware/CarPropertyValue;
    :cond_0
    const/4 v1, 0x0

    .line 212
    .restart local v1    # "_arg0":Landroid/car/hardware/CarPropertyValue;
    :goto_0
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->setPropertyZk(Landroid/car/hardware/CarPropertyValue;)V

    .line 213
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 214
    return v2

    .line 194
    .end local v1    # "_arg0":Landroid/car/hardware/CarPropertyValue;
    :pswitch_a
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 196
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 197
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->getWritePermission(I)Ljava/lang/String;

    move-result-object v3

    .line 198
    .local v3, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 199
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 200
    return v2

    .line 184
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Ljava/lang/String;
    :pswitch_b
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 187
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/hardware/property/ICarProperty$Stub;->getReadPermission(I)Ljava/lang/String;

    move-result-object v3

    .line 188
    .restart local v3    # "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 189
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 190
    return v2

    .line 168
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Ljava/lang/String;
    :pswitch_c
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 170
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_1

    .line 171
    sget-object v1, Landroid/car/hardware/CarPropertyValue;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/hardware/CarPropertyValue;

    .local v1, "_arg0":Landroid/car/hardware/CarPropertyValue;
    goto :goto_1

    .line 174
    .end local v1    # "_arg0":Landroid/car/hardware/CarPropertyValue;
    :cond_1
    const/4 v1, 0x0

    .line 177
    .restart local v1    # "_arg0":Landroid/car/hardware/CarPropertyValue;
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/car/hardware/property/ICarPropertyEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarPropertyEventListener;

    move-result-object v3

    .line 178
    .local v3, "_arg1":Landroid/car/hardware/property/ICarPropertyEventListener;
    invoke-virtual {p0, v1, v3}, Landroid/car/hardware/property/ICarProperty$Stub;->setProperty(Landroid/car/hardware/CarPropertyValue;Landroid/car/hardware/property/ICarPropertyEventListener;)V

    .line 179
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 180
    return v2

    .line 150
    .end local v1    # "_arg0":Landroid/car/hardware/CarPropertyValue;
    .end local v3    # "_arg1":Landroid/car/hardware/property/ICarPropertyEventListener;
    :pswitch_d
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 152
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 154
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 155
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/hardware/property/ICarProperty$Stub;->getProperty(II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v4

    .line 156
    .local v4, "_result":Landroid/car/hardware/CarPropertyValue;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 157
    if-eqz v4, :cond_2

    .line 158
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    invoke-virtual {v4, p3, v2}, Landroid/car/hardware/CarPropertyValue;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_2

    .line 162
    :cond_2
    const/4 v5, 0x0

    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 164
    :goto_2
    return v2

    .line 142
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_result":Landroid/car/hardware/CarPropertyValue;
    :pswitch_e
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 143
    invoke-virtual {p0}, Landroid/car/hardware/property/ICarProperty$Stub;->getPropertyList()Ljava/util/List;

    move-result-object v1

    .line 144
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/hardware/CarPropertyConfig;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 145
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 146
    return v2

    .line 131
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/hardware/CarPropertyConfig;>;"
    :pswitch_f
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 133
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 135
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/car/hardware/property/ICarPropertyEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarPropertyEventListener;

    move-result-object v3

    .line 136
    .local v3, "_arg1":Landroid/car/hardware/property/ICarPropertyEventListener;
    invoke-virtual {p0, v1, v3}, Landroid/car/hardware/property/ICarProperty$Stub;->unregisterListener(ILandroid/car/hardware/property/ICarPropertyEventListener;)V

    .line 137
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 138
    return v2

    .line 118
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Landroid/car/hardware/property/ICarPropertyEventListener;
    :pswitch_10
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 120
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 122
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readFloat()F

    move-result v3

    .line 124
    .local v3, "_arg1":F
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/car/hardware/property/ICarPropertyEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarPropertyEventListener;

    move-result-object v4

    .line 125
    .local v4, "_arg2":Landroid/car/hardware/property/ICarPropertyEventListener;
    invoke-virtual {p0, v1, v3, v4}, Landroid/car/hardware/property/ICarProperty$Stub;->registerListener(IFLandroid/car/hardware/property/ICarPropertyEventListener;)V

    .line 126
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 127
    return v2

    .line 113
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":F
    .end local v4    # "_arg2":Landroid/car/hardware/property/ICarPropertyEventListener;
    :cond_3
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 114
    return v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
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
