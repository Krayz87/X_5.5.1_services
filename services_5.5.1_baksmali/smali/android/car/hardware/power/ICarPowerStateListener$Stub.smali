.class public abstract Landroid/car/hardware/power/ICarPowerStateListener$Stub;
.super Landroid/os/Binder;
.source "ICarPowerStateListener.java"

# interfaces
.implements Landroid/car/hardware/power/ICarPowerStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/power/ICarPowerStateListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/power/ICarPowerStateListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.hardware.power.ICarPowerStateListener"

.field static final TRANSACTION_onStateChanged:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 32
    const-string v0, "android.car.hardware.power.ICarPowerStateListener"

    invoke-virtual {p0, p0, v0}, Landroid/car/hardware/power/ICarPowerStateListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 33
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/hardware/power/ICarPowerStateListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 40
    if-nez p0, :cond_0

    .line 41
    const/4 v0, 0x0

    return-object v0

    .line 43
    :cond_0
    const-string v0, "android.car.hardware.power.ICarPowerStateListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 44
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/hardware/power/ICarPowerStateListener;

    if-eqz v1, :cond_1

    .line 45
    move-object v1, v0

    check-cast v1, Landroid/car/hardware/power/ICarPowerStateListener;

    return-object v1

    .line 47
    :cond_1
    new-instance v1, Landroid/car/hardware/power/ICarPowerStateListener$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/hardware/power/ICarPowerStateListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/hardware/power/ICarPowerStateListener;
    .locals 1

    .line 128
    sget-object v0, Landroid/car/hardware/power/ICarPowerStateListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/power/ICarPowerStateListener;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/hardware/power/ICarPowerStateListener;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/hardware/power/ICarPowerStateListener;

    .line 118
    sget-object v0, Landroid/car/hardware/power/ICarPowerStateListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/power/ICarPowerStateListener;

    if-nez v0, :cond_1

    .line 121
    if-eqz p0, :cond_0

    .line 122
    sput-object p0, Landroid/car/hardware/power/ICarPowerStateListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/power/ICarPowerStateListener;

    .line 123
    const/4 v0, 0x1

    return v0

    .line 125
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 119
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 51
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

    .line 55
    const-string v0, "android.car.hardware.power.ICarPowerStateListener"

    .line 56
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 73
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 60
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 61
    return v1

    .line 65
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 68
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/hardware/power/ICarPowerStateListener$Stub;->onStateChanged(I)V

    .line 69
    return v1
.end method
