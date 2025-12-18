.class public abstract Landroid/car/ICarBugreportService$Stub;
.super Landroid/os/Binder;
.source "ICarBugreportService.java"

# interfaces
.implements Landroid/car/ICarBugreportService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ICarBugreportService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ICarBugreportService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ICarBugreportService"

.field static final TRANSACTION_cancelBugreport:I = 0x3

.field static final TRANSACTION_requestBugreport:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 43
    const-string v0, "android.car.ICarBugreportService"

    invoke-virtual {p0, p0, v0}, Landroid/car/ICarBugreportService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 44
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ICarBugreportService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 51
    if-nez p0, :cond_0

    .line 52
    const/4 v0, 0x0

    return-object v0

    .line 54
    :cond_0
    const-string v0, "android.car.ICarBugreportService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 55
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/ICarBugreportService;

    if-eqz v1, :cond_1

    .line 56
    move-object v1, v0

    check-cast v1, Landroid/car/ICarBugreportService;

    return-object v1

    .line 58
    :cond_1
    new-instance v1, Landroid/car/ICarBugreportService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/ICarBugreportService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/ICarBugreportService;
    .locals 1

    .line 204
    sget-object v0, Landroid/car/ICarBugreportService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBugreportService;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ICarBugreportService;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/ICarBugreportService;

    .line 194
    sget-object v0, Landroid/car/ICarBugreportService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBugreportService;

    if-nez v0, :cond_1

    .line 197
    if-eqz p0, :cond_0

    .line 198
    sput-object p0, Landroid/car/ICarBugreportService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarBugreportService;

    .line 199
    const/4 v0, 0x1

    return v0

    .line 201
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 195
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 62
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

    .line 66
    const-string v0, "android.car.ICarBugreportService"

    .line 67
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x3

    if-eq p1, v1, :cond_1

    const v1, 0x5f4e5446

    if-eq p1, v1, :cond_0

    .line 106
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 71
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 72
    return v2

    .line 99
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 100
    invoke-virtual {p0}, Landroid/car/ICarBugreportService$Stub;->cancelBugreport()V

    .line 101
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 102
    return v2

    .line 76
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_3

    .line 79
    sget-object v1, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/ParcelFileDescriptor;

    .local v1, "_arg0":Landroid/os/ParcelFileDescriptor;
    goto :goto_0

    .line 82
    .end local v1    # "_arg0":Landroid/os/ParcelFileDescriptor;
    :cond_3
    const/4 v1, 0x0

    .line 85
    .restart local v1    # "_arg0":Landroid/os/ParcelFileDescriptor;
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_4

    .line 86
    sget-object v3, Landroid/os/ParcelFileDescriptor;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/ParcelFileDescriptor;

    .local v3, "_arg1":Landroid/os/ParcelFileDescriptor;
    goto :goto_1

    .line 89
    .end local v3    # "_arg1":Landroid/os/ParcelFileDescriptor;
    :cond_4
    const/4 v3, 0x0

    .line 92
    .restart local v3    # "_arg1":Landroid/os/ParcelFileDescriptor;
    :goto_1
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/car/ICarBugreportCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarBugreportCallback;

    move-result-object v4

    .line 93
    .local v4, "_arg2":Landroid/car/ICarBugreportCallback;
    invoke-virtual {p0, v1, v3, v4}, Landroid/car/ICarBugreportService$Stub;->requestBugreport(Landroid/os/ParcelFileDescriptor;Landroid/os/ParcelFileDescriptor;Landroid/car/ICarBugreportCallback;)V

    .line 94
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 95
    return v2
.end method
