.class public abstract Landroid/car/input/ICarInputCallback$Stub;
.super Landroid/os/Binder;
.source "ICarInputCallback.java"

# interfaces
.implements Landroid/car/input/ICarInputCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/input/ICarInputCallback;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/input/ICarInputCallback$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.input.ICarInputCallback"

.field static final TRANSACTION_onCaptureStateChanged:I = 0x4

.field static final TRANSACTION_onKeyEvents:I = 0x2

.field static final TRANSACTION_onRotaryEvents:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 35
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 36
    const-string v0, "android.car.input.ICarInputCallback"

    invoke-virtual {p0, p0, v0}, Landroid/car/input/ICarInputCallback$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 37
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/input/ICarInputCallback;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 44
    if-nez p0, :cond_0

    .line 45
    const/4 v0, 0x0

    return-object v0

    .line 47
    :cond_0
    const-string v0, "android.car.input.ICarInputCallback"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 48
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/input/ICarInputCallback;

    if-eqz v1, :cond_1

    .line 49
    move-object v1, v0

    check-cast v1, Landroid/car/input/ICarInputCallback;

    return-object v1

    .line 51
    :cond_1
    new-instance v1, Landroid/car/input/ICarInputCallback$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/input/ICarInputCallback$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/input/ICarInputCallback;
    .locals 1

    .line 188
    sget-object v0, Landroid/car/input/ICarInputCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/input/ICarInputCallback;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/input/ICarInputCallback;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/input/ICarInputCallback;

    .line 178
    sget-object v0, Landroid/car/input/ICarInputCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/input/ICarInputCallback;

    if-nez v0, :cond_1

    .line 181
    if-eqz p0, :cond_0

    .line 182
    sput-object p0, Landroid/car/input/ICarInputCallback$Stub$Proxy;->sDefaultImpl:Landroid/car/input/ICarInputCallback;

    .line 183
    const/4 v0, 0x1

    return v0

    .line 185
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 179
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 55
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

    .line 59
    const-string v0, "android.car.input.ICarInputCallback"

    .line 60
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v1, :cond_3

    const/4 v1, 0x3

    if-eq p1, v1, :cond_2

    const/4 v1, 0x4

    if-eq p1, v1, :cond_1

    const v1, 0x5f4e5446

    if-eq p1, v1, :cond_0

    .line 99
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 64
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 65
    return v2

    .line 89
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 91
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 93
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v3

    .line 94
    .local v3, "_arg1":[I
    invoke-virtual {p0, v1, v3}, Landroid/car/input/ICarInputCallback$Stub;->onCaptureStateChanged(I[I)V

    .line 95
    return v2

    .line 79
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":[I
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 81
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 83
    .restart local v1    # "_arg0":I
    sget-object v3, Landroid/car/input/RotaryEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 84
    .local v3, "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/car/input/RotaryEvent;>;"
    invoke-virtual {p0, v1, v3}, Landroid/car/input/ICarInputCallback$Stub;->onRotaryEvents(ILjava/util/List;)V

    .line 85
    return v2

    .line 69
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/car/input/RotaryEvent;>;"
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 73
    .restart local v1    # "_arg0":I
    sget-object v3, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v3}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v3

    .line 74
    .local v3, "_arg1":Ljava/util/List;, "Ljava/util/List<Landroid/view/KeyEvent;>;"
    invoke-virtual {p0, v1, v3}, Landroid/car/input/ICarInputCallback$Stub;->onKeyEvents(ILjava/util/List;)V

    .line 75
    return v2
.end method
