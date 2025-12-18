.class public abstract Landroid/car/hardware/ICarSensorEventListener$Stub;
.super Landroid/os/Binder;
.source "ICarSensorEventListener.java"

# interfaces
.implements Landroid/car/hardware/ICarSensorEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/ICarSensorEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/ICarSensorEventListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.hardware.ICarSensorEventListener"

.field static final TRANSACTION_onSensorChanged:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 30
    const-string v0, "android.car.hardware.ICarSensorEventListener"

    invoke-virtual {p0, p0, v0}, Landroid/car/hardware/ICarSensorEventListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 31
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/hardware/ICarSensorEventListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 38
    if-nez p0, :cond_0

    .line 39
    const/4 v0, 0x0

    return-object v0

    .line 41
    :cond_0
    const-string v0, "android.car.hardware.ICarSensorEventListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 42
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/hardware/ICarSensorEventListener;

    if-eqz v1, :cond_1

    .line 43
    move-object v1, v0

    check-cast v1, Landroid/car/hardware/ICarSensorEventListener;

    return-object v1

    .line 45
    :cond_1
    new-instance v1, Landroid/car/hardware/ICarSensorEventListener$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/hardware/ICarSensorEventListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/hardware/ICarSensorEventListener;
    .locals 1

    .line 123
    sget-object v0, Landroid/car/hardware/ICarSensorEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/ICarSensorEventListener;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/hardware/ICarSensorEventListener;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/hardware/ICarSensorEventListener;

    .line 113
    sget-object v0, Landroid/car/hardware/ICarSensorEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/ICarSensorEventListener;

    if-nez v0, :cond_1

    .line 116
    if-eqz p0, :cond_0

    .line 117
    sput-object p0, Landroid/car/hardware/ICarSensorEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/ICarSensorEventListener;

    .line 118
    const/4 v0, 0x1

    return v0

    .line 120
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 114
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 49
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

    .line 53
    const-string v0, "android.car.hardware.ICarSensorEventListener"

    .line 54
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 71
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 58
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 59
    return v1

    .line 63
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 65
    sget-object v2, Landroid/car/hardware/CarSensorEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v2

    .line 66
    .local v2, "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/car/hardware/CarSensorEvent;>;"
    invoke-virtual {p0, v2}, Landroid/car/hardware/ICarSensorEventListener$Stub;->onSensorChanged(Ljava/util/List;)V

    .line 67
    return v1
.end method
