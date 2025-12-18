.class public Landroid/car/CarOccupantZoneManager;
.super Landroid/car/CarManagerBase;
.source "CarOccupantZoneManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/car/CarOccupantZoneManager$ICarOccupantZoneCallbackImpl;,
        Landroid/car/CarOccupantZoneManager$EventHandler;,
        Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;,
        Landroid/car/CarOccupantZoneManager$ZoneConfigChangeFlags;,
        Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;,
        Landroid/car/CarOccupantZoneManager$OccupantTypeEnum;,
        Landroid/car/CarOccupantZoneManager$DisplayTypeEnum;
    }
.end annotation


# static fields
.field public static final DISPLAY_TYPE_AUXILIARY:I = 0x5

.field public static final DISPLAY_TYPE_HUD:I = 0x3

.field public static final DISPLAY_TYPE_INPUT:I = 0x4

.field public static final DISPLAY_TYPE_INSTRUMENT_CLUSTER:I = 0x2

.field public static final DISPLAY_TYPE_MAIN:I = 0x1

.field public static final DISPLAY_TYPE_UNKNOWN:I = 0x0

.field public static final OCCUPANT_TYPE_DRIVER:I = 0x0

.field public static final OCCUPANT_TYPE_FRONT_PASSENGER:I = 0x1

.field public static final OCCUPANT_TYPE_INVALID:I = -0x1

.field public static final OCCUPANT_TYPE_REAR_PASSENGER:I = 0x2

.field private static final TAG:Ljava/lang/String;

.field public static final ZONE_CONFIG_CHANGE_FLAG_AUDIO:I = 0x4

.field public static final ZONE_CONFIG_CHANGE_FLAG_DISPLAY:I = 0x1

.field public static final ZONE_CONFIG_CHANGE_FLAG_USER:I = 0x2


# instance fields
.field private final mBinderCallback:Landroid/car/CarOccupantZoneManager$ICarOccupantZoneCallbackImpl;

.field private final mDisplayManager:Landroid/hardware/display/DisplayManager;

.field private final mEventHandler:Landroid/car/CarOccupantZoneManager$EventHandler;

.field private final mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;",
            ">;"
        }
    .end annotation
.end field

.field private final mService:Landroid/car/ICarOccupantZone;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 54
    const-class v0, Landroid/car/CarOccupantZoneManager;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroid/car/CarOccupantZoneManager;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/car/Car;Landroid/os/IBinder;)V
    .locals 3
    .param p1, "car"    # Landroid/car/Car;
    .param p2, "service"    # Landroid/os/IBinder;

    .line 274
    invoke-direct {p0, p1}, Landroid/car/CarManagerBase;-><init>(Landroid/car/Car;)V

    .line 268
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Landroid/car/CarOccupantZoneManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    .line 275
    invoke-static {p2}, Landroid/car/ICarOccupantZone$Stub;->asInterface(Landroid/os/IBinder;)Landroid/car/ICarOccupantZone;

    move-result-object v0

    iput-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    .line 276
    new-instance v0, Landroid/car/CarOccupantZoneManager$ICarOccupantZoneCallbackImpl;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroid/car/CarOccupantZoneManager$ICarOccupantZoneCallbackImpl;-><init>(Landroid/car/CarOccupantZoneManager;Landroid/car/CarOccupantZoneManager$1;)V

    iput-object v0, p0, Landroid/car/CarOccupantZoneManager;->mBinderCallback:Landroid/car/CarOccupantZoneManager$ICarOccupantZoneCallbackImpl;

    .line 277
    invoke-virtual {p0}, Landroid/car/CarOccupantZoneManager;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v2, Landroid/hardware/display/DisplayManager;

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    iput-object v0, p0, Landroid/car/CarOccupantZoneManager;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    .line 278
    new-instance v0, Landroid/car/CarOccupantZoneManager$EventHandler;

    invoke-virtual {p0}, Landroid/car/CarOccupantZoneManager;->getEventHandler()Landroid/os/Handler;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, p0, v2, v1}, Landroid/car/CarOccupantZoneManager$EventHandler;-><init>(Landroid/car/CarOccupantZoneManager;Landroid/os/Looper;Landroid/car/CarOccupantZoneManager$1;)V

    iput-object v0, p0, Landroid/car/CarOccupantZoneManager;->mEventHandler:Landroid/car/CarOccupantZoneManager$EventHandler;

    .line 279
    return-void
.end method

.method static synthetic access$200(Landroid/car/CarOccupantZoneManager;I)V
    .locals 0
    .param p0, "x0"    # Landroid/car/CarOccupantZoneManager;
    .param p1, "x1"    # I

    .line 52
    invoke-direct {p0, p1}, Landroid/car/CarOccupantZoneManager;->handleOnOccupantZoneConfigChanged(I)V

    return-void
