.class public abstract Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;
.super Landroid/os/Binder;
.source "DimWindowSession.java"

# interfaces
.implements Lcom/zeekrlife/dimwindow/api/DimWindowSession;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/zeekrlife/dimwindow/api/DimWindowSession;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "com.zeekrlife.dimwindow.api.DimWindowSession"

.field static final TRANSACTION_checkPermission:I = 0x5

.field static final TRANSACTION_close:I = 0x7

.field static final TRANSACTION_createDimWindow:I = 0x1

.field static final TRANSACTION_createDimWindowWithName:I = 0x2

.field static final TRANSACTION_postGroupByPriority:I = 0x3

.field static final TRANSACTION_releasePermission:I = 0x6

.field static final TRANSACTION_requestPermissionForDimWindow:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 16
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 17
    const-string v0, "com.zeekrlife.dimwindow.api.DimWindowSession"

    invoke-virtual {p0, p0, v0}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 18
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Lcom/zeekrlife/dimwindow/api/DimWindowSession;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 25
    if-nez p0, :cond_0

    .line 26
    const/4 v0, 0x0

    return-object v0

    .line 28
    :cond_0
    const-string v0, "com.zeekrlife.dimwindow.api.DimWindowSession"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 29
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Lcom/zeekrlife/dimwindow/api/DimWindowSession;

    if-eqz v1, :cond_1

    .line 30
    move-object v1, v0

    check-cast v1, Lcom/zeekrlife/dimwindow/api/DimWindowSession;

    return-object v1

    .line 32
    :cond_1
    new-instance v1, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub$Proxy;

    invoke-direct {v1, p0}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 36
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 6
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
    const-string v0, "com.zeekrlife.dimwindow.api.DimWindowSession"

    .line 41
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 120
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 113
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 114
    invoke-virtual {p0}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;->close()V

    .line 115
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 116
    return v2

    .line 104
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 106
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 107
    .local v1, "_arg0":I
    invoke-virtual {p0, v1}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;->releasePermission(I)V

    .line 108
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 109
    return v2

    .line 94
    .end local v1    # "_arg0":I
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 96
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 97
    .restart local v1    # "_arg0":I
    invoke-virtual {p0, v1}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;->checkPermission(I)Z

    move-result v3

    .line 98
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 99
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 100
    return v2

    .line 83
    .end local v1    # "_arg0":I
    .end local v3    # "_result":Z
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 85
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 87
    .restart local v1    # "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Lcom/zeekrlife/dimwindow/api/WindowSessionCallback$Stub;->asInterface(Landroid/os/IBinder;)Lcom/zeekrlife/dimwindow/api/WindowSessionCallback;

    move-result-object v3

    .line 88
    .local v3, "_arg1":Lcom/zeekrlife/dimwindow/api/WindowSessionCallback;
    invoke-virtual {p0, v1, v3}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;->requestPermissionForDimWindow(ILcom/zeekrlife/dimwindow/api/WindowSessionCallback;)V

    .line 89
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 90
    return v2

    .line 72
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Lcom/zeekrlife/dimwindow/api/WindowSessionCallback;
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Lcom/zeekrlife/dimwindow/api/DimWindow$Stub;->asInterface(Landroid/os/IBinder;)Lcom/zeekrlife/dimwindow/api/DimWindow;

    move-result-object v1

    .line 76
    .local v1, "_arg0":Lcom/zeekrlife/dimwindow/api/DimWindow;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 77
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v3}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;->postGroupByPriority(Lcom/zeekrlife/dimwindow/api/DimWindow;I)V

    .line 78
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 79
    return v2

    .line 60
    .end local v1    # "_arg0":Lcom/zeekrlife/dimwindow/api/DimWindow;
    .end local v3    # "_arg1":I
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v3

    .line 64
    .local v3, "_arg0":Ljava/lang/String;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v4

    .line 65
    .local v4, "_arg1":I
    invoke-virtual {p0, v3, v4}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;->createDimWindowWithName(Ljava/lang/String;I)Lcom/zeekrlife/dimwindow/api/DimWindow;

    move-result-object v5

    .line 66
    .local v5, "_result":Lcom/zeekrlife/dimwindow/api/DimWindow;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 67
    if-eqz v5, :cond_0

    invoke-interface {v5}, Lcom/zeekrlife/dimwindow/api/DimWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 68
    return v2

    .line 50
    .end local v3    # "_arg0":Ljava/lang/String;
    .end local v4    # "_arg1":I
    .end local v5    # "_result":Lcom/zeekrlife/dimwindow/api/DimWindow;
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 52
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 53
    .local v3, "_arg0":I
    invoke-virtual {p0, v3}, Lcom/zeekrlife/dimwindow/api/DimWindowSession$Stub;->createDimWindow(I)Lcom/zeekrlife/dimwindow/api/DimWindow;

    move-result-object v4

    .line 54
    .local v4, "_result":Lcom/zeekrlife/dimwindow/api/DimWindow;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 55
    if-eqz v4, :cond_1

    invoke-interface {v4}, Lcom/zeekrlife/dimwindow/api/DimWindow;->asBinder()Landroid/os/IBinder;

    move-result-object v1

    :cond_1
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeStrongBinder(Landroid/os/IBinder;)V

    .line 56
    return v2

    .line 45
    .end local v3    # "_arg0":I
    .end local v4    # "_result":Lcom/zeekrlife/dimwindow/api/DimWindow;
    :cond_2
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 46
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
