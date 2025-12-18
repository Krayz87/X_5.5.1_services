.class public abstract Landroid/car/IAppFocusOwnershipCallback$Stub;
.super Landroid/os/Binder;
.source "IAppFocusOwnershipCallback.java"

# interfaces
.implements Landroid/car/IAppFocusOwnershipCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/IAppFocusOwnershipCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/IAppFocusOwnershipCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.IAppFocusOwnershipCallback"

.field static final TRANSACTION_onAppFocusOwnershipGranted:I = 0x2

.field static final TRANSACTION_onAppFocusOwnershipLost:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 29
    const-string v0, "android.car.IAppFocusOwnershipCallback"

    invoke-virtual {p0, p0, v0}, Landroid/car/IAppFocusOwnershipCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 30
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/IAppFocusOwnershipCallback;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 37
    if-nez p0, :cond_0

    .line 38
    const/4 v0, 0x0

    return-object v0

    .line 40
    :cond_0
    const-string v0, "android.car.IAppFocusOwnershipCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 41
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/IAppFocusOwnershipCallback;

    if-eqz v1, :cond_1

    .line 42
    move-object v1, v0

    check-cast v1, Landroid/car/IAppFocusOwnershipCallback;

    return-object v1

    .line 44
    :cond_1
    new-instance v1, Landroid/car/IAppFocusOwnershipCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/IAppFocusOwnershipCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/IAppFocusOwnershipCallback;
    .locals 1

    .line 147
    sget-object v0, Landroid/car/IAppFocusOwnershipCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/IAppFocusOwnershipCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/IAppFocusOwnershipCallback;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/IAppFocusOwnershipCallback;

    .line 137
    sget-object v0, Landroid/car/IAppFocusOwnershipCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/IAppFocusOwnershipCallback;

    if-nez v0, :cond_1

    .line 140
    if-eqz p0, :cond_0

    .line 141
    sput-object p0, Landroid/car/IAppFocusOwnershipCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/IAppFocusOwnershipCallback;

    .line 142
    const/4 v0, 0x1

    return v0

    .line 144
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 138
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 48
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

    .line 52
    const-string v0, "android.car.IAppFocusOwnershipCallback"

    .line 53
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_2

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 78
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 57
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 58
    return v1

    .line 70
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 73
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/IAppFocusOwnershipCallback$Stub;->onAppFocusOwnershipGranted(I)V

    .line 74
    return v1

    .line 62
    .end local v2    # "_arg0":I
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 65
    .restart local v2    # "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/IAppFocusOwnershipCallback$Stub;->onAppFocusOwnershipLost(I)V

    .line 66
    return v1
.end method