.end method

.method static synthetic access$300()Ljava/lang/String;
    .locals 1

    .line 52
    sget-object v0, Landroid/car/CarOccupantZoneManager;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$400(Landroid/car/CarOccupantZoneManager;)Landroid/car/CarOccupantZoneManager$EventHandler;
    .locals 1
    .param p0, "x0"    # Landroid/car/CarOccupantZoneManager;

    .line 52
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mEventHandler:Landroid/car/CarOccupantZoneManager$EventHandler;

    return-object v0
.end method

.method private assertNonNullDisplay(Landroid/view/Display;)V
    .locals 2
    .param p1, "display"    # Landroid/view/Display;

    .line 438
    if-eqz p1, :cond_0

    .line 441
    return-void

    .line 439
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "null Display"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private assertNonNullOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)V
    .locals 2
    .param p1, "occupantZone"    # Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;

    .line 432
    if-eqz p1, :cond_0

    .line 435
    return-void

    .line 433
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string/jumbo v1, "null OccupantZoneInfo"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private handleOnOccupantZoneConfigChanged(I)V
    .locals 2
    .param p1, "flags"    # I

    .line 477
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;

    .line 478
    .local v1, "listener":Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;
    invoke-interface {v1, p1}, Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;->onOccupantZoneConfigChanged(I)V

    .line 479
    .end local v1    # "listener":Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;
    goto :goto_0

    .line 480
    :cond_0
    return-void
.end method


# virtual methods
.method public assignProfileUserToOccupantZone(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;I)Z
    .locals 2
    .param p1, "occupantZone"    # Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
    .param p2, "userId"    # I

    .line 423
    invoke-direct {p0, p1}, Landroid/car/CarOccupantZoneManager;->assertNonNullOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)V

    .line 425
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    iget v1, p1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    invoke-interface {v0, v1, p2}, Landroid/car/ICarOccupantZone;->assignProfileUserToOccupantZone(II)Z

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 426
    :catch_0
    move-exception v0

    .line 427
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    return v1
.end method

.method public getAllDisplaysForOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)Ljava/util/List;
    .locals 5
    .param p1, "occupantZone"    # Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;",
            ")",
            "Ljava/util/List<",
            "Landroid/view/Display;",
            ">;"
        }
    .end annotation

    .line 300
    invoke-direct {p0, p1}, Landroid/car/CarOccupantZoneManager;->assertNonNullOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)V

    .line 302
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    iget v1, p1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    invoke-interface {v0, v1}, Landroid/car/ICarOccupantZone;->getAllDisplaysForOccupantZone(I)[I

    move-result-object v0

    .line 303
    .local v0, "displayIds":[I
    new-instance v1, Ljava/util/ArrayList;

    array-length v2, v0

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 304
    .local v1, "displays":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/Display;>;"
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v0

    if-ge v2, v3, :cond_2

    .line 306
    aget v3, v0, v2

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    .line 307
    goto :goto_1

    .line 309
    :cond_0
    iget-object v3, p0, Landroid/car/CarOccupantZoneManager;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    aget v4, v0, v2

    invoke-virtual {v3, v4}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v3

    .line 310
    .local v3, "display":Landroid/view/Display;
    if-eqz v3, :cond_1

    .line 311
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 304
    .end local v3    # "display":Landroid/view/Display;
    :cond_1
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 314
    .end local v2    # "i":I
    :cond_2
    return-object v1

    .line 315
    .end local v0    # "displayIds":[I
    .end local v1    # "displays":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Landroid/view/Display;>;"
    :catch_0
    move-exception v0

    .line 316
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public getAllOccupantZones()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;",
            ">;"
        }
    .end annotation

    .line 288
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    invoke-interface {v0}, Landroid/car/ICarOccupantZone;->getAllOccupantZones()Ljava/util/List;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 289
    :catch_0
    move-exception v0

    .line 290
    .local v0, "e":Landroid/os/RemoteException;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    return-object v1
.end method

.method public getAudioZoneIdForOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)I
    .locals 2
    .param p1, "occupantZone"    # Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 353
    invoke-direct {p0, p1}, Landroid/car/CarOccupantZoneManager;->assertNonNullOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)V

    .line 355
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    iget v1, p1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    invoke-interface {v0, v1}, Landroid/car/ICarOccupantZone;->getAudioZoneIdForOccupant(I)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 356
    :catch_0
    move-exception v0

    .line 357
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method public getDisplayForOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;I)Landroid/view/Display;
    .locals 3
    .param p1, "occupantZone"    # Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
    .param p2, "displayType"    # I

    .line 330
    invoke-direct {p0, p1}, Landroid/car/CarOccupantZoneManager;->assertNonNullOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)V

    .line 332
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    iget v2, p1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    invoke-interface {v1, v2, p2}, Landroid/car/ICarOccupantZone;->getDisplayForOccupant(II)I

    move-result v1

    .line 334
    .local v1, "displayId":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    .line 335
    return-object v0

    .line 337
    :cond_0
    iget-object v2, p0, Landroid/car/CarOccupantZoneManager;->mDisplayManager:Landroid/hardware/display/DisplayManager;

    invoke-virtual {v2, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 338
    .end local v1    # "displayId":I
    :catch_0
    move-exception v1

    .line 339
    .local v1, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v1, v0}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/Display;

    return-object v0
