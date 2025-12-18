.class public abstract Landroid/car/ICarUserService$Stub;
.super Landroid/os/Binder;
.source "ICarUserService.java"

# interfaces
.implements Landroid/car/ICarUserService;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/ICarUserService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/ICarUserService$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.ICarUserService"

.field static final TRANSACTION_createDriver:I = 0x1

.field static final TRANSACTION_createPassenger:I = 0x2

.field static final TRANSACTION_createUser:I = 0x6

.field static final TRANSACTION_getAllDrivers:I = 0x8

.field static final TRANSACTION_getInitialUserInfo:I = 0xe

.field static final TRANSACTION_getPassengers:I = 0x9

.field static final TRANSACTION_getUserIdentificationAssociation:I = 0xf

.field static final TRANSACTION_isUserHalUserAssociationSupported:I = 0x11

.field static final TRANSACTION_removeUser:I = 0x7

.field static final TRANSACTION_resetLifecycleListenerForUid:I = 0xd

.field static final TRANSACTION_setLifecycleListenerForUid:I = 0xc

.field static final TRANSACTION_setUserIdentificationAssociation:I = 0x10

.field static final TRANSACTION_setUserSwitchUiCallback:I = 0x5

.field static final TRANSACTION_startPassenger:I = 0xa

.field static final TRANSACTION_stopPassenger:I = 0xb

.field static final TRANSACTION_switchDriver:I = 0x3

.field static final TRANSACTION_switchUser:I = 0x4


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 82
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 83
    const-string v0, "android.car.ICarUserService"

    invoke-virtual {p0, p0, v0}, Landroid/car/ICarUserService$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 84
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/ICarUserService;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 91
    if-nez p0, :cond_0

    .line 92
    const/4 v0, 0x0

    return-object v0

    .line 94
    :cond_0
    const-string v0, "android.car.ICarUserService"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 95
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/ICarUserService;

    if-eqz v1, :cond_1

    .line 96
    move-object v1, v0

    check-cast v1, Landroid/car/ICarUserService;

    return-object v1

    .line 98
    :cond_1
    new-instance v1, Landroid/car/ICarUserService$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/ICarUserService$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/ICarUserService;
    .locals 1

    .line 795
    sget-object v0, Landroid/car/ICarUserService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarUserService;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/ICarUserService;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/ICarUserService;

    .line 785
    sget-object v0, Landroid/car/ICarUserService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarUserService;

    if-nez v0, :cond_1

    .line 788
    if-eqz p0, :cond_0

    .line 789
    sput-object p0, Landroid/car/ICarUserService$Stub$Proxy;->sDefaultImpl:Landroid/car/ICarUserService;

    .line 790
    const/4 v0, 0x1

    return v0

    .line 792
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 786
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 102
    return-object p0
.end method

