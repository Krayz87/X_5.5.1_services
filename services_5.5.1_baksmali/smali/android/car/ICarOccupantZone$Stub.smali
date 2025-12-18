.class public abstract Landroid/car/ICarOccupantZone$Stub;
.super Landroid/os/Binder;
.source "ICarOccupantZone.java"

# interfaces
.implements Landroid/car/ICarOccupantZone;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ICarOccupantZone;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ICarOccupantZone$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ICarOccupantZone"

.field static final TRANSACTION_assignProfileUserToOccupantZone:I = 0xb

.field static final TRANSACTION_getAllDisplaysForOccupantZone:I = 0x3

.field static final TRANSACTION_getAllOccupantZones:I = 0x1

.field static final TRANSACTION_getAudioZoneIdForOccupant:I = 0x2

.field static final TRANSACTION_getDisplayForOccupant:I = 0x4

.field static final TRANSACTION_getDisplayType:I = 0x6

.field static final TRANSACTION_getOccupantForAudioZoneId:I = 0x5

.field static final TRANSACTION_getOccupantZoneIdForUserId:I = 0x8

.field static final TRANSACTION_getUserForOccupant:I = 0x7

.field static final TRANSACTION_registerCallback:I = 0x9

.field static final TRANSACTION_unregisterCallback:I = 0xa


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 64
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 65
    const-string v0, "android.car.ICarOccupantZone"

    invoke-virtual {p0, p0, v0}, Landroid/car/ICarOccupantZone$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 66
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ICarOccupantZone;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 73
    if-nez p0, :cond_0

    .line 74
    const/4 v0, 0x0

    return-object v0

    .line 76
    :cond_0
    const-string v0, "android.car.ICarOccupantZone"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 77
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/ICarOccupantZone;

    if-eqz v1, :cond_1

    .line 78
    move-object v1, v0

    check-cast v1, Landroid/car/ICarOccupantZone;

    return-object v1

    .line 80
    :cond_1
    new-instance v1, Landroid/car/ICarOccupantZone$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/ICarOccupantZone$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/ICarOccupantZone;
    .locals 1

    .line 493
    sget-object v0, Landroid/car/ICarOccupantZone$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarOccupantZone;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ICarOccupantZone;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/ICarOccupantZone;

    .line 483
    sget-object v0, Landroid/car/ICarOccupantZone$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarOccupantZone;

    if-nez v0, :cond_1

    .line 486
    if-eqz p0, :cond_0

    .line 487
    sput-object p0, Landroid/car/ICarOccupantZone$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarOccupantZone;

    .line 488
    const/4 v0, 0x1

    return v0

    .line 490
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 484
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 84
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

    .line 88
    const-string v0, "android.car.ICarOccupantZone"

    .line 89
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_1

    packed-switch p1, :pswitch_data_0

    .line 214
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 202
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 204
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 206
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 207
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/ICarOccupantZone$Stub;->assignProfileUserToOccupantZone(II)Z

    move-result v4

    .line 208
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 209
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 210
    return v2

    .line 193
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_result":Z
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 195
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/ICarOccupantZoneCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarOccupantZoneCallback;

    move-result-object v1

    .line 196
    .local v1, "_arg0":Landroid/car/ICarOccupantZoneCallback;
    invoke-virtual {p0, v1}, Landroid/car/ICarOccupantZone$Stub;->unregisterCallback(Landroid/car/ICarOccupantZoneCallback;)V

    .line 197
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 198
    return v2

    .line 184
    .end local v1    # "_arg0":Landroid/car/ICarOccupantZoneCallback;
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 186
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/ICarOccupantZoneCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarOccupantZoneCallback;

    move-result-object v1

    .line 187
    .restart local v1    # "_arg0":Landroid/car/ICarOccupantZoneCallback;
    invoke-virtual {p0, v1}, Landroid/car/ICarOccupantZone$Stub;->registerCallback(Landroid/car/ICarOccupantZoneCallback;)V

    .line 188
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 189
    return v2

    .line 174
    .end local v1    # "_arg0":Landroid/car/ICarOccupantZoneCallback;
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 176
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 177
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/ICarOccupantZone$Stub;->getOccupantZoneIdForUserId(I)I

    move-result v3

    .line 178
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 179
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 180
    return v2

    .line 164
    .end local v1    # "_arg0":I
    .end local v3    # "_result":I
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 166
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 167
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/ICarOccupantZone$Stub;->getUserForOccupant(I)I

    move-result v3

    .line 168
    .restart local v3    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 169
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 170
    return v2

    .line 154
    .end local v1    # "_arg0":I
    .end local v3    # "_result":I
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 156
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 157
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/ICarOccupantZone$Stub;->getDisplayType(I)I

    move-result v3

    .line 158
    .restart local v3    # "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 159
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 160
    return v2

    .line 138
    .end local v1    # "_arg0":I
    .end local v3    # "_result":I
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 140
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 141
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/ICarOccupantZone$Stub;->getOccupantForAudioZoneId(I)Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;

    move-result-object v3

    .line 142
    .local v3, "_result":Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 143
    if-eqz v3, :cond_0

    .line 144
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 145
    invoke-virtual {v3, p3, v2}, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 148
    :cond_0
    const/4 v4, 0x0

    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 150
    :goto_0
    return v2

    .line 126
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
    :pswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 128
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 130
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 131
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/ICarOccupantZone$Stub;->getDisplayForOccupant(II)I

    move-result v4

    .line 132
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 133
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 134
    return v2

    .line 116
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_result":I
    :pswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 118
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 119
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/ICarOccupantZone$Stub;->getAllDisplaysForOccupantZone(I)[I

    move-result-object v3

    .line 120
    .local v3, "_result":[I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 121
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 122
    return v2

    .line 106
    .end local v1    # "_arg0":I
    .end local v3    # "_result":[I
    :pswitch_9
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 108
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 109
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Landroid/car/ICarOccupantZone$Stub;->getAudioZoneIdForOccupant(I)I

    move-result v3

    .line 110
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 111
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 112
    return v2

    .line 98
    .end local v1    # "_arg0":I
    .end local v3    # "_result":I
    :pswitch_a
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 99
    invoke-virtual {p0}, Landroid/car/ICarOccupantZone$Stub;->getAllOccupantZones()Ljava/util/List;

    move-result-object v1

    .line 100
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 101
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 102
    return v2

    .line 93
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;>;"
    :cond_1
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 94
    return v2

    :pswitch_data_0
    .packed-switch 0x1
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
