.class public abstract Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub;
.super Landroid/os/Binder;
.source "IOccupantAwarenessManager.java"

# interfaces
.implements Landroid/car/occupantawareness/IOccupantAwarenessManager;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/occupantawareness/IOccupantAwarenessManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.occupantawareness.IOccupantAwarenessManager"

.field static final TRANSACTION_getCapabilityForRole:I = 0x1

.field static final TRANSACTION_registerEventListener:I = 0x2

.field static final TRANSACTION_unregisterEventListener:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 39
    const-string v0, "android.car.occupantawareness.IOccupantAwarenessManager"

    invoke-virtual {p0, p0, v0}, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 40
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/occupantawareness/IOccupantAwarenessManager;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 47
    if-nez p0, :cond_0

    .line 48
    const/4 v0, 0x0

    return-object v0

    .line 50
    :cond_0
    const-string v0, "android.car.occupantawareness.IOccupantAwarenessManager"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 51
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/occupantawareness/IOccupantAwarenessManager;

    if-eqz v1, :cond_1

    .line 52
    move-object v1, v0

    check-cast v1, Landroid/car/occupantawareness/IOccupantAwarenessManager;

    return-object v1

    .line 54
    :cond_1
    new-instance v1, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/occupantawareness/IOccupantAwarenessManager;
    .locals 1

    .line 197
    sget-object v0, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub$Proxy;->sDefaultImpl:Landroid/car/occupantawareness/IOccupantAwarenessManager;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/occupantawareness/IOccupantAwarenessManager;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/occupantawareness/IOccupantAwarenessManager;

    .line 187
    sget-object v0, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub$Proxy;->sDefaultImpl:Landroid/car/occupantawareness/IOccupantAwarenessManager;

    if-nez v0, :cond_1

    .line 190
    if-eqz p0, :cond_0

    .line 191
    sput-object p0, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub$Proxy;->sDefaultImpl:Landroid/car/occupantawareness/IOccupantAwarenessManager;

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

    .line 58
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

    .line 62
    const-string v0, "android.car.occupantawareness.IOccupantAwarenessManager"

    .line 63
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v2, 0x3

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 100
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 67
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 68
    return v1

    .line 91
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;

    move-result-object v2

    .line 94
    .local v2, "_arg0":Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;
    invoke-virtual {p0, v2}, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub;->unregisterEventListener(Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;)V

    .line 95
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 96
    return v1

    .line 82
    .end local v2    # "_arg0":Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;

    move-result-object v2

    .line 85
    .restart local v2    # "_arg0":Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;
    invoke-virtual {p0, v2}, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub;->registerEventListener(Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;)V

    .line 86
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 87
    return v1

    .line 72
    .end local v2    # "_arg0":Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 75
    .local v2, "_arg0":I
    invoke-virtual {p0, v2}, Landroid/car/occupantawareness/IOccupantAwarenessManager$Stub;->getCapabilityForRole(I)I

    move-result v3

    .line 76
    .local v3, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 77
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 78
    return v1
.end method