.method public onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    .locals 17
    .param p1, "code"    # I
    .param p2, "data"    # Landroid/os/Parcel;
    .param p3, "reply"    # Landroid/os/Parcel;
    .param p4, "flags"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/os/RemoteException;
        }
    .end annotation

    .line 106
    move-object/from16 v6, p0

    move/from16 v7, p1

    move-object/from16 v8, p2

    move-object/from16 v9, p3

    const-string v10, "android.car.ICarUserService"

    .line 107
    .local v10, "descriptor":Ljava/lang/String;
    const v0, 0x5f4e5446

    const/4 v11, 0x1

    if-eq v7, v0, :cond_9

    const/4 v0, 0x0

    packed-switch v7, :pswitch_data_0

    .line 346
    invoke-super/range {p0 .. p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v0

    return v0

    .line 338
    :pswitch_0
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 339
    invoke-virtual/range {p0 .. p0}, Landroid/car/ICarUserService$Stub;->isUserHalUserAssociationSupported()Z

    move-result v0

    .line 340
    .local v0, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 341
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 342
    return v11

    .line 318
    .end local v0    # "_result":Z
    :pswitch_1
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 320
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 322
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 324
    .local v1, "_arg1":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v2

    .line 326
    .local v2, "_arg2":[I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v3

    if-eqz v3, :cond_0

    .line 327
    sget-object v3, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v3, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/android/internal/infra/AndroidFuture;

    .local v3, "_arg3":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserIdentificationAssociationResponse;>;"
    goto :goto_0

    .line 330
    .end local v3    # "_arg3":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserIdentificationAssociationResponse;>;"
    :cond_0
    const/4 v3, 0x0

    .line 332
    .restart local v3    # "_arg3":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserIdentificationAssociationResponse;>;"
    :goto_0
    invoke-virtual {v6, v0, v1, v2, v3}, Landroid/car/ICarUserService$Stub;->setUserIdentificationAssociation(I[I[ILcom/android/internal/infra/AndroidFuture;)V

    .line 333
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 334
    return v11

    .line 302
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":[I
    .end local v2    # "_arg2":[I
    .end local v3    # "_arg3":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserIdentificationAssociationResponse;>;"
    :pswitch_2
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 304
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object v1

    .line 305
    .local v1, "_arg0":[I
    invoke-virtual {v6, v1}, Landroid/car/ICarUserService$Stub;->getUserIdentificationAssociation([I)Landroid/car/user/UserIdentificationAssociationResponse;

    move-result-object v2

    .line 306
    .local v2, "_result":Landroid/car/user/UserIdentificationAssociationResponse;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 307
    if-eqz v2, :cond_1

    .line 308
    invoke-virtual {v9, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 309
    invoke-virtual {v2, v9, v11}, Landroid/car/user/UserIdentificationAssociationResponse;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_1

    .line 312
    :cond_1
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 314
    :goto_1
    return v11

    .line 289
    .end local v1    # "_arg0":[I
    .end local v2    # "_result":Landroid/car/user/UserIdentificationAssociationResponse;
    :pswitch_3
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 291
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 293
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 295
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Lcom/android/internal/os/IResultReceiver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/os/IResultReceiver;

    move-result-object v2

    .line 296
    .local v2, "_arg2":Lcom/android/internal/os/IResultReceiver;
    invoke-virtual {v6, v0, v1, v2}, Landroid/car/ICarUserService$Stub;->getInitialUserInfo(IILcom/android/internal/os/IResultReceiver;)V

    .line 297
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 298
    return v11

    .line 282
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Lcom/android/internal/os/IResultReceiver;
    :pswitch_4
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 283
    invoke-virtual/range {p0 .. p0}, Landroid/car/ICarUserService$Stub;->resetLifecycleListenerForUid()V

    .line 284
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 285
    return v11

    .line 273
    :pswitch_5
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 275
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/os/IResultReceiver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/os/IResultReceiver;

    move-result-object v0

    .line 276
    .local v0, "_arg0":Lcom/android/internal/os/IResultReceiver;
    invoke-virtual {v6, v0}, Landroid/car/ICarUserService$Stub;->setLifecycleListenerForUid(Lcom/android/internal/os/IResultReceiver;)V

    .line 277
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 278
    return v11

    .line 263
    .end local v0    # "_arg0":Lcom/android/internal/os/IResultReceiver;
    :pswitch_6
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 265
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 266
    .local v0, "_arg0":I
    invoke-virtual {v6, v0}, Landroid/car/ICarUserService$Stub;->stopPassenger(I)Z

    move-result v1

    .line 267
    .local v1, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 268
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 269
    return v11

    .line 251
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Z
    :pswitch_7
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 253
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 255
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 256
    .local v1, "_arg1":I
    invoke-virtual {v6, v0, v1}, Landroid/car/ICarUserService$Stub;->startPassenger(II)Z

    move-result v2

    .line 257
    .local v2, "_result":Z
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 258
    invoke-virtual {v9, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 259
    return v11

    .line 241
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_result":Z
    :pswitch_8
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 243
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 244
    .restart local v0    # "_arg0":I
    invoke-virtual {v6, v0}, Landroid/car/ICarUserService$Stub;->getPassengers(I)Ljava/util/List;

    move-result-object v1

    .line 245
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 246
    invoke-virtual {v9, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 247
    return v11

    .line 233
    .end local v0    # "_arg0":I
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    :pswitch_9
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 234
    invoke-virtual/range {p0 .. p0}, Landroid/car/ICarUserService$Stub;->getAllDrivers()Ljava/util/List;

    move-result-object v0

    .line 235
    .local v0, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 236
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 237
    return v11

    .line 217
    .end local v0    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/UserInfo;>;"
    :pswitch_a
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 219
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 220
    .local v1, "_arg0":I
    invoke-virtual {v6, v1}, Landroid/car/ICarUserService$Stub;->removeUser(I)Landroid/car/user/UserRemovalResult;

    move-result-object v2

    .line 221
    .local v2, "_result":Landroid/car/user/UserRemovalResult;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 222
    if-eqz v2, :cond_2

    .line 223
    invoke-virtual {v9, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 224
    invoke-virtual {v2, v9, v11}, Landroid/car/user/UserRemovalResult;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_2

    .line 227
    :cond_2
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 229
    :goto_2
    return v11

    .line 195
    .end local v1    # "_arg0":I
    .end local v2    # "_result":Landroid/car/user/UserRemovalResult;
    :pswitch_b
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 197
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v12

    .line 199
    .local v12, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v13

    .line 201
    .local v13, "_arg1":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v14

    .line 203
    .local v14, "_arg2":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v15

    .line 205
    .local v15, "_arg3":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    if-eqz v0, :cond_3

    .line 206
    sget-object v0, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v0, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/internal/infra/AndroidFuture;

    move-object/from16 v16, v0

    .local v0, "_arg4":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    goto :goto_3

    .line 209
    .end local v0    # "_arg4":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    :cond_3
    const/4 v0, 0x0

    move-object/from16 v16, v0

    .line 211
    .local v16, "_arg4":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    :goto_3
    move-object/from16 v0, p0

    move-object v1, v12

    move-object v2, v13

    move v3, v14

    move v4, v15

    move-object/from16 v5, v16

    invoke-virtual/range {v0 .. v5}, Landroid/car/ICarUserService$Stub;->createUser(Ljava/lang/String;Ljava/lang/String;IILcom/android/internal/infra/AndroidFuture;)V

    .line 212
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 213
    return v11

    .line 186
    .end local v12    # "_arg0":Ljava/lang/String;
    .end local v13    # "_arg1":Ljava/lang/String;
    .end local v14    # "_arg2":I
    .end local v15    # "_arg3":I
    .end local v16    # "_arg4":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    :pswitch_c
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 188
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/os/IResultReceiver$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/internal/os/IResultReceiver;

    move-result-object v0

    .line 189
    .local v0, "_arg0":Lcom/android/internal/os/IResultReceiver;
    invoke-virtual {v6, v0}, Landroid/car/ICarUserService$Stub;->setUserSwitchUiCallback(Lcom/android/internal/os/IResultReceiver;)V

    .line 190
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 191
    return v11

    .line 168
    .end local v0    # "_arg0":Lcom/android/internal/os/IResultReceiver;
    :pswitch_d
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 170
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 172
    .local v0, "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    .line 174
    .local v1, "_arg1":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_4

    .line 175
    sget-object v2, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v2, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/internal/infra/AndroidFuture;

    .local v2, "_arg2":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    goto :goto_4

    .line 178
    .end local v2    # "_arg2":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    :cond_4
    const/4 v2, 0x0

    .line 180
    .restart local v2    # "_arg2":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    :goto_4
    invoke-virtual {v6, v0, v1, v2}, Landroid/car/ICarUserService$Stub;->switchUser(IILcom/android/internal/infra/AndroidFuture;)V

    .line 181
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 182
    return v11

    .line 152
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":I
    .end local v2    # "_arg2":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    :pswitch_e
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 154
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v0

    .line 156
    .restart local v0    # "_arg0":I
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v1

    if-eqz v1, :cond_5

    .line 157
    sget-object v1, Lcom/android/internal/infra/AndroidFuture;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v1, v8}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/internal/infra/AndroidFuture;

    .local v1, "_arg1":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    goto :goto_5

    .line 160
    .end local v1    # "_arg1":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    :cond_5
    const/4 v1, 0x0

    .line 162
    .restart local v1    # "_arg1":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    :goto_5
    invoke-virtual {v6, v0, v1}, Landroid/car/ICarUserService$Stub;->switchDriver(ILcom/android/internal/infra/AndroidFuture;)V

    .line 163
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 164
    return v11

    .line 134
    .end local v0    # "_arg0":I
    .end local v1    # "_arg1":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserSwitchResult;>;"
    :pswitch_f
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 136
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 138
    .local v1, "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    .line 139
    .local v2, "_arg1":I
    invoke-virtual {v6, v1, v2}, Landroid/car/ICarUserService$Stub;->createPassenger(Ljava/lang/String;I)Landroid/content/pm/UserInfo;

    move-result-object v3

    .line 140
    .local v3, "_result":Landroid/content/pm/UserInfo;
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 141
    if-eqz v3, :cond_6

    .line 142
    invoke-virtual {v9, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 143
    invoke-virtual {v3, v9, v11}, Landroid/content/pm/UserInfo;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_6

    .line 146
    :cond_6
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 148
    :goto_6
    return v11

    .line 116
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":I
    .end local v3    # "_result":Landroid/content/pm/UserInfo;
    :pswitch_10
    invoke-virtual {v8, v10}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 118
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    .line 120
    .restart local v1    # "_arg0":Ljava/lang/String;
    invoke-virtual/range {p2 .. p2}, Landroid/os/Parcel;->readInt()I

    move-result v2

    if-eqz v2, :cond_7

    move v2, v11

    goto :goto_7

    :cond_7
    move v2, v0

    .line 121
    .local v2, "_arg1":Z
    :goto_7
    invoke-virtual {v6, v1, v2}, Landroid/car/ICarUserService$Stub;->createDriver(Ljava/lang/String;Z)Lcom/android/internal/infra/AndroidFuture;

    move-result-object v3

    .line 122
    .local v3, "_result":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    invoke-virtual/range {p3 .. p3}, Landroid/os/Parcel;->writeNoException()V

    .line 123
    if-eqz v3, :cond_8

    .line 124
    invoke-virtual {v9, v11}, Landroid/os/Parcel;->writeInt(I)V

    .line 125
    invoke-virtual {v3, v9, v11}, Lcom/android/internal/infra/AndroidFuture;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_8

    .line 128
    :cond_8
    invoke-virtual {v9, v0}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    :goto_8
    return v11

    .line 111
    .end local v1    # "_arg0":Ljava/lang/String;
    .end local v2    # "_arg1":Z
    .end local v3    # "_result":Lcom/android/internal/infra/AndroidFuture;, "Lcom/android/internal/infra/AndroidFuture<Landroid/car/user/UserCreationResult;>;"
    :cond_9
    invoke-virtual {v9, v10}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 112
    return v11

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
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
