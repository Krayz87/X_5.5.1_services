.class public abstract Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub;
.super Landroid/os/Binder;
.source "ICarDiagnosticEventListener.java"

# interfaces
.implements Landroid/car/diagnostic/ICarDiagnosticEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/diagnostic/ICarDiagnosticEventListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.diagnostic.ICarDiagnosticEventListener"

.field static final TRANSACTION_onDiagnosticEvents:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 27
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 28
    const-string v0, "android.car.diagnostic.ICarDiagnosticEventListener"

    invoke-virtual {p0, p0, v0}, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 29
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/diagnostic/ICarDiagnosticEventListener;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 36
    if-nez p0, :cond_0

    .line 37
    const/4 v0, 0x0

    return-object v0

    .line 39
    :cond_0
    const-string v0, "android.car.diagnostic.ICarDiagnosticEventListener"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 40
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/diagnostic/ICarDiagnosticEventListener;

    if-eqz v1, :cond_1

    .line 41
    move-object v1, v0

    check-cast v1, Landroid/car/diagnostic/ICarDiagnosticEventListener;

    return-object v1

    .line 43
    :cond_1
    new-instance v1, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/diagnostic/ICarDiagnosticEventListener;
    .locals 1

    .line 121
    sget-object v0, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/diagnostic/ICarDiagnosticEventListener;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/diagnostic/ICarDiagnosticEventListener;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/diagnostic/ICarDiagnosticEventListener;

    .line 111
    sget-object v0, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/diagnostic/ICarDiagnosticEventListener;

    if-nez v0, :cond_1

    .line 114
    if-eqz p0, :cond_0

    .line 115
    sput-object p0, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub$Proxy;->sDefaultImpl:Landroid/car/diagnostic/ICarDiagnosticEventListener;

    .line 116
    const/4 v0, 0x1

    return v0

    .line 118
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 112
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 47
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

    .line 51
    const-string v0, "android.car.diagnostic.ICarDiagnosticEventListener"

    .line 52
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 69
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 56
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 57
    return v1

    .line 61
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 63
    sget-object v2, Landroid/car/diagnostic/CarDiagnosticEvent;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-virtual {p2, v2}, Landroid/os/Parcel;->createTypedArrayList(Landroid/os/Parcelable$Creator;)Ljava/util/ArrayList;

    move-result-object v2

    .line 64
    .local v2, "_arg0":Ljava/util/List;, "Ljava/util/List<Landroid/car/diagnostic/CarDiagnosticEvent;>;"
    invoke-virtual {p0, v2}, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub;->onDiagnosticEvents(Ljava/util/List;)V

    .line 65
    return v1
.end method
