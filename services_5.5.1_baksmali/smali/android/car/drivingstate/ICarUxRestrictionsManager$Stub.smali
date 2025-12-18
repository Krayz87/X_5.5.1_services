.class public abstract Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;
.super Landroid/os/Binder;
.source "ICarUxRestrictionsManager.java"

# interfaces
.implements Landroid/car/drivingstate/ICarUxRestrictionsManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/drivingstate/ICarUxRestrictionsManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.drivingstate.ICarUxRestrictionsManager"

.field static final TRANSACTION_getConfigs:I = 0x6

.field static final TRANSACTION_getCurrentUxRestrictions:I = 0x3

.field static final TRANSACTION_getMappedPhysicalDisplayOfVirtualDisplay:I = 0xa

.field static final TRANSACTION_getRestrictionMode:I = 0xc

.field static final TRANSACTION_getStagedConfigs:I = 0x5

.field static final TRANSACTION_registerUxRestrictionsChangeListener:I = 0x1

.field static final TRANSACTION_reportVirtualDisplayToPhysicalDisplay:I = 0x9

.field static final TRANSACTION_saveUxRestrictionsConfigurationForNextBoot:I = 0x4

.field static final TRANSACTION_setRestrictionMode:I = 0xb

.field static final TRANSACTION_unregisterUxRestrictionsChangeListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 68
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 69
    const-string v0, "android.car.drivingstate.ICarUxRestrictionsManager"

    invoke-virtual {p0, p0, v0}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 70
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarUxRestrictionsManager;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 77
    if-nez p0, :cond_0

    .line 78
    const/4 v0, 0x0

    return-object v0

    .line 80
    :cond_0
    const-string v0, "android.car.drivingstate.ICarUxRestrictionsManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 81
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/drivingstate/ICarUxRestrictionsManager;

    if-eqz v1, :cond_1

    .line 82
    move-object v1, v0

    check-cast v1, Landroid/car/drivingstate/ICarUxRestrictionsManager;

    return-object v1

    .line 84
    :cond_1
    new-instance v1, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/drivingstate/ICarUxRestrictionsManager;
    .locals 1

    .line 462
    sget-object v0, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarUxRestrictionsManager;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/drivingstate/ICarUxRestrictionsManager;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/drivingstate/ICarUxRestrictionsManager;

    .line 452
    sget-object v0, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarUxRestrictionsManager;

    if-nez v0, :cond_1

    .line 455
    if-eqz p0, :cond_0

    .line 456
    sput-object p0, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarUxRestrictionsManager;

    .line 457
    const/4 v0, 0x1

    return v0

    .line 459
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 453
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 88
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

    .line 92
    const-string v0, "android.car.drivingstate.ICarUxRestrictionsManager"

    .line 93
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_1

    packed-switch p1, :pswitch_data_0

    packed-switch p1, :pswitch_data_1

    .line 205
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 197
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 198
    invoke-virtual {p0}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->getRestrictionMode()Ljava/lang/String;

    move-result-object v1

    .line 199
    .local v1, "_result":Ljava/lang/String;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 200
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 201
    return v2

    .line 187
    .end local v1    # "_result":Ljava/lang/String;
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 189
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 190
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v1}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->setRestrictionMode(Ljava/lang/String;)Z

    move-result v3

    .line 191
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 192
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 193
    return v2

    .line 177
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Z
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 179
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 180
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->getMappedPhysicalDisplayOfVirtualDisplay(I)I

    move-result v3

    .line 181
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 182
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 183
    return v2

    .line 164
    .end local v1    # "_arg0":I
    .end local v3    # "_result":I
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/os/IRemoteCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IRemoteCallback;

    move-result-object v1

    .line 168
    .local v1, "_arg0":Landroid/os/IRemoteCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 170
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 171
    .local v4, "_arg2":I
    invoke-virtual {p0, v1, v3, v4}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->reportVirtualDisplayToPhysicalDisplay(Landroid/os/IRemoteCallback;II)V

    .line 172
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 173
    return v2

    .line 156
    .end local v1    # "_arg0":Landroid/os/IRemoteCallback;
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":I
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 157
    invoke-virtual {p0}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->getConfigs()Ljava/util/List;

    move-result-object v1

    .line 158
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/drivingstate/CarUxRestrictionsConfiguration;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 159
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 160
    return v2

    .line 148
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/drivingstate/CarUxRestrictionsConfiguration;>;"
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 149
    invoke-virtual {p0}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->getStagedConfigs()Ljava/util/List;

    move-result-object v1

    .line 150
    .restart local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/drivingstate/CarUxRestrictionsConfiguration;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 151
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 152
    return v2

    .line 138
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/drivingstate/CarUxRestrictionsConfiguration;>;"
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 140
    sget-object v1, Landroid/car/drivingstate/CarUxRestrictionsConfiguration;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v1}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v1

    .line 141
    .local v1, "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/car/drivingstate/CarUxRestrictionsConfiguration;>;"
    invoke-virtual {p0, v1}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->saveUxRestrictionsConfigurationForNextBoot(Ljava/util/List;)Z

    move-result v3

    .line 142
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 143
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 144
    return v2

    .line 122
    .end local v1    # "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/car/drivingstate/CarUxRestrictionsConfiguration;>;"
    .end local v3    # "_result":Z
    :pswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 125
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->getCurrentUxRestrictions(I)Landroid/car/drivingstate/CarUxRestrictions;

    move-result-object v3

    .line 126
    .local v3, "_result":Landroid/car/drivingstate/CarUxRestrictions;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 127
    if-eqz v3, :cond_0

    .line 128
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 129
    invoke-virtual {v3, p3, v2}, Landroid/car/drivingstate/CarUxRestrictions;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 132
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    :goto_0
    return v2

    .line 113
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Landroid/car/drivingstate/CarUxRestrictions;
    :pswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 115
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;

    move-result-object v1

    .line 116
    .local v1, "_arg0":Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;
    invoke-virtual {p0, v1}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->unregisterUxRestrictionsChangeListener(Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;)V

    .line 117
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 118
    return v2

    .line 102
    .end local v1    # "_arg0":Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;
    :pswitch_9
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 104
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/drivingstate/ICarUxRestrictionsChangeListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;

    move-result-object v1

    .line 106
    .restart local v1    # "_arg0":Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 107
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/drivingstate/ICarUxRestrictionsManager$Stub;->registerUxRestrictionsChangeListener(Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;I)V

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    return v2

    .line 97
    .end local v1    # "_arg0":Landroid/car/drivingstate/ICarUxRestrictionsChangeListener;
    .end local v3    # "_arg1":I
    :cond_1
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 98
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x9
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
