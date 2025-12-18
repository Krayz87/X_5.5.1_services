.class public abstract Landroid/car/diagnostic/ICarDiagnostic$Stub;
.super Landroid/os/Binder;
.source "ICarDiagnostic.java"

# interfaces
.implements Landroid/car/diagnostic/ICarDiagnostic;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/diagnostic/ICarDiagnostic;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/diagnostic/ICarDiagnostic$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.diagnostic.ICarDiagnostic"

.field static final TRANSACTION_clearFreezeFrames:I = 0x6

.field static final TRANSACTION_getFreezeFrame:I = 0x5

.field static final TRANSACTION_getFreezeFrameTimestamps:I = 0x4

.field static final TRANSACTION_getLatestLiveFrame:I = 0x3

.field static final TRANSACTION_isClearFreezeFramesSupported:I = 0xb

.field static final TRANSACTION_isFreezeFrameNotificationSupported:I = 0x9

.field static final TRANSACTION_isGetFreezeFrameSupported:I = 0xa

.field static final TRANSACTION_isLiveFrameSupported:I = 0x8

.field static final TRANSACTION_isSelectiveClearFreezeFramesSupported:I = 0xc

.field static final TRANSACTION_registerOrUpdateDiagnosticListener:I = 0x2

.field static final TRANSACTION_unregisterDiagnosticListener:I = 0x7


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 101
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 102
    const-string v0, "android.car.diagnostic.ICarDiagnostic"

    invoke-virtual {p0, p0, v0}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 103
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/diagnostic/ICarDiagnostic;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 110
    if-nez p0, :cond_0

    .line 111
    const/4 v0, 0x0

    return-object v0

    .line 113
    :cond_0
    const-string v0, "android.car.diagnostic.ICarDiagnostic"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 114
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/diagnostic/ICarDiagnostic;

    if-eqz v1, :cond_1

    .line 115
    move-object v1, v0

    check-cast v1, Landroid/car/diagnostic/ICarDiagnostic;

    return-object v1

    .line 117
    :cond_1
    new-instance v1, Landroid/car/diagnostic/ICarDiagnostic$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/diagnostic/ICarDiagnostic$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/diagnostic/ICarDiagnostic;
    .locals 1

    .line 565
    sget-object v0, Landroid/car/diagnostic/ICarDiagnostic$Stub$Proxy;->sDefaultImpl:Landroid/car/diagnostic/ICarDiagnostic;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/diagnostic/ICarDiagnostic;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/diagnostic/ICarDiagnostic;

    .line 555
    sget-object v0, Landroid/car/diagnostic/ICarDiagnostic$Stub$Proxy;->sDefaultImpl:Landroid/car/diagnostic/ICarDiagnostic;

    if-nez v0, :cond_1

    .line 558
    if-eqz p0, :cond_0

    .line 559
    sput-object p0, Landroid/car/diagnostic/ICarDiagnostic$Stub$Proxy;->sDefaultImpl:Landroid/car/diagnostic/ICarDiagnostic;

    .line 560
    const/4 v0, 0x1

    return v0

    .line 562
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 556
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 121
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

    .line 125
    const-string v0, "android.car.diagnostic.ICarDiagnostic"

    .line 126
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_2

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_0

    .line 248
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 240
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 241
    invoke-virtual {p0}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->isSelectiveClearFreezeFramesSupported()Z

    move-result v1

    .line 242
    .local v1, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 243
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 244
    return v2

    .line 232
    .end local v1    # "_result":Z
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 233
    invoke-virtual {p0}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->isClearFreezeFramesSupported()Z

    move-result v1

    .line 234
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 235
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 236
    return v2

    .line 224
    .end local v1    # "_result":Z
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 225
    invoke-virtual {p0}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->isGetFreezeFrameSupported()Z

    move-result v1

    .line 226
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 227
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 228
    return v2

    .line 216
    .end local v1    # "_result":Z
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 217
    invoke-virtual {p0}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->isFreezeFrameNotificationSupported()Z

    move-result v1

    .line 218
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 219
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 220
    return v2

    .line 208
    .end local v1    # "_result":Z
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 209
    invoke-virtual {p0}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->isLiveFrameSupported()Z

    move-result v1

    .line 210
    .restart local v1    # "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 211
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 212
    return v2

    .line 197
    .end local v1    # "_result":Z
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 199
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 201
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v3

    invoke-static {v3}, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/diagnostic/ICarDiagnosticEventListener;

    move-result-object v3

    .line 202
    .local v3, "_arg1":Landroid/car/diagnostic/ICarDiagnosticEventListener;
    invoke-virtual {p0, v1, v3}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->unregisterDiagnosticListener(ILandroid/car/diagnostic/ICarDiagnosticEventListener;)V

    .line 203
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 204
    return v2

    .line 187
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":Landroid/car/diagnostic/ICarDiagnosticEventListener;
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 189
    invoke-virtual {p2}, Landroid/os/Parcel;->createLongArray()[J

    move-result-object v1

    .line 190
    .local v1, "_arg0":[J
    invoke-virtual {p0, v1}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->clearFreezeFrames([J)Z

    move-result v3

    .line 191
    .local v3, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 192
    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 193
    return v2

    .line 171
    .end local v1    # "_arg0":[J
    .end local v3    # "_result":Z
    :pswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 173
    invoke-virtual {p2}, Landroid/os/Parcel;->readLong()J

    move-result-wide v3

    .line 174
    .local v3, "_arg0":J
    invoke-virtual {p0, v3, v4}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->getFreezeFrame(J)Landroid/car/diagnostic/CarDiagnosticEvent;

    move-result-object v5

    .line 175
    .local v5, "_result":Landroid/car/diagnostic/CarDiagnosticEvent;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 176
    if-eqz v5, :cond_0

    .line 177
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 178
    invoke-virtual {v5, p3, v2}, Landroid/car/diagnostic/CarDiagnosticEvent;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 181
    :cond_0
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 183
    :goto_0
    return v2

    .line 163
    .end local v3    # "_arg0":J
    .end local v5    # "_result":Landroid/car/diagnostic/CarDiagnosticEvent;
    :pswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 164
    invoke-virtual {p0}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->getFreezeFrameTimestamps()[J

    move-result-object v1

    .line 165
    .local v1, "_result":[J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 166
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeLongArray([J)V

    .line 167
    return v2

    .line 149
    .end local v1    # "_result":[J
    :pswitch_9
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 150
    invoke-virtual {p0}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->getLatestLiveFrame()Landroid/car/diagnostic/CarDiagnosticEvent;

    move-result-object v3

    .line 151
    .local v3, "_result":Landroid/car/diagnostic/CarDiagnosticEvent;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 152
    if-eqz v3, :cond_1

    .line 153
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 154
    invoke-virtual {v3, p3, v2}, Landroid/car/diagnostic/CarDiagnosticEvent;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1

    .line 157
    :cond_1
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 159
    :goto_1
    return v2

    .line 135
    .end local v3    # "_result":Landroid/car/diagnostic/CarDiagnosticEvent;
    :pswitch_a
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 137
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 139
    .local v1, "_arg0":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    .line 141
    .local v3, "_arg1":I
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v4

    invoke-static {v4}, Landroid/car/diagnostic/ICarDiagnosticEventListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/diagnostic/ICarDiagnosticEventListener;

    move-result-object v4

    .line 142
    .local v4, "_arg2":Landroid/car/diagnostic/ICarDiagnosticEventListener;
    invoke-virtual {p0, v1, v3, v4}, Landroid/car/diagnostic/ICarDiagnostic$Stub;->registerOrUpdateDiagnosticListener(IILandroid/car/diagnostic/ICarDiagnosticEventListener;)Z

    move-result v5

    .line 143
    .local v5, "_result":Z
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 144
    invoke-virtual {p3, v5}, Landroid/os/Parcel;->writeInt(I)V

    .line 145
    return v2

    .line 130
    .end local v1    # "_arg0":I
    .end local v3    # "_arg1":I
    .end local v4    # "_arg2":Landroid/car/diagnostic/ICarDiagnosticEventListener;
    .end local v5    # "_result":Z
    :cond_2
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 131
    return v2

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
