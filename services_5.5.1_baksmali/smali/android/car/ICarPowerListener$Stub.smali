.class public abstract Landroid/car/ICarPowerListener$Stub;
.super Landroid/os/Binder;
.source "ICarPowerListener.java"

# interfaces
.implements Landroid/car/ICarPowerListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ICarPowerListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ICarPowerListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ICarPowerListener"

.field static final TRANSACTION_onPowerCarModeStateChanged:I = 0x3

.field static final TRANSACTION_onPowerSysStateChangeComplete:I = 0x2

.field static final TRANSACTION_onPowerSysStateChangeStart:I = 0x1

.field static final TRANSACTION_onPowerUsageModeStateChanged:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 35
    const-string v0, "android.car.ICarPowerListener"

    invoke-virtual {p0, p0, v0}, Landroid/car/ICarPowerListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 36
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ICarPowerListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 43
    if-nez p0, :cond_0

    .line 44
    const/4 v0, 0x0

    return-object v0

    .line 46
    :cond_0
    const-string v0, "android.car.ICarPowerListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 47
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/ICarPowerListener;

    if-eqz v1, :cond_1

    .line 48
    move-object v1, v0

    check-cast v1, Landroid/car/ICarPowerListener;

    return-object v1

    .line 50
    :cond_1
    new-instance v1, Landroid/car/ICarPowerListener$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/ICarPowerListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/ICarPowerListener;
    .locals 1

    .line 203
    sget-object v0, Landroid/car/ICarPowerListener$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarPowerListener;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ICarPowerListener;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/ICarPowerListener;

    .line 193
    sget-object v0, Landroid/car/ICarPowerListener$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarPowerListener;

    if-nez v0, :cond_1

    .line 196
    if-eqz p0, :cond_0

    .line 197
    sput-object p0, Landroid/car/ICarPowerListener$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarPowerListener;

    .line 198
    const/4 v0, 0x1

    return v0

    .line 200
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 194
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

    .line 58
    const-string v0, "android.car.ICarPowerListener"

    .line 59
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 100
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 63
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 64
    return v1

    .line 92
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 94
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 95
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/ICarPowerListener$Stub;->onPowerUsageModeStateChanged(I)V

    .line 96
    return v1

    .line 84
    .end local v2    # "_arg0":I
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 86
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 87
    .restart local v2    # "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/ICarPowerListener$Stub;->onPowerCarModeStateChanged(I)V

    .line 88
    return v1

    .line 76
    .end local v2    # "_arg0":I
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 79
    .restart local v2    # "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/ICarPowerListener$Stub;->onPowerSysStateChangeComplete(I)V

    .line 80
    return v1

    .line 68
    .end local v2    # "_arg0":I
    :cond_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 71
    .restart local v2    # "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/ICarPowerListener$Stub;->onPowerSysStateChangeStart(I)V

    .line 72
    return v1
.end method
