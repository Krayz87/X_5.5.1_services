.class public abstract Landroid/car/cluster/IInstrumentClusterManagerService$Stub;
.super Landroid/os/Binder;
.source "IInstrumentClusterManagerService.java"

# interfaces
.implements Landroid/car/cluster/IInstrumentClusterManagerService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/cluster/IInstrumentClusterManagerService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.cluster.IInstrumentClusterManagerService"

.field static final TRANSACTION_registerCallback:I = 0x2

.field static final TRANSACTION_startClusterActivity:I = 0x1

.field static final TRANSACTION_unregisterCallback:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 36
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 37
    const-string v0, "android.car.cluster.IInstrumentClusterManagerService"

    invoke-virtual {p0, p0, v0}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 38
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/cluster/IInstrumentClusterManagerService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 45
    if-nez p0, :cond_0

    .line 46
    const/4 v0, 0x0

    return-object v0

    .line 48
    :cond_0
    const-string v0, "android.car.cluster.IInstrumentClusterManagerService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 49
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/cluster/IInstrumentClusterManagerService;

    if-eqz v1, :cond_1

    .line 50
    move-object v1, v0

    check-cast v1, Landroid/car/cluster/IInstrumentClusterManagerService;

    return-object v1

    .line 52
    :cond_1
    new-instance v1, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/cluster/IInstrumentClusterManagerService;
    .locals 1

    .line 191
    sget-object v0, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;->sDefaultImpl:Landroid/car/cluster/IInstrumentClusterManagerService;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/cluster/IInstrumentClusterManagerService;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/cluster/IInstrumentClusterManagerService;

    .line 181
    sget-object v0, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;->sDefaultImpl:Landroid/car/cluster/IInstrumentClusterManagerService;

    if-nez v0, :cond_1

    .line 184
    if-eqz p0, :cond_0

    .line 185
    sput-object p0, Landroid/car/cluster/IInstrumentClusterManagerService$Stub$Proxy;->sDefaultImpl:Landroid/car/cluster/IInstrumentClusterManagerService;

    .line 186
    const/4 v0, 0x1

    return v0

    .line 188
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 182
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 56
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

    .line 60
    const-string v0, "android.car.cluster.IInstrumentClusterManagerService"

    .line 61
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 99
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 65
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 66
    return v1

    .line 91
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/car/cluster/IInstrumentClusterManagerCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/cluster/IInstrumentClusterManagerCallback;

    move-result-object v2

    .line 94
    .local v2, "_arg0":Landroid/car/cluster/IInstrumentClusterManagerCallback;
    invoke-virtual {p0, v2}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->unregisterCallback(Landroid/car/cluster/IInstrumentClusterManagerCallback;)V

    .line 95
    return v1

    .line 83
    .end local v2    # "_arg0":Landroid/car/cluster/IInstrumentClusterManagerCallback;
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 85
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/car/cluster/IInstrumentClusterManagerCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/cluster/IInstrumentClusterManagerCallback;

    move-result-object v2

    .line 86
    .restart local v2    # "_arg0":Landroid/car/cluster/IInstrumentClusterManagerCallback;
    invoke-virtual {p0, v2}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->registerCallback(Landroid/car/cluster/IInstrumentClusterManagerCallback;)V

    .line 87
    return v1

    .line 70
    .end local v2    # "_arg0":Landroid/car/cluster/IInstrumentClusterManagerCallback;
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_4

    .line 73
    sget-object v2, Landroid/content/Intent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    .local v2, "_arg0":Landroid/content/Intent;
    goto :goto_0

    .line 76
    .end local v2    # "_arg0":Landroid/content/Intent;
    :cond_4
    const/4 v2, 0x0

    .line 78
    .restart local v2    # "_arg0":Landroid/content/Intent;
    :goto_0
    invoke-virtual {p0, v2}, Landroid/car/cluster/IInstrumentClusterManagerService$Stub;->startClusterActivity(Landroid/content/Intent;)V

    .line 79
    return v1
.end method
