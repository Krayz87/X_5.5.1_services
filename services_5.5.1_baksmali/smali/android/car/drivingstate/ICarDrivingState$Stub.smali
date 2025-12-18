.class public abstract Landroid/car/drivingstate/ICarDrivingState$Stub;
.super Landroid/os/Binder;
.source "ICarDrivingState.java"

# interfaces
.implements Landroid/car/drivingstate/ICarDrivingState;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/drivingstate/ICarDrivingState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/drivingstate/ICarDrivingState$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.drivingstate.ICarDrivingState"

.field static final TRANSACTION_getCurrentDrivingState:I = 0x3

.field static final TRANSACTION_injectDrivingState:I = 0x4

.field static final TRANSACTION_registerDrivingStateChangeListener:I = 0x1

.field static final TRANSACTION_unregisterDrivingStateChangeListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 41
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 42
    const-string v0, "android.car.drivingstate.ICarDrivingState"

    invoke-virtual {p0, p0, v0}, Landroid/car/drivingstate/ICarDrivingState$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 43
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarDrivingState;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 50
    if-nez p0, :cond_0

    .line 51
    const/4 v0, 0x0

    return-object v0

    .line 53
    :cond_0
    const-string v0, "android.car.drivingstate.ICarDrivingState"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 54
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/drivingstate/ICarDrivingState;

    if-eqz v1, :cond_1

    .line 55
    move-object v1, v0

    check-cast v1, Landroid/car/drivingstate/ICarDrivingState;

    return-object v1

    .line 57
    :cond_1
    new-instance v1, Landroid/car/drivingstate/ICarDrivingState$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/drivingstate/ICarDrivingState$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/drivingstate/ICarDrivingState;
    .locals 1

    .line 248
    sget-object v0, Landroid/car/drivingstate/ICarDrivingState$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarDrivingState;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/drivingstate/ICarDrivingState;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/drivingstate/ICarDrivingState;

    .line 238
    sget-object v0, Landroid/car/drivingstate/ICarDrivingState$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarDrivingState;

    if-nez v0, :cond_1

    .line 241
    if-eqz p0, :cond_0

    .line 242
    sput-object p0, Landroid/car/drivingstate/ICarDrivingState$Stub$Proxy;->sDefaultImpl:Landroid/car/drivingstate/ICarDrivingState;

    .line 243
    const/4 v0, 0x1

    return v0

    .line 245
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 239
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 61
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 4
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 65
    const-string v0, "android.car.drivingstate.ICarDrivingState"

    .line 66
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_6

    const/4 v2, 0x2

    if-eq p1, v2, :cond_5

    const/4 v2, 0x3

    if-eq p1, v2, :cond_3

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 121
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 70
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 71
    return v1

    .line 107
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 109
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_2

    .line 110
    sget-object v2, Landroid/car/drivingstate/CarDrivingStateEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/drivingstate/CarDrivingStateEvent;

    .local v2, "_arg0":Landroid/car/drivingstate/CarDrivingStateEvent;
    goto :goto_0

    .line 113
    .end local v2    # "_arg0":Landroid/car/drivingstate/CarDrivingStateEvent;
    :cond_2
    const/4 v2, 0x0

    .line 115
    .restart local v2    # "_arg0":Landroid/car/drivingstate/CarDrivingStateEvent;
    :goto_0
    invoke-virtual {p0, v2}, Landroid/car/drivingstate/ICarDrivingState$Stub;->injectDrivingState(Landroid/car/drivingstate/CarDrivingStateEvent;)V

    .line 116
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 117
    return v1

    .line 93
    .end local v2    # "_arg0":Landroid/car/drivingstate/CarDrivingStateEvent;
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p0}, Landroid/car/drivingstate/ICarDrivingState$Stub;->getCurrentDrivingState()Landroid/car/drivingstate/CarDrivingStateEvent;

    move-result-object v2

    .line 95
    .local v2, "_result":Landroid/car/drivingstate/CarDrivingStateEvent;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 96
    if-eqz v2, :cond_4

    .line 97
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 98
    invoke-virtual {v2, p3, v1}, Landroid/car/drivingstate/CarDrivingStateEvent;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1

    .line 101
    :cond_4
    const/4 v3, 0x0

    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 103
    :goto_1
    return v1

    .line 84
    .end local v2    # "_result":Landroid/car/drivingstate/CarDrivingStateEvent;
    :cond_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 86
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarDrivingStateChangeListener;

    move-result-object v2

    .line 87
    .local v2, "_arg0":Landroid/car/drivingstate/ICarDrivingStateChangeListener;
    invoke-virtual {p0, v2}, Landroid/car/drivingstate/ICarDrivingState$Stub;->unregisterDrivingStateChangeListener(Landroid/car/drivingstate/ICarDrivingStateChangeListener;)V

    .line 88
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 89
    return v1

    .line 75
    .end local v2    # "_arg0":Landroid/car/drivingstate/ICarDrivingStateChangeListener;
    :cond_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 77
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/car/drivingstate/ICarDrivingStateChangeListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/drivingstate/ICarDrivingStateChangeListener;

    move-result-object v2

    .line 78
    .restart local v2    # "_arg0":Landroid/car/drivingstate/ICarDrivingStateChangeListener;
    invoke-virtual {p0, v2}, Landroid/car/drivingstate/ICarDrivingState$Stub;->registerDrivingStateChangeListener(Landroid/car/drivingstate/ICarDrivingStateChangeListener;)V

    .line 79
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 80
    return v1
.end method