.end method

.method public getDisplayType(Landroid/view/Display;)I
    .locals 2
    .param p1, "display"    # Landroid/view/Display;

    .line 384
    invoke-direct {p0, p1}, Landroid/car/CarOccupantZoneManager;->assertNonNullDisplay(Landroid/view/Display;)V

    .line 386
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    invoke-virtual {p1}, Landroid/view/Display;->getDisplayId()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/car/ICarOccupantZone;->getDisplayType(I)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 387
    :catch_0
    move-exception v0

    .line 388
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method public getOccupantForAudioZoneId(I)Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;
    .locals 2
    .param p1, "audioZoneId"    # I
    .annotation runtime Landroid/annotation/SystemApi;
    .end annotation

    .line 372
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    invoke-interface {v0, p1}, Landroid/car/ICarOccupantZone;->getOccupantForAudioZoneId(I)Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;

    move-result-object v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 373
    :catch_0
    move-exception v0

    .line 374
    .local v0, "e":Landroid/os/RemoteException;
    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;

    return-object v1
.end method

.method public getUserForOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)I
    .locals 2
    .param p1, "occupantZone"    # Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;

    .line 398
    invoke-direct {p0, p1}, Landroid/car/CarOccupantZoneManager;->assertNonNullOccupant(Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;)V

    .line 400
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    iget v1, p1, Landroid/car/CarOccupantZoneManager$OccupantZoneInfo;->zoneId:I

    invoke-interface {v0, v1}, Landroid/car/ICarOccupantZone;->getUserForOccupant(I)I

    move-result v0
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    .line 401
    :catch_0
    move-exception v0

    .line 402
    .local v0, "e":Landroid/os/RemoteException;
    const/16 v1, -0x2710

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    return v1
.end method

.method public onCarDisconnected()V
    .locals 0

    .line 526
    return-void
.end method

.method public registerOccupantZoneConfigChangeListener(Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;)V
    .locals 2
    .param p1, "listener"    # Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;

    .line 449
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 450
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 452
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    iget-object v1, p0, Landroid/car/CarOccupantZoneManager;->mBinderCallback:Landroid/car/CarOccupantZoneManager$ICarOccupantZoneCallbackImpl;

    invoke-interface {v0, v1}, Landroid/car/ICarOccupantZone;->registerCallback(Landroid/car/ICarOccupantZoneCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 455
    goto :goto_0

    .line 453
    :catch_0
    move-exception v0

    .line 454
    .local v0, "e":Landroid/os/RemoteException;
    invoke-virtual {p0, v0}, Landroid/car/CarOccupantZoneManager;->handleRemoteExceptionFromCarService(Landroid/os/RemoteException;)V

    .line 458
    .end local v0    # "e":Landroid/os/RemoteException;
    :cond_0
    :goto_0
    return-void
.end method

.method public unregisterOccupantZoneConfigChangeListener(Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;)V
    .locals 2
    .param p1, "listener"    # Landroid/car/CarOccupantZoneManager$OccupantZoneConfigChangeListener;

    .line 465
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0, p1}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 466
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mListeners:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 468
    :try_start_0
    iget-object v0, p0, Landroid/car/CarOccupantZoneManager;->mService:Landroid/car/ICarOccupantZone;

    iget-object v1, p0, Landroid/car/CarOccupantZoneManager;->mBinderCallback:Landroid/car/CarOccupantZoneManager$ICarOccupantZoneCallbackImpl;

    invoke-interface {v0, v1}, Landroid/car/ICarOccupantZone;->unregisterCallback(Landroid/car/ICarOccupantZoneCallback;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 471
    goto :goto_0

    .line 469
    :catch_0
    move-exception v0

    .line 474
    :cond_0
    :goto_0
    return-void
.end method
