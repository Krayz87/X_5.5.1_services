.class public abstract Landroid/car/IAppFocus$Stub;
.super Landroid/os/Binder;
.source "IAppFocus.java"

# interfaces
.implements Landroid/car/IAppFocus;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/IAppFocus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/IAppFocus$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.IAppFocus"

.field static final TRANSACTION_abandonAppFocus:I = 0x6

.field static final TRANSACTION_getActiveAppTypes:I = 0x3

.field static final TRANSACTION_isOwningFocus:I = 0x4

.field static final TRANSACTION_registerFocusListener:I = 0x1

.field static final TRANSACTION_requestAppFocus:I = 0x5

.field static final TRANSACTION_unregisterFocusListener:I = 0x2


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 47
    const-string v0, "android.car.IAppFocus"

    invoke-virtual {p0, p0, v0}, Landroid/car/IAppFocus$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 48
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/IAppFocus;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 55
    if-nez p0, :cond_0

    .line 56
    const/4 v0, 0x0

    return-object v0

    .line 58
    :cond_0
    const-string v0, "android.car.IAppFocus"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 59
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/IAppFocus;

    if-eqz v1, :cond_1

    .line 60
    move-object v1, v0

    check-cast v1, Landroid/car/IAppFocus;

    return-object v1

    .line 62
    :cond_1
    new-instance v1, Landroid/car/IAppFocus$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/IAppFocus$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/IAppFocus;
    .locals 1

    .line 313
    sget-object v0, Landroid/car/IAppFocus$Stub$Proxy;->sDefaultImpl:Landroid/car/IAppFocus;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/IAppFocus;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/IAppFocus;

    .line 303
    sget-object v0, Landroid/car/IAppFocus$Stub$Proxy;->sDefaultImpl:Landroid/car/IAppFocus;

    if-nez v0, :cond_1

    .line 306
    if-eqz p0, :cond_0

    .line 307
    sput-object p0, Landroid/car/IAppFocus$Stub$Proxy;->sDefaultImpl:Landroid/car/IAppFocus;

    .line 308
    const/4 v0, 0x1

    return v0

    .line 310
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 304
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 66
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

    .line 70
    const-string v0, "android.car.IAppFocus"

    .line 71
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_0

    packed-switch p1, :pswitch_data_0

    .line 145
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 134
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 136
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/IAppFocusOwnershipCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/IAppFocusOwnershipCallback;

    move-result-object v1

    .line 138
    .local v1, "_arg0":Landroid/car/IAppFocusOwnershipCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 139
    .local v3, "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/IAppFocus$Stub;->abandonAppFocus(Landroid/car/IAppFocusOwnershipCallback;I)V

    .line 140
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 141
    return v2

    .line 122
    .end local v1    # "_arg0":Landroid/car/IAppFocusOwnershipCallback;
    .end local v3    # "_arg1":I
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 124
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/IAppFocusOwnershipCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/IAppFocusOwnershipCallback;

    move-result-object v1

    .line 126
    .restart local v1    # "_arg0":Landroid/car/IAppFocusOwnershipCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 127
    .restart local v3    # "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/IAppFocus$Stub;->requestAppFocus(Landroid/car/IAppFocusOwnershipCallback;I)I

    move-result v4

    .line 128
    .local v4, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 129
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    return v2

    .line 110
    .end local v1    # "_arg0":Landroid/car/IAppFocusOwnershipCallback;
    .end local v3    # "_arg1":I
    .end local v4    # "_result":I
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 112
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/IAppFocusOwnershipCallback$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/IAppFocusOwnershipCallback;

    move-result-object v1

    .line 114
    .restart local v1    # "_arg0":Landroid/car/IAppFocusOwnershipCallback;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 115
    .restart local v3    # "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/IAppFocus$Stub;->isOwningFocus(Landroid/car/IAppFocusOwnershipCallback;I)Z

    move-result v4

    .line 116
    .local v4, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 117
    invoke-virtual {p3, v4}, Landroid/os/Parcel;->writeInt(I)V

    .line 118
    return v2

    .line 102
    .end local v1    # "_arg0":Landroid/car/IAppFocusOwnershipCallback;
    .end local v3    # "_arg1":I
    .end local v4    # "_result":Z
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 103
    invoke-virtual {p0}, Landroid/car/IAppFocus$Stub;->getActiveAppTypes()[I

    move-result-object v1

    .line 104
    .local v1, "_result":[I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 105
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeIntArray([I)V

    .line 106
    return v2

    .line 91
    .end local v1    # "_result":[I
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 93
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/IAppFocusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/IAppFocusListener;

    move-result-object v1

    .line 95
    .local v1, "_arg0":Landroid/car/IAppFocusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 96
    .restart local v3    # "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/IAppFocus$Stub;->unregisterFocusListener(Landroid/car/IAppFocusListener;I)V

    .line 97
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 98
    return v2

    .line 80
    .end local v1    # "_arg0":Landroid/car/IAppFocusListener;
    .end local v3    # "_arg1":I
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 82
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/IAppFocusListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/IAppFocusListener;

    move-result-object v1

    .line 84
    .restart local v1    # "_arg0":Landroid/car/IAppFocusListener;
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 85
    .restart local v3    # "_arg1":I
    invoke-virtual {p0, v1, v3}, Landroid/car/IAppFocus$Stub;->registerFocusListener(Landroid/car/IAppFocusListener;I)V

    .line 86
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 87
    return v2

    .line 75
    .end local v1    # "_arg0":Landroid/car/IAppFocusListener;
    .end local v3    # "_arg1":I
    :cond_0
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 76
    return v2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
