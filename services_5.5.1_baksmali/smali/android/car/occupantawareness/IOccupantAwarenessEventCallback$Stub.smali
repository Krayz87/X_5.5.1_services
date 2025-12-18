.class public abstract Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub;
.super Landroid/os/Binder;
.source "IOccupantAwarenessEventCallback.java"

# interfaces
.implements Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.occupantawareness.IOccupantAwarenessEventCallback"

.field static final TRANSACTION_onDetectionEvent:I = 0x2

.field static final TRANSACTION_onStatusChanged:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 32
    const-string v0, "android.car.occupantawareness.IOccupantAwarenessEventCallback"

    invoke-virtual {p0, p0, v0}, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 33
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 40
    if-nez p0, :cond_0

    .line 41
    const/4 v0, 0x0

    return-object v0

    .line 43
    :cond_0
    const-string v0, "android.car.occupantawareness.IOccupantAwarenessEventCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 44
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;

    if-eqz v1, :cond_1

    .line 45
    move-object v1, v0

    check-cast v1, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;

    return-object v1

    .line 47
    :cond_1
    new-instance v1, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;
    .locals 1

    .line 172
    sget-object v0, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;

    .line 162
    sget-object v0, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;

    if-nez v0, :cond_1

    .line 165
    if-eqz p0, :cond_0

    .line 166
    sput-object p0, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/occupantawareness/IOccupantAwarenessEventCallback;

    .line 167
    const/4 v0, 0x1

    return v0

    .line 169
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 163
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
    const-string v0, "android.car.occupantawareness.IOccupantAwarenessEventCallback"

    .line 56
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_3

    const/4 v2, 0x2

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 91
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 60
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 61
    return v1

    .line 78
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_2

    .line 81
    sget-object v2, Landroid/car/occupantawareness/OccupantAwarenessDetection;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/occupantawareness/OccupantAwarenessDetection;

    .local v2, "_arg0":Landroid/car/occupantawareness/OccupantAwarenessDetection;
    goto :goto_0

    .line 84
    .end local v2    # "_arg0":Landroid/car/occupantawareness/OccupantAwarenessDetection;
    :cond_2
    const/4 v2, 0x0

    .line 86
    .restart local v2    # "_arg0":Landroid/car/occupantawareness/OccupantAwarenessDetection;
    :goto_0
    invoke-virtual {p0, v2}, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub;->onDetectionEvent(Landroid/car/occupantawareness/OccupantAwarenessDetection;)V

    .line 87
    return v1

    .line 65
    .end local v2    # "_arg0":Landroid/car/occupantawareness/OccupantAwarenessDetection;
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_4

    .line 68
    sget-object v2, Landroid/car/occupantawareness/SystemStatusEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/occupantawareness/SystemStatusEvent;

    .local v2, "_arg0":Landroid/car/occupantawareness/SystemStatusEvent;
    goto :goto_1

    .line 71
    .end local v2    # "_arg0":Landroid/car/occupantawareness/SystemStatusEvent;
    :cond_4
    const/4 v2, 0x0

    .line 73
    .restart local v2    # "_arg0":Landroid/car/occupantawareness/SystemStatusEvent;
    :goto_1
    invoke-virtual {p0, v2}, Landroid/car/occupantawareness/IOccupantAwarenessEventCallback$Stub;->onStatusChanged(Landroid/car/occupantawareness/SystemStatusEvent;)V

    .line 74
    return v1
.end method
