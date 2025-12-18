.class public abstract Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub;
.super Landroid/os/Binder;
.source "ICarDrivingStateChangeListener.java"

# interfaces
.implements Landroid/car/drivingstate/ICarDrivingStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/drivingstate/ICarDrivingStateChangeListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.drivingstate.ICarDrivingStateChangeListener"

.field static final TRANSACTION_onDrivingStateChanged:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 29
    const-string v0, "android.car.drivingstate.ICarDrivingStateChangeListener"

    invoke-virtual {p0, p0, v0}, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 30
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarDrivingStateChangeListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 37
    if-nez p0, :cond_0

    .line 38
    const/4 v0, 0x0

    return-object v0

    .line 40
    :cond_0
    const-string v0, "android.car.drivingstate.ICarDrivingStateChangeListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 41
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/drivingstate/ICarDrivingStateChangeListener;

    if-eqz v1, :cond_1

    .line 42
    move-object v1, v0

    check-cast v1, Landroid/car/drivingstate/ICarDrivingStateChangeListener;

    return-object v1

    .line 44
    :cond_1
    new-instance v1, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/drivingstate/ICarDrivingStateChangeListener;
    .locals 1

    .line 133
    sget-object v0, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarDrivingStateChangeListener;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/drivingstate/ICarDrivingStateChangeListener;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/drivingstate/ICarDrivingStateChangeListener;

    .line 123
    sget-object v0, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarDrivingStateChangeListener;

    if-nez v0, :cond_1

    .line 126
    if-eqz p0, :cond_0

    .line 127
    sput-object p0, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarDrivingStateChangeListener;

    .line 128
    const/4 v0, 0x1

    return v0

    .line 130
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 124
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 48
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 3
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 52
    const-string v0, "android.car.drivingstate.ICarDrivingStateChangeListener"

    .line 53
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 75
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 57
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 58
    return v1

    .line 62
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_2

    .line 65
    sget-object v2, Landroid/car/drivingstate/CarDrivingStateEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/drivingstate/CarDrivingStateEvent;

    .local v2, "_arg0":Landroid/car/drivingstate/CarDrivingStateEvent;
    goto :goto_0

    .line 68
    .end local v2    # "_arg0":Landroid/car/drivingstate/CarDrivingStateEvent;
    :cond_2
    const/4 v2, 0x0

    .line 70
    .restart local v2    # "_arg0":Landroid/car/drivingstate/CarDrivingStateEvent;
    :goto_0
    invoke-virtual {p0, v2}, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub;->onDrivingStateChanged(Landroid/car/drivingstate/CarDrivingStateEvent;)V

    .line 71
    return v1
.end method
