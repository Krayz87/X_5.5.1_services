.class public abstract Landroid/car/ILocationManagerProxy$Stub;
.super Landroid/os/Binder;
.source "ILocationManagerProxy.java"

# interfaces
.implements Landroid/car/ILocationManagerProxy;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ILocationManagerProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ILocationManagerProxy$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ILocationManagerProxy"

.field static final TRANSACTION_getLastKnownLocation:I = 0x3

.field static final TRANSACTION_injectLocation:I = 0x2

.field static final TRANSACTION_isLocationEnabled:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 35
    const-string v0, "android.car.ILocationManagerProxy"

    invoke-virtual {p0, p0, v0}, Landroid/car/ILocationManagerProxy$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 36
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ILocationManagerProxy;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 43
    if-nez p0, :cond_0

    .line 44
    const/4 v0, 0x0

    return-object v0

    .line 46
    :cond_0
    const-string v0, "android.car.ILocationManagerProxy"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 47
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/ILocationManagerProxy;

    if-eqz v1, :cond_1

    .line 48
    move-object v1, v0

    check-cast v1, Landroid/car/ILocationManagerProxy;

    return-object v1

    .line 50
    :cond_1
    new-instance v1, Landroid/car/ILocationManagerProxy$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/ILocationManagerProxy$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/ILocationManagerProxy;
    .locals 1

    .line 218
    sget-object v0, Landroid/car/ILocationManagerProxy$Stub$Proxy;->sDefaultImpl:Landroid/car/ILocationManagerProxy;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ILocationManagerProxy;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/ILocationManagerProxy;

    .line 208
    sget-object v0, Landroid/car/ILocationManagerProxy$Stub$Proxy;->sDefaultImpl:Landroid/car/ILocationManagerProxy;

    if-nez v0, :cond_1

    .line 211
    if-eqz p0, :cond_0

    .line 212
    sput-object p0, Landroid/car/ILocationManagerProxy$Stub$Proxy;->sDefaultImpl:Landroid/car/ILocationManagerProxy;

    .line 213
    const/4 v0, 0x1

    return v0

    .line 215
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 209
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 54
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

    .line 58
    const-string v0, "android.car.ILocationManagerProxy"

    .line 59
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_5

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 107
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 63
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 64
    return v1

    .line 91
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 94
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v2}, Landroid/car/ILocationManagerProxy$Stub;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v3

    .line 95
    .local v3, "_result":Landroid/location/Location;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 96
    if-eqz v3, :cond_2

    .line 97
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    invoke-virtual {v3, p3, v1}, Landroid/location/Location;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 101
    :cond_2
    const/4 v4, 0x0

    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    :goto_0
    return v1

    .line 76
    .end local v2    # "_arg0":Ljava/lang/String;
    .end local v3    # "_result":Landroid/location/Location;
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_4

    .line 79
    sget-object v2, Landroid/location/Location;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/location/Location;

    .local v2, "_arg0":Landroid/location/Location;
    goto :goto_1

    .line 82
    .end local v2    # "_arg0":Landroid/location/Location;
    :cond_4
    const/4 v2, 0x0

    .line 84
    .restart local v2    # "_arg0":Landroid/location/Location;
    :goto_1
    invoke-virtual {p0, v2}, Landroid/car/ILocationManagerProxy$Stub;->injectLocation(Landroid/location/Location;)Z

    move-result v3

    .line 85
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 86
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 87
    return v1

    .line 68
    .end local v2    # "_arg0":Landroid/location/Location;
    .end local v3    # "_result":Z
    :cond_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p0}, Landroid/car/ILocationManagerProxy$Stub;->isLocationEnabled()Z

    move-result v2

    .line 70
    .local v2, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 71
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 72
    return v1
.end method
