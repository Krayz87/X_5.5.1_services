.class public abstract Landroid/car/IExperimentalCar$Stub;
.super Landroid/os/Binder;
.source "IExperimentalCar.java"

# interfaces
.implements Landroid/car/IExperimentalCar;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/IExperimentalCar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/IExperimentalCar$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.IExperimentalCar"

.field static final TRANSACTION_init:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 32
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 33
    const-string v0, "android.car.IExperimentalCar"

    invoke-virtual {p0, p0, v0}, Landroid/car/IExperimentalCar$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 34
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/IExperimentalCar;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 41
    if-nez p0, :cond_0

    .line 42
    const/4 v0, 0x0

    return-object v0

    .line 44
    :cond_0
    const-string v0, "android.car.IExperimentalCar"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 45
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/IExperimentalCar;

    if-eqz v1, :cond_1

    .line 46
    move-object v1, v0

    check-cast v1, Landroid/car/IExperimentalCar;

    return-object v1

    .line 48
    :cond_1
    new-instance v1, Landroid/car/IExperimentalCar$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/IExperimentalCar$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/IExperimentalCar;
    .locals 1

    .line 136
    sget-object v0, Landroid/car/IExperimentalCar$Stub$Proxy;->sDefaultImpl:Landroid/car/IExperimentalCar;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/IExperimentalCar;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/IExperimentalCar;

    .line 126
    sget-object v0, Landroid/car/IExperimentalCar$Stub$Proxy;->sDefaultImpl:Landroid/car/IExperimentalCar;

    if-nez v0, :cond_1

    .line 129
    if-eqz p0, :cond_0

    .line 130
    sput-object p0, Landroid/car/IExperimentalCar$Stub$Proxy;->sDefaultImpl:Landroid/car/IExperimentalCar;

    .line 131
    const/4 v0, 0x1

    return v0

    .line 133
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 127
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 52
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

    .line 56
    const-string v0, "android.car.IExperimentalCar"

    .line 57
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 76
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 61
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 62
    return v1

    .line 66
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 68
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/car/IExperimentalCarHelper$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/IExperimentalCarHelper;

    move-result-object v2

    .line 70
    .local v2, "_arg0":Landroid/car/IExperimentalCarHelper;
    invoke-virtual {p2}, Landroid/os/Parcel;->createStringArrayList()Ljava/util/ArrayList;

    move-result-object v3

    .line 71
    .local v3, "_arg1":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    invoke-virtual {p0, v2, v3}, Landroid/car/IExperimentalCar$Stub;->init(Landroid/car/IExperimentalCarHelper;Ljava/util/List;)V

    .line 72
    return v1
.end method
