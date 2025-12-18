.class public abstract Landroid/car/input/ICarInputListener$Stub;
.super Landroid/os/Binder;
.source "ICarInputListener.java"

# interfaces
.implements Landroid/car/input/ICarInputListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/input/ICarInputListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/input/ICarInputListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.input.ICarInputListener"

.field static final TRANSACTION_onKeyEvent:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 31
    const-string v0, "android.car.input.ICarInputListener"

    invoke-virtual {p0, p0, v0}, Landroid/car/input/ICarInputListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 32
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/input/ICarInputListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 39
    if-nez p0, :cond_0

    .line 40
    const/4 v0, 0x0

    return-object v0

    .line 42
    :cond_0
    const-string v0, "android.car.input.ICarInputListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 43
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/input/ICarInputListener;

    if-eqz v1, :cond_1

    .line 44
    move-object v1, v0

    check-cast v1, Landroid/car/input/ICarInputListener;

    return-object v1

    .line 46
    :cond_1
    new-instance v1, Landroid/car/input/ICarInputListener$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/input/ICarInputListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/input/ICarInputListener;
    .locals 1

    .line 139
    sget-object v0, Landroid/car/input/ICarInputListener$Stub$Proxy;->sDefaultImpl:Landroid/car/input/ICarInputListener;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/input/ICarInputListener;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/input/ICarInputListener;

    .line 129
    sget-object v0, Landroid/car/input/ICarInputListener$Stub$Proxy;->sDefaultImpl:Landroid/car/input/ICarInputListener;

    if-nez v0, :cond_1

    .line 132
    if-eqz p0, :cond_0

    .line 133
    sput-object p0, Landroid/car/input/ICarInputListener$Stub$Proxy;->sDefaultImpl:Landroid/car/input/ICarInputListener;

    .line 134
    const/4 v0, 0x1

    return v0

    .line 136
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 130
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 50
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

    .line 54
    const-string v0, "android.car.input.ICarInputListener"

    .line 55
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p1, v1, :cond_1

    const v1, 0x5f4e5446

    if-eq p1, v1, :cond_0

    .line 79
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 59
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 60
    return v2

    .line 64
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_2

    .line 67
    sget-object v1, Landroid/view/KeyEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, p2}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/KeyEvent;

    .local v1, "_arg0":Landroid/view/KeyEvent;
    goto :goto_0

    .line 70
    .end local v1    # "_arg0":Landroid/view/KeyEvent;
    :cond_2
    const/4 v1, 0x0

    .line 73
    .restart local v1    # "_arg0":Landroid/view/KeyEvent;
    :goto_0
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 74
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/input/ICarInputListener$Stub;->onKeyEvent(Landroid/view/KeyEvent;I)V

    .line 75
    return v2
.end method
