.class public abstract Landroid/car/ota/ICarOTAEventCallback$Stub;
.super Landroid/os/Binder;
.source "ICarOTAEventCallback.java"

# interfaces
.implements Landroid/car/ota/ICarOTAEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ota/ICarOTAEventCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ota/ICarOTAEventCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ota.ICarOTAEventCallback"

.field static final TRANSACTION_onAssignmentStatusChgMessage:I = 0x2

.field static final TRANSACTION_onNewAssignmentRstMessage:I = 0x1

.field static final TRANSACTION_onOTASettingChgMessage:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 45
    const-string v0, "android.car.ota.ICarOTAEventCallback"

    invoke-virtual {p0, p0, v0}, Landroid/car/ota/ICarOTAEventCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 46
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ota/ICarOTAEventCallback;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 53
    if-nez p0, :cond_0

    .line 54
    const/4 v0, 0x0

    return-object v0

    .line 56
    :cond_0
    const-string v0, "android.car.ota.ICarOTAEventCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 57
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/ota/ICarOTAEventCallback;

    if-eqz v1, :cond_1

    .line 58
    move-object v1, v0

    check-cast v1, Landroid/car/ota/ICarOTAEventCallback;

    return-object v1

    .line 60
    :cond_1
    new-instance v1, Landroid/car/ota/ICarOTAEventCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/ota/ICarOTAEventCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/ota/ICarOTAEventCallback;
    .locals 1

    .line 197
    sget-object v0, Landroid/car/ota/ICarOTAEventCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/ota/ICarOTAEventCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ota/ICarOTAEventCallback;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/ota/ICarOTAEventCallback;

    .line 187
    sget-object v0, Landroid/car/ota/ICarOTAEventCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/ota/ICarOTAEventCallback;

    if-nez v0, :cond_1

    .line 190
    if-eqz p0, :cond_0

    .line 191
    sput-object p0, Landroid/car/ota/ICarOTAEventCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/ota/ICarOTAEventCallback;

    .line 192
    const/4 v0, 0x1

    return v0

    .line 194
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 188
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 64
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

    .line 68
    const-string v0, "android.car.ota.ICarOTAEventCallback"

    .line 69
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 102
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 73
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 74
    return v1

    .line 94
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 97
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/ota/ICarOTAEventCallback$Stub;->onOTASettingChgMessage(I)V

    .line 98
    return v1

    .line 86
    .end local v2    # "_arg0":I
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 88
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 89
    .local v2, "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v2}, Landroid/car/ota/ICarOTAEventCallback$Stub;->onAssignmentStatusChgMessage(Ljava/lang/String;)V

    .line 90
    return v1

    .line 78
    .end local v2    # "_arg0":Ljava/lang/String;
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v2

    .line 81
    .restart local v2    # "_arg0":Ljava/lang/String;
    invoke-virtual {p0, v2}, Landroid/car/ota/ICarOTAEventCallback$Stub;->onNewAssignmentRstMessage(Ljava/lang/String;)V

    .line 82
    return v1
.end method
