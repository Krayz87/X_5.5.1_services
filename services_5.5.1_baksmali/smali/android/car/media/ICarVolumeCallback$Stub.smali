.class public abstract Landroid/car/media/ICarVolumeCallback$Stub;
.super Landroid/os/Binder;
.source "ICarVolumeCallback.java"

# interfaces
.implements Landroid/car/media/ICarVolumeCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/media/ICarVolumeCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/media/ICarVolumeCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.media.ICarVolumeCallback"

.field static final TRANSACTION_onGroupVolumeChanged:I = 0x1

.field static final TRANSACTION_onMasterMuteChanged:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 43
    const-string v0, "android.car.media.ICarVolumeCallback"

    invoke-virtual {p0, p0, v0}, Landroid/car/media/ICarVolumeCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 44
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/media/ICarVolumeCallback;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 51
    if-nez p0, :cond_0

    .line 52
    const/4 v0, 0x0

    return-object v0

    .line 54
    :cond_0
    const-string v0, "android.car.media.ICarVolumeCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 55
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/media/ICarVolumeCallback;

    if-eqz v1, :cond_1

    .line 56
    move-object v1, v0

    check-cast v1, Landroid/car/media/ICarVolumeCallback;

    return-object v1

    .line 58
    :cond_1
    new-instance v1, Landroid/car/media/ICarVolumeCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/media/ICarVolumeCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/media/ICarVolumeCallback;
    .locals 1

    .line 180
    sget-object v0, Landroid/car/media/ICarVolumeCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/media/ICarVolumeCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/media/ICarVolumeCallback;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/media/ICarVolumeCallback;

    .line 170
    sget-object v0, Landroid/car/media/ICarVolumeCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/media/ICarVolumeCallback;

    if-nez v0, :cond_1

    .line 173
    if-eqz p0, :cond_0

    .line 174
    sput-object p0, Landroid/car/media/ICarVolumeCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/media/ICarVolumeCallback;

    .line 175
    const/4 v0, 0x1

    return v0

    .line 177
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 171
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
    const-string v0, "android.car.media.ICarVolumeCallback"

    .line 67
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 98
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 71
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 72
    return v1

    .line 88
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 92
    .local v2, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 93
    .local v3, "_arg1":I
    invoke-virtual {p0, v2, v3}, Landroid/car/media/ICarVolumeCallback$Stub;->onMasterMuteChanged(II)V

    .line 94
    return v1

    .line 76
    .end local v2    # "_arg0":I
    .end local v3    # "_arg1":I
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 78
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 80
    .restart local v2    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 82
    .restart local v3    # "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 83
    .local v4, "_arg2":I
    invoke-virtual {p0, v2, v3, v4}, Landroid/car/media/ICarVolumeCallback$Stub;->onGroupVolumeChanged(III)V

    .line 84
    return v1
.end method
