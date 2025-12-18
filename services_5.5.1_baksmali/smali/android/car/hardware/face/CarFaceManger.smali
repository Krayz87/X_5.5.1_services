.class public Landroid/car/hardware/face/CarFaceManger;
.super Landroid/car/CarManagerBase;
.source "CarFaceManger.java"


# annotations
.annotation runtime Landroid/annotation/SystemApi;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/hardware/face/CarFaceManger$CarPropertyEventListenerToBase;,
        Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;,
        Landroid/car/hardware/face/CarFaceManger$PropertyId;
    }
.end annotation


# static fields
.field private static final DBG:Z = true

.field public static final ID_FACEGID_1BYTE0:I = 0x8090

.field public static final ID_FACEGID_1BYTE1:I = 0x8091

.field public static final ID_FACEGID_1BYTE2:I = 0x8092

.field public static final ID_FACEGID_1BYTE3:I = 0x8093

.field public static final ID_FACEGID_1BYTE4:I = 0x8094

.field public static final ID_FACEGID_1BYTE5:I = 0x8095

.field public static final ID_FACEGID_1BYTE6:I = 0x8096

.field public static final ID_FACEGID_1BYTE7:I = 0x8097

.field public static final ID_FACEGID_2BYTE0:I = 0x8098

.field public static final ID_FACEGID_2BYTE1:I = 0x8099

.field public static final ID_FACEGID_2BYTE2:I = 0x809a

.field public static final ID_FACEGID_2BYTE3:I = 0x809b

.field public static final ID_FACEGID_2BYTE4:I = 0x809c

.field public static final ID_FACEGID_2BYTE5:I = 0x809d

.field public static final ID_FACEGID_2BYTE6:I = 0x809e

.field public static final ID_FACEGID_2BYTE7:I = 0x809f

.field public static final ID_FACERECOGNITION_APPSTARTUP_REQ:I = 0x80b1

.field public static final ID_FACERECOGNITION_FACERECGGIDINFO:I = 0x80b0

.field public static final ID_FACEREQGID_1BYTE0:I = 0x80a0

.field public static final ID_FACEREQGID_1BYTE1:I = 0x80a1

.field public static final ID_FACEREQGID_1BYTE2:I = 0x80a2

.field public static final ID_FACEREQGID_1BYTE3:I = 0x80a3

.field public static final ID_FACEREQGID_1BYTE4:I = 0x80a4

.field public static final ID_FACEREQGID_1BYTE5:I = 0x80a5

.field public static final ID_FACEREQGID_1BYTE6:I = 0x80a6

.field public static final ID_FACEREQGID_1BYTE7:I = 0x80a7

.field public static final ID_FACEREQGID_2BYTE0:I = 0x80a8

.field public static final ID_FACEREQGID_2BYTE1:I = 0x80a9

.field public static final ID_FACEREQGID_2BYTE2:I = 0x80aa

.field public static final ID_FACEREQGID_2BYTE3:I = 0x80ab

.field public static final ID_FACEREQGID_2BYTE4:I = 0x80ac

.field public static final ID_FACEREQGID_2BYTE5:I = 0x80ad

.field public static final ID_FACEREQGID_2BYTE6:I = 0x80ae

.field public static final ID_FACEREQGID_2BYTE7:I = 0x80af

.field public static final ID_FACE_AUTHENTICATE_REQ:I = 0x8082

.field public static final ID_FACE_AUTHENTICATE_RESP:I = 0x8085

.field public static final ID_FACE_ENROLL_REQ:I = 0x8081

.field public static final ID_FACE_ENROLL_RESP:I = 0x8084

.field public static final ID_FACE_REMOVE_REQ:I = 0x8083

.field public static final ID_FACE_REMOVE_RESP:I = 0x8086

.field private static final TAG:Ljava/lang/String; = "CarFaceManger"


# instance fields
.field private final mCallbacks:Landroid/util/ArraySet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArraySet<",
            "Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;",
            ">;"
        }
    .end annotation
.end field

.field private mListenerToBase:Landroid/car/hardware/face/CarFaceManger$CarPropertyEventListenerToBase;

.field private mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;


