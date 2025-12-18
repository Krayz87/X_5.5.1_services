.class public abstract Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;
.super Landroid/os/Binder;
.source "ICarStorageMonitoring.java"

# interfaces
.implements Landroid/car/storagemonitoring/ICarStorageMonitoring;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/car/storagemonitoring/ICarStorageMonitoring;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "Stub"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub$Proxy;
    }
.end annotation


# static fields
.field private static final DESCRIPTOR:Ljava/lang/String; = "android.car.storagemonitoring.ICarStorageMonitoring"

.field static final TRANSACTION_getAggregateIoStats:I = 0x6

.field static final TRANSACTION_getBootIoStats:I = 0x5

.field static final TRANSACTION_getIoStatsDeltas:I = 0x7

.field static final TRANSACTION_getPreEolIndicatorStatus:I = 0x2

.field static final TRANSACTION_getShutdownDiskWriteAmount:I = 0xa

.field static final TRANSACTION_getWearEstimate:I = 0x3

.field static final TRANSACTION_getWearEstimateHistory:I = 0x4

.field static final TRANSACTION_registerListener:I = 0x8

.field static final TRANSACTION_unregisterListener:I = 0x9


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 83
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 84
    const-string v0, "android.car.storagemonitoring.ICarStorageMonitoring"

    invoke-virtual {p0, p0, v0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->attachInterface(Landroid/os/IInterface;Ljava/lang/String;)V

    .line 85
    return-void
.end method

.method public static asInterface(Landroid/os/IBinder;)Landroid/car/storagemonitoring/ICarStorageMonitoring;
    .locals 2
    .param p0, "obj"    # Landroid/os/IBinder;

    .line 92
    if-nez p0, :cond_0

    .line 93
    const/4 v0, 0x0

    return-object v0

    .line 95
    :cond_0
    const-string v0, "android.car.storagemonitoring.ICarStorageMonitoring"

    invoke-interface {p0, v0}, Landroid/os/IBinder;->queryLocalInterface(Ljava/lang/String;)Landroid/os/IInterface;

    move-result-object v0

    .line 96
    .local v0, "iin":Landroid/os/IInterface;
    if-eqz v0, :cond_1

    instance-of v1, v0, Landroid/car/storagemonitoring/ICarStorageMonitoring;

    if-eqz v1, :cond_1

    .line 97
    move-object v1, v0

    check-cast v1, Landroid/car/storagemonitoring/ICarStorageMonitoring;

    return-object v1

    .line 99
    :cond_1
    new-instance v1, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub$Proxy;

    invoke-direct {v1, p0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub$Proxy;-><init>(Landroid/os/IBinder;)V

    return-object v1
.end method

.method public static getDefaultImpl()Landroid/car/storagemonitoring/ICarStorageMonitoring;
    .locals 1

    .line 451
    sget-object v0, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub$Proxy;->sDefaultImpl:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    return-object v0
.end method

.method public static setDefaultImpl(Landroid/car/storagemonitoring/ICarStorageMonitoring;)Z
    .locals 2
    .param p0, "impl"    # Landroid/car/storagemonitoring/ICarStorageMonitoring;

    .line 441
    sget-object v0, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub$Proxy;->sDefaultImpl:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    if-nez v0, :cond_1

    .line 444
    if-eqz p0, :cond_0

    .line 445
    sput-object p0, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub$Proxy;->sDefaultImpl:Landroid/car/storagemonitoring/ICarStorageMonitoring;

    .line 446
    const/4 v0, 0x1

    return v0

    .line 448
    :cond_0
    const/4 v0, 0x0

    return v0

    .line 442
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "setDefaultImpl() called twice"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public asBinder()Landroid/os/IBinder;
    .locals 0

    .line 103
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

    .line 107
    const-string v0, "android.car.storagemonitoring.ICarStorageMonitoring"

    .line 108
    .local v0, "descriptor":Ljava/lang/String;
    const v1, 0x5f4e5446

    const/4 v2, 0x1

    if-eq p1, v1, :cond_1

    packed-switch p1, :pswitch_data_0

    .line 197
    invoke-super {p0, p1, p2, p3, p4}, Landroid/os/Binder;->onTransact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z

    move-result v1

    return v1

    .line 189
    :pswitch_0
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 190
    invoke-virtual {p0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->getShutdownDiskWriteAmount()J

    move-result-wide v3

    .line 191
    .local v3, "_result":J
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 192
    invoke-virtual {p3, v3, v4}, Landroid/os/Parcel;->writeLong(J)V

    .line 193
    return v2

    .line 180
    .end local v3    # "_result":J
    :pswitch_1
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 182
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/storagemonitoring/IIoStatsListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/storagemonitoring/IIoStatsListener;

    move-result-object v1

    .line 183
    .local v1, "_arg0":Landroid/car/storagemonitoring/IIoStatsListener;
    invoke-virtual {p0, v1}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->unregisterListener(Landroid/car/storagemonitoring/IIoStatsListener;)V

    .line 184
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 185
    return v2

    .line 171
    .end local v1    # "_arg0":Landroid/car/storagemonitoring/IIoStatsListener;
    :pswitch_2
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 173
    invoke-virtual {p2}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object v1

    invoke-static {v1}, Landroid/car/storagemonitoring/IIoStatsListener$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/storagemonitoring/IIoStatsListener;

    move-result-object v1

    .line 174
    .restart local v1    # "_arg0":Landroid/car/storagemonitoring/IIoStatsListener;
    invoke-virtual {p0, v1}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->registerListener(Landroid/car/storagemonitoring/IIoStatsListener;)V

    .line 175
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 176
    return v2

    .line 163
    .end local v1    # "_arg0":Landroid/car/storagemonitoring/IIoStatsListener;
    :pswitch_3
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 164
    invoke-virtual {p0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->getIoStatsDeltas()Ljava/util/List;

    move-result-object v1

    .line 165
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/IoStats;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 166
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 167
    return v2

    .line 155
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/IoStats;>;"
    :pswitch_4
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 156
    invoke-virtual {p0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->getAggregateIoStats()Ljava/util/List;

    move-result-object v1

    .line 157
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/IoStatsEntry;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 158
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 159
    return v2

    .line 147
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/IoStatsEntry;>;"
    :pswitch_5
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 148
    invoke-virtual {p0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->getBootIoStats()Ljava/util/List;

    move-result-object v1

    .line 149
    .restart local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/IoStatsEntry;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 150
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 151
    return v2

    .line 139
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/IoStatsEntry;>;"
    :pswitch_6
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 140
    invoke-virtual {p0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->getWearEstimateHistory()Ljava/util/List;

    move-result-object v1

    .line 141
    .local v1, "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/WearEstimateChange;>;"
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 142
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeTypedList(Ljava/util/List;)V

    .line 143
    return v2

    .line 125
    .end local v1    # "_result":Ljava/util/List;, "Ljava/util/List<Landroid/car/storagemonitoring/WearEstimateChange;>;"
    :pswitch_7
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 126
    invoke-virtual {p0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->getWearEstimate()Landroid/car/storagemonitoring/WearEstimate;

    move-result-object v1

    .line 127
    .local v1, "_result":Landroid/car/storagemonitoring/WearEstimate;
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 128
    if-eqz v1, :cond_0

    .line 129
    invoke-virtual {p3, v2}, Landroid/os/Parcel;->writeInt(I)V

    .line 130
    invoke-virtual {v1, p3, v2}, Landroid/car/storagemonitoring/WearEstimate;->writeToParcel(Landroid/os/Parcel;I)V

    goto :goto_0

    .line 133
    :cond_0
    const/4 v3, 0x0

    invoke-virtual {p3, v3}, Landroid/os/Parcel;->writeInt(I)V

    .line 135
    :goto_0
    return v2

    .line 117
    .end local v1    # "_result":Landroid/car/storagemonitoring/WearEstimate;
    :pswitch_8
    invoke-virtual {p2, v0}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    .line 118
    invoke-virtual {p0}, Landroid/car/storagemonitoring/ICarStorageMonitoring$Stub;->getPreEolIndicatorStatus()I

    move-result v1

    .line 119
    .local v1, "_result":I
    invoke-virtual {p3}, Landroid/os/Parcel;->writeNoException()V

    .line 120
    invoke-virtual {p3, v1}, Landroid/os/Parcel;->writeInt(I)V

    .line 121
    return v2

    .line 112
    .end local v1    # "_result":I
    :cond_1
    invoke-virtual {p3, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 113
    return v2

    :pswitch_data_0
    .packed-switch 0x2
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
