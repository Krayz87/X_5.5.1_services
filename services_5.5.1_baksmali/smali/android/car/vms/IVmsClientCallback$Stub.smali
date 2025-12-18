.class public abstract Landroid/car/vms/IVmsClientCallback$Stub;
.super Landroid/os/Binder;
.source "IVmsClientCallback.java"

# interfaces
.implements Landroid/car/vms/IVmsClientCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/vms/IVmsClientCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/vms/IVmsClientCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.vms.IVmsClientCallback"

.field static final TRANSACTION_onLargePacketReceived:I = 0x4

.field static final TRANSACTION_onLayerAvailabilityChanged:I = 0x1

.field static final TRANSACTION_onPacketReceived:I = 0x3

.field static final TRANSACTION_onSubscriptionStateChanged:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 39
    const-string v0, "android.car.vms.IVmsClientCallback"

    invoke-virtual {p0, p0, v0}, Landroid/car/vms/IVmsClientCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 40
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/vms/IVmsClientCallback;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 47
    if-nez p0, :cond_0

    .line 48
    const/4 v0, 0x0

    return-object v0

    .line 50
    :cond_0
    const-string v0, "android.car.vms.IVmsClientCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 51
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/vms/IVmsClientCallback;

    if-eqz v1, :cond_1

    .line 52
    move-object v1, v0

    check-cast v1, Landroid/car/vms/IVmsClientCallback;

    return-object v1

    .line 54
    :cond_1
    new-instance v1, Landroid/car/vms/IVmsClientCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/vms/IVmsClientCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/vms/IVmsClientCallback;
    .locals 1

    .line 274
    sget-object v0, Landroid/car/vms/IVmsClientCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/vms/IVmsClientCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/vms/IVmsClientCallback;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/vms/IVmsClientCallback;

    .line 264
    sget-object v0, Landroid/car/vms/IVmsClientCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/vms/IVmsClientCallback;

    if-nez v0, :cond_1

    .line 267
    if-eqz p0, :cond_0

    .line 268
    sput-object p0, Landroid/car/vms/IVmsClientCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/vms/IVmsClientCallback;

    .line 269
    const/4 v0, 0x1

    return v0

    .line 271
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 265
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 58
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

    .line 62
    const-string v0, "android.car.vms.IVmsClientCallback"

    .line 63
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_8

    const/4 v2, 0x2

    if-eq p1, v2, :cond_6

    const/4 v2, 0x3

    if-eq p1, v2, :cond_4

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 137
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 67
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 68
    return v1

    .line 115
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 117
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 119
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_2

    .line 120
    sget-object v3, Landroid/car/vms/VmsLayer;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/vms/VmsLayer;

    .local v3, "_arg1":Landroid/car/vms/VmsLayer;
    goto :goto_0

    .line 123
    .end local v3    # "_arg1":Landroid/car/vms/VmsLayer;
    :cond_2
    const/4 v3, 0x0

    .line 126
    .restart local v3    # "_arg1":Landroid/car/vms/VmsLayer;
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    if-eqz v4, :cond_3

    .line 127
    sget-object v4, Landroid/os/SharedMemory;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v4, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/SharedMemory;

    .local v4, "_arg2":Landroid/os/SharedMemory;
    goto :goto_1

    .line 130
    .end local v4    # "_arg2":Landroid/os/SharedMemory;
    :cond_3
    const/4 v4, 0x0

    .line 132
    .restart local v4    # "_arg2":Landroid/os/SharedMemory;
    :goto_1
    invoke-virtual {p0, v2, v3, v4}, Landroid/car/vms/IVmsClientCallback$Stub;->onLargePacketReceived(ILandroid/car/vms/VmsLayer;Landroid/os/SharedMemory;)V

    .line 133
    return v1

    .line 98
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/car/vms/VmsLayer;
    .end local v4    # "_arg2":Landroid/os/SharedMemory;
    :cond_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 102
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_5

    .line 103
    sget-object v3, Landroid/car/vms/VmsLayer;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/car/vms/VmsLayer;

    .restart local v3    # "_arg1":Landroid/car/vms/VmsLayer;
    goto :goto_2

    .line 106
    .end local v3    # "_arg1":Landroid/car/vms/VmsLayer;
    :cond_5
    const/4 v3, 0x0

    .line 109
    .restart local v3    # "_arg1":Landroid/car/vms/VmsLayer;
    :goto_2
    invoke-virtual {p2}, Landroid/os/Parcel;->createByteArray()[B

    move-result-object v4

    .line 110
    .local v4, "_arg2":[B
    invoke-virtual {p0, v2, v3, v4}, Landroid/car/vms/IVmsClientCallback$Stub;->onPacketReceived(ILandroid/car/vms/VmsLayer;[B)V

    .line 111
    return v1

    .line 85
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":Landroid/car/vms/VmsLayer;
    .end local v4    # "_arg2":[B
    :cond_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 87
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_7

    .line 88
    sget-object v2, Landroid/car/vms/VmsSubscriptionState;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/vms/VmsSubscriptionState;

    .local v2, "_arg0":Landroid/car/vms/VmsSubscriptionState;
    goto :goto_3

    .line 91
    .end local v2    # "_arg0":Landroid/car/vms/VmsSubscriptionState;
    :cond_7
    const/4 v2, 0x0

    .line 93
    .restart local v2    # "_arg0":Landroid/car/vms/VmsSubscriptionState;
    :goto_3
    invoke-virtual {p0, v2}, Landroid/car/vms/IVmsClientCallback$Stub;->onSubscriptionStateChanged(Landroid/car/vms/VmsSubscriptionState;)V

    .line 94
    return v1

    .line 72
    .end local v2    # "_arg0":Landroid/car/vms/VmsSubscriptionState;
    :cond_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_9

    .line 75
    sget-object v2, Landroid/car/vms/VmsAvailableLayers;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/vms/VmsAvailableLayers;

    .local v2, "_arg0":Landroid/car/vms/VmsAvailableLayers;
    goto :goto_4

    .line 78
    .end local v2    # "_arg0":Landroid/car/vms/VmsAvailableLayers;
    :cond_9
    const/4 v2, 0x0

    .line 80
    .restart local v2    # "_arg0":Landroid/car/vms/VmsAvailableLayers;
    :goto_4
    invoke-virtual {p0, v2}, Landroid/car/vms/IVmsClientCallback$Stub;->onLayerAvailabilityChanged(Landroid/car/vms/VmsAvailableLayers;)V

    .line 81
    return v1
.end method