# direct methods
.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;Landroid/os/Handler;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;
    .param p3, "handler"    # Landroid/os/Handler;

    .line 147
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 38
    new-instance v0, Landroid/util/ArraySet;

    invoke-direct {v0}, Landroid/util/ArraySet;-><init>()V

    iput-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mCallbacks:Landroid/util/ArraySet;

    .line 39
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mListenerToBase:Landroid/car/hardware/face/CarFaceManger$CarPropertyEventListenerToBase;

    .line 148
    new-instance v0, Landroid/car/hardware/property/CarPropertyManagerBase;

    const/4 v1, 0x1

    const-string v2, "CarFaceManger"

    invoke-direct {v0, p2, p3, v1, v2}, Landroid/car/hardware/property/CarPropertyManagerBase;-><init>(Landroid/os/IBinder;Landroid/os/Handler;ZLjava/lang/String;)V

    iput-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    .line 149
    return-void
.end method

.method static synthetic access$000(Landroid/car/hardware/face/CarFaceManger;Landroid/car/hardware/CarPropertyValue;)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/face/CarFaceManger;
    .param p1, "x1"    # Landroid/car/hardware/CarPropertyValue;

    .line 33
    invoke-direct {p0, p1}, Landroid/car/hardware/face/CarFaceManger;->handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    return-void
.end method

.method static synthetic access$100(Landroid/car/hardware/face/CarFaceManger;II)V
    .locals 0
    .param p0, "x0"    # Landroid/car/hardware/face/CarFaceManger;
    .param p1, "x1"    # I
    .param p2, "x2"    # I

    .line 33
    invoke-direct {p0, p1, p2}, Landroid/car/hardware/face/CarFaceManger;->handleOnErrorEvent(II)V

    return-void
.end method

.method private handleOnChangeEvent(Landroid/car/hardware/CarPropertyValue;)V
    .locals 3
    .param p1, "value"    # Landroid/car/hardware/CarPropertyValue;

    .line 230
    monitor-enter p0

    .line 231
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/face/CarFaceManger;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 232
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 234
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;

    .line 235
    .local v2, "l":Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;
    invoke-interface {v2, p1}, Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;->onChangeEvent(Landroid/car/hardware/CarPropertyValue;)V

    .line 236
    .end local v2    # "l":Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;
    goto :goto_0

    .line 238
    :cond_0
    return-void

    .line 232
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method private handleOnErrorEvent(II)V
    .locals 3
    .param p1, "propertyId"    # I
    .param p2, "zone"    # I

    .line 242
    monitor-enter p0

    .line 243
    :try_start_0
    new-instance v0, Landroid/util/ArraySet;

    iget-object v1, p0, Landroid/car/hardware/face/CarFaceManger;->mCallbacks:Landroid/util/ArraySet;

    invoke-direct {v0, v1}, Landroid/util/ArraySet;-><init>(Landroid/util/ArraySet;)V

    .line 244
    .local v0, "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;>;"
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 245
    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 246
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;

    .line 247
    .local v2, "l":Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;
    invoke-interface {v2, p1, p2}, Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;->onErrorEvent(II)V

    .line 248
    .end local v2    # "l":Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;
    goto :goto_0

    .line 250
    :cond_0
    return-void

    .line 244
    .end local v0    # "callbacks":Ljava/util/Collection;, "Ljava/util/Collection<Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;>;"
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method


# virtual methods
.method public getIntProperty(II)I
    .locals 2
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 293
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarFaceManger get "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", area: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 294
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 293
    const-string v1, "CarFaceManger"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2}, Landroid/car/hardware/property/CarPropertyManagerBase;->getIntProperty(II)I

    move-result v0

    return v0
.end method

.method public getProperty(Ljava/lang/Class;II)Ljava/lang/Object;
    .locals 2
    .param p2, "propertyId"    # I
    .param p3, "area"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;II)TE;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 303
    .local p1, "clazz":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarFaceManger get "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", area: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 303
    const-string v1, "CarFaceManger"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 306
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->getProperty(Ljava/lang/Class;II)Landroid/car/hardware/CarPropertyValue;

    move-result-object v0

    .line 307
    .local v0, "value":Landroid/car/hardware/CarPropertyValue;, "Landroid/car/hardware/CarPropertyValue<TE;>;"
    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/car/hardware/CarPropertyValue;->getValue()Ljava/lang/Object;

    move-result-object v1

    :goto_0
    return-object v1
.end method

