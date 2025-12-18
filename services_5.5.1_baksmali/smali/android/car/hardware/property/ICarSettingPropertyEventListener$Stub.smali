.class public abstract Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;
.super Landroid/os/Binder;
.source "ICarSettingPropertyEventListener.java"

# interfaces
.implements Landroid/car/hardware/property/ICarSettingPropertyEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/hardware/property/ICarSettingPropertyEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.hardware.property.ICarSettingPropertyEventListener"

.field static final TRANSACTION_onEvent:I = 0x1

.field static final TRANSACTION_onValueChangEvent:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 40
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 41
    const-string v0, "android.car.hardware.property.ICarSettingPropertyEventListener"

    invoke-virtual {p0, p0, v0}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 42
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 49
    if-nez p0, :cond_0

    .line 50
    const/4 v0, 0x0

    return-object v0

    .line 52
    :cond_0
    const-string v0, "android.car.hardware.property.ICarSettingPropertyEventListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 53
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    if-eqz v1, :cond_1

    .line 54
    move-object v1, v0

    check-cast v1, Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    return-object v1

    .line 56
    :cond_1
    new-instance v1, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/hardware/property/ICarSettingPropertyEventListener;
    .locals 1

    .line 173
    sget-object v0, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/hardware/property/ICarSettingPropertyEventListener;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    .line 163
    sget-object v0, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    if-nez v0, :cond_1

    .line 166
    if-eqz p0, :cond_0

    .line 167
    sput-object p0, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/hardware/property/ICarSettingPropertyEventListener;

    .line 168
    const/4 v0, 0x1

    return v0

    .line 170
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 164
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 60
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

    .line 64
    const-string v0, "android.car.hardware.property.ICarSettingPropertyEventListener"

    .line 65
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 94
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 69
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 70
    return v1

    .line 84
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 86
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 88
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 89
    .local v3, "_arg1":I
    invoke-virtual {p0, v2, v3}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->onValueChangEvent(II)V

    .line 90
    return v1

    .line 74
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 78
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 79
    .restart local v3    # "_arg1":I
    invoke-virtual {p0, v2, v3}, Landroid/car/hardware/property/ICarSettingPropertyEventListener$Stub;->onEvent(II)V

    .line 80
    return v1
.end method
