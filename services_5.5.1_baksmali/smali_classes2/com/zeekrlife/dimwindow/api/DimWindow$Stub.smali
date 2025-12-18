.class public abstract Lcom/zeekrlife/dimwindow/api/DimWindow$Stub;
.super Landroid/os/Binder;
.source "DimWindow.java"

# interfaces
.implements Lcom/zeekrlife/dimwindow/api/DimWindow;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/zeekrlife/dimwindow/api/DimWindow;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zeekrlife/dimwindow/api/DimWindow$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.zeekrlife.dimwindow.api.DimWindow"

.field static final TRANSACTION_delDimWindowFocusCallback:I = 0x4

.field static final TRANSACTION_release:I = 0x2

.field static final TRANSACTION_requestFocus:I = 0x1

.field static final TRANSACTION_setDimWindowFocusCallback:I = 0x3


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 17
    const-string v0, "com.zeekrlife.dimwindow.api.DimWindow"

    invoke-virtual {p0, p0, v0}, Lcom/zeekrlife/dimwindow/api/DimWindow$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 18
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/zeekrlife/dimwindow/api/DimWindow;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 25
    if-nez p0, :cond_0

    .line 26
    const/4 v0, 0x0

    return-object v0

    .line 28
    :cond_0
    const-string v0, "com.zeekrlife.dimwindow.api.DimWindow"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 29
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/zeekrlife/dimwindow/api/DimWindow;

    if-eqz v1, :cond_1

    .line 30
    move-object v1, v0

    check-cast v1, Lcom/zeekrlife/dimwindow/api/DimWindow;

    return-object v1

    .line 32
    :cond_1
    new-instance v1, Lcom/zeekrlife/dimwindow/api/DimWindow$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/zeekrlife/dimwindow/api/DimWindow$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 36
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

    .line 40
    const-string v0, "com.zeekrlife.dimwindow.api.DimWindow"

    .line 41
    .local v0, "descriptor":Ljava/lang/String;
    const/4 v1, 0x1

    if-eq p1, v1, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_3

    const/4 v2, 0x3

    if-eq p1, v2, :cond_2

    const/4 v2, 0x4

    if-eq p1, v2, :cond_1

    const v2, 0x5f4e5446

    if-eq p1, v2, :cond_0

    .line 82
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 45
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 46
    return v1

    .line 73
    :cond_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 75
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/zeekrlife/dimwindow/api/DimWindowCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/zeekrlife/dimwindow/api/DimWindowCallback;

    move-result-object v2

    .line 76
    .local v2, "_arg0":Lcom/zeekrlife/dimwindow/api/DimWindowCallback;
    invoke-virtual {p0, v2}, Lcom/zeekrlife/dimwindow/api/DimWindow$Stub;->delDimWindowFocusCallback(Lcom/zeekrlife/dimwindow/api/DimWindowCallback;)V

    .line 77
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 78
    return v1

    .line 64
    .end local v2    # "_arg0":Lcom/zeekrlife/dimwindow/api/DimWindowCallback;
    :cond_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/zeekrlife/dimwindow/api/DimWindowCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/zeekrlife/dimwindow/api/DimWindowCallback;

    move-result-object v2

    .line 67
    .restart local v2    # "_arg0":Lcom/zeekrlife/dimwindow/api/DimWindowCallback;
    invoke-virtual {p0, v2}, Lcom/zeekrlife/dimwindow/api/DimWindow$Stub;->setDimWindowFocusCallback(Lcom/zeekrlife/dimwindow/api/DimWindowCallback;)V

    .line 68
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 69
    return v1

    .line 57
    .end local v2    # "_arg0":Lcom/zeekrlife/dimwindow/api/DimWindowCallback;
    :cond_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0}, Lcom/zeekrlife/dimwindow/api/DimWindow$Stub;->release()V

    .line 59
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 60
    return v1

    .line 50
    :cond_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 51
    invoke-virtual {p0}, Lcom/zeekrlife/dimwindow/api/DimWindow$Stub;->requestFocus()V

    .line 52
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 53
    return v1
.end method