.method public getPropertyList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/hardware/CarPropertyConfig;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 260
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->getPropertyList()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public onCarDisconnected()V
    .locals 1

    .line 136
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->onCarDisconnected()V

    .line 137
    return-void
.end method

.method public declared-synchronized registerCallback(Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    monitor-enter p0

    .line 179
    :try_start_0
    const-string v0, "CarFaceManger"

    const-string v1, "CarFaceManger registerCallback"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 182
    new-instance v0, Landroid/car/hardware/face/CarFaceManger$CarPropertyEventListenerToBase;

    invoke-direct {v0, p0}, Landroid/car/hardware/face/CarFaceManger$CarPropertyEventListenerToBase;-><init>(Landroid/car/hardware/face/CarFaceManger;)V

    iput-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mListenerToBase:Landroid/car/hardware/face/CarFaceManger$CarPropertyEventListenerToBase;

    .line 183
    iget-object v1, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v1, v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->registerCallback(Landroid/car/hardware/property/CarPropertyManagerBase$CarPropertyEventCallback;)V

    .line 185
    .end local p0    # "this":Landroid/car/hardware/face/CarFaceManger;
    :cond_0
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 186
    monitor-exit p0

    return-void

    .line 178
    .end local p1    # "callback":Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public setByteProperty(Ljava/lang/Class;IILjava/lang/Object;)V
    .locals 1
    .param p2, "propId"    # I
    .param p3, "area"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;IITE;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 287
    .local p1, "propertyClass":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    .local p4, "value":Ljava/lang/Object;, "TE;"
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/car/hardware/property/CarPropertyManagerBase;->setProperty(Ljava/lang/Class;IILjava/lang/Object;)V

    .line 288
    return-void
.end method

.method public setIntProperty(III)V
    .locals 3
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarFaceManger"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", area: 0x"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 275
    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", val: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 274
    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 277
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntProperty(III)V

    .line 278
    return-void
.end method

.method public setIntProperty(II[I)V
    .locals 1
    .param p1, "propertyId"    # I
    .param p2, "area"    # I
    .param p3, "val"    # [I
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 282
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3}, Landroid/car/hardware/property/CarPropertyManagerBase;->setIntArrayProperty(II[I)V

    .line 283
    return-void
.end method

.method public setProperty(Ljava/lang/Class;IILjava/lang/Object;)V
    .locals 2
    .param p2, "propId"    # I
    .param p3, "area"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class<",
            "TE;>;IITE;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroid/car/CarNotConnectedException;
        }
    .end annotation

    .line 313
    .local p1, "propertyClass":Ljava/lang/Class;, "Ljava/lang/Class<TE;>;"
    .local p4, "value":Ljava/lang/Object;, "TE;"
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CarFaceManger setProperty: prop:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", area: 0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 314
    invoke-static {p3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", val: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 313
    const-string v1, "CarFaceManger"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 316
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0, p1, p2, p3, p4}, Landroid/car/hardware/property/CarPropertyManagerBase;->setProperty(Ljava/lang/Class;IILjava/lang/Object;)V

    .line 317
    return-void
.end method

.method public declared-synchronized unregisterCallback(Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;)V
    .locals 2
    .param p1, "callback"    # Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;

    monitor-enter p0

    .line 195
    :try_start_0
    const-string v0, "CarFaceManger"

    const-string v1, "CarFaceManger unregisterCallback"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 197
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0, p1}, Landroid/util/ArraySet;->remove(Ljava/lang/Object;)Z

    .line 198
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mCallbacks:Landroid/util/ArraySet;

    invoke-virtual {v0}, Landroid/util/ArraySet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    iget-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mMgr:Landroid/car/hardware/property/CarPropertyManagerBase;

    invoke-virtual {v0}, Landroid/car/hardware/property/CarPropertyManagerBase;->unregisterCallback()V

    .line 200
    const/4 v0, 0x0

    iput-object v0, p0, Landroid/car/hardware/face/CarFaceManger;->mListenerToBase:Landroid/car/hardware/face/CarFaceManger$CarPropertyEventListenerToBase;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 202
    .end local p0    # "this":Landroid/car/hardware/face/CarFaceManger;
    :cond_0
    monitor-exit p0

    return-void

    .line 194
    .end local p1    # "callback":Landroid/car/hardware/face/CarFaceManger$CarFaceEventCallback;
    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method
