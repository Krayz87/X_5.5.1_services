.class public abstract Landroid/car/vms/IVmsBrokerService$Stub;
.super Landroid/os/Binder;
.source "IVmsBrokerService.java"

# interfaces
.implements Landroid/car/vms/IVmsBrokerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/vms/IVmsBrokerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/vms/IVmsBrokerService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.vms.IVmsBrokerService"

.field static final TRANSACTION_getProviderInfo:I = 0x3

.field static final TRANSACTION_publishLargePacket:I = 0x9

.field static final TRANSACTION_publishPacket:I = 0x8

.field static final TRANSACTION_registerClient:I = 0x1

.field static final TRANSACTION_registerProvider:I = 0x6

.field static final TRANSACTION_setMonitoringEnabled:I = 0x5

.field static final TRANSACTION_setProviderOfferings:I = 0x7

.field static final TRANSACTION_setSubscriptions:I = 0x4

.field static final TRANSACTION_unregisterClient:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 66
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 67
    const-string v0, "android.car.vms.IVmsBrokerService"

    invoke-virtual {p0, p0, v0}, Landroid/car/vms/IVmsBrokerService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 68
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/vms/IVmsBrokerService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 75
    if-nez p0, :cond_0

    .line 76
    const/4 v0, 0x0

    return-object v0

    .line 78
    :cond_0
    const-string v0, "android.car.vms.IVmsBrokerService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 79
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/vms/IVmsBrokerService;

    if-eqz v1, :cond_1

    .line 80
    move-object v1, v0

    check-cast v1, Landroid/car/vms/IVmsBrokerService;

    return-object v1

    .line 82
    :cond_1
    new-instance v1, Landroid/car/vms/IVmsBrokerService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/vms/IVmsBrokerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/vms/IVmsBrokerService;
    .locals 1

    .line 523
    sget-object v0, Landroid/car/vms/IVmsBrokerService$Stub$Proxy;->sDefaultImpl:Landroid/car/vms/IVmsBrokerService;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/vms/IVmsBrokerService;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/vms/IVmsBrokerService;

    .line 513
    sget-object v0, Landroid/car/vms/IVmsBrokerService$Stub$Proxy;->sDefaultImpl:Landroid/car/vms/IVmsBrokerService;

    if-nez v0, :cond_1

    .line 516
    if-eqz p0, :cond_0

    .line 517
    sput-object p0, Landroid/car/vms/IVmsBrokerService$Stub$Proxy;->sDefaultImpl:Landroid/car/vms/IVmsBrokerService;

    .line 518
    const/4 v0, 0x1

    return v0

    .line 520
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 514
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 86
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 7
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 90
    const-string v0, "android.car.vms.IVmsBrokerService"

    .line 91
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_8

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 244
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 219
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 221
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 223
    .local v1, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 225
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_0

    .line 226
    sget-object v4, Landroid/car/vms/VmsLayer;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/car/vms/VmsLayer;

    .local v4, "_arg2":Landroid/car/vms/VmsLayer;
    goto :goto_0

    .line 229
    .end local v4    # "_arg2":Landroid/car/vms/VmsLayer;
    :cond_0
    const/4 v4, 0x0

    .line 232
    .restart local v4    # "_arg2":Landroid/car/vms/VmsLayer;
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-eqz v5, :cond_1

    .line 233
    sget-object v5, Landroid/os/SharedMemory;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v5, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/os/SharedMemory;

    .local v5, "_arg3":Landroid/os/SharedMemory;
    goto :goto_1

    .line 236
    .end local v5    # "_arg3":Landroid/os/SharedMemory;
    :cond_1
    const/4 v5, 0x0

    .line 238
    .restart local v5    # "_arg3":Landroid/os/SharedMemory;
    :goto_1
    invoke-virtual {p0, v1, v3, v4, v5}, Landroid/car/vms/IVmsBrokerService$Stub;->publishLargePacket(Landroid/os/IBinder;ILandroid/car/vms/VmsLayer;Landroid/os/SharedMemory;)V

    .line 239
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 240
    return v2

    .line 199
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/car/vms/VmsLayer;
    .end local v5    # "_arg3":Landroid/os/SharedMemory;
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 201
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 203
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 205
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_2

    .line 206
    sget-object v4, Landroid/car/vms/VmsLayer;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/car/vms/VmsLayer;

    .restart local v4    # "_arg2":Landroid/car/vms/VmsLayer;
    goto :goto_2

    .line 209
    .end local v4    # "_arg2":Landroid/car/vms/VmsLayer;
    :cond_2
    const/4 v4, 0x0

    .line 212
    .restart local v4    # "_arg2":Landroid/car/vms/VmsLayer;
    :goto_2
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v5

    .line 213
    .local v5, "_arg3":[B
    invoke-virtual {p0, v1, v3, v4, v5}, Landroid/car/vms/IVmsBrokerService$Stub;->publishPacket(Landroid/os/IBinder;ILandroid/car/vms/VmsLayer;[B)V

    .line 214
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 215
    return v2

    .line 186
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/car/vms/VmsLayer;
    .end local v5    # "_arg3":[B
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 188
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 190
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 192
    .restart local v3    # "_arg1":I
    sget-object v4, Landroid/car/vms/VmsLayerDependency;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v4}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v4

    .line 193
    .local v4, "_arg2":Ljava/util/List;, "Ljava/util/List<Landroid/car/vms/VmsLayerDependency;>;"
    invoke-virtual {p0, v1, v3, v4}, Landroid/car/vms/IVmsBrokerService$Stub;->setProviderOfferings(Landroid/os/IBinder;ILjava/util/List;)V

    .line 194
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 195
    return v2

    .line 169
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Ljava/util/List;, "Ljava/util/List<Landroid/car/vms/VmsLayerDependency;>;"
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 171
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 173
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_3

    .line 174
    sget-object v3, Landroid/car/vms/VmsProviderInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/vms/VmsProviderInfo;

    .local v3, "_arg1":Landroid/car/vms/VmsProviderInfo;
    goto :goto_3

    .line 177
    .end local v3    # "_arg1":Landroid/car/vms/VmsProviderInfo;
    :cond_3
    const/4 v3, 0x0

    .line 179
    .restart local v3    # "_arg1":Landroid/car/vms/VmsProviderInfo;
    :goto_3
    invoke-virtual {p0, v1, v3}, Landroid/car/vms/IVmsBrokerService$Stub;->registerProvider(Landroid/os/IBinder;Landroid/car/vms/VmsProviderInfo;)I

    move-result v4

    .line 180
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 181
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 182
    return v2

    .line 158
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v3    # "_arg1":Landroid/car/vms/VmsProviderInfo;
    .end local v4    # "_result":I
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 160
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 162
    .local v3, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_4

    move v1, v2

    .line 163
    .local v1, "_arg1":Z
    :cond_4
    invoke-virtual {p0, v3, v1}, Landroid/car/vms/IVmsBrokerService$Stub;->setMonitoringEnabled(Landroid/os/IBinder;Z)V

    .line 164
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 165
    return v2

    .line 147
    .end local v1    # "_arg1":Z
    .end local v3    # "_arg0":Landroid/os/IBinder;
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 151
    .local v1, "_arg0":Landroid/os/IBinder;
    sget-object v3, Landroid/car/vms/VmsAssociatedLayer;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 152
    .local v3, "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/car/vms/VmsAssociatedLayer;>;"
    invoke-virtual {p0, v1, v3}, Landroid/car/vms/IVmsBrokerService$Stub;->setSubscriptions(Landroid/os/IBinder;Ljava/util/List;)V

    .line 153
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 154
    return v2

    .line 129
    .end local v1    # "_arg0":Landroid/os/IBinder;
    .end local v3    # "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/car/vms/VmsAssociatedLayer;>;"
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 131
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 133
    .local v3, "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 134
    .local v4, "_arg1":I
    invoke-virtual {p0, v3, v4}, Landroid/car/vms/IVmsBrokerService$Stub;->getProviderInfo(Landroid/os/IBinder;I)Landroid/car/vms/VmsProviderInfo;

    move-result-object v5

    .line 135
    .local v5, "_result":Landroid/car/vms/VmsProviderInfo;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 136
    if-eqz v5, :cond_5

    .line 137
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 138
    invoke-virtual {v5, p3, v2}, Landroid/car/vms/VmsProviderInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_4

    .line 141
    :cond_5
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 143
    :goto_4
    return v2

    .line 120
    .end local v3    # "_arg0":Landroid/os/IBinder;
    .end local v4    # "_arg1":I
    .end local v5    # "_result":Landroid/car/vms/VmsProviderInfo;
    :pswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 122
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    .line 123
    .restart local v1    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p0, v1}, Landroid/car/vms/IVmsBrokerService$Stub;->unregisterClient(Landroid/os/IBinder;)V

    .line 124
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 125
    return v2

    .line 100
    .end local v1    # "_arg0":Landroid/os/IBinder;
    :pswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 102
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    .line 104
    .restart local v3    # "_arg0":Landroid/os/IBinder;
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/car/vms/IVmsClientCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/vms/IVmsClientCallback;

    move-result-object v4

    .line 106
    .local v4, "_arg1":Landroid/car/vms/IVmsClientCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v5

    if-eqz v5, :cond_6

    move v5, v2

    goto :goto_5

    :cond_6
    move v5, v1

    .line 107
    .local v5, "_arg2":Z
    :goto_5
    invoke-virtual {p0, v3, v4, v5}, Landroid/car/vms/IVmsBrokerService$Stub;->registerClient(Landroid/os/IBinder;Landroid/car/vms/IVmsClientCallback;Z)Landroid/car/vms/VmsRegistrationInfo;

    move-result-object v6

    .line 108
    .local v6, "_result":Landroid/car/vms/VmsRegistrationInfo;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    if-eqz v6, :cond_7

    .line 110
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 111
    invoke-virtual {v6, p3, v2}, Landroid/car/vms/VmsRegistrationInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_6

    .line 114
    :cond_7
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 116
    :goto_6
    return v2

    .line 95
    .end local v3    # "_arg0":Landroid/os/IBinder;
    .end local v4    # "_arg1":Landroid/car/vms/IVmsClientCallback;
    .end local v5    # "_arg2":Z
    .end local v6    # "_result":Landroid/car/vms/VmsRegistrationInfo;
    :cond_8
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 96
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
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
